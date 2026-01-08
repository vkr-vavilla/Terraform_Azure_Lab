#!/bin/bash

# Pre-deployment script to check prerequisites

echo "Starting pre-deployment checks..."

# Check if Azure CLI is installed
if ! command -v az &> /dev/null
then
    echo "  [ERR] az cli not found. Install it first."
    exit 1
fi
# echo "SUCCESS: Azure CLI found."

# params
echo "Checking login status..."
az account show &> /dev/null

if [ $? -ne 0 ]; then
    echo "  [ERR] Not logged in. Run 'az login' first."
    exit 1
fi

SUBSCRIPTION_NAME=$(az account show --query "name" -o tsv)
echo "  [OK] Using subscription: $SUBSCRIPTION_NAME"

echo "Ready to go."
