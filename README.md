# VPS SSH Hardening Kit

A small, practical toolkit for hardening SSH access on a personal VPS:
audit first, switch to key-only login safely, and keep an encrypted
offline backup so a Windows reinstall never locks you out.

Born from a real incident: a transit VPS was logged into by a stranger
with a leaked root password. This kit is the checklist and tooling
that came out of fixing it.

## What it does

1. **Audit (read-only)** — `scripts/audit.sh` reports your current SSH
   posture: password auth, root login, forwarding, listening ports,
   recent failed logins, pending security updates. It changes nothing.
2. **Harden (guided)** — `docs/hardening-checklist.md` walks through
   creating an independent sudo admin, ED25519 key login, verifying
   the new login in a separate session, then disabling password auth,
   root direct login, and SSH forwarding — with backup and rollback
   at every step.
3. **Recover** — `docs/recovery-backup.md` describes keeping keys in
   one place (never on the system drive), an encrypted offline backup
   protected by a passphrase you write on paper, and how to restore
   management access after reinstalling Windows or changing computers.

## Quick start

```bash
# On the VPS, read-only audit first:
bash scripts/audit.sh
```

Then follow the checklist in `docs/hardening-checklist.md`.
Never disable password login before a key login has been verified
in a second, independent session.

## Principles

- Audit before changing anything; every change is backed up first.
- One independent key per server; private keys never leave your machine.
- Unencrypted private keys are never uploaded to cloud storage.
  Only the encrypted backup goes to a USB drive or cloud disk.
- The backup passphrase lives on paper, separate from the backup file.
- Key login stops password brute-force scanning cold; it does not
  make a previously compromised server trustworthy again. Rebuild it.

## License

MIT
