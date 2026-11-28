include $(TOPDIR)/rules.mk

PKG_NAME:=gecoosac
PKG_VERSION:=2.2.20251015
PKG_RELEASE:=1

PKG_IPK:=gecoosac_2.2.20251015-r1_aarch64_cortex-a53.ipk
PKG_HASH:=81a3c1530036bc24cb4d20533e0b166eaaac51213d564218989799e15c8b1e8a
PKG_SOURCE:=$(PKG_IPK)
PKG_SOURCE_URL:=https://github.com/VisinSky/openwrt-gecoosac/releases/download/main/

PKG_LICENSE:=AGPL-3.0-only
PKG_MAINTAINER:=lwb1978 <lwb1978@gmail.com>

include $(INCLUDE_DIR)/package.mk

define Build/Prepare
	mkdir -p $(PKG_BUILD_DIR)
	tar -xzf $(DL_DIR)/$(PKG_SOURCE) -C $(PKG_BUILD_DIR)
	tar -xzf $(PKG_BUILD_DIR)/data.tar.gz -C $(PKG_BUILD_DIR)
endef

define Build/Compile
endef

define Package/gecoosac
  SECTION:=net
  CATEGORY:=Network
  TITLE:=gecoosac server (version $(PKG_VERSION))
  URL:=https://github.com/VisinSky/openwrt-gecoosac
  DEPENDS:=@aarch64
endef

define Package/gecoosac/install
	$(INSTALL_DIR) $(1)/usr/bin
	$(INSTALL_BIN) $(PKG_BUILD_DIR)/usr/bin/gecoosac $(1)/usr/bin/gecoosac
endef

$(eval $(call BuildPackage,gecoosac))
