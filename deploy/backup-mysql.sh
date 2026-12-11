#!/usr/bin/env bash
# MyStudyHub 每日自动备份脚本（保留最近 14 天 SQL 备份，防误删或服务器到期丢数据）
set -e

BACKUP_DIR="/opt/mystudy-backups"
ENV_FILE="/opt/my-study-hub/deploy/.env"
DATE_STR=$(date +%Y%m%d_%H%M%S)

mkdir -p "$BACKUP_DIR"

if [ -f "$ENV_FILE" ]; then
  # 读取 .env 中的 MYSQL_PASSWORD
  source "$ENV_FILE"
fi

docker exec mystudy-mysql mysqldump -uroot -p"${MYSQL_PASSWORD}" mystudy > "${BACKUP_DIR}/mystudy_${DATE_STR}.sql"

# 自动清理 14 天前的旧备份
find "$BACKUP_DIR" -name "mystudy_*.sql" -mtime +14 -delete

echo "[$(date)] Backup completed: ${BACKUP_DIR}/mystudy_${DATE_STR}.sql"
