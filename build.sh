#!/bin/sh

rm -rf feeds/packages/lang/golang
git clone https://github.com/sbwml/packages_lang_golang -b 26.x feeds/packages/lang/golang

# fix PKG_HASH of go1.26.12.src.tar.gz (hash in feed is outdated)
sed -i -e 's/PKG_HASH:=[0-9a-f]\+/PKG_HASH:=7ba849c2d7d0c485c79be44670a3693106e6c16adb373d8d50f92f5bd1003c01/' ./feeds/packages/lang/golang/golang/Makefile

# sed -i -e 's/GO_VERSION_MAJOR_MINOR:=[0-9]\+\.[0-9]\+/GO_VERSION_MAJOR_MINOR:=1.26/' ./feeds/packages/lang/golang/golang/Makefile
# sed -i -e 's/GO_VERSION_PATCH:=[0-9]\+/GO_VERSION_PATCH:=4/' ./feeds/packages/lang/golang/golang/Makefile
# sed -i -e 's/PKG_HASH:=[0-9a-f]\+/PKG_HASH:=4f668a32fbfc1132e6a881fb968c2f1dada631492a339211735fbb255a42602d/' ./feeds/packages/lang/golang/golang/Makefile

make download -j$(nproc) V=99
make download -j$(nproc) V=99
#GO111MODULE=on GOPROXY=https://goproxy.cn make -j$(nproc) V=99
make -j$(nproc) V=99
