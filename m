Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 034C3606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 22:05:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=BwHWR6+K
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C9109605F3;
	Sat, 26 Dec 2026 22:05:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iKdDk4Ae117C; Sat, 26 Dec 2026 22:05:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 940EE605F7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798322714;
	b=IwOGDURkek05mCISAM2vGSmwK/0xpt+GhZgl48tdlbiG6kTMNv3g8R1Eu6BXeCXDio1k
	 UkIuCcGQ3ggK7KLuESUapi5rjpPUkKy6L4ma0Snb5Thr3Q9jpDMP4deeTCYQLHfxYlYOy
	 s4R3FFvaUsXScX9ZLkbnYnF5rmtEbfmsdrSgroCrzeXAoIch5MbTFUP+pzhyMTbTF1w+u
	 Bri87lZo1iR3nqCEZ11eR79ut2FhSyG3sgN/XiwRl/4w8GjM8uSKss7F+H1FkDk2Dm6A4
	 ZTYlpwIRedGyVRjRuq4YPSMcsoMu7n6sPxg/SOfW9CzLcCC+0uDVulD92A/dWi80PTg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798322714;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Date:Message-Id:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=XeCb88V/iZyVk58MvKs4un/iM6pbQ77KYiSiQGbr2gk=;
	b=BdFGUbBVpjLjNSjG6v1Q9/F7Lz9rHoE6pab4dxNfZeAbcgPpwDro65kpjM3dRv8zOmQu
	 +uhDLuqW2U5RmqMpKpX+6BsuQrRoskWMFFkaySlrYxaduoW7SZ09xT04bKGchPxzc/FkW
	 qP12Sps4Mb5xa4kEwo7x9jtl+12Rz5Xx8WHnN1RuP0JSKJFgVNsmjznVGaTOctdaqjpsQ
	 QzUnbfZogmI09IFk+XRgQaAsGg7Vcb72yUBWzWxZ2F4fj7v0E5iiHqeVeWNa1qIDfFjkK
	 gxwBYeIA3Ul0Tw9rMjsFm22n/eAN2VZ41ZOHcOhImFQrOUbxFwMQHDDaN3gyKNEMVSw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798322714;
	bh=XeCb88V/iZyVk58MvKs4un/iM6pbQ77KYiSiQGbr2gk=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:Cc:From;
	b=BwHWR6+KWCV6FdGNPs3G7WkTdINBjOFdvYdyQrNH+6oQeF/TwT0s8t2G9pk+/utCY
	 TRDiC8R2OM43+9PrdFS9Ef23k1hoR0KNJ4wCZ+nCuxvb/4s/umcJUGUd+lwLcf/Vor
	 rQ5786P7xWh7H08I7SetxzeMlbK95oFkoiluGgAIxW4VrxycUEtLHIUHPvPFqYl+r4
	 Q0sk9Hpn5FqO4RvA1XADb8goe+4nsUtSpG8OJ4xv+il4JmriOchZyuplryhw0uqfWM
	 GOqw+qYjUQPcytaesQorVjcNYzLbdvAOOOsH2Ub7bD9BDZOHTyea6Hh6ooyUFMVQ6P
	 xmFLK69CikqOQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 940EE605F7;
	Sat, 26 Dec 2026 22:05:14 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 5CAE7266
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 22:05:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2E0BD80971
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 22:05:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8jysPBMrNJ6w for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 22:05:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org E4AD580ADA
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::631; helo=mail-ej1-x631.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Received: from mail-ej1-x631.google.com (mail-ej1-x631.google.com
 [IPv6:2a00:1450:4864:20::631])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E4AD580ADA
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 22:05:11 +0000 (UTC)
Received: by mail-ej1-x631.google.com with SMTP id
 a640c23a62f3a-c55abbe80d3so618847366b.3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:05:11 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798322710; x=1798927510;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xAbrbQQLD6gxSj+WedRJHSNWWAr+ddpa3NoIXA3s9aM=;
 b=0+7GVWGlvmnUCjMzYnjZwDVHc5YcUD0r4e1SQoSHoYGVXmuGzAAG+mnTZMymx8eYV/
 W9p1xgRUBW/ynP1R1SF+DDZYpj1CSgLuc+gjngULG+3D7SJRsuR4iAfkz9/daby53c07
 jjMoZOsNPyPq2qYSHW8lc+7lgZb+szgCrC5nlLYR+NCnr6FIP7DWSYHsV8vcTaU6pHx3
 bUjEly4Z2bBLwxP09X7DAWVO6p7pkNPboKXNlpD2NndwcBM+dfkGjWYoS/qTkO9vAKxp
 weWKjXYFIIkFOpcb3Vf3aL22v334ZFwP/Fvys5ADCPyRCHaSUdNly3gXcJ2oWTdM9YY5
 zRcA==
