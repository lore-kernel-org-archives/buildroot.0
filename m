Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3EE1606A320
	for <buildroot@archiver.kernel.org>; Wed, 16 Dec 2026 10:08:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=N0qiOxlR;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ddgqX5Q9
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C67A44055E;
	Wed, 16 Dec 2026 10:08:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mwQXRK4cFnIq; Wed, 16 Dec 2026 10:08:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 63C5A4056A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797415698;
	b=bc0EdDmFnh3tc0kL2ddVysLi978ZH+0zsof0SylnLMNaQlHc7+Hzjm8RHQFiLtiPo1rj
	 f+LPlHStQUFEZc6k4hTSgDTZkbCB1CfNxeyVeY0toCIU0vsRJtguPPGqYzme/CTjgqIQx
	 z+kEIbsuEjz/z8wHWwWi/ODjIWa7FMsISIpK7zB8gcITeYJ3h+vskN9cjczMBLPCz+LNj
	 8MCjRKDz470x6i2ZqRoTGHcJB6XJnzxKlAD6DYxlD8TUbc69/PpPL1j4KzUqEyOyGeiND
	 5DcsaWX9CMCefjmi5AqOChEJvlW2+IwrX7LKu9dOnqBTN8ffwnEA7gjt4urfhfxenAA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797415698;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=SmAsRO00xX6D9vRgYTTi2WrLVnThrD1x9W5e/HG4zBE=;
	b=KYO8Ba8dpwH02fx/k99RtSmnMznEFwfKEcTvnXoCVjBeVkumKvHOHzWHd41sCoR936qH
	 C9yfevu04YlSBqARxtcc0Uq67yN4oBgkUK172cc+8TVWDBK2+C2jGHh6DWR7f5l/1iKmN
	 hL0FWH/IG9xtbiHWxvNbVaexv2CQodqZheMAsNSl0gTEqIZSGgJ5MV7WZey7OcaYIDrYN
	 rJKnSQGHmpJtTAIkrcQrdiPBOCTM5sFe3D0q8Xd27kmuLjP2xNC69n9ui1JQN5qm3ZGlM
	 sf0fAx5q9q6eTRzaQj+jecrY1gDqyXykQ3lqRiuakT60FVDeWs6utRDIJc3xm0UCyGA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ddgqX5Q9;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797415698;
	bh=SmAsRO00xX6D9vRgYTTi2WrLVnThrD1x9W5e/HG4zBE=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=N0qiOxlRtv4IW+zSDYfWzQfOKiK08vGsPEm8nUkGdnx94yBsd0CGLHZNguj0Ywl3q
	 3D0zTp11GRu5VTOhfz90kGlbaDyGt+uEmILrq7xfYjtm3JfYrihg36W0vbhsS+fLwn
	 9fuVgofiyMmSqnxkzZWamcx9X9a58XbQPUhei2h4tE7ZT+fIro+JiqJdS4TxMTfn90
	 WJKictcRmRQFpYqAJwrSkYC1k9P6CssYvg4f2ndQFe4f+1w/xHkzFLDPVoW2GrAFuP
	 +8GpdKE6qjPJd8vFQXlnPKuQqZgisjpxkMineqVHBqSLKfZZU3NMCSeXHEoz/dbsxX
	 yRwgU4nDozFdg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 63C5A4056A;
	Wed, 16 Dec 2026 10:08:18 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 5C6CE1BF
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 10:08:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4E3A940586
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 10:08:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mECXzmXc6Ylo for <buildroot@buildroot.org>;
 Wed, 16 Dec 2026 10:08:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 479984055E
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.117;
 helo=smtpdh17-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=ddgqX5Q9
