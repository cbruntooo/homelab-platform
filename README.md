# Home Lab Platform

A public, security-focused platform engineering learning project using **Docker**, **Terraform**, **GitHub Actions** and **Pi-hole**.

> **Status:** Infrastructure scaffold only. No hardware provisioned, services deployed or network configuration changed.

## Architecture

```text
GitHub pull request -> Terraform CI (format / init / validate)
                                |
                         reviewed deployment
                                |
                        Linux container host
                                |
                           Docker Engine
                                |
                         Pi-hole DNS service
                                |
                      Local network clients
```

The existing network gateway retains DHCP and routing. DNS changes will first be tested on a single client. No network identifiers, provider details, device names or addresses are stored in this public repository.

## Prerequisites

- An always-on Linux host with Docker Engine and Terraform >= 1.6.
- Wired networking and a stable local address configured **outside this repository**.
- Free TCP/UDP port 53 and TCP port 8080. Resolve any host DNS service conflicts before deploying.
- A verified, pinned Pi-hole image release.

## Layout

- `terraform/`: Docker provider, Pi-hole container and persistent storage.
- `.github/workflows/terraform-validate.yml`: non-deploying pull request validation.
- `.gitignore`: excludes state, credentials and local environment files.

## Deployment (only after reviewing host and network security)

1. Install Docker Engine and Terraform on the trusted Linux host.
2. Check host port availability and ensure DNS/admin ports are accessible only from the trusted local network.
3. Verify the configured container image version.
4. From `terraform/`, run:

```bash
read -rsp 'Pi-hole admin password: ' TF_VAR_pihole_password; echo
export TF_VAR_pihole_password
terraform init
terraform fmt -check
terraform validate
terraform plan
terraform apply
unset TF_VAR_pihole_password
```

5. Open the admin UI at `http://<HOST_LAN_IP>:8080/admin/` and test DNS against the host from **one client** before wider rollout.

## Security principles

- **No personal infrastructure details in public Git:** no ISP, router model, public IP, LAN subnets, hostnames, MAC addresses, serial numbers or network diagrams that reveal the actual topology.
- **No secrets in Git:** credentials and tokens must not appear in files, commit history, workflow logs or PR descriptions.
- **Protect Terraform state:** sensitive inputs can be stored in state even when marked sensitive; keep state private and securely backed up.
- **Limit network exposure:** never forward DNS or the Pi-hole admin interface to the internet.
- **Treat Docker privileges as privileged access:** do not expose the Docker socket over unauthenticated TCP or to untrusted CI jobs.
- **Least-privilege CI:** GitHub Actions performs validation only. Deployments will require explicit approvals and a restricted runner.
- **Recovery first:** preserve a documented way to restore the original DNS configuration before changing network-wide settings.
- **Separate configuration:** local infrastructure details belong in ignored local files or a private secret store, not this public repository.

## Roadmap

- [x] Create repository and Terraform foundation
- [x] Add static validation workflow
- [ ] Prepare and harden Linux host
- [ ] Verify image tag and DNS port availability
- [ ] Test Pi-hole DNS on one client
- [ ] Add monitoring, backup and restore
- [ ] Add approval-gated deployments
- [ ] Validate recovery before network-wide rollout

## References

- https://docs.pi-hole.net/docker/
- https://registry.terraform.io/providers/kreuzwerker/docker/latest/docs