X-Gm-Message-State: AB4q+uFcwWhlcOoImsythNebu1w+63FHWcjMym8r56djrLmTVzW6u+wz
 AqC0RuHj9t/5rDrMDXjri0imO0Pa9r6Cyw5Po6dIe3UuzZO9HS6DckML8Z1lbA==
X-Gm-Gg: AZFdTZck+KcwLfbu4qzfAPlnMNlYSCfG4TXX1Ro1E23h3Jrmd6g1BZFR8BEtrUGGtne
 3+7OUC5w04mT7IchBLR/pH8aUnprphTp6luupf3Cvt4U20tKIDsiLMejkG5H11VRjTASCHJTbXY
 uHCn4cjEf87++PlT58qoDNpSmQcCmFMpVyU71+CBlsWo6BmMuyP2P7K6j0opNx7V6CvgtxPhJPk
 jbPJb7VSE0JzicuAUv3XygRiP2PG0hpO1Gyr6zp2+ik01XH7fQ1qARImlLQoKY46htqXMH5Cnsa
 dxoLS1qjVE7XDPGR9ijuUsOhSA9tTiUBAt4LjwfVgJCegrurVRUp+6ncWIbyLfOYZSEJ3jek02r
 +dGbBmw5Nq1S3qJUGKI7jrIkXasZ7nnxGnWSa1pkPze1MiG15960fNgUdkH95eftlet147a1VPc
 D834QwMqbUVewOREGvaFXc/AbAR2UYMRQpTj2Bzm72l6yEoLPqaX74vYOf8AfF89jE5JjZn1Z+k
 6yTlFvMXQvw20J/4rh2dujUgxqOtSFxVCWvhPwC+fTN8ssYspaISneoo8NYqGgX8yhcoMrx9rHg
 I3r9p8rctNYUbJrkZZ09YFIyxbwsQyQ3R/h871PGBIRALA22t4XuT0jQzPpr/BJV0eaxA6iPkX7
 MAnjrdjstbyp6ONEenqdPdKtJn62rqQ==
X-Received: by 2002:a17:907:7b85:b0:c59:df19:a9ce with SMTP id
 a640c23a62f3a-c59ea803c49mr961369566b.17.1798322709637; 
 Sat, 26 Dec 2026 14:05:09 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a5f3168sm632170266b.35.2026.12.26.14.05.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 14:05:09 -0800 (PST)
To: buildroot@buildroot.org
Date: Sat, 26 Dec 2026 23:05:08 +0100
Message-Id: <20261226220508.3739976-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2] linux: add Dovetail support to the xenomai
 extension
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
Cc: Romain Naour <romain.naour@gmail.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Xenomai 3.3 only supports the Dovetail interrupt pipeline, so add
BR2_LINUX_KERNEL_EXT_XENOMAI_DOVETAIL_PATCH, passed to prepare-kernel.sh
with --dovetail (also supported by Xenomai 3.2). The Adeos/I-pipe option
is kept for Xenomai <= 3.2 users, and both options are mutually
exclusive.

This is a preparation for the bump to Xenomai 3.3.3.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
Changes v1 -> v2:
- keep the Adeos/I-pipe option side by side with the new Dovetail one,
  error out if both are set, drop the legacy entry (suggested by
  Thomas Petazzoni and Giulio Benetti)
- keep --default when no patch is set (deprecated no-op in 3.3)

 linux/Config.ext.in        | 34 +++++++++++++++++++------------
 linux/linux-ext-xenomai.mk | 41 +++++++++++++++++++++++++++-----------
 package/xenomai/Config.in  | 11 +++++-----
 3 files changed, 56 insertions(+), 30 deletions(-)

diff --git a/linux/Config.ext.in b/linux/Config.ext.in
index 86af4c338b..9b52aed2fd 100644
--- a/linux/Config.ext.in
+++ b/linux/Config.ext.in
@@ -3,7 +3,7 @@ menu "Linux Kernel Extensions"
 #-------------------------------------------------------------------------------
 # Xenomai
 config BR2_LINUX_KERNEL_EXT_XENOMAI
