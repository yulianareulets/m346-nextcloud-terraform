# Nextcloud on AWS with Terraform

Terraform creates two servers on AWS and prepares Nextcloud on them: a web server with Apache and PHP, and a separate database server with MariaDB. Cloud-init installs the software on first boot.

School project from module 346 of my IT apprenticeship.

## Architecture

```mermaid
flowchart LR
    U[User] -->|HTTP 80| W[Web server<br/>Ubuntu, Apache, Nextcloud]
    A[Admin] -->|SSH 22, own IP only| W
    W -->|MySQL 3306| D[(Database server<br/>Ubuntu, MariaDB)]
```

## Security

- Security groups open port 3306 to the web server only.
- SSH is only allowed from the IP range you set.
- The database password is randomly generated and never stored in the code.
- The disks are encrypted.

## Usage

You need Terraform, an AWS account with credentials set up, and an EC2 key pair.

```bash
cp terraform.tfvars.example terraform.tfvars   # adjust the values
terraform init
terraform plan
terraform apply
```

After a few minutes, open the address shown as `web_url` and complete the setup wizard. Get the database details with `terraform output` and `terraform output -raw db_password`.

> **Costs:** The servers can cost money. Delete everything after testing with `terraform destroy`.

## Structure

| File | Purpose |
|---|---|
| `main.tf` | Servers, security groups, password |
| `variables.tf` | Configurable values |
| `outputs.tf` | Address and database details |
| `cloud-init/` | Software installation on first boot |

## Limitations and next steps

- HTTP only. Real data needs a domain and HTTPS.
- The database server is in the default network. A private subnet would be better.
- The password is stored in the Terraform state. A team should keep the state in encrypted remote storage.
