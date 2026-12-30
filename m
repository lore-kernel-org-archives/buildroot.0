Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C078A606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 21:59:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=HO58v1MM
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9D82E80C6C;
	Wed, 30 Dec 2026 21:59:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lufoMpMOiBzJ; Wed, 30 Dec 2026 21:59:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org BD77D80D6F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798667935;
	b=YmekT7OjvLWzipzrWy7daryIjBdrAizafKfMHUDwBcvU+GeGJx7hsIM2WrbMj7ALnISi
	 IIWfK17pp3KcsNfWz7god2ND5w6Li7Mq9dZTJjtOCejkYziGBmOUgnSMrQsVFXhVSDRgD
	 LjLFyFZYFhGj+i1SY5Dw0/7nDkcSbjrLu0cyEIZCGwZ/j4vXnt/8TJM6ME7d2dBWT8n6R
	 v4YPMs8NsrbXn2InZI625/Eft5OTanlCSeIsn8JL21hyWYZra7a4+uTbcPDzMtC5I5oZa
	 pVidhBwXHT6eZD26y0cRVZgmgy8zGBJVWDUgE3hUskZro/DP2pBwLj7HQTRJYJCBNNw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798667935;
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
	bh=cfBh1WiB1E/pVq9cqknAyRHj1iegCQAwk54Jp+zhrWI=;
	b=nKPn8IE5qLQ8BolmC5JS6g9Oz7ZBrwvSkctMenlr4aDVytJR8lJgmUn0+tVRGEnCiXwF
	 f0zb9U3d/0YrZ7ff4HZoH5+dfQoxpfbEPO6EyhQcH/DHoaFbO7uty1wW0WmNBEktl8mRL
	 0JhjiJqmctEwRd3WQH577YcjOLYHhCl5rv52cRJ77xA/T7WVotszFrcLvf2HQYh5OO2qf
	 3AIn4mjT7pGaZVAg0Vbqyld5QRwdeWICnamPI2ffJIFxsdS8Y042rRoxiatJ3luvZthhZ
	 ol6Ju1jmpaQeYM3TYwVK06dlAaea1IQVmGlEM08PsCejRmT/hi1YA6aG5UQFsu4lT0w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798667935;
	bh=cfBh1WiB1E/pVq9cqknAyRHj1iegCQAwk54Jp+zhrWI=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=HO58v1MMnuRwP5Wtf/RJDHtJeHhY5YoCH8YZ8LicrvU9X98iyw9jrq9j+qROZ5mGT
	 o0RNQABrF5cIXzJGZP7bp/jvOYwpUUxIDGXA8VHdBJBUpXbrPlK44/kGsllPGc2DYd
	 ABP84RP1MYFSDss+BJLt4G9nKf9N92w+WGsnmq2qd4gAJ7j6ciQ7h8RYY42nZfSn2X
	 aunTssZ8e2Cl20qvSFWb3keN5n/hR9+hURrUQbS1aK6K3ubx2RPW/Yz1nASUDeh9mU
	 8mqGQ5rYH37kj2FUOgX24P1+W9BvSGmbwdoC4FaT+NB8qs/ZuzwKEbq7nZuiU/tz5o
	 HafBfRhRGJbFw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BD77D80D6F;
	Wed, 30 Dec 2026 21:58:55 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id CE5DA3D9
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:58:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B282980D5E
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:58:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Qk6cIXMUotxt for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 21:58:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 3531080D48
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::663; helo=mail-pl1-x663.google.com;
 envelope-from=florian.fainelli@broadcom.com; receiver=<UNKNOWN> 
Received: from mail-pl1-x663.google.com (mail-pl1-x663.google.com
 [IPv6:2607:f8b0:4864:20::663])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3531080D48
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 21:58:50 +0000 (UTC)
Received: by mail-pl1-x663.google.com with SMTP id
 d9443c01a7336-2f5a104417eso60129885ad.0
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 13:58:50 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798667930; x=1799272730;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=bjfTR2D5BOTbKY5mJNDgvOa+J/V7QamETvgdOcCnr60=;
 b=KzohaZ6A3kZJ+KochVHrzkRgvq8MDsBg/5hVNxnzkOBPdIN3gqb2MN06IWdBQLn2UN
 YEQbtQfupCWTtluBErTjNM6vO/fWtY5AVmPM//s+uoohhQ8/EUqjHiWT9E2gSK3Bvv+W
 B+YSLFb1H13dsEDjm8i9pLOQJ9TfS4tjLpQcZCgEU9EsdxqTE+EUXrzSl2BhevkSJJTs
 uLFEeXJumLvvjRJEjhHmizBWX/doTmDkDSMWBjFuAPH6gaxufC76a12SdWMHle8Yd2Ut
 OgrFVVI08JEqU3Te/SEZdNqDtCxt4Gsb2sffQHeZyu4YFsbZW5wsZHvMxym22Ya4kpCJ
 TXAQ==