-	bool "Adeos/Xenomai Real-time patch"
+	bool "Xenomai Real-time patch"
 	depends on BR2_PACKAGE_XENOMAI_COBALT_ARCH_SUPPORTS
 	depends on BR2_USE_MMU # xenomai
 	depends on BR2_TOOLCHAIN_HAS_SYNC_4 # xenomai
@@ -14,25 +14,33 @@ config BR2_LINUX_KERNEL_EXT_XENOMAI
 	  Xenomai is split in two parts: a kernel part and a userspace
 	  part. Enabling this option automatically selects the Xenomai
 	  package and helps in patching the Linux kernel built by
-	  Buildroot with the Xenomai kernel part (ie Adeos/Ipipe).
+	  Buildroot with the Xenomai kernel part (Cobalt).
 
-	  You can find the currently supported kernel versions by
-	  looking at the available patches in the Xenomai sources
-	  tree: ksrc/arch/$(ARCH)/patches
+	  Cobalt requires a kernel with an interrupt pipeline: either
+	  Dovetail, or the older Adeos/I-pipe, which is only
+	  supported up to Xenomai 3.2. Either use a kernel that
+	  already contains it (e.g. from the linux-dovetail tree), or
+	  provide the matching patch below.
 
-	  However, it is recommended to use the latest version of the
-	  Adeos/Ipipe patch available at
-	  https://xenomai.org/downloads/ipipe/
+	  https://gitlab.com/Xenomai/linux-dovetail
 
-	  Xenomai is know to support Blackfin, SH4, x86, ARM, NIOS2
-	  and PowerPC architectures.
+config BR2_LINUX_KERNEL_EXT_XENOMAI_DOVETAIL_PATCH
+	string "Path/URL for Dovetail patch file"
+	depends on BR2_LINUX_KERNEL_EXT_XENOMAI
+	help
+	  Optionally, explicitly specify where to find the Dovetail
+	  patch to use. Leave empty if the kernel already contains
+	  Dovetail, e.g. when it is built from the linux-dovetail
+	  tree.
+	  Please verify that your kernel version in Buildroot matches.
 
 config BR2_LINUX_KERNEL_EXT_XENOMAI_ADEOS_PATCH
-	string "Path/URL for Adeos patch file"
+	string "Path/URL for Adeos/I-pipe patch file"
 	depends on BR2_LINUX_KERNEL_EXT_XENOMAI
 	help
-	  Optionally, explicitly specify where to find the Adeos
-	  patch to use.
+	  Optionally, explicitly specify where to find the Adeos/I-pipe
+	  patch to use. I-pipe is only supported up to Xenomai 3.2;
+	  use a Dovetail patch with Xenomai 3.3 and later.
 	  Examples:
 	  https://xenomai.org/downloads/ipipe/v4.x/arm/ipipe-core-4.19.33-arm-2.patch
 	  or /home/foo/ipipe-core-4.19.33-arm-2.patch
diff --git a/linux/linux-ext-xenomai.mk b/linux/linux-ext-xenomai.mk
index 5ec6891bbf..45b6d8d39a 100644
--- a/linux/linux-ext-xenomai.mk
+++ b/linux/linux-ext-xenomai.mk
@@ -1,28 +1,45 @@
 ################################################################################
 #
-# Patch the linux kernel with Adeos/Xenomai extension
+# Patch the linux kernel with the Xenomai extension
 #
 ################################################################################
 
 LINUX_EXTENSIONS += xenomai
 
-# Adeos patch version
+XENOMAI_DOVETAIL_PATCH = $(call qstrip,$(BR2_LINUX_KERNEL_EXT_XENOMAI_DOVETAIL_PATCH))
 XENOMAI_ADEOS_PATCH = $(call qstrip,$(BR2_LINUX_KERNEL_EXT_XENOMAI_ADEOS_PATCH))
 
-ifneq ($(filter ftp://% http://% https://%,$(XENOMAI_ADEOS_PATCH)),)
-XENOMAI_ADEOS_PATCH_NAME = $(notdir $(XENOMAI_ADEOS_PATCH))
-XENOMAI_ADEOS_PATCH_PATH = $(LINUX_DL_DIR)/$(XENOMAI_ADEOS_PATCH_NAME)
+ifeq ($(BR_BUILDING),y)
+ifneq ($(XENOMAI_DOVETAIL_PATCH),)
+ifneq ($(XENOMAI_ADEOS_PATCH),)
+$(error BR2_LINUX_KERNEL_EXT_XENOMAI_DOVETAIL_PATCH and BR2_LINUX_KERNEL_EXT_XENOMAI_ADEOS_PATCH are mutually exclusive)
+endif
+endif
+endif
+
+# Interrupt pipeline patch: Dovetail, or Adeos/I-pipe (Xenomai <= 3.2)
+ifneq ($(XENOMAI_DOVETAIL_PATCH),)
+XENOMAI_PIPELINE_PATCH = $(XENOMAI_DOVETAIL_PATCH)
+XENOMAI_PIPELINE_TYPE = dovetail
+else
+XENOMAI_PIPELINE_PATCH = $(XENOMAI_ADEOS_PATCH)
+XENOMAI_PIPELINE_TYPE = adeos
+endif
+
+ifneq ($(filter ftp://% http://% https://%,$(XENOMAI_PIPELINE_PATCH)),)
+XENOMAI_PIPELINE_PATCH_NAME = $(notdir $(XENOMAI_PIPELINE_PATCH))
+XENOMAI_PIPELINE_PATCH_PATH = $(LINUX_DL_DIR)/$(XENOMAI_PIPELINE_PATCH_NAME)
 # check-package TypoInPackageVariable
-LINUX_EXTRA_DOWNLOADS += $(XENOMAI_ADEOS_PATCH)
-BR_NO_CHECK_HASH_FOR += $(XENOMAI_ADEOS_PATCH_NAME)
+LINUX_EXTRA_DOWNLOADS += $(XENOMAI_PIPELINE_PATCH)
+BR_NO_CHECK_HASH_FOR += $(XENOMAI_PIPELINE_PATCH_NAME)
 else
-XENOMAI_ADEOS_PATCH_PATH = $(XENOMAI_ADEOS_PATCH)
+XENOMAI_PIPELINE_PATCH_PATH = $(XENOMAI_PIPELINE_PATCH)
 endif
 
-ifeq ($(XENOMAI_ADEOS_PATCH),)
-XENOMAI_ADEOS_OPTS = --default
+ifeq ($(XENOMAI_PIPELINE_PATCH),)
+XENOMAI_PIPELINE_OPTS = --default
 else
-XENOMAI_ADEOS_OPTS = --adeos=$(XENOMAI_ADEOS_PATCH_PATH)
+XENOMAI_PIPELINE_OPTS = --$(XENOMAI_PIPELINE_TYPE)=$(XENOMAI_PIPELINE_PATCH_PATH)
 endif
 
 # Prepare kernel patch
@@ -30,6 +47,6 @@ define XENOMAI_PREPARE_KERNEL
 	$(XENOMAI_DIR)/scripts/prepare-kernel.sh \
 		--linux=$(LINUX_DIR) \
 		--arch=$(KERNEL_ARCH) \
-		$(XENOMAI_ADEOS_OPTS) \
+		$(XENOMAI_PIPELINE_OPTS) \
 		--verbose
 endef
diff --git a/package/xenomai/Config.in b/package/xenomai/Config.in
index 13a273a960..2c3cd0d3b2 100644
--- a/package/xenomai/Config.in
+++ b/package/xenomai/Config.in
@@ -45,10 +45,10 @@ if BR2_PACKAGE_XENOMAI
 choice
 	bool "Xenomai version"
 	help
-	  Make sure that the selected version has a patch for your
-	  selected Linux kernel. If it does not, download and select a
-	  patch manually with BR2_LINUX_KERNEL_EXT_XENOMAI_ADEOS_PATCH,
-	  in the Linux Kernel -> Linux Kernel Extensions menu.
+	  Make sure that the selected version supports the interrupt
+	  pipeline (Dovetail, or I-pipe up to Xenomai 3.2) of your
+	  Linux kernel. The pipeline patch can be selected in the
+	  Linux Kernel -> Linux Kernel Extensions menu.
 
 config BR2_PACKAGE_XENOMAI_LATEST_VERSION
 	bool "Latest version (3.2.x)"
@@ -115,7 +115,8 @@ config BR2_PACKAGE_XENOMAI_COBALT
 	  Linux kernel.
 
 	  If you want to use Cobalt core, your kernel must have
-	  the Adeos and Xenomai patches applied to it. You can
+	  an interrupt pipeline (Dovetail or I-pipe) and the Xenomai
+	  patches applied to it. You can
 	  add these through the BR2_LINUX_KERNEL_EXT_XENOMAI option
 	  in the Linux Kernel Extensions menu.
 endchoice
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
