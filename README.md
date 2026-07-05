# EC2 Nginx Deployment with Terraform

This project automates the deployment of an Nginx web server on an AWS EC2 instance (Ubuntu 20.04 LTS) using Infrastructure as Code (IaC) principles with Terraform. It provisions a `t2.micro` instance in the default VPC, configures a security group for HTTP and SSH access, and uses a `user_data` script to automatically install Nginx and deploy a custom webpage at boot.

## Project Structure

- `main.tf`: Core Terraform configuration defining the AWS provider, data sources for the default VPC and latest Ubuntu 20.04 AMI, the Security Group, and the EC2 instance.
- `variables.tf`: Contains configuration variables (like the AWS region and instance type) to keep the module flexible.
- `outputs.tf`: Defines the output for the server's public IP address so it can be easily accessed after provisioning.

## Resources Provisioned

1. **AWS Security Group (`nginx_web_sg`)**: 
   - Allows inbound TCP traffic on port 22 (SSH) for remote administration.
   - Allows inbound TCP traffic on port 80 (HTTP) for web access.
   - Allows all outbound traffic (egress).
2. **AWS EC2 Instance (`Terraform-Nginx-Server`)**: 
   - A `t2.micro` Ubuntu 20.04 LTS server launched in the default VPC. 
   - Automatically installs the Nginx web server and replaces the default `index.html` via an automated `user_data` bash script.

---

## Step-by-Step Execution and Proof

The following sections document the exact steps taken to provision, verify, and destroy the infrastructure, along with screenshot proof of successful execution.

> **Note:** Since the output of the respective Terraform commands is large, multiple screenshots have been taken to ensure the complete execution output is displayed.

### Step 1: Initialize Terraform
The first step is to initialize the working directory. This downloads the necessary AWS provider plugins required by the configuration.

**Command Run:**
```bash
terraform init
```

**Execution Proof:**
![Terraform Init Screenshot](./screenshots/step1-init.png)

---

### Step 2: Preview the Infrastructure Plan
Before making any changes, we generate an execution plan. This allows us to review the resources Terraform intends to create (in this case, 1 EC2 instance and 1 Security Group).

**Command Run:**
```bash
terraform plan
```

**Execution Proof:**
![Terraform Plan Screenshot Part 1](./screenshots/step2-plan-part1.png)
![Terraform Plan Screenshot Part 2](./screenshots/step2-plan-part2.png)
![Terraform Plan Screenshot Part 3](./screenshots/step2-plan-part3.png)
![Terraform Plan Screenshot Part 4](./screenshots/step2-plan-part4.png)

---

### Step 3: Apply the Configuration
Once the plan is verified, we apply the configuration to provision the actual resources in the AWS cloud. Terraform handles the API calls to AWS to create the Security Group and EC2 instance.

**Command Run:**
```bash
terraform apply
```
*(Confirmed by typing `yes` at the prompt)*

**Execution Proof:**
![Terraform Apply Screenshot Part 1](./screenshots/step3-apply-part1.png)
![Terraform Apply Screenshot Part 2](./screenshots/step3-apply-part2.png)
![Terraform Apply Screenshot Part 3](./screenshots/step3-apply-part3.png)
![Terraform Apply Screenshot Part 4](./screenshots/step3-apply-part4.png)
![Terraform Apply Screenshot Part 5](./screenshots/step3-apply-part5.png)

---

### Step 4: Verify the Nginx Deployment
After a successful apply, Terraform outputs the `instance_public_ip`. We verified the deployment by navigating to `http://<instance_public_ip>` in a web browser. The server successfully returned the custom HTML content injected via the `user_data` script.

**Custom Content Expected & Received:**
`Welcome to the Terraform-managed Nginx Server on Ubuntu`

**Execution Proof:**
![Nginx Webpage Screenshot](./screenshots/step4-nginx.png)

---

### Step 5: Infrastructure Teardown
To adhere to best practices and prevent unnecessary AWS charges, the infrastructure was fully destroyed after the assignment requirements were met and verified.

**Command Run:**
```bash
terraform destroy
```
*(Confirmed by typing `yes` at the prompt)*

**Execution Proof:**
![Terraform Destroy Screenshot Part 1](./screenshots/step5-destroy-part1.png)
![Terraform Destroy Screenshot Part 2](./screenshots/step5-destroy-part2.png)
![Terraform Destroy Screenshot Part 3](./screenshots/step5-destroy-part3.png)
![Terraform Destroy Screenshot Part 4](./screenshots/step5-destroy-part4.png)