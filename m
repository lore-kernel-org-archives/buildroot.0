Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5F50606A31A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 10:43:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Vfydy8v3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FbX/Ndrz
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C269F40435;
	Thu, 10 Dec 2026 10:43:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wg5PZOvpX8OQ; Thu, 10 Dec 2026 10:43:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B0BDA40467
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796899397;
	b=FwJcD1CkqWMlynbc/M7ufb8owZ5vK/2rDtGiafiLDutJxF1mX45dFbv9P0hOETZw7lHv
	 0ehP5Hftk4i61sAM0j1rjL5PNiryb1YvoSWulNW7vUZukuMfLAa2/ZeZb6Fwb9NcH9+85
	 zTHjpBBQSsv9/JtLQteyVKIloBTu1oWLuUzwTW6POlmENdek4/H8FH29Q/HyMKS1/qEFu
	 dTWLYSGWZT2jOVPZyDqpmvERynVuv5nDbXAKxeBhyst/a4md1R9fOVIntll2sVjdCeAwT
	 bJXlrcB2cI/9h/89lk8RQBTA2WnA97Q03vMspxBE+kojCsgM+hnFVkgb+76pEojbjDg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796899397;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Message-ID:References:
	 MIME-Version:Content-Disposition:In-Reply-To:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=BNwf5cX9oEN2ZqQpHjHgMXoMZiL00jM9NS2MnKksaII=;
	b=bWOKq+nRNGGf69TVV+0sDEOEfLpIDb7ZvJbKOwChBhIEHqzR36u5dZUNEnkm58Gn6Crp
	 2kEhBIeAB6Sh57w4fhMuL2NHcy/My7DbibucYMlNQFsNu1HqAsY0SeUSTJJg8ONlQNRHD
	 oXFX5AXDoDNVF5iUG77pj0Y0iUmRMuPAi02Jgk7n/fXOnLHK40yxLlgLcFgSj2E36/7v5
	 osjSu1SONttT1qQql8MDBYTHQ0nMJhWIHdjSzXGdDAWoS5erfhXNL0sELzf/Utspz23/V
	 tBqASIGHXNNfQwbGWCXr/7VXDDGCYk/zIvtDYsbxsEfJoJkUGQJad3HX4gUALL5GOYw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796899397;
	bh=BNwf5cX9oEN2ZqQpHjHgMXoMZiL00jM9NS2MnKksaII=;
	h=Date:From:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Vfydy8v3TUTkPaGxMGjnXeolQpIGLBenns/co7EvvoA//ZEPNXWf3CghAJ2fRl/bU
	 +hZShxkBlmxXoLyTEtRUq03KODiP5vVbLIQmlaBIMurCBu5eOJLiUX2xhWqvEJfx1T
	 EbA/ZkowLRzrSdDKHEm+PViamSPi0wQLU5wA0JRgxlc/Ztz4zJrjEypJ32FB468R8c
	 vTfhfMwxIeTHIl4IQmFUksNQg9U/8qG83nIBkXjl99d3a4Y0wF9lXfiYfp+nEZhbFb
	 X6Ynvouh3ykIeV/4KD4C6NLFlnQK3/rvFDgb+SgGzTLqhidMr8nJZjP2NaBnxPV+4H
	 nkyPGXN3QVDwg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B0BDA40467;
	Thu, 10 Dec 2026 10:43:17 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id A9129111
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 10:43:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9AF1E40607
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 10:43:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id r5xXZpCL-yas for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 10:43:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org A6EDB40071
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::330"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::330; helo=mail-wm1-x330.google.com;
 envelope-from=leo.denieul.yoshino@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=FbX/Ndrz
