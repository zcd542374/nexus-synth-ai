#!/bin/bash
# Nexus‑Synth AI Gateway One‑Click Deploy Script
echo "====================================="
echo "  Nexus‑Synth AI 异构融合网关部署"
echo "====================================="

mkdir -p /etc/nexus-synth
touch /etc/nexus-synth/config.json

cat > /etc/nexus-synth/config.json <<EOF
{
  "gateway_port":8080,
  "max_concurrent":256,
  "timeout":30000,
  "multi_model_mode":true
}
EOF

echo "✅ 初始化配置完成"
echo "✅ 网关已就绪，执行守护脚本启动服务"