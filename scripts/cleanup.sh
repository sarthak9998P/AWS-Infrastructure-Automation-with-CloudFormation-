#!/bin/bash
# cleanup.sh — Delete all stacks in reverse order
# Author: Sarthak Pathade

set -e
RED='\033[0;31m'; GREEN='\033[0;32m'; YELLOW='\033[1;33m'; NC='\033[0m'

PROJECT="cfn-project"
REGION="ap-south-1"

echo -e "${RED}========================================${NC}"
echo -e "${RED}  ⚠️  CLEANUP — Deleting All Stacks     ${NC}"
echo -e "${RED}========================================${NC}"

delete_stack() {
  local NAME=$1
  if aws cloudformation describe-stacks --stack-name $NAME --region $REGION &>/dev/null; then
    echo -e "${YELLOW}Deleting: $NAME${NC}"
    aws cloudformation delete-stack --stack-name $NAME --region $REGION
    aws cloudformation wait stack-delete-complete --stack-name $NAME --region $REGION
    echo -e "${GREEN}✅ $NAME deleted${NC}"
  else
    echo -e "${YELLOW}[SKIP] $NAME not found${NC}"
  fi
}

delete_stack "${PROJECT}-cloudwatch"
delete_stack "${PROJECT}-alb"
delete_stack "${PROJECT}-rds"
delete_stack "${PROJECT}-ec2"
delete_stack "${PROJECT}-vpc"

echo -e "\n${GREEN}✅ All stacks deleted successfully!${NC}"
