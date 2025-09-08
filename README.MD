# Multi-Cloud Web Server Deployment with Terraform (AWS & GCP)

This project demonstrates the use of **Terraform** to provision web servers on both **Amazon Web Services (AWS)** and **Google Cloud Platform (GCP)** in a unified, automated way, following Infrastructure as Code (IaC) best practices.

---

## Table of Contents

- [Overview](#overview)
- [Architecture](#architecture)
- [Directory Structure](#directory-structure)
- [1. Prerequisites](#1-prerequisites)
- [2. AWS & GCP Setup](#2-aws--gcp-setup)
- [3. Project Initialization](#3-project-initialization)
- [4. Module Design](#4-module-design)
- [5. Variable & Provider Configuration](#5-variable--provider-configuration)
- [6. Running Terraform](#6-running-terraform)
- [7. Outputs & Verification](#7-outputs--verification)
- [8. Troubleshooting](#8-troubleshooting)
- [9. Cleanup](#9-cleanup)

---

## Overview

This Terraform project provisions:
- An **EC2 instance** (Nginx web server) in AWS, in a user-specified VPC and Subnet.
- A **Compute Engine instance** (Nginx web server) in GCP, in a user-specified project/zone.
- Both resources are publicly accessible and can be independently validated.

---

## Architecture

+----------------+ +-----------+
| Terraform CLI | ---> | Providers |
+----------------+ +-----------+
|
v
+---------------------+ +------------------+
| AWS: EC2 Webserver | | GCP: Compute VM |
+---------------------+ +------------------+
| (outputs) | (outputs)
v v
Public IP (browser test) Public IP (browser test)

---

## Directory Structure

EL-p2/
├── main.tf # Root module invoking AWS & GCP modules
├── providers.tf # Provider configs for AWS & GCP
├── variables.tf # Shared variables for modules
├── terraform.tfvars # Actual values for variables
├── modules/
│ ├── aws-webserver/ # AWS EC2 provisioning logic
│ └── gcp-webserver/ # GCP Compute provisioning logic
├── outputs.tf # Output declarations
└── README.md

---

## 1. Prerequisites

- **AWS Account:** Free Tier eligible, user with EC2/VPC permissions
- **GCP Account:** Free Tier eligible, service account with Compute permissions
- **Terraform**: Version ≥ 1.0
- **AWS CLI & gcloud CLI:** Optional for credential testing

---

## 2. AWS & GCP Setup

### AWS

- **IAM User Created** for programmatic access (`terraform-user`)
- Granted permissions: at least `AmazonEC2FullAccess`
- Configured locally via `aws configure` (credentials/region set to `ap-south-1`)
- Verified with `aws sts get-caller-identity`

### GCP

- **Service Account Created** in GCP IAM, downloaded JSON key
- Service account has `Compute Admin` rights
- JSON credentials file referenced in `providers.tf` or environment variable

---

## 3. Project Initialization

- Cloned and entered the `EL-p2` project directory
- Laid out terraform files as described above
- AWS and GCP modules were created under `/modules`
- Variable defaults set for IDs, regions, zones, and instance tags

---

## 4. Module Design

### AWS Module

- Creates `aws_instance` for Nginx web server
- Allows AMI (Ubuntu 24.04 LTS) and instance type to be set via variables
- Handles security group allowing inbound SSH (22) & HTTP (80)
- Outputs instance public IP and DNS

### GCP Module

- Creates `google_compute_instance` for Nginx web server
- Zone, machine type, and image configurable
- Opens firewall for HTTP traffic
- Outputs external IP

---

## 5. Variable & Provider Configuration

- Declared variables in `variables.tf`; values set via `terraform.tfvars` for
  - VPC & Subnet IDs (AWS)
  - GCP Project, Region, Zone
  - Tags, AMIs, machine types as needed
- Configured providers in `providers.tf` for both AWS and Google (specifying credentials and regions)

---

## 6. Running Terraform

After verifying credentials and project files, the following commands were executed:

terraform init # Downloaded providers and initialized modules
terraform plan # Previewed resources to be created
terraform apply # Deployed resources -- confirmed with 'yes'

No syntax/config errors. Resource creation proceeded in both clouds.

---

## 7. Outputs & Verification

After a successful apply, Terraform provided outputs:

- **AWS EC2 public IP** (e.g., `http://15.207.108.137/`)
    - Verified Nginx responds over HTTP from a browser or curl.
- **GCP Compute external IP** (e.g., `http://34.xxx.xxx.xxx/`)
    - Verified Nginx responds.

Validated instances appear in respective cloud consoles with correct configuration/network.

---

## 8. Troubleshooting

Common issues encountered & addressed:
- **SSH/Nginx connectivity:** Ensured security group/firewall rules allowed inbound 22/80.
- **Credentials:** Fixed issues with provider setup and `aws configure`.
- **Instance failure:** Checked EC2/VM logs via console system logs.
- **Outputs:** Corrected output blocks and module wiring for accurate reporting.

---

## 9. Cleanup

To avoid cloud costs:
terraform destroy

This removes all managed resources from both AWS and GCP.

---
