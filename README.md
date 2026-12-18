# Cloud Terraform VPC Lab (AWS IaC)

[![CI - Validação Terraform](https://github.com/EnricoTMC/cloud-terraform-vpc-lab/actions/workflows/ci.yml/badge.svg)](https://github.com/EnricoTMC/cloud-terraform-vpc-lab/actions/workflows/ci.yml)

Projeto modular de **Infraestrutura como Código (IaC)** com **Terraform** para provisionar uma base de rede segura na **AWS**: **VPC**, **sub-redes públicas e privadas distribuídas em múltiplas Zonas de Disponibilidade (AZs)**, **Internet Gateway**, **Security Groups com princípio do menor privilégio** e **bucket S3 privado** com criptografia, versionamento e política de retenção (**FinOps**).

> **Validação sem custo:** toda a estrutura é validada automaticamente via **GitHub Actions** (`terraform fmt` + `terraform init -backend=false` + `terraform validate`) sem necessidade de credenciais ou provisionamento pago na AWS.

---

## Arquitetura Provisionada

```mermaid
flowchart TB
    INT["Internet"] --> IGW["Internet Gateway"]
    subgraph VPC["VPC (10.0.0.0/16) — sa-east-1"]
      IGW --> RT_PUB["Route Table Pública\n0.0.0.0/0 -> IGW"]
      subgraph PUB["Sub-redes Públicas (2 AZs)"]
        PUB1["Public Subnet 1\n10.0.1.0/24 (sa-east-1a)"]
        PUB2["Public Subnet 2\n10.0.2.0/24 (sa-east-1b)"]
        SG_WEB["SG Web (80/443)"]
        SG_ADM["SG Admin (SSH apenas admin_cidr)"]
      end
      subgraph PRIV["Sub-redes Privadas (2 AZs — Sem IP Público)"]
        PRIV1["Private Subnet 1\n10.0.11.0/24 (sa-east-1a)"]
        PRIV2["Private Subnet 2\n10.0.12.0/24 (sa-east-1b)"]
        SG_APP["SG App Privada (8080 apenas do SG Web)"]
      end
      RT_PUB --> PUB
      SG_WEB --> SG_APP
    end
    S3["Bucket S3 Privado (Backups)\nPublic Access Block + AES256 + Versionamento + Lifecycle"]
```

---

## Boas Práticas Aplicadas

- **Arquitetura Modular:** separação clara em `modules/network`, `modules/security` e `modules/storage`, facilitando reutilização entre ambientes (`dev`, `staging`, `prod`).
- **Segmentação de Rede:** sub-redes públicas e privadas em 2 AZs (`sa-east-1a` e `sa-east-1b`), com `map_public_ip_on_launch = false` nas sub-redes privadas.
- **Princípio do Menor Privilégio:**
  - SSH (`22`) nunca aberto para `0.0.0.0/0` — restrito via variável `admin_cidr`;
  - Camada de aplicação privada (`8080`) aceita tráfego **exclusivamente** referenciando o Security Group da camada web (`SG-to-SG`).
- **Hardening de Storage (S3):** bloqueio total de acesso público (`aws_s3_bucket_public_access_block`), versionamento habilitado, criptografia `AES256` em repouso e ciclo de vida para expirar versões antigas (controle de custo).
- **Governança de Tags:** `default_tags` no provider garantindo rastreabilidade (`Project`, `Environment`, `ManagedBy`).

---

## Estrutura do Repositório

```text
cloud-terraform-vpc-lab/
├── .github/workflows/
│   └── ci.yml                    # CI automático: terraform fmt -check + validate
├── modules/
│   ├── network/                  # VPC, IGW, sub-redes públicas/privadas e route tables
│   ├── security/                 # Security Groups (web, admin SSH restrito, app privada)
│   └── storage/                  # Bucket S3 privado com criptografia, versionamento e lifecycle
├── main.tf                       # Composição dos módulos
├── variables.tf                  # Variáveis com validação de ambiente
├── outputs.tf                    # Outputs de VPC, subnets, Security Groups e S3 ARN
├── providers.tf                  # Provider AWS com default_tags
├── versions.tf                   # Pinning de versão do Terraform e provider AWS
├── terraform.tfvars.example      # Exemplo de preenchimento de variáveis
└── LICENSE
```

---

## Como Validar Localmente (Custo Zero)

```bash
# 1. Clone o repositório
git clone https://github.com/EnricoTMC/cloud-terraform-vpc-lab.git
cd cloud-terraform-vpc-lab

# 2. Copie o exemplo de variáveis (opcional)
cp terraform.tfvars.example terraform.tfvars

# 3. Verifique formatação, inicialize módulos e valide a sintaxe (sem precisar de conta AWS)
terraform fmt -check -recursive
terraform init -backend=false
terraform validate
```

Para simular o plano real em uma conta AWS configurada (`aws configure`):

```bash
terraform init
terraform plan -var-file="terraform.tfvars"
```

---

## Autor

**Enrico Táfnes Maia Cirino** — Sistemas de Informação | Infraestrutura de TI, Cloud & DevOps  
[LinkedIn](https://www.linkedin.com/in/enrico-tafnes) · [GitHub](https://github.com/EnricoTMC)
