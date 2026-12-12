Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BAC3606A31A
	for <buildroot@archiver.kernel.org>; Sat, 12 Dec 2026 15:29:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=L9wpwkeG;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=LWgvG3JA
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 02524812AA;
	Sat, 12 Dec 2026 15:29:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IoF1we3GbsnC; Sat, 12 Dec 2026 15:29:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BE899812DC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797089343;
	b=FRk1LkTZ1K3dHput87F6f3m7tqCVV9vm3yDjVLFVqEob7r1x2f8vaMSYx1oQKo07HJ2H
	 pE/n9X9Kl2NBkH27ryrxDEdyzZgCUYHVRucwozRlyMdaW/RZRPghaU84iat//N3Pl1NEM
	 lzPiXIYVDhNN0QIu7X5m1O70EB7bunbIwraDwihUUCWoEyig72nu8f2h/LJKkg4EzFLlt
	 Tmp95lcd+rNoR4rDVCYGSIGOLDgNbkipwoYOlBRJQ5sjGCAoiWDfil16gMmUdDFc3cm9w
	 Yf97uflMddGEzv5xhNURgGAOpSl+gFbr8ySk4mdtyGvwTe3bOSWmyaY7jn5BhVf0ngQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797089343;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=eW0IhQageFn8JBfkHBraxtKuvcHZ/F8Zme4VbNdPoLc=;
	b=FNva0PiJ+oINPrMchFhxbdIN0Mbv7niYAScyEzvFYwg//3NVkHyC0/PfOoPw2RPt7ufI
	 AjF3NTdWvS86vrHADd95MmfOKkqjotCK9ZmO20KSvMHGlxMWdvXUBe6p/zv97p+7hFeTo
	 QdbsgZoD+kF+dzrBgwO7dazKIsuO3NYjD+8ElJcvCKykz57MoEvHyds87U+ZvpWxi/k83
	 qnCkimqK99tyxKz8dcpaccraj6bqOOVHEh7O4B79X89tu71gzLHuISq70GGHFHZPmEz3s
	 KeY/A0voPznwfyMkLta6axarwE+GSZtpSf3dTSaDOw1Hpan+dMjWXhA+OPuTl9Yb3wA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=LWgvG3JA;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797089343;
	bh=eW0IhQageFn8JBfkHBraxtKuvcHZ/F8Zme4VbNdPoLc=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=L9wpwkeGGOH8SZVqXKIU78Td8fNyjHXocwJfJV05gAweOwuQuxH4LVEGoNe4/A8O8
	 x0WIXO+J9kEXNMkj6XqOBF7DQ1twMjfQ6dAKk87A7DGytcAaKrkBuOtx82DFELt8vQ
	 b4s/R+I/G0gpnY2XVIlo8BntG3QQWhm2qmTqTSZE1pGPAg4fzgls4Q15G8vEoU8dG2
	 3bU+rHWA8q2rmmPujXBW/28Z4/zS9mvP98tfGJ9MR6jaho53cRcReenRiVNvNcIbR3
	 W5dp9b0GbgwLLJ43pg7yK/tElBT5mLN93YnT+rTFr+BgcfHDw+h0TyaXWnsiegl8MK
	 KkIqWGpd+9BPg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BE899812DC;
	Sat, 12 Dec 2026 15:29:03 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 549F925E
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 15:29:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3AD08812AA
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 15:29:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dLtN40LIj8dp for <buildroot@buildroot.org>;
 Sat, 12 Dec 2026 15:29:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 789B88129F
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.165
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.165;
 helo=smtpdh20-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=LWgvG3JA
Received: from smtpdh20-2.aruba.it (smtpdh20-2.aruba.it [62.149.155.165])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 789B88129F
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 15:28:57 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id cP1qxoQUGPJBKcP1qxbmca; Sat, 12 Dec 2026 16:28:54 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797089334; bh=oO7lVPqf9hEQdpRNYc9B6dbL84JkmWaDlQYa/Lybqbo=;
 h=From:To:Subject:Date:MIME-Version;
 b=LWgvG3JA6cAlm5R6Pf7LxQbrr8FrQHwtfTLzkB/2QrMh/UtoxTqtHvx9C5vgJaBQ8
 dQjydUIHRkg+wFKCPeBs5hgDZduf5CYkc2kCBnD/za/Bz3FCKy7XaQhXiqfO3eA7oR
 vn7u1KYMzQrvBIX9XHm9G8XrFUOmXtIcYPLDVSdbEs6ghOGGx2Eq0IdShYD7NxnSNr
 myGeEeCsuQkPILywg+xGLkXuNtrA3d7FZzuO75SXBPRmb7PBZXm1xV4fIIhLDI36PC
 /meDuU+8QTITFBixeMWwBkhO9QitPufg0+AplyiXxrZyh+q4qmnRrnJ/uq6FzonovH
 EF9uErlH9Xe+Q==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Sat, 12 Dec 2026 16:28:54 +0100
