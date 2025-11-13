# Infraestrutura GCP com Terraform

Este projeto Terraform provisiona uma infraestrutura no Google Cloud Platform (GCP). Ele cria uma instância (VM) com IP estático baseado na região da América do Sul (São Paulo).

## Visão geral

Este projeto configura:
- **Endereço IP Estático**: Identificado como `isn-0`
- **Instância Computacional**: Uma VM identificada como `isn-cleber-0`:
  - ID do projeto: `isn2025-2`
  - Tipo: `e2-micro`
  - Região: `southamerica-east1`
  - Zona: `southamerica-east1-a`
  - Sistema Operacional: Debian 12
  - Rede: Rede padrão VPC com endereço IP

## Prerequisitos

Assegure-se de que:

1. **O Terraform está instalado** (versão 1.0 ou posterior)
   - Baixe de [terraform.io](https://www.terraform.io/downloads)
   - Verifique se foi instalado: `terraform version`

2. **Na conta Google Cloud Platform**:
   - Tenha o projeto `isn2025-2`
   - Obtenha o arquivo de credenciais (`gcp.json`)
     - Crie uma conta de serviço em Service Accounts / IAM & Admin
     - Dentro da conta de serviço na aba Chaves, crie uma chave e baixe o json nomeando-o `gcp.json`
   - Habilite as APIs:
     - Compute Engine
     - Cloud Resource Manager

3. **No GCP Service Account** tenha as permissões adequadas:
   - Compute Admin (ou no mínimo: Compute Instance Admin, Compute Network Admin)

## Estrutura do projeto

```
terraform-example/
├── gcp.tf             # Arquivo de configuração principal
├── gcp.json           # Credenciais da conta GCP service (não fornecido - necessário baixar do GCP)
├── terraform.tfstate  # Arquivo de estado do Terraform (gerado automaticamente)
└── README.md          # Este arquivo
```

## Usage

### 1. Initialize o Terraform

Baixe e instale os provedores necessários;

```bash
terraform init
```

### 2. Revise o Plano de Execução do Terraformn

Verifique as mudanças que o Terraform irá realizar:

```bash
terraform plan
```

### 3. Aplique a Configuração

Crie a infraestrutura:

```bash
terraform apply
```

### 4. Visualize o resultado (saída)

Depois de aplicar, visualize os recursos criados:

```bash
terraform output
```

### 5. Destrua a Infrastrutura

Remova todos os recursos criados:

```bash
terraform destroy
```

## Possíveis problemas

### Authentication Errors

- Se você encontrar erros de autenticação, verifique se o `gcp.json` existe e é válido, se a conta de serviço tem permissões adequadas e a identificação do projeto está correta.
- Se tiver problema com recurso já existente, execute antes `terraform import` para obter os recursos ou delete manualmente os recursos conflitantes.
- Se houver problemas em dar lock em recursos, verifique se não há outra instância Terraform, aguarde a conclusão do outro processo ou tenha liberar manualmente com `terraform force-unlock <LOCK_ID>`

## Recursos adicionais

- [Documentação do Terraform para o GCP](https://registry.terraform.io/providers/hashicorp/google/latest/docs)
- [Documentação do GCP](https://cloud.google.com/compute/docs)
- [Documentação do Terraform](https://www.terraform.io/docs)

