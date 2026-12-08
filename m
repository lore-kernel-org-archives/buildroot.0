Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A04B606A686
	for <buildroot@archiver.kernel.org>; Tue,  8 Dec 2026 14:02:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=CtjBgQZI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hor+Hjpg
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A824240629;
	Tue,  8 Dec 2026 14:02:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xGsL7dCRb5_y; Tue,  8 Dec 2026 14:02:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4FABB40698
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796738540;
	b=faJV/OvjuXW3edFUf5AM1Pt3avVRr2O5fuVSh+ml5VfSBE7xBCHiGvu9c9mCVfKjIDql
	 9LYYK708I1vkVQLR/aUjrFQfO3cOzq1QCDGQa0TtuosrGDS6OoWd2hQgvXtivPZMDuIBB
	 6QDyhEt3vLwXCT+7J8DedgnEgSFrkZZhYyqyf3+VeXJ+4pE/b+srKg4dw17oCoiOITgGr
	 xTp8cFxGnRX5+nyMk5UKYBXyrk+B3iL+94lJPudJx+nB+6kUX0miRMcDdbhHc5wYoUbc+
	 34n58rWVNiNgfBY69yHwgHw+/j1rcnvKTd0iu7/Z8Spb9JuVr7IgYwPXnL07hcimaXw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796738540;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:MIME-Version:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=HQCTISEbvAS2Hk3rhcAiBQQF1cJeYnDns+4unnUcRAk=;
	b=g2SK7vxMcxJF1uj+F0CaJjx/6r77ngZNTkzlsOSBqw82Yn+pS/clszPIK7R7WNdA4B8/
	 aPQ2frhoq+mFnSL5gTQP9Bw01B/4oRZ3YFA8O5N2XQ+Pl6JCfW3ZMzujyXMnHFQzCVlYe
	 RT+UpWRt67m36MHyLkFGIv2HlpKngOehI3FQaFqiRvlzaTOG+yTwtPkj4RXLqdQ0fs2Dn
	 6wZHX9aGew1qP8ho6dbWiRJZ67tFwqi5o6UHcekOIsd7+8rY/xxZLnQqdwdUIATbEucJ1
	 dKIV/L9P7vpaHmuwglGtTIngrXM44WCMWn+z/kAfTiN90aDPoM12BAgwAQpPZxk/ntw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796738540;
	bh=HQCTISEbvAS2Hk3rhcAiBQQF1cJeYnDns+4unnUcRAk=;
	h=From:Date:References:In-Reply-To:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=CtjBgQZIxOpLL3fFw2Gb6REBIhmcGCuW+PxI0Wk7NLUIl+Fb+QVOUhwsl0lIU41ve
	 oemo0e65pSz4B9LQRLofgdTgX0KAr6nwrR7CcuxKRlJJQOb7kWF2Slm40Ic5SePwyL
	 YfEf3MhSWF/XMgJuzybLAI1/8P27NFLrig3KRGl6Hh9dRse3oyxnBIQriI8uOlwkb9
	 iRe95dW/iyObXSTdTew6Prwhu7fU6k99kvIzaAoKLcY8iCYfu+JwhHy2GkP8N3JCL5
	 GqvoS3tXzI8o38+Nol8eXj7os3UN/r9xx9BBtYc1QPKMVxmej05u8fQw+cF2euNnKI
	 /F2pKI9gV3ilQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4FABB40698;
	Tue,  8 Dec 2026 14:02:20 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id B00EE25C
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 14:02:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A1D6360677
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 14:02:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nFbHlEMUwldm for <buildroot@buildroot.org>;
 Tue,  8 Dec 2026 14:02:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6D23A605E6
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::52b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::52b; helo=mail-ed1-x52b.google.com;
 envelope-from=fractalclone@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=hor+Hjpg
