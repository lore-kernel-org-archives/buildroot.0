Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41C9B606A31A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 19:54:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=FqSa23GG
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1D03E60B55;
	Thu, 10 Dec 2026 19:54:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id c7AIxer_oS8B; Thu, 10 Dec 2026 19:54:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org AAA6A60B27
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796932496;
	b=gAOOKY3Mf/vrT8HwCg/bt4C77myUxwsVd1Ki5Ifq56iHGzXhyPXwBuHeSpki0r2co3p9
	 rTvt2GemMOCYGe4u3TM5DXuR38w7TsrJ1uCLUT4AL+FtGe5RLN9gd8Eh+t5D9E47nPck2
	 YTs6SCQSQ48laYdi1b3PAwM4/jDz+2cu3hATa1xZPew5vxblfUu2rA/ONB5WaQABYcomy
	 J68H1tjvs9vXOF+H3dkHSTt2cffqMA/HroDzxCT3hRTAGLxzTKdsf2WDSEJMvn4O3T7iU
	 X6d/eyH33icd0lMruPmn1fGGkMahHJLhv3L3WaArMvEnyKrGgYCVQ7SdgQucQGrvdfQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796932496;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:MIME-Version:Message-Id:References:In-Reply-To:
	 To:X-Mailer:X-Last-TLS-Session-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=UfyrneEdCsxAWj53aCCurxFXLpdhhIGo8RzhHLZs0mY=;
	b=eLoW6aeRXwZVxuy/w9j56hldjC68/O3n3OlKs+kMxS1KkDKh4qsrRXZ0VuYMYKpg5Y5E
	 1aL5v2pciFCuHwWJzX1SaTpT3cEejDPxNKh+U6kBY6n9D/bxKB3psVc8P8+g0nOgkBo/a
	 je5MR/CUiQl/NdRGR/wsCrnvK59uNPpI8n72xfsTfBWpuH3GfnhkkbsZeMEWOz1Q6FAd/
	 g/5cogIlu1oD0k+hnOfZcmY+MDUdz+wuw78//eLWIeVyO+93t7ebu6wKOwjXdAvDRR8au
	 9kIvXiIm9s6NfwuWznyYtGWclEXBgDlxNW73cbZGZdEhzBcZ9EBIglzpP0jT6r3oUZw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796932496;
	bh=UfyrneEdCsxAWj53aCCurxFXLpdhhIGo8RzhHLZs0mY=;
	h=Date:References:In-Reply-To:To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=FqSa23GGTBE64AUNXjCmRyXXL9Fa8lebRVRTWYzf+NrHadxfjtAavSZTBr3kZy+tA
	 wwpggVCf7iz8wYRbFJUDQtOwQmMjcLtcJt62GD2gojCAlTeRLrF9qNdls8zw+QlQVT
	 Oj/lTDseiaPe6IIanP9PzT5eH72BTV+G+9VBuIZgOyVsvksuu+f4QfSR+zV9ctLDq2
	 1KNxOvqgvOrbmA+Jka/XKJend1zTOY1CtkFJftAid4jUQkWuXj+VRFmo0wQZi2oF8H
	 pPea6d2aNXDzgz/aCRBVZ7nvc3Hp26JMLDJqgoqLbxt/Bw46R6Yn/Jegg9Gk1wIt7s
	 eBFhVvIs5/j0g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id AAA6A60B27;
	Thu, 10 Dec 2026 19:54:56 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 51C0636A
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 19:54:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 43BE282016
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 19:54:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iQGV8D7zfoDo for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 19:54:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 12FB981FB6
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=luca.ceresoli@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 12FB981FB6
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 19:54:51 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id B9BD21A1942
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 19:54:49 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 8EF9860861;
 Thu, 10 Dec 2026 19:54:49 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id E1BD911ED137C; Thu, 10 Dec 2026 20:54:43 +0100 (CET)