Message-ID: <20261212152854.1586970-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfEUZpchnQqAT7GDefp7BlPs9R+4RPeGRrwmBfybaJnexrV7I0oG4G5aRVaVXrZdqXKUSnbjQf+dQ6QYGIGplPq+QG8EZvo0fJqo6uGOz74yzqrRnerjB
 7D5rxdnBINt7i80Pycp8gcYZxFX7GrsxohIcnMgqmMtmdvzXLQwgUqFsKua9WInuwlB4IbkgO/ghPlKEdznUeUkKqJ8/stgCNVdnzCGts/D7nBXRHKZSLWLt
 9P1aUeVazn2vz8OILxoBxd74Vw+r/MAXRdNMVnHfVkR4s8BKEBOBsRGrRzOMhDkf
Subject: [Buildroot] [PATCH] package/wireshark: bump to version 5.0.0
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Release notes:
https://www.wireshark.org/docs/relnotes/wireshark-5.0.0.html

Wireshark 5.0 dropped Qt5 support: the GUI now requires Qt6 >= 6.2 and
the USE_qt6 option is gone. So switch BR2_PACKAGE_WIRESHARK_GUI to
Qt6, depending on BR2_PACKAGE_QT6 and selecting the Qt6 modules
required by find_package(Qt6) (Core, Concurrent, Gui, Network,
PrintSupport, Svg, Widgets, Multimedia) plus host linguist tools for
LinguistTools.

Also handle the options added with this release:
- ENABLE_AMRWB: AMR-WB codec support through opencore-amr
- ENABLE_CPUINFO: CPU detection through cpuinfo
- ENABLE_SOFTWARE_UPDATE: disable it, it would query PackageKit over
  D-Bus for updates, which makes no sense on Buildroot systems

This version includes <fenv.h> unconditionally in epan/asn1.c, that is
not provided by uClibc-ng on ARM, so add a local patch pending upstream
to make it optional.

README.md hash changed due to a typo fix ("Pipline" -> "Pipeline").

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 .../0001-asn1-Make-fenv.h-optional.patch      | 84 +++++++++++++++++++
 package/wireshark/Config.in                   | 36 ++++----
 package/wireshark/wireshark.hash              |  8 +-
 package/wireshark/wireshark.mk                | 21 ++++-
 4 files changed, 123 insertions(+), 26 deletions(-)
 create mode 100644 package/wireshark/0001-asn1-Make-fenv.h-optional.patch

