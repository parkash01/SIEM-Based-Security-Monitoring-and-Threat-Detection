#!/usr/bin/env bash
set -euo pipefail

if command -v systemctl >/dev/null 2>&1; then
  systemctl --no-pager --full status wazuh-agent || true
else
  echo "systemctl is not available on this host."
fi

if [[ -x /var/ossec/bin/wazuh-control ]]; then
  echo
  echo "Wazuh agent version:"
  /var/ossec/bin/wazuh-control info || true
fi
