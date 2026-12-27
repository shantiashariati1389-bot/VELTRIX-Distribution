# Install VELTRIX

Use a Debian or Ubuntu VPS on AMD64 or ARM64. For light usage, start with 1 GiB RAM and 1 vCPU. Check the release notes for the distributions, architectures and workloads tested for that release.

Open Windows Terminal, PowerShell or another SSH client. Connect using the host, port and account supplied by the VPS provider. Verify the SSH host key with the provider. Run the exact command from the official release page inside the VPS SSH session as root or as an account with sudo. For a reviewable installation, download and inspect the published installer before running it. The release page supplies the actual command when a release becomes available.

The default panel port is 2053. Choose an available port if 2053 is occupied. Select the bundled Xray engine if the installer offers it and you need it. Keep the generated administrator credentials in a password manager.

For installation without a domain, run the SSH forwarding command printed by the installer in a second terminal on your device. Open the reported local address on that device. For installation with a domain, configure its A or AAAA records, then use the domain and TLS section of `sudo veltrix`. Choose HTTP-01 when inbound validation is available. For Cloudflare DNS-01, supply a token scoped to the required zone when prompted. Keep using SSH forwarding until the certificate and HTTPS endpoint are healthy.

Use `sudo veltrix` for operations, backup, recovery and engine management. Before an update, back up your data, then run the installer from the same release channel. Verify login and existing subscriptions afterward. When uninstalling for a reinstall, select the option that retains data. Complete removal requires a separate confirmation.

For troubleshooting, check `sudo systemctl status veltrix` and `sudo journalctl -u veltrix -n 50`. Redact credentials, tokens and your private access path before sharing logs.
