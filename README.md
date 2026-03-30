# Day 6 — Terraform State (remote backend)

**30-Day Terraform Challenge** · Chapter 3

## What you deploy on AWS

**`bootstrap-remote-state/`** creates:

- **S3 bucket** — versioned, encrypted, block public access, `prevent_destroy`
- **DynamoDB table** — **Pay-per-request** lock table for `terraform` state locking

These are **real billable resources** but very small cost; **S3 + DynamoDB free tiers** may apply for light use.

## Bootstrap (run once)

```powershell
cd terraform-challenge-day6/bootstrap-remote-state
copy terraform.tfvars.example terraform.tfvars
# Edit state_bucket_name to something GLOBALLY unique across all AWS
terraform init
terraform apply
```

## Wire another project to remote state

1. Copy **`bucket`** and **`dynamodb_table`** from outputs.
2. Add a **`backend "s3"`** block to a **different** root module (see `backend.example.tf`).
3. Run `terraform init -migrate-state` from that project.

## Lock test

Open **two terminals** in the same backend-enabled project: start `terraform apply` in one; in the other run `terraform plan` — you should see a **lock** error while the first holds the DynamoDB lock.

## Next

**`terraform-challenge-day7`** — workspaces vs directory layout.
