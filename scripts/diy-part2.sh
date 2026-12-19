#!/bin/bash

# 修改默认后台 IP 为 192.168.3.1 (如需 192.168.1.1 可删除此行)
sed -i 's/192.168.1.1/192.168.3.1/g' package/base-files/files/bin/config_generate

# 修改默认主机名
sed -i 's/ImmortalWrt/Tenda-BE12Pro/g' package/base-files/files/bin/config_generate

# 检查上游分支是否已自带 tenda_be12-pro 设备定义
if ! grep -q "tenda_be12-pro" target/linux/mediatek/image/filogic.mk; then
    echo "错误：当前分支未找到 tenda_be12-pro 设备树定义，请先合并 BE12 Pro 的 DTS 与网口补丁！"
    exit 1
fi
