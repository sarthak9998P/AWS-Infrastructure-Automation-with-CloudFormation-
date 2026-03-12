# ☁️ AWS Infrastructure Automation with CloudFormation

A production-ready, multi-tier AWS infrastructure built entirely with **AWS CloudFormation** — fully version-controlled, reproducible, and secure.

---

## 📌 Project Overview

This project provisions a complete AWS environment using Infrastructure as Code (IaC):
- **VPC** with public/private subnets
- **EC2** instances with IAM roles (least privilege)
- **RDS MySQL** in private subnet (encrypted)
- **Application Load Balancer**
- **CloudWatch Alarms + SNS Notifications**
- **Automated Rollback** on stack failure

---

## 🏗️ Architecture

```
Internet
    │
    ▼
[Application Load Balancer]  ← Public Subnet
    │
    ▼
[EC2 Instance]               ← Public Subnet
    │
    ▼
[RDS MySQL]                  ← Private Subnet (no public access)

Monitoring:
├── CloudWatch Alarms (CPU, Memory, Status)
└── SNS → Email Notifications
```

---

## 📁 Project Structure

```
AWS-CloudFormation-Infrastructure/
├── cloudformation/
│   ├── vpc.yaml            # VPC, Subnets, IGW, Route Tables
│   ├── ec2.yaml            # EC2 + IAM Role + Security Group
│   ├── rds.yaml            # RDS MySQL (private, encrypted)
│   ├── alb.yaml            # Application Load Balancer
│   └── cloudwatch.yaml     # Alarms + SNS Notifications
├── scripts/
│   ├── deploy.sh           # Deploy all stacks in order
│   └── cleanup.sh          # Delete all stacks safely
├── docs/
│   └── setup-guide.md      # Step-by-step guide
└── README.md
```

---

## ⚙️ Tech Stack

| Category | Tools |
|----------|-------|
| Cloud | AWS (EC2, VPC, RDS, ALB, IAM, S3) |
| IaC | AWS CloudFormation |
| Monitoring | CloudWatch Alarms, SNS |
| Scripting | Bash |
| Security | IAM Least Privilege, VPC Isolation, Encrypted RDS |

---

## 🚀 Quick Start

### Prerequisites
- AWS CLI configured (`aws configure`)
- An existing EC2 Key Pair

### Deploy Everything
```bash
git clone https://github.com/sarthak9998P/AWS-CloudFormation-Infrastructure.git
cd AWS-CloudFormation-Infrastructure
chmod +x scripts/deploy.sh
./scripts/deploy.sh
```

### Cleanup (Delete All Resources)
```bash
chmod +x scripts/cleanup.sh
./scripts/cleanup.sh
```

---

## 🔐 Security Highlights

- ✅ EC2 uses IAM Role — no hardcoded credentials
- ✅ RDS in private subnet — not publicly accessible
- ✅ RDS storage encrypted at rest
- ✅ Security Groups: only required ports open
- ✅ Least-privilege IAM policies throughout

---

## 📊 CloudWatch Monitoring

Alarms configured for:
| Metric | Threshold | Action |
|--------|-----------|--------|
| EC2 CPU Utilization | > 80% | SNS Email Alert |
| RDS CPU Utilization | > 75% | SNS Email Alert |
| EC2 Status Check | Failed | SNS Email Alert |

---

## 📬 Contact

**Sarthak Pathade**
📧 sarthakpathade9998@gmail.com
📍 Pune, Maharashtra
