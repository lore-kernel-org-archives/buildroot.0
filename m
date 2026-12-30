Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99519606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 21:58:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=TtDj9byt
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 73C8680D48;
	Wed, 30 Dec 2026 21:58:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rWpa4bQDQhoY; Wed, 30 Dec 2026 21:58:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 2826F80CBF
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798667930;
	b=GIq1J21Hmhrae6xyVOtf/wb2eqxl5Xy3qrmDd9qSaREmrNZjwnKv4U4Z7c/k2etD3U9C
	 V07A8D2LzLpWY9xIUtEt/aXLRlwDp/8rANq7RfCt7S6QVqrmqc2qhz4DczfE/fSNxiD6r
	 W1QHaCX5XkhW1YVE53EZa+cmvqBTzfxCLfPIFFB97gx8WyxzMlqFp0Pwb0MwB8Jl0neto
	 gPjS23V5MCFfRxxdmpbF8/A/MCXvL838yDljC8QJYjnTEqo72NGqcRpwm3qCxxaIKaws2
	 0EHQYFt4s+v2e7P5TFs+LebKFUfz2KW6XdBwgkBjB3JGpM6UfmL9Nga9hwZxAt/r2zw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798667930;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:X-Relaying-Domain:X-CFilter-Loop:Received:X-Received:
	 X-Received:Received:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-DetectorID-Processed:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=fmfPUvxKcyjZkMWeWIZrvMJZRcn+G/+r1RnqqB+CtSI=;
	b=lCddBWeVNZzgT+K6FWS7PA2eCtQAhkFCgsa33P1ACfD02FG9ssLCAnOkq74htnoYUBc1
	 oVruS1c2BFSby9SpEO7N7ZNsH4gcedI+zrbZ2KBgRLQIcmlTfz8Ej+AlpWbM587sQ+pVk
	 rCRgwjRb9V13YxpjSMwtr8jHZOUXg3VYCLWwT4ghjp9bwPZFemhKET3TV9sYlq1sWOiA4
	 WXvQeE7zheIYZ65r2WfROIAV/etaJUSNhh7lCputfOIRW4o1hlCrh/sFuxiphGB5r8g9N
	 D0VxOCnrmHVe+pBtyeEpOIlkGoY4eOFyz1Ge6oDnr94qOQhsLcA2uoc3+a9g4CoLfUw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798667930;
	bh=fmfPUvxKcyjZkMWeWIZrvMJZRcn+G/+r1RnqqB+CtSI=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=TtDj9bytcFf5VXzHAc4FcgWQSWjWdH75E9tj6+DPNYpbK7hjEyvoioFK776peIu4b
	 KOCJcVxfnNyckkbHFfutM5UkbZGsd+/IpH5rnKIiMm54CnKre2Homfr7OIPkpnsRNB
	 8GIc1G/Xf6T68L4KKHQhw0X0ou2SPfMjKxtOFR+wAwSW1XQHzc6ej+BGd46rPzhB56
	 Qx5DfklQzbVEPwv9FfDmQYGy/2gu7bNdirGxIk2u2ZO68R11vqrXEkp67a/FQZe4jk
	 Fp+gMjakopS+0op3UYZzSsAHPiPRBKxD/25qdy7Y/28uaDgtxEHtolR0gxo2LdDD8O
	 0n3mN0d38uBeQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2826F80CBF;
	Wed, 30 Dec 2026 21:58:50 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 0F1D83D9
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:58:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E96B540592
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:58:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FFXkdxrsGcWF for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 21:58:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 03A874051A
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::564; helo=mail-pg1-x564.google.com;
 envelope-from=florian.fainelli@broadcom.com; receiver=<UNKNOWN> 
