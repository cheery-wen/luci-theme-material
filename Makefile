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
PKG_RELEASE:=5
PKG_LICENSE:=Apache-2.0

define Package/luci-theme-material/postrm
#!/bin/sh

case "$$1" in
	*upgrade*) exit 0 ;;
esac

[ -n "$${IPKG_INSTROOT}" ] || {
	uci -q delete luci.themes.Material

	if [ "$$(uci -q get luci.main.mediaurlbase)" = "/luci-static/material" ] &&
		[ -d /www/luci-static/bootstrap ] &&
		[ -f /usr/share/ucode/luci/template/themes/bootstrap/header.ut ]; then
		uci set luci.main.mediaurlbase='/luci-static/bootstrap'
	fi

	uci commit luci

	rm -f /tmp/luci-indexcache* /tmp/luci-modulecache/* >/dev/null 2>&1 || true
}

exit 0
endef

include $(TOPDIR)/feeds/luci/luci.mk

# call BuildPackage - OpenWrt buildroot signature
