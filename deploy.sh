#!/bin/sh
set -eu
cd "$(dirname "$0")"
if ! docker compose version >/dev/null 2>&1; then
  echo '需要 Docker Compose v2。' >&2
  exit 1
fi
if [ ! -f .env ]; then
  umask 077
  random_hex() { od -An -N24 -tx1 /dev/urandom | tr -d ' \n'; }
  db_password=$(random_hex)
  root_password=$(random_hex)
  admin_password=$(random_hex)
  encryption_key=$(od -An -N32 -tx1 /dev/urandom | tr -d ' \n')
  exception_token=$(od -An -N32 -tx1 /dev/urandom | tr -d ' \n')
  sed -e "s/replace-with-a-long-random-password/$db_password/" \
      -e "s/replace-with-another-long-random-password/$root_password/" \
      -e "s/replace-with-at-least-12-characters/$admin_password/" \
      -e "s/replace-with-64-hex-character-encryption-key/$encryption_key/" \
      -e "s/replace-with-64-hex-character-exception-token/$exception_token/" .env.example > .env
  echo '已生成 .env。管理员账号和随机初始密码保存在该文件中。'
fi
if ! grep -Eq '^[[:space:]]*(export[[:space:]]+)?CONFIG_ENCRYPTION_KEY[[:space:]]*=' .env; then
  umask 077
  printf '\nCONFIG_ENCRYPTION_KEY=%s\n' "$(od -An -N32 -tx1 /dev/urandom | tr -d ' \n')" >> .env
fi
if ! grep -Eq '^[[:space:]]*(export[[:space:]]+)?EXCEPTION_REPORT_URL[[:space:]]*=' .env; then
  umask 077
  printf '\nEXCEPTION_REPORT_URL=\n' >> .env
fi
if ! grep -Eq '^[[:space:]]*(export[[:space:]]+)?EXCEPTION_INGEST_TOKEN[[:space:]]*=' .env; then
  umask 077
  printf '\nEXCEPTION_INGEST_TOKEN=%s\n' "$(od -An -N32 -tx1 /dev/urandom | tr -d ' \n')" >> .env
fi
docker compose up -d --build --wait --wait-timeout 180
echo '启动完成。默认访问 http://NAS地址:18080，管理员初始凭据见 .env。'