Date: Thu, 10 Dec 2026 20:54:11 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261210-ti-sgx-updates-bbb-v1-3-9fa12ce11d8d@bootlin.com>
References: <20261210-ti-sgx-updates-bbb-v1-0-9fa12ce11d8d@bootlin.com>
In-Reply-To: <20261210-ti-sgx-updates-bbb-v1-0-9fa12ce11d8d@bootlin.com>
To: buildroot@buildroot.org
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3
Subject: [Buildroot] [PATCH 3/5] package/ti-sgx-{km,
 um}: bump to TISDK 11 versions
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Luca Ceresoli via buildroot <buildroot@buildroot.org>
Reply-To: Luca Ceresoli <luca.ceresoli@bootlin.com>
Cc: Eric Le Bihan <eric.le.bihan.dev@free.fr>,
 =?utf-8?q?K=C3=B6ry_Maincent?= <kory.maincent@bootlin.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Lothar Felten <lothar.felten@gmail.com>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This new version of the DDK installs only services libraries (libsrv_um,
libpvr_dri_support, libdbm, ...) and pvrsrvctl. It ships no
libEGL/libGLES/libgbm anymore, those libraries are now provided by the
mesa3d-pvr fork. Remove dependencies that don't apply anymore based on
that.

The new ti-sgx-um Makefile by default uses udev, so switch to it.

Also remove the S80ti-sgx init script and use the script installed by the
upstream Makefile, which however needs a rename in order to be picked by
Busybox rcS.

Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
---
 .checkpackageignore                                |  2 -
 package/ti-sgx-km/ti-sgx-km.hash                   |  5 +-
 package/ti-sgx-km/ti-sgx-km.mk                     | 28 ++++++-----
 .../0001-Makefile-do-not-install-init-script.patch | 39 ---------------
 package/ti-sgx-um/Config.in                        | 24 ----------
 package/ti-sgx-um/S80ti-sgx                        | 56 ----------------------
 package/ti-sgx-um/ti-sgx-um.hash                   |  2 +-
 package/ti-sgx-um/ti-sgx-um.mk                     | 29 ++++++-----
 8 files changed, 35 insertions(+), 150 deletions(-)

diff --git a/.checkpackageignore b/.checkpackageignore
index 9b89fee574fb..0ded92b780e4 100644
--- a/.checkpackageignore
+++ b/.checkpackageignore
@@ -836,8 +836,6 @@ package/ti-gfx/0002-fix-build-omaplfb-linux.patch lib_patch.Upstream
 package/ti-gfx/0003-km_install_modules.patch lib_patch.Upstream
 package/ti-gfx/S80ti-gfx Shellcheck lib_sysv.Variables
 package/ti-gfx/esrev.sh Shellcheck
-package/ti-sgx-um/0001-Makefile-do-not-install-init-script.patch lib_patch.Upstream
-package/ti-sgx-um/S80ti-sgx lib_sysv.Variables
 package/ti-utils/0001-plt.h-fix-build-with-gcc-10.patch lib_patch.Upstream
 package/tinyalsa/0001-include-time.h-before-asound.h.patch lib_patch.Upstream
 package/tinydtls/0001-sha2-sha2.c-fix-build-on-big-endian.patch lib_patch.Upstream
diff --git a/package/ti-sgx-km/ti-sgx-km.hash b/package/ti-sgx-km/ti-sgx-km.hash
index dcc490033ccf..af514466aa2a 100644
--- a/package/ti-sgx-km/ti-sgx-km.hash
+++ b/package/ti-sgx-km/ti-sgx-km.hash
@@ -1,3 +1,4 @@
 # Locally computed:
-sha256  4d6e556ee4d1f6e6e4a542273760b181ba23f152445240ed6d8749ef2963bbae  ti-sgx-km-cf7f48cb30abfd5df7a60c9bf4bbb1dde0d496d9-git4.tar.gz
-sha256  e9d660547691b2a9232850fd43aac16d40fd063023166fd27162020c30dc2bd4  eurasia_km/GPL-COPYING
+sha256  7619d98b928469d87f785bd55ed41ccb09fbedd9e12607d0625f6be2c673258c  ti-sgx-km-cfcc733d3d59f3287574fd4909e2cd4cd9346f3f-git4.tar.gz
+sha256  e9d660547691b2a9232850fd43aac16d40fd063023166fd27162020c30dc2bd4  GPL-COPYING
+sha256  e7beed498536f8f1b76e51a043203560a02be389a6719a493b828ad9e59939c6  MIT-COPYING
diff --git a/package/ti-sgx-km/ti-sgx-km.mk b/package/ti-sgx-km/ti-sgx-km.mk
index 8ca6dbde2ccb..1498ae8a8b5c 100644
--- a/package/ti-sgx-km/ti-sgx-km.mk
+++ b/package/ti-sgx-km/ti-sgx-km.mk
@@ -4,33 +4,35 @@
 #
 ################################################################################
 
