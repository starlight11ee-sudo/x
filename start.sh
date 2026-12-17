#!/bin/sh
UUID=${UUID:-$(cat /proc/sys/kernel/random/uuid)}
PORT=${PORT:-8080}
HOST=${HOST:-YOUR-APP-DOMAIN}

cat > /etc/xray.json <<EOT
{
  "log": {"loglevel": "warning"},
  "inbounds": [{
    "port": $PORT,
    "listen": "0.0.0.0",
    "protocol": "vless",
    "settings": {"clients": [{"id": "$UUID"}], "decryption": "none"},
    "streamSettings": {
      "network": "ws",
      "security": "none",
      "wsSettings": {"path": "/vless"}
    }
  }],
  "outbounds": [{"protocol": "freedom"}]
}
EOT

echo "=============================="
echo "UUID: $UUID"
echo "vless://$UUID@$HOST:80?encryption=none&security=none&type=ws&host=$HOST&path=%2Fvless#snapdeploy"
echo "=============================="

exec xray run -c /etc/xray.json