Received: from mail-ed1-x52b.google.com (mail-ed1-x52b.google.com
 [IPv6:2a00:1450:4864:20::52b])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6D23A605E6
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 14:02:16 +0000 (UTC)
Received: by mail-ed1-x52b.google.com with SMTP id
 4fb4d7f45d1cf-6b8815693e2so5181033a12.0
 for <buildroot@buildroot.org>; Tue, 08 Dec 2026 06:02:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796738535; x=1797343335; darn=buildroot.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1lV+ak4Qsq5Xk+dwhAJyLaGBT6vCAaeU3juaPU7moDY=;
 b=hor+Hjpgtq5hQVwDc2qEU0DWqR5lP3o3grGvXG7ACXO7fKrEk40hKpaC/HIoqnalyR
 56wY4JeoA6/l8rhlcxh7SYuPmyHuPsqrkf3cpi/vlz2Iru4eAWcMRuWMOXmFQQdz3HKs
 gMMtTZBrlzpwcgkme+lk4Dxp/KfNmiOkLXPau3yb7503e6m0Bt0l+aji0k7cWyV+M1C5
 QcB27pcKPJbZR23RXbYW4JofFBao6HnmfbAPrQa+2wUesefVOhniQb3EG7pYTkjn05SB
 qf919Z7Vlrbi05+VKBmKJPpwTng6QFTkG4+HF5v/THzT5h4Lj9yrxyN5LK/W1VDz34HQ
 oTqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796738535; x=1797343335;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1lV+ak4Qsq5Xk+dwhAJyLaGBT6vCAaeU3juaPU7moDY=;
 b=MJ/KfcREdutRbY2YrsRuPUPk6Zr6a+tD4U/YzHKcycbxGo0sQgsacknOkleUhWPdlt
 hZJnHfw8QBwCANOmt39IUFkErKlEL6kc3CvDY7+giEYwp4DXXK/6nRheEm8L87Z/qnRG
 WEhfb/dFirkWvWIVjRdP/AfZnFLD+p9VatTUv2GwWxSaHSec/ms+DJbetyI6RTIsAf1F
 OHN6SyyMPb3NOU2E533ab+1RPoIGHz7HUtRxkztpS6MwKyXx7e6qTJrYmoDA2Jf5L6EK
 SBlGuxBfmyzuP09TuMR5UsHeYlYXJFcuzr2NPoYDe6Jg1xjVrmCnHDfr3iSW7ypO61lV
 qkdg==
X-Gm-Message-State: AB4q+uGuotcVWbhS29bxIXiAtvduZT6eQflAdYdb2S5YAAlPA1lg3vp/
 qKi07SE9pK6gI1Yuo36Lg3J1CAbgDGywa7AWrolcv0dE6iP+1dB+hPhT
X-Gm-Gg: AZFdTZcuawsq95yTFutR4Qfi4gUUY57Fy7CCR/4zx+pxQJdKsgR80oZiLMPHHXeSr9c
 osySi2Y6lrwhguXH6bpiUdKPwwPar3+lry3tagaNMJouRvGyzMel7V/Ax3j5NBA8xO9cHeD4/NC
 BaGJZ3yV7JDVk2GIsbGJWDZFhlPkhIAmc6RwPxb2Vkh25A7x+m6N/m+WpcKQlyuSxS2hZIsGzwu
 SlIXHNtoqFxE8tHLl1wyMDIxd/4y17+EZ5aefTPYeW1hNmQHj+n05ktaYBqSDCU1qRhBufklA8x
 ndSPUv3JxCxBMWYywlAFvtBVezZFMNhmCmGKH+t286afY1r2OFxDO4+sq/70EzP2OZNY6vaftT9
 6J7H/nvSHcqBvl9vKj3PXGWIAUr4IEV9p9idsLNB61K3hc+jOpCUyXXq+iMeTHGpfTRoRAWJjQ8
 AwBJLMJwf+Wk+PlhxYKevngocR5JljI9JwHe1Wuhyl0JQRrTe2TChDYPNFhinoaR/9rGEoCgFLk
 0unbl3yUD8E5qwEHUD7u6ur4E2F1BHvRqH5KwuhHttUsZNV+VXmXswJ65aZQKMT/n/wcpDZDvGj
 1ZMEYI02KbHS4oEFudV92xIT8ed15IMHxYI/IHUknd9MiXH0mBXs83IbWd4zqCjfKpPgr28hVaw
 XazxTn2kXl5rYMjPw
X-Received: by 2002:a05:6402:1f09:b0:6bc:60b9:3f3c with SMTP id
 4fb4d7f45d1cf-6bcc0c2a3efmr7272701a12.10.1796738534951; 
 Tue, 08 Dec 2026 06:02:14 -0800 (PST)
Received: from [10.100.0.17] ([102.117.153.51])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6bcbc00ab54sm4171725a12.33.2026.12.08.06.02.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 06:02:14 -0800 (PST)
From: Jean-Paul Etienne <fractalclone@gmail.com>
Date: Tue, 08 Dec 2026 15:02:05 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261208-rock-pi-4b-v4-1-903547f4c575@gmail.com>
References: <20261208-rock-pi-4b-v4-0-903547f4c575@gmail.com>
In-Reply-To: <20261208-rock-pi-4b-v4-0-903547f4c575@gmail.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Jean-Paul Etienne <fractalclone@gmail.com>, angelo.compagnucci@gmail.com
X-Mailer: b4 0.16.0
Subject: [Buildroot] [PATCH v4 1/3] package/rockchip-rkdeveloptool: new host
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
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

