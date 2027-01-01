Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1393606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 00:19:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=r9W9sqgZ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B41D0405A5;
	Fri,  1 Jan 2027 00:19:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id c445rVu0mjFf; Fri,  1 Jan 2027 00:19:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 72A0E405D0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798762775;
	b=SahNDIDc/vZovQN6/8jq9tMo9KqguwSYjNqQiw8soOuEeiLFXPAw5kkKrX8THy5KiUvT
	 k8NmktNnMfGvRVZCKC/XM6VGqCA0KD1HWqqD3L0jZg2/8es1I8SK1ByGtsIrA4QQ1PAby
	 N5/cnsC8wmDbZa1xWwOeWmC/rC5aoGBgb+BWldzd/DNoXr5jDxrd3f/FPwBwQKahueniy
	 5mqnZJhBYC4hgmxov9Kx+1fom3FVpAPK45xznBkMx4hMSqv6sCCEDl/0gehsJxheECm96
	 eFDu9BvEIdTtq2vsLSWWKpkcv6w6ZocngpF+WNlKrnFA+Tz4IkhOket1n59huSKSoZw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798762775;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Date:Message-Id:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Gu9Ye2Bv5dujaw9Xk4vORX6pKwcvStZb+BaqCgw5pQM=;
	b=M0LMtcNCXQwWns1ekZJy1bbcCDDoUt8mtOnDUCwp6GkmT/gYtQ8vuyxf8a1xF3YstkJj
	 84g2xNmiBKwH6uNB0uXrlE0OungmvIE54A+fuIfTDRiOHD1Jp6vK3fa4TDKZEm+KS3OOY
	 /NVigVBsec4yCY5g59BckIF34hFZWm20ejFDvjS5ZxykrMoQ38d/97PddgeTtH/nnyGPb
	 EhSt0hb1iDwNJkiN8+SaYT2QBgSjMfP/Ff97egqcQhOlzUUx5FOxV6+ghG9R1dIi6U7up
	 RiRIT3Is3SgKkfOK50i2Bq8ZdWunXSKgcxqbpUYMWr2RsrPVKFRBWqwc4+dQSuvWsNg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798762775;
	bh=Gu9Ye2Bv5dujaw9Xk4vORX6pKwcvStZb+BaqCgw5pQM=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:Cc:From;
	b=r9W9sqgZON3rTfYmo7k8sEU2limwODm68WqTiQG2te0sKdUbLxjHE58I4D1v6eGl5
	 eIz16WVQgNRs62nVuueboVMbOrZBATLJ6hjrbMjcXyPmKYfaJzwbhflkJnwKohT2vM
	 aT5OG3SFhcSyiFmlclIIWsiY70MErcVuCOv+TPIhYO9wsqnDxSPLEQ6h1TALrGrAuv
	 6Dta/PVS7r7b/IWzmei4Gk6Le6JPiMWK1BlOKY69T9qrWUGZeEfJt083tOYlGThbRh
	 AB3wctD1+vsjCs02LBTjLVJZ+5pHQZR7IvI88O5KFqtTKA1euKEX/g0XnnN7rsrSvJ
	 ntGu7KALRNFhQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 72A0E405D0;
	Fri,  1 Jan 2027 00:19:35 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id CB6B6448
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 00:19:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B13D260698
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 00:19:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bH7AlYD_YHbb for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 00:19:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 39C016064F
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::533; helo=mail-ed1-x533.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Received: from mail-ed1-x533.google.com (mail-ed1-x533.google.com
 [IPv6:2a00:1450:4864:20::533])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 39C016064F
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 00:19:32 +0000 (UTC)
Received: by mail-ed1-x533.google.com with SMTP id
 4fb4d7f45d1cf-6c30ea07359so11908585a12.2
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 16:19:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798762771; x=1799367571;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NlD1nX3qlMdFeFQa82qFPhbjWnNlwU+1Xvhhc1Fasjk=;
 b=Fh9jrkBJW5TBQa3pKVXBZEvgTqOdoLALPUmOsAjRZauXAiX2+HxWZAeV/ccTtZjLAP
 xyhsKEEjzEgdLs4aAMJzNUF81TdRXpSyrlAFHhXSeRiyKTqt24a0f450rdS38MCUxuvS
 Wm/E66kFScFyyJcB1EBalP3mQDfi9xz62Ebt+WAiqKrnaRfnxaidXsCbzAxf1b62PLZ0
 4AE1AnNs3V2wmHgEMj3+MU07KvGAWH0QsRe3w03yNhHcM/BdAyl6BoIv8jWa53mTmT5H
 z5n2PY2jcG23/PIEx+IVFlyGhFbekTUiBxB/3QcvR7ofNOkB4Ahtir3pLMtz6GB2Hkc5
 2FSA==
X-Gm-Message-State: AB4q+uFyo/XO+hIHH9CE1TpTXyObpNfWCAYrdI/FCjYXp7hRBKOxqdCl
 4Xk57RUxj64A3iqkZ064XfSSxdSPUEG3jfj1B2zyDhGoGlGxfU8ulR//pIMNzQ==
X-Gm-Gg: AZFdTZflazt+91STQlI8APQAx4czG5nPEhyv7YKqO5Ff8xOvT+/SBPiIKV5UsiRSbri
 AnDS8O9IGbQnda6ENYiytMloSXGYWhFsjkI1oB+v0Ilx2sF1u/855uKadIJawdzTYHOB++tmwZb
 UqkW6tbXU2baoHC+Hs7I8aQCMnBPhpHLOk9pU41PDLeCAXHaqlDHMaynshsIZVz7jDSx2FUC+l9
 m72q3EHq5kqomwmsuYMC4gL3Vto9aKStBzaf9ssTVHGRi8pFQUZ+QVxTrNU8ibt/msOl7W7b2du
 fetcTMiFtDLgzTeZO6vtjGOdr37Mn18ksnLK9Ze+31iLsdgu1xhvpkLPNeQwwLPGBpvzY0ewBMe
 lyGrIvNGZOg6pkOwyLbkCPje+nxmWiXNzsaDhhr9hMwvXyjgCbai8Xp35YGZ26U62eOSI7csODS
 ZamMgezcMb7jV3chHGdldGDgpOSziODz+MSXYlAa6Np9WqbMUlLLPQ/UL5dyjtDbiJD2JzyEhgI
 SVbyz2R5sjaB2T5LRVMkF/qXHvnfN497VfPO0kWzAmnWWUA2jVEmvlinplcLrUFOiLVj/JruSai
 Z9JCdx0w5P4EowyLMJ8lEzz3csCWRmm+c0lk/ZrXkC+Dl7rGg162mPQk7aB2XVjCpBDyjSWrnBh
 ULmjJrd6tW4msGC+S7lGhCXpLc2h8dw==
X-Received: by 2002:a05:6402:a6c1:10b0:6dd:26a0:6138 with SMTP id
 4fb4d7f45d1cf-6dd26afc41amr4985723a12.33.1798762770791; 
 Thu, 31 Dec 2026 16:19:30 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6e1c6761321sm1488544a12.28.2026.12.31.16.19.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 16:19:30 -0800 (PST)
To: buildroot@buildroot.org
Date: Fri,  1 Jan 2027 01:19:29 +0100
Message-Id: <20270101001929.2142005-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2] package/mfgtools: remove package
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Yegor Yefremov via buildroot <buildroot@buildroot.org>
Reply-To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: Gary Bisson <bisson.gary@gmail.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mfgtools 0.02 (2017) is the old Linux port of the NXP manufacturing
tool, replaced upstream by uuu, which Buildroot already packages as
host-uuu. It requires CMake < 3.5 and no longer builds with CMake 4, so
remove it rather than patch dead code.

Affects 2026.02 and later.

Fixes:
https://autobuild.buildroot.org/results/852dda9b63d1a1bda489844159654551a641dee4

Fixes: e46695bbe4ab583f39f9448f3ef3e044efa28808 ("package/cmake: bump version to 4.2.0")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
Changes v1 -> v2:
- move the legacy entry to "Legacy options removed in 2027.02"
  (suggested by Giulio Benetti)
- shorten the commit message and add the Fixes: tag

 .checkpackageignore                           |  1 -
 Config.in.legacy                              |  8 +++
 DEVELOPERS                                    |  1 -
 package/Config.in.host                        |  1 -
 ...onflicting-declaration-of-__time64_t.patch | 27 --------
 package/mfgtools/Config.in.host               | 15 ----
 package/mfgtools/mfgtools.hash                |  4 --
 package/mfgtools/mfgtools.mk                  | 34 ---------
 package/mfgtools/readme.txt                   | 69 -------------------
 9 files changed, 8 insertions(+), 152 deletions(-)
 delete mode 100644 package/mfgtools/0001-lnx_def.h-fix-conflicting-declaration-of-__time64_t.patch
 delete mode 100644 package/mfgtools/Config.in.host
 delete mode 100644 package/mfgtools/mfgtools.hash
 delete mode 100644 package/mfgtools/mfgtools.mk
 delete mode 100644 package/mfgtools/readme.txt

diff --git a/.checkpackageignore b/.checkpackageignore
index a3db16690f..eadc046b1b 100644
--- a/.checkpackageignore
+++ b/.checkpackageignore
@@ -564,7 +564,6 @@ package/mesa3d-demos/0001-demos-makes-opengl-an-optional-component.patch lib_pat
 package/meson-tools/0001-amlbootenc-gxl-remove-non-std-C-convention-in-for.patch lib_patch.Upstream
 package/meson/0001-Prefer-ext-static-libs-when-default-library-static.patch lib_patch.Upstream
 package/meson/0002-mesonbuild-dependencies-base.py-add-pkg_config_stati.patch lib_patch.Upstream
-package/mfgtools/0001-lnx_def.h-fix-conflicting-declaration-of-__time64_t.patch lib_patch.Upstream
 package/mii-diag/0001-strchr.patch lib_patch.Sob lib_patch.Upstream
 package/minidlna/S60minidlnad Shellcheck lib_sysv.Indent lib_sysv.Variables
 package/minissdpd/S50minissdpd Shellcheck lib_sysv.Indent lib_sysv.Variables
diff --git a/Config.in.legacy b/Config.in.legacy
index cafc751bfd..8698eda432 100644
--- a/Config.in.legacy
+++ b/Config.in.legacy
@@ -146,6 +146,14 @@ endif
 
 comment "Legacy options removed in 2027.02"
 
+config BR2_PACKAGE_HOST_MFGTOOLS
+	bool "host mfgtools has been removed"
+	select BR2_LEGACY
+	help
+	  The old Linux port of the NXP manufacturing tool is no
+	  longer maintained upstream and has been removed. Use its
+	  successor, host-uuu (BR2_PACKAGE_HOST_UUU), instead.
+
 config BR2_PACKAGE_FLUTTER_ADAPTIVE_SCAFFOLD_EXAMPLE
 	bool "flutter adaptive scaffold example has been removed"
 	select BR2_LEGACY
diff --git a/DEVELOPERS b/DEVELOPERS
index 04e48a73b7..6aa89c0811 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -1297,7 +1297,6 @@ F:	package/freescale-imx/
 F:	package/freescale-imx/imx-vpu-hantro-daemon/
 F:	package/gstreamer1/gst1-imx/
 F:	package/libimxvpuapi/
-F:	package/mfgtools/
 F:	package/sshpass/
 
 N:	Geoff Levand <geoff@infradead.org>
diff --git a/package/Config.in.host b/package/Config.in.host
index 20db2203aa..7a41bec05b 100644
--- a/package/Config.in.host
+++ b/package/Config.in.host
@@ -69,7 +69,6 @@ menu "Host utilities"
 	source "package/lzma-alone/Config.in.host"
 	source "package/mender-artifact/Config.in.host"
 	source "package/meson-tools/Config.in.host"
-	source "package/mfgtools/Config.in.host"
 	source "package/microchip-hss-payload-generator/Config.in.host"
 	source "package/minisign/Config.in.host"
 	source "package/mkpasswd/Config.in.host"
diff --git a/package/mfgtools/0001-lnx_def.h-fix-conflicting-declaration-of-__time64_t.patch b/package/mfgtools/0001-lnx_def.h-fix-conflicting-declaration-of-__time64_t.patch
deleted file mode 100644
index 7d0d3974a2..0000000000
--- a/package/mfgtools/0001-lnx_def.h-fix-conflicting-declaration-of-__time64_t.patch
+++ /dev/null
@@ -1,27 +0,0 @@
-From 1af7bc09451e0b779f7bfb0dcc58ffb3abe9c584 Mon Sep 17 00:00:00 2001
-From: Gary Bisson <bisson.gary@gmail.com>
-Date: Tue, 11 Feb 2020 15:30:12 +0100
-Subject: [PATCH] lnx_def.h: fix conflicting declaration of __time64_t
-
-Signed-off-by: Gary Bisson <bisson.gary@gmail.com>
----
- MfgToolLib/lnx_def.h | 2 ++
- 1 file changed, 2 insertions(+)
-
-diff --git a/MfgToolLib/lnx_def.h b/MfgToolLib/lnx_def.h
-index c6869dd..a38bb99 100644
---- a/MfgToolLib/lnx_def.h
-+++ b/MfgToolLib/lnx_def.h
-@@ -124,7 +124,9 @@ typedef unsigned long * ULONG_PTR;
- typedef char * LPOLESTR;
- typedef void * HDEVINFO;
- typedef unsigned long long ULONGLONG;
-+#ifndef __time64_t
- typedef long long __time64_t;
-+#endif
- typedef long long __int64;
- typedef unsigned long DWORD_PTR;
- typedef unsigned int UINT;
--- 
-2.25.0
-
diff --git a/package/mfgtools/Config.in.host b/package/mfgtools/Config.in.host
deleted file mode 100644
index f1e7ab58e3..0000000000
--- a/package/mfgtools/Config.in.host
+++ /dev/null
@@ -1,15 +0,0 @@
-config BR2_PACKAGE_HOST_MFGTOOLS
-	bool "host mfgtools"
-	depends on BR2_arm
-	depends on BR2_HOST_GCC_AT_LEAST_4_9 # host-libusb
-	help
-	  This package contains the Freescale manufacturing tool.
-	  It is designed to program firmware to i.MX boards during
-	  production. The communication is done over USB using the
-	  Freescale UTP protocol.
-
-	  https://github.com/NXPmicro/mfgtools
-
-comment "host mfgtools needs a toolchain w/ host gcc >= 4.9"
-	depends on BR2_arm
-	depends on !BR2_HOST_GCC_AT_LEAST_4_9
diff --git a/package/mfgtools/mfgtools.hash b/package/mfgtools/mfgtools.hash
deleted file mode 100644
index 0b215f5295..0000000000
--- a/package/mfgtools/mfgtools.hash
+++ /dev/null
@@ -1,4 +0,0 @@
-# locally computed
-sha256  055d71227d18883d6e8bc9e854c076015f9a7749820a94272e19071bf0b25c89  mfgtools-0.02.tar.gz
-sha256  2655559a6bb1179eae514f5c7166f4ede4f2453efa9cf4dc3c045cab5d57dede  LICENSE
-sha256  0963b6e5086bf454265b0f57821a02b681d1211e40ad74c310231cb4d94815c9  README.txt
diff --git a/package/mfgtools/mfgtools.mk b/package/mfgtools/mfgtools.mk
deleted file mode 100644
index 3de93936b8..0000000000
--- a/package/mfgtools/mfgtools.mk
+++ /dev/null
@@ -1,34 +0,0 @@
-################################################################################
-#
-# mfgtools
-#
-################################################################################
-
-MFGTOOLS_VERSION = 0.02
-MFGTOOLS_SITE = $(call github,NXPmicro,mfgtools,v$(MFGTOOLS_VERSION))
-MFGTOOLS_SUBDIR = MfgToolLib
-MFGTOOLS_LICENSE = BSD-3-Clause or CPOL
-MFGTOOLS_LICENSE_FILES = LICENSE README.txt
-HOST_MFGTOOLS_DEPENDENCIES = host-libusb
-
-HOST_MFGTOOLS_CFLAGS = \
-	$(HOST_CFLAGS) $(HOST_LDFLAGS) -std=c++11 -lpthread \
-	-L$(@D)/MfgToolLib -lMfgToolLib -I$(@D)/MfgToolLib \
-	-lusb-1.0 -I$(HOST_DIR)/include/libusb-1.0 \
-	-fpermissive -Wno-write-strings
-
-define HOST_MFGTOOLS_CLI_BUILD
-	$(HOST_CONFIGURE_OPTS) $(MAKE) CC="$(HOSTCXX)" \
-		CFLAGS="$(HOST_MFGTOOLS_CFLAGS)" -C $(@D)/TestPrgm
-endef
-
-HOST_MFGTOOLS_POST_BUILD_HOOKS += HOST_MFGTOOLS_CLI_BUILD
-
-define HOST_MFGTOOLS_INSTALL_CMDS
-	$(INSTALL) -D -m 755 $(@D)/MfgToolLib/libMfgToolLib.so \
-		$(HOST_DIR)/lib/libMfgToolLib.so
-	$(INSTALL) -D -m 755 $(@D)/TestPrgm/mfgtoolcli \
-		$(HOST_DIR)/bin/mfgtoolcli
-endef
-
-$(eval $(host-cmake-package))
diff --git a/package/mfgtools/readme.txt b/package/mfgtools/readme.txt
deleted file mode 100644
index 320e6ec493..0000000000
--- a/package/mfgtools/readme.txt
+++ /dev/null
@@ -1,69 +0,0 @@
-MfgTools Howto
-==============
-
-1. Build your mfgtool image
-
-Make sure to enable the following Buildroot options:
-
-BR2_PACKAGE_FREESCALE_IMX=y
-BR2_PACKAGE_IMX_UUC=y
-BR2_TARGET_ROOTFS_CPIO=y
-BR2_TARGET_ROOTFS_CPIO_GZIP=y
-BR2_TARGET_ROOTFS_CPIO_UIMAGE=y
-
-Also modify your kernel configuration to have:
-
-CONFIG_USB_GADGET=y
-CONFIG_USB_MASS_STORAGE=y
-CONFIG_FSL_UTP=y
-CONFIG_MMC_BLOCK_MINORS=16
-
-2. Go into the output and create the necessary folders
-
-$ cd output
-$ mkdir -p "Profiles/Linux/OS Firmware/firmware"
-
-3. Create your XML update script named ucl2.xml
-
-You can find a sample XML at:
-
-$ wget https://storage.googleapis.com/boundarydevices.com/ucl2.xml \
-  -O Profiles/Linux/OS\ Firmware/ucl2.xml
-
-4. Copy the U-Boot, Kernel and initramfs images to the appropriate
-folder
-
-$ cp images/u-boot.imx images/zImage images/imx6q-sabrelite.dtb \
-  images/rootfs.cpio.uboot Profiles/Linux/OS\ Firmware/firmware/
-
-5. Copy the prebuilt binaries to be flashed
-
-Depending on your ucl2.xml file, the sample doesn't flash anything.
-
-6. Run the MfgTools client:
-
-$ ./host/bin/mfgtoolcli -l mmc -s uboot_defconfig=imx \
-  -s dtbname=imx6q-sabrelite.dtb -s initramfs=rootfs.cpio.uboot \
-  -s mmc=1 -p 1
-
-For more information about the tools options, please read the
-"Manufacturing Tool V2 Quick Start Guide.docx" documentation contained
-in every mfgtools package from NXP website[1].
-
-Note: All the above commands require your Linux host user to have
-permissions to access the USB devices. Please make sure to have udev
-rules that allow the user to communicate with the BootROM IDs
-(Freescale USB recovery) as well as the one used for the UTP Linux
-image (0x066F:0x37FF).  Using 'sudo' in front of the mfgtoolcli
-command would also grant you the necessary permission but it is *not*
-recommended.
-
-Also, if your U-Boot environment doesn't include mfgtools bootargs,
-make sure to set the following:
-
-setenv bootargs "console=${console},${baudrate} g_mass_storage.stall=0 \
-	g_mass_storage.removable=1 g_mass_storage.idVendor=0x066F \
-	g_mass_storage.idProduct=0x37FF g_mass_storage.iSerialNumber=\"\" \
-	g_mass_storage.file=/fat"
-
-[1] http://www.nxp.com/products/software-and-tools/software-development-tools/i.mx-software-and-tools/i.mx-6-series-software-and-development-tool-resources:IMX6_SW
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