Received: from mail-wm1-x330.google.com (mail-wm1-x330.google.com
 [IPv6:2a00:1450:4864:20::330])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A6EDB40071
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 10:43:15 +0000 (UTC)
Received: by mail-wm1-x330.google.com with SMTP id
 5b1f17b1804b1-4bc1cb35093so3312505e9.0
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 02:43:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796899393; x=1797504193; darn=buildroot.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=oWxRGxC4U6XZVzS/YApmLa9L0rGlgI+NSmIXUGjwJks=;
 b=FbX/NdrzPf6z6/B+0hhMs0uFL6iYAQAHAGBEMRCoyfrf3zqSMaeasHnYefzzSUYAb2
 tp8h10MyNs6tf9yS417cUWAjlCdSLW5I0F75+QWchEAGGhTZmuQKvjGwwHUl3qE6cMor
 y7OzNNZnZfQM1G2GjmWx4Oi829HfrJ99+6igNmzuZ2Apl7tZV/El+ihfc4287YJRpAz0
 Hwp7qNpy0L+mvTLK+2+BokeyTSVdrlYFRPHcFnypoUdwbXKeWFUwVCYcWQwzVZnZj2TD
 krMxDS/atgMwJudniSGti9ALMPhyz7q4U9720rUxlSSkK3FlG0Ibge3ChzBHLI5jbSeG
 fbEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796899393; x=1797504193;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=oWxRGxC4U6XZVzS/YApmLa9L0rGlgI+NSmIXUGjwJks=;
 b=ydkREczrxjZSWr0CWIMdCo1UjcQF1Ps7V8IOBYg2fLnohX/+QODBy2Nf0OrBeS1gq3
 nfnup6fLQyOGnWSB4yFjam/V4NKipJqSL0XOyYhUZlWUc38WpdywjlWhmdETDiaYepdh
 q+65ZX35tiCqlA2/q8FYJVysp7EkS8WVNpTJKecqZaClOjTyh+SiTHKegW9XHNmIaZFx
 1zjVMP9ElxQkOyXXaqEcromwjRWicKwDk8CHsNYSNYpr+9d2BZEoRaWSHmkvmUK3hZLH
 AfH6g70fM7UQwQIvCXXCBxLIssKMlZRiP9s0K14Rp2914qnehWusV6PlAYKclSoqfKEN
 XoQA==
X-Gm-Message-State: APuU4Z9C6gOUzHb8pqlXI26Jj3ASopDAmarVpzFpIR55Nu69uXxfAPsW
 BTyc/jxx4Fe8ivrzRjJ4ZXBRhnW3lLdY7mNq/xVKqbreYo6mwOVwcrFDRwAlkBbD
X-Gm-Gg: AZFdTZfwXmVpXz0sl5bnWhIstlB7wD2kAzWE3w0kJmeb3s0J6BYO1lk5E8wAGHEuemL
 Qc1OxkfG7JwAakAb6l4LqwHBkA3+1ujmPi1NNzNnRS2QOrnCPsn1/uyTLmrXKCyKDXdJ4NIxzHd
 /DRTNH90thcntAhflie2CkuWzLyA5Rk0GVWX6m3tYfvwp1uNtslhurCg23zh46kdqIg6OzkRvYN
 gCqJ8HLYgqe+AGd1IvZALXLTLmysTSI5Ne3BG+1mjloIP7R4BQ7bDQVJ3hd15lU+OiSOPTl8P1N
 1xRFRspHG7YGvLU+kZjLTCOTKFEarPWkbs4eGG9x8CdKGfelRyB/msLREXcxLe5hCVKIhe8pZ2s
 Mj1R7yxmJi2uksbX+3g8TPVscfeOStkK7Q5HzPl0LVg/SFUUPXDNAeH7X6hDcBnUhKpsAtsOolE
 h04Yz2sEy7Qn6LyU0dO3uhyDN4TrDJIu6ds1INMuwaEYeo+/XmCT1PzxHJutL3dkFtknDzym4E/
 m/9/A6yaBtWsOgweOuO/cILlMkoRSJmINqOCmfs3seg/ZosdcDA7vopwvkjbZoK8qvXFUdh7Hdd
 oDBF9czqKXFx69+u45ijZZCuQTzl3sUG1reDaCv9dgw5ab9yjf4YnfQEwgMJp/ESxNqIcdBxvW/
 +iHZgF/ZDpaFUIllZwumGY5rKcx3y+c/bmMz3nUdnMqs=
