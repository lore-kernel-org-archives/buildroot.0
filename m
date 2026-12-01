Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A85B1606A325
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 10:56:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=KM8cjfDA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r2hxWWoJ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7C85480E7D;
	Tue,  1 Dec 2026 10:56:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 19TluYYYKKLh; Tue,  1 Dec 2026 10:56:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 650E880D49
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796122572;
	b=OUKYKv5b2vOFXyX+mixUzxfN6LXdpyDNu0M/gqqr3qyUbnSomGz9+QWi9V3qzmBykKO8
	 YkByO31NdGVSTLEAWBU1i3U7Kda95QmcMEqXX4d8pclJNrQfYK/NRSNCFiYqKJBhOshJG
	 bYXmZ+0TQ+N/Y42e8lhyn9QKuhna9tf8+ZpnJVul9hYsdgOB/iT6+ILcvI7r3N+RMkCYV
	 vnK2eX+jAMcjhv6qJLZq0ThuvBE9osrNuaiq88bZRyfAxI9N3E23z6+ysYNHu3kbd7rCy
	 9S96KaKc6HlJeJ2sYfIwrhlqTQS+R/jwS2iWwD9dSTRQJVMoyIXMpZ6Z6yZ166pJ4kA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796122572;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Message-ID:References:
	 MIME-Version:Content-Disposition:In-Reply-To:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Q16qmxwSFu14DXiy/fxves8utgOK1zS2LpBE8MQ9cH8=;
	b=oqRy8N604fGiD+9U9nDYfbya3tQOlV2+j1XPCF63iiJlXDLC3HLu45PL3guE1V4SuM3Y
	 Nv+mp67EJSboNp931qJ2MmRDrcdXuvbid8EZjJ9hr6vDdxCdlwf/P/GZjJntwlQZAb9PD
	 e3N2asLFLrXjoM40UZ6lJgCmmkijggFaWoTjI4+JTrf4eBOIu+s3fKrVGwYogSRv+ERSm
	 jo4y7Ga9KRDXrN5rU954lEqOBYwzmiD+4u9sEnc/csHa7P8/RcpvxFNRa51aHCVW+biVz
	 Z7TjXC+cHz47XiwTGRqxUI0ZgFMr1tZu8sLsTBNIbboH3LkLoxbYIpbqpaiNfJ7bAkQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796122572;
	bh=Q16qmxwSFu14DXiy/fxves8utgOK1zS2LpBE8MQ9cH8=;
	h=Date:From:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=KM8cjfDAqY0X5Y+1b1wB4+BZ+zzn9mBo7N7fMXXvB9op7F2zGhxcOodzq3rOxHfVP
	 e1/+M3BX/na40nyQim4hv0NpqSHYJAvlueLKsApZhvCj4ICD7Lyn/w4LWlWXwrNqiD
	 P2WFevP+obJmIdafyVH4bYFKhHq3vqOcF/4VhPZ/tulVQKCN1Di4j3umOakKnNBnCY
	 24n/NTkO9CIvwed+n0etiXZyWibFG6l8n7pRABQX8LqpuMOaUlbCcEqe+5e1x8GZpU
	 d39SaIhxrTa6uyZJfSMLnFkOOKUnS+en5jwLSt9NwHUUqvj6dfqj5WbZ8xwHQfzAOr
	 o3uBFnpVZnmXg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 650E880D49;
	Tue,  1 Dec 2026 10:56:12 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 25101373
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 10:56:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0AEA640211
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 10:56:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GIH44VcCdwa6 for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 10:56:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org C69C540024
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::432"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::432; helo=mail-wr1-x432.google.com;
 envelope-from=leo.denieul.yoshino@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=r2hxWWoJ
Received: from mail-wr1-x432.google.com (mail-wr1-x432.google.com
 [IPv6:2a00:1450:4864:20::432])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C69C540024
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 10:56:09 +0000 (UTC)
Received: by mail-wr1-x432.google.com with SMTP id
 ffacd0b85a97d-4a68190a2a7so9820387f8f.1
 for <buildroot@buildroot.org>; Tue, 01 Dec 2026 02:56:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796122568; x=1796727368; darn=buildroot.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=F39HCNBAFbAj1kYBha1TyJcge5s84BIjLPskzypvXMg=;
 b=r2hxWWoJi58+9RSriubbxi/qexi4nR3ULfnaKnRfyIo4Upew0Tpuu1viDI6ETQAB72
 Gjek11kM9IWHjgyaSL3wuXWUo15yDbrmf5A0YEdfg4mjx2ulo2qT8q3lF2Un3EwYI8IR
 2FhdxCMmb1AoQYLEpTd6RWocMXJaDVIXudUNoIYB+TgVkHhH4nk1wVdQGwHJAy6YXmuZ
 LN0scbIZvOtWVF3gXgmNf7opQDk63CC5CKdwBaM23+zzw28nzN0D8b1KJHsiCQsL0XBK
 vqvj9lxCIuw5TnWBuBkffSaeRAxFnhQS9wnOJLw2vZBQd9bMhBhMplLqFJFeMRQhjiTv
 Jjlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796122568; x=1796727368;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=F39HCNBAFbAj1kYBha1TyJcge5s84BIjLPskzypvXMg=;
 b=IChyaCdCUvu53vPHCcujvSQqlb7vHTp2IIRBfBjrNDnXOZ5VQXg+6KbYsLMDzTzO1p
 OyHqLPhPIYz9w6aagDEMS0Rlz/CJgbmSrd+pBT5OejuVDw+9MIOUnQTVxBmix3rRoXwo
 1Lcp77ezHNOTf+C9rif3HRgby5WHxbGUp9x8kMkqDbtimWhfIsuoTX2Uky4QSAV0mI0F
 703+2N6OQZx5OGoc/ymbqy64FSGJ69BrPpRlf2AMXnJ/6/AgMAkC6Z7ZMnLj4DT3WGCo
 2tpwofRFYkf/ANEJHfiiounFndB1PMGBhes2hEYaQFAQl5Ky+KjMuGNH8RBQ8NLc6YgR
 jW4Q==
X-Gm-Message-State: APuU4Z95F4cPiYGPRsdNSdJRybM1WfvRwpe/hRF/KYiE4R+eCq/4SCyQ
 O1ugBptsgMnDQEawpya9YFxvJCHhQRjlgzi3zcsq6vdq7NwnstHmP/Z79jXoBTh5
X-Gm-Gg: AZFdTZfsEsiFWA8i/UB5iE4xkYq4s0rGs7DMQgCVXqJsVXWJ/c5p/7tcx/gACdXsnsh
 jXPNiVOC5NH23JcTO/I+u9kKG7MKb/LrR5HcMFSL+q1eXWAOKXbYdf9MCOycIGlJVbbKmgtcqv4
 6lLcpsmRdgrOHrInlMMtYWnnIwlKgrhzgxC0KXm+5xFoagX+HM8YmIn9+yqEv01bk0oKsjSlW9+
 m29LPX+lWhKjXV/D37A4gRjoAfV2Pp+t5EV1oYsTxEtqbJ5ADymIUZhq9LSGH1k22jZ4bjL+RQU
 //4oZZ3AaE8M9br6dKk7uJm6+A0N2vVRZLrrtK9jMs7t39Tr/qIMzAPhae/cH+McxW43IFr2KTi
 UqsnpVdpPP6if6RrlRnxsb0ZtLlDJSYBaVE4P//sT6yVx+zDszP5hnin6ZBwv0EpsGTiJ96Ldlx
 SHb5Iiuls6WyJZDytiTy0Qet+wcfQV7Da7GD8Ov2jYmttKABsGfKhWU6wRX91lEqZIif+5k3p42
 YAQ+fdvAGCuVc3aELMjQU3IaHCbBeEt8OZKz7nYXXqFC605ATlTMJYS055MmVKPuVH1HngrOJMd
 QUpXGZ0lC0IPOl2RtAxavTnTVraFn1AkvAxBfVmjrUSW7anEESqimuT29h003PjW/wukwrHhuwm
 VcvFEquyVkI6jFZeuCrInAzAAdh0nO7KFAWEBT4AiRA==
X-Received: by 2002:a05:6000:470e:b0:4aa:323a:d7b7 with SMTP id
 ffacd0b85a97d-4abb16e310bmr69176300f8f.23.1796122567369; 
 Tue, 01 Dec 2026 02:56:07 -0800 (PST)
Received: from leo-ThinkPad-P16s-Gen-4-AMD (free-mobile.vlq16.iliad.fr.
 [213.36.7.11]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6a68048esm73718390f8f.29.2026.12.01.02.56.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 02:56:07 -0800 (PST)
Date: Tue, 1 Dec 2026 11:56:05 +0100
From: Leo Denieul <leo.denieul.yoshino@gmail.com>
To: buildroot@buildroot.org
Cc: Dick Olsson <hi@senzilla.io>, Sergey Matyukevich <geomatsi@gmail.com>,
 Vincent Jardin <vjardin@free.fr>
Message-ID: <89d17f8f84212ec996691581ffbca46e583621dd.1796121869.git.leo.denieul.yoshino@gmail.com>
References: <cover.1796121869.git.leo.denieul.yoshino@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <cover.1796121869.git.leo.denieul.yoshino@gmail.com>
Subject: [Buildroot] [PATCH v2 1/2] boot/arm-trusted-firmware: add NXP
 Layerscape secure boot support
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UPPERCASE_50_75 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add options to build signed boot images for NXP Layerscape SoCs with
the NXP Code Signing Tool (host-qoriq-cst), as done by NXP flexbuild:
the PBI and BL2 get a CSF header signed with the SRK key, checked by
the BootROM against the SRKH fuses, and BL31, BL33 and the DDR PHY
firmware get X.509 certificates checked by BL2.

With TF-A versions that build the mbed TLS sources with their own
CFLAGS (e.g. NXP lf-6.12.34-2.1.0, used by
freescale_lx2160ardb_defconfig), mbed TLS 3.6 fails to build:

  mbedtls/include/psa/crypto.h:122:29: error: redundant redeclaration
  of 'psa_key_attributes_init' [-Werror=redundant-decls]

as psa/crypto.h redeclares functions already defined static inline in
psa/crypto_struct.h. Add -Wno-error=redundant-decls when X.509 is
enabled. Recent TF-A versions build mbed TLS through CMake and are not
affected.

Signed-off-by: Leo Denieul <leo.denieul.yoshino@gmail.com>
---

Changes v1 -> v2:
  - add BR2_TARGET_ARM_TRUSTED_FIRMWARE_NXP_SECURE_BOOT_BL2_IMAGE and
    _DDR_FIP_IMAGE, installed automatically instead of relying on
    BR2_TARGET_ARM_TRUSTED_FIRMWARE_IMAGES (suggested by Vincent Jardin)
  - do not install bl2_<boot mode>.pbl in secure boot: TF-A removes it
    once bl2_<boot mode>_sec.pbl is built

 boot/arm-trusted-firmware/Config.in           | 89 +++++++++++++++++++
 .../arm-trusted-firmware.mk                   | 78 +++++++++++++++-
 2 files changed, 166 insertions(+), 1 deletion(-)

diff --git a/boot/arm-trusted-firmware/Config.in b/boot/arm-trusted-firmware/Config.in
index 70fdec5c2a..59a2bb7fd0 100644
--- a/boot/arm-trusted-firmware/Config.in
+++ b/boot/arm-trusted-firmware/Config.in
@@ -300,4 +300,93 @@ config BR2_TARGET_ARM_TRUSTED_FIRMWARE_SSP_LEVEL
 	default "strong"  if BR2_SSP_STRONG
 	default "all"     if BR2_SSP_ALL
 
+config BR2_TARGET_ARM_TRUSTED_FIRMWARE_NXP_SECURE_BOOT
+	bool "NXP Layerscape secure boot"
+	depends on BR2_TARGET_ARM_TRUSTED_FIRMWARE_RCW
+	select BR2_PACKAGE_HOST_QORIQ_CST
+	help
+	  Sign the boot images with the NXP Code Signing Tool
+	  (TRUSTED_BOARD_BOOT=1).
+
+if BR2_TARGET_ARM_TRUSTED_FIRMWARE_NXP_SECURE_BOOT
+
+choice
+	prompt "Signature format"
+	help
+	  Format used to sign the BL31, BL33 and DDR images. BL2 and
+	  the PBI are always signed by CST with the SRK keys, whatever
+	  the format.
+
+config BR2_TARGET_ARM_TRUSTED_FIRMWARE_NXP_SECURE_BOOT_X509
+	bool "X.509"
+	help
+	  Sign BL31, BL33 and DDR images with X.509 certificates
+	  (TF-A NXP_TBBR_USE_X509=1, GENERATE_COT=1, mbed TLS).
+
+endchoice
+
+choice
+	prompt "CST input files"
+
+config BR2_TARGET_ARM_TRUSTED_FIRMWARE_NXP_SECURE_BOOT_CST_INPUT_FROM_KEYS
+	bool "Generate from SRK keys"
+	help
+	  Use the TF-A default input files with the SRK keys below.
+
+config BR2_TARGET_ARM_TRUSTED_FIRMWARE_NXP_SECURE_BOOT_CST_INPUT_CUSTOM
+	bool "Custom input files (advanced)"
+	help
+	  Use your own input files instead of the TF-A defaults.
+
+endchoice
+
+if BR2_TARGET_ARM_TRUSTED_FIRMWARE_NXP_SECURE_BOOT_CST_INPUT_FROM_KEYS
+
+config BR2_TARGET_ARM_TRUSTED_FIRMWARE_NXP_SECURE_BOOT_KEYS_DIR
+	string "SRK keys directory"
+	help
+	  Absolute path to the directory containing the SRK key pair,
+	  srk.pub and srk.pri, as generated by the gen_keys tool of
+	  qoriq-cst. If empty, TF-A generates a new development SRK
+	  key pair in its build directory and images are signed with
+	  them.
+endif
+
+config BR2_TARGET_ARM_TRUSTED_FIRMWARE_NXP_SECURE_BOOT_BL2_IMAGE
+	string "Signed BL2 image"
+	default "bl2_sd_sec.pbl"
+	help
+	  Name of the signed BL2 PBL image built by TF-A,
+	  bl2_<boot mode>_sec.pbl.
+
+config BR2_TARGET_ARM_TRUSTED_FIRMWARE_NXP_SECURE_BOOT_DDR_FIP_IMAGE
+	string "Signed DDR FIP image"
+	default "ddr_fip_sec.bin"
+	depends on BR2_PACKAGE_QORIQ_DDR_PHY_BINARY
+	help
+	  Name of the signed DDR PHY firmware FIP built by TF-A.
+
+if BR2_TARGET_ARM_TRUSTED_FIRMWARE_NXP_SECURE_BOOT_CST_INPUT_CUSTOM
+
+config BR2_TARGET_ARM_TRUSTED_FIRMWARE_NXP_SECURE_BOOT_CST_INPUT_DIR
+	string "Custom CST input files directory"
+	help
+	  Directory with input files named as in TF-A, e.g.
+	  input_pbi_ch3_2, input_bl2_ch3_2 and input_blx_ch3.
+
+endif
+
+if BR2_TARGET_ARM_TRUSTED_FIRMWARE_NXP_SECURE_BOOT_X509
+
+config BR2_TARGET_ARM_TRUSTED_FIRMWARE_NXP_SECURE_BOOT_X509_KEYS_DIR
+	string "X.509 keys directory"
+	help
+	  Directory with rot.pem, trusted_world.pem,
+	  non_trusted_world.pem, bl31.pem, bl33.pem and ddr.pem.
+	  If empty, TF-A generates automatically new keys at each build.
+
+endif
+
+endif
+
 endif
diff --git a/boot/arm-trusted-firmware/arm-trusted-firmware.mk b/boot/arm-trusted-firmware/arm-trusted-firmware.mk
index 2aaa7e3d19..5b0ca83997 100644
--- a/boot/arm-trusted-firmware/arm-trusted-firmware.mk
+++ b/boot/arm-trusted-firmware/arm-trusted-firmware.mk
@@ -219,7 +219,9 @@ define ARM_TRUSTED_FIRMWARE_BUILD_CMDS
 endef
 
 define ARM_TRUSTED_FIRMWARE_INSTALL_IMAGES_CMDS
-	$(foreach f,$(call qstrip,$(BR2_TARGET_ARM_TRUSTED_FIRMWARE_IMAGES)), \
+	$(foreach f,$(filter-out $(ARM_TRUSTED_FIRMWARE_NXP_UNSIGNED_IMAGES), \
+			$(call qstrip,$(BR2_TARGET_ARM_TRUSTED_FIRMWARE_IMAGES))) \
+		$(ARM_TRUSTED_FIRMWARE_NXP_SECURE_IMAGES), \
 		cp -dpf $(ARM_TRUSTED_FIRMWARE_IMG_DIR)/$(f) $(BINARIES_DIR)/
 	)
 	$(ARM_TRUSTED_FIRMWARE_BL31_UBOOT_INSTALL)
@@ -243,4 +245,78 @@ endif
 
 endif
 
+ifeq ($(BR2_TARGET_ARM_TRUSTED_FIRMWARE_NXP_SECURE_BOOT),y)
+ARM_TRUSTED_FIRMWARE_NXP_KEYS_DIR = $(call qstrip,$(BR2_TARGET_ARM_TRUSTED_FIRMWARE_NXP_SECURE_BOOT_KEYS_DIR))
+ARM_TRUSTED_FIRMWARE_DEPENDENCIES += host-qoriq-cst
+ARM_TRUSTED_FIRMWARE_MAKE_OPTS += TRUSTED_BOARD_BOOT=1 CST_DIR=$(HOST_DIR)/bin/cst
+ARM_TRUSTED_FIRMWARE_NXP_SECURE_IMAGES = \
+	$(call qstrip,$(BR2_TARGET_ARM_TRUSTED_FIRMWARE_NXP_SECURE_BOOT_BL2_IMAGE))
+ARM_TRUSTED_FIRMWARE_NXP_UNSIGNED_IMAGES = \
+	$(patsubst %_sec.pbl,%.pbl,$(call qstrip,$(BR2_TARGET_ARM_TRUSTED_FIRMWARE_NXP_SECURE_BOOT_BL2_IMAGE)))
+
+ifeq ($(BR2_PACKAGE_QORIQ_DDR_PHY_BINARY),y)
+ARM_TRUSTED_FIRMWARE_NXP_SECURE_IMAGES += $(call qstrip,$(BR2_TARGET_ARM_TRUSTED_FIRMWARE_NXP_SECURE_BOOT_DDR_FIP_IMAGE))
+ARM_TRUSTED_FIRMWARE_DEPENDENCIES += qoriq-ddr-phy-binary
+ARM_TRUSTED_FIRMWARE_MAKE_OPTS += DDR_PHY_BIN_PATH=$(QORIQ_DDR_PHY_BINARY_DIR)/lx2160a
+define ARM_TRUSTED_FIRMWARE_BUILD_FIP_DDR
+	$(ARM_TRUSTED_FIRMWARE_MAKE_ENV) $(MAKE) -C $(@D) \
+	$(ARM_TRUSTED_FIRMWARE_MAKE_OPTS) fip_ddr
+endef
+ARM_TRUSTED_FIRMWARE_POST_BUILD_HOOKS += ARM_TRUSTED_FIRMWARE_BUILD_FIP_DDR
+endif
+
+ifeq ($(BR2_TARGET_ARM_TRUSTED_FIRMWARE_NXP_SECURE_BOOT_CST_INPUT_FROM_KEYS),y)
+ifneq ($(ARM_TRUSTED_FIRMWARE_NXP_KEYS_DIR),)
+ARM_TRUSTED_FIRMWARE_MAKE_OPTS += \
+	SRK_PRI_KEY=$(ARM_TRUSTED_FIRMWARE_NXP_KEYS_DIR)/srk.pri \
+	SRK_PUB_KEY=$(ARM_TRUSTED_FIRMWARE_NXP_KEYS_DIR)/srk.pub
+endif
+endif
+
+ifeq ($(BR2_TARGET_ARM_TRUSTED_FIRMWARE_NXP_SECURE_BOOT_X509),y)
+ARM_TRUSTED_FIRMWARE_EXTRA_DOWNLOADS += $(MBEDTLS_SITE)/$(MBEDTLS_SOURCE)
+define ARM_TRUSTED_FIRMWARE_EXTRACT_MBEDTLS
+	mkdir -p $(@D)/mbedtls
+	$(call suitable-extractor,$(MBEDTLS_SOURCE)) \
+	$(ARM_TRUSTED_FIRMWARE_DL_DIR)/$(MBEDTLS_SOURCE) | \
+	$(TAR) --strip-components=1 -C $(@D)/mbedtls $(TAR_OPTIONS) -
+endef
+ARM_TRUSTED_FIRMWARE_POST_EXTRACT_HOOKS += ARM_TRUSTED_FIRMWARE_EXTRACT_MBEDTLS
+ARM_TRUSTED_FIRMWARE_MAKE_OPTS += GENERATE_COT=1 NXP_TBBR_USE_X509=1 MBEDTLS_DIR=$(@D)/mbedtls
+
+ARM_TRUSTED_FIRMWARE_NXP_X509_KEYS_DIR = $(call qstrip,$(BR2_TARGET_ARM_TRUSTED_FIRMWARE_NXP_SECURE_BOOT_X509_KEYS_DIR))
+ifneq ($(ARM_TRUSTED_FIRMWARE_NXP_X509_KEYS_DIR),)
+ARM_TRUSTED_FIRMWARE_MAKE_OPTS += \
+	ROT_KEY=$(ARM_TRUSTED_FIRMWARE_NXP_X509_KEYS_DIR)/rot.pem \
+	TRUSTED_WORLD_KEY=$(ARM_TRUSTED_FIRMWARE_NXP_X509_KEYS_DIR)/trusted_world.pem \
+	NON_TRUSTED_WORLD_KEY=$(ARM_TRUSTED_FIRMWARE_NXP_X509_KEYS_DIR)/non_trusted_world.pem \
+	BL31_KEY=$(ARM_TRUSTED_FIRMWARE_NXP_X509_KEYS_DIR)/bl31.pem \
+	BL33_KEY=$(ARM_TRUSTED_FIRMWARE_NXP_X509_KEYS_DIR)/bl33.pem \
+	DDR_KEY=$(ARM_TRUSTED_FIRMWARE_NXP_X509_KEYS_DIR)/ddr.pem
+endif
+
+endif
+
+ifeq ($(BR2_TARGET_ARM_TRUSTED_FIRMWARE_NXP_SECURE_BOOT_CST_INPUT_CUSTOM),y)
+ARM_TRUSTED_FIRMWARE_NXP_CST_INPUT_DIR = $(call qstrip,$(BR2_TARGET_ARM_TRUSTED_FIRMWARE_NXP_SECURE_BOOT_CST_INPUT_DIR))
+ifeq ($(BR_BUILDING),y)
+ifeq ($(ARM_TRUSTED_FIRMWARE_NXP_CST_INPUT_DIR),)
+$(error No CST input files directory set, check BR2_TARGET_ARM_TRUSTED_FIRMWARE_NXP_SECURE_BOOT_CST_INPUT_DIR)
+endif
+endif
+ARM_TRUSTED_FIRMWARE_MAKE_OPTS += BL2_INPUT_FILE=$(ARM_TRUSTED_FIRMWARE_NXP_CST_INPUT_DIR)/input_bl2_ch3_2 \
+	PBI_INPUT_FILE=$(ARM_TRUSTED_FIRMWARE_NXP_CST_INPUT_DIR)/input_pbi_ch3_2 \
+	BL31_INPUT_FILE=$(ARM_TRUSTED_FIRMWARE_NXP_CST_INPUT_DIR)/input_blx_ch3 \
+	BL33_INPUT_FILE=$(ARM_TRUSTED_FIRMWARE_NXP_CST_INPUT_DIR)/input_blx_ch3 \
+	DDR_INPUT_FILE=$(ARM_TRUSTED_FIRMWARE_NXP_CST_INPUT_DIR)/input_blx_ch3
+endif
+
+ifeq ($(BR_BUILDING),y)
+ifeq ($(call qstrip,$(BR2_TARGET_ARM_TRUSTED_FIRMWARE_NXP_SECURE_BOOT_BL2_IMAGE)),)
+$(error No signed BL2 image specified. Please check BR2_TARGET_ARM_TRUSTED_FIRMWARE_NXP_SECURE_BOOT_BL2_IMAGE)
+endif
+endif
+
+endif
+
 $(eval $(generic-package))
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