Received: from mail-pg1-x564.google.com (mail-pg1-x564.google.com
 [IPv6:2607:f8b0:4864:20::564])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 03A874051A
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:58:45 +0000 (UTC)
Received: by mail-pg1-x564.google.com with SMTP id
 41be03b00d2f7-ce1bc747a59so6342660a12.3
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 13:58:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798667925; x=1799272725;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9J1shFybHTj4x2q7pf+29WFLRK708BSAmgiD/20F+uw=;
 b=CF6XBjqA41r04stH1llBEDGJwWe3SgQ1/ObJc7QR2tljguBjoMJDjaZiVXAp3cGoOr
 YahXJgHPSq/utzU1hhhfzd+euv6Nlnd3WG33vaBhKkfFQxlxbZ2Zw2bj/Q2+ahqCjCZD
 /mlcGPoA9S5dtU/xgLFdKVU+BZ+MTZE7x7OG2iHINmPrR90Sjplx+/VRMzsJk5Ub0EQt
 Ktza4w2f0j6N9vqQlwq/JqEtMaTJZ+91Sh0d8qtzb4zhEMrzU8b7X6HytZOPIBqMtmTg
 umVOysETN6zdhjj1WCP+7oe8+OK2YvFUWw6oSjmE1RnJJsQNvAa1QlGzbbNKWviBlyku
 dpCQ==
X-Gm-Message-State: AB4q+uEDKaLlVZyWUiiRPl2TPID0WSGcd/yIzIAwUluzX1UPE1gzKjRq
 gEjCtw0BmsyyFb8JwtXYFKDy1f0VzBF5bygdjcFvzPHWFjQybzz0tRRfOsSwq++8g3FD2rJnk8Z
 7oE+K6SH1rvlYcP/MvTP3dsWXNzYWi8NEH0e9EyX0d8/fmpfrk+Umq1ySphv4hWXhFNH1cWha3V
 Ohf6HxKT9GKKL6zWeZvzYDvsYrul/njF+IZ2dtEIvmiLci0KE/POt/1JT2wKC2tYnQ/JMdBGAOM
 ABGpiM5tkUqIbMARw==
X-Gm-Gg: AZFdTZcS980zE0d2fDgKo2hzgyrxlfzHR68780c9VRPw6HWsO1/Zgk8gg6aoIrlp9M1
 vRzfazCgy+fnPEEXsvIH9FUYmjC3CzpG0W4AzZKWUcqqESOhdXx5XScSgABlX+o5/GaB2qRaoNH
 bZhB36Agp3DH4RiKpNPo9fqbWhH8l2E5a76nGhXp8WZhcb6ABsfVkMRT8kxI9DRn1YQvGbIO5D0
 Yg03pKEC+VWydW81Kp1jD9rhf6IsIMULeVZGVWgoxmhlqCR7sKacKfkazFevMcWnIcsSouNyMT0
 PaqHldnh4YGe4kbbfPiB9aJvIi/irV/58RPqeG7aKvYvv+if9IHWqZOxi+fRJKtkyJOKGmjDpz1
 AburXOkZjnLGddE2pZdLVG5+MPLkcbAT/VUy/977Ev8FKezQQgrd8d7TyKCCvTPBWq3tymf/+x4
 DGBZdDD+jmyfLEBpowkpDHOhqI74N3XMKcCr+/U/dRqPu3H1jXNPw=
X-Received: by 2002:a17:90b:39cf:b0:3b9:b4a2:3cb4 with SMTP id
 98e67ed59e1d1-3bbbb6b5678mr23373605a91.27.1798667924679; 
 Wed, 30 Dec 2026 13:58:44 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com
 (address-144-49-247-90.dlp.protect.broadcom.com. [144.49.247.90])
 by smtp-relay.gmail.com with ESMTPS id
 98e67ed59e1d1-3bbed7689f8sm16920004a91.2.2026.12.30.13.58.43
 for <buildroot@buildroot.org>
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Wed, 30 Dec 2026 13:58:44 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dl1-f71.google.com with SMTP id
 a92af1059eb24-1d46385cbf3so11874377c88.1
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 13:58:43 -0800 (PST)
X-Received: by 2002:a05:701a:6949:20b0:1b7:5dfe:be32 with SMTP id
 a92af1059eb24-1c9b76faceamr26391964c88.9.1798667922663; 
 Wed, 30 Dec 2026 13:58:42 -0800 (PST)
X-Received: by 2002:a05:701a:6949:20b0:1b7:5dfe:be32 with SMTP id
 a92af1059eb24-1c9b76faceamr26391923c88.9.1798667921926; 
 Wed, 30 Dec 2026 13:58:41 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15f6d75a8sm99575619c88.9.2026.12.30.13.58.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 13:58:41 -0800 (PST)
