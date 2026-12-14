# AWS Terraform project template
# Introducion
## General style of Terraform code
The following article from gcp can be used as a great reference of patterns to avoid <https://docs.cloud.google.com/docs/terraform/best-practices/general-style-structure>

## Naming structure
Naming structure should be consistent across the whole project. Agree on common naming convention within your team.
Baseline naming structure that is used in the template. 
The common prefix is
`<prefix>-<project/app>-<environment>`
so full name would look like
`<prefix>-<project/app>-<environment>-resource-name`

## Setting up terraform state
Script responsible for setting up terraform state located in `./ci-scripts/ensure-state-aws.sh`. The input for this script should follow the same prefix as in "Naming structure". 

**Example:**

```bash
./ci-scripts/ensure-state-aws.sh -n nav-coreinfra-dev
```

Please note that this script is mainly used by the CI/CD pipeline. Otherwise its used locally only to generate local backend on existing state in orther to test a **terraform plan**

## Using secrets in your project
