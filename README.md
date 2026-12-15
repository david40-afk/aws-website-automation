# aws-website-automation
Automated website deployment using Bash, Git and AWS EC2


A practical Cloud Engineering project demonstrating how to version, deploy, monitor, and back up a website using Git, Bash scripting, AWS EC2, and Amazon S3.

1. Project Overview

The goal of this project was to automate the deployment and maintenance of a simple website on an AWS EC2 Ubuntu server.

The project uses:

Git and GitHub for source control and release management.

Bash scripts to automate server setup, deployment, health checks, and backups.

Amazon EC2 to host the website.

Apache2 as the web server.

Amazon S3 to store website backup archives.

IAM roles and policies to grant the EC2 instance limited S3 permissions.

Cron to schedule automatic backups.

2. Architecture

Developer
   |
   | Git push / Pull Request
   v
GitHub Repository
   |
   | Deploy script
   v
AWS EC2 - Ubuntu 24.04
   |
   | Apache2
   v
Public Website (HTTP)
   |
   | Backup script
   v
Amazon S3 Backup Bucket

The EC2 instance runs inside a custom VPC and public subnet. An Internet Gateway and route table provide internet connectivity.

3. AWS Resources

Resource

Configuration

AWS Region

Europe (Stockholm) - eu-north-1

VPC

aws-website-vpc

VPC CIDR

10.0.0.0/16

Public Subnet

aws-website-public-subnet

Subnet CIDR

10.0.1.0/24

Internet Gateway

aws-website-igw

Route Table

aws-website-public-rt

Security Group

aws-website-sg

EC2 Operating System

Ubuntu Server 24.04 LTS

EC2 Instance Type

t3.micro

Web Server

Apache2

S3 Bucket

aws-website-backups-david-2026

IAM Role

aws-website-backup-role

Network and security configuration

The security group allows:

HTTP traffic on TCP port 80 from 0.0.0.0/0.

SSH traffic on TCP port 22 from the administrator's IP address.

Outbound IPv4 traffic.

The EC2 instance uses an IAM role instead of stored AWS access keys.

The role grants the S3 permissions required by the backup workflow:

s3:ListBucket on the backup bucket.

s3:PutObject on objects in the backup bucket.

The S3 bucket has Block Public Access enabled.

4. Repository Structure

aws-website-automation/
├── README.md
├── .gitignore
├── site/
│   └── index.html
├── scripts/
│   ├── setup.sh
│   ├── deploy.sh
│   ├── healthcheck.sh
│   └── backup.sh
└── docs/
    └── screenshots/

5. Bash Automation Scripts

setup.sh

Installs the required server packages when needed, enables Apache2, and starts the web server.

deploy.sh

Deploys a selected Git branch or release tag to /var/www/html, backs up the existing website files, copies the new website files, and restarts Apache2.

Example:

./scripts/deploy.sh v1.1

healthcheck.sh

Checks whether the website responds with HTTP status 200, records the result in a health log, and attempts to restart Apache2 if the check fails.

Example:

./scripts/healthcheck.sh

backup.sh

Creates a compressed archive of the website files, uploads it to the configured S3 bucket, verifies that the object exists, and removes the local archive after successful upload.

Example:

./scripts/backup.sh aws-website-backups-david-2026

6. Git and GitHub Workflow

The project used feature branches and pull requests to manage changes.

The workflow included:

Creating feature branches.

Making focused commits.

Pushing feature branches to GitHub.

Opening pull requests.

Reviewing and merging changes into main.

Creating release tags.

Releases tested:

v1.0 — initial website release.

v1.1 — improved backup and health-check scripts.

The v1.0 release was deployed again to test rollback, followed by deployment of v1.1.

7. Deployment and Testing

The website was deployed to the EC2 instance and tested in a web browser using its public IPv4 address.

The health-check script returned:

OK: Website is responding.

A direct HTTP check also returned:

HTTP Status: 200

Both the v1.0 and v1.1 deployments were tested.

8. S3 Backup Testing

The backup script was executed against the S3 bucket.

The terminal confirmed:

Website archive created successfully.

Archive uploaded to S3.

S3 object verification succeeded.

Local archive removed.

Backup process completed.

Automatic backups were also observed in the cron log. Backups were successfully created and uploaded on December 13 and December 14, 2026.

9. Cron Automation

The backup was scheduled using the Ubuntu user's crontab:

0 2 * * * /home/ubuntu/aws-website-automation/scripts/backup.sh aws-website-backups-david-2026 >> /home/ubuntu/backup-cron.log 2>&1

The EC2 server uses UTC, so this schedule runs at 02:00 UTC (03:00 in Nigeria).

The cron service was confirmed active, and the backup script was tested in a cron-like environment. Successful backup output was recorded in /home/ubuntu/backup-cron.log.

10. Screenshots and Evidence

Add the project screenshots to screenshots/ and keep these filenames consistent with the images.

Screenshot

Suggested filename

Website displayed in browser

website-live.png

EC2 instance running

ec2-instance.png

VPC and networking configuration

vpc-networking.png

Security group inbound rules

security-group.png

S3 backup objects

s3-backups.png

Successful backup execution

backup-success.png

Cron schedule and backup log

cron-backup.png

GitHub pull requests and releases

github-releases.png

v1.0 rollback and v1.1 deployment

deployment-rollback.png

Example of displaying a screenshot in this README:

![Website running in browser](screenshots/website-live.png)

11. Security Practices

Private SSH key files (.pem) must never be committed.

AWS access keys and passwords must not be stored in the repository.

EC2 uses an IAM instance role for S3 access.

SSH access is restricted to the administrator's IP address.

S3 Block Public Access remains enabled.

IAM permissions follow the principle of least privilege.

12. Cleanup

After collecting the project evidence and saving the final documentation, the AWS resources created for this assignment will be removed to prevent unnecessary ongoing charges.

Cleanup includes the EC2 instance, associated networking resources, security group, IAM resources, and S3 bucket and its backup objects.

13. Learning Outcomes

Through this project, I practised:

Linux and Bash scripting.

Git branching, commits, pull requests, and release tags.

AWS VPC and networking configuration.

EC2 provisioning and Apache web hosting.

IAM roles and least-privilege permissions.

S3 object storage and automated backups.

Cron scheduling.

Website health checks and deployment rollback.

Basic cloud security and resource cleanup.

14. Project Repository

GitHub: https://github.com/david40-afk/aws-website-automation

Project: Automate, Version and Deploy a Website on AWS
Platform: Amazon Web Services
Operating System: Ubuntu Server 24.04 LTS
Automation: Bash
Version Control: Git and GitHub