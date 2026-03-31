#!/bin/bash
# Script 2: FOSS Package Inspector
# Checks package installation and prints package details.

PACKAGE="${1:-git}"

echo "==============================================="
echo " FOSS Package Inspector"
echo "==============================================="
echo " Target package: $PACKAGE"

# Detect package manager and use matching query commands.
if command -v rpm >/dev/null 2>&1; then
  PM="rpm"
  CHECK_CMD=(rpm -q "$PACKAGE")
  INFO_CMD=(rpm -qi "$PACKAGE")
elif command -v dpkg >/dev/null 2>&1; then
  PM="dpkg"
  CHECK_CMD=(dpkg -s "$PACKAGE")
  INFO_CMD=(dpkg -s "$PACKAGE")
else
  echo "Error: Neither rpm nor dpkg is available on this system."
  exit 1
fi

echo " Package manager: $PM"

if "${CHECK_CMD[@]}" >/dev/null 2>&1; then
  echo "$PACKAGE is installed."
  if [ "$PM" = "rpm" ]; then
    "${INFO_CMD[@]}" | grep -E 'Version|License|Summary'
  else
    "${INFO_CMD[@]}" | grep -E 'Version|Maintainer|Description'
  fi
else
  echo "$PACKAGE is NOT installed."
fi

echo "-----------------------------------------------"
echo " Philosophy Note:"

case "$PACKAGE" in
  git)
    echo "Git: decentralized collaboration and transparent history for everyone."
    ;;
  apache2|httpd)
    echo "Apache: the web server that helped build the open internet."
    ;;
  mysql)
    echo "MySQL: open source data infrastructure powering millions of applications."
    ;;
  firefox)
    echo "Firefox: a community-backed browser defending a more open web."
    ;;
  python3|python)
    echo "Python: community-driven language focused on readability and sharing."
    ;;
  *)
    echo "$PACKAGE: open source software thrives through community contribution."
    ;;
esac

echo "==============================================="

