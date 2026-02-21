This project simulates a real-world production DevOps platform to demonstrate infrastructure automation, secure CI/CD, Kubernetes orchestration, and observability practices.

# production-devops-project
# Production-Grade DevOps Platform on AWS (EKS + Terraform + CI/CD)

## 📌 Overview

This project demonstrates a production-style DevOps architecture using:

- AWS (VPC, EKS, IAM, ECR)
- Terraform (Infrastructure as Code)
- Docker (Containerization)
- GitHub Actions (CI/CD with OIDC)
- Kubernetes (Deployment + HPA)
- Prometheus + Grafana (Monitoring)
- CloudWatch (Logging)

The goal was to simulate real-world production deployment patterns used in modern cloud-native companies.

---

## 🏗 Architecture

![Architecture Diagram](architecture.png)

### Infrastructure Design

- Multi-AZ VPC
- Private worker nodes
- NAT Gateway for outbound traffic
- Public LoadBalancer
- Remote Terraform state (S3 + DynamoDB)

---

## 🔐 Security Highlights

- OIDC authentication (no static AWS credentials)
- Private subnets for worker nodes
- IAM role-based access control
- Encrypted ECR repositories
- Resource limits and readiness probes

---

## 🚀 CI/CD Pipeline

On every push to main:

1. Build Docker image
2. Tag with commit SHA
3. Push to ECR
4. Deploy to EKS using rolling update

---

## 📈 Scalability

- Horizontal Pod Autoscaler (CPU-based)
- Multi-AZ deployment
- Kubernetes rolling updates

---

## 📊 Monitoring & Logging

- Prometheus + Grafana for metrics
- CloudWatch for logs

---

## 🛠 Technologies Used

- Terraform
- AWS EKS
- Docker
- Kubernetes
- GitHub Actions
- Helm

---

## 💡 What I Learned

- Secure CI/CD with OIDC
- Production VPC design
- Kubernetes autoscaling
- Infrastructure modularization
- Observability best practices