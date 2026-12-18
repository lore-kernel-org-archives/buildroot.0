Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45FC0606A32D
	for <buildroot@archiver.kernel.org>; Fri, 18 Dec 2026 11:10:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Ks2cQX8B;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pUtrL2gB
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1C04B6071C;
	Fri, 18 Dec 2026 11:10:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id z8bM0XIKqA1F; Fri, 18 Dec 2026 11:10:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 31291608B9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797592252;
	b=aRVFgR3kSpR+juvXy2akmXjBPn0AEX486tSjEdw9RDJqiIkM2fz3k3l4lg3qdJhhdQwr
	 lV7t+Ee15JRWDkw0TjGUTcfw3zg7QB17niL1rgK/u5ucTkK6t1ynpW7g/7ZCxKYIWyrzm
	 HZv7s2bFm/ELLazgLpSrTDb6MlmUxWGblEUm3/DFi1qZJB4MliicLIakG7lUJSd2H6jT0
	 sDocFagaGecClRRB+QQ/A1qkx6i/RjX41bfpnpKNcFbBORyVV5M/lCp3iNEJWA8DUQ/i7
	 kd5ocvErP5KlT2Ji2NITO2UfO+ZwpBg+DtiLRfPB2j2dVdymwwU0KkWqs1x6FqXfOkw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797592252;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=ThH14W7Q2bR1w2oVd9X+4t6La5hAIAC7krQU2OGTIi8=;
	b=CnIEy62iPKpdCZKhIXyKPIMK8NNwOLUTPPGBtCv9qMKt4Ex4VyqVcgIuFx54y7HP8vfq
	 AgK+w22yEdqifmipnY/QO2QK+9xG0uGRogyz7iLiHDxLmUlcl+eVgBfJ3cSCkEJvy60um
	 kedNqtUtPeYIqXsaKmRWXvwP4E8d27GXeH7bfnsi8FuLe4K9tvJDqunmryd6tvftSkqWs
	 nFUBDtdtdYsIHTDBQsokfCQZOx2PiTpO/OxFW9kFH88ppLKQXXZeH20MHSYpHlrrmdYl7
	 a0Xk8mOQOvT/Wziz8U9avDefe1l3gEx4UpdQ+qCJLj0JLgBtEqVfnyPJ1Yf50j8Hb1Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pUtrL2gB;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797592252;
	bh=ThH14W7Q2bR1w2oVd9X+4t6La5hAIAC7krQU2OGTIi8=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=Ks2cQX8BRzlbDnsofx3k/jvU7hamDGQbyPg006B58zFg+S7cMyc882i4ihEfEBtfu
	 sQxbG/8z9wjKlLAU9BhrmyWmlQJRyVeS3s435RwghEYNeAycAFWOJCtmHse3iHJxq1
	 eByt1QvhacOjGoWXY8FMJWuxtlrvjz3E8UUCMSkH09JDpUetbZFF6VDNchJ8IOUX9F
	 p/OTUtEVAywCEw7Mswmq2DSW4CiAL8brzcok5+vFGPnztInWR8sePzL/X+sZMzCWgu
	 VUxRbBUk51tulGUWu7quRPxPCiliLbPEHN2tBmjmI/e1caLrl0UhZTSk3/Pupw+LH3
	 50lu0pAUC2OZw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 31291608B9;
	Fri, 18 Dec 2026 11:10:52 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 1847DD7
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 11:10:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0A045608B9
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 11:10:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id C2gKK7qVJ1S4 for <buildroot@buildroot.org>;
 Fri, 18 Dec 2026 11:10:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 20A886071C
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32c; helo=mail-wm1-x32c.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=pUtrL2gB
Received: from mail-wm1-x32c.google.com (mail-wm1-x32c.google.com
 [IPv6:2a00:1450:4864:20::32c])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 20A886071C
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 11:10:49 +0000 (UTC)
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4bd46dde6e3so10860985e9.3
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 03:10:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797592247; x=1798197047; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=LaszrbVITwToW5+qJ+shE3/DuK3ydoshKwOAhJARR0I=;
 b=pUtrL2gBrpZXyB0JXu5rKBXcyM57l6V+xPbMas56b38BJg+vT0efYULD/vhKqIovmm
 AdXvYE3werpebPTIVo/5dMd9UuK+GaDmeTl8Ld4nNDIekv7eJ0iHr90ICUfveptyES7U
 bEp81dufgCQi0CBnfny7EROde1bsA2efRezZHO8PlI4bEJUhl0fm9ky9HB5b7ivpQql+
 ZfMIBwDMu0wKg7gHkTsDeVrwL0lVVKRvcyoXiYwK0AaJ686vQQ6NywEPvTIU3U3oICLl
 vpA9CosTrREtjo0BgB8NcZ7kae+4DM2s073ctVoJSfbN3wnAxLOreUsvE6FhkCk8IV3+
 6ADA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797592247; x=1798197047;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LaszrbVITwToW5+qJ+shE3/DuK3ydoshKwOAhJARR0I=;
 b=JMJ5V8/XwQ9LDgWQRmdOvvf/C+5Vu3MvhTjlCPqWTspR2hK5FEpIV5rdi/yQzNffl7
 8qJQxbogNR2i5wOzcXxQXhOtKOqcr0qnndbk1CfuwNmLHFTz0z/dmY6iFhBwCewF2SjL
 6pNbs7gIKd7AuhV/x3EnJSK4o5VbvkqXvOBakZqOJsyUbMlVWfZTs/qa2YFw+NYKynfw
 MWn+/yxy3lapDuRB41W7U2rqNt+a3TPPy5nLUcPJpCsBsBbRAzzhGCmN4JGYDYxW6CWi
 xpXaFaOvhnC0iQ7x88JrqS+xkDmFR8iRNlBEVvqeyzGoqJxbcIdY5wX9OHIdfxKFcPMZ
 LyqA==