X-Received: by 2002:a05:600c:8010:b0:4bc:1dce:fa57 with SMTP id
 5b1f17b1804b1-4bc1dcefbe8mr23623405e9.35.1796899393260; 
 Thu, 10 Dec 2026 02:43:13 -0800 (PST)
Received: from leo-ThinkPad-P16s-Gen-4-AMD (free-mobile.vlq16.iliad.fr.
 [213.36.7.11]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc1a975066sm49037855e9.1.2026.12.10.02.43.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 02:43:13 -0800 (PST)
Date: Thu, 10 Dec 2026 11:43:11 +0100
From: Leo Denieul <leo.denieul.yoshino@gmail.com>
To: buildroot@buildroot.org
Cc: Dick Olsson <hi@senzilla.io>, Sergey Matyukevich <geomatsi@gmail.com>,
 Vincent Jardin <vjardin@free.fr>
Message-ID: <35c4163ed375fe8b8242c2540d30de92288b3873.1796899283.git.leo.denieul.yoshino@gmail.com>
References: <cover.1796899283.git.leo.denieul.yoshino@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <cover.1796899283.git.leo.denieul.yoshino@gmail.com>
Subject: [Buildroot] [PATCH 1/2] boot/arm-trusted-firmware: add NXP
 Layerscape fuse provisioning support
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

NXP Layerscape TF-A can program the SFP fuses (OTPMK, SRKH, OEM UID,
debug values...) from BL2, with a fuse FIP built with FUSE_PROG=1. The
fuse FIP embeds a fuse script generated by the CST gen_fusescr tool
from an input_fuse_file.

Add an option to build it: a pre-build hook runs gen_fusescr
(host-qoriq-cst) on the given input_fuse_file, the fip_fuse target is
built, and fuse_fip.bin is installed to the images directory. The
fuse script name is set by Buildroot, so OUTPUT_FUSE_FILENAME in the
input file is ignored.

Without the POVDD option, BL2 is built without POVDD_ENABLE and only
writes the SFP mirror registers, so no fuse is programmed. This allows
a dry run before the real programming.

Signed-off-by: Leo Denieul <leo.denieul.yoshino@gmail.com>
---
 boot/arm-trusted-firmware/Config.in           | 29 +++++++++++++++++++
 .../arm-trusted-firmware.mk                   | 23 ++++++++++++++-
 2 files changed, 51 insertions(+), 1 deletion(-)

diff --git a/boot/arm-trusted-firmware/Config.in b/boot/arm-trusted-firmware/Config.in
index 70fdec5c2a..5516237986 100644
--- a/boot/arm-trusted-firmware/Config.in
+++ b/boot/arm-trusted-firmware/Config.in
@@ -300,4 +300,33 @@ config BR2_TARGET_ARM_TRUSTED_FIRMWARE_SSP_LEVEL
 	default "strong"  if BR2_SSP_STRONG
 	default "all"     if BR2_SSP_ALL
 
+config BR2_TARGET_ARM_TRUSTED_FIRMWARE_NXP_FUSE_PROVISIONING_BOOT
+	bool "NXP Layerscape fuse provisioning boot"
+	depends on BR2_TARGET_ARM_TRUSTED_FIRMWARE_RCW
+	select BR2_PACKAGE_HOST_QORIQ_CST
+	help
+	  Boot program in order to fuse the needed keys
+	  for the secure boot.
+
+if BR2_TARGET_ARM_TRUSTED_FIRMWARE_NXP_FUSE_PROVISIONING_BOOT
+
+config BR2_TARGET_ARM_TRUSTED_FIRMWARE_NXP_FUSE_PROV_INPUT_FILE
+	string "CST input_fuse_file"
+	help
+	  Path to the input_fuse_file given to the CST gen_fusescr
+	  tool. Fields left empty are not programmed, except
+	  OTPMK_FLAGS: empty means 0000 and BL2 programs the minimal
+	  OTPMK. Use OTPMK_FLAGS=1000 to leave the OTPMK untouched.
+	  On a little endian SFP (LX2160A), the SRKH words printed by
+	  CST must be byte swapped.
+
+config BR2_TARGET_ARM_TRUSTED_FIRMWARE_NXP_FUSE_PROV_POVDD
+	bool "Program the fuses (POVDD enabled)"
+	help
+	  Build BL2 with POVDD_ENABLE=yes. Without this option, BL2
+	  only writes the SFP mirror registers (dry run) and no fuse
+	  is programmed.
+
+endif
+
 endif
diff --git a/boot/arm-trusted-firmware/arm-trusted-firmware.mk b/boot/arm-trusted-firmware/arm-trusted-firmware.mk
index 2aaa7e3d19..1a44c3791b 100644
--- a/boot/arm-trusted-firmware/arm-trusted-firmware.mk
+++ b/boot/arm-trusted-firmware/arm-trusted-firmware.mk
@@ -219,7 +219,8 @@ define ARM_TRUSTED_FIRMWARE_BUILD_CMDS
 endef
 
 define ARM_TRUSTED_FIRMWARE_INSTALL_IMAGES_CMDS
-	$(foreach f,$(call qstrip,$(BR2_TARGET_ARM_TRUSTED_FIRMWARE_IMAGES)), \
+	$(foreach f,$(call qstrip,$(BR2_TARGET_ARM_TRUSTED_FIRMWARE_IMAGES)) \
+		$(ARM_TRUSTED_FIRMWARE_NXP_FUSE_IMAGES), \
 		cp -dpf $(ARM_TRUSTED_FIRMWARE_IMG_DIR)/$(f) $(BINARIES_DIR)/
 	)
 	$(ARM_TRUSTED_FIRMWARE_BL31_UBOOT_INSTALL)
@@ -243,4 +244,24 @@ endif
 
 endif
 
+ifeq ($(BR2_TARGET_ARM_TRUSTED_FIRMWARE_NXP_FUSE_PROVISIONING_BOOT),y)
+ARM_TRUSTED_FIRMWARE_NXP_FUSE_INPUT_FILE = $(call qstrip,$(BR2_TARGET_ARM_TRUSTED_FIRMWARE_NXP_FUSE_PROV_INPUT_FILE))
+ARM_TRUSTED_FIRMWARE_DEPENDENCIES += host-qoriq-cst
+
+define ARM_TRUSTED_FIRMWARE_NXP_GEN_FUSE_SCR
+	sed -e '/^OUTPUT_FUSE_FILENAME=/d' -e '$$a\' $(ARM_TRUSTED_FIRMWARE_NXP_FUSE_INPUT_FILE) > $(@D)/input_fuse_file
+	echo "OUTPUT_FUSE_FILENAME=fuse_scr.bin" >> $(@D)/input_fuse_file
+	cd $(@D) && $(HOST_DIR)/bin/cst/gen_fusescr input_fuse_file
+endef
+ARM_TRUSTED_FIRMWARE_PRE_BUILD_HOOKS += ARM_TRUSTED_FIRMWARE_NXP_GEN_FUSE_SCR
+ARM_TRUSTED_FIRMWARE_MAKE_OPTS += FUSE_PROG=1 LOG_LEVEL=40 FUSE_PROV_FILE=$(@D)/fuse_scr.bin
+ARM_TRUSTED_FIRMWARE_MAKE_TARGETS += fip_fuse
+ARM_TRUSTED_FIRMWARE_NXP_FUSE_IMAGES = fuse_fip.bin
+
+ifeq ($(BR2_TARGET_ARM_TRUSTED_FIRMWARE_NXP_FUSE_PROV_POVDD),y)
+ARM_TRUSTED_FIRMWARE_MAKE_OPTS += POVDD_ENABLE=yes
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
