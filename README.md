# Azure Terraform Lab

Quick lab setup for testing Azure infrastructure. Uses Terraform modules for the heavy lifting and bash scripts to handle the lifecycle (pre-checks, post-checks, teardown).

![Azure](https://img.shields.io/badge/azure-%230072C6.svg?style=for-the-badge&logo=microsoftazure&logoColor=white)
![Terraform](https://img.shields.io/badge/terraform-%235835CC.svg?style=for-the-badge&logo=terraform&logoColor=white)

## Overview

Just a simple sandbox environment. Provisions:
*   **Resource Group**: One RG to rule them all.
*   **VNet**: Basic network setup.
*   **VM**: Ubuntu instance (B1s) with a public IP so you can actually SSH in.

## Structure

Kept it modular so it's not a giant spaghetti `main.tf`.

```text
├── modules/              
│   ├── resource_group/   
│   ├── network/          
│   └── compute/          
├── scripts/              # Helper scripts
├── main.tf               
├── variables.tf          
└── outputs.tf            
```

## How to Run

1.  **Check requirements**:
    You need `az` cli and `terraform`.
    ```bash
    ./scripts/pre_deploy.sh
    ```

2.  **Deploy**:
    Standard terraform workflow.
    ```bash
    terraform init
    terraform apply
    ```

3.  **Verify**:
    Runs some simple az cli commands to make sure the VM is actually up.
    ```bash
    ./scripts/post_deploy.sh
    ```

4.  **Nuke it**:
    Don't leave it running ($$).
    ```bash
    ./scripts/teardown.sh
    ```

## Notes
- The modules are pretty basic, intended for this lab only.
- `terraform.tfvars` has the defaults for the dev environment.
