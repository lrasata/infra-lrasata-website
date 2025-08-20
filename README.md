# Infrastructure of my portfolio website managed with Terraform on AWS

# Overview
This repository manages the infrastructure for my portfolio [lrasata-website](https://github.com/lrasata/lrasata-website) using **Terraform** on **AWS**.

The app is a **single‑page static site** built to a dist/ folder and deployed to an S3 bucket. 
**A CloudFront distribution** sits in front as a global CDN. The **S3 bucket** is private and only accessible by CloudFront via 
Origin Access Control (OAC).

<img src="docs/full-diagram.png" alt="trip-planner-infrastructure">


# Architecture
## Core
- S3 bucket for static assets (versioned, private, block public access)
- CloudFront distribution (IPv6, compression, HTTPS, WAF optional)
- CloudFront OAC (SigV4 signed origin requests)
- WAFv2 Web ACL attached to the distribution
- *ACM certificate (us‑east‑1) for a custom domain (e.g., www.example.com)* -> **optional** if using the default CloudFront domain
- CloudWatch + SNS for alarms/notifications

## Notes
Because the site is a single page, CloudFront’s `default_root_object = "index.html"` is sufficient. No error‑page rewrites are required.

# Key Attributes
**Security**
- S3 bucket is private; all public access blocked.
- CloudFront Origin Access Control (OAC) signs all origin requests, ensuring only CloudFront can read from S3.

**Scalability**
- CloudFront caches content globally for low-latency delivery.
- S3 automatically scales storage and request handling with no manual intervention.

**Reliability**
- CloudFront + S3 provide highly available, fault-tolerant static hosting.
- HTTPS everywhere (ACM certificate via CloudFront).

**Maintainability**
- S3 versioning enables simple rollback of static assets.
- Terraform codifies the entire stack for repeatable deployments.

**Monitoring**
- Optional CloudWatch alarms (with SNS) for:
    - High CloudFront 5xx errors
    - *Origin errors from S3* (TODO)
    - *Cache hit/miss patterns* (TODO)
