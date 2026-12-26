Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E225606A32E
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 10:10:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=BIwJWvIN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XbLbNWAK
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2D3736062C;
	Sat, 26 Dec 2026 10:10:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mL2iRlQEjPQl; Sat, 26 Dec 2026 10:10:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 3C01160616
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798279836;
	b=d9zPjotnj0SwJq1Il/SJ/2mGq+TEIMO1+0CY2IbRR1It9BspXIgVH2hLJQ4FlLt5w4+8
	 Z5fXU2R/TkZQg1nbZzXXhSEMnRGiBQM51zOZxyxBu7YWmdhQfbsEKU820y1SLLkTxOnOO
	 fshX+l0i5RWmIKQ3dpgfxtYkX2EeCnxxT1ESsOnmX7CrW8VMVFyM5gzAEcsfPek3Y/o/2
	 /siHJOnN6YUz3ZV99D1kgjrTN839e/UDWgOskwTP1WfQwEQMpXLJk/1P4O5p+v5LcX5PH
	 NFffq/nXL5Y6NTwOD7QRNCD8tL2RZnkpD+L30mML6fI6pAgUFBAWkZrqxB8D+fZmhTg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798279836;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=+va/ZOwzBUnxKshtsQ8/H+P5pSJX6CcegJgYFrNrS/0=;
	b=Tki/CjPvdNEusXqxjqgG9LF5EaEtMawMk4mFSk2FlzqmhOBOMuEamt2+jbctj1Cc3ZOn
	 NUTAzsvtnY3Bbi+hQmgCfYZ2ylOuPFE2OLdtPTv/jqh9Ex5ujpfKrEBh9RKStN1pFyh5+
	 ZQFuwGinbbyFm0DM8PKwDzCBijrHnddcqncNHB0beMLdFU+7I61Ih+lChPt2BMuaJoueS
	 tsUASjf0QMxtkN37zgM5uIWW3I+iZHhmmBJXnhg7Wondt2BxosCrGhyTXaMc+vTMxW6l3
	 kKAAjwS6X93+BammyqtywG45KklejGcmsUqcQHJGVr7uEFOvwmud1wMyswtGQkcKerw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798279836;
	bh=+va/ZOwzBUnxKshtsQ8/H+P5pSJX6CcegJgYFrNrS/0=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BIwJWvINdDJpuN/ACSvVwc95hcJ3atQyEdVeSGu68Wscdz6mF8n4o4cl3TJ1srG6U
	 3Vk06jaxpie0uUszi/eH/1kBwP+qjkJlth5Zjbm9NDiK6IjAjE20+WD51aauiuQsY2
	 KaAdauKjpDwc+QSPZDWygaBkGSicDgyBCgGcZ6zmEK2CGWHImO5L8Uxy7NvWAr5Wo3
	 Y16mhDARD51JFonqPJC4Ixk7T0ZzYlOthn2emZEF73v3dJUcbg0yRKAebYAPevEWTV
	 FVjNbbS+LJfKBlN8fZrCY8Tm8ue7Tlu++4gRYhy0YNczILHlERlezYIpdvCoSIUd6s
	 QFsYM2YUeM2Xw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3C01160616;
	Sat, 26 Dec 2026 10:10:36 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1152F2F5
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 10:10:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 031424064E
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 10:10:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lXS3bLP883Hm for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 10:10:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 84FC94063A
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::331"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::331; helo=mail-wm1-x331.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=XbLbNWAK
Received: from mail-wm1-x331.google.com (mail-wm1-x331.google.com
 [IPv6:2a00:1450:4864:20::331])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 84FC94063A
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 10:10:32 +0000 (UTC)
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-4bdb779be7fso27157165e9.1
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 02:10:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798279831; x=1798884631; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IvqEG2qaxnD62Hdrp1Ro7J7Xqj0BuGdNRwhF/auhDYA=;
 b=XbLbNWAK5jr8z9/U9jg7kxbPI2EbOjPpINzcNO8ahOwpM4w9POd27GBh+KZnS1Z2sK
 aT4hnCklDsTMm2eBubZiIbGSedyXhw5tSjUby56HgtWe+dPFkyMlHL+7eskxp0056Ujj
 Tepc14qjq4L9yFZtxIOnuaP4ag2hgVUF6O/Uc3XdQylewdPoO4+iGfAT6j/RFCNelr8L
 GfJI6RStHjo2f+4a3R+9gx8qrQwiqQ/WuF26km7B9fIyvTB+WYEPNeakKwq7LFrc7n52
 Gea/KjIp6onBKBPA9dN2M4LbMDeC1p3pu4Ix0pRUFqQvGP6yf7p3XQvULVpb11KF2L2d
 fXaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798279831; x=1798884631;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=IvqEG2qaxnD62Hdrp1Ro7J7Xqj0BuGdNRwhF/auhDYA=;
 b=awk0xR7EUXChcY1UDU6SfPVp8mdvkUY5CoHSOb/QtO8Yji53JTcZ5uRxrxyRKI3KM3
 TIq1Y5TTVZXzihcMssqNSkGGuqu1H618cMVCH9DXBx/vIvx7NghxwY6ZnSlUeyoImWyu
 YQujaOkT39sudXIZh29zVmDfNScCTFXId0dLIAN1QHK2dKzR/Z/Zad9uBD47mrpDTonG
 AlzsRmiY5O8+a6tkl66y0UkNUjed9lDB2UU09Uwpi43WiM6CWiNGgx2hV44x82YaBpg2
 2FJ8dB7rQM2yPT6fJa3bsBmGdqYI/p88ppdTo9NS12GWODKpWN8p1P4qXdw7iGNfkUAP
 Bckw==
