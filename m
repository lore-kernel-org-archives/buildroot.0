Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1D97606A32F
	for <buildroot@archiver.kernel.org>; Tue,  8 Dec 2026 19:34:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=eY1Ezo3Y;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uDm2htjl
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A6FA04072F;
	Tue,  8 Dec 2026 19:34:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tgxZ5GNgtysT; Tue,  8 Dec 2026 19:34:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org F0FCD40574
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796758471;
	b=Ye7TQFO/3sicrvrYOIANuh5eFn93UhjHVhAwkK8eueSD2H7nh+2Bx38+307z0WuWNkog
	 PxUsWFEz4fGZGSIVy/P/AB289tGp4iytTknbvb60WfeYbZrU/exGfuC27YgU3zOF3A2oc
	 ovdgzJdpOjQKureqtMbXmcjXm/WANDkNZd1dNy3TMaPCUJTmHZmYaJToKYzKDN07QYs+p
	 uz5XJRAme+74u53k08U7tEbkt8mlCNVTdRc3AXyi6nVPsZexfwyqI/JxllXN4vncF8NjO
	 /Wxjf4J09RqVzSwjjU3TCgvMxcLjhO7jnbSIqILPaJJQEFyuXGpPQf+0zDyyc6ckqWA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796758471;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:MIME-Version:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=jiKYTC7ge/CLLjtDviL5uknh1mtqSzQpXBvEFsGShZQ=;
	b=aY4oPUMjEJ5N1gj9QFpF5iJTpU7w2zzHFrk2SPq+0+uoSiks0Y8gtrjb1wXTR9TYIbrJ
	 JE2GkjsBRrgvZWnxloC7zNobD6W1NMRukxeGtQRDKESAAzE3d0fd3D3ko2Q8BVkuKRPPG
	 XazPs8gleTr0U4ygMNqYOKDfgq6pxd6yw22KpOkf8bLssH/aQF1cxySwZ3KKza1cI33b9
	 U70JCrAXwneQk/yzUFJLpv4DhSfOCDQ4vQrjIvPFhxInVKV1K46qJ21SWxLFGUMiVNMaT
	 yA0t7fJYS9wWA2vG4Gp0DbSQaASysJ9+G0hgV52ObfVLZMFBTTcbEnOM9jpVIBol8/Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796758471;
	bh=jiKYTC7ge/CLLjtDviL5uknh1mtqSzQpXBvEFsGShZQ=;
	h=From:Date:References:In-Reply-To:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=eY1Ezo3YpaSCQc67Ie0mjMeo+daTIW/QPfp2Xn5pLN5nRGUDsdPMMy94gHx+e4z2T
	 BrQRjPNwVymZiRi0gVZT6n3JFHTQ99Bmscn2jyX+EgQ0fZADkxnounkJziUOLbnaJs
	 QzKg0Q3JNbcLLq7vyIbT1HtXq2+98RGNBZTUc/jDIXVxDYdr0Z7w3s97XYzLW2Y8LV
	 gU9nBXhIHvIt7r2yEyh/uLUO06GMUpxU0LOSo06XdjsxFs7wwyUICMRCJyOKbCZanr
	 LsHwddUXLhh6lVOcEc1ACwua/s/+IA7Jhh/A3p0oRmBaj62V97FHfE1Q1NriSN5DMn
	 3lbNG6Btj0ZTw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id F0FCD40574;
	Tue,  8 Dec 2026 19:34:30 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 130792FF
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 19:34:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id ED5CF4005E
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 19:34:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VfbS8Hln_J8t for <buildroot@buildroot.org>;
 Tue,  8 Dec 2026 19:34:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org BE094400B3
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::62d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62d; helo=mail-ej1-x62d.google.com;
 envelope-from=fractalclone@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=uDm2htjl
