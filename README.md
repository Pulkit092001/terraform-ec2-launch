# Terraform EC2 Launch

This project demonstrates how to launch an Amazon EC2 instance on AWS using Terraform.

## 🚀 Overview
The goal of this project is to showcase Infrastructure as Code (IaC) by provisioning AWS resources using Terraform instead of manual steps through the AWS Console.

## 🛠️ Technologies Used
- AWS (EC2, Security Groups, Key Pair)
- Terraform
- Git & GitHub

## 📦 Resources Created
- EC2 Instance (Free Tier eligible)
- Security Group (SSH & HTTP access)
- Key Pair for secure login
- Default VPC

## 🔄 AMI Automation
Instead of using a static AMI ID, this project uses a Terraform data source to automatically retrieve the latest 
Amazon Linux AMI. This approach ensures:

- Always using the most recent and secure AMI
- No manual updates when AMI IDs change
- Better portability across AWS regions

This follows Infrastructure as Code best practices.
