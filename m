Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 491EE606A32F
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 12:30:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=CaAjaQrG
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1850F821AC;
	Sat, 19 Dec 2026 12:30:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Gfmmj4sBu64O; Sat, 19 Dec 2026 12:30:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 25E4782234
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797683428;
	b=Jdr59vJ83wshXivS7jV0tSTuTCdtXOLFN/7NCl2RQW6Vx+hIkfl+1RhPQTTNqciX3igx
	 gxBWFzkqmup/k8wHHB43RxF/ne7y9qxCLiDMartmW0LMxXIH4V0heLv1OPzuICYrEZlse
	 mJgUNQkTVbn0dwqHMh+d8s/kjHqPBafm9zGeKJDU028d92C/BVgX5fOvZ1DHaaeHrNKOQ
	 uEQXjPgqz3S5WiQoTDP1ivCTZz76rYHNOShMG06FeKzJo8hOGSkZudSJgOZoM/cxA9Fz5
	 VlxFDEK3a5tmXynekIUTRmHcvwmrze8upIaNSYND2gUZHSE74TpH+b2gV6Mpr+w539Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797683428;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:Date:
	 To:Message-ID:Mail-Followup-To:MIME-Version:Content-Disposition:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=yawoIMQ/lqDhzAXHJbxk/vgYR4XEGHXycBrmXXhEBws=;
	b=KlRAv5Eao9ZoOEAE5QQ0iUMh0AnU4eYwbQnVUwF4LziF39045mWvMpn/tUu4Sbc8p/Tj
	 YCEYCZ31r8H2Yeag2+Q5XKKGb+yZRbrohxR3G7kT4ZiqoYBHMxrOXTiilvOtaHScAlDP5
	 f1pfUbzPwCRvJ/+9l6oZDZ6+l0vfVZSwm2k7FFmD8Tntwn/JvwreQetk7iISQhaLzJuu2
	 uV/f4VlHnGQqd4yvFYBmReUFWS3HbKj7ymNcBd0D1ScaUdtUiWQ3vE4Qz/EYfR0Nhp4Dv
	 pVAZ6Ji3Xz44e2WM5m45BeCA7hN2ipz2TKXiBUiWaA+7OPF3s+XhtkHOAJHysKcWtlA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797683428;
	bh=yawoIMQ/lqDhzAXHJbxk/vgYR4XEGHXycBrmXXhEBws=;
	h=Date:To:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:From;
	b=CaAjaQrG+z/c3nBnr8O6IRK/VfqhtLto6rJxeCEEv8TUGV6UGtERqJKNFp8hQnYEM
	 uWwayhGP4TL85PlbFVriFZTSI9YLjOsxOnPZZI5KaEp9kefp8Qa0pPRB61FnZz3jaU
	 r6mo/LsIlFh/RxgLb+6FcmaWURwVlCU8pnDgYD3thdulTTFowWyxKO4Mu/HmExKS6h
	 YiZaASK70TVVCFfIW1fd0/rOTB7YGtPzL95R2V13PUsR1YQDtQwR7jNRh9ZkUInhrY
	 ZPRSrg1GspF5j1N7G1mkhMe/Rptk0XITqheITthPdAZKFuedwClulVgJLx0vvQAMzc
	 HVhTRX5BpK0nQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 25E4782234;
	Sat, 19 Dec 2026 12:30:28 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 3EAF5F3
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 12:30:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 2473E40068
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 12:30:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vqLBdkjKc3TZ for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 12:30:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 71DA240063
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=89.238.66.15;
 helo=helium.openadk.org; envelope-from=wbx@openadk.org; receiver=<UNKNOWN> 
Received: from helium.openadk.org (helium.openadk.org [89.238.66.15])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 71DA240063
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 12:30:24 +0000 (UTC)
Received: from waldemar-brodkorb.de
 (ipservice-092-208-068-011.092.208.pools.vodafone-ip.de [92.208.68.11])
 by helium.openadk.org (Postfix) with ESMTPSA id 2839F31E0DA8
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 13:30:22 +0100 (CET)
Date: Sat, 19 Dec 2026 13:30:12 +0100
To: buildroot@buildroot.org
Message-ID: <ayZ41GnkmDGpDtBG@waldemar-brodkorb.de>
Mail-Followup-To: buildroot@buildroot.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
Subject: [Buildroot] [PATCH v2] package/x11r7/xserver_xorg-server: fix
 runtime problem
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Waldemar Brodkorb via buildroot <buildroot@buildroot.org>
Reply-To: Waldemar Brodkorb <wbx@openadk.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When running Qemu X86_64 with libgbm active in the Buildroot config
the Xorg server does not start because of missing libgbm symbol in
the modesetting driver. This is triggered in a config with
glamor enabled together with libgbm, as on qemu_x86_64 with mesa3d.

