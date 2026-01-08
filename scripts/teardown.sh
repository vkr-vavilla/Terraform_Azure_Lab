#!/bin/bash

# Teardown script to destroy resources

echo "Starting environment teardown..."

# Navigate to project root (assuming script is run from scripts/ dir or project root)
# If run from scripts/, goes up. If run from root, stays or needs check.
# Ideally, run from project root.

echo "Running terraform destroy..."
terraform destroy -auto-approve

if [ $? -eq 0 ]; then
    echo "  [OK] Destroy complete."
else
    echo "  [ERR] Terraform destroy failed?"
    exit 1
fi

# Double check
RESOURCE_GROUP="rg-terraform-lab-dev"
echo "Verifying cleanup..."

if $(az group exists --name $RESOURCE_GROUP); then
    echo "  [WARN] RG $RESOURCE_GROUP is still showing up via CLI. It might be deleting in background."
else
    echo "  [OK] RG gone."
fi

echo "Cleanup done."