Received: from mail-ej1-x62d.google.com (mail-ej1-x62d.google.com
 [IPv6:2a00:1450:4864:20::62d])
 by smtp2.osuosl.org (Postfix) with ESMTPS id BE094400B3
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 19:34:25 +0000 (UTC)
Received: by mail-ej1-x62d.google.com with SMTP id
 a640c23a62f3a-c5578d07096so191358366b.1
 for <buildroot@buildroot.org>; Tue, 08 Dec 2026 11:34:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796758464; x=1797363264; darn=buildroot.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/M7yGYyscFNlGT15WJNgVxfFdyGNF897Sl85UqyC3AE=;
 b=uDm2htjl4zuUkHJr+jObJDdbzu8gLc9NGyk4YbDiKmfGUfv9804w8yPbO7nng18BXg
 FrIhEz88lBSDeKYJNjh2Hp5fYhlxvqGPRGc/Jszxkp0nVL9tcAKEx8CtT+vW163QG0oY
 J5eOsWQi+0cFmnZu0EE9vwhqGj+jearOxtnNurutGLhcyvxqWs9r2ydW+JgDU6bXsn8/
 mKDeW5HnkqnnaEnGw/F8MxexfnPwREfwtcMvTXSvrFD3dAe5OGD6jCVfsQYClK54bBzr
 znEZB2Bz39qpjlGlzQLydF1o8U1y9lxBUfQ0lNduQwK7X2jgsrHEvz6ruQ60vPxelOR3
 ZYZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796758464; x=1797363264;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/M7yGYyscFNlGT15WJNgVxfFdyGNF897Sl85UqyC3AE=;
 b=0QBUtIRbD5F8HKXrzWlEcNmOvfIa+8Iw31+fHrUba90qNYiUWjoCg/dURdxkJFCXGR
 E6v+kiPBAb0DSNkMWGWyQkBKeJE82RQoHot/WyEJ9XO/FFuQireoYZa9let4H9McW8hv
 zRNYPrijUbANHLCTxuoODKGs2QCmRr2Ej4+116zL2hZGnu7+N72kBadie+fXSQDN/fFo
 0IffOi+jShIaUHrXYid7hf5nJSlJ+tzxXDLOWx5/nhWpD79vAC2JfIgeCzSzVq0fDT2s
 5KgvKvnoMiDKOwuhZhq3PYZRwF84cAEcBUj/SihfvrfeLSp2x/APj+2Arl5W2ZR+9vpc
 VfuA==
X-Gm-Message-State: APuU4Z+tkzevsy4NmH0vhblGjsM0eojPpsGGhruMRixPm9haWPI0T8EX
 Pj4EKIguctWBtV/f0DHtJMZsoTj6DZYiqr+tdz62Uoev6djWSMEWNEzn
X-Gm-Gg: AZFdTZdsxZPD1F1UnFRvRQ84g3OQlUuNj0QsxWbd1KI2UnMFxjOtLbVL0379PyHEHoK
 7/7o+MJKvkEwzHJ0iE725O5o1BpixGJYt3wt5HFh/Gu+bfHqBbV9fOScTXFNb6rCroZxuQ0fScy
 Z5F/zOIApCl5UuwddHVATU8CweO7d67kXsTOysgFUU2iMRZDzMeAmkJKAkCwi2ND/Q2RZKpiAsH
 sGOtdNnqPMhnInUys41PmuhTrSB4p+YnutmxTJyPHZyJTDwohni7ORqKuvSY3FelX1SJ8Dk+2bc
 +gPNf1sAXyquFsfcmfBn7Sw0Frv98oGhZyifU8dsKH9JVZwBdXIaVZWBIsAmdiOHS407iyUw8IR
 jvM/Uotr+u+J56azGDHA/yQDodCF2acsTmK1vvNS0s30M5ARG05TzCVFPa645Hpgeh02MiQGuu+
 56iQgL/4gywshO6ErqYmaZeXCQsT/aZqgBd0ll2DJmxs+9OE1uvHySJKes10Mq39dxerTKjQW6q
 m2bPxNY/A9k7vtDNnXTHB5Ap7U8HwAqeYCiP4JEZrPUmAVhu6NKKKuK4R3lujpNP6BfnH4Yhyr6
 ErqMkYo9SAPs42Fz+m5zAEZDVbWzYGOiouUpL0csWnk4t+jlzIrwBlruD0ncQgMks3yr0jQ=
X-Received: by 2002:a17:906:25ca:b0:c52:6be9:86fc with SMTP id
 a640c23a62f3a-c55770b7c90mr207928166b.32.1796758463708; 
 Tue, 08 Dec 2026 11:34:23 -0800 (PST)
Received: from [10.100.0.17] ([102.117.153.51])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c559798251csm7256866b.9.2026.12.08.11.34.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 11:34:23 -0800 (PST)
From: Jean-Paul Etienne <fractalclone@gmail.com>
Date: Tue, 08 Dec 2026 20:34:01 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261208-rock-pi-4b-v5-2-d7b535efcf14@gmail.com>
References: <20261208-rock-pi-4b-v5-0-d7b535efcf14@gmail.com>
In-Reply-To: <20261208-rock-pi-4b-v5-0-d7b535efcf14@gmail.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Jean-Paul Etienne <fractalclone@gmail.com>
X-Mailer: b4 0.16.0
Subject: [Buildroot] [PATCH v5 2/3] package/radxa-firmware: new package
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

Package containing firmware used by RADXA-based boards.

