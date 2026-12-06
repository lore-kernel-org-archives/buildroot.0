Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 975A3606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 21:17:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=OPj8dsbF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JYxxG+pY
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 65584406A2;
	Sun,  6 Dec 2026 21:17:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IPVjZi2ilVF3; Sun,  6 Dec 2026 21:17:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 76AED40694
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796591864;
	b=EKzKF1XQkpf/UjI1L0/w20D7umkTdnxtBGJo5Ae/BvwKqIf05r0ipL1VwtKVJDAlONDQ
	 ubjMTIiQFHmLZYta2K1uVaOnWVgRv4hEZdv7BtbELaZJLgel/8DCv/btYUVI7Od23ELT7
	 sz3E8RgL2XbBBfZuT4H/fSoBT8BYQgFskaKFB0KjIKDMIikPjLkl4IgYhxY3QpvSgu6BL
	 MnckK1i1ll5onCUpfacup/1e2YJN6jajnsPHBQjp49kw3quOMGMwJ4P4naqEF/H81LU9F
	 nHsfnjbKLHcB2Dfn9J1DorQ4q9kOiW0rUMjTjd5SDcNWQTVXNmrb06NnZIVDg/o19Ag==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796591864;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:MIME-Version:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=OvCkaipyHa3tzxZbJiii2EOGFzRyo7KPHnVVBYjuXgw=;
	b=nCZ/RERBCDFvG3k1ZgSrJr6urFN6BHLk7fOyA1DiHj3Hi89P97voXu/ScInWy3wgRBoo
	 tNT0FXOFOjPWPrmMzcevOnM1FId9cymOZu3/dhq+BujdVFejNYkJeOkWfb0k6UsySVz4r
	 PXc4IXYnwbmuh6bltRJbqfJCmp2p80Va1L1IbVTGG3AYjOdLfysh4grGMU5/tMvyv6Ll4
	 d65Pl5aGWTeF5uvlvBg2Omrz3eoJTodWjL3JRFH/GLpxh+8jJlGkLeVefzz5FMDHE0VeN
	 Or2cjZlEfNWMSc+baQ+KbSqqbolfX/oWZ8m6ksTK0NcwGDf4wptvkE4x9iz4YycFLdQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JYxxG+pY;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796591864;
	bh=OvCkaipyHa3tzxZbJiii2EOGFzRyo7KPHnVVBYjuXgw=;
	h=From:Date:References:In-Reply-To:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=OPj8dsbFm17K+i2tS9PmDDwUfCPFyHeQZbuG9gRAG3jbW8+Dp5YQ/rByo78ibRPIV
	 NikFPHcYeRfBQnvUVS/mHbd/ceu+5zQtmaBpA7ceW+h9etYH1/LCwpYcDYQ9YK41j+
	 46ojfhbARS3Auq+Pq9gJjoIplIetNbeNodETfuQ6uLjgf+OFe+MsqpGtWDwSkFIbN1
	 pTXnbaQvmvuczoBld6EhqTVOUZgk8b7lPNsE4u+7Me12tBiXhPOH8Wo4GQifEjm8Mi
	 nD6ZSPvykVqI8Y6yKVSraHhyKgGOvlmWqI0FTm67TUvjLiA2of1S2I4yluzkPjx+2I
	 Md+vwvAxgPp4g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 76AED40694;
	Sun,  6 Dec 2026 21:17:44 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id A29597AA
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 21:17:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 88E6C405A1
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 21:17:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 60T0z5fI0lJ1 for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 21:17:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 552B940694
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::62a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62a; helo=mail-ej1-x62a.google.com;
 envelope-from=fractalclone@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=JYxxG+pY
