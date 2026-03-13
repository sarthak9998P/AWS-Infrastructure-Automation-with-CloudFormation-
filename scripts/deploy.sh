#!/bin/bash
# deploy.sh — Deploy all CloudFormation stacks in order
# Author: Sarthak Pathade

set -e
GREEN='\033[0;32m'; YELLOW='\033[1;33m'; RED='\033[0;31m'; NC='\033[0m'

PROJECT="cfn-project"
REGION="ap-south-1"
KEY_PAIR="your-key-pair-name"     # ← Change this
ALERT_EMAIL="sarthakpathade9998@gmail.com"

echo -e "${GREEN}========================================${NC}"
echo -e "${GREEN}  CloudFormation Infrastructure Deploy  ${NC}"
echo -e "${GREEN}========================================${NC}"

deploy() {
  local NAME=$1 TEMPLATE=$2 PARAMS=$3
  echo -e "\n${YELLOW}Deploying: $NAME${NC}"
  if aws cloudformation describe-stacks --stack-name $NAME --region $REGION &>/dev/null; then
    ACTION="update-stack"
  else
    ACTION="create-stack"
  fi
  aws cloudformation $ACTION \
    --stack-name $NAME \
    --template-body file://$TEMPLATE \
    --capabilities CAPABILITY_IAM CAPABILITY_NAMED_IAM \
    --region $REGION $PARAMS
  aws cloudformation wait stack-create-complete --stack-name $NAME --region $REGION 2>/dev/null || \
  aws cloudformation wait stack-update-complete --stack-name $NAME --region $REGION 2>/dev/null
  echo -e "${GREEN}✅ $NAME — Done!${NC}"
}

deploy "${PROJECT}-vpc"        "cloudformation/vpc.yaml"        "--parameters ParameterKey=ProjectName,ParameterValue=$PROJECT"
deploy "${PROJECT}-ec2"        "cloudformation/ec2.yaml"        "--parameters ParameterKey=ProjectName,ParameterValue=$PROJECT ParameterKey=KeyPairName,ParameterValue=$KEY_PAIR"
deploy "${PROJECT}-rds"        "cloudformation/rds.yaml"        "--parameters ParameterKey=ProjectName,ParameterValue=$PROJECT ParameterKey=DBPassword,ParameterValue=SecurePass123!"
deploy "${PROJECT}-alb"        "cloudformation/alb.yaml"        "--parameters ParameterKey=ProjectName,ParameterValue=$PROJECT"
deploy "${PROJECT}-cloudwatch" "cloudformation/cloudwatch.yaml" "--parameters ParameterKey=ProjectName,ParameterValue=$PROJECT ParameterKey=AlertEmail,ParameterValue=$ALERT_EMAIL"

echo -e "\n${GREEN}========================================${NC}"
echo -e "${GREEN}  ✅ ALL STACKS DEPLOYED SUCCESSFULLY!  ${NC}"
echo -e "${GREEN}========================================${NC}"
