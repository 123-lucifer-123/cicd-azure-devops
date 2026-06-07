# 🚀 End-to-End CI/CD Pipeline on Azure DevOps

![Azure DevOps](https://img.shields.io/badge/Azure%20DevOps-0078D7?style=for-the-badge&logo=azure-devops&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-2496ED?style=for-the-badge&logo=docker&logoColor=white)
![Terraform](https://img.shields.io/badge/Terraform-7B42BC?style=for-the-badge&logo=terraform&logoColor=white)
![Linux](https://img.shields.io/badge/Linux-FCC624?style=for-the-badge&logo=linux&logoColor=black)

## 📌 Project Overview

A fully automated CI/CD pipeline built on **Azure DevOps** that handles code integration, containerization, deployment, and monitoring — from code commit to cloud delivery.

---

## 🏗️ Architecture

```
Developer Push (Git)
        ↓
Azure Repos (Source Control)
        ↓
Azure Pipelines (CI - Build & Test)
        ↓
Docker Build & Push (Containerization)
        ↓
Azure Pipelines (CD - Deploy)
        ↓
Azure VM / App Service (Production)
        ↓
Azure Log Analytics (Monitoring)
```

---

## ✨ Features

- ✅ Automated build and test on every code push
- ✅ Docker containerization for consistent environments
- ✅ Terraform scripts for Infrastructure as Code (IaC)
- ✅ Automated rollback on deployment failure
- ✅ Health monitoring with Azure Log Analytics
- ✅ 99.9% uptime simulation with health checks
- ✅ Incident alerts integrated with ServiceNow

---

## 🛠️ Tech Stack

| Category | Tools |
|---|---|
| CI/CD | Azure DevOps Pipelines |
| Source Control | Git, Azure Repos |
| Containerization | Docker, Docker Compose |
| Infrastructure | Terraform |
| Cloud | Microsoft Azure (VMs, Storage, Networking) |
| Monitoring | Azure Log Analytics, Alerts |
| OS | Linux (Ubuntu) |

---

## 📁 Project Structure

```
cicd-azure-devops/
│
├── azure-pipelines.yml        # Main CI/CD pipeline definition
├── Dockerfile                 # Docker image configuration
├── docker-compose.yml         # Multi-container setup
├── terraform/
│   ├── main.tf                # Azure infrastructure definition
│   ├── variables.tf           # Input variables
│   └── outputs.tf             # Output values
├── scripts/
│   ├── deploy.sh              # Deployment script
│   ├── health-check.sh        # Health monitoring script
│   └── rollback.sh            # Rollback script
├── app/
│   ├── app.py                 # Sample Python application
│   └── requirements.txt       # Python dependencies
└── README.md
```

---

## ⚙️ Pipeline Stages

### Stage 1: Build
```yaml
- Checkout source code from Azure Repos
- Install dependencies
- Run unit tests
- Build Docker image
```

### Stage 2: Test
```yaml
- Run integration tests
- Security vulnerability scan
- Code quality check
```

### Stage 3: Deploy
```yaml
- Push Docker image to Azure Container Registry
- Provision infrastructure using Terraform
- Deploy containerized app to Azure VM
```

### Stage 4: Monitor
```yaml
- Health check endpoints
- Log Analytics workspace monitoring
- Alert rules for failures
- Auto-rollback on failure
```

---

## 🚀 Getting Started

### Prerequisites
- Azure account with active subscription
- Azure DevOps organization
- Docker installed
- Terraform installed
- Git installed

### Setup Steps

```bash
# 1. Clone the repository
git clone https://github.com/123-lucifer-123/cicd-azure-devops.git
cd cicd-azure-devops

# 2. Initialize Terraform
cd terraform
terraform init
terraform plan
terraform apply

# 3. Build Docker image locally
docker build -t myapp:latest .

# 4. Run locally using Docker Compose
docker-compose up -d

# 5. Push to Azure Repos and trigger pipeline
git add .
git commit -m "Initial pipeline setup"
git push origin main
```

---

## 📊 Pipeline Results

| Metric | Value |
|---|---|
| Build Time | ~3-5 minutes |
| Deployment Time | ~5-8 minutes |
| Uptime Simulation | 99.9% |
| Rollback Time | < 2 minutes |

---

## 📸 Screenshots

> Pipeline runs, deployment logs, and monitoring dashboards can be added here.

---

## 👤 Author

**Nayan Nayak**
- LinkedIn: [linkedin.com/in/nayan-nayak-236803358](https://www.linkedin.com/in/nayan-nayak-236803358)
- GitHub: [github.com/123-lucifer-123](https://github.com/123-lucifer-123)
- Email: nayannayak2002@gmail.com