X-Gm-Message-State: AB4q+uGK/+a4FN5HJsTBitvfEv+cqPq7U6eLbjxHSwI+UJXex/GWrUAl
 Xmc2qOFX2IikLKKNsvExLW54JEbK09VsIyiFpbHAaiubXGaw4+29u1HfwaxN76odYLownijSo/W
 WR0t+o8cgJdfo9TbPGpBXrLHwCZ+nSW5tGa2e3x4oYIEXNhNBY5d3cqTA4b22SZs2aRBPi7Ghf0
 sY9EFQI04G3brhESjWuffsmhc+BnfKl5PTNadTxWTcAleQTYNfsh7Zc+iHGV/juKpyocHJVTOg3
 6Rv7rArE/usX4YX1A==
X-Gm-Gg: AZFdTZdWHL8p8Psvkka5Fs0hjeFtvh0zYwDr2Kt6Pseo2trBmXyRXcO6bCnOCiFzL87
 knUhkW/L8Kvd7titohNb1NUpKH7BP2ojynjSgNzMWTkeaiIqkOPCtGtT7KIxoaDIXNbnKsiCutf
 CQ9RQAUpgPkAqCiNj6VgXG9FinDbzUjWIDex8tjh/sISwvpVv122HEcrSyUeT2DBDel2AjGwHVG
 nrG9gedY+vGCZk+3clc8iBnbBQat/t9bXrfi5hKs4J9XNI8FqbP0xT5j2IwzgzCjAHryDVYQ8+S
 5bwVMZ3KlHj8PYT4xMnyND6szj8yCl8fRSdtHQ/ob/+qC0GAn/0h6zf2HSK8SgT6xokrMS0JabF
 ZvTXY7bnohouqY8s4zadCPYd8trveg1zuGsZrVinwMggG7szQoDK+SxS7irJXn6mtGIGOcmjGTt
 z9QAK33nfcStog0PE4OLzwN+5Xd2yhJc9ZETEjksCR220DbuF+
X-Received: by 2002:a17:903:230a:b0:2f8:4f48:b457 with SMTP id
 d9443c01a7336-2f84f48bc0emr38187555ad.42.1798667930099; 
 Wed, 30 Dec 2026 13:58:50 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com
 (address-144-49-247-0.dlp.protect.broadcom.com. [144.49.247.0])
 by smtp-relay.gmail.com with ESMTPS id
 d9443c01a7336-2f7abebeb20sm5897705ad.44.2026.12.30.13.58.48
 for <buildroot@buildroot.org>
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Wed, 30 Dec 2026 13:58:50 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-38a9cf1534eso7340967eec.1
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 13:58:48 -0800 (PST)
X-Received: by 2002:a05:701b:450f:20b0:1b7:721e:ec17 with SMTP id
 a92af1059eb24-1c8b5f023c6mr29232652c88.7.1798667927298; 
 Wed, 30 Dec 2026 13:58:47 -0800 (PST)
X-Received: by 2002:a05:701b:450f:20b0:1b7:721e:ec17 with SMTP id
 a92af1059eb24-1c8b5f023c6mr29232592c88.7.1798667926458; 
 Wed, 30 Dec 2026 13:58:46 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15f6d75a8sm99575619c88.9.2026.12.30.13.58.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 13:58:45 -0800 (PST)
To: buildroot@buildroot.org
Date: Wed, 30 Dec 2026 13:57:12 -0800
Message-ID: <20261230215713.2274237-25-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230215713.2274237-1-florian.fainelli@broadcom.com>
References: <20261230215713.2274237-1-florian.fainelli@broadcom.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
Subject: [Buildroot] [PATCH v3 24/25] package: read kernel headers from
 LINUX_SRCDIR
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

When the kernel is built out of tree, LINUX_DIR is the build directory and
does not contain the source headers.

Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 package/a10disp/a10disp.mk                                     | 2 +-
 package/freescale-imx/imx-alsa-plugins/imx-alsa-plugins.mk     | 2 +-
 package/freescale-imx/imx-lib/imx-lib.mk                       | 2 +-
 package/gstreamer1/gst1-imx/gst1-imx.mk                        | 2 +-
 package/x11r7/xdriver_xf86-video-imx/xdriver_xf86-video-imx.mk | 2 +-
 5 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/package/a10disp/a10disp.mk b/package/a10disp/a10disp.mk
index c919202329c4..a7ba85fb5a42 100644
--- a/package/a10disp/a10disp.mk
+++ b/package/a10disp/a10disp.mk
@@ -12,7 +12,7 @@ A10DISP_LICENSE_FILES = a10disp.c
 A10DISP_DEPENDENCIES = linux
 
 define A10DISP_BUILD_CMDS