-# This corresponds to SDK 06.01.00.08
-TI_SGX_KM_VERSION = cf7f48cb30abfd5df7a60c9bf4bbb1dde0d496d9
-TI_SGX_KM_SITE = http://git.ti.com/git/graphics/omap5-sgx-ddk-linux.git
+# TI SDK 11.02.05.02 + further commits to fix Linux 6.13+ build
+TI_SGX_KM_VERSION = cfcc733d3d59f3287574fd4909e2cd4cd9346f3f
+TI_SGX_KM_SITE = https://git.ti.com/git/graphics/omap5-sgx-ddk-linux.git
 TI_SGX_KM_SITE_METHOD = git
-TI_SGX_KM_LICENSE = GPL-2.0
-TI_SGX_KM_LICENSE_FILES = eurasia_km/GPL-COPYING
+TI_SGX_KM_LICENSE = GPL-2.0-only or MIT
+TI_SGX_KM_LICENSE_FILES = GPL-COPYING MIT-COPYING
 
 TI_SGX_KM_DEPENDENCIES = linux
 
 TI_SGX_KM_MAKE_OPTS = \
 	$(LINUX_MAKE_FLAGS) \
-	KERNELDIR=$(LINUX_DIR) \
-	TARGET_PRODUCT=$(TI_SGX_KM_PLATFORM_NAME)
+	KERNELDIR=$(LINUX_DIR)
 
-TI_SGX_KM_PLATFORM_NAME = ti335x
-
-TI_SGX_KM_SUBDIR = eurasia_km/eurasiacon/build/linux2/omap_linux
+TI_SGX_KM_PLATFORM_NAME = ti335x_linux
 
 define TI_SGX_KM_BUILD_CMDS
 	$(TARGET_MAKE_ENV) $(MAKE) $(TI_SGX_KM_MAKE_OPTS) \
-		-C $(@D)/$(TI_SGX_KM_SUBDIR)
+		BUILD=release \
+		WINDOW_SYSTEM=lws-generic \
+		PVR_BUILD_DIR=$(TI_SGX_KM_PLATFORM_NAME) \
+		-C $(@D)
 endef
 
 define TI_SGX_KM_INSTALL_TARGET_CMDS
 	$(TARGET_MAKE_ENV) $(MAKE) $(TI_SGX_KM_MAKE_OPTS) \
-		DISCIMAGE=$(TARGET_DIR) \
-		kbuild_install -C $(@D)/$(TI_SGX_KM_SUBDIR)
+		M=$(@D)/eurasiacon/binary_$(TI_SGX_KM_PLATFORM_NAME)_lws-generic_release/target_armhf/kbuild \
+		PVR_BUILD_DIR=$(TI_SGX_KM_PLATFORM_NAME) \
+		-C $(LINUX_DIR) \
+		modules_install
 endef
 
 $(eval $(generic-package))
