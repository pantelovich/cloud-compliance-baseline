![AWS](https://img.shields.io/badge/AWS-orange?style=for-the-badge&logo=amazonaws)
![CLOUD](https://img.shields.io/badge/CLOUD-blue?style=for-the-badge&logo=icloud)
![TERRAFORM](https://img.shields.io/badge/TERRAFORM-844FBA?style=for-the-badge&logo=terraform)
![SECURITY](https://img.shields.io/badge/SECURITY-gray?style=for-the-badge&logo=datadog)
![COMPLIANCE](https://img.shields.io/badge/COMPLIANCE-0B874B?style=for-the-badge)

# Cloud Compliance Baseline (AWS Config + Security Hub)

A hands-on baseline that **enforces and monitors** core cloud security controls using **AWS Config** and **Security Hub**.  
It evaluates resources against best practices (no public S3, encrypted volumes, MFA on root, restricted SSH) and sends **alerts** for any drift from policy. Optional **auto-remediation** closes issues automatically.

---

## Why This Project Matters
- **Real-world relevance:** mirrors enterprise governance and compliance work.  
- **Job-ready skills:** policy as code, continuous evaluation, alerting & remediation.  
- **Completes the picture:** from detection/response to **prevention & guardrails**.

---

## Architecture Overview
```mermaid
flowchart TD
  Resources[Cloud Resources] --> Config[AWS Config Rules]
  Config --> Findings[Noncompliant Findings]
  Findings --> SNS[SNS Alerts]
  Findings --> SecHub[Security Hub Dashboard]
  Findings -->|Optional| Remediation[SSM Automation: Auto-Remediate]
```

## What's Included

AWS Config with key managed rules:
- `s3-bucket-public-read-prohibited`
- `s3-bucket-public-write-prohibited`
- `ebs-encrypted-volumes`
- `iam-root-access-key-check`
- `root-account-mfa-enabled`
- `restricted-ssh`

Security Hub enabled (foundational checks visible in a single dashboard).

SNS topic + email subscription for noncompliance alerts.

(Optional) SSM Automation for auto-remediation on specific rules (e.g., block public S3).

## Deployment

### Prerequisites
- AWS CLI configured
- Terraform ≥ 1.5
- An email to subscribe to SNS alerts

### Steps
```bash
git clone https://github.com/pantelovich/cloud-compliance-baseline.git
cd cloud-compliance-baseline/infra

terraform init
terraform apply -auto-approve
```

### Outputs
- `sns_topic_arn` – subscribe your email to receive alerts
- Security Hub and Config will begin evaluating resources automatically

## Testing the Baseline

1. **Create a test S3 bucket and make it public** → Config should flag noncompliance; you'll receive an SNS alert.

2. **Launch an EC2 with unencrypted EBS** → flagged by `ebs-encrypted-volumes`.

3. **(If root user exists) ensure MFA is enabled**; otherwise you'll see a finding.

## What I Learned

- How to codify security policy with AWS Config rules.
- How to centralize findings in Security Hub for visibility.
- How to wire alerting and optional auto-remediation.
- How governance complements detection and incident response.

## Future Improvements

- Forward findings to a SIEM (Elastic/Splunk) via Firehose.
- Add tagging compliance (mandatory tags), budget alarms.
- Multi-account rollout with Organizations & delegated admin.

---

## Project Structure
```
cloud-compliance-baseline/
├─ infra/
│  ├─ main.tf
│  ├─ variables.tf
│  └─ outputs.tf
└─ README.md
```

## Configuration Options

### Variables
- `aws_region`: AWS region for deployment (default: eu-west-1)
- `alert_email`: Email address for compliance alerts (optional)
- `project_name`: Project name for resource tagging
- `environment`: Environment name (dev, staging, prod)

### Customization
You can easily extend this baseline by:
1. Adding more AWS Config rules in `main.tf`
2. Configuring additional SNS subscriptions
3. Implementing SSM Automation for auto-remediation
4. Adding custom Lambda functions for complex compliance checks

## Security Considerations

This baseline implements fundamental security controls but should be customized based on your organization's specific requirements:

- **Data Classification**: Ensure sensitive data is properly tagged and protected
- **Access Controls**: Implement least-privilege access patterns
- **Network Security**: Consider additional VPC and security group rules
- **Monitoring**: Integrate with existing SIEM/SOAR platforms

## Troubleshooting

### Common Issues
1. **Config Recorder not starting**: Ensure IAM permissions are correct
2. **SNS alerts not received**: Check email subscription confirmation
3. **Security Hub findings delayed**: Allow 24-48 hours for initial evaluation

### Support
For issues or questions, please open an issue in the repository or refer to the AWS documentation for AWS Config and Security Hub.

## License

This project is licensed under the MIT License - see the LICENSE file for details.
