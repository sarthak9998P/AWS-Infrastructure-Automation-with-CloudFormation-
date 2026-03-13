# Setup Guide — AWS CloudFormation Infrastructure

## Prerequisites
- AWS CLI installed and configured (`aws configure`)
- EC2 Key Pair created in ap-south-1

## Step 1: Clone Repo
```bash
git clone https://github.com/sarthak9998P/AWS-CloudFormation-Infrastructure.git
cd AWS-CloudFormation-Infrastructure
```

## Step 2: Update Config
Edit `scripts/deploy.sh`:
- Set `KEY_PAIR="your-key-pair-name"`
- Set `ALERT_EMAIL="your-email@gmail.com"`

## Step 3: Deploy
```bash
chmod +x scripts/deploy.sh
./scripts/deploy.sh
```

Stacks deploy honge in order:
1. VPC → 2. EC2 → 3. RDS → 4. ALB → 5. CloudWatch Alarms

## Step 4: Verify
```bash
aws cloudformation list-stacks \
  --stack-status-filter CREATE_COMPLETE \
  --region ap-south-1
```

## Cleanup
```bash
chmod +x scripts/cleanup.sh
./scripts/cleanup.sh
```
