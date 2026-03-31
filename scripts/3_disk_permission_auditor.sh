#!/bin/bash
# Script 3: Disk and Permission Auditor
# Audits key directories for permissions and disk usage.

DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp")

echo "==============================================="
echo " Disk and Permission Auditor"
echo "==============================================="
echo "Directory Audit Report"
echo "-----------------------------------------------"

for DIR in "${DIRS[@]}"; do
  if [ -d "$DIR" ]; then
    # Print mode, owner, and group.
    PERMS="$(ls -ld "$DIR" | awk '{print $1, $3, $4}')"
    SIZE="$(du -sh "$DIR" 2>/dev/null | cut -f1)"
    echo "$DIR => Permissions: $PERMS | Size: ${SIZE:-N/A}"
  else
    echo "$DIR does not exist on this system."
  fi
done

echo "-----------------------------------------------"
echo "Git Configuration Footprint Check"

# Check global and system Git config files because Git has no single service config directory.
for CFG in "/etc/gitconfig" "$HOME/.gitconfig"; do
  if [ -e "$CFG" ]; then
    CFG_PERMS="$(ls -ld "$CFG" | awk '{print $1, $3, $4}')"
    echo "$CFG => Permissions: $CFG_PERMS"
  else
    echo "$CFG not found."
  fi
done

echo "==============================================="

