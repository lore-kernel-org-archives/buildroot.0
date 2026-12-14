Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29C39606A31D
	for <buildroot@archiver.kernel.org>; Mon, 14 Dec 2026 13:34:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=dFFX+yab;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=unRvUg0M
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 086FE80D88;
	Mon, 14 Dec 2026 13:34:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0hGmty5B8gZv; Mon, 14 Dec 2026 13:34:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9E60180E43
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797255244;
	b=PD/e4VnupcbpX840U1EPm/3RKpwqMW7ddqIwy/eSgbziYtZeLwBCG4OBWuvlcv0MFA3c
	 SjZvnxsPfAutpvBz77bVc8vuWFunsDdDoodUTjzpCzav00vD2v+ubFM0nK19UDkj5ZV3V
	 FORMmcQ08NmOjyZVHpy6bIlHNurkpQi6OPQpTzeqVrkoWB+qGhJI5PdIhSmu93wrNX0/3
	 dNlRo/eOOxFp/BmyrCtLq2MIn7VVbVXmOWiuJM+wZXhm9BMrGFV46/9S2Bq04NVU1FExa
	 ZcmvbkEbWGj6dYwsvP+18MysdoMA/gQEzCXVp0Ucdtt9arVvQ6Gh1ZCX0qewRfDljvw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797255244;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=H6ifVFekMxjSneVv/JvRvwP9SDZ8CCwYuSePViBgCDo=;
	b=cQp4nzdIsIPFXPvlCkPEm8V871KkU6Jk6oLgJbF6RUkTbM9cG3JG02LTN3Vt2/KEEhq8
	 LGRTCo/nUbPsoDJw2AWL7/+qJxPKxYzlipExxOLY2oVwtu+Uw0shYGCyW5wDGYVzGQs0q
	 7KLAvb0zI0L9Ac6Z0WPqCZqcriwkUdmrG+4VGv5hYD0pIBI3cZ0jvE+gp3eQWTkOMevV1
	 lZ0l9oHXv6sWQQ+LZ42bfu3Vo9UXCcRuLPpFRTwoqsgYJIAwdR/W7qafZ0KG4S2h/v58w
	 ukGqTN5eujqPrWInkXf7NxmFtxh7YYk7dyFxXu7jDZZiT4tRWF5ahB9TrFhRnNmowiQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=unRvUg0M;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797255244;
	bh=H6ifVFekMxjSneVv/JvRvwP9SDZ8CCwYuSePViBgCDo=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=dFFX+yabm60hBhMRv7q1X91Gml8kUIMQM6emW6BSlj3n+e+OPFVmiONPVME4iywV9
	 Phq4KL8pqOgNWkp2L+RW/kMi0c9tDsUDMwc44Jah9U3tRToCuKaL63L3wM3f5+jg2H
	 Lof9ti6h3Gg2gB8noojeN1SY1fURyX02I8QpqhpexL6C4K6u1m2mBNYP2wag/cS9UX
	 GXrBW2e9Ayxpd/Z8PbMnIGumpS3dESo3qZhIttPRFv5eexgtFtuPjzBryrOmPqQzTK
	 fRKVr/yd34QS66YNxO7Nmjy3FkwaBaagDOrDU5tEsObMEKtmaWB3ri0BBlqqGCBfJx
	 kZevKQgEGDJoA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9E60180E43;
	Mon, 14 Dec 2026 13:34:04 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 51D81111
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 13:34:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3642580E43
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 13:34:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nUaoFy99yzKC for <buildroot@buildroot.org>;
 Mon, 14 Dec 2026 13:34:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2261780D88
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::122d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::122d; helo=mail-dl1-x122d.google.com;
 envelope-from=jerrysteve1101@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=unRvUg0M
Received: from mail-dl1-x122d.google.com (mail-dl1-x122d.google.com
 [IPv6:2607:f8b0:4864:20::122d])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2261780D88
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 13:34:01 +0000 (UTC)
Received: by mail-dl1-x122d.google.com with SMTP id
 a92af1059eb24-1b5ffcf1681so4120527c88.1
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 05:34:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797255241; x=1797860041; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=QpgmtKrbH+jDFW9csOi0Fxz7MH/xYLaMkBSuap1qVdo=;
 b=unRvUg0MaWkn6mpJktpsDI1EiCiVDYKTtpLkBhPevM4p9JFEe29GgFT8E1acARZsBc
 WKMNZAsqjAm6JYRgWBLs0KBTXME2KnuZHslGuYVS15vO36UvsauTrEM1jdXXHeEI/vLf
 sFxRwGbsELm1GZJYcp70k0xpkt+3K51whO6nAj915kGDEsi+O5qf6hOlwCtq5RmKPGBA
 qW+eH2gJrBeb02IUf/sFug5MWz3es0ftEDuCS62R/MKxsHTzS3SzcIiLaCOFllxMbBpl
 wE4GZeTqc4iOvBpUA8ZWhJ5wz3TfWMrDSeq78s6mzJcA+olSQew+9nc0PzQTo1Q83CHB
 VCSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797255241; x=1797860041;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=QpgmtKrbH+jDFW9csOi0Fxz7MH/xYLaMkBSuap1qVdo=;
 b=ZCnfR/z0Jd2efrR8CWrR5EVoQKiJG9LdVYFX6oIWB302NUV/v80phOViyISfDLk7g7
 /hqsigffuR+FQUHtH3EYk2EBks+YV2yBnRwDWzJgVadB9ikxsFOyhlxYFhYYg2ndz0+p
 TajxZt9WsTBt5Gy4fA33XLm6k5FTyFGrcAatSUYU/rMp/fpHYa3+oEebBqWXYJ2RsFJi
 vpNpFEA2JrQPDRR6p20aHdJLz8I8XayeqptFf9Pis6tYc6a1A7iGYBqnzzz+4INJkAgY
 dql6pHgXLpdbEdO0Rd1T7pxA7iKioAVXIpl8q3VlgAyMPleL1fLjsVRgcNI5sTxsSEQR
 fT1Q==
