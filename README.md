# TravelMemory – MERN Application Deployment using Terraform and Ansible

## 📌 Project Overview

This project demonstrates the deployment of a **MERN (MongoDB, Express.js, React.js, Node.js) application** on **Amazon Web Services (AWS)** using **Terraform** for infrastructure provisioning and **Ansible** for server configuration and application deployment.

The application used for this project is **TravelMemory**, a MERN-based travel memory application.

The main objective of this project is to automate the complete deployment process using Infrastructure as Code (IaC) and Configuration Management.

---

## 🎯 Project Objectives

The project aims to:

* Deploy a MERN application on AWS.
* Create AWS infrastructure using Terraform.
* Configure EC2 instances using Ansible.
* Create a VPC with public and private subnets.
* Configure Internet Gateway and NAT Gateway.
* Configure route tables and security groups.
* Provision EC2 instances automatically.
* Configure the application server using Ansible.
* Deploy and run the TravelMemory frontend and backend.
* Verify communication between the frontend, backend, and database.
* Maintain the complete project configuration in GitHub.

---

## 🏗️ Architecture

The deployment consists of the following major components:

```text
                         Internet
                            |
                            |
                    +----------------+
                    | Internet       |
                    | Gateway        |
                    +----------------+
                            |
                            |
                    +----------------+
                    | Public Subnet  |
                    |                |
                    | Web/Application|
                    | EC2 Instance   |
                    +----------------+
                            |
                     NAT Gateway
                            |
                            |
                    +----------------+
                    | Private Subnet |
                    |                |
                    | Database       |
                    | EC2 Instance   |
                    +----------------+
```

### Main Components

* **AWS VPC**
* **Public Subnet**
* **Private Subnet**
* **Internet Gateway**
* **NAT Gateway**
* **Route Tables**
* **Security Groups**
* **EC2 Instances**
* **IAM**
* **SSH Key Pair**
* **Terraform**
* **Ansible**
* **MongoDB**
* **Node.js / Express.js**
* **React.js**

---

# 📁 Project Structure

```text
TravelMemory-Terraform-Ansible/
│
├── ansible/
│   ├── ansible.cfg
│   ├── inventory.ini
│   ├── requirements.yml
│   └── site.yml
│
├── terraform/
│   ├── data.tf
│   ├── ec2.tf
│   ├── iam.tf
│   ├── internet_gateway.tf
│   ├── key_pair.tf
│   ├── nat_gateway.tf
│   ├── outputs.tf
│   ├── provider.tf
│   ├── route_tables.tf
│   ├── security_groups.tf
│   ├── subnet.tf
│   ├── variables.tf
│   └── vpc.tf
│
├── .gitignore
└── README.md
```

---

# 🛠️ Technologies Used

| Technology       | Purpose                              |
| ---------------- | ------------------------------------ |
| AWS              | Cloud infrastructure                 |
| Terraform        | Infrastructure provisioning          |
| Ansible          | Configuration management             |
| EC2              | Compute instances                    |
| VPC              | Network isolation                    |
| Internet Gateway | Internet connectivity                |
| NAT Gateway      | Private subnet outbound connectivity |
| Security Groups  | Network security                     |
| IAM              | Access management                    |
| MongoDB          | Database                             |
| Node.js          | Backend runtime                      |
| Express.js       | Backend framework                    |
| React.js         | Frontend framework                   |
| Git              | Version control                      |
| GitHub           | Source code repository               |
| SSH              | Remote server access                 |

---

# ☁️ AWS Infrastructure

Terraform is used to provision the AWS infrastructure required for the TravelMemory application.

The infrastructure includes:

### 1. VPC

A dedicated Virtual Private Cloud is created to isolate the application infrastructure.

### 2. Public Subnet

The public subnet is used for the application/web server that requires internet access.

### 3. Private Subnet

The private subnet is used for the database server to provide additional network isolation.

### 4. Internet Gateway

The Internet Gateway provides internet connectivity to resources in the public subnet.

### 5. NAT Gateway

The NAT Gateway allows resources in the private subnet to access the internet for required outbound operations without exposing them directly to incoming internet traffic.

### 6. Route Tables

Separate route configurations are used for public and private network traffic.

### 7. Security Groups

Security groups control inbound and outbound traffic for the EC2 instances.

### 8. EC2 Instances

Two EC2 instances are provisioned:

* Application/Web Server
* Database Server

---

# 🏗️ Terraform Configuration

Terraform files are organized according to their infrastructure responsibilities.

```text
terraform/
├── provider.tf
├── variables.tf
├── data.tf
├── vpc.tf
├── subnet.tf
├── internet_gateway.tf
├── nat_gateway.tf
├── route_tables.tf
├── security_groups.tf
├── ec2.tf
├── iam.tf
├── key_pair.tf
└── outputs.tf
```

### Initialize Terraform

Navigate to the Terraform directory:

```bash
cd terraform
```

Initialize Terraform:

```bash
terraform init
```

Validate the configuration:

```bash
terraform validate
```

Format the Terraform files:

```bash
terraform fmt
```

Review the infrastructure plan:

```bash
terraform plan
```

Apply the infrastructure:

```bash
terraform apply
```

After reviewing the resources Terraform will create, enter:

```text
yes
```

---

# ⚙️ Ansible Configuration

Ansible is used to configure the EC2 instances after they are provisioned by Terraform.

The Ansible configuration is located in:

