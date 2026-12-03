# Infrastructure Troubleshooting Runbook

## 1. Purpose

This runbook documents repeatable procedures for
identifying, diagnosing, resolving, and validating
infrastructure and application incidents.

The procedures combine practical exercises performed
during the AWS Cloud Engineer Bootcamp with proposed
AWS troubleshooting scenarios.

## 2. Incident Response Lifecycle

```mermaid
flowchart TD
    A[Identify] --> B[Investigate]
    B --> C[Diagnose]
    C --> D[Remediate]
    D --> E[Validate]
    E --> F[Document]
```

| Stage | Responsibility |
|---|---|
| Identify | Recognize the service disruption |
| Investigate | Collect relevant technical evidence |
| Diagnose | Determine the root cause |
| Remediate | Implement an appropriate fix |
| Validate | Confirm service recovery |
| Document | Record findings and corrective actions |

## 3. Incident: Web Server Unavailable

**Classification:** Tested locally on Ubuntu WSL.

### Symptoms

- Website fails to load.
- HTTP connection fails.
- Expected application port may not be listening.

### Investigation

```bash
ss -ltnp | grep ':8000'
curl --max-time 5 http://127.0.0.1:8000
```

### Diagnosis

If the expected port is not listening, investigate
whether the application process has stopped.

During the capstone, the Python web server was
intentionally terminated to simulate an outage.

### Remediation

```bash
cd ~/aws-web-practice
python3 -m http.server 8000 --bind 127.0.0.1
```

### Validation

From a separate terminal:

```bash
ss -tuln | grep ':8000'
curl -I http://127.0.0.1:8000
```

Expected results:

- Port 8000 is listening.
- HTTP response returns 200 OK.
- Website loads successfully.

### Recovery Evidence

![Service Recovery](capstone-service-recovery.png)

## 4. Incident: Linux Permission Denied

**Classification:** Tested locally during Day 12.

### Symptoms

A script cannot be executed because of insufficient
file permissions.

### Investigation

```bash
ls -l health-check.sh
```

### Remediation

If the file is trusted and the owner requires
execution permission:

```bash
chmod u+x health-check.sh
```

### Validation

```bash
./health-check.sh
```

Apply least privilege rather than granting
unrestricted permissions with chmod 777.

## 5. Incident: DNS Resolution Failure

**Classification:** Tested locally during Day 12.

### Investigation

```bash
getent hosts amazon.com
getent hosts nonexistent.invalid
```

### Diagnosis

A failed hostname lookup may indicate an invalid
domain, DNS configuration issue, or connectivity
problem.

### Remediation

- Verify the requested hostname.
- Inspect DNS configuration.
- Verify network connectivity.
- Investigate resolver availability.

### Validation

Repeat the hostname lookup and verify that the
expected valid domain resolves successfully.

## 6. Incident: High Resource Utilization

**Classification:** Local monitoring and simulated
threshold testing.

### Investigation

```bash
uptime
free -h
df -h
top
```

### Automated Monitoring

```bash
cd ~/aws-cloud-bootcamp/day-13-bash-automation
bash -n health-monitor.sh && bash health-monitor.sh
```

### Training Thresholds

| Utilization | Classification |
|---|---|
| Below 80% | Healthy |
| 80% to below 90% | Warning |
| 90% or higher | Critical |

### Remediation

- Identify resource-intensive processes.
- Investigate memory pressure.
- Review disk usage and log growth.
- Remove only confirmed unnecessary files.
- Escalate persistent capacity problems.

Production thresholds should be determined by
workload requirements and operational baselines.

### Validation

Repeat the health monitoring checks and confirm
that the underlying problem has been resolved.

![Health Monitoring](capstone-health-monitor-success.png)

## 7. Incident: Unhealthy EC2 Target

**Classification:** Proposed AWS scenario.
Not tested through a live ALB deployment.

### Investigation

- Inspect target group health status.
- Review health check configuration.
- Verify application listening ports.
- Review security group rules.
- Inspect EC2 status checks.
- Review available CloudWatch metrics and logs.

### Remediation

Correct the identified application, network,
or infrastructure configuration issue.

An appropriately configured Auto Scaling Group
can replace unhealthy instances.

### Validation

- Confirm target health returns to healthy.
- Verify successful application responses.
- Confirm sufficient healthy capacity remains.

## 8. Incident: S3 Access Denied

**Classification:** Observed during Day 9.

### Symptoms

The requested S3 website or object returns
HTTP 403 Access Denied.

### Investigation

- Review S3 Block Public Access settings.
- Inspect bucket policy permissions.
- Verify the requested object exists.
- Confirm the endpoint being accessed.
- Review the intended access architecture.

### Proposed Remediation

For a private S3 origin, use CloudFront with
Origin Access Control and an appropriately
restricted bucket policy.

Do not disable security controls simply to
eliminate an access error.

### Deployment Status

The training bucket remained private.
Public website access was not established.
The CloudFront solution remains a proposed design.

## 9. Incident: Incorrect CloudWatch Alarm

**Classification:** Tested in AWS during Day 10.

### Investigation

- Verify the selected metric.
- Verify the namespace and dimensions.
- Inspect the threshold and comparison operator.
- Review the evaluation period.
- Review missing data treatment.

### Remediation

Correct the alarm configuration to match the
intended monitoring condition.

During the training exercise, the alarm was
corrected to monitor S3 NumberOfObjects with
a threshold of 10 or more objects.

### Validation

The corrected alarm returned to OK status.

The training alarm was subsequently removed.

## 10. Incident: Terraform Configuration Error

**Classification:** Local configuration validation.

### Investigation

```bash
terraform fmt -check
terraform validate
```

### Remediation

- Review the reported configuration errors.
- Correct resource references and syntax.
- Verify provider requirements.
- Review proposed infrastructure changes.

### Validation

```bash
terraform validate
```

Successful validation does not guarantee that
an AWS deployment will succeed.

Review terraform plan before applying changes.

![Terraform Validation](capstone-terraform-validation.png)

## 11. Incident Documentation Template

| Field | Details |
|---|---|
| Incident ID | |
| Date and Time | |
| Affected Service | |
| Symptoms | |
| Investigation | |
| Root Cause | |
| Corrective Action | |
| Validation Results | |
| Preventive Measures | |
| Deployment Environment | |

## 12. Operational Safety

- Never expose credentials or access keys.
- Avoid unrestricted network permissions.
- Review infrastructure changes before applying.
- Do not terminate unidentified processes.
- Verify recovery before closing an incident.
- Review AWS cost implications before deployment.
- Document actual results without unsupported claims.

## Conclusion

This runbook demonstrates a structured approach
to infrastructure troubleshooting, incident
recovery, operational monitoring, and security.

Local exercises and proposed AWS scenarios are
identified separately to maintain accurate
technical documentation.

---

[Return to Capstone](README.md)