Received: from mail-ej1-x62a.google.com (mail-ej1-x62a.google.com
 [IPv6:2a00:1450:4864:20::62a])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 552B940694
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 21:17:41 +0000 (UTC)
Received: by mail-ej1-x62a.google.com with SMTP id
 a640c23a62f3a-c54840de9ddso187783066b.1
 for <buildroot@buildroot.org>; Sun, 06 Dec 2026 13:17:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796591859; x=1797196659; darn=buildroot.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sMLeTa9lna4tE7nwh7Z1amI2zMTIsUJvxkTrC18m5Hw=;
 b=JYxxG+pYTruZD5AGK+xFGZ576hzoQNi72tcIOWcTu/JGLEhsIdZoyYhAKXtrVWXh4a
 WHCCdzVHPAekSbBUaq14htIFA6k0U3KZxSNxk4fXLJc9qIPZrY+tow2zUU7Z1BqE4e+U
 Noe68QT/xcQKnTi83UbjwTBItisxn3pFQJEQDIkC4mw6CVXYcB65bg56h3zgjz14r0Gb
 G+ZQET7o+utK5blIMEuwdgxFzGpt7U3FztSUDx41sW8An7HwleehezKwaMIASFTZ5XP8
 08CssaSxQHlV4uF6fKWP1StPGfw20ffpJCoVwZz+0Db39WNB6HxOJ7GSEDSBCJU2S4vU
 PvOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796591859; x=1797196659;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=sMLeTa9lna4tE7nwh7Z1amI2zMTIsUJvxkTrC18m5Hw=;
 b=DUBGvebghV8VZyqgZvcCezwOQ9pDB1aAZXSFI61Uk9Z2dDPE5GYl45eynNZbq201Xw
 lZF9QgOnVIDL6F+8esqr47XU0k9BOzM0iBBvvKKUZ5gl9GNmaAXLB60THtrggkFoVjai
 YD6ccHLV32Oelh0nec33EJ3f6o7eQdX53SpoGfywat5K+BoSKQlIerExKl+BcI05zcZx
 +35qG5p4cwkqmBZf9QTbgTRgb/9NQznGfjEl9V4+DLjFtS2Rufp75vyDkkoO+pZk+Trj
 MtM9/mumczhQmpHgCiGOSfVqeqiB4Ah+B51vazHdNrLKwgfvcSsd6xzCopioJ0rqMOzU
 lR1A==
X-Gm-Message-State: APuU4Z8Z1xcbuzyLkZ+oGdNjrek5eT3/Y3f53zz5fF/cq53UcJWM++q8
 aBN/NgGc2WevUFazhdXGogby1ASi4Nv0/2XaabX/fX96jjiVZI4zIBmot/0ArA==
X-Gm-Gg: AZFdTZfHMqe0kDmacJ4rYquyeK+dWjiUgljG4XVtr1lMSB0dp8tE6w3yh01Lh5/gXMX
 XkEsoVGqmJ3TTyUkKldk5wwC9xkiEHFKFhgjLtkEeSVorA9lL0nBV1w/XkkTGC+azwxxybHa9PC
 pIjCi3CUJC0pao1twWuRRHkpuIMAxglEWsvW63Wj2V90KNabWuaqb2xKmIvTwwxRR6bBvhhlVbT
 BVB4oaZdvGl7E6ZWsFPivzaqnIZdefbDkqpBj9V2CdGmly+ZKH47X/utu4CVQKX8JUn5l8UfOTr
 F1tBFOdREE/Bx4y6mJgCuZ0alqxdrGJU/0nL6uAYXVZa6PIDshMSKy9nXidNXyqBvm+q1MIDrOJ
 +ixZvzUBR29LhYMl6y0VrmTfwo9lOT51saifHd8qw2ZPTtEj48sLmyoVHTJAEFupbVOGF9LY7i9
 fvWD6X5+QA0Rd64LbK7vX6lqERp/mdEJfoR4sbWvHVANFyyZHVB4vBm+bjWSdj0GXCpwt/8yfY6
 uasDyum8n+XU59H6VuqAucwA1HICN7LUrhXr3k9MKtCERcsKJjKTn9vnh0pDPApjKX2dg32hyDW
 CTuNkPIMSpC34ANkh9KHINujnUep9uKTHeQacD2bAUNinipWM09qn5XjbA0MF9ghKbYkRyQ=
X-Received: by 2002:a17:906:7953:b0:c55:47e4:6873 with SMTP id
 a640c23a62f3a-c5547e46ecbmr217517466b.13.1796591859393; 
 Sun, 06 Dec 2026 13:17:39 -0800 (PST)
Received: from [10.100.0.17] ([102.117.150.74])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c52748bf380sm272405666b.24.2026.12.06.13.17.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 13:17:39 -0800 (PST)
From: Jean-Paul Etienne <fractalclone@gmail.com>
Date: Sun, 06 Dec 2026 22:17:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261206-rock-pi-4b-v3-1-56f513fdfec6@gmail.com>
References: <20261206-rock-pi-4b-v3-0-56f513fdfec6@gmail.com>
In-Reply-To: <20261206-rock-pi-4b-v3-0-56f513fdfec6@gmail.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Jean-Paul Etienne <fractalclone@gmail.com>
X-Mailer: b4 0.16.0
Subject: [Buildroot] [PATCH v3 1/3] package/rockchip-rkdeveloptool: new host
 package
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

rkdeveloptool is an open-source command-line tool
used to communicate with Rockchip devices over USB
for flashing firmware, reading and writing flash storage
and debugging.