diff --git a/package/wireshark/0001-asn1-Make-fenv.h-optional.patch b/package/wireshark/0001-asn1-Make-fenv.h-optional.patch
new file mode 100644
index 0000000000..051b138aa2
--- /dev/null
+++ b/package/wireshark/0001-asn1-Make-fenv.h-optional.patch
@@ -0,0 +1,84 @@
+From df861ae56658131baf73663a9c6cb4a3718d84a8 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Thu, 10 Dec 2026 18:32:22 +0100
+Subject: [PATCH] asn1: Make <fenv.h> optional
+
+Commit 05940086 ("asn1: Use errno and expert items instead of
+DISSECTOR_ASSERT for get real") added an unconditional include of
+<fenv.h> to check for overflow and underflow in asn1_get_real().
+<fenv.h> is not available on every C library: for example uClibc-ng
+doesn't provide it on ARM, so the build fails with:
+
+  epan/asn1.c:20:10: fatal error: fenv.h: No such file or directory
+
+Check for <fenv.h> with CMake and, when it's missing, detect overflow
+and complete underflow from the ldexp() result instead of using the
+floating point exception flags.
+
+Assisted-by: Claude Fable 5.2
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Upstream: https://gitlab.com/wireshark/wireshark/-/merge_requests/28797
+---
+ ConfigureChecks.cmake |  1 +
+ cmakeconfig.h.in      |  3 +++
+ epan/asn1.c           | 10 ++++++++++
+ 3 files changed, 14 insertions(+)
+
+diff --git a/ConfigureChecks.cmake b/ConfigureChecks.cmake
+index abe58e5..5394b79 100644
+--- a/ConfigureChecks.cmake
++++ b/ConfigureChecks.cmake
+@@ -13,6 +13,7 @@ include(CMakePushCheckState)
+ include(CheckIncludeFile)
+ include(CheckIncludeFiles)
+ check_include_file("arpa/inet.h"            HAVE_ARPA_INET_H)
++check_include_file("fenv.h"                 HAVE_FENV_H)
+ check_include_file("grp.h"                  HAVE_GRP_H)
+ #
+ # This may require <sys/types.h> to be included
+diff --git a/cmakeconfig.h.in b/cmakeconfig.h.in
+index 2083f49..a5fae9d 100644
+--- a/cmakeconfig.h.in
++++ b/cmakeconfig.h.in
+@@ -103,6 +103,9 @@
+ /* Define if you have the 'dlget' function. */
+ #cmakedefine HAVE_DLGET 1
+ 
++/* Define to 1 if you have the <fenv.h> header file. */
++#cmakedefine HAVE_FENV_H 1
++
+ /* Define to 1 if you have the <grp.h> header file. */
+ #cmakedefine HAVE_GRP_H 1
+ 
+diff --git a/epan/asn1.c b/epan/asn1.c
+index a24b803..d4daa06 100644
+--- a/epan/asn1.c
++++ b/epan/asn1.c
+@@ -17,7 +17,9 @@
+ #include <stdlib.h>
+ #include <math.h>
+ #include <errno.h>
++#ifdef HAVE_FENV_H
+ #include <fenv.h>
++#endif
+ 
+ #include <epan/packet.h>
+ #include <wsutil/pint.h>
+@@ -358,9 +360,17 @@ double asn1_get_real(const uint8_t *real_ptr, int len, int *err) {
+       #pragma STDC FENV_ACCESS ON
+ #endif
+       errno = 0;
++#ifdef HAVE_FENV_H
+       feclearexcept(FE_ALL_EXCEPT);
++#endif
+       val = ldexp((double) S * N, exp);
++#ifdef HAVE_FENV_H
+       if (errno || fetestexcept(FE_OVERFLOW | FE_UNDERFLOW)) {
++#else
++      /* Without <fenv.h> (e.g. uClibc-ng on some architectures) detect
++       * overflow and complete underflow from the result. */
++      if (errno || isinf(val) || (N != 0 && val == 0)) {
++#endif
+         *err = ERANGE;
+       }
+ #ifndef _MSC_VER
diff --git a/package/wireshark/Config.in b/package/wireshark/Config.in
index 894e629b1a..305c14c16c 100644
--- a/package/wireshark/Config.in
+++ b/package/wireshark/Config.in
@@ -21,28 +21,26 @@ config BR2_PACKAGE_WIRESHARK
 if BR2_PACKAGE_WIRESHARK
 
 config BR2_PACKAGE_WIRESHARK_GUI
-	bool "Qt5 GUI"
+	bool "Qt6 GUI"
 	default y
-	depends on BR2_INSTALL_LIBSTDCPP # qt5
-	depends on BR2_HOST_GCC_AT_LEAST_5 # qt5
-	depends on BR2_TOOLCHAIN_HAS_THREADS_NPTL # qt5
-	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_5 # qt5
-	depends on BR2_PACKAGE_HAS_UDEV # qt5 input
-	select BR2_PACKAGE_QT5
-	select BR2_PACKAGE_QT5BASE_FONTCONFIG # runtime
-	select BR2_PACKAGE_QT5BASE_PNG # runtime
-	select BR2_PACKAGE_QT5BASE_WIDGETS
-	select BR2_PACKAGE_QT5MULTIMEDIA
-	select BR2_PACKAGE_QT5SVG
-	select BR2_PACKAGE_QT5TOOLS
-	select BR2_PACKAGE_QT5TOOLS_LINGUIST_TOOLS
+	depends on BR2_PACKAGE_QT6
+	select BR2_PACKAGE_HOST_QT6TOOLS
+	select BR2_PACKAGE_HOST_QT6TOOLS_LINGUIST_TOOLS
+	select BR2_PACKAGE_QT6BASE
+	select BR2_PACKAGE_QT6BASE_CONCURRENT
+	select BR2_PACKAGE_QT6BASE_FONTCONFIG # runtime
+	select BR2_PACKAGE_QT6BASE_GUI
+	select BR2_PACKAGE_QT6BASE_NETWORK
+	select BR2_PACKAGE_QT6BASE_PNG # runtime
+	select BR2_PACKAGE_QT6BASE_PRINTSUPPORT
+	select BR2_PACKAGE_QT6BASE_WIDGETS
+	select BR2_PACKAGE_QT6MULTIMEDIA
+	select BR2_PACKAGE_QT6SVG
 	help
-	  Enable Qt5 GUI
+	  Enable Qt6 GUI
 
-comment "Qt5 GUI needs a udev /dev management and a toolchain w/ C++, NPTL, host gcc >= 5.0, gcc >= 5.0"
-	depends on !BR2_PACKAGE_HAS_UDEV || !BR2_INSTALL_LIBSTDCPP || \
-		!BR2_TOOLCHAIN_HAS_THREADS_NPTL || !BR2_TOOLCHAIN_GCC_AT_LEAST_5 || \
-		!BR2_HOST_GCC_AT_LEAST_5
+comment "Qt6 GUI needs Qt6"
+	depends on !BR2_PACKAGE_QT6
 
 endif # BR2_PACKAGE_WIRESHARK
 
diff --git a/package/wireshark/wireshark.hash b/package/wireshark/wireshark.hash
index ee16b33273..129942f3d5 100644
--- a/package/wireshark/wireshark.hash
+++ b/package/wireshark/wireshark.hash
@@ -1,7 +1,7 @@
-# From https://www.wireshark.org/download/src/all-versions/SIGNATURES-4.6.10.txt
-sha1  526f19be64b6d19676d0cbad5ecb03a1f5a43a7d  wireshark-4.6.10.tar.xz
-sha256  268f41bdf8acee561b670217cf6ea74cf9e779477543e59f92f1cd00294a03dd  wireshark-4.6.10.tar.xz
+# From https://www.wireshark.org/download/src/all-versions/SIGNATURES-5.0.0.txt
+sha1  276bd93e58f3a06eebb52bb0737985d4894a269d  wireshark-5.0.0.tar.xz
+sha256  59d896be406d75f1d2e43d461f9804ffcba6218242a8a1fd4bb2cfda3f1e2b8a  wireshark-5.0.0.tar.xz
 
 # Locally calculated
 sha256  edaef632cbb643e4e7a221717a6c441a4c1a7c918e6e4d56debc3d8739b233f6  COPYING
-sha256  39887d884b6473f5897c915ae8e9497e5bc2c1f6decec2ce820d5fd716d763cc  README.md
+sha256  4fa734571eb7e326f7bdacb527ccf269f63021f94afd9aa67b16d7ca2f454075  README.md
diff --git a/package/wireshark/wireshark.mk b/package/wireshark/wireshark.mk
index afbd8d5bb5..8dcbbe44f5 100644
--- a/package/wireshark/wireshark.mk
+++ b/package/wireshark/wireshark.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-WIRESHARK_VERSION = 4.6.10
+WIRESHARK_VERSION = 5.0.0
 WIRESHARK_SOURCE = wireshark-$(WIRESHARK_VERSION).tar.xz
 WIRESHARK_SITE = https://www.wireshark.org/download/src/all-versions
 WIRESHARK_LICENSE = wireshark license
@@ -26,6 +26,7 @@ WIRESHARK_CONF_OPTS = \
 	-DENABLE_ILBC=OFF \
 	-DENABLE_PCAP=ON \
 	-DENABLE_SMI=OFF \
+	-DENABLE_SOFTWARE_UPDATE=OFF \
 	-DENABLE_WERROR=OFF \
 	-DHAVE_C99_VSNPRINTF=ON \
 	-DLEMON_C_COMPILER=$(HOSTCC_NOCCACHE)
@@ -41,8 +42,8 @@ WIRESHARK_CONF_OPTS += -DENABLE_LTO=OFF
 endif
 
 ifeq ($(BR2_PACKAGE_WIRESHARK_GUI),y)
-WIRESHARK_CONF_OPTS += -DBUILD_wireshark=ON -DUSE_qt6=OFF
-WIRESHARK_DEPENDENCIES += qt5base qt5multimedia qt5svg qt5tools
+WIRESHARK_CONF_OPTS += -DBUILD_wireshark=ON
+WIRESHARK_DEPENDENCIES += host-qt6tools qt6base qt6multimedia qt6svg
 else
 WIRESHARK_CONF_OPTS += -DBUILD_wireshark=OFF
 endif
@@ -54,6 +55,13 @@ else
 WIRESHARK_CONF_OPTS += -DENABLE_BCG729=OFF
 endif
 
+ifeq ($(BR2_PACKAGE_OPENCORE_AMR),y)
+WIRESHARK_CONF_OPTS += -DENABLE_AMRWB=ON
+WIRESHARK_DEPENDENCIES += opencore-amr
+else
+WIRESHARK_CONF_OPTS += -DENABLE_AMRWB=OFF
+endif
+
 ifeq ($(BR2_PACKAGE_BROTLI),y)
 WIRESHARK_CONF_OPTS += -DENABLE_BROTLI=ON
 WIRESHARK_DEPENDENCIES += brotli
@@ -61,6 +69,13 @@ else
 WIRESHARK_CONF_OPTS += -DENABLE_BROTLI=OFF
 endif
 
+ifeq ($(BR2_PACKAGE_CPUINFO),y)
+WIRESHARK_CONF_OPTS += -DENABLE_CPUINFO=ON
+WIRESHARK_DEPENDENCIES += cpuinfo
+else
+WIRESHARK_CONF_OPTS += -DENABLE_CPUINFO=OFF
+endif
+
 ifeq ($(BR2_PACKAGE_GNUTLS),y)
 WIRESHARK_CONF_OPTS += -DENABLE_GNUTLS=ON
 WIRESHARK_DEPENDENCIES += gnutls
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
