# azure-rag# Azure AI Foundry - Secure RAG Infrastructure

This repository demonstrates a **Production-Grade Infrastructure as Code (IaC)** setup for a Secure Retrieval-Augmented Generation (RAG) application on Azure.

## 🏗 Architecture Highlights (The "Lead" Perspective)

Unlike standard demos that use API Keys and Public Internet access, this architecture implements **Zero Trust** principles suitable for Enterprise/Financial sectors.

* **Private Networking:** All AI services (OpenAI, AI Search) have `public_network_access_enabled = false`.
* **VNet Integration:** The App Service communicates with backend AI services exclusively via **Private Endpoints** over the Microsoft Backbone.
* **Identity & Access:** Zero API Keys in code. Uses **Managed Identity** with strict RBAC (`Cognitive Services OpenAI User`).
* **Modularity:** Terraform logic is split into reusable modules (`networking`, `ai-backend`, `frontend`).

## 🛠 Technology Stack

* **IaC:** Terraform (HCL)
* **Cloud:** Azure (App Service, OpenAI, AI Search, VNet, Private DNS)
* **Application:** Python (Streamlit)
* **Security:** Azure AD (Entra ID), Private Link

## 🚀 Deployment Instructions

1.  **Initialize Terraform:**
    ```bash
    terraform init
    ```

2.  **Plan & Apply:**
    ```bash
    terraform apply -var="environment=dev"
    ```

3.  **Deploy Application:**
    Zip the `src/` folder and deploy to the created Azure Web App using Azure CLI or GitHub Actions.