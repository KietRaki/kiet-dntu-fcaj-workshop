#!/usr/bin/env bash
# RakiBookery cleanup (CloudFormation-based). DRY-RUN by default: nothing is changed
# unless --confirm is passed. Scope: account 987989461846, region ap-southeast-1.
#
# Usage:
#   ./rakibookery-cleanup.sh --backup-bucket NAME            # dry run (read-only)
#   ./rakibookery-cleanup.sh --backup-bucket NAME --confirm  # execute
# Optional (all OFF by default):
#   --include-extras   delete non-stack Lambdas / API / log groups (see EXTRAS below)
#   --include-network  delete NAT gateway, release its EIP, delete VPC if EMPTY
#   --delete-automated-backups  also delete RDS automated backups (default: KEEP them)
#   --profile NAME     AWS CLI profile (default: your current AWS CLI credentials)
# NEVER touched: IAM users, shared roles, Bedrock resources, cf-templates-*/elasticbeanstalk-*
# buckets, manual/final snapshots, the backup bucket.
set -uo pipefail

ACCOUNT=987989461846; REGION=ap-southeast-1; PROFILE=""
DB=rakibookery-db-instance
VPC=vpc-08044b94fc7838a77; NAT=nat-0124e1eac14458ad6
BUCKETS=(rakibookery-prod-static-$ACCOUNT rakibookery-prod-media-$ACCOUNT rakibookery-prod-logs-$ACCOUNT)
# Deletion order matters: data-prep exports are used by the others, so it goes last.
# prod-edge first: its distribution uses the OAI owned by cdn-monitoring
STACKS=(rakibookery-prod-edge rakibookery-cdn-monitoring rakibookery-compute)
ECR_REPO=rakibookery/php-app; WAF_NAME=RakiBookery-Prod-WAF
EXTRA_LAMBDAS=(rakibookery-assistant raki-update-db rakibookery-prod-admin-notify)
EXTRA_API_NAME=raki-chatbot-api
EXTRA_LOGS=(/aws/lambda/rakibookery-assistant /aws/lambda/raki-update-db /aws/lambda/rakibookery-prod-admin-notify /aws/lambda/rakibookery-prod-image-process /aws/lambda/rakibookery-prod-notify)

CONFIRM=0; BACKUP_BUCKET=""; EXTRAS=0; NETWORK=0; DEL_AUTO=0
while [ $# -gt 0 ]; do case $1 in
  --confirm) CONFIRM=1;; --backup-bucket) BACKUP_BUCKET=$2; shift;;
  --include-extras) EXTRAS=1;; --include-network) NETWORK=1;;
  --delete-automated-backups) DEL_AUTO=1;; --profile) PROFILE=$2; shift;;
  *) echo "unknown arg $1"; exit 2;; esac; shift; done

# Git Bash on Windows: do not rewrite /aws/... into C:/..., and strip CR from aws.exe output
export MSYS_NO_PATHCONV=1
aws(){ command aws "$@" | tr -d '\r'; }
export AWS_PAGER="" AWS_DEFAULT_REGION=$REGION
[ -n "$PROFILE" ] && export AWS_PROFILE="$PROFILE"
log(){ echo "[$(date +%T)] $*"; }
# run: executes only with --confirm, otherwise prints
run(){ if [ $CONFIRM = 1 ]; then log "RUN: $*"; "$@" || { log "FAILED: $*"; FAILED+=("$*"); }; else log "DRY-RUN: $*"; fi; }
FAILED=()
die(){ log "ABORT: $*"; exit 1; }
must(){ if [ $CONFIRM = 1 ]; then log "RUN: $*"; "$@" || die "$*"; else log "DRY-RUN: $*"; fi; }

ACTUAL=$(aws sts get-caller-identity --query Account --output text) || { echo "Cannot authenticate to AWS - check 'aws configure list' or pass --profile NAME"; exit 1; }
ACTUAL=${ACTUAL%$'\r'}
[ "$ACTUAL" = "$ACCOUNT" ] || { echo "Wrong account: got $ACTUAL, expected $ACCOUNT"; exit 1; }
[ -n "$BACKUP_BUCKET" ] || { echo "--backup-bucket is required (S3 data is copied there before deletion)"; exit 1; }
case "$BACKUP_BUCKET" in rakibookery-prod-*) echo "Backup bucket must not be a project bucket being deleted"; exit 1;; esac
[ $CONFIRM = 1 ] && { read -r -p "Type DELETE-RAKIBOOKERY to proceed: " a; [ "$a" = DELETE-RAKIBOOKERY ] || exit 1; }