-	cp -f $(LINUX_DIR)/include/video/sunxi_disp_ioctl.h $(@D)/
+	cp -f $(LINUX_SRCDIR)/include/video/sunxi_disp_ioctl.h $(@D)/
 	$(TARGET_CC) $(TARGET_CFLAGS) $(@D)/a10disp.c -o $(@D)/a10disp
 endef
 
diff --git a/package/freescale-imx/imx-alsa-plugins/imx-alsa-plugins.mk b/package/freescale-imx/imx-alsa-plugins/imx-alsa-plugins.mk
index 912cc7c68bcb..e153738a5ef4 100644
--- a/package/freescale-imx/imx-alsa-plugins/imx-alsa-plugins.mk
+++ b/package/freescale-imx/imx-alsa-plugins/imx-alsa-plugins.mk
@@ -15,6 +15,6 @@ IMX_ALSA_PLUGINS_AUTORECONF = YES
 
 # needs access to imx-specific kernel headers
 IMX_ALSA_PLUGINS_DEPENDENCIES += linux
-IMX_ALSA_PLUGINS_CONF_ENV += CPPFLAGS="$(TARGET_CPPFLAGS) -idirafter $(LINUX_DIR)/include/uapi"
+IMX_ALSA_PLUGINS_CONF_ENV += CPPFLAGS="$(TARGET_CPPFLAGS) -idirafter $(LINUX_SRCDIR)/include/uapi"
 
 $(eval $(autotools-package))
diff --git a/package/freescale-imx/imx-lib/imx-lib.mk b/package/freescale-imx/imx-lib/imx-lib.mk
index f06453e8a6be..3048deb96053 100644
--- a/package/freescale-imx/imx-lib/imx-lib.mk
+++ b/package/freescale-imx/imx-lib/imx-lib.mk
@@ -15,7 +15,7 @@ IMX_LIB_INSTALL_STAGING = YES
 # imx-lib needs access to imx-specific kernel headers
 IMX_LIB_DEPENDENCIES += linux
 IMX_LIB_INCLUDE = \
-	-idirafter $(LINUX_DIR)/include/uapi
+	-idirafter $(LINUX_SRCDIR)/include/uapi
 
 IMX_LIB_MAKE_ENV = \
 	$(TARGET_MAKE_ENV) \
diff --git a/package/gstreamer1/gst1-imx/gst1-imx.mk b/package/gstreamer1/gst1-imx/gst1-imx.mk
index f091b4f9832b..ebeccc3bd66f 100644
--- a/package/gstreamer1/gst1-imx/gst1-imx.mk
+++ b/package/gstreamer1/gst1-imx/gst1-imx.mk
@@ -23,7 +23,7 @@ GST1_IMX_CONF_OPTS = --prefix="/usr"
 ifeq ($(BR2_LINUX_KERNEL),y)
 # IPU and PXP need access to imx-specific kernel headers
 GST1_IMX_DEPENDENCIES += linux
-GST1_IMX_CONF_OPTS += --kernel-headers="$(LINUX_DIR)/include"
+GST1_IMX_CONF_OPTS += --kernel-headers="$(LINUX_SRCDIR)/include"
 endif
 
 ifeq ($(BR2_PACKAGE_IMX_CODEC),y)
diff --git a/package/x11r7/xdriver_xf86-video-imx/xdriver_xf86-video-imx.mk b/package/x11r7/xdriver_xf86-video-imx/xdriver_xf86-video-imx.mk
index b80c6b77335e..3f2602268d36 100644
--- a/package/x11r7/xdriver_xf86-video-imx/xdriver_xf86-video-imx.mk
+++ b/package/x11r7/xdriver_xf86-video-imx/xdriver_xf86-video-imx.mk
@@ -9,6 +9,6 @@ XDRIVER_XF86_VIDEO_IMX_SOURCE = xserver-xorg-video-imx-$(XDRIVER_XF86_VIDEO_IMX_
 XDRIVER_XF86_VIDEO_IMX_SITE = $(FREESCALE_IMX_SITE)
 XDRIVER_XF86_VIDEO_IMX_DEPENDENCIES = linux libz160 xserver_xorg-server \
 	xorgproto
-XDRIVER_XF86_VIDEO_IMX_CONF_ENV += CFLAGS="$(TARGET_CFLAGS) -I$(LINUX_DIR)/include"
+XDRIVER_XF86_VIDEO_IMX_CONF_ENV += CFLAGS="$(TARGET_CFLAGS) -I$(LINUX_SRCDIR)/include"
 
 $(eval $(autotools-package))
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