```text
ansible/
```

Files include:

```text
ansible/
├── ansible.cfg
├── inventory.ini
├── requirements.yml
└── site.yml
```

### `inventory.ini`

The inventory file contains the hosts that Ansible manages.

### `ansible.cfg`

The configuration file defines Ansible settings such as inventory location and SSH behavior.

### `site.yml`

The main playbook automates server configuration and application deployment.

---

# 🔧 Running Ansible

Navigate to the Ansible directory:

```bash
cd ansible
```

Check connectivity with the configured hosts:

```bash
ansible all -m ping
```

Run the main playbook:

```bash
ansible-playbook site.yml
```

The playbook configures the required software and deploys the TravelMemory application.

---

# 🚀 Application Deployment

The TravelMemory application follows the MERN architecture:

```text
React Frontend
      |
      |
      v
Node.js / Express Backend
      |
      |
      v
MongoDB Database
```

The frontend provides the user interface.

The Node.js/Express backend handles API requests and application logic.

MongoDB stores application data.

---

# 🔐 Security Considerations

The infrastructure uses AWS security groups and network segmentation to control access.

The database server is placed in the private subnet where possible.

SSH access should be restricted to trusted IP addresses.

Sensitive information such as:

* AWS credentials
* Private SSH keys
* Database passwords
* Terraform state files
* Environment files containing secrets

should **not** be committed to GitHub.

Example `.gitignore` entries:

```gitignore
# Terraform
.terraform/
*.tfstate
*.tfstate.*
*.tfvars
*.tfvars.json

# Environment files
.env
.env.*

# SSH/private keys
*.pem
*.key
id_rsa
```

---

# 🧪 Verification

After deployment, the infrastructure can be verified using Terraform:

```bash
terraform output
```

Terraform state can be inspected with:

```bash
terraform show
```

Ansible connectivity can be verified with:

```bash
ansible all -m ping
```

The application can then be accessed through the public IP address or configured application endpoint.

---

# 🔄 Deployment Workflow

The overall deployment process is:

```text
Developer
    |
    v
GitHub Repository
    |
    v
Terraform
    |
    v
AWS Infrastructure
    |
    +----------------------+
    |                      |
    v                      v
Public EC2            Private EC2
Application            Database
Server                 Server
    |
    v
Ansible
    |
    v
Server Configuration
    |
    v
TravelMemory Application
    |
    v
Application Verification
```

---

# 📋 Project Workflow

## Step 1 – Clone the Repository

```bash
git clone <your-github-repository-url>
cd TravelMemory-Terraform-Ansible
```

## Step 2 – Configure AWS

Make sure AWS CLI is installed and configured.

Verify AWS authentication:

```bash
aws sts get-caller-identity
```

## Step 3 – Initialize Terraform

```bash
cd terraform
terraform init
```

## Step 4 – Validate Terraform

```bash
terraform validate
```

## Step 5 – Create Infrastructure

```bash
terraform plan
terraform apply
```

## Step 6 – Configure Ansible Inventory

Update:

```text
ansible/inventory.ini
```

with the required EC2 host information.

## Step 7 – Test Ansible Connectivity

```bash
cd ../ansible
ansible all -m ping
```

## Step 8 – Run Ansible Playbook

```bash
ansible-playbook site.yml
```

## Step 9 – Verify Application

Access the application using the public IP address or configured endpoint.

---

# 📊 Infrastructure as Code Benefits

Using Terraform provides several advantages:

* Infrastructure is defined as code.
* AWS resources can be recreated consistently.
* Infrastructure changes can be tracked using Git.
* Manual configuration is reduced.
* Deployment becomes repeatable.
* Infrastructure can be reviewed before applying changes.

Ansible provides:

* Automated server configuration.
* Repeatable application deployment.
* Reduced manual server setup.
* Centralized configuration management.

---

# 📝 GitHub Version Control

The project is maintained using Git and GitHub.

Common Git commands used during development include:

```bash
git status
git add .
git commit -m "Terraform-and-Ansible"
git push origin main
```

The final project source code and infrastructure configuration are maintained in the GitHub repository.

---

# ✅ Project Completion Checklist

* [x] MERN TravelMemory application selected
* [x] AWS CLI configured
* [x] Terraform project initialized
* [x] VPC configured
* [x] Public subnet configured
* [x] Private subnet configured
* [x] Internet Gateway configured
* [x] NAT Gateway configured
* [x] Route tables configured
* [x] Security groups configured
* [x] EC2 infrastructure configured
* [x] IAM configuration added
* [x] SSH key pair configured
* [x] Ansible configuration created
* [x] Ansible inventory configured
* [x] Ansible playbook created
* [x] Application deployed
* [x] Application functionality verified
* [x] Project committed to Git
* [x] Project pushed to GitHub

---

# 🎓 Conclusion

This project demonstrates how a MERN application can be deployed on AWS using modern DevOps practices.

**Terraform** is used to automate AWS infrastructure provisioning, while **Ansible** is used to automate server configuration and application deployment.

The combination of Infrastructure as Code, Configuration Management, AWS cloud services, and GitHub version control provides a repeatable and maintainable deployment workflow for the TravelMemory application.

---

## 👩‍💻 Author

**Sneha Dharne**

### Project

**Deploying a MERN Application through Terraform and Ansible**

### Application

**TravelMemory**

### Cloud Platform

**Amazon Web Services (AWS)**
