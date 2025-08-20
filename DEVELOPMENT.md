# Instructions for Setting Up Infrastructure with Terraform

## Prerequisites

- Terraform >= 1.3 installed: https://www.terraform.io/downloads.html
- Access to AWS configured
- Build folder `dist/` is copied in the root of the project, it contains the compiled frontend application (lrasata-website).
  - Run `npm run build` in the `lrasata-website` project to generate the `dist/` folder.


## Getting Started

1. Clone the repository:

```bash
git clone https://github.com/lrasata/infra-lrasata-webiste.git
cd infra-lrasata-website
```

2. Initialize Terraform:

````bash
terraform init
````

3. Fromat configuration:

````bash
terraform fmt
````

4. Validate configuration:

````bash
terraform validate
````

5. Choose your environment and plan/apply:

This project uses .tfvars files to handle multiple environments (e.g., dev, staging, prod). 

Example .tfvars files:

````text
# staging.tfvars
region = "eu-central-1"
environment = "staging"
app_name    = "lrasata-webapp"
bucket_name = "lrasata-webapp-bucket"
notification_email = 
````

````text
# prod.tfvars
region = "eu-central-1"
environment = "prod"
app_name    = "lrasata-webapp"
bucket_name = "lrasata-webapp-bucket"
notification_email = 
````

Plan and apply for a specific environment:

````text
terraform plan -var-file="staging.tfvars"
terraform apply -var-file="staging.tfvars"
````

## Important Files

````text
infra-trip-design-app/
├── cloudfront.tf                   
├── cloudfront_cloudwatch_alarm.tf                 
├── cloudfront_waf.tf                 
├── s3.tf    
├── sns.tf     
├── variables.tf                  # Input variables
├── outputs.tf                    # Output values
├── .terraform.lock.hcl           # provider dependency lock
````

## Notes

- Always review the output of terraform plan before applying changes.
- Keep .terraform.lock.hcl committed for consistent provider versions.

## Destroying Infrastructure

To tear down all resources managed by this project:

````bash
terraform destroy -var-file="staging.tfvars"
````

Replace staging.tfvars with the appropriate tfvars environment file.