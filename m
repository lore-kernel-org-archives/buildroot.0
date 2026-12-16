Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04981606A320
	for <buildroot@archiver.kernel.org>; Wed, 16 Dec 2026 15:08:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Gaqbwkw0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m1qOZsXo
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D1A4240F55;
	Wed, 16 Dec 2026 15:08:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tOArDGLZjxEi; Wed, 16 Dec 2026 15:08:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7DCC740F3B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797433695;
	b=Nl8JFymQ98PicZgm2fsAUQH+LKo/VwJLntQ3Nt76+BYhvvXb6uYQ563+oshuryGLqXWI
	 RZmtaz4PSt6ZL+9YZiqpvwJlKUrOFOrCXLc68rMuVRlRZ2gD76F7V2Q3KxZNE6PsGehzQ
	 e63rQoo/Dkwv2GMW/tidxETPkSbTOudw9CaZVsL/5uviMTWOjxMCQ5EtzeEwM1iD5x4bQ
	 CwDO5Ltx/NWTutU9OYiRGqNG1rA5rDzpa68SUoRk0//ksLy4366z0cXnuffYaZB6OMlZU
	 OrnH86qOoT7iXImvgkzq372DM1YsUzSD5nkEhjsMGl3uKhxYiRJWa87z0bbgVJU3Wdg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797433695;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=R2M+w4UeGT7OTN8TexlLsU6r7C6BU2g/7Urc2QHx4aQ=;
	b=KIK7xntqS/ZtHICBLIioFAGPccD7eicYGsCBR0K4jjbm6XGzfLMChQ/1KoIPDqS3PnEf
	 g8yLiEt/3e5+BKgBJ2A2v/VKY/HSElkHeJg9jEDFD2dRxVZmDxqlpnUFbw4ZrodBZgWz7
	 UFKR3mFYWAINopVnEAK2NdRjNG3vTdD+MfMUxyo+NmWmkRz7Op5J0nlaTBXzr+cNIeuw8
	 3kHjryG/1i9V4j5dTxsSAr6xJdRCNPyEi83TlKhdoAFnVyAsJoLdwbnSLgbDsnN3IPmnb
	 zSQncjMJcgPrc/Uds2OYJyzaorW7SB8xdXoq56LUSi4R5fGsTcBv5QfRUUgkz6OjTSw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m1qOZsXo;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797433695;
	bh=R2M+w4UeGT7OTN8TexlLsU6r7C6BU2g/7Urc2QHx4aQ=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Gaqbwkw0ftsMGSeDMHoHSCFVqDrQKOD1KgPP4JF4ZHOd0mtSfee1MA3fsfmzO8MTR
	 UsbBHTKZvnXMXUMo2Xb/lbKgxjeuIRuFmNK1DfLhQ9pbeIaSrioSxdsuSzQrlPHCj0
	 CYKNA9waQyQj1cwomTPPi0LZGy7vtbZHxiIYJB1/XPxCUvSXU2tRp4hk8nC+bAqZfq
	 P1wEdBVfh2akOENjlqeKyBkbz80q8hrQRlv+y6KGa3nymjKsByqnEJjtCmjliHnYGN
	 yi3YaO6dTPkRAKkviChL2MdJjEbaPnzPBDVr4CnKM+YCI+/j/2FUgYdqPPsTz8qODc
	 XXd/Ip+sN292g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7DCC740F3B;
	Wed, 16 Dec 2026 15:08:15 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6CA882FB
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 15:08:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6A9EF40F31
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 15:08:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MK0IipIftFMH for <buildroot@buildroot.org>;
 Wed, 16 Dec 2026 15:08:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 27E5540D4C
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::132c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::132c; helo=mail-dy1-x132c.google.com;
 envelope-from=jerrysteve1101@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=m1qOZsXo
Received: from mail-dy1-x132c.google.com (mail-dy1-x132c.google.com
 [IPv6:2607:f8b0:4864:20::132c])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 27E5540D4C
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 15:08:10 +0000 (UTC)
Received: by mail-dy1-x132c.google.com with SMTP id
 5a478bee46e88-38a18d15c4cso3166996eec.1
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 07:08:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797433690; x=1798038490; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=WOM1Zs6fnFkgwV6T2nP+QtR4vFcSd/2zF+hbl9Mqhd0=;
 b=m1qOZsXoL+jrCyLs+CCdI+xm4X7hBeJLtfD6/p67EeWCOfwqxqiaiPArTn93bSMiKp
 qQMGERb+hwQDw3vP/lQHzDuofaiI2fqZNCm04m3UPI6hnuX+pM2PA4XjIyWdI6uJyaUU
 Xoghh9Y3Lam3p2l0gGUuMzH35+Br2mX4F82faVvvJISr0ZdyGhq+7PtAqjkFisTrKPR9
 0QNzRGpbcNiS77LeVtxUsEmQlkfZnNF9nI0gcCRVdLQo5MW23JAoK2Z6vZuT5kKL3ctu
 8/5UrBZijWUbcesHjvxvvuR7e40PS0e6N+3dhXA2PoiQRgHUuCr4eT+RD+SFumNwjtWZ
 1Jaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797433690; x=1798038490;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WOM1Zs6fnFkgwV6T2nP+QtR4vFcSd/2zF+hbl9Mqhd0=;
 b=cioLPhro+Tr3gq2oyq8MMw8Le/4WAG7Q18g1TTuUMainnlvvr6C+aF79wXCcvDz2aT
 YsLlKmoBKWaJvBrZce1u9e7+09xlaMN8caUl/DIRgkaO2AAWvXm0UXuoYEn0wqEz7ESC
 aASYf8bkbjxdR5VOXbMBvZOzvEGLqpZ/YfV/Jl9NjCQEVavlxNVfTIA6kGQCIk/irC/a
 ZX335LpgDf5wlpkKI+f3RbEqbLONDLH5ajIWCHAviH48zHnlrwR5UvLbKcD1p7seyVuo
 09WMuk93IfwrfZp2HEq8oHVGkoLugpYQLSscNdykmaw3y6OiDHv6HR8IsATl+eBEucVW
 taGA==
X-Gm-Message-State: AB4q+uFRD5UDAcoRzgf26pwMaEx1eJWfSRhgaVKHdhwc+oNStj/lKYqJ
 lo0OzBVQhwPMrsSBbzBGL8U8L/DaiLDKNGW3xbVa/uaDUuCevCN2CBHn8vZiWrT+YVJk3w==
X-Gm-Gg: AZFdTZcIB+Pg9NPY2UTdNO3cSU9z84oCqP3I4qyxG7S9FzPOqps7gDYTBtY4b7GWEhs
 orxd36LnggK9z+2DNNksrQX9F1QUL7MxGrC9BctNlj+NdCx9/SG2OsK2QWX83vtfXbn3+zo0V0F
 RpAHDafvUpbpIwIjPlwMVVlTEuUbhs1A0ulaXUahMid1foS6FxyKGv/tmiy+W5DaxDCOM5cxYjD
 gtQz8YzHQlcvzZHDuxVURV8msapZx9j8iPF3wG675E3h/yI4xMe15Yw/FrQESZCau/2uTEt6iaz
 3cBkf/MKAgopgn23pssSfXfl5TWamh2uV+1UJbMnY6xEhZ6bQYWNQIbdmPnXc63Y+68s5LAF0jd
 /HV3tdkbynuYsY1VIW0qluPaRDeJ81z6hfttDHKQR+G0cfzTF6I7aePxzVrq5D1EIup7bb0l03d
 W+RuFGxNrvpEOpYvU9/7Pa4N8M+lZDtGQLd2L00BFqaKzjrgFBuc3GsW63i8/4UG/6KU8Bt5ZuM
 wAAv5DworDNjPxMw5boY3bunrhLsnY4gUHTjhphAxgjqJz1kPBLktwGwBGZinhasQH/P2WMy9eC
 4pvjZfwM6TnRaIiKANtXQ5RCbH2gesuQiawTipmO2gqeGBjoyEx+h0WM5z1G9diSnk20cjqgiPB
 r8m2DmkrL8Ig2T70kgePmJu4=
X-Received: by 2002:a05:7300:ed0d:b0:38a:36f2:2331 with SMTP id
 5a478bee46e88-38a540bd021mr4113804eec.6.1797433689479; 
 Wed, 16 Dec 2026 07:08:09 -0800 (PST)
Received: from arch.localdomain ([107.175.82.149])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a417b1d4fsm13515357eec.1.2026.12.16.07.08.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 07:08:08 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: buildroot@buildroot.org
Cc: Jun Yan <jerrysteve1101@gmail.com>
Date: Wed, 16 Dec 2026 23:08:03 +0800
Message-ID: <20261216150803.14432-1-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v3] package/fastfetch: new package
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fastfetch is a neofetch-like tool for displaying system information,
written in C, making it much faster than neofetch.

Fastfetch detects its optional libraries at build time through
pkg-config and find_package(), which would make the resulting binary
depend on the build order. Therefore, each optional library is
explicitly enabled when the corresponding Buildroot package is
selected, and explicitly disabled otherwise.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
Changes v2 -> v3:
  - Drop BR2_PACKAGE_FREETYPE (ENABLE_FREETYPE is Android-only).
  - Restrict Lua support to 5.4/5.5.
  - Drop BR2_PACKAGE_ZFS (libzfs is dlopen()ed at runtime).
  - Link to v2: https://lists.buildroot.org/pipermail/buildroot/2026-December/818646.html

Changes v1 -> v2:
  - Explicitly enable/disable each optional library.
  - Add an upstream patch [1] fixing the build against kernel headers
    older than Linux 6.6 (nouveau code guarded by
    #ifdef NOUVEAU_GETPARAM_FB_SIZE).
  - Link to v1: https://lists.buildroot.org/pipermail/buildroot/2026-December/818410.html

[1] https://github.com/fastfetch-cli/fastfetch/pull/2804

 DEVELOPERS                                    |   3 +
 package/Config.in                             |   1 +
 .../0001-gpu-drm-guard-nouveau-code.patch     |  50 ++++++
 package/fastfetch/Config.in                   |  16 ++
 package/fastfetch/fastfetch.hash              |   3 +
 package/fastfetch/fastfetch.mk                | 170 ++++++++++++++++++
 6 files changed, 243 insertions(+)
 create mode 100644 package/fastfetch/0001-gpu-drm-guard-nouveau-code.patch
 create mode 100644 package/fastfetch/Config.in
 create mode 100644 package/fastfetch/fastfetch.hash
 create mode 100644 package/fastfetch/fastfetch.mk

diff --git a/DEVELOPERS b/DEVELOPERS
index 8455abc38a..ad7b3f5ab3 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -2134,6 +2134,9 @@ N:	Julien Viard de Galbert <julien@vdg.name>
 F:	package/dieharder/
 F:	package/easy-rsa/
 
+N:	Jun Yan <jerrysteve1101@gmail.com>
+F:	package/fastfetch/
+
 N:	Justin Maggard <jmaggard@netgear.com>
 F:	package/dtach/
 
diff --git a/package/Config.in b/package/Config.in
index 2b3afb2d8f..1d31d980e8 100644
--- a/package/Config.in
+++ b/package/Config.in
@@ -2778,6 +2778,7 @@ comment "Utilities"
 	source "package/dtach/Config.in"
 	source "package/easy-rsa/Config.in"
 	source "package/eza/Config.in"
+	source "package/fastfetch/Config.in"
 	source "package/file/Config.in"
 	source "package/gnupg/Config.in"
 	source "package/gnupg2/Config.in"
diff --git a/package/fastfetch/0001-gpu-drm-guard-nouveau-code.patch b/package/fastfetch/0001-gpu-drm-guard-nouveau-code.patch
new file mode 100644
index 0000000000..f60904fe19
--- /dev/null
+++ b/package/fastfetch/0001-gpu-drm-guard-nouveau-code.patch
@@ -0,0 +1,50 @@
+From 2f14d371d9a6ec267da3bb0fdebb092c6713be65 Mon Sep 17 00:00:00 2001
+From: yjun <1917302220@qq.com>
+Date: Sat, 12 Dec 2026 22:03:38 +0800
+Subject: [PATCH] GPU: guards nouveau code with #ifdef NOUVEAU_GETPARAM_FB_SIZE
+
+struct drm_nouveau_getparam and the NOUVEAU_GETPARAM_* enum values were
+only added to the uapi <drm/nouveau_drm.h> in Linux 6.6, with commit
+7a5d5f9c0587 ("drm/nouveau: fixup the uapi header file.").
+
+Building against older kernel headers therefore fails with:
+
+  src/detection/gpu/gpu_drm.c:348:12: error: variable 'getparam' has initializer but incomplete type
+  src/detection/gpu/gpu_drm.c:350:22: error: 'NOUVEAU_GETPARAM_FB_SIZE' undeclared (first use in this function)
+
+gpu_drm.c only checks __has_include(<drm/drm.h>), which is true for
+these older headers as well, so guard the nouveau specific code with
+`#ifdef NOUVEAU_GETPARAM_FB_SIZE`.
+
+Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
+Co-authored-by: Claude Code <noreply@anthropic.com>
+Upstream: https://github.com/fastfetch-cli/fastfetch/commit/2f14d371d9a6ec267da3bb0fdebb092c6713be65
+---
+ src/detection/gpu/gpu_drm.c | 5 +++++
+ 1 file changed, 5 insertions(+)
+
+diff --git a/src/detection/gpu/gpu_drm.c b/src/detection/gpu/gpu_drm.c
+index 15d31a3..94e819b 100644
+--- a/src/detection/gpu/gpu_drm.c
++++ b/src/detection/gpu/gpu_drm.c
+@@ -345,6 +345,7 @@ const char* ffDrmDetectAsahi(FFGPUResult* gpu, int fd) {
+     #endif
+ 
+ const char* ffDrmDetectNouveau(FFGPUResult* gpu, int fd) {
++    #ifdef NOUVEAU_GETPARAM_FB_SIZE
+     struct drm_nouveau_getparam getparam = {};
+ 
+     getparam.param = NOUVEAU_GETPARAM_FB_SIZE;
+@@ -363,6 +364,10 @@ const char* ffDrmDetectNouveau(FFGPUResult* gpu, int fd) {
+     }
+ 
+     return nullptr;
++    #else
++    FF_UNUSED(gpu, fd)
++    return "nouveau detection requires Linux 6.6 or newer kernel headers";
++    #endif
+ }
+ 
+ #endif // FF_HAVE_DRM
+-- 
+2.43.0
diff --git a/package/fastfetch/Config.in b/package/fastfetch/Config.in
new file mode 100644
index 0000000000..861c530435
--- /dev/null
+++ b/package/fastfetch/Config.in
@@ -0,0 +1,16 @@
+config BR2_PACKAGE_FASTFETCH
+	bool "fastfetch"
+	depends on BR2_USE_MMU
+	depends on BR2_TOOLCHAIN_HAS_THREADS
+	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_13
+	help
+	  Fastfetch is a neofetch-like tool for displaying system
+	  information (OS, kernel, CPU, memory, etc...). It is
+	  written in C, making it much faster than neofetch.
+
+	  https://github.com/fastfetch-cli/fastfetch
+
+comment "fastfetch needs a toolchain w/ threads, gcc >= 13"
+	depends on BR2_USE_MMU
+	depends on !BR2_TOOLCHAIN_HAS_THREADS || \
+		!BR2_TOOLCHAIN_GCC_AT_LEAST_13
diff --git a/package/fastfetch/fastfetch.hash b/package/fastfetch/fastfetch.hash
new file mode 100644
index 0000000000..900c8d271d
--- /dev/null
+++ b/package/fastfetch/fastfetch.hash
@@ -0,0 +1,3 @@
+# Locally calculated
+sha256  7d5964e7e91a2bc04725cf8fb7f4b0481d528e797dbf2ef60a095cc1b82123e7  fastfetch-2.72.0.tar.gz
+sha256  f30fab2451411172d78522346e91eae63ef1ea11c3487bc9acd0a68acd8c9571  LICENSE
diff --git a/package/fastfetch/fastfetch.mk b/package/fastfetch/fastfetch.mk
new file mode 100644
index 0000000000..ce1f8d5e36
--- /dev/null
+++ b/package/fastfetch/fastfetch.mk
@@ -0,0 +1,170 @@
+################################################################################
+#
+# fastfetch
+#
+################################################################################
+
+FASTFETCH_VERSION = 2.72.0
+FASTFETCH_SITE = $(call github,fastfetch-cli,fastfetch,$(FASTFETCH_VERSION))
+FASTFETCH_LICENSE = MIT
+FASTFETCH_LICENSE_FILES = LICENSE
+FASTFETCH_DEPENDENCIES = host-pkgconf
+
+# Explicitly enable or disable each optional library.
+
+FASTFETCH_CONF_OPTS = \
+	-DBUILD_FLASHFETCH=OFF \
+	-DENABLE_LTO=$(if $(BR2_ENABLE_LTO),ON,OFF) \
+	-DINSTALL_LICENSE=OFF
+
+ifeq ($(BR2_PACKAGE_DBUS),y)
+FASTFETCH_DEPENDENCIES += dbus
+FASTFETCH_CONF_OPTS += -DENABLE_DBUS=ON
+else
+FASTFETCH_CONF_OPTS += -DENABLE_DBUS=OFF
+endif
+
+ifeq ($(BR2_PACKAGE_EFL),y)
+FASTFETCH_DEPENDENCIES += efl
+FASTFETCH_CONF_OPTS += -DENABLE_EET=ON
+else
+FASTFETCH_CONF_OPTS += -DENABLE_EET=OFF
+endif
+
+ifeq ($(BR2_PACKAGE_ELFUTILS),y)
+FASTFETCH_DEPENDENCIES += elfutils
+FASTFETCH_CONF_OPTS += -DENABLE_ELF=ON
+else
+FASTFETCH_CONF_OPTS += -DENABLE_ELF=OFF
+endif
+
+ifeq ($(BR2_PACKAGE_HAS_LIBEGL),y)
+FASTFETCH_DEPENDENCIES += libegl
+FASTFETCH_CONF_OPTS += -DENABLE_EGL=ON
+else
+FASTFETCH_CONF_OPTS += -DENABLE_EGL=OFF
+endif
+
+ifeq ($(BR2_PACKAGE_IMAGEMAGICK),y)
+FASTFETCH_DEPENDENCIES += imagemagick
+FASTFETCH_CONF_OPTS += -DENABLE_IMAGEMAGICK7=ON
+else
+FASTFETCH_CONF_OPTS += -DENABLE_IMAGEMAGICK7=OFF
+endif
+
+ifeq ($(BR2_PACKAGE_LIBDRM),y)
+FASTFETCH_DEPENDENCIES += libdrm
+FASTFETCH_CONF_OPTS += -DENABLE_DRM=ON
+else
+FASTFETCH_CONF_OPTS += -DENABLE_DRM=OFF
+endif
+
+ifeq ($(BR2_PACKAGE_LIBGLIB2),y)
+FASTFETCH_DEPENDENCIES += libglib2
+FASTFETCH_CONF_OPTS += -DENABLE_GIO=ON
+else
+FASTFETCH_CONF_OPTS += -DENABLE_GIO=OFF
+endif
+
+ifeq ($(BR2_PACKAGE_LIBVA),y)
+FASTFETCH_DEPENDENCIES += libva
+FASTFETCH_CONF_OPTS += -DENABLE_VADRM=ON
+ifeq ($(BR2_PACKAGE_XORG7),y)
+FASTFETCH_CONF_OPTS += -DENABLE_VAX11=ON
+else
+FASTFETCH_CONF_OPTS += -DENABLE_VAX11=OFF
+endif
+else
+FASTFETCH_CONF_OPTS += -DENABLE_VADRM=OFF -DENABLE_VAX11=OFF
+endif
+
+ifeq ($(BR2_PACKAGE_LIBVDPAU),y)
+FASTFETCH_DEPENDENCIES += libvdpau
+FASTFETCH_CONF_OPTS += -DENABLE_VDPAU=ON
+else
+FASTFETCH_CONF_OPTS += -DENABLE_VDPAU=OFF
+endif
+
+ifeq ($(BR2_PACKAGE_LIBXCB),y)
+FASTFETCH_DEPENDENCIES += libxcb
+FASTFETCH_CONF_OPTS += -DENABLE_XCB_RANDR=ON
+else
+FASTFETCH_CONF_OPTS += -DENABLE_XCB_RANDR=OFF
+endif
+
+ifeq ($(BR2_PACKAGE_LUA_5_4)$(BR2_PACKAGE_LUA_5_5),y)
+FASTFETCH_DEPENDENCIES += lua
+FASTFETCH_CONF_OPTS += -DENABLE_LUA=ON
+else
+FASTFETCH_CONF_OPTS += -DENABLE_LUA=OFF
+endif
+
+ifeq ($(BR2_PACKAGE_MESA3D_OPENGL_GLX),y)
+FASTFETCH_DEPENDENCIES += mesa3d
+FASTFETCH_CONF_OPTS += -DENABLE_GLX=ON
+else
+FASTFETCH_CONF_OPTS += -DENABLE_GLX=OFF
+endif
+
+ifeq ($(BR2_PACKAGE_OPENCL_ICD_LOADER),y)
+FASTFETCH_DEPENDENCIES += opencl-icd-loader
+FASTFETCH_CONF_OPTS += -DENABLE_OPENCL=ON
+else
+FASTFETCH_CONF_OPTS += -DENABLE_OPENCL=OFF
+endif
+
+ifeq ($(BR2_PACKAGE_RPM),y)
+FASTFETCH_DEPENDENCIES += rpm
+FASTFETCH_CONF_OPTS += -DENABLE_RPM=ON
+else
+FASTFETCH_CONF_OPTS += -DENABLE_RPM=OFF
+endif
+
+ifeq ($(BR2_PACKAGE_SQLITE),y)
+FASTFETCH_DEPENDENCIES += sqlite
+FASTFETCH_CONF_OPTS += -DENABLE_SQLITE3=ON
+else
+FASTFETCH_CONF_OPTS += -DENABLE_SQLITE3=OFF
+endif
+
+ifeq ($(BR2_PACKAGE_VULKAN_LOADER),y)
+FASTFETCH_DEPENDENCIES += vulkan-loader
+FASTFETCH_CONF_OPTS += -DENABLE_VULKAN=ON
+else
+FASTFETCH_CONF_OPTS += -DENABLE_VULKAN=OFF
+endif
+
+ifeq ($(BR2_PACKAGE_WAYLAND),y)
+FASTFETCH_DEPENDENCIES += wayland
+FASTFETCH_CONF_OPTS += -DENABLE_WAYLAND=ON
+else
+FASTFETCH_CONF_OPTS += -DENABLE_WAYLAND=OFF
+endif
+
+ifeq ($(BR2_PACKAGE_XLIB_LIBXRANDR),y)
+FASTFETCH_DEPENDENCIES += xlib_libXrandr
+FASTFETCH_CONF_OPTS += -DENABLE_XRANDR=ON
+else
+FASTFETCH_CONF_OPTS += -DENABLE_XRANDR=OFF
+endif
+
+ifeq ($(BR2_PACKAGE_ZLIB),y)
+FASTFETCH_DEPENDENCIES += zlib
+FASTFETCH_CONF_OPTS += -DENABLE_ZLIB=ON
+else
+FASTFETCH_CONF_OPTS += -DENABLE_ZLIB=OFF
+endif
+
+# Disable the features that have no corresponding Buildroot package or
+# that cannot be cross-compiled.
+FASTFETCH_CONF_OPTS += \
+	-DENABLE_CHAFA=OFF \
+	-DENABLE_DCONF=OFF \
+	-DENABLE_EMBEDDED_AMDGPUIDS=OFF \
+	-DENABLE_EMBEDDED_PCIIDS=OFF \
+	-DENABLE_FREETYPE=OFF \
+	-DENABLE_IMAGEMAGICK6=OFF \
+	-DENABLE_SIXEL=OFF \
+	-DENABLE_SYSTEM_YYJSON=OFF
+
+$(eval $(cmake-package))
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