X-Gm-Message-State: AB4q+uFHpwjnYaDQnAZd83f5U7Ro5sHW8BdR6H4btlqGwnswbU8m1Hzm
 iN3JlJ7f+levftK2Jf2ICTY/7gbLu+qehoafsfZH90eUNHGui3K6nmwEGNJ9JD4S
X-Gm-Gg: AZFdTZeMR+rMmzhMMl9AR2TGYXdNAd3KUdODEWQ4bd/Y5kJL9+rrgHdJZBE/Grl5czk
 d/wf/kaPvFythVB9mEUpDlBWcWuVyyPaHJDkHW1jN1PLkTFjH/aYGOgixu0s6kal6X0Ykdwrq1B
 5hthiZdNbHH8WsRMAKHLSkFmivQTUtKAIXT3ksl1gLsLO5UUquuAi25OAXyjGzLAM9BXfbB0kc2
 ZZXEMN2bsj7DNusxGcNTf/IiP6L8tWJXNYYNowv/qEGDsIAdzJo9+HIzuBnjdcyZpEqrKAvr3Qu
 gdIl9w0oCKfsk2vVgMhAYJqNod4WXAOtrobSjBXZ7vBVtJwxWlkuh/BHrkxneI9gOMJMeYV8WKV
 yxtiU0XWEvy/pALMD9sUHNuJA1bNJmwn+xsm4U134gKldRmSpoWQ0RBIlgd24CC817J2PdhgYzs
 +/3C9TwZwxNlN3wkUQHU2abWKxNYZA71kiNIameu6o4RQIpfLsreDVRgO1JhgYBSoqocbM5vFQT
 W3hqylLyt4gU8vzWnCI3Hws1Zt9vFl3Sd38n85WYw/o1cVZgBrRN6ofNOfIEJ3z2JqcA/xrlGCo
 /CX1Z4z6YZEwnzgqUyuOvocpUqL2nrR10nmaxIpHbldn5HEK5M6TwB/LNM5yms2rLma5z3R/MFj
 4D3CY+GkWGCq5yQOlwQ==
X-Received: by 2002:a05:600d:82c4:b0:4b7:6a8b:9df2 with SMTP id
 5b1f17b1804b1-4bdcf8d7c60mr225108795e9.25.1798279830991; 
 Sat, 26 Dec 2026 02:10:30 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2f95dcsm567052935e9.7.2026.12.26.02.10.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 02:10:29 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Cc: Kilian Zinnecker <kilian.zinnecker@mail.de>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Date: Sat, 26 Dec 2026 11:10:25 +0100
Message-ID: <20261226101027.1806209-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207181225.199487-1-angelo.compagnucci@gmail.com>
References: <20261207181225.199487-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 1/3] package/rockchip-rkbin: add a USB loader
 option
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Flashing the storage of a Rockchip board in USB download (maskrom)
mode requires a USB loader, made of the DDR initialization and USB
plug binaries from rkbin.

Add an option to pack such a USB loader with rkdeveloptool, which it
selects, from a boot merger configuration file of rkbin (e.g.
RKBOOT/RV1106MINIALL.ini), and copy it to the images directory, to be
used with rkdeveloptool.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes v1 -> v2:
  - run rkdeveloptool pack directly in $(@D) [Thomas Petazzoni]
  - reword the comment about config.ini [Thomas Petazzoni]

Depends on "package/rockchip-rkdeveloptool: new host package":
https://patchwork.buildroot.org/project/buildroot/patch/20261208-rock-pi-4b-v5-1-d7b535efcf14@gmail.com/

 package/rockchip-rkbin/Config.in         | 20 ++++++++++++++++++++
 package/rockchip-rkbin/rockchip-rkbin.mk | 22 ++++++++++++++++++++++
 2 files changed, 42 insertions(+)

diff --git a/package/rockchip-rkbin/Config.in b/package/rockchip-rkbin/Config.in
index 6c66acb7e6..58342782e3 100644
--- a/package/rockchip-rkbin/Config.in
+++ b/package/rockchip-rkbin/Config.in
@@ -24,4 +24,24 @@ config BR2_PACKAGE_ROCKCHIP_RKBIN_TEE_FILENAME
 	  Path to the TEE file inside the rkbin repository. The
 	  specified file will be copied and used by U-Boot as TEE.
 
+config BR2_PACKAGE_ROCKCHIP_RKBIN_USB_LOADER
+	bool "Rockchip USB loader"
+	depends on BR2_HOST_GCC_AT_LEAST_4_9 # host-rockchip-rkdeveloptool
+	select BR2_PACKAGE_HOST_ROCKCHIP_RKDEVELOPTOOL
+	help
+	  Pack a USB loader with rkdeveloptool and copy it to the
+	  images directory, to be used with rkdeveloptool in USB
+	  download (maskrom) mode.
+
+config BR2_PACKAGE_ROCKCHIP_RKBIN_USB_LOADER_INI
+	string "Rockchip rkbin USB loader configuration file path"
+	depends on BR2_PACKAGE_ROCKCHIP_RKBIN_USB_LOADER
+	help
+	  Path to the boot merger configuration file inside the rkbin
+	  repository describing the USB loader, e.g.
+	  RKBOOT/RV1106MINIALL.ini.
+
+comment "Rockchip USB loader needs a toolchain w/ host gcc >= 4.9"
+	depends on !BR2_HOST_GCC_AT_LEAST_4_9
+
 endif # BR2_PACKAGE_ROCKCHIP_RKBIN
diff --git a/package/rockchip-rkbin/rockchip-rkbin.mk b/package/rockchip-rkbin/rockchip-rkbin.mk
index 7d1459128e..bf049559e1 100644
--- a/package/rockchip-rkbin/rockchip-rkbin.mk
+++ b/package/rockchip-rkbin/rockchip-rkbin.mk
@@ -16,6 +16,27 @@ ROCKCHIP_RKBIN_INSTALL_TARGET = NO
 ROCKCHIP_RKBIN_BL31_FILENAME = $(call qstrip,$(BR2_PACKAGE_ROCKCHIP_RKBIN_BL31_FILENAME))
 ROCKCHIP_RKBIN_TPL_FILENAME = $(call qstrip,$(BR2_PACKAGE_ROCKCHIP_RKBIN_TPL_FILENAME))
 ROCKCHIP_RKBIN_TEE_FILENAME = $(call qstrip,$(BR2_PACKAGE_ROCKCHIP_RKBIN_TEE_FILENAME))
+ROCKCHIP_RKBIN_USB_LOADER_INI = $(call qstrip,$(BR2_PACKAGE_ROCKCHIP_RKBIN_USB_LOADER_INI))
+
+ifeq ($(BR2_PACKAGE_ROCKCHIP_RKBIN_USB_LOADER),y)
+ifeq ($(BR_BUILDING),y)
+ifeq ($(ROCKCHIP_RKBIN_USB_LOADER_INI),)
+$(error No USB loader configuration file, check BR2_PACKAGE_ROCKCHIP_RKBIN_USB_LOADER_INI)
+endif
+endif
+
+ROCKCHIP_RKBIN_DEPENDENCIES += host-rockchip-rkdeveloptool
+
+# rkdeveloptool pack reads config.ini in the current directory
+define ROCKCHIP_RKBIN_BUILD_CMDS
+	cp $(@D)/$(ROCKCHIP_RKBIN_USB_LOADER_INI) $(@D)/config.ini
+	cd $(@D) && $(HOST_DIR)/bin/rkdeveloptool pack
+endef
+
+define ROCKCHIP_RKBIN_INSTALL_USB_LOADER
+	$(INSTALL) -m 0644 -t $(BINARIES_DIR) $(@D)/*.bin
+endef
+endif
 
 define ROCKCHIP_RKBIN_INSTALL_IMAGES_CMDS
 	$(foreach f, \
@@ -25,6 +46,7 @@ define ROCKCHIP_RKBIN_INSTALL_IMAGES_CMDS
 		, \
 		$(INSTALL) -D -m 0644 -t $(BINARIES_DIR) $(@D)/$(f)
 	)
+	$(ROCKCHIP_RKBIN_INSTALL_USB_LOADER)
 endef
 
 $(eval $(generic-package))
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
