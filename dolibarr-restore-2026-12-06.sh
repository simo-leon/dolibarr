#!/bin/bash
# Restore Dolibarr after the 2026-12-06 VM replacement.
# Waits for the system apt replay to finish installing PHP 8.3 + MySQL 8.0
# (from cached .debs), then restores the 2026-12-05 backup and starts the stack.
# The DB password is read from conf.php at runtime and never printed.
# Log: ~/workspace/dolibarr-restore-2026-12-06.log
set -u
LOG=/home/hatch/workspace/dolibarr-restore-2026-12-06.log
exec >>"$LOG" 2>&1
echo "=== restore started $(date -u +%FT%TZ) ==="

# Wait for php + mysql to appear and the dpkg lock to be free (max ~60 min).
for i in $(seq 1 120); do
  if command -v php >/dev/null 2>&1 && command -v mysql >/dev/null 2>&1 && ! fuser /var/lib/dpkg/lock >/dev/null 2>&1; then
    echo "php+mysql present after $i polls"
    break
  fi
  sleep 30
done
command -v php || echo "PHP STILL MISSING"
command -v mysql || echo "MYSQL STILL MISSING"
php -v 2>&1 | head -1

# Start mysqld if needed (same approach as start-dolibarr.sh).
if ! pgrep -x mysqld >/dev/null 2>&1; then
  echo "Starting MySQL..."
  mkdir -p /var/run/mysqld /var/log/mysql
  chown mysql:mysql /var/run/mysqld /var/log/mysql 2>/dev/null || true
  nohup mysqld --user=mysql > /var/log/mysql/mysqld-local.log 2>&1 &
  for i in $(seq 1 30); do
    mysql -u root -e "SELECT 1;" >/dev/null 2>&1 && break
    sleep 2
  done
else
  echo "MySQL already running."
fi
mysql -u root -e "SELECT VERSION() AS mysql_version;" 2>&1

# Recreate DB + user from conf.php (password extracted, never echoed).
PASS=$(grep "dolibarr_main_db_pass" /home/hatch/workspace/dolibarr/htdocs/conf/conf.php | sed "s/.*='\([^']*\)'.*/\1/")
mysql -u root -e "CREATE DATABASE IF NOT EXISTS dolibarr CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;" 2>&1
mysql -u root -e "CREATE USER IF NOT EXISTS 'dolibarr'@'localhost' IDENTIFIED BY '$PASS'; GRANT ALL PRIVILEGES ON dolibarr.* TO 'dolibarr'@'localhost'; FLUSH PRIVILEGES;" 2>&1
echo "DB + user ready."

# Import the 2026-12-05 backup only if the products table is missing.
HAS=$(mysql -u root -N -e "SELECT COUNT(*) FROM information_schema.tables WHERE table_schema='dolibarr' AND table_name='llx_product';" 2>/dev/null || echo 0)
echo "llx_product table present: $HAS"
if [ "$HAS" = "0" ]; then
  echo "Importing backup dolibarr-2026-12-05.sql ..."
  mysql -u root dolibarr < /home/hatch/workspace/dolibarr/backups/dolibarr-2026-12-05.sql
  echo "import exit: $?"
else
  echo "Backup import skipped (tables already present)."
fi

# Start the PHP server + health check (idempotent).
bash /home/hatch/workspace/dolibarr/start-dolibarr.sh
echo "=== restore finished $(date -u +%FT%TZ) ==="