To: buildroot@buildroot.org
Date: Wed, 30 Dec 2026 13:57:10 -0800
Message-ID: <20261230215713.2274237-23-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230215713.2274237-1-florian.fainelli@broadcom.com>
References: <20261230215713.2274237-1-florian.fainelli@broadcom.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Subject: [Buildroot] [PATCH v3 22/25] linux: support custom logo and
 devicetree files in out-of-tree builds
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Florian Fainelli via buildroot <buildroot@buildroot.org>
Reply-To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Eric Le Bihan <eric.le.bihan.dev@free.fr>,
 Gary Bisson <bisson.gary@gmail.com>,
 =?UTF-8?q?J=C3=A9r=C3=B4me=20Pouiller?= <jezz@sysmic.org>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 Bernd Kuhls <bernd@kuhls.net>, Thomas Perale <thomas.perale@mind.be>,
 Maxime Chevallier <maxime.chevallier@bootlin.com>,
 Refik Tuzakli <tuzakli.refik@gmail.com>,
 Francois Perrad <francois.perrad.86@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Arnout Vandecappelle <arnout@rnout.be>, Petr Vorel <petr.vorel@gmail.com>,
 Spenser Gilliland <spenser@gillilanding.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Pascal de Bruijn <p.debruijn@unilogic.nl>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Romain Naour <romain.naour@gmail.com>,
 Mahyar Koshkouei <mahyar.koshkouei@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A custom logo and custom devicetree files are added to the kernel
sources, which must not be done in a source directory we do not own.

When either is configured for an out-of-tree build, build from a shadow
of the source directory instead: a tree of real directories containing
symlinks to the files (support/scripts/symlink-tree), where files can
be replaced or added without touching the original. Packages opt in by
setting <pkg>_OUT_OF_TREE_SRCDIR.

The helper only wipes a destination that is absent, empty, or marked as
a shadow it created earlier, and refuses any other existing directory.

Custom files are copied with --remove-destination so that a symlink is
replaced rather than written through.

Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 linux/linux.mk               | 34 ++++++++++++++----
 package/pkg-generic.mk       |  5 ++-
 support/scripts/symlink-tree | 70 ++++++++++++++++++++++++++++++++++++
 3 files changed, 101 insertions(+), 8 deletions(-)
 create mode 100755 support/scripts/symlink-tree

diff --git a/linux/linux.mk b/linux/linux.mk
index 0342515c96b0..2c88fe7c599d 100644
--- a/linux/linux.mk
+++ b/linux/linux.mk
@@ -227,7 +227,7 @@ LINUX_DTSO_NAMES += $(basename $(LINUX_DTSO_LIST))
 define LINUX_COPY_CUSTOM_DTS_FILES
 	$(foreach d, $(LINUX_KERNEL_CUSTOM_DTS_DIR), \
 		@$(call MESSAGE,"Copying devicetree overlay $(d)")$(sep) \
-		$(Q)$(call SYSTEM_RSYNC,$(d),$(LINUX_ARCH_PATH)/boot/dts/)$(sep))
+		$(Q)$(call SYSTEM_RSYNC,$(d),$(LINUX_SRC_ARCH_PATH)/boot/dts/)$(sep))
 endef
 endif
 
@@ -291,14 +291,18 @@ endif
 # for bzImage, arch/i386 and arch/x86_64 do not exist when copying the
 # defconfig file.
 ifeq ($(KERNEL_ARCH),i386)
-LINUX_ARCH_PATH = $(LINUX_DIR)/arch/x86
+LINUX_ARCH_SUBDIR = arch/x86
 else ifeq ($(KERNEL_ARCH),x86_64)
-LINUX_ARCH_PATH = $(LINUX_DIR)/arch/x86
+LINUX_ARCH_SUBDIR = arch/x86
 else ifeq ($(KERNEL_ARCH),sparc64)
-LINUX_ARCH_PATH = $(LINUX_DIR)/arch/sparc
+LINUX_ARCH_SUBDIR = arch/sparc
 else
-LINUX_ARCH_PATH = $(LINUX_DIR)/arch/$(KERNEL_ARCH)
+LINUX_ARCH_SUBDIR = arch/$(KERNEL_ARCH)
 endif