X-Gm-Message-State: APuU4Z+BHrVZcKao2gJczA+Jrm9pe1AOEIcrBjnnau7ByViY+J7jPtZJ
 g0nilpHLr7mUhmo/ch9C9BPWOEn9dvleYDlHTJib8IweDahk5+gthxWQ2PwyjLWEalMmYg==
X-Gm-Gg: AZFdTZccS/p64JFkmby2wa+bq8TX5nsFwGP8ubcpEFgr2DZfQEyiYaKODyKaOL6k+ZS
 kRQ2Not+AItF638Mrv8nZqHlS1/50i5yq21x2GH2v1SAqr9zSNeqauE+9DJWNkPyX2SKJFN6xtl
 ai91LFamquA6w1ak0qO+us5n0Bs4q6WPXPCWCEqAeAZi0YOWUF2KGkE89ijChEnYxuyTMiOCiTh
 CEsZqxiSqxu5Y5Yi2qTq7x4MA2W+mTA74fccAk5hQTXyeV87z0YhAA1oVibz2Tzh24BPJu5scTV
 ROPvhg2lioAb3w+UCo6bVK+15mqcI2kOxIcS2Rho7SxmthNt1YzgLQDkr2xQJ8rtdUYaiMNEC/O
 ZB8UFMv7frY+9i0JYVqyLao0va3QitQmnfqxvTYYvFGv8jDy8qR5cQMUkR6ztK5BtvQTeRDugtw
 /onCs5+eYWOgq+w4yXQCZF8APq/4yovNXdqmFINXbsqOsbTXFetkJDNvZN5OGT5lvYFd5yZ2ENr
 cKgh9iLDVSng3FwtaCEKuLB1urkvu6j7xFCQzk+PMAVhhLGzZYwmSkmvYVs1V4D2Ws+6A0EEkbK
 uf3eCU13zcV2IkfHZCfY1i9qbCmIXC9aC6ytheRaD0QJSqLwlaxdm7Mw0kOO+uOeYSZ1pJ+6N5M
 hMCUSoK+Uzfw936aWNtgd0qk=
X-Received: by 2002:a05:701b:465f:10b0:1b0:430d:d81c with SMTP id
 a92af1059eb24-1b621baf8f3mr5064221c88.25.1797255240568; 
 Mon, 14 Dec 2026 05:34:00 -0800 (PST)
Received: from arch.localdomain ([107.175.82.149])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b62f33632fsm12831940c88.4.2026.12.14.05.33.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 05:33:59 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: buildroot@buildroot.org
Cc: Jun Yan <jerrysteve1101@gmail.com>
Date: Mon, 14 Dec 2026 21:33:52 +0800
Message-ID: <20261214133352.420489-1-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/fastfetch: new package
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
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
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
 DEVELOPERS                                    |   3 +
 package/Config.in                             |   1 +
 .../0001-gpu-drm-guard-nouveau-code.patch     |  50 +++++
 package/fastfetch/Config.in                   |  16 ++
 package/fastfetch/fastfetch.hash              |   3 +
 package/fastfetch/fastfetch.mk                | 183 ++++++++++++++++++
 6 files changed, 256 insertions(+)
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
index 0000000000..4ff6575588
--- /dev/null
+++ b/package/fastfetch/fastfetch.mk
@@ -0,0 +1,183 @@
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
+ifeq ($(BR2_PACKAGE_FREETYPE),y)
+FASTFETCH_DEPENDENCIES += freetype
+FASTFETCH_CONF_OPTS += -DENABLE_FREETYPE=ON
+else
+FASTFETCH_CONF_OPTS += -DENABLE_FREETYPE=OFF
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
+ifeq ($(BR2_PACKAGE_LUA),y)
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
+ifeq ($(BR2_PACKAGE_ZFS),y)
+FASTFETCH_DEPENDENCIES += zfs
+FASTFETCH_CONF_OPTS += -DENABLE_LIBZFS=ON
+else
+FASTFETCH_CONF_OPTS += -DENABLE_LIBZFS=OFF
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
