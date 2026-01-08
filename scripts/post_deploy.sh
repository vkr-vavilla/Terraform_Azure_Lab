#!/bin/bash

# Post-deployment validation script

# Hardcoded for now, matches tfvars
RESOURCE_GROUP="rg-terraform-lab-dev"
VM_NAME="vm-dev-01"

echo "Running post-deploy checks..."

# Check if Resource Group exists
# echo "Checking Resource Group: $RESOURCE_GROUP..."
if $(az group exists --name $RESOURCE_GROUP); then
    echo "  [OK] Resource Group $RESOURCE_GROUP exists"
else
    echo "  [ERR] Cant find RG: $RESOURCE_GROUP. Did terraform apply finish?"
    exit 1
fi

# Quick check for the VM status
echo "Checking VM Provisioning State..."
# query only what we need
VM_STATE=$(az vm get-instance-view --resource-group $RESOURCE_GROUP --name $VM_NAME --query "instanceView.statuses[?starts_with(code, 'ProvisioningState/')].displayStatus" -o tsv)

if [ "$VM_STATE" == "Provisioning succeeded" ]; then
    echo "  [OK] VM is provisioned."
else
    echo "  [WARN] VM state is '$VM_STATE'. Might still be booting?"
fi

# Power state check
# echo "Checking VM Power State..."
POWER_STATE=$(az vm get-instance-view --resource-group $RESOURCE_GROUP --name $VM_NAME --query "instanceView.statuses[?starts_with(code, 'PowerState/')].displayStatus" -o tsv)
echo "  [INFO] Power State: $POWER_STATE"

# Grab the public IP so we can SSH in later
# echo "Verifying Public IP assignment..."
PUBLIC_IP=$(az vm show --resource-group $RESOURCE_GROUP --name $VM_NAME --show-details --query "publicIps" -o tsv)

if [ -n "$PUBLIC_IP" ]; then
    echo "  [OK] Public IP: $PUBLIC_IP"
else
    echo "  [ERR] No IP found yet."
fi

echo "Done."