+# Build products (images, dtbs) are in the build directory, but the sources
+# of the kernel, to which custom files are added, may be elsewhere.
+LINUX_ARCH_PATH = $(LINUX_DIR)/$(LINUX_ARCH_SUBDIR)
+LINUX_SRC_ARCH_PATH = $(LINUX_SRCDIR)/$(LINUX_ARCH_SUBDIR)
 
 ifeq ($(BR2_LINUX_KERNEL_VMLINUX),y)
 LINUX_IMAGE_PATH = $(LINUX_DIR)/$(LINUX_IMAGE_NAME)
@@ -356,13 +360,29 @@ LINUX_KERNEL_CUSTOM_LOGO_PATH = $(call qstrip,$(BR2_LINUX_KERNEL_CUSTOM_LOGO_PAT
 ifneq ($(LINUX_KERNEL_CUSTOM_LOGO_PATH),)
 LINUX_DEPENDENCIES += host-imagemagick
 define LINUX_KERNEL_CUSTOM_LOGO_CONVERT
+	rm -f $(LINUX_SRCDIR)/drivers/video/logo/logo_linux_clut224.ppm
 	$(HOST_DIR)/bin/convert $(LINUX_KERNEL_CUSTOM_LOGO_PATH) \
 		-dither None -colors 224 -compress none \
-		$(LINUX_DIR)/drivers/video/logo/logo_linux_clut224.ppm
+		$(LINUX_SRCDIR)/drivers/video/logo/logo_linux_clut224.ppm
 endef
 LINUX_PRE_BUILD_HOOKS += LINUX_KERNEL_CUSTOM_LOGO_CONVERT
 endif
 
+# A custom logo or custom devicetree files are added to the kernel sources,
+# which we must not do in a source directory we do not own. In an out-of-tree
+# build, use a shadow of that directory instead: a tree of real directories
+# containing symlinks to the files, so that those can be replaced or added.
+ifneq ($(LINUX_OVERRIDE_SRCDIR),)
+ifneq ($(LINUX_KERNEL_CUSTOM_LOGO_PATH)$(LINUX_KERNEL_CUSTOM_DTS_DIR)$(LINUX_CUSTOM_DTS_PATH),)
+LINUX_OUT_OF_TREE_SRCDIR = $(BUILD_DIR)/linux-custom-src
+define LINUX_SHADOW_SRCDIR
+	@$(call MESSAGE,"Shadowing $(LINUX_OVERRIDE_SRCDIR) for custom files")
+	support/scripts/symlink-tree -F -l .git $(call qstrip,$(LINUX_OVERRIDE_SRCDIR)) $(LINUX_OUT_OF_TREE_SRCDIR)
+endef
+LINUX_PRE_RSYNC_HOOKS += LINUX_SHADOW_SRCDIR
+endif
+endif
+
 ifeq ($(BR2_LINUX_KERNEL_USE_DEFCONFIG),y)
 LINUX_KCONFIG_DEFCONFIG = $(call qstrip,$(BR2_LINUX_KERNEL_DEFCONFIG))_defconfig
 else ifeq ($(BR2_LINUX_KERNEL_USE_ARCH_DEFAULT_CONFIG),y)
@@ -561,7 +581,7 @@ endif
 define LINUX_BUILD_CMDS
 	$(call KCONFIG_DISABLE_OPT,CONFIG_GCC_PLUGINS)
 	$(foreach dts,$(call qstrip,$(BR2_LINUX_KERNEL_CUSTOM_DTS_PATH)), \
-		cp -f $(dts) $(LINUX_ARCH_PATH)/boot/dts/
+		cp -f --remove-destination $(dts) $(LINUX_SRC_ARCH_PATH)/boot/dts/
 	)
 	$(LINUX_COPY_CUSTOM_DTS_FILES)
 	$(LINUX_MAKE_ENV) $(BR2_MAKE) $(LINUX_MAKE_FLAGS) -C $(@D) all
diff --git a/package/pkg-generic.mk b/package/pkg-generic.mk
index 7c1c7b90e77d..3aa6aebc399e 100644
--- a/package/pkg-generic.mk
+++ b/package/pkg-generic.mk
@@ -684,7 +684,10 @@ ifeq ($$($(3)_SUPPORTS_OUT_OF_TREE),YES)
 $(2)_OUT_OF_TREE = YES
 $(2)_SRCDIR = $$(SRC_DIR)/$$($(2)_BASENAME)
 ifneq ($$($(2)_OVERRIDE_SRCDIR),)
-$(2)_SRCDIR = $$(abspath $$(call qstrip,$$($(2)_OVERRIDE_SRCDIR)))
+# A package may need to add files to its sources, which must not be done in
+# the overridden directory: it can then set <pkg>_OUT_OF_TREE_SRCDIR to
+# a shadow of the sources (see support/scripts/symlink-tree).
+$(2)_SRCDIR = $$(or $$($(3)_OUT_OF_TREE_SRCDIR),$$(abspath $$(call qstrip,$$($(2)_OVERRIDE_SRCDIR))))
 $(2)_STAMP_SRCDIR = $$($(2)_DIR)
 endif
 endif
diff --git a/support/scripts/symlink-tree b/support/scripts/symlink-tree
new file mode 100755
index 000000000000..c037f0fd23ee
--- /dev/null
+++ b/support/scripts/symlink-tree
@@ -0,0 +1,70 @@
+#!/usr/bin/env bash
+
+# Create a "shadow" of a source tree: a tree of real directories whose
+# files are symlinks to the files of the original tree. Files can then be
+# added to, or replaced in, the shadow, and objects can be built inside it,
+# without ever modifying the original tree.
+#
+# Usage: symlink-tree [-F] [-f NAME]... [-l NAME]... SRC DST
+#
+#   -F       shadow every top-level entry of SRC (default: a single symlink
+#            for each top-level entry)
+#   -f NAME  shadow the top-level directory NAME
+#   -l NAME  only symlink the top-level entry NAME, even with -F
+#
+# DST must not exist, or be empty, or be a shadow previously created by this
+# script (it is then wiped and re-created). Any other existing DST is refused,
+# so that we never remove a directory we do not own.
+
+set -e
+
+all=false
+farm=" "
+link=" "
+while getopts "Ff:l:" opt; do
+    case "${opt}" in
+    F) all=true ;;
+    f) farm="${farm}${OPTARG} " ;;
+    l) link="${link}${OPTARG} " ;;
+    *) exit 1 ;;
+    esac
+done
+shift $((OPTIND - 1))
+[ $# -eq 2 ] || { echo "usage: ${0##*/} [-F] [-f NAME]... [-l NAME]... SRC DST" >&2; exit 1; }
+
+src="$(readlink -f "${1}")"
+dst="${2}"
+
+# Refuse to wipe anything that does not look like a previous shadow, or
+# that could be (part of) the source tree.
+marker=".symlink-tree-shadow"
+dst_abs="$(readlink -m "${dst}")"
+case "${src}/" in
+"${dst_abs}"/*) echo "${0##*/}: ${dst} contains the source tree" >&2; exit 1 ;;
+esac
+case "${dst_abs}/" in
+"${src}"/*) echo "${0##*/}: ${dst} is inside the source tree" >&2; exit 1 ;;
+esac
+
+if [ -e "${dst}" ] || [ -L "${dst}" ]; then
+    if [ -d "${dst}" ] && [ ! -L "${dst}" ] &&
+       { [ -f "${dst}/${marker}" ] || [ -z "$(ls -A "${dst}")" ]; }; then
+        rm -rf "${dst}"
+    else
+        echo "${0##*/}: ${dst} exists and is not a previous shadow" >&2
+        exit 1
+    fi
+fi
+mkdir -p "${dst}"
+touch "${dst}/${marker}"
+
+for path in "${src}"/* "${src}"/.[!.]* "${src}"/..?*; do
+    [ -e "${path}" ] || [ -L "${path}" ] || continue
+    name="${path##*/}"
+    if [ -d "${path}" ] && [ ! -L "${path}" ] && [[ "${link}" != *" ${name} "* ]] &&
+       { ${all} || [[ "${farm}" == *" ${name} "* ]]; }; then
+        cp -rs "${path}" "${dst}/"
+    else
+        ln -s "${path}" "${dst}/${name}"
+    fi
+done
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
