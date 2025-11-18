# terraform.tfvars

project_name = "ai-foundry-demo"
environment  = "dev"
location     = "eastus"

# --- REQUIRED: Update these values for your remote state backend ---
subscription_id      = "00000000-0000-0000-0000-000000000000" # YOUR SUBSCRIPTION ID
tfstate_rg_name      = "tfstate-rg-us"
tfstate_account_name = "tfaifoundrystate"
tfstate_container_name = "tfstate"

# --- AI Configuration ---
openai_deployment_name = "rag-deployment-turbo"
openai_model_name      = "gpt-35-turbo"