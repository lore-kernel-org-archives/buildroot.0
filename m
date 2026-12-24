Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7442606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 06:57:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=g53vpml/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=hSXoA03u
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 85A4B40CF9;
	Thu, 24 Dec 2026 06:57:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VtBz1ckUZLpR; Thu, 24 Dec 2026 06:57:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 403DB40CD7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798095449;
	b=cXeN/s6UfhMc06ioUKjfh+y/n6PBCvttBpJKLbBc/xik4f2KadP6CcAS91CxqCdCbg/m
	 rJY/ci0gYKvo4rh/WDk94E6E+Pzyrdk69VII6C5w/Y48Tfsgd+bF8EdXsf/fY4TgaR4l3
	 Do7OLsrlcIDMc8AKGe76IDKud6uZs6EFF5Xbv1b5kQ8Kx92prZhTSD1KNN0uwbvpK/XaN
	 10l4vqVAkvRmg5CO2OoWwYst9kIU1KYpPMTocfBlVz6oBVOc/CQF6SlVwlZuBR53/o5PF
	 SyAtIrJBqUC9DSo61JEPtBCLg8X1C1uY2yM1kOsT1iRzuDLMn1oOVzaBx2uroNKq9og==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798095449;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=BPjszDE+ETvN26ZFL0GiGfIQqUpEcleJ9sDrs9pd9+c=;
	b=OHRG3oBVpdvHu9Iq7a0KqA1UgFWiE/D8iIDpsWwUvAnFOyZmeA2JiSY08FNTZcbYTJd7
	 83g4WoIzLqnblAMk/+KikZrj35nl8ho3rKelTwDIl3zXIWuf33QcpBb54RFw9OIXxqIlm
	 +2FU1ATDfn279r4zoOSN8RrfP5rw0DhR9kHUajwX+arlSu8G+hVJ3ZMxcf88AE5RcYJwY
	 v/xNyiEJtQrQMdXjWrXYKOvvDpuy7z3siXu18iMvCuZvzROXnlem8Qhplr10gefo9lYs6
	 ebINUV8DFRRgMtKt7mveDqNUyrlXccosE4I3rmjL6TbKka/r1VDtsRegITvjuQW8uOw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798095449;
	bh=BPjszDE+ETvN26ZFL0GiGfIQqUpEcleJ9sDrs9pd9+c=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=g53vpml/mNy6sS/dn0gr4uJJmwSStlpDcuTQH/WvSWfIghUMGsm79Gmg+oz6DTp21
	 rRkHrMz/nqWpo/f9pyU7GRYfB1JjfX9ge3SjQB0auBOPTdjP4Gxcj4kgll2sJhRayA
	 ZrJ9kv4GdclxTyVr0+BZ+R0MTHLa5lCxOJ1ZbmFfQLVd0SVN7AYsUrAnetLhFfGHQP
	 432UKLfUXbYzcOTD7amysg4olBs5kHsNyIEnPwYmF/yGS/B79V8gkmhEpfZRMHm/51
	 Z0k6NknhuYNYlcWzhu9/HIATB5SgaWWYhZ0OR2umOJJgHJBCoNSu0WvlJBw1YsgXUw
	 s8Nn7uQKSt66g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 403DB40CD7;
	Thu, 24 Dec 2026 06:57:29 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1862A2A8
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:57:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id F19868071B
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:57:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8afz_KlAhoic for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 06:57:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 0CFBA80772
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=62.149.156.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.56;
 helo=smtpcmd0756.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=hSXoA03u
