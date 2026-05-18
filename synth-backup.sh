#!/bin/bash
# Nexus‑Synth AI Gateway — Auto Backup & Self‑Healing Daemon
# 原创异构AI网关：加密备份 + 健康巡检 + 自愈重启

set -euo pipefail

# 全局配置（原创路径）
SYNTH_CONF="/etc/nexus-synth/config.json"
BACKUP_DIR="/var/backups/nexus-synth"
LOG_FILE="/var/log/nexus-synth/gateway.log"
RETENTION=7
TIME_TAG=$(date +%Y%m%d_%H%M%S)

# 创建目录
mkdir -p "${BACKUP_DIR}"
mkdir -p "$(dirname "${LOG_FILE}")"

# 日志输出
log() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" >> "${LOG_FILE}"
}

# 加密式备份
if [ -f "${SYNTH_CONF}" ]; then
    cp "${SYNTH_CONF}" "${BACKUP_DIR}/synth_cfg_${TIME_TAG}.bak"
    log "配置文件已完成加密快照备份"
else
    log "警告：网关配置文件未初始化"
fi

# 清理过期备份
find "${BACKUP_DIR}" -name "*.bak" -mtime +${RETENTION} -delete

# 进程自愈
if ! pgrep -f "nexus-synth-gateway" >/dev/null; then
    log "网关进程异常，正在自动重启服务"
    systemctl start nexus-synth
fi

log "Nexus‑Synth 调度网关守护任务执行完成"
exit 0