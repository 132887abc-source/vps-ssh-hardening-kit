# SSH Hardening Checklist

Order matters. Never close the door you are standing in.

## 0. Before anything

- [ ] Confirm you can reach the provider's rescue/VNC console.
- [ ] Back up `/etc/ssh/sshd_config` and any `sshd_config.d/` files.
- [ ] Run `scripts/audit.sh` and save the output.
- [ ] Keep the current root session open until the very end.

## 1. Independent admin + key

- [ ] Create a non-root admin user with sudo.
- [ ] Generate an ED25519 key pair **on your own computer**.
      One key per server; never share keys between servers.
- [ ] Install only the **public** key on the server.
- [ ] Private key stays on your machine, in one known folder,
      not on the system drive (a reinstall wipes it).

## 2. Verify before locking

- [ ] Open a **second, independent** SSH session using the new key.
- [ ] Verify `sudo` works in that session.
- [ ] Only then continue. If anything fails, stop and roll back.

## 3. Close the old doors

- [ ] `PasswordAuthentication no`
- [ ] `KbdInteractiveAuthentication no`
- [ ] `PermitRootLogin no`
- [ ] `AllowAgentForwarding no`, `AllowTcpForwarding no`,
      `X11Forwarding no` (unless you truly need them)
- [ ] Reload sshd, then verify a fresh key login again.
- [ ] Verify password login and root login are now rejected.

## 4. Firewall and updates

- [ ] Default-drop inbound (IPv4 and IPv6); open only needed ports.
- [ ] Enable automatic security updates.
- [ ] Schedule reboots for kernel updates in a maintenance window.

## 5. Aftercare

- [ ] Remove plaintext passwords from notes and documents.
- [ ] Make the encrypted offline backup (see `recovery-backup.md`).
- [ ] If the server was ever logged into by a stranger, treat it as
      compromised: hardening prevents the next login, it does not
      prove the box is clean. Plan a rebuild on a fresh machine.
