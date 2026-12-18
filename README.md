# cloud-terraform-vpc-lab

[![CI - Validação Terraform](https://github.com/EnricoTMC/cloud-terraform-vpc-lab/actions/workflows/ci.yml/badge.svg)](https://github.com/EnricoTMC/cloud-terraform-vpc-lab/actions/workflows/ci.yml)

Lab de Terraform na AWS que montei para praticar infraestrutura como código e redes em nuvem. O projeto cria a base de uma VPC separada em sub-redes públicas e privadas (em duas AZs), Security Groups restritos e um bucket S3 privado para backups.

Como é um projeto de estudo e portfólio, toda a validação de formatação e sintaxe roda de graça no GitHub Actions (`terraform fmt` e `terraform validate`), sem precisar deixar recursos pagos rodando na AWS.

## Desenho da rede

```mermaid
flowchart TB
    INT["Internet"] --> IGW["Internet Gateway"]
    subgraph VPC["VPC (10.0.0.0/16) - sa-east-1"]
      IGW --> RT_PUB["Route Table Pública\n0.0.0.0/0 -> IGW"]
      subgraph PUB["Sub-redes Públicas (2 AZs)"]
        PUB1["Public Subnet 1\n10.0.1.0/24 (sa-east-1a)"]
        PUB2["Public Subnet 2\n10.0.2.0/24 (sa-east-1b)"]
        SG_WEB["SG Web (80/443)"]
        SG_ADM["SG Admin (SSH apenas admin_cidr)"]
      end
      subgraph PRIV["Sub-redes Privadas (2 AZs - Sem IP Público)"]
        PRIV1["Private Subnet 1\n10.0.11.0/24 (sa-east-1a)"]
        PRIV2["Private Subnet 2\n10.0.12.0/24 (sa-east-1b)"]
        SG_APP["SG App Privada (8080 apenas do SG Web)"]
      end
      RT_PUB --> PUB
      SG_WEB --> SG_APP
    end
    S3["Bucket S3 Privado (Backups)\nSem acesso público + AES256 + Versionamento + Lifecycle"]
```

## O que foi separado em módulos

- `modules/network`: VPC, Internet Gateway, 2 subnets públicas, 2 subnets privadas (sem IP público automático) e route tables separadas.
- `modules/security`: três Security Groups pensando em menor privilégio. O `sg-web` abre 80/443, o `sg-admin` libera SSH (22) só para o IP definido em `admin_cidr`, e o `sg-private-app` aceita porta 8080 apenas vindo do `sg-web`.
- `modules/storage`: bucket S3 com bloqueio total de acesso público, versionamento ligado, criptografia AES256 e regra de expiração para versões antigas não ficarem acumulando custo.

Os arquivos da raiz (`main.tf`, `variables.tf`, `outputs.tf`, `providers.tf`, `versions.tf`) só juntam os módulos e aplicam tags padrão (`Project`, `Environment`, `ManagedBy`).

## Como validar localmente (sem conta AWS)

```bash
git clone https://github.com/EnricoTMC/cloud-terraform-vpc-lab.git
cd cloud-terraform-vpc-lab

cp terraform.tfvars.example terraform.tfvars

terraform fmt -check -recursive
terraform init -backend=false
terraform validate
```

Se quiser rodar contra uma conta AWS real configurada no `aws configure`:

```bash
terraform init
terraform plan -var-file="terraform.tfvars"
```
