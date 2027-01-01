#!/usr/bin/env bash
set -e

if [ -z "$1" ]; then
echo "Usage: sudo ./setup.sh N"
exit 1

fi 

N="$1"
SALES_GRP="sales${N}"
HR_GRP="hr${N}"

for grp in "$SALES_GRP" "$HR_GRP"; do
if ! getent group "$grp" >/dev/null; then
groupadd "$grp"
fi
done

for u in "ali${N}" "sara${N}" "omar${N}" "zara${N}";do
if ! id "$u" >/dev/null 2>&1; then
useradd -m "$u"
fi 
done
usermod -aG "$SALES_GRP" "ali${N}"
usermod -aG "$SALES_GRP" "sara${N}"
usermod -aG "$HR_GRP" "omar${N}"
usermod -aG "$HR_GRP" "zara${N}"

mkdir -p "/srv/${SALES_GRP}" "/srv/${HR_GRP}" /srv/backups

chown "root:${SALES_GRP}" "/srv/${SALES_GRP}"
chmod 2770 "/srv/${SALES_GRP}"

chown "root:${HR_GRP}" "/srv/${HR_GRP}"
chmod 2770 "/srv/${HR_GRP}"

chown root:root /srv/backups
chmod 700 /srv/backups