rkdeveloptool is an open-source command-line tool
used to communicate with Rockchip devices over USB
for flashing firmware, reading and writing flash storage
and debugging.

Signed-off-by: Jean-Paul Etienne <fractalclone@gmail.com>
---
 DEVELOPERS                                             |  3 +++
 package/Config.in.host                                 |  1 +
 package/rockchip-rkdeveloptool/Config.in.host          | 12 ++++++++++++
 .../rockchip-rkdeveloptool/rockchip-rkdeveloptool.hash |  5 +++++
 .../rockchip-rkdeveloptool/rockchip-rkdeveloptool.mk   | 18 ++++++++++++++++++
 5 files changed, 39 insertions(+)

diff --git a/DEVELOPERS b/DEVELOPERS
index d661b038a5..82966ed365 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -1656,6 +1656,9 @@ F:	configs/orangepi_pc2_defconfig
 N:	Jean Burgat <jeanburgat33@gmail.com>
 F:	package/openfpgaloader/
 
+N:	Jean-Paul Etienne <fractalclone@gmail.com>
+F:	package/rockchip-rkdeveloptool/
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
index 0000000000..640973809c
--- /dev/null
+++ b/package/rockchip-rkdeveloptool/Config.in.host
@@ -0,0 +1,12 @@
+config BR2_PACKAGE_HOST_ROCKCHIP_RKDEVELOPTOOL
+	bool "host rockchip-rkdeveloptool"
+	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_4_9 # host-libusb
+	help
+	  Command-line utility to communicate with
+	  Rockchip devices over USB for flashing firmware,
+	  reading and writing flash storage, and debugging.
+
+	  https://github.com/rockchip-linux/rkdeveloptool
+
+comment "host rockchip-rkdeveloptool needs a toolchain w/ host gcc >= 4.9"
+	depends on !BR2_HOST_GCC_AT_LEAST_4_9
diff --git a/package/rockchip-rkdeveloptool/rockchip-rkdeveloptool.hash b/package/rockchip-rkdeveloptool/rockchip-rkdeveloptool.hash
new file mode 100644
index 0000000000..4998e17239
--- /dev/null
+++ b/package/rockchip-rkdeveloptool/rockchip-rkdeveloptool.hash
@@ -0,0 +1,5 @@
+# Locally computed
+sha256  389ba41af6986c16f1eeebdc1febcb0bf4b8acb7abd694d3d652e78504215843  rockchip-rkdeveloptool-304f073752fd25c854e1bcf05d8e7f925b1f4e14.tar.gz
+
+# License file
+sha256  1be990a929b50ca91d815cea1cd3cebb5c49e86076ade82b1103f2b9cd71a3af  license.txt
diff --git a/package/rockchip-rkdeveloptool/rockchip-rkdeveloptool.mk b/package/rockchip-rkdeveloptool/rockchip-rkdeveloptool.mk
new file mode 100644
index 0000000000..6a63e67eaf
--- /dev/null
+++ b/package/rockchip-rkdeveloptool/rockchip-rkdeveloptool.mk
@@ -0,0 +1,18 @@
+################################################################################
+#
+# rockchip-rkdeveloptool
+#
+################################################################################
+
+ROCKCHIP_RKDEVELOPTOOL_VERSION = 304f073752fd25c854e1bcf05d8e7f925b1f4e14
+ROCKCHIP_RKDEVELOPTOOL_SITE = $(call github,rockchip-linux,rkdeveloptool,$(ROCKCHIP_RKDEVELOPTOOL_VERSION))
+ROCKCHIP_RKDEVELOPTOOL_LICENSE = GPL-2.0+
+ROCKCHIP_RKDEVELOPTOOL_LICENSE_FILES = license.txt
+
+HOST_ROCKCHIP_RKDEVELOPTOOL_DEPENDENCIES = host-libusb host-pkgconf
+
+# Compilation requires to run autoreconf first
+# to generate configure file and build files.
+HOST_ROCKCHIP_RKDEVELOPTOOL_AUTORECONF = YES
+
+$(eval $(host-autotools-package))

-- 
2.55.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
