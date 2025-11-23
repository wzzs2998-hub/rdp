#!/bin/bash

# === 配置区 ===
USER="ubuntu"                        # 需要修改密码的用户
NEWPASS="5201314Lryh%"               # 你的目标密码

echo "===> 开始启用 SSH 密码登录 + 设置密码..."

# === 1. 设置用户密码 ===
echo "$USER:$NEWPASS" | sudo chpasswd
if [ $? -eq 0 ]; then
    echo "[OK] 用户密码已成功修改"
else
    echo "[ERROR] 修改密码失败"
    exit 1
fi

# === 2. 修改 sshd_config 启用密码登录 ===
SSHD_CONFIG="/etc/ssh/sshd_config"

sudo sed -i 's/^#PasswordAuthentication no/PasswordAuthentication yes/' $SSHD_CONFIG
sudo sed -i 's/^PasswordAuthentication no/PasswordAuthentication yes/' $SSHD_CONFIG

sudo sed -i 's/^#PermitRootLogin prohibit-password/#PermitRootLogin prohibit-password/' $SSHD_CONFIG
sudo sed -i 's/^#PermitRootLogin no/#PermitRootLogin no/' $SSHD_CONFIG

echo "[OK] SSH 配置已更新为允许密码登录"

# === 3. 重启 SSH 服务 ===
sudo systemctl restart ssh
echo "[OK] SSH 服务已重启"

echo "===> 完成！你现在可以使用密码登录：$NEWPASS"
