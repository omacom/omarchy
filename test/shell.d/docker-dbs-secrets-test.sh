#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

setup="$ROOT/bin/omarchy-apply-app-setup"

grep -Fq -- '--env-file' "$setup" ||
  fail "database setup passes credentials through an env file"
grep -Fq 'MYSQL_ALLOW_EMPTY_PASSWORD' "$setup" &&
  fail "mysql setup still allows an empty root password"
grep -Fq 'POSTGRES_HOST_AUTH_METHOD=trust' "$setup" &&
  fail "postgres setup still trusts every local connection"
grep -Fq 'MONGO_INITDB_ROOT_PASSWORD=admin123' "$setup" &&
  fail "mongodb setup still uses the fixed admin password"
grep -Fq 'MSSQL_SA_PASSWORD=@dmin123' "$setup" &&
  fail "mssql setup still uses the fixed sa password"
grep -Fq 'MYSQL_ROOT_PASSWORD=$password' "$setup" ||
  fail "mysql setup generates a root password"
pass "database setup generates private credentials instead of empty or fixed passwords"
