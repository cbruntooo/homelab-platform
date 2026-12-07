# Home Lab Platform

A public, security-focused platform engineering learning project using Docker, Terraform, GitHub Actions and Pi-hole.

> **Status:** Infrastructure scaffold only. Nothing is deployed and no home network configuration has been changed.

## Architecture

```text
GitHub PR --> Terraform validation + Trivy scan
                           |
                     manual review
                           |
                   Linux Docker host
                           |
                    Pi-hole DNS
                           |
                   trusted LAN clients
```

The existing network gateway handles DHCP and routing. DNS changes will first be tested on a single client. Actual network details are kept outside this repository.

## Prerequisites
- Trusted Linux host with Docker Engine and Terraform >= 1.6.
- Available TCP/UDP port 53 and TCP port 8080.
- Verified immutable Pi-hole image digest for the host architecture.

## Deployment preparation

1. Install Terraform and Docker Engine locally on a trusted host.
2. Verify the target Pi-hole image digest from the publisher and set `TF_VAR_pihole_image` to `pihole/pihole@sha256:<verified-64-character-digest>`.
3. Set `TF_VAR_pihole_password` in your shell, without storing it in Git.
4. Run `terraform init`, review and commit `.terraform.lock.hcl`, then run `terraform fmt -check`, `terraform validate` and `terraform plan`.
5. Check firewall behavior and DNS port conflicts before applying.
6. Test one client before changing network-wide DNS. The admin UI uses `http://<HOST_LAN_IP>:8080/admin/`.

**Security:** Terraform state may include sensitive values. Protect it with restrictive permissions and secure backups. Never expose Docker's socket, DNS or the admin UI publicly.

## Container health check

The Docker container declares a health check that tests Pi-hole's reported DNS service status. This is a starting point only: confirm the command and output against the selected Pi-hole v6 image before deploying. Docker health status provides visibility but does not itself restart an unhealthy container; separate monitoring and recovery are planned.

## CI security
- GitHub Actions validates Terraform and runs Trivy against Terraform configuration.
- Trivy blocks HIGH and CRITICAL findings.
- GitHub Actions dependencies should use immutable commit SHAs. The Trivy action is pinned to a reviewed commit SHA.
- No automatic `terraform apply` or deployment credentials are configured.
- The Docker provider lockfile is committed and CI uses `-lockfile=readonly` to reject unexpected changes.

## Roadmap
- [x] Terraform and Docker scaffold
- [x] Security-first README
- [x] Draft Trivy configuration scan
- [x] Pin Trivy action commit SHA
- [x] Generate and commit Terraform provider lockfile
- [ ] Verify Pi-hole image digest for host architecture (required before apply)
- [ ] Validate CI and remediate findings
- [ ] Test container health check against the selected Pi-hole image
- [ ] Deploy to a trusted Linux host
- [ ] Add backups, monitoring and approved deployments

See [SECURITY.md](SECURITY.md) for the security and dependency policy.

## References
- https://docs.pi-hole.net/docker/
- https://registry.terraform.io/providers/kreuzwerker/docker/latest/docs
- https://trivy.dev/latest/