This initial commit only installs Bluetooth & WiFi
firmware for RADXA ROCKP4x boards when
BR2_PACKAGE_RADXA_FIRMWARE_ROCKPI4=y

Signed-off-by: Jean-Paul Etienne <fractalclone@gmail.com>

---
Changes in v4:
  - DEVELOPERS: add trailing slash to package/radxa-firmware (suggested by Angelo)
---
 DEVELOPERS                                 |  1 +
 package/Config.in                          |  1 +
 package/radxa-firmware/Config.in           | 15 +++++++++++++++
 package/radxa-firmware/radxa-firmware.hash |  2 ++
 package/radxa-firmware/radxa-firmware.mk   | 26 ++++++++++++++++++++++++++
 5 files changed, 45 insertions(+)

diff --git a/DEVELOPERS b/DEVELOPERS
index 82966ed365..7f6951e569 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -1657,6 +1657,7 @@ N:	Jean Burgat <jeanburgat33@gmail.com>
 F:	package/openfpgaloader/
 
 N:	Jean-Paul Etienne <fractalclone@gmail.com>
+F:	package/radxa-firmware/
 F:	package/rockchip-rkdeveloptool/
 
 N:	Jens Kleintje <scooby22@web.de>
diff --git a/package/Config.in b/package/Config.in
index ba36f00707..bb0821d598 100644
--- a/package/Config.in
+++ b/package/Config.in
@@ -453,6 +453,7 @@ menu "Firmware"
 	source "package/qoriq-mc-binary/Config.in"
 	source "package/qoriq-mc-utils/Config.in"
 	source "package/qoriq-restool/Config.in"
+	source "package/radxa-firmware/Config.in"
 	source "package/rcw-smarc-sal28/Config.in"
 	source "package/rpi-firmware/Config.in"
 	source "package/sunxi-boards/Config.in"
diff --git a/package/radxa-firmware/Config.in b/package/radxa-firmware/Config.in
new file mode 100644
index 0000000000..cd9e43cb14
--- /dev/null
+++ b/package/radxa-firmware/Config.in
@@ -0,0 +1,15 @@
+config BR2_PACKAGE_RADXA_FIRMWARE
+	bool "radxa-firmware"
+	help
+	  Collection of firmware for RADXA-based boards
+
+	  https://github.com/radxa-pkg/radxa-firmware.git
+
+if BR2_PACKAGE_RADXA_FIRMWARE
+
+config BR2_PACKAGE_RADXA_FIRMWARE_ROCKPI4
+	bool "radxa-firmware-rockpi4"
+	help
+	  Bluetooth and WiFi firmware for RADXA ROCK-PI4x boards
+
+endif
diff --git a/package/radxa-firmware/radxa-firmware.hash b/package/radxa-firmware/radxa-firmware.hash
new file mode 100644
index 0000000000..c411c2bcbe
--- /dev/null
+++ b/package/radxa-firmware/radxa-firmware.hash
@@ -0,0 +1,2 @@
+# Locally calculated
+sha256  50e2dc4d47db11e05c1686bfaac5f61676fa68337f465d2ae9067d4e81692afd  radxa-firmware-0.2.44.tar.gz
diff --git a/package/radxa-firmware/radxa-firmware.mk b/package/radxa-firmware/radxa-firmware.mk
new file mode 100644
index 0000000000..ed7e3c8c10
--- /dev/null
+++ b/package/radxa-firmware/radxa-firmware.mk
@@ -0,0 +1,26 @@
+################################################################################
+#
+# radxa-firmware
+#
+################################################################################
+
+RADXA_FIRMWARE_VERSION = 0.2.44
+RADXA_FIRMWARE_SITE = $(call github,radxa-pkg,radxa-firmware,$(RADXA_FIRMWARE_VERSION))
+RADXA_FIRMWARE_LICENSE = PROPRIETARY
+
+ifeq ($(BR2_PACKAGE_RADXA_FIRMWARE_ROCKPI4),y)
+define RADXA_FIRMWARE_INSTALL_TARGET_ROCKPI4
+	$(INSTALL) -m 0644 -D \
+		$(@D)/radxa-firmware/lib/firmware/brcm/brcmfmac43456-sdio.* \
+		-t $(TARGET_DIR)/lib/firmware/brcm
+	$(INSTALL) -m 0644 -D \
+		$(@D)/radxa-firmware/lib/firmware/brcm/BCM4345C5.hcd \
+		-t $(TARGET_DIR)/lib/firmware/brcm
+endef
+endif
+
+define RADXA_FIRMWARE_INSTALL_TARGET_CMDS
+	$(RADXA_FIRMWARE_INSTALL_TARGET_ROCKPI4)
+endef
+
+$(eval $(generic-package))

-- 
2.55.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