diff --git a/package/ti-sgx-um/0001-Makefile-do-not-install-init-script.patch b/package/ti-sgx-um/0001-Makefile-do-not-install-init-script.patch
deleted file mode 100644
index 7509d4ef9d8d..000000000000
--- a/package/ti-sgx-um/0001-Makefile-do-not-install-init-script.patch
+++ /dev/null
@@ -1,39 +0,0 @@
-From afb92e4b1cd05388f519868215d0e8a4672ebb0e Mon Sep 17 00:00:00 2001
-From: Carlos Santos <unixmania@gmail.com>
-Date: Sun, 10 Nov 2019 22:44:44 -0300
-Subject: [PATCH] Makefile: do not install init script
-
-Use a custom one, made for Buildroot, instead.
-
-Signed-off-by: Carlos Santos <unixmania@gmail.com>
----
- Makefile | 3 ---
- 1 file changed, 3 deletions(-)
-
-diff --git a/Makefile b/Makefile
-index 649111a..19016f3 100755
---- a/Makefile
-+++ b/Makefile
-@@ -3,7 +3,6 @@ TARGET_PRODUCT ?= jacinto6evm
- SRCDIR = ./targetfs/${TARGET_PRODUCT}
- 
- prefix = /usr
--etcdir = /etc
- bindir = ${prefix}/bin
- incdir = ${prefix}/include
- libdir = ${prefix}/lib
-@@ -11,11 +10,9 @@ libdir = ${prefix}/lib
- all:
- 
- install: 
--	mkdir -p ${DESTDIR}${etcdir}
- 	mkdir -p ${DESTDIR}${bindir}
- 	mkdir -p ${DESTDIR}${incdir}
- 	mkdir -p ${DESTDIR}${libdir}
--	cp -ar ${SRCDIR}/etc/* ${DESTDIR}${etcdir}
- 	cp -ar ${SRCDIR}/bin/* ${DESTDIR}${bindir}
- 	cp -ar ${SRCDIR}/include/* ${DESTDIR}${incdir}
- 	cp -ar ${SRCDIR}/lib/* ${DESTDIR}${libdir}
--- 
-2.18.1
-
diff --git a/package/ti-sgx-um/Config.in b/package/ti-sgx-um/Config.in
index 13c7cc88567a..a98d05e794fc 100644
--- a/package/ti-sgx-um/Config.in
+++ b/package/ti-sgx-um/Config.in
@@ -11,14 +11,6 @@ config BR2_PACKAGE_TI_SGX_UM
 	depends on BR2_TOOLCHAIN_USES_GLIBC
 	depends on BR2_arm
 	select BR2_PACKAGE_LIBDRM
-	select BR2_PACKAGE_LIBDRM_OMAP
-	select BR2_PACKAGE_HAS_LIBEGL
-	select BR2_PACKAGE_HAS_LIBGBM
-	select BR2_PACKAGE_LIBGBM_HAS_FEATURE_DMA_BUF
-	select BR2_PACKAGE_HAS_LIBGLES
-	select BR2_PACKAGE_HAS_POWERVR
-	select BR2_PACKAGE_LIBFFI
-	select BR2_PACKAGE_WAYLAND
 	select BR2_PACKAGE_TI_SGX_KM if BR2_LINUX_KERNEL
 	help
 	  Graphics libraries for TI CPUs with SGX5xx GPU.
@@ -26,19 +18,3 @@ config BR2_PACKAGE_TI_SGX_UM
 	  For older CPUs or kernels use the ti-gfx package.
 
 	  https://git.ti.com/cgit/graphics/omap5-sgx-ddk-um-linux
-
-if BR2_PACKAGE_TI_SGX_UM
-
-config BR2_PACKAGE_PROVIDES_LIBEGL
-	default "ti-sgx-um"
-
-config BR2_PACKAGE_PROVIDES_LIBGBM
-	default "ti-sgx-um"
-
-config BR2_PACKAGE_PROVIDES_LIBGLES
-	default "ti-sgx-um"
-
-config BR2_PACKAGE_PROVIDES_POWERVR
-	default "ti-sgx-um"
-
-endif
diff --git a/package/ti-sgx-um/S80ti-sgx b/package/ti-sgx-um/S80ti-sgx
deleted file mode 100644
index 2630a0576aa3..000000000000
--- a/package/ti-sgx-um/S80ti-sgx
+++ /dev/null
@@ -1,56 +0,0 @@
-#!/bin/sh
-
-pvrsrvkm_ko="/lib/modules/$(/bin/uname -r)/extra/pvrsrvkm.ko"
-
-pvr_loaded() {
-	/sbin/lsmod | /bin/grep -q '^\<pvrsrvkm\>'
-}
-
-pvr_load() {
-	/sbin/insmod "$pvrsrvkm_ko" > /dev/null 2>&1
-}
-
-start() {
-	printf 'Loading pvrsrvkm module: '
-	pvr_loaded || pvr_load
-	status=$?
-	if [ "$status" -eq 0 ]; then
-		printf 'Starting PowerVR services: '
-		/usr/bin/pvrsrvctl --start --no-module > /dev/null 2>&1
-		status=$?
-	fi
-	if [ "$status" -eq 0 ]; then
-		echo "OK"
-	else
-		echo "FAIL"
-	fi
-	return "$status"
-}
-
-stop() {
-	printf 'Starting PowerVR services: '
-	/usr/bin/pvrsrvctl --stop > /dev/null 2>&1
-	status=$?
-	if [ "$status" -eq 0 ]; then
-		echo "OK"
-	else
-		echo "FAIL"
-	fi
-	return "$status"
-}
-
-restart() {
-	stop
-	sleep 1
-	start
-}
-
-case "$1" in
-	start|stop|restart)
-		"$1";;
-	reload)
-		restart;;
-	*)
-		echo "Usage: $0 {start|stop|restart|reload}"
-		exit 1
-esac
diff --git a/package/ti-sgx-um/ti-sgx-um.hash b/package/ti-sgx-um/ti-sgx-um.hash
index ff83d3865915..0b3eb2e628ed 100644
--- a/package/ti-sgx-um/ti-sgx-um.hash
+++ b/package/ti-sgx-um/ti-sgx-um.hash
@@ -1,3 +1,3 @@
 # Locally computed:
-sha256  1d82e42ed7114759424cf25167e95b20f2babbfad3ee2ae8ac60d12c908bc73d  ti-sgx-um-909e237baf47d0bde006ff25552f5403fd7e359d-git4.tar.gz
+sha256  9196a7ee85a0dc5ce53a59437bba8d013c384577aa279a042a53ac4fbab329f7  ti-sgx-um-84a396a4fb379f10931421e489ac8a199d6a9f2c-git4.tar.gz
 sha256  368c306246c9130b5c90a6fef2f80085f70b6225b3f552654a288c0f39fc1531  TI-Linux-Graphics-DDK-UM-Manifest.doc
diff --git a/package/ti-sgx-um/ti-sgx-um.mk b/package/ti-sgx-um/ti-sgx-um.mk
index b21eb54587e8..6572610ba6cf 100644
--- a/package/ti-sgx-um/ti-sgx-um.mk
+++ b/package/ti-sgx-um/ti-sgx-um.mk
@@ -4,32 +4,35 @@
 #
 ################################################################################
 
-# This corresponds to SDK 06.01.00.08
-TI_SGX_UM_VERSION = 909e237baf47d0bde006ff25552f5403fd7e359d
-TI_SGX_UM_SITE = http://git.ti.com/git/graphics/omap5-sgx-ddk-um-linux.git
+# This corresponds to SDK 11.02.05.02
+TI_SGX_UM_VERSION = 84a396a4fb379f10931421e489ac8a199d6a9f2c
+TI_SGX_UM_SITE = https://git.ti.com/git/graphics/omap5-sgx-ddk-um-linux.git
 TI_SGX_UM_SITE_METHOD = git
 TI_SGX_UM_LICENSE = TI TSPA License
 TI_SGX_UM_LICENSE_FILES = TI-Linux-Graphics-DDK-UM-Manifest.doc
 TI_SGX_UM_INSTALL_STAGING = YES
-TI_SGX_UM_PROVIDES = libegl libgbm libgles powervr
-TI_SGX_UM_TARGET=ti335x
+TI_SGX_UM_TARGET = ti335x_linux
+TI_SGX_UM_DEPENDENCIES = libdrm
 
-# ti-sgx-um is a egl/gles provider only if libdrm is installed
-TI_SGX_UM_DEPENDENCIES = libdrm wayland
+TI_SGX_UM_INIT_OPTS = UDEV=$(if $(BR2_INIT_SYSTEMD),true,false)
 
 define TI_SGX_UM_INSTALL_STAGING_CMDS
-	$(TARGET_MAKE_ENV) $(MAKE) -C $(@D) DISCIMAGE=$(STAGING_DIR) \
-		TARGET_PRODUCT=$(TI_SGX_UM_TARGET) install
+	$(TARGET_MAKE_ENV) $(MAKE) -C $(@D) DESTDIR=$(STAGING_DIR) \
+		TARGET_PRODUCT=$(TI_SGX_UM_TARGET) $(TI_SGX_UM_INIT_OPTS) \
+		install
 endef
 
 define TI_SGX_UM_INSTALL_TARGET_CMDS
-	$(TARGET_MAKE_ENV) $(MAKE) -C $(@D) DISCIMAGE=$(TARGET_DIR) \
-		TARGET_PRODUCT=$(TI_SGX_UM_TARGET) install
+	$(TARGET_MAKE_ENV) $(MAKE) -C $(@D) DESTDIR=$(TARGET_DIR) \
+		TARGET_PRODUCT=$(TI_SGX_UM_TARGET) $(TI_SGX_UM_INIT_OPTS) \
+		install
 endef
 
+# Rename rc.pvr so it is found by the rcS 'S??*' glob pattern
 define TI_SGX_UM_INSTALL_INIT_SYSV
-	$(INSTALL) -D -m 0755 package/ti-sgx-um/S80ti-sgx \
-		$(TARGET_DIR)/etc/init.d/S80ti-sgx
+	mv -f \
+		$(TARGET_DIR)/etc/init.d/rc.pvr \
+		$(TARGET_DIR)/etc/init.d/S80pvr
 endef
 
 $(eval $(generic-package))

-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
