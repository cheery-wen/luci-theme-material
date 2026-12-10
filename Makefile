#
# LuCI Material Theme
# Copyright 2015 Lutty Yang <lutty@wcan.in>
#
# Licensed under the Apache License, Version 2.0
# http://www.apache.org/licenses/LICENSE-2.0
#

include $(TOPDIR)/rules.mk

LUCI_TITLE:=Material Theme
LUCI_DEPENDS:=+luci-base
LUCI_URL:=https://github.com/cheery-wen/luci-theme-material

PKG_NAME:=luci-theme-material
PKG_VERSION:=0.2.19
PKG_RELEASE:=1
PKG_LICENSE:=Apache-2.0

define Package/luci-theme-material/postrm
#!/bin/sh
[ -n "$${IPKG_INSTROOT}" ] || {
	uci -q delete luci.themes.Material
	uci commit luci
}
endef

include ../../luci.mk