Signed-off-by: Jean-Paul Etienne <fractalclone@gmail.com>
---
 DEVELOPERS                                              |  3 +++
 package/Config.in.host                                  |  1 +
 package/rockchip-rkdeveloptool/Config.in.host           |  9 +++++++++
 .../rockchip-rkdeveloptool/rockchip-rkdeveloptool.hash  |  5 +++++
 .../rockchip-rkdeveloptool/rockchip-rkdeveloptool.mk    | 17 +++++++++++++++++
 5 files changed, 35 insertions(+)

diff --git a/DEVELOPERS b/DEVELOPERS
index d661b038a5..3c46aaec58 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -1656,6 +1656,9 @@ F:	configs/orangepi_pc2_defconfig
 N:	Jean Burgat <jeanburgat33@gmail.com>
 F:	package/openfpgaloader/
 
+N:	Jean-Paul Etienne <fractalclone@gmail.com>
+F:	package/rockchip-rkdeveloptool
+
 N:	Jens Kleintje <scooby22@web.de>
 F:	package/gcnano-binaries/
 
diff --git a/package/Config.in.host b/package/Config.in.host
index 595caf9e7f..9b4b6172db 100644
--- a/package/Config.in.host
+++ b/package/Config.in.host
@@ -105,6 +105,7 @@ menu "Host utilities"
 	source "package/raspberrypi-usbboot/Config.in.host"
 	source "package/rauc/Config.in.host"
 	source "package/riscv-isa-sim/Config.in.host"
+	source "package/rockchip-rkdeveloptool/Config.in.host"
 	source "package/runc/Config.in.host"
 	source "package/rustc/Config.in.host"
 	source "package/s6-rc/Config.in.host"
diff --git a/package/rockchip-rkdeveloptool/Config.in.host b/package/rockchip-rkdeveloptool/Config.in.host
new file mode 100644
index 0000000000..5f8029bc7d
--- /dev/null
+++ b/package/rockchip-rkdeveloptool/Config.in.host
@@ -0,0 +1,9 @@
+config BR2_PACKAGE_HOST_ROCKCHIP_RKDEVELOPTOOL
+	bool "host rockchip-rkdeveloptool"
+	help
+	  This package contains the Command-line utility used to
+	  communicate with Rockchip devices over USB for
+	  flashing firmware, reading and writing flash storage,
+	  and debugging.
+
+	  https://github.com/rockchip-linux/rkdeveloptool
diff --git a/package/rockchip-rkdeveloptool/rockchip-rkdeveloptool.hash b/package/rockchip-rkdeveloptool/rockchip-rkdeveloptool.hash
new file mode 100644
index 0000000000..6dfec07958
--- /dev/null
+++ b/package/rockchip-rkdeveloptool/rockchip-rkdeveloptool.hash
@@ -0,0 +1,5 @@
+# Locally computed
+sha256  84f6e7876f1ea3c8d9dcb905a50a48d6d83439439898d06b054d2e8752de1456  rockchip-rkdeveloptool-304f073752fd25c854e1bcf05d8e7f925b1f4e14-git4.tar.gz
+
+# License file
+sha256  1be990a929b50ca91d815cea1cd3cebb5c49e86076ade82b1103f2b9cd71a3af  license.txt
diff --git a/package/rockchip-rkdeveloptool/rockchip-rkdeveloptool.mk b/package/rockchip-rkdeveloptool/rockchip-rkdeveloptool.mk
new file mode 100644
index 0000000000..52e6e3caa4
--- /dev/null
+++ b/package/rockchip-rkdeveloptool/rockchip-rkdeveloptool.mk
@@ -0,0 +1,17 @@
+################################################################################
+#
+# rockchip-rkdeveloptool
+#
+################################################################################
+
+ROCKCHIP_RKDEVELOPTOOL_VERSION = 304f073752fd25c854e1bcf05d8e7f925b1f4e14
+ROCKCHIP_RKDEVELOPTOOL_SITE = https://github.com/rockchip-linux/rkdeveloptool.git
+ROCKCHIP_RKDEVELOPTOOL_SITE_METHOD = git
+ROCKCHIP_RKDEVELOPTOOL_LICENSE = GPL-2.0
+ROCKCHIP_RKDEVELOPTOOL_LICENSE_FILES = license.txt
+
+HOST_ROCKCHIP_RKDEVELOPTOOL_DEPENDENCIES = host-libusb host-pkgconf
+
+HOST_ROCKCHIP_RKDEVELOPTOOL_AUTORECONF = YES
+
+$(eval $(host-autotools-package))

-- 
2.55.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
