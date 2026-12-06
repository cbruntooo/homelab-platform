# Security policy

This is a public learning repository. Do not disclose ISP, router model, internal/public IPs, hostnames, MAC addresses, account identifiers, passwords, API tokens, Terraform state or actual network topology.

## Dependency policy
- Pin GitHub Actions to full commit SHAs (not tags) and annotate the reviewed release.
- Pin Docker images to verified sha256 digests matching the target architecture.
- Commit the Terraform provider dependency lockfile after running `terraform init` on a trusted development machine. Review provider checksums.
- Review updates in a pull request, run Terraform validation and Trivy, and deploy only after approval.
- Keep Terraform state, credentials and private configuration off GitHub.

## Reporting
Do not publish exploitable details or secrets in issues. Rotate and revoke any exposed credentials, then remove them from Git history as appropriate.

## Deployment safety
Do not publish the DNS or admin ports to the public internet. Validate firewall behavior with Docker's published ports. Use a single test client and maintain a rollback path.
