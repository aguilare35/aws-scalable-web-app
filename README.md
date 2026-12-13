# AWS Scalable Web Application

**Author:** Eduardo Aguilar

## Project Overview

This project demonstrates three ways to deploy a scalable web application using Amazon Web Services (AWS): manual EC2 deployment, AWS Elastic Beanstalk, and AWS CloudFormation.

The application uses Apache on Amazon Linux 2023 and displays a basic webpage. Each deployment demonstrates AWS infrastructure, load balancing, health checks, and scalability.

## AWS Services Used

- **Amazon EC2:** Hosts the web application.
- **Application Load Balancer:** Distributes incoming traffic across instances.
- **Target Groups:** Monitor instance health and route traffic.
- **Auto Scaling Groups:** Maintain the desired number of EC2 instances.
- **Launch Templates:** Define instance settings and startup scripts.
- **Elastic Beanstalk:** Simplifies application deployment and infrastructure management.
- **CloudFormation:** Creates infrastructure using YAML templates.
- **CloudWatch:** Supports monitoring and alarms.


## Architecture Diagram

The project uses a load-balanced architecture across two Availability Zones.

```mermaid
flowchart TB
    U[Users] --> ALB[Application Load Balancer]
    ALB --> TG[Target Group]
    TG --> EC1[EC2 Instance - AZ 1]
    TG --> EC2[EC2 Instance - AZ 2]
    ASG[Auto Scaling Group] -. Maintains capacity .-> EC1
    ASG -. Maintains capacity .-> EC2
    LT[Launch Template] --> ASG
    CF[CloudFormation] -. Creates infrastructure .-> ALB
    CF -. Creates infrastructure .-> ASG
```


## Deployment Methods

### Part A: Manual EC2 Deployment
Created a Launch Template, Application Load Balancer, Target Group, and Auto Scaling Group. Deployed the application across two Availability Zones and tested automatic instance replacement.

### Part B: Elastic Beanstalk
Deployed the application using Elastic Beanstalk with a load-balanced environment. Configured a minimum of two instances and deployed a second application version.

### Part C: CloudFormation
Used a YAML template to automatically create the load balancer, security groups, Target Group, Launch Template, and Auto Scaling Group. Verified successful stack creation and application access.

## Repository Contents

- `aws-cloudformation-part-c.yaml` – CloudFormation infrastructure template.
- `launch-template-user-data.sh` – EC2 startup script.
- `evidence/` – Screenshots documenting the three deployments.

## What I Learned

- Deploying web applications using Amazon EC2.
- Configuring load balancing and Auto Scaling.
- Monitoring instance health.
- Deploying applications with Elastic Beanstalk.
- Automating infrastructure using CloudFormation.
- Understanding scalable and highly available AWS architectures.

## Resource Cleanup

After completing and testing all three deployments, I deleted the CloudFormation stack, terminated the Elastic Beanstalk environment, and removed the Part A Auto Scaling Group, Load Balancer, Target Group, and Launch Template. I also terminated all EC2 instances and deleted the EBS snapshots. The Elastic Beanstalk S3 bucket could not be deleted because AWS denied the delete request.

## AI Use Note

AI tools were used to assist with explanations, troubleshooting, documentation, and improving project organization. All AWS deployments and testing were performed as part of the project.

## Author

Eduardo Aguilar