Fix this with a small patch against modesettings driver Makefile.am.

We need to add font-util for successful autoreconf.

Signed-off-by: Waldemar Brodkorb <wbx@openadk.org>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...02-modesetting-driver-needs-GBM_LIBS.patch | 30 +++++++++++++++++++
 package/x11r7/xserver_xorg-server/Config.in   |  1 +
 .../xserver_xorg-server.mk                    |  3 ++
 3 files changed, 34 insertions(+)
 create mode 100644 package/x11r7/xserver_xorg-server/0002-modesetting-driver-needs-GBM_LIBS.patch

diff --git a/package/x11r7/xserver_xorg-server/0002-modesetting-driver-needs-GBM_LIBS.patch b/package/x11r7/xserver_xorg-server/0002-modesetting-driver-needs-GBM_LIBS.patch
new file mode 100644
index 0000000000..df25d73f92
--- /dev/null
+++ b/package/x11r7/xserver_xorg-server/0002-modesetting-driver-needs-GBM_LIBS.patch
@@ -0,0 +1,30 @@
+From fb22307f7e28127bae19e7e394c7f3784bb8dd97 Mon Sep 17 00:00:00 2001
+From: Waldemar Brodkorb <wbx@openadk.org>
+Date: Sun, 21 Sep 2025 20:49:56 +0200
+Subject: [PATCH] modesetting driver needs GBM_LIBS
+
+When libgbm.so is around the modesetting driver needs to link against
+the library. Otherwise you get an undefined symbol.
+
+Signed-off-by: Waldemar Brodkorb <wbx@openadk.org>
+Upstream: https://gitlab.freedesktop.org/xorg/xserver/-/issues/1378
+---
+ hw/xfree86/drivers/modesetting/Makefile.am | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/hw/xfree86/drivers/modesetting/Makefile.am b/hw/xfree86/drivers/modesetting/Makefile.am
+index 961c57408..ac5091be3 100644
+--- a/hw/xfree86/drivers/modesetting/Makefile.am
++++ b/hw/xfree86/drivers/modesetting/Makefile.am
+@@ -41,7 +41,7 @@ AM_CPPFLAGS = \
+ 
+ modesetting_drv_la_LTLIBRARIES = modesetting_drv.la
+ modesetting_drv_la_LDFLAGS = -module -avoid-version
+-modesetting_drv_la_LIBADD = $(UDEV_LIBS) $(DRM_LIBS)
++modesetting_drv_la_LIBADD = $(UDEV_LIBS) $(DRM_LIBS) $(GBM_LIBS)
+ modesetting_drv_ladir = @moduledir@/drivers
+ 
+ modesetting_drv_la_SOURCES = \
+-- 
+2.47.3
+
diff --git a/package/x11r7/xserver_xorg-server/Config.in b/package/x11r7/xserver_xorg-server/Config.in
index 89410f22bb..dffe9002d7 100644
--- a/package/x11r7/xserver_xorg-server/Config.in
+++ b/package/x11r7/xserver_xorg-server/Config.in
@@ -10,6 +10,7 @@ config BR2_PACKAGE_XSERVER_XORG_SERVER
 	select BR2_PACKAGE_XFONT_FONT_ALIAS
 	select BR2_PACKAGE_XFONT_FONT_MISC_MISC
 	select BR2_PACKAGE_XFONT_FONT_CURSOR_MISC
+	select BR2_PACKAGE_XFONT_FONT_UTIL # required for autoreconf
 	select BR2_PACKAGE_XLIB_LIBX11
 	select BR2_PACKAGE_XLIB_LIBXAU
 	select BR2_PACKAGE_XLIB_LIBXCURSOR
diff --git a/package/x11r7/xserver_xorg-server/xserver_xorg-server.mk b/package/x11r7/xserver_xorg-server/xserver_xorg-server.mk
index d1596a8a3f..22b449b6c3 100644
--- a/package/x11r7/xserver_xorg-server/xserver_xorg-server.mk
+++ b/package/x11r7/xserver_xorg-server/xserver_xorg-server.mk
@@ -13,9 +13,12 @@ XSERVER_XORG_SERVER_CPE_ID_VENDOR = x.org
 XSERVER_XORG_SERVER_CPE_ID_PRODUCT = x_server
 XSERVER_XORG_SERVER_SELINUX_MODULES = xdg xserver
 XSERVER_XORG_SERVER_INSTALL_STAGING = YES
+XSERVER_XORG_SERVER_AUTORECONF = YES
 
+# xfont_font-util required for autoreconf
 XSERVER_XORG_SERVER_DEPENDENCIES = \
 	xutil_util-macros \
+	xfont_font-util \
 	xlib_libX11 \
 	xlib_libXau \
 	xlib_libXdmcp \
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
