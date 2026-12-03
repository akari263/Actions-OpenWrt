#!/bin/bash
#
# Copyright (c) 2019-2020 P3TERX <https://p3terx.com>
#
# This is free software, licensed under the MIT License.
# See /LICENSE for more information.
#
# https://github.com/P3TERX/Actions-OpenWrt
# File name: x86-2.sh
# Description: OpenWrt DIY script part 2 for x86 (After Update feeds)
#
# 注意：本文件被 .github/workflows/x86.yml 的 env.DIY_P2_SH 调用。
#   不要与仓库根目录的 diy-part2.sh 混淆（那个是 RAX3000M / JCG 用的）。
#   d2550 的对应版本见 d2550-2.sh（保留上游默认 192.168.1.1）。
#

# Modify default IP
#sed -i 's/192.168.1.1/192.168.50.5/g' package/base-files/files/bin/config_generate
sed -i 's/192.168.1.1/192.168.0.4/g' package/base-files/files/bin/config_generate

# 校验：sed 静默失败时直接让构建报错，避免又刷出一个 192.168.1.1 的固件
if ! grep -q '192\.168\.0\.4' package/base-files/files/bin/config_generate; then
	echo "::error::default LAN IP rewrite failed (config_generate not patched)"
	exit 1
fi

#rm -rf package/lean/luci-theme-argon
#git clone -b 18.06 https://github.com/jerrykuku/luci-theme-argon.git package/lean/luci-theme-argon
#git clone https://github.com/rosywrt/luci-theme-rosy.git package/lean/luci-theme-rosy
