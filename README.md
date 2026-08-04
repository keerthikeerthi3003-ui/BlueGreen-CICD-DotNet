# BlueGreen-CICD-DotNet

## Project Objective

This project demonstrates a complete CI/CD solution for an ASP.NET MVC web application using Azure DevOps, GitHub, Terraform, and Microsoft Azure. It implements Infrastructure as Code (IaC), automated build and testing, and a Blue-Green deployment strategy to achieve reliable deployments with minimal downtime.

---

## Technologies Used

| Category | Technology |
|-----------|------------|
| Programming Language | C# |
| Framework | ASP.NET MVC (.NET) |
| IDE | Visual Studio 2022 |
| Version Control | Git & GitHub |
| CI/CD | Azure DevOps Pipelines |
| Infrastructure as Code | Terraform |
| Cloud Platform | Microsoft Azure |
| Deployment Strategy | Blue-Green Deployment |
| Testing | MSTest |

---

## Project Architecture
![Project 2 Architecture](project-2-architecture.png)

```
Developer
     │
     ▼
GitHub Repository
     │
     ▼
Azure DevOps Pipeline
     │
 ┌───────────────┐
 │ Build & Test  │
 └──────┬────────┘
        │
        ▼
Terraform Infrastructure
        │
        ▼
Azure App Service
 (Blue Deployment Slot)
        │
        ▼
Slot Swap
        │
        ▼
Production (Green)
```

---

## Project Structure

```
BlueGreen-CICD-DotNet
│
├── src/
│   └── BlueGreen/
│       ├── Controllers/
│       ├── Models/
│       ├── Views/
│       ├── wwwroot/
│       ├── Program.cs
│       └── appsettings.json
│
├── tests/
│   └── BlueGreenWebApp.Tests/
│
├── terraform/
│   ├── main.tf
│   ├── variables.tf
│   ├── providers.tf
│   ├── outputs.tf
│   ├── terraform.tfvars
│   └── terraform.lock.hcl
│
├── README.md
└── LICENSE
```

---

## Key Features

- ASP.NET MVC web application
- Infrastructure as Code using Terraform
- GitHub version control
- Azure DevOps CI/CD pipeline
- Automated build and unit testing
- Blue-Green deployment strategy
- Azure App Service deployment
- Repeatable infrastructure provisioning

---

## CI/CD Workflow

1. Developer pushes code to GitHub.
2. Azure DevOps triggers the pipeline.
3. NuGet packages are restored.
4. The application is built.
5. Unit tests are executed.
6. Build artifacts are published.
7. Terraform provisions Azure resources.
8. The application is deployed to the Blue deployment slot.
9. Slot swap promotes the deployment to Production.

---

## Azure Resources

- Azure Resource Groups
- Azure App Service
- Deployment Slots (Blue & Green)
- Azure DevOps
- Azure Resource Manager
- Azure Storage (Terraform State)

---

## Screenshots

The following screenshots will be added after completing the project:

- GitHub Repository
- Azure DevOps Pipeline
- Successful Build
- Terraform Deployment
- Azure Resource Groups
- Azure App Service
- Blue-Green Deployment
- Running Application

---

## Future Enhancements

- Docker containerization
- Azure Container Registry (ACR)
- Azure Kubernetes Service (AKS)
- Azure Monitor & Application Insights
- SonarQube code quality analysis
- Security scanning
- Multi-environment deployments
- Automated rollback strategy

---

## Author

**Keerthi Kannan**

M.Eng. Electrical & Computer Engineering

Azure • Azure DevOps • Terraform • CI/CD • GitHub • .NET