Received: from smtpcmd0756.aruba.it (smtpcmd0756.aruba.it [62.149.156.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0CFBA80772
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:57:22 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gclLxIOKGiOfWgclMx6M0s; Thu, 24 Dec 2026 07:57:20 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798095440; bh=2ToLkWiuQ34Q4EVPZUt0Jy+jGo4uJp4p0bUJRXtB8WM=;
 h=From:To:Subject:Date:MIME-Version;
 b=hSXoA03u7hKhauJqY3xUKuR9Mf9GqwBLGNTYDb/0iPqjyiMg8Vaqawy79BuR1SM30
 UMZ8tALR02o3/t83g5EjcOqfKkIGt89EOtIAAuUFDdVey3hXdVRVImHU698SQ4DB/S
 PRoaRLJQGkIsvq+ZsmRKYrxUFLS7gTm6A+x79umqmEEFWal93whX6Ic04s28hL89oc
 U77eo/KQhe43ICcSPc6/aNhPelfY69a/eHwyFEFgRgQG29u7iJmkKXWB0stxGn5dLM
 CHG6PUcD/58C10itYr1RKDhdmdNmVNtXogQyZlgbSzx8xjG6MFzQGBPWGgSz3aGSwh
 ajdCBDzM7V/8g==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Thu, 24 Dec 2026 07:57:14 +0100
Message-ID: <e4d1d1cc928a5cfdd1950ddc66b1b56f7c1e7ae6.1798074661.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1798074661.git.giulio.benetti@benettiengineering.com>
References: <cover.1798074661.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfPbyDBAG5FbB0FR8isz4OSj3fraLwvOwiOIL69P5cFNZ9931vUU6bKvpWsed7HqwAeWrrdYfaBn4Yg1kPSle6+hmcvMmt+WQYh16u9vnl9PgUlraOUj6
 G476lpvjd5DEY3F0U2Ele/KlGnbeXDow74ahsVO0jEU5RYrw5RnhNTKNvjewdF6nZm7vOTcXqLkSpgs3bFJKaHAsCf+csHdCa0qluGnFyAMLvkRDkJFnoDYv
 xzPpc1vXWlueK+2EzcgKZK6OL0mwKkEVhcrgqlckIRdJbtCPgRguC6NLc83h8oo5E0HfaI2dtAnzDILwGrzh4A==
Subject: [Buildroot] [PATCH 12/21] package/sunxi-mali: new package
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

This package installs the binary user-space libraries for the ARM Mali
GPUs of the Allwinner SoCs, from the libgpu repository of the Allwinner
Tina5.0 AIOT Linux SDK, published on GitLab:

- Mali-400 (A10, A20, A33, H3, R40, ...): Utgard r8p1, fbdev, 32-bit
  ARM, hard or soft float. It needs a Utgard kernel driver with API
  version 900, as the one of mali-utgard-driver.
- Mali-G31 (H616, H618, H313, H700): Bifrost r20p0 for fbdev, with
  OpenCL, and r49p4 for Wayland.
- Mali-G57 (A523, A527, T527): Valhall (job manager) r32p0 for fbdev,
  Wayland, GBM (DRM/KMS) or X11, with OpenCL and, but for fbdev, Vulkan.

The Mali-G31 and Mali-G57 libraries both accept the 11.46 kbase
user/kernel interface of mali-bifrost-driver, which supports both GPUs.

The repository contains all the libraries for all the GPUs and window
systems, built with several toolchains, so it is huge (750MB as an
archive): like rockchip-mali, only download the selected library from
the raw URLs, with one hash file per library. The EGL, GLES, OpenCL and
GBM headers come from mesa3d-headers, and the other libraries (libEGL,
libGLESv2, libgbm, libOpenCL, ...) are symlinks to the library, which
exports their symbols: the libraries of the repository only forward to
it.

Reuse the name of the package removed in 2019 and drop its legacy
entry. Select the Utgard driver from the Mali-400 option to keep the
separate sunxi-mali-utgard package independent.

The repository has no license file, so the package is marked as
proprietary and not redistributable.

Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 Config.in.legacy                              |  11 +-
 DEVELOPERS                                    |   1 +
 package/Config.in                             |   1 +
 .../sunxi-mali.hash                           |   3 +
 .../sunxi-mali.hash                           |   2 +
 .../sunxi-mali.hash                           |   3 +
 .../sunxi-mali.hash                           |   2 +
 .../sunxi-mali.hash                           |   2 +
 .../sunxi-mali.hash                           |   2 +
 .../sunxi-mali.hash                           |   3 +
 .../sunxi-mali.hash                           |   3 +
 package/sunxi-mali/Config.in                  | 155 +++++++++++++++
 package/sunxi-mali/sunxi-mali.mk              | 186 ++++++++++++++++++
 package/sunxi-mali/sunxi-mali.pc.in           |  10 +
 14 files changed, 374 insertions(+), 10 deletions(-)
 create mode 100644 package/sunxi-mali/144487e873671ba9817005f08c2abd4756dd4241-g31-fbdev/sunxi-mali.hash
 create mode 100644 package/sunxi-mali/144487e873671ba9817005f08c2abd4756dd4241-g31-wayland/sunxi-mali.hash
 create mode 100644 package/sunxi-mali/144487e873671ba9817005f08c2abd4756dd4241-g57-fbdev/sunxi-mali.hash
 create mode 100644 package/sunxi-mali/144487e873671ba9817005f08c2abd4756dd4241-g57-gbm/sunxi-mali.hash
 create mode 100644 package/sunxi-mali/144487e873671ba9817005f08c2abd4756dd4241-g57-wayland/sunxi-mali.hash
 create mode 100644 package/sunxi-mali/144487e873671ba9817005f08c2abd4756dd4241-g57-x11/sunxi-mali.hash
 create mode 100644 package/sunxi-mali/144487e873671ba9817005f08c2abd4756dd4241-mali400-hf/sunxi-mali.hash
 create mode 100644 package/sunxi-mali/144487e873671ba9817005f08c2abd4756dd4241-mali400/sunxi-mali.hash
 create mode 100644 package/sunxi-mali/Config.in
 create mode 100644 package/sunxi-mali/sunxi-mali.mk
 create mode 100644 package/sunxi-mali/sunxi-mali.pc.in

diff --git a/Config.in.legacy b/Config.in.legacy
index eae9d9c5ee..a38f05608d 100644
--- a/Config.in.legacy
+++ b/Config.in.legacy
@@ -4541,16 +4541,7 @@ config BR2_PACKAGE_LIBUMP
 	select BR2_LEGACY
 	help
 	  The libump package was removed, it was only used as a
-	  dependency of sunxi-mali, which itself was removed.
-
-config BR2_PACKAGE_SUNXI_MALI
-	bool "sunxi-mali package removed"
-	select BR2_LEGACY
-	select BR2_PACKAGE_SUNXI_MALI_UTGARD
-	help
-	  The sunxi-mali package was removed, as the
-	  sunxi-mali-mainline package replaces it for mainline
-	  kernels on Allwinner platforms.
+	  dependency of the original sunxi-mali package.
 
 config BR2_BINUTILS_VERSION_2_29_X
 	bool "binutils version 2.29 support removed"
diff --git a/DEVELOPERS b/DEVELOPERS
index 0e90d6a14e..cd40f18f07 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -1383,6 +1383,7 @@ F:	package/rtl8723ds/
 F:	package/rtl8812au/
 F:	package/rtl8821au/
 F:	package/rtl8821cu/
+F:	package/sunxi-mali/
 F:	package/sunxi-mali-utgard/
 F:	package/sunxi-mali-utgard-driver/
 F:	package/sunxi-tools/
diff --git a/package/Config.in b/package/Config.in
index ddb1dfde7d..a5456fe3d5 100644
--- a/package/Config.in
+++ b/package/Config.in
@@ -630,6 +630,7 @@ endmenu
 	source "package/statserial/Config.in"
 	source "package/stm32flash/Config.in"
 	source "package/sunxi-cedarx/Config.in"
+	source "package/sunxi-mali/Config.in"
 	source "package/sunxi-mali-utgard/Config.in"
 	source "package/sunxi-mali-utgard-driver/Config.in"
 	source "package/superiotool/Config.in"
diff --git a/package/sunxi-mali/144487e873671ba9817005f08c2abd4756dd4241-g31-fbdev/sunxi-mali.hash b/package/sunxi-mali/144487e873671ba9817005f08c2abd4756dd4241-g31-fbdev/sunxi-mali.hash
new file mode 100644
index 0000000000..67c1d4361f
--- /dev/null
+++ b/package/sunxi-mali/144487e873671ba9817005f08c2abd4756dd4241-g31-fbdev/sunxi-mali.hash
@@ -0,0 +1,3 @@
+# Locally calculated
+sha256  87eb5b09d8ad786367f6743194f0843b77507945c7494d79a5ce7c52766b741c  libmali.so.0.20.0
+sha256  60a1aff0b8c4dcf412ec08a019e383ed94fc39805ffb8fe050b34e382fa008dd  fbdev_window.h
diff --git a/package/sunxi-mali/144487e873671ba9817005f08c2abd4756dd4241-g31-wayland/sunxi-mali.hash b/package/sunxi-mali/144487e873671ba9817005f08c2abd4756dd4241-g31-wayland/sunxi-mali.hash
new file mode 100644
index 0000000000..77d505f40c
--- /dev/null
+++ b/package/sunxi-mali/144487e873671ba9817005f08c2abd4756dd4241-g31-wayland/sunxi-mali.hash
@@ -0,0 +1,2 @@
+# Locally calculated
+sha256  f26c5683a2061d633830f671c7ab5acdcda4411a2c5f02b2b0d028a95edc8abe  libmali.so.0.49.4
diff --git a/package/sunxi-mali/144487e873671ba9817005f08c2abd4756dd4241-g57-fbdev/sunxi-mali.hash b/package/sunxi-mali/144487e873671ba9817005f08c2abd4756dd4241-g57-fbdev/sunxi-mali.hash
new file mode 100644
index 0000000000..3011507902
--- /dev/null
+++ b/package/sunxi-mali/144487e873671ba9817005f08c2abd4756dd4241-g57-fbdev/sunxi-mali.hash
@@ -0,0 +1,3 @@
+# Locally calculated
+sha256  75ba3769e71ce882e0177c2e48509398c6953bc08c009f4e3908f1db73a7abe8  libmali.so.0.32.0
+sha256  60a1aff0b8c4dcf412ec08a019e383ed94fc39805ffb8fe050b34e382fa008dd  fbdev_window.h
diff --git a/package/sunxi-mali/144487e873671ba9817005f08c2abd4756dd4241-g57-gbm/sunxi-mali.hash b/package/sunxi-mali/144487e873671ba9817005f08c2abd4756dd4241-g57-gbm/sunxi-mali.hash
new file mode 100644
index 0000000000..43a510713d
--- /dev/null
+++ b/package/sunxi-mali/144487e873671ba9817005f08c2abd4756dd4241-g57-gbm/sunxi-mali.hash
@@ -0,0 +1,2 @@
+# Locally calculated
+sha256  d831d48809009b4ed84fbb7bf51d9565639b73e33b61dc5667d557b8808bea90  libmali.so.0.32.0
diff --git a/package/sunxi-mali/144487e873671ba9817005f08c2abd4756dd4241-g57-wayland/sunxi-mali.hash b/package/sunxi-mali/144487e873671ba9817005f08c2abd4756dd4241-g57-wayland/sunxi-mali.hash
new file mode 100644
index 0000000000..303c031063
--- /dev/null
+++ b/package/sunxi-mali/144487e873671ba9817005f08c2abd4756dd4241-g57-wayland/sunxi-mali.hash
@@ -0,0 +1,2 @@
+# Locally calculated
+sha256  53687488e31dab6ea53210882056ed8d27eaa5140a1922bcd46cdcdde0e78a2c  libmali.so.0.32.0
diff --git a/package/sunxi-mali/144487e873671ba9817005f08c2abd4756dd4241-g57-x11/sunxi-mali.hash b/package/sunxi-mali/144487e873671ba9817005f08c2abd4756dd4241-g57-x11/sunxi-mali.hash
new file mode 100644
index 0000000000..0b915f2461
--- /dev/null
+++ b/package/sunxi-mali/144487e873671ba9817005f08c2abd4756dd4241-g57-x11/sunxi-mali.hash
@@ -0,0 +1,2 @@
+# Locally calculated
+sha256  525cae350992dcb66a425e29c84ae3bf2362eb6919e1fc375e77de0e3839710a  libmali.so.0.32.0
diff --git a/package/sunxi-mali/144487e873671ba9817005f08c2abd4756dd4241-mali400-hf/sunxi-mali.hash b/package/sunxi-mali/144487e873671ba9817005f08c2abd4756dd4241-mali400-hf/sunxi-mali.hash
new file mode 100644
index 0000000000..d1e1f09336
--- /dev/null
+++ b/package/sunxi-mali/144487e873671ba9817005f08c2abd4756dd4241-mali400-hf/sunxi-mali.hash
@@ -0,0 +1,3 @@
+# Locally calculated
+sha256  558d6986421eaf065b89c491aa2b8b66b64cd5fe57af4f7b760fc04f179dec38  libMali.so
+sha256  60a1aff0b8c4dcf412ec08a019e383ed94fc39805ffb8fe050b34e382fa008dd  fbdev_window.h
diff --git a/package/sunxi-mali/144487e873671ba9817005f08c2abd4756dd4241-mali400/sunxi-mali.hash b/package/sunxi-mali/144487e873671ba9817005f08c2abd4756dd4241-mali400/sunxi-mali.hash
new file mode 100644
index 0000000000..13d40696d6
--- /dev/null
+++ b/package/sunxi-mali/144487e873671ba9817005f08c2abd4756dd4241-mali400/sunxi-mali.hash
@@ -0,0 +1,3 @@
+# Locally calculated
+sha256  0f691615c6e85872d197611da683c9b9a4add6976a05c864dcce682316b248eb  libMali.so
+sha256  60a1aff0b8c4dcf412ec08a019e383ed94fc39805ffb8fe050b34e382fa008dd  fbdev_window.h
diff --git a/package/sunxi-mali/Config.in b/package/sunxi-mali/Config.in
new file mode 100644
index 0000000000..bfe90705a2
--- /dev/null
+++ b/package/sunxi-mali/Config.in
@@ -0,0 +1,155 @@
+config BR2_PACKAGE_SUNXI_MALI_ARCH_SUPPORTS
+	bool
+	default y if BR2_arm
+	default y if BR2_aarch64
+
+config BR2_PACKAGE_SUNXI_MALI
+	bool "sunxi-mali"
+	depends on BR2_PACKAGE_SUNXI_MALI_ARCH_SUPPORTS
+	depends on BR2_TOOLCHAIN_USES_GLIBC
+	# The aarch64 libraries are linked against libstdc++
+	depends on BR2_INSTALL_LIBSTDCPP || BR2_arm
+	select BR2_PACKAGE_HAS_LIBEGL
+	select BR2_PACKAGE_HAS_LIBGLES
+	select BR2_PACKAGE_MESA3D_HEADERS
+	select BR2_PACKAGE_MESA3D_HEADERS_GLES3 if BR2_aarch64
+	help
+	  Install the binary user-space libraries for the ARM Mali
+	  GPUs of the Allwinner SoCs, from the libgpu repository of
+	  the Allwinner Tina5.0 AIOT Linux SDK.
+
+	  Each library needs a Mali kernel driver that provides the
+	  same user/kernel interface: see the help of each GPU.
+
+	  The aarch64 libraries are linked against glibc 2.33.
+
+	  https://gitlab.com/tina5.0_aiot/product/linux/external/libgpu
+
+if BR2_PACKAGE_SUNXI_MALI
+
+config BR2_PACKAGE_PROVIDES_LIBEGL
+	default "sunxi-mali"
+
+config BR2_PACKAGE_PROVIDES_LIBGLES
+	default "sunxi-mali"
+
+config BR2_PACKAGE_PROVIDES_LIBGBM
+	default "sunxi-mali" if BR2_PACKAGE_SUNXI_MALI_HAS_GBM
+
+config BR2_PACKAGE_PROVIDES_LIBOPENCL
+	default "sunxi-mali" if BR2_PACKAGE_SUNXI_MALI_OPENCL
+
+choice
+	prompt "GPU"
+	default BR2_PACKAGE_SUNXI_MALI_UTGARD_400 if BR2_arm
+	default BR2_PACKAGE_SUNXI_MALI_BIFROST_G31
+	help
+	  Select the Mali GPU of the Allwinner SoC.
+
+config BR2_PACKAGE_SUNXI_MALI_UTGARD_400
+	bool "Mali-400 (A10, A20, A33, H3, R40, ...)"
+	depends on BR2_arm
+	select BR2_PACKAGE_MALI_UTGARD_DRIVER if BR2_LINUX_KERNEL
+	help
+	  Utgard r8p1 library, for fbdev, built for 32-bit ARM.
+
+	  It needs a Utgard kernel driver with API version 900, such
+	  as the one of the mali-utgard-driver package, or the r8p1
+	  one of the sunxi-mali-utgard-driver package.
+
+config BR2_PACKAGE_SUNXI_MALI_BIFROST_G31
+	bool "Mali-G31 (H616, H618, H313, H700)"
+	depends on BR2_aarch64
+	help
+	  Bifrost library: r20p0 for fbdev, r49p4 for Wayland.
+
+	  It needs a kbase kernel driver with the 11.x (job manager)
+	  user/kernel interface, such as the one of the
+	  mali-bifrost-driver package.
+
+config BR2_PACKAGE_SUNXI_MALI_VALHALL_G57
+	bool "Mali-G57 (A523, A527, T527)"
+	depends on BR2_aarch64
+	help
+	  Valhall (job manager) r32p0 library, with OpenCL and, but
+	  for fbdev, Vulkan.
+
+	  It needs a kbase kernel driver with the 11.x (job manager)
+	  user/kernel interface, such as the one of the
+	  mali-bifrost-driver package.
+
+endchoice
+
+choice
+	prompt "Platform"
+	default BR2_PACKAGE_SUNXI_MALI_FBDEV
+	help
+	  Select the window system of the library.
+
+config BR2_PACKAGE_SUNXI_MALI_FBDEV
+	bool "fbdev"
+
+config BR2_PACKAGE_SUNXI_MALI_GBM
+	bool "gbm (DRM/KMS)"
+	depends on BR2_PACKAGE_SUNXI_MALI_VALHALL_G57
+	select BR2_PACKAGE_LIBDRM
+
+config BR2_PACKAGE_SUNXI_MALI_WAYLAND
+	bool "wayland"
+	depends on !BR2_PACKAGE_SUNXI_MALI_UTGARD_400
+	depends on !BR2_STATIC_LIBS # wayland
+	select BR2_PACKAGE_WAYLAND
+
+config BR2_PACKAGE_SUNXI_MALI_X11
+	bool "x11"
+	depends on BR2_PACKAGE_SUNXI_MALI_VALHALL_G57
+	depends on BR2_PACKAGE_XORG7
+	select BR2_PACKAGE_LIBDRM
+	select BR2_PACKAGE_LIBXCB
+	select BR2_PACKAGE_XLIB_LIBX11
+
+endchoice
+
+config BR2_PACKAGE_SUNXI_MALI_HAS_GBM
+	bool
+	default y if BR2_PACKAGE_SUNXI_MALI_GBM
+	default y if BR2_PACKAGE_SUNXI_MALI_WAYLAND
+	default y if BR2_PACKAGE_SUNXI_MALI_X11
+	select BR2_PACKAGE_HAS_LIBGBM
+	select BR2_PACKAGE_LIBGBM_HAS_FEATURE_DMA_BUF
+	select BR2_PACKAGE_LIBGBM_HAS_FEATURE_FORMAT_MODIFIER_PLANE_COUNT
+	select BR2_PACKAGE_LIBGBM_HAS_FEATURE_FD_FOR_PLANE
+
+config BR2_PACKAGE_SUNXI_MALI_OPENCL
+	bool "OpenCL"
+	depends on BR2_PACKAGE_SUNXI_MALI_VALHALL_G57 || \
+		(BR2_PACKAGE_SUNXI_MALI_BIFROST_G31 && \
+		 BR2_PACKAGE_SUNXI_MALI_FBDEV)
+	select BR2_PACKAGE_HAS_LIBOPENCL
+	help
+	  Provide the OpenCL implementation of the library, as
+	  libOpenCL.so.
+
+config BR2_PACKAGE_SUNXI_MALI_VULKAN
+	bool "Vulkan ICD"
+	depends on BR2_PACKAGE_SUNXI_MALI_VALHALL_G57
+	depends on !BR2_PACKAGE_SUNXI_MALI_FBDEV
+	help
+	  Install the Vulkan ICD manifest, so that the Vulkan loader
+	  (vulkan-loader package) can use the Mali Vulkan driver.
+
+config BR2_PACKAGE_SUNXI_MALI_KBASE
+	bool
+	default y if BR2_PACKAGE_SUNXI_MALI_BIFROST_G31
+	default y if BR2_PACKAGE_SUNXI_MALI_VALHALL_G57
+	select BR2_PACKAGE_MALI_BIFROST_DRIVER if BR2_LINUX_KERNEL
+
+endif
+
+comment "sunxi-mali needs a glibc toolchain"
+	depends on BR2_arm
+	depends on !BR2_TOOLCHAIN_USES_GLIBC
+
+comment "sunxi-mali needs a glibc toolchain w/ C++"
+	depends on BR2_aarch64
+	depends on !BR2_TOOLCHAIN_USES_GLIBC || !BR2_INSTALL_LIBSTDCPP
diff --git a/package/sunxi-mali/sunxi-mali.mk b/package/sunxi-mali/sunxi-mali.mk
new file mode 100644
index 0000000000..d6241de302
--- /dev/null
+++ b/package/sunxi-mali/sunxi-mali.mk
@@ -0,0 +1,186 @@
+################################################################################
+#
+# sunxi-mali
+#
+################################################################################
+
+# Head of the product-aiot-stable branch
+SUNXI_MALI_REV = 144487e873671ba9817005f08c2abd4756dd4241
+
+SUNXI_MALI_GCC_10_2 = gcc-arm-10.2-2020.11-x86_64-aarch64-none-linux-gnu
+SUNXI_MALI_GCC_10_3 = gcc-arm-10.3-2021.07-x86_64-aarch64-none-linux-gnu
+
+# Directory of the library in the repository, library file and window
+# system it supports
+ifeq ($(BR2_PACKAGE_SUNXI_MALI_UTGARD_400),y)
+ifeq ($(BR2_ARM_EABIHF),y)
+SUNXI_MALI_LIB = mali400-hf
+SUNXI_MALI_LIB_DIR = mali400/fbdev/arm-linux-gnueabihf/lib
+else
+SUNXI_MALI_LIB = mali400
+SUNXI_MALI_LIB_DIR = mali400/fbdev/arm-linux-gnueabi/lib
+endif
+SUNXI_MALI_SOURCE = libMali.so
+else ifeq ($(BR2_PACKAGE_SUNXI_MALI_BIFROST_G31),y)
+ifeq ($(BR2_PACKAGE_SUNXI_MALI_WAYLAND),y)
+SUNXI_MALI_LIB = g31-wayland
+SUNXI_MALI_LIB_DIR = mali-g31/$(SUNXI_MALI_GCC_10_3)/wayland/lib64
+SUNXI_MALI_SOURCE = libmali.so.0.49.4
+else
+SUNXI_MALI_LIB = g31-fbdev
+SUNXI_MALI_LIB_DIR = mali-g31/$(SUNXI_MALI_GCC_10_3)/fbdev/lib64
+SUNXI_MALI_SOURCE = libmali.so.0.20.0
+endif
+else ifeq ($(BR2_PACKAGE_SUNXI_MALI_VALHALL_G57),y)
+SUNXI_MALI_SOURCE = libmali.so.0.32.0
+ifeq ($(BR2_PACKAGE_SUNXI_MALI_WAYLAND),y)
+SUNXI_MALI_LIB = g57-wayland
+SUNXI_MALI_LIB_DIR = mali-g57/$(SUNXI_MALI_GCC_10_3)/wayland/aarch64-none-linux-gnu/lib64/mali
+else ifeq ($(BR2_PACKAGE_SUNXI_MALI_GBM),y)
+SUNXI_MALI_LIB = g57-gbm
+SUNXI_MALI_LIB_DIR = mali-g57/$(SUNXI_MALI_GCC_10_3)/kms/aarch64-none-linux-gnu/lib64/mali
+else ifeq ($(BR2_PACKAGE_SUNXI_MALI_X11),y)
+SUNXI_MALI_LIB = g57-x11
+SUNXI_MALI_LIB_DIR = mali-g57/$(SUNXI_MALI_GCC_10_2)/x11/lib
+else
+SUNXI_MALI_LIB = g57-fbdev
+SUNXI_MALI_LIB_DIR = mali-g57/$(SUNXI_MALI_GCC_10_3)/fbdev/aarch64-none-linux-gnu/lib64
+endif
+endif
+
+# The repository contains all the libraries for all the GPUs and window
+# systems, so it is huge: only download the selected library. As
+# libraries for different GPUs or window systems have the same name, the
+# version includes the library, to get one hash file per library, and
+# they are downloaded in a directory per version.
+SUNXI_MALI_VERSION = $(SUNXI_MALI_REV)-$(SUNXI_MALI_LIB)
+SUNXI_MALI_DL_SUBDIR = sunxi-mali-$(SUNXI_MALI_VERSION)
+SUNXI_MALI_RAW_SITE = https://gitlab.com/tina5.0_aiot/product/linux/external/libgpu/-/raw/$(SUNXI_MALI_REV)
+SUNXI_MALI_SITE = $(SUNXI_MALI_RAW_SITE)/$(SUNXI_MALI_LIB_DIR)
+# The repository has no license file: the libraries are the Arm Mali
+# DDK binaries, distributed by Allwinner without a license.
+SUNXI_MALI_LICENSE = Proprietary
+SUNXI_MALI_REDISTRIBUTE = NO
+SUNXI_MALI_INSTALL_STAGING = YES
+SUNXI_MALI_DEPENDENCIES = mesa3d-headers
+SUNXI_MALI_PROVIDES = libegl libgles
+
+SUNXI_MALI_PKGCONFIG_FILES = egl glesv1_cm glesv2 mali
+SUNXI_MALI_LIB_SYMLINKS = \
+	libmali.so \
+	libEGL.so libEGL.so.1 \
+	libGLESv1_CM.so libGLESv1_CM.so.1 \
+	libGLESv2.so libGLESv2.so.2
+
+ifeq ($(BR2_PACKAGE_SUNXI_MALI_UTGARD_400),y)
+# The library has no SONAME: programs are linked against the name of
+# the symlink they find, libmali.so, which must also be on the target.
+SUNXI_MALI_PC_VERSION_egl = 1.4
+SUNXI_MALI_PC_VERSION_glesv2 = 2.0
+SUNXI_MALI_PC_VERSION_mali = 8.1
+else
+# The library SONAME
+SUNXI_MALI_LIB_SYMLINKS += libmali.so.0
+SUNXI_MALI_PC_VERSION_egl = 7.10
+SUNXI_MALI_PC_VERSION_glesv2 = 7.10
+SUNXI_MALI_PC_VERSION_mali = $(patsubst libmali.so.0.%,%,$(SUNXI_MALI_SOURCE))
+endif
+SUNXI_MALI_PC_VERSION_glesv1_cm = $(SUNXI_MALI_PC_VERSION_glesv2)
+
+ifeq ($(BR2_PACKAGE_SUNXI_MALI_HAS_GBM),y)
+SUNXI_MALI_PROVIDES += libgbm
+SUNXI_MALI_PKGCONFIG_FILES += gbm
+SUNXI_MALI_LIB_SYMLINKS += libgbm.so libgbm.so.1
+SUNXI_MALI_PC_VERSION_gbm = 22.2.2
+
+# The libraries allocate the buffers of their window system (GBM
+# included) from a DMA-BUF heap, /dev/dma_heap/system. The heap has to
+# be built in the kernel: as a module, nothing loads it.
+define SUNXI_MALI_LINUX_CONFIG_FIXUPS
+	$(call KCONFIG_ENABLE_OPT,CONFIG_DMABUF_HEAPS)
+	$(call KCONFIG_SET_OPT,CONFIG_DMABUF_HEAPS_SYSTEM,y)
+endef
+endif
+
+ifeq ($(BR2_PACKAGE_SUNXI_MALI_FBDEV),y)
+# The structure of the native fbdev windows
+SUNXI_MALI_EXTRA_DOWNLOADS += \
+	$(SUNXI_MALI_RAW_SITE)/mali-g57/include/EGL/fbdev_window.h
+define SUNXI_MALI_INSTALL_FBDEV_WINDOW_H
+	$(INSTALL) -D -m 0644 $(@D)/fbdev_window.h \
+		$(STAGING_DIR)/usr/include/EGL/fbdev_window.h
+endef
+endif
+
+ifeq ($(BR2_PACKAGE_SUNXI_MALI_WAYLAND),y)
+SUNXI_MALI_DEPENDENCIES += wayland
+ifeq ($(BR2_PACKAGE_SUNXI_MALI_VALHALL_G57),y)
+# This library provides its own wayland-egl implementation, the Mali-G31
+# one uses the one of wayland.
+SUNXI_MALI_PKGCONFIG_FILES += wayland-egl
+SUNXI_MALI_LIB_SYMLINKS += libwayland-egl.so libwayland-egl.so.1
+SUNXI_MALI_PC_VERSION_wayland-egl = 18.1.0
+endif
+endif
+
+ifeq ($(BR2_PACKAGE_SUNXI_MALI_GBM),y)
+SUNXI_MALI_DEPENDENCIES += libdrm
+endif
+
+ifeq ($(BR2_PACKAGE_SUNXI_MALI_X11),y)
+SUNXI_MALI_DEPENDENCIES += libdrm libxcb xlib_libX11
+else
+# Without X11, the EGL headers must not include the X11 ones
+SUNXI_MALI_PC_CFLAGS_egl = -DEGL_NO_X11
+endif
+
+ifeq ($(BR2_PACKAGE_SUNXI_MALI_OPENCL),y)
+SUNXI_MALI_PROVIDES += libopencl
+SUNXI_MALI_LIB_SYMLINKS += libOpenCL.so libOpenCL.so.1
+endif
+
+ifeq ($(BR2_PACKAGE_SUNXI_MALI_VULKAN),y)
+define SUNXI_MALI_INSTALL_VULKAN_ICD
+	mkdir -p $(TARGET_DIR)/usr/share/vulkan/icd.d
+	printf '%s\n' \
+		'{' \
+		'  "file_format_version" : "1.0.0",' \
+		'  "ICD" : {' \
+		'    "library_path" : "libmali.so.0",' \
+		'    "api_version" : "1.2.0"' \
+		'  }' \
+		'}' \
+		> $(TARGET_DIR)/usr/share/vulkan/icd.d/mali.json
+endef
+endif
+
+define SUNXI_MALI_EXTRACT_CMDS
+	$(foreach f,$(SUNXI_MALI_SOURCE) $(notdir $(SUNXI_MALI_EXTRA_DOWNLOADS)),\
+		cp $(SUNXI_MALI_DL_DIR)/$(f) $(@D)/$(sep))
+endef
+
+define SUNXI_MALI_INSTALL_LIBS
+	$(INSTALL) -D -m 0755 $(@D)/$(SUNXI_MALI_SOURCE) \
+		$(1)/usr/lib/$(SUNXI_MALI_SOURCE)
+	$(foreach l,$(SUNXI_MALI_LIB_SYMLINKS),\
+		ln -sf $(SUNXI_MALI_SOURCE) $(1)/usr/lib/$(l)$(sep))
+endef
+
+define SUNXI_MALI_INSTALL_STAGING_CMDS
+	$(call SUNXI_MALI_INSTALL_LIBS,$(STAGING_DIR))
+	$(SUNXI_MALI_INSTALL_FBDEV_WINDOW_H)
+	mkdir -p $(STAGING_DIR)/usr/lib/pkgconfig
+	$(foreach pc,$(SUNXI_MALI_PKGCONFIG_FILES),\
+		sed -e 's%@NAME@%$(pc)%' \
+			-e 's%@VERSION@%$(SUNXI_MALI_PC_VERSION_$(pc))%' \
+			-e 's%@CFLAGS@%$(SUNXI_MALI_PC_CFLAGS_$(pc))%' \
+			$(SUNXI_MALI_PKGDIR)/sunxi-mali.pc.in \
+			> $(STAGING_DIR)/usr/lib/pkgconfig/$(pc).pc$(sep))
+endef
+
+define SUNXI_MALI_INSTALL_TARGET_CMDS
+	$(call SUNXI_MALI_INSTALL_LIBS,$(TARGET_DIR))
+	$(SUNXI_MALI_INSTALL_VULKAN_ICD)
+endef
+
+$(eval $(generic-package))
diff --git a/package/sunxi-mali/sunxi-mali.pc.in b/package/sunxi-mali/sunxi-mali.pc.in
new file mode 100644
index 0000000000..a6d377d039
--- /dev/null
+++ b/package/sunxi-mali/sunxi-mali.pc.in
@@ -0,0 +1,10 @@
+prefix=/usr
+exec_prefix=${prefix}
+libdir=${prefix}/lib
+includedir=${prefix}/include
+
+Name: @NAME@
+Description: Mali GPU user-space binary driver
+Version: @VERSION@
+Libs: -L${libdir} -lmali
+Cflags: -I${includedir} @CFLAGS@
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
