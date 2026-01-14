# Nextcloud Deployment mit Terraform (AWS)

Dieses Projekt erstellt eine vollständige Nextcloud-Umgebung auf AWS bestehend aus:

- **Webserver (Ubuntu + Apache + Nextcloud)**
- **Datenbankserver (Ubuntu + MariaDB)**
- **Security Groups**
- **Automatischer Installation via Cloud-Init**
- **Zufällig generiertes DB-Passwort**

Die Infrastruktur wird vollständig mit Terraform bereitgestellt.

---

## Projektstruktur

m346-nextcloud-terraform/
│
├── main.tf
├── variables.tf
├── outputs.tf
├── terraform.tfvars
│
└── cloud-init/
├── db-cloud-init.yaml
└── web-cloud-init.yaml