X-Gm-Message-State: AB4q+uHe4wWCogxMe6aBIzKlrNg5vbvMpJLYwyGPP+IW0GGbiSGBvkBl
 XxjQVLyps409qSesYaF0acJKo/E3/YkO13fZ0CB7GXBsJ3yxnY97zTsjiHVWwAGQ
X-Gm-Gg: AZFdTZe6xnkT2MXXLPuVpR5xlxfsqBKPGGUK2jVw+DG+DrPhrUm5aX065p9eWMFImwQ
 SUL0keYq2f+TacX9xXvfk46C+v47QgvYSMvLr7VrfBDpaVck7fwjWhUmzAKNvv2iWyR0ZaD09Kl
 FxAq/2Y+6JhIKQckesic/dhwsw0YEih4nMCDNGgF9KDv5bJ34Sa0yt8BEaAx0e6VQRSFSsEmOvq
 T8xB0QJeDnhlPycVpPJqjCCUcpaR1cFfO8kFnNqi6MlanN6UGP0FaMusLSL3ZfuQ21b+r3PYl31
 eFhJAyk4OQZbDJ5fO5JW4MDrjhzeeFPirTQX45jgbq8bLqY/t5IkQZUbDvlc4vziQ162PbCAKd7
 XjCGmIywVbN/SuzLBrpdPKtnS5gcFd4Pd57eLdRNH28d9eug97BrnVxB9Qlt6cvTNRuq1ktQICh
 wgEVn+MGWL1kpxINc3TlKprfxRA7s8SDoT/lHWemjMH8jW4JnB7NbvzctlZNby+eh0B5j2ia3XU
 +yhU6TNIcyI/VmTrAwSRo/8io7vXW4kWQZTRi1xdQ8MKohsb01IBcXF9qQuL6QcA2I2mSf0mOJ1
 XBDquq9AfephkjXi6TwOuo8NpusUWQmceisoks1sxuqNsTNOdwdgO8ECA9wzRQttelyiJZMp
X-Received: by 2002:a05:600c:83c8:b0:4bd:83a7:2ff4 with SMTP id
 5b1f17b1804b1-4bd9e0efe8emr80547985e9.11.1797592247363; 
 Fri, 18 Dec 2026 03:10:47 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd89790912sm313846565e9.7.2026.12.18.03.10.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 03:10:46 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Fri, 18 Dec 2026 12:10:40 +0100
Message-ID: <20261218111044.2029305-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v3 1/5] boot/uboot: add a signing key directory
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
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Fiona Klute <fiona.klute@gmx.de>,
 Etienne Carriere <etienne.carriere@foss.st.com>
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

U-Boot reads the keys to sign its images from KEYDIR: mkimage uses it
for Allwinner TOC0 and Marvell kwbimage images, binman for signed FIT
images. Buildroot had no way to set it.

Add BR2_TARGET_UBOOT_KEYDIR, passed as KEYDIR to the U-Boot build.
Signing needs OpenSSL, so it also adds host-openssl.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes v2 -> v3:
- none

Changes v1 -> v2:
- none

 boot/uboot/Config.in | 10 ++++++++++
 boot/uboot/uboot.mk  |  6 ++++++
 2 files changed, 16 insertions(+)

diff --git a/boot/uboot/Config.in b/boot/uboot/Config.in
index 691087e9ef..47d263b41d 100644
--- a/boot/uboot/Config.in
+++ b/boot/uboot/Config.in
@@ -218,6 +218,16 @@ config BR2_TARGET_UBOOT_NEEDS_OPENSSL
 	  typically the case when the board configuration has
 	  CONFIG_FIT_SIGNATURE enabled.
 
+config BR2_TARGET_UBOOT_KEYDIR
+	string "Signing key directory"
+	help
+	  Directory with the keys used to sign the U-Boot images. It
+	  is passed to the U-Boot build as KEYDIR, for example for
+	  signed FIT images or Allwinner TOC0 images. Use an absolute
+	  path.
+
+	  Leave empty if U-Boot does not sign images.
+
 config BR2_TARGET_UBOOT_NEEDS_LZOP
 	bool "U-Boot needs lzop"
 	help
diff --git a/boot/uboot/uboot.mk b/boot/uboot/uboot.mk
index ba6f608751..20d3aea64c 100644
--- a/boot/uboot/uboot.mk
+++ b/boot/uboot/uboot.mk
@@ -291,6 +291,12 @@ ifeq ($(BR2_TARGET_UBOOT_NEEDS_OPENSSL),y)
 UBOOT_DEPENDENCIES += host-openssl
 endif
 
+UBOOT_KEYDIR = $(call qstrip,$(BR2_TARGET_UBOOT_KEYDIR))
+ifneq ($(UBOOT_KEYDIR),)
+UBOOT_MAKE_OPTS += KEYDIR=$(UBOOT_KEYDIR)
+UBOOT_DEPENDENCIES += host-openssl
+endif
+
 ifeq ($(BR2_TARGET_UBOOT_NEEDS_LZOP),y)
 UBOOT_DEPENDENCIES += host-lzop
 endif
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