Received: from smtpdh17-2.aruba.it (smtpdh17-2.aruba.it [62.149.155.117])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 479984055E
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 10:08:13 +0000 (UTC)
Received: from localhost.localdomain ([87.6.138.161])
 by Aruba SMTP with ESMTPSA
 id dlvexGPY1keHhdlvexYoQE; Wed, 16 Dec 2026 11:08:10 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797415690; bh=93moqJ0kbtYPp4z20UTRb6ZeEwUW5xCDlG9EF6L5LE8=;
 h=From:To:Subject:Date:MIME-Version;
 b=ddgqX5Q9ErflooUjYUEF2plyUY5A4ugb5YcR7zReu8GTZlkA0a6yFYZM5A8UeTVsX
 XA8GZG2OlCW/1cOQHMsjs396FLrnELCsBUdsmbrF0iUenMTMMoMEjX2g4J8XbKgwxS
 fXLdkLhXfOAAgBJK2bf2GnlCQBmjSR0VgYH/4Zsr4zC6j9N/+p0uf4tbDDgDSXiE73
 SHuTTpUWVoUPVRhkHk8MEWT56wUXZ3rFGNVapDZJVdEcu5oh1U+TWjq7lrz3rNMz4d
 Htl4exapovjrQToTlA5RtA/WTH+zEBzCTMAxoKLDszPco4Z0PrtT/zKFPSa/PRpUrG
 oxk0FvGB8SBjA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Wed, 16 Dec 2026 11:08:10 +0100
Message-ID: <20261216100810.3883934-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfAN/aNX17RPeg0WdYMSvcUTeI0A3BhfftHYsPgs3l14Itl4WIRlnE3bOpvw/cSmlYmryiZTQmd8Fu8xPSe/vb4WZiza36eKX8i/1I+eEAMuwpDztE3nU
 QEL0Y0J5esh+kCxaXgAi5kFnrG6msA00DVQdGp5Xn6ba1WBh1kIQJqXTZAvqyiILZ0eQUOUBBsFZ90e8zZI5tzovI91P0jUw7CyRqsvx6msW18x84Rvb04VW
 ixxM1+Q/9J7lhYYdDQjuBMo/q5TQryyEdG5H+YMohBw=
Subject: [Buildroot] [PATCH v2] package/wireshark: bump to version 5.0.0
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
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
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
to check the ldexp() result instead of using <fenv.h>.

README.md hash changed due to a typo fix ("Pipline" -> "Pipeline").

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
v1 -> v2:
- update the local patch to the version now in the upstream merge
  request, that checks the ldexp() result instead of making <fenv.h>
  optional, as suggested by Guy Harris
---
 ...ldexp-result-instead-of-using-fenv.h.patch | 103 ++++++++++++++++++
 package/wireshark/Config.in                   |  36 +++---
 package/wireshark/wireshark.hash              |   8 +-
 package/wireshark/wireshark.mk                |  21 +++-
 4 files changed, 142 insertions(+), 26 deletions(-)
 create mode 100644 package/wireshark/0001-asn1-Check-the-ldexp-result-instead-of-using-fenv.h.patch

