# Encrypted Recovery Backup

Key-only login is great until you reinstall Windows, change computers,
or lose the disk the private key lived on. Plan recovery on day one.

## Layout

Keep all server keys in one folder on a non-system drive, one
subfolder per server, each with its own independent key:

```
SSH-Keys/
  server-a/     private key + login shortcut (never uploaded)
  server-b/
  RecoveryKit/  restore tooling (safe to copy)
  Vaults/       encrypted backup files (safe to copy)
```

## Rules

1. **Unencrypted private keys never go to cloud storage.**
   A "hidden space" password is not encryption; account theft,
   a lost phone, or a reused password exposes the raw key.
2. Only the **encrypted** backup (`Vaults/`) and the restore tooling
   (`RecoveryKit/`) go to a USB drive or cloud disk.
3. The backup passphrase (20+ characters) is written **on paper**,
   stored separately from the USB drive. It is never saved in a
   document on the computer and never stored next to the backup file.
   Passphrase + backup file together defeats the encryption.
4. Sudo passwords encrypted with OS account keys (e.g. Windows DPAPI)
   do not survive a reinstall. The encrypted backup must not depend
   on the current OS account.
5. Test the restore: decrypt the backup with test data first, then
   verify a real restore before you need it.

## Recovery scenarios this covers

| Situation | Recoverable |
|---|---|
| Reinstall system drive | Yes, keys live elsewhere |
| Change OS account | Yes, backup is passphrase-based |
| Change computer | Yes, restore from encrypted backup |
| Key disk dies | Yes, from the offline/cloud encrypted copy |
