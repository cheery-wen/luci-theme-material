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
PKG_RELEASE:=2
PKG_LICENSE:=Apache-2.0

define Package/luci-theme-material/postrm
#!/bin/sh

if [ "$$1" = "remove" ] && [ -z "$${IPKG_INSTROOT}" ]; then
	if [ "$$(uci -q get luci.main.mediaurlbase)" = "/luci-static/material" ]; then
		uci set luci.main.mediaurlbase='/luci-static/bootstrap'
	fi

	uci -q delete luci.themes.Material
	uci commit luci
fi

exit 0
endef

include ../../luci.mk