# ---------- Phase 1: backups ----------
log "== Phase 1: backups"
STAMP=$(date +%Y%m%d-%H%M)
db_status(){ aws rds describe-db-instances --db-instance-identifier $DB --query 'DBInstances[0].DBInstanceStatus' --output text 2>/dev/null; }
ST=$(db_status)
if [ -n "$ST" ]; then
  log "RDS status: $ST"
  if [ "$ST" = stopping ]; then die "RDS is still stopping - rerun when status is 'stopped'"; fi
  if [ "$ST" = stopped ]; then must aws rds start-db-instance --db-instance-identifier $DB; fi
  [ $CONFIRM = 1 ] && { aws rds wait db-instance-available --db-instance-identifier $DB || die "RDS not available"; }
  must aws rds create-db-snapshot --db-instance-identifier $DB --db-snapshot-identifier rakibookery-final-$STAMP
  [ $CONFIRM = 1 ] && { aws rds wait db-snapshot-available --db-snapshot-identifier rakibookery-final-$STAMP || die "snapshot failed"; }
fi
if ! aws s3api head-bucket --bucket "$BACKUP_BUCKET" >/dev/null 2>&1; then
  must aws s3api create-bucket --bucket "$BACKUP_BUCKET" --region $REGION --create-bucket-configuration LocationConstraint=$REGION
fi
backup_old_versions(){ b=$1
  L=$(aws s3api list-object-versions --bucket $b --query 'Versions[?IsLatest==`false`].[Key,VersionId]' --output text) || die "cannot list versions of $b"
  [ -z "$L" ] || [ "$L" = None ] && return 0
  log "$b: $(printf '%s\n' "$L" | wc -l) old object version(s) -> s3://$BACKUP_BUCKET/_versions/$b/"
  [ $CONFIRM = 1 ] || return 0
  while IFS=$'\t' read -r k v; do
    aws s3api get-object --bucket $b --key "$k" --version-id "$v" .version.tmp >/dev/null || die "download $k@$v"
    aws s3 cp .version.tmp "s3://$BACKUP_BUCKET/_versions/$b/$k@$v" --only-show-errors || die "upload $k@$v"
  done <<<"$L"
  rm -f .version.tmp; }
