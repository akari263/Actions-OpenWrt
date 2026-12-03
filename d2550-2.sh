#!/bin/bash
#
# Copyright (c) 2019-2020 P3TERX <https://p3terx.com>
#
# This is free software, licensed under the MIT License.
# See /LICENSE for more information.
#
# https://github.com/P3TERX/Actions-OpenWrt
# File name: d2550-2.sh
# Description: OpenWrt DIY script part 2 for d2550 (After Update feeds)
#
# ---------------------------------------------------------------------------
# d2550 的 DIY_P2 存档 / 备用脚本。和 x86-2.sh 是“同源、不同默认 IP”的关系：
#
#   固件     workflow      DIY_P2_SH      默认 LAN IP
#   d2550    d2550.yml     d2550-2.sh     192.168.1.1（沿用上游默认，不修改）
#   x86      x86.yml       x86-2.sh       192.168.0.4
#
# 历史背景：x86-2.sh 最初就是从 d2550 那套拷过来的，里面写着
#   sed -i 's/192.168.1.1/192.168.1.1/g'
# 把 1.1 替换成 1.1，属于空操作，又恰好和上游默认一致，所以一直没被发现。
# 后来 x86 要改 0.4 时才暴露出来。
#
# 留这份有两个用处：
#   1) 以后真要用 d2550 单独编译时不用从头写；
#   2) 提醒自己：两个 .sh 内容几乎一样，改 IP 时别只改一个。
# ---------------------------------------------------------------------------
#

# Modify default IP
# d2550 沿用上游默认 192.168.1.1，这里不做替换。
# 如果哪天需要改，取消下一行注释并换成你要的地址：
#sed -i 's/192.168.1.1/192.168.0.4/g' package/base-files/files/bin/config_generate

# 保险：上游文件缺失时尽早报错，而不是静默跳过
if [ ! -f package/base-files/files/bin/config_generate ]; then
	echo "::error::config_generate not found, base-files layout changed"
	exit 1
fi

#rm -rf package/lean/luci-theme-argon
#git clone -b 18.06 https://github.com/jerrykuku/luci-theme-argon.git package/lean/luci-theme-argon
#git clone https://github.com/rosywrt/luci-theme-rosy.git package/lean/luci-theme-rosy
