#!/bin/bash

PKG_PATH="$GITHUB_WORKSPACE/$WRT_DIR/package/"

#修改argon主题字体和颜色
if [ -d "$PKG_PATH/luci-theme-argon" ]; then
	echo " "
	if sed -i "s/primary '.*'/primary '#31a1a1'/; s/'0.2'/'0.5'/; s/'none'/'bing'/; s/'600'/'normal'/" \
		"$PKG_PATH/luci-theme-argon/luci-app-argon-config/root/etc/config/argon"; then
		echo "theme-argon has been fixed!"
	else
		echo "theme-argon fix failed; continuing!"
	fi
fi

FEEDS_PACKAGES="$PKG_PATH/../feeds/packages"

#关闭GnuTLS的TPM2自动探测，避免引入未声明的TSS2依赖
GNUTLS_FILE="$FEEDS_PACKAGES/libs/gnutls/Makefile"
if [ -f "$GNUTLS_FILE" ] && ! grep -q -- '--without-tpm2' "$GNUTLS_FILE"; then
	echo " "
	if sed -i '/package.mk/a CONFIGURE_ARGS += --without-tpm2' "$GNUTLS_FILE"; then
		echo "gnutls has been fixed!"
	else
		echo "gnutls fix failed; continuing!"
	fi
fi
