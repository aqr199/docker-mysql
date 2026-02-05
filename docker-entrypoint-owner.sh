#!/bin/bash
set -e

# 取得環境變數，預設為 mysql 官方的 999
USER_ID=${PUID:-999}
GROUP_ID=${PGID:-999}

echo "Custom: Adjusting mysql user to UID:$USER_ID, GID:$GROUP_ID..."

# 1. 修改 mysql 群組 GID
groupmod -g "$GROUP_ID" mysql

# 2. 修改 mysql 使用者 UID
usermod -u "$USER_ID" -g "$GROUP_ID" mysql

# 3. 確保 MySQL 資料目錄權限正確
# 注意：若資料量極大，此步驟啟動會變慢，可視情況移除
#chown -R mysql:mysql /var/lib/mysql

# 4. 呼叫官方原本的 Entrypoint 並傳遞所有參數
exec /usr/local/bin/docker-entrypoint.sh "$@"

