# Day 14 — Final AWS Cloud Engineering Capstone

## Cloud-Ready Restaurant Website — Local Build and AWS Deployment Design

![AWS](https://img.shields.io/badge/AWS-Cloud-FF9900)
![Terraform](https://img.shields.io/badge/Terraform-IaC-844FBA)
![Linux](https://img.shields.io/badge/Linux-Ubuntu-E95420)
![Bash](https://img.shields.io/badge/Bash-Automation-4EAA25)
![Status](https://img.shields.io/badge/Local_Demo-Verified-success)

## Project Overview

This capstone consolidates the technical skills developed throughout my 14-day AWS Cloud Engineer Bootcamp.

The project demonstrates cloud infrastructure design, networking, Infrastructure as Code, Linux administration, security, monitoring, automation, and incident recovery.

The objective is to demonstrate how a locally hosted website could transition into a secure, scalable AWS environment.

## Project Objectives

- Design secure AWS hosting architectures.
- Understand public and private network infrastructure.
- Demonstrate infrastructure provisioning with Terraform.
- Implement automated system health monitoring.
- Diagnose and recover from a controlled service outage.
- Apply security and cost-conscious engineering practices.
- Maintain reproducible technical documentation.

## Architecture 1 — Static Website

**Deployment Status: Proposed Architecture**

```mermaid
flowchart LR
    U["Customer Browser"]

    subgraph AWS["AWS Cloud — Proposed"]
        CF["Amazon CloudFront"]
        S3["Private Amazon S3 Bucket"]
        CW["Amazon CloudWatch"]
        IAM["IAM and Bucket Policy"]

        CF -->|"OAC / Authorized HTTPS"| S3
        CF -.->|"Metrics"| CW
        S3 -.->|"Metrics"| CW
        IAM -.->|"Access Controls"| S3
    end

    U -->|"HTTPS"| CF

    style CF fill:#844FBA,color:#fff
    style S3 fill:#3F8624,color:#fff
    style CW fill:#C2185B,color:#fff
    style IAM fill:#DD344C,color:#fff
```

### Architecture Components

| Component | Responsibility |
|---|---|
| Amazon CloudFront | Content delivery and caching |
| Amazon S3 | Static website file storage |
| Origin Access Control | Authorized CloudFront access to S3 |
| IAM | Administrative access management |
| CloudWatch | Infrastructure and service monitoring |

### Security Design

- Keep S3 Block Public Access enabled.
- Use Origin Access Control with a restricted bucket policy.
- Enforce HTTPS for customer requests.
- Apply least-privilege IAM permissions.
- Enable server-side encryption for stored objects.

### Architecture Tradeoffs

This architecture reduces server administration requirements and is suitable for informational websites.

Storage, requests, monitoring, and content delivery may generate AWS charges.

Server-side application processing is not included.

## Architecture 2 — Dynamic Website

**Deployment Status: Proposed Architecture**

```mermaid
flowchart TB
    U["Customer Browser"]

    subgraph AWS["AWS Cloud — us-east-2"]
        subgraph VPC["Virtual Private Cloud"]
            IGW["Internet Gateway"]
            ALB["Internet-Facing Application Load Balancer"]
            TG["Target Group / Health Checks"]

            subgraph AZ1["Availability Zone 1 — us-east-2a"]
                PUB1["Public Subnet — ALB"]
                subgraph PRIV1["Private Subnet"]
                    EC1["EC2 Web Server"]
                end
            end

            subgraph AZ2["Availability Zone 2 — us-east-2b"]
                PUB2["Public Subnet — ALB"]
                subgraph PRIV2["Private Subnet"]
                    EC2["EC2 Web Server"]
                end
            end

            ASG["Auto Scaling Group"]
            SG["Security Groups"]

            IGW --> ALB
            ALB --- PUB1
            ALB --- PUB2
            ALB --> TG
            TG --> EC1
            TG --> EC2
            ASG -.-> EC1
            ASG -.-> EC2
            SG -.-> ALB
            SG -.-> EC1
            SG -.-> EC2
        end

        CW["Amazon CloudWatch"]
        IAM["IAM Roles and Policies"]

        ALB -.-> CW
        EC1 -.-> CW
        EC2 -.-> CW
        IAM -.-> EC1
        IAM -.-> EC2
    end

    U -->|"HTTPS"| IGW

    style ALB fill:#844FBA,color:#fff
    style TG fill:#844FBA,color:#fff
    style EC1 fill:#FF9900,color:#fff
    style EC2 fill:#FF9900,color:#fff
    style ASG fill:#FF9900,color:#fff
    style CW fill:#C2185B,color:#fff
    style IAM fill:#DD344C,color:#fff
```

### Architecture Components

| Component | Responsibility |
|---|---|
| VPC | Isolated cloud networking environment |
| Public Subnets | Internet-facing load balancer placement |
| Private Subnets | Protected application server placement |
| Internet Gateway | Internet connectivity for public resources |
| Application Load Balancer | Distributes application requests |
| Target Group | Registers targets and performs health checks |
| EC2 | Application hosting and request processing |
| Auto Scaling Group | Maintains and adjusts server capacity |
| Security Groups | Controls permitted network traffic |
| CloudWatch | Metrics and operational monitoring |
| IAM Roles | Temporary workload permissions |

### High Availability Design

The proposed architecture distributes application servers across two Availability Zones.

If one registered EC2 target becomes unhealthy, the load balancer can direct requests to remaining healthy targets.

Auto Scaling can replace unhealthy instances when configured with appropriate health checks.

Availability depends on healthy targets, sufficient capacity, and correct configuration.

### Security Design

- Allow inbound HTTPS traffic to the load balancer.
- Restrict EC2 application traffic to the load balancer security group.
- Place application servers in private subnets.
- Avoid unrestricted public SSH access.
- Use IAM roles and least-privilege permissions.
- Monitor infrastructure health through CloudWatch.

### Architecture Tradeoffs

This design supports server-side application processing and configurable scaling.

Compared with static hosting, it introduces additional infrastructure costs, server maintenance, patching, and operational complexity.

Private instance outbound connectivity, TLS certificates, and application persistence would require additional deployment planning.

## Bootcamp Implementation Summary

| Day | Technical Focus | Implementation Status |
|---|---|---|
| 01 | VPC Networking | Live AWS |
| 02 | Terraform Fundamentals | Local |
| 03 | HTML Webpage | Local |
| 04 | High Availability | Design Only |
| 05 | IAM and Security | AWS Configuration and Review |
| 06 | Linux Administration | Local |
| 07 | GitHub Documentation | Published Portfolio |
| 08 | EC2 and Web Server | Local and Console Review |
| 09 | S3 Static Website | AWS Bucket and Hosting Configuration |
| 10 | CloudWatch Monitoring | Live AWS |
| 11 | Terraform AWS Networking | Deployed and Destroyed |
| 12 | Infrastructure Troubleshooting | Local |
| 13 | Bash Automation | Local |
| 14 | Final Capstone | Local Demo and AWS Design |

## Infrastructure as Code

During Day 11, I used Terraform to provision eight AWS networking resources:

- One VPC.
- One public subnet.
- One private subnet.
- One Internet Gateway.
- Two route tables.
- Two route table associations.

The networking environment used the AWS Ohio region.

### Network Configuration

| Resource | Configuration |
|---|---|
| Region | us-east-2 |
| Availability Zone | us-east-2a |
| VPC CIDR | 10.20.0.0/16 |
| Public Subnet | 10.20.1.0/24 |
| Private Subnet | 10.20.2.0/24 |
| Public Default Route | 0.0.0.0/0 via Internet Gateway |
| Private Internet Route | Not configured |

All eight Terraform-managed resources were subsequently destroyed.

The original configuration was successfully validated again during the capstone.

![Terraform Validation](capstone-terraform-validation.png)

## Operational Demonstration

The capstone demonstration was conducted on Ubuntu WSL using Python 3.14.4.

No additional AWS infrastructure was provisioned.

### 1. Local Web Server

```bash
cd ~/aws-web-practice
python3 -m http.server 8000 --bind 127.0.0.1
```

The website was successfully accessed through:

http://localhost:8000

![Local Web Server](capstone-web-server-success.png)

### 2. Network Connectivity Verification

```bash
ss -tuln | grep ':8000'
curl -I http://127.0.0.1:8000
```

Verified results:

| Metric | Result |
|---|---|
| Protocol | TCP |
| Port | 8000 |
| Listening Address | 127.0.0.1 |
| Connection Status | LISTEN |
| HTTP Response | 200 OK |
| Content Type | text/html |
| Content Length | 573 bytes |

![Network Verification](capstone-network-verification.png)

### 3. Incident Simulation and Recovery

A controlled local service outage was created by terminating the Python web server.

The service failure was identified through network inspection and a failed HTTP connection.

The web server was restarted and successfully returned HTTP 200 OK.

| Incident Stage | Action |
|---|---|
| Identify | Website unavailable |
| Investigate | Inspect listening ports and HTTP connectivity |
| Diagnose | Web server process stopped |
| Remediate | Restart Python web server |
| Validate | Confirm listening port and HTTP 200 OK |
| Document | Record recovery evidence |

![Service Recovery](capstone-service-recovery.png)

Detailed recovery procedures are documented in the [Troubleshooting Runbook](RUNBOOK.md).

## Automated System Health Monitoring

The Day 13 Bash automation project was reused to perform system health checks.

```bash
cd ~/aws-cloud-bootcamp/day-13-bash-automation
bash -n health-monitor.sh && bash health-monitor.sh
```

### Monitoring Results

Captured on December 3, 2026.

| Metric | Observed Result | Status |
|---|---|---|
| Estimated Memory Utilization | 7% | Healthy |
| Root Filesystem | 1% | Healthy |
| Windows Storage | 60% | Healthy |
| Temporary Filesystem Path | 1% | Healthy |
| Available Memory | 7.1 GiB | Recorded |
| Swap Utilization | 0% | Recorded |
| One-Minute Load Average | 0.10 | Recorded |
| System Uptime | 2 days, 2 hours, 42 minutes | Recorded |

### Monitoring Thresholds

- Warning: 80% utilization.
- Critical: 90% utilization.
- Healthy: Below 80% utilization.

All four evaluated utilization checks returned healthy status.

![System Health Monitoring](capstone-health-monitor-success.png)

These results represent a local system snapshot, not production AWS performance or an application uptime guarantee.

## CloudWatch Observability

The Day 10 AWS monitoring exercise included:

- Reviewing Amazon S3 storage metrics.
- Configuring a CloudWatch alarm.
- Investigating incorrect alarm conditions.
- Correcting the alarm configuration.
- Verifying the alarm returned to OK status.
- Removing the training alarm.

The alarm was configured to monitor the S3 NumberOfObjects metric against a threshold of 10 objects.

## Security Best Practices

Security principles practiced or incorporated into the proposed designs include:

- Multi-factor authentication.
- Least-privilege IAM access.
- Temporary AWS authentication credentials.
- Public and private subnet separation.
- Restricted network access.
- Private S3 object storage.
- Infrastructure configuration validation.
- Exclusion of credentials and Terraform state files from public repositories.

## Cost Management

The capstone uses local execution and proposed AWS architectures to avoid provisioning unnecessary cloud infrastructure.

Additional AWS infrastructure provisioned during Day 14: None.

The Terraform-managed networking resources created during Day 11 were destroyed after verification.

Existing AWS resources and account charges require separate billing and resource review.

No financial savings or production performance improvements are claimed without supporting measurements.

## Related Technical Projects

- [Day 08 — EC2 and Web Server](../day-08-ec2-web-server/)
- [Day 09 — S3 Static Website](../day-09-s3-static-website/)
- [Day 10 — CloudWatch Monitoring](../day-10-cloudwatch-monitoring/)
- [Day 11 — Terraform AWS Networking](../day-11-terraform-networking/)
- [Day 12 — Infrastructure Troubleshooting](../day-12-troubleshooting/)
- [Day 13 — Bash Automation](../day-13-bash-automation/)
- [Complete Bootcamp Portfolio](../README.md)

## Project Limitations

- The capstone website runs locally on Ubuntu WSL.
- The CloudFront and ALB architectures are proposed designs.
- No production EC2 application was deployed.
- The S3 training bucket was configured for website hosting but was not publicly accessible.
- Multi-AZ failover and Auto Scaling were studied through architecture design rather than live testing.
- The Bash script is a local monitoring tool, not a production monitoring agent.
- No production load testing or availability benchmarking was performed.

## Future Improvements

- Deploy the proposed static website architecture after reviewing AWS pricing.
- Implement the proposed multi-AZ application architecture.
- Extend infrastructure automation using Terraform.
- Implement automated application availability monitoring.
- Improve logging, alerting, and operational runbooks.

## Technologies Used

- Amazon Web Services
- Amazon VPC
- Amazon S3
- Amazon CloudWatch
- AWS IAM
- AWS CLI
- Terraform
- Ubuntu Linux / WSL
- Bash
- Python
- HTML
- GitHub
- Mermaid

## Conclusion

This capstone demonstrates foundational cloud engineering skills across infrastructure design, networking, security, automation, monitoring, troubleshooting, and technical documentation.

The project emphasizes reproducible technical work, accurate deployment reporting, operational reliability, and responsible cloud resource management.

---

**AWS Cloud Engineer Bootcamp | Day 14 Capstone**
