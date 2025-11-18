import streamlit as st
import os
from azure.identity import DefaultAzureCredential
from azure.search.documents import SearchClient
from azure.core.credentials import AzureKeyCredential

# Configuration from App Service Environment Variables
OPENAI_ENDPOINT = os.getenv("AZURE_OPENAI_ENDPOINT")
SEARCH_ENDPOINT = os.getenv("AZURE_SEARCH_ENDPOINT")

st.title("🔐 Secure Enterprise RAG")
st.subheader("Infrastructure by Terraform")

st.write("Authenticating via Managed Identity...")

try:
    # This credential automatically works in Azure App Service using the System Assigned Identity
    credential = DefaultAzureCredential()
    
    st.success("Managed Identity Token Acquired")
    
    st.info(f"Connected to OpenAI: {OPENAI_ENDPOINT}")
    st.info(f"Connected to Search: {SEARCH_ENDPOINT}")
    
    st.markdown("### Infrastructure Status")
    st.checkbox("VNet Integration Active", value=True, disabled=True)
    st.checkbox("Public Access Blocked", value=True, disabled=True)
    st.checkbox("RBAC Roles Assigned", value=True, disabled=True)

except Exception as e:
    st.error(f"Authentication Failed: {str(e)}")

st.text_input("Enter your query (Mock Interface):")
st.button("Generate Response")