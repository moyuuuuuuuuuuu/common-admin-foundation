import { readFileSync } from 'node:fs';
import { parseEnv } from 'node:util';
import { loadConfig } from '../apps/server/src/config.js';
export function testConfig() {
  const env = parseEnv(readFileSync(new URL('../work/test.env', import.meta.url), 'utf8'));
  const config = loadConfig(env);
  if (config.DB_NAME !== 'admin_foundation_test' || config.DB_USER !== 'admin_foundation_test' || config.DB_HOST !== '127.0.0.1' || config.DB_PORT !== 33316) throw new Error('测试仅允许访问本项目的隔离数据库');
  return config;
}
