#!/usr/bin/env bash
# Read-only SSH posture audit for a personal VPS.
# Changes nothing. Run as root or with sudo for full output.
set -u

echo "== SSH effective configuration =="
if command -v sshd >/dev/null 2>&1; then
  sshd -T 2>/dev/null | grep -Ei '^(port|permitrootlogin|passwordauthentication|kbdinteractiveauthentication|pubkeyauthentication|allowagentforwarding|allowtcpforwarding|x11forwarding|maxauthtries|logingracetime) ' || \
    echo "sshd -T failed (try sudo)"
else
  echo "sshd not found"
fi

echo
echo "== Listening TCP ports =="
ss -tlnp 2>/dev/null || ss -tln

echo
echo "== Recent failed SSH logins (last 20) =="
if [ -r /var/log/auth.log ]; then
  grep -i 'failed password' /var/log/auth.log | tail -n 20 || true
elif command -v journalctl >/dev/null 2>&1; then
  journalctl -u ssh -u sshd --no-pager -n 200 2>/dev/null | grep -i 'failed password' | tail -n 20 || true
else
  echo "no auth log readable"
fi

echo
echo "== Successful SSH logins (last 20) =="
last -ai 2>/dev/null | head -n 20 || true

echo
echo "== Accounts with UID 0 =="
awk -F: '$3 == 0 {print $1}' /etc/passwd

echo
echo "== Authorized keys present =="
for d in /root /home/*; do
  [ -f "$d/.ssh/authorized_keys" ] && echo "$d/.ssh/authorized_keys ($(wc -l < "$d/.ssh/authorized_keys") keys)"
done

echo
echo "== Pending reboot =="
[ -f /var/run/reboot-required ] && echo "reboot required" || echo "no reboot pending"

echo
echo "Audit done. Nothing was changed."