for b in "${BUCKETS[@]}"; do
  aws s3api head-bucket --bucket $b >/dev/null 2>&1 || continue
  must aws s3 sync s3://$b s3://$BACKUP_BUCKET/$b/ --only-show-errors
  if [ $CONFIRM = 1 ]; then
    PENDING=$(aws s3 sync s3://$b s3://$BACKUP_BUCKET/$b/ --dryrun) || die "cannot verify backup of $b"
    [ -z "$PENDING" ] || die "backup incomplete for $b: $PENDING"
    log "backup verified: $b"
  fi
  backup_old_versions $b
done

# ---------- Phase 2: RDS ----------
log "== Phase 2: RDS"
if [ -n "$ST" ]; then
  PROT=$(aws rds describe-db-instances --db-instance-identifier $DB --query 'DBInstances[0].DeletionProtection' --output text)
  [ "$PROT" = True ] && die "RDS deletion protection is ON - disable it yourself if you intend to delete"
  KEEP=(--no-delete-automated-backups); [ $DEL_AUTO = 1 ] && KEEP=(--delete-automated-backups)
  must aws rds delete-db-instance --db-instance-identifier $DB --final-db-snapshot-identifier rakibookery-predelete-$STAMP "${KEEP[@]}"
  [ $CONFIRM = 1 ] && { aws rds wait db-instance-deleted --db-instance-identifier $DB || die "RDS not deleted"; }
fi

# ---------- Phase 3: optional extras (outside stacks) ----------
if [ $EXTRAS = 1 ]; then
  log "== Phase 3: extras"
  for f in "${EXTRA_LAMBDAS[@]}"; do aws lambda get-function --function-name $f >/dev/null 2>&1 && run aws lambda delete-function --function-name $f; done
  for id in $(aws apigateway get-rest-apis --query "items[?name=='$EXTRA_API_NAME'].id" --output text); do run aws apigateway delete-rest-api --rest-api-id $id; done
  log "IAM roles are NOT deleted: review manually."
fi

# ---------- Phase 4: remove security-group cross references (they block stack/VPC deletion) ----------
log "== Phase 4: security group references in $VPC"
for g in $(aws ec2 describe-security-groups --filters Name=vpc-id,Values=$VPC --query 'SecurityGroups[].GroupId' --output text); do
  for r in $(aws ec2 describe-security-group-rules --filters Name=group-id,Values=$g --query 'SecurityGroupRules[?IsEgress==`false` && ReferencedGroupInfo.GroupId!=null].SecurityGroupRuleId' --output text); do
    run aws ec2 revoke-security-group-ingress --group-id $g --security-group-rule-ids $r; done
  for r in $(aws ec2 describe-security-group-rules --filters Name=group-id,Values=$g --query 'SecurityGroupRules[?IsEgress==`true` && ReferencedGroupInfo.GroupId!=null].SecurityGroupRuleId' --output text); do
    run aws ec2 revoke-security-group-egress --group-id $g --security-group-rule-ids $r; done
done

# ---------- Phase 5: stacks, then WAF ----------
log "== Phase 5: stacks"
del_stack(){ aws cloudformation describe-stacks --stack-name $1 >/dev/null 2>&1 || { log "stack $1 absent"; return 0; }
  must aws cloudformation delete-stack --stack-name $1
  [ $CONFIRM = 1 ] || return 0
  aws cloudformation wait stack-delete-complete --stack-name $1 || die "stack $1 failed: $(aws cloudformation describe-stack-events --stack-name $1 --query 'StackEvents[?ResourceStatus==`DELETE_FAILED`].[LogicalResourceId,ResourceStatusReason]' --output text)"; }
for s in "${STACKS[@]}"; do del_stack $s; done
WAF_ID=$(aws wafv2 list-web-acls --scope CLOUDFRONT --region us-east-1 --query "WebACLs[?Name=='$WAF_NAME'].Id" --output text)
if [ -n "$WAF_ID" ] && [ "$WAF_ID" != None ]; then
  TOKEN=$(aws wafv2 get-web-acl --scope CLOUDFRONT --region us-east-1 --name $WAF_NAME --id $WAF_ID --query LockToken --output text)
  run aws wafv2 delete-web-acl --scope CLOUDFRONT --region us-east-1 --name $WAF_NAME --id $WAF_ID --lock-token $TOKEN
fi

# ---------- Phase 6: ECR images, buckets, then data-prep stack ----------
log "== Phase 6: ECR + buckets + data-prep"
if aws ecr describe-repositories --repository-names $ECR_REPO >/dev/null 2>&1; then
  log "ECR images are NOT backed up (rebuild from GitHub if needed)"
  must aws ecr delete-repository --repository-name $ECR_REPO --force
fi
empty_bucket(){ b=$1; aws s3api head-bucket --bucket $b >/dev/null 2>&1 || return 0
  [ $CONFIRM = 1 ] || { log "DRY-RUN: empty $b (all versions)"; return 0; }
  log "emptying $b (all versions)"
  aws s3 rm s3://$b --recursive --only-show-errors || die "empty $b"
  while :; do
    J=$(aws s3api list-object-versions --bucket $b --max-items 1000 --query '{Objects: [Versions,DeleteMarkers][].{Key:Key,VersionId:VersionId}}' --output json)
    echo "$J" | grep -q '"Key"' || break
    aws s3api delete-objects --bucket $b --delete "$J" >/dev/null || die "delete versions in $b"
  done; }
for b in "${BUCKETS[@]}"; do empty_bucket $b; done
del_stack rakibookery-data-prep

if [ $EXTRAS = 1 ]; then
  for g in "${EXTRA_LOGS[@]}"; do
    F=$(aws logs describe-log-groups --log-group-name-prefix "$g" --query "length(logGroups[?logGroupName=='$g'])" --output text)
    [ "$F" = 1 ] && run aws logs delete-log-group --log-group-name "$g"; done
fi

# ---------- Phase 7: optional network ----------
if [ $NETWORK = 1 ]; then
  log "== Phase 7: network"
  EIP=$(aws ec2 describe-nat-gateways --nat-gateway-ids $NAT --query 'NatGateways[0].NatGatewayAddresses[0].AllocationId' --output text 2>/dev/null)
  run aws ec2 delete-nat-gateway --nat-gateway-id $NAT
  [ $CONFIRM = 1 ] && aws ec2 wait nat-gateway-deleted --nat-gateway-ids $NAT
  [ -n "$EIP" ] && [ "$EIP" != None ] && run aws ec2 release-address --allocation-id $EIP
  for e in $(aws ec2 describe-vpc-endpoints --filters Name=vpc-id,Values=$VPC --query 'VpcEndpoints[].VpcEndpointId' --output text); do run aws ec2 delete-vpc-endpoints --vpc-endpoint-ids $e; done
  N=0
  if [ $CONFIRM = 1 ]; then
    for i in $(seq 1 40); do # Lambda/endpoint interfaces take up to ~20+ minutes to disappear
      N=$(aws ec2 describe-network-interfaces --filters Name=vpc-id,Values=$VPC --query 'length(NetworkInterfaces)' --output text)
      [ "$N" = 0 ] && break; log "waiting: $N network interface(s) left"; sleep 30; done
  fi
  if [ "$N" != 0 ]; then log "VPC still has $N network interfaces - rerun later with --include-network"; FAILED+=("VPC $VPC not deleted")
  else
    for x in $(aws rds describe-db-subnet-groups --query "DBSubnetGroups[?VpcId=='$VPC'].DBSubnetGroupName" --output text); do run aws rds delete-db-subnet-group --db-subnet-group-name $x; done
    for i in $(aws ec2 describe-internet-gateways --filters Name=attachment.vpc-id,Values=$VPC --query 'InternetGateways[].InternetGatewayId' --output text); do run aws ec2 detach-internet-gateway --internet-gateway-id $i --vpc-id $VPC; run aws ec2 delete-internet-gateway --internet-gateway-id $i; done
    for s in $(aws ec2 describe-subnets --filters Name=vpc-id,Values=$VPC --query 'Subnets[].SubnetId' --output text); do run aws ec2 delete-subnet --subnet-id $s; done
    for t in $(aws ec2 describe-route-tables --filters Name=vpc-id,Values=$VPC --query 'RouteTables[?length(Associations[?Main==`true`])==`0`].RouteTableId' --output text); do run aws ec2 delete-route-table --route-table-id $t; done
    for g in $(aws ec2 describe-security-groups --filters Name=vpc-id,Values=$VPC --query 'SecurityGroups[?GroupName!=`default`].GroupId' --output text); do run aws ec2 delete-security-group --group-id $g; done
    run aws ec2 delete-vpc --vpc-id $VPC
  fi
fi

# ---------- Verification ----------
log "== Verification (read-only)"
aws cloudformation list-stacks --stack-status-filter CREATE_COMPLETE UPDATE_COMPLETE DELETE_FAILED --query 'StackSummaries[?contains(StackName,`rakibookery`)].[StackName,StackStatus]' --output text
aws rds describe-db-instances --query 'DBInstances[].[DBInstanceIdentifier,DBInstanceStatus]' --output text
aws ec2 describe-nat-gateways --filter Name=state,Values=available --query 'NatGateways[].NatGatewayId' --output text
aws ec2 describe-addresses --query 'Addresses[?AssociationId==null].AllocationId' --output text
aws ec2 describe-volumes --filters Name=status,Values=available --query 'Volumes[].VolumeId' --output text
aws cloudfront list-distributions --query 'DistributionList.Items[?contains(Comment,`rakibookery`)].Id' --output text
aws s3api list-buckets --query 'Buckets[?contains(Name,`rakibookery`)].Name' --output text
[ ${#FAILED[@]} -gt 0 ] && { log "FAILED STEPS:"; printf ' - %s\n' "${FAILED[@]}"; }
aws wafv2 list-web-acls --scope CLOUDFRONT --region us-east-1 --query 'WebACLs[].Name' --output text
log "Done. $([ $CONFIRM = 1 ] && echo EXECUTED || echo 'DRY-RUN only - nothing was changed.')"