diff --git a/package/wireshark/0001-asn1-Check-the-ldexp-result-instead-of-using-fenv.h.patch b/package/wireshark/0001-asn1-Check-the-ldexp-result-instead-of-using-fenv.h.patch
new file mode 100644
index 0000000000..e004471c36
--- /dev/null
+++ b/package/wireshark/0001-asn1-Check-the-ldexp-result-instead-of-using-fenv.h.patch
@@ -0,0 +1,103 @@
+From 8e09b2ae46c75a43578be85cbf18535e50562ec8 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Thu, 10 Dec 2026 19:03:40 +0100
+Subject: [PATCH] asn1: Check the ldexp() result instead of using <fenv.h>
+
+Commit 05940086 ("asn1: Use errno and expert items instead of
+DISSECTOR_ASSERT for get real") added an unconditional include of
+<fenv.h> to check for overflow and underflow in asn1_get_real().
+<fenv.h> is not available on every C library: for example uClibc-ng
+doesn't provide it on ARM, so the build fails with:
+
+  epan/asn1.c:20:10: fatal error: fenv.h: No such file or directory
+
+S * N is always finite, so ldexp() overflows to +/-HUGE_VAL and
+underflows completely to (signed) zero. Checking the result therefore
+detects the same overflows and complete underflows as the floating
+point exception flags, is cheaper, and doesn't depend on errno, which
+ldexp() sets on some C libraries and not on others.
+
+The only behaviour change is partial underflow: a non-zero subnormal
+result that is inexact used to be reported as ERANGE and is now
+accepted as a valid REAL, since the value is representable, just with
+reduced precision.
+
+So drop <fenv.h>, the STDC FENV_ACCESS pragma, the MSVC float_control
+and fenv_access pragmas and the errno check, and check the ldexp()
+result only.
+
+Suggested-by: Guy Harris <gharris@sonic.net>
+Assisted-by: Claude Fable 5.2
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Upstream: https://gitlab.com/wireshark/wireshark/-/merge_requests/28797
+---
+ epan/asn1.c | 32 +++++---------------------------
+ 1 file changed, 5 insertions(+), 27 deletions(-)
+
+diff --git a/epan/asn1.c b/epan/asn1.c
+index a24b803..10e0610 100644
+--- a/epan/asn1.c
++++ b/epan/asn1.c
+@@ -17,7 +17,6 @@
+ #include <stdlib.h>
+ #include <math.h>
+ #include <errno.h>
+-#include <fenv.h>
+ 
+ #include <epan/packet.h>
+ #include <wsutil/pint.h>
+@@ -198,13 +197,6 @@ asn1_get_overflow(uint8_t first_octet, int S) {
+   }
+ }
+ 
+-#ifdef _MSC_VER
+-/* MSVC way of turning on floating point exceptions. */
+-#pragma float_control(precise, on, push)
+-#pragma float_control(except, on)
+-#pragma fenv_access(on)
+-#endif
+-
+ double asn1_get_real(const uint8_t *real_ptr, int len, int *err) {
+   uint8_t octet;
+   const uint8_t *p;
+@@ -348,24 +340,14 @@ double asn1_get_real(const uint8_t *real_ptr, int len, int *err) {
+       val = S * HUGE_VAL;
+       *err = ERANGE;
+     } else {
+-#ifndef _MSC_VER
+-      /* According to the C standard (7.6.1), #pragma STDC FENV_ACCESS ON can
+-       * appear at the start of a compound statement (i.e., here), and then
+-       * it is restored to its previous state. GCC doesn't support the pragma
+-       * and will warn about an unknown pragma. Luckily it doesn't need it
+-       * either, but some compilers might. */
+-      DIAG_OFF(unknown-pragmas)
+-      #pragma STDC FENV_ACCESS ON
+-#endif
+-      errno = 0;
+-      feclearexcept(FE_ALL_EXCEPT);
++      /* S * N is always finite, so ldexp() overflows to +/-HUGE_VAL and
++       * underflows completely to (signed) zero. Check the result rather
++       * than errno or the floating point exception flags: ldexp() may or
++       * may not set errno, and <fenv.h> isn't available everywhere. */
+       val = ldexp((double) S * N, exp);
+-      if (errno || fetestexcept(FE_OVERFLOW | FE_UNDERFLOW)) {
++      if (isinf(val) || (N != 0 && val == 0)) {
+         *err = ERANGE;
+       }
+-#ifndef _MSC_VER
+-      DIAG_ON(unknown-pragmas)
+-#endif
+     }
+   } else if (octet & 0x40) {  /* SpecialRealValue */
+     switch (octet & 0x3F) {
+@@ -398,10 +380,6 @@ double asn1_get_real(const uint8_t *real_ptr, int len, int *err) {
+   return val;
+ }
+ 
+-#ifdef _MSC_VER
+-#pragma float_control(pop)
+-#endif
+-
+ /*
+  * Editor modelines  -  https://www.wireshark.org/tools/modelines.html
+  *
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
index 41688d3771..2aba07e42b 100644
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
