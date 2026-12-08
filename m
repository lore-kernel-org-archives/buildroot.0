Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE19D606A68A
	for <buildroot@archiver.kernel.org>; Tue,  8 Dec 2026 14:02:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=TFEOQl1Q;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AEgIcPWb
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8BBB380F0E;
	Tue,  8 Dec 2026 14:02:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id k1kKC1ncYjYb; Tue,  8 Dec 2026 14:02:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8721980E76
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796738543;
	b=IBlkdJXz9Zv2xhbu7NsRV2yHuCaDdeT67Ob5EAA1TIoC5k1CtZ8xOE+kVWNJVVMc2eWu
	 CeUJpZjvW930AWldDux425uZK6KCa9M9yfwxxdsMqsUklXAY7A2oQ2K1GUPJLaTFEQhsw
	 kAKQ+OOhjE8NTD0KohxXnuIvJ7pk5lgQ0FoxoJe3DRcLoJYcGFbKgQ7ibm6ukBnhTHHnR
	 E61LGyOfX5lZu+KS88P1ZsxOZu3I6aRThbha08xUV614IBxn6nyWU4gYvoFQx0aZRP8Kt
	 IlFPkmacC3PzE8ijvihYFBx0TqJtAdOWKZNAkigQEbwwCp8Qn2jyAG24vvabtJ5mF4w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796738543;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:MIME-Version:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=gtC4dK505BTd9aq1KyIYTi9wCkJslS5EnBNVOeEORqY=;
	b=U0J6LSpFCV5B6KuNieQmq+zLy+AhtAW+j9q31cN33Zb/gf+OVaue7pDRK7s2BtCNbLnN
	 xyqOLGKRidXF6kbLIVsjTS8KR8CShMN/qdh3cLkEQzqD6LBdX8lxKsJCWawBYI5A6eSl9
	 RtrkKtXQU8+aHCR12AIr4xfZowdA4hx984xdUERE8SIXtzLkCLnJdoHjVe1mu1+nj4E1Z
	 oqjzh5Wlef+HulBUImgAWyFd7vhvTNS/WC/tLlj3DlSfm+GeBYIxZm5Zn79pJs6reIXoh
	 Gno7eHYNG9aub5hQp0nEBKqKGbJ4DYngZY6fciCEszS+Bwfxrkrbwye6fY4VtoGrEvA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796738543;
	bh=gtC4dK505BTd9aq1KyIYTi9wCkJslS5EnBNVOeEORqY=;
	h=From:Date:References:In-Reply-To:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=TFEOQl1QWVWca2i0mNUYvVuCGZJAX/rDziUPba0GEudXyal8vMUmoG97G34sc90RW
	 8atjmNm6WflzWS+MFnE8q62t6s0I4Ip/R30/E1DodVlBxsznyz4uf/4NU/RUi8NGky
	 RL+avIsXagE1dIWjaELwyStgh9yAjn6xRL3xZQoVZ1uYeysGnms3QaWgxwEEmjqBTw
	 RdhvhmGeOoVZYtjvruyyfpIUsK0Kgm3THT9tRnE7NV5P6VssAPh2xXigyGvC0qPzQU
	 0QaqOY58shksG+rA+jcBNxTc2oflR2trLJHmmuDk2OTtJeuKw3Hbf+ZuGVv/IKRAkm
	 srkgk1pjEMFIA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8721980E76;
	Tue,  8 Dec 2026 14:02:23 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id ADB6625C
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 14:02:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 937BB605E6
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 14:02:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PH5WR22bJY1L for <buildroot@buildroot.org>;
 Tue,  8 Dec 2026 14:02:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6453C60668
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::530"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::530; helo=mail-ed1-x530.google.com;
 envelope-from=fractalclone@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=AEgIcPWb
Received: from mail-ed1-x530.google.com (mail-ed1-x530.google.com
 [IPv6:2a00:1450:4864:20::530])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6453C60668
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 14:02:20 +0000 (UTC)
Received: by mail-ed1-x530.google.com with SMTP id
 4fb4d7f45d1cf-6b894d9a075so4727756a12.2
 for <buildroot@buildroot.org>; Tue, 08 Dec 2026 06:02:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796738538; x=1797343338; darn=buildroot.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=duozjJtOjLUcmYdNhGgPIPtv/hIAfnJBNk3oIwU455g=;
 b=AEgIcPWbNzux/DQDPONURCiK85EOiAkVyR5SGDKYEyBVBc3J6C/uq/C3Gv0G2us+qe
 0BdRg/xUT4HNef+Db9XbfEIJKrpBKp6SQ1jFDqecD9S8WgQzd92nEdV7SkJz+BqQqRyO
 uCBn/X8LSieds+sDNUMsoHCYx4XcoPDHJ82ns98WrX4mJzvNz5fbgMOJDfUsqbjYu+Rn
 VL34kQWE4Jtwj8buRhIgE/PyFoXbToDotldW3Iu4JLD12UZ0/7StywJIUUH66pYOh9Of
 tF8Uy63VVNiLB+X9HCJ8gUn6xRVaJLUOP3eMulR6nJR9Q/8JQiML+xD9SpqLrVKdTtaS
 RgPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796738538; x=1797343338;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=duozjJtOjLUcmYdNhGgPIPtv/hIAfnJBNk3oIwU455g=;
 b=dilzSvWdcK2bQm8R+wFb0vTGngKhw5SrryEqI2yTYiL6jHnKBqIdn+3fmfAtAJDvRq
 OPQajgWI9utZA9OnK81jvU4YKtLoEuJs6NvCnrte3hX5vR+F+kbddovAIKSP3F4fxA5a
 czbV7Q74JuFasvN8ILUljRa9Fi63IR2cWr5uwOpWZ8UdXSLe5/cuzfMX7Z24rfB+SeFu
 ag+O92gh1uV8wfkHFEu+zvLipz8Qau0BtgodYJb0Rg4tpypGrVUZrp7lXh1QSuSiMK2y
 KXm9fr/D8AK+4gyPDSgzyISghTcPYbhsteVrf5hrrCSa7qYNVCfsiFmmuQ7R3kmWMrXp
 gJdA==
X-Gm-Message-State: AB4q+uGB7CRk320dfW1QwTtEPok1JuSpI+StDdCppgAzah6QoKB53Kqe
 XLSuYDPfqTqXAPdzt+Fv1v12OUFOW/bzjNxQ5Y2ZMGNBHcvm9sK0fLSx
X-Gm-Gg: AZFdTZc/HRC3cwfiR3oQM0H3Yvn2AGU24zb6uceeMSvHpLDtggK2mEXIvN5gXvRTp4G
 yzBU6OfgLWGH5FztJPdi/RYpfPxTnErC9t9EJRSxs8Nf9Myz28dR4kYDIpjcpBs50TFmhuUhHzx
 dGqwHlM9bhRshIyzBIPeRVOhHC5NAqHjJXT2ij5B7aYUT/CK6OGUFDjOHYsXwROsmYhgfTpvwTB
 NiN8Bqk+5hsxglevrjRcMgcyNeCAhHj/MnDmEmDy1qw50i1VGZFjjB58NPJeQTgKEtkFi4O83Ps
 li6Dkh1uLDJ5WHiMkCFW+PQ0aFk1UuAmVSOWPkzhy8nOeTbYY2rhBNQYwCvJ0vDpCVKtB14BiyI
 V/EHU7yUZDfP0IfzofZtO3JFiMf56WLDfpPnjywh2P9oGxkODU9jV/JE+z+KnXcVhRlugDL5RN9
 xIOAJmTe/Ogi5ExEsxkJhRWbJLL3UtUIEyE90N1dbK2j0bumvSvBOieROdqac2J40N6mZuDr7Yl
 1SQ7UdRxieAVwrzViAvMF8KNpgroVIjxhhCsppQtd47EBe8jtSVOF7eH7VvIac3CYCxGt6hWD34
 +bWsiiJiJsmhQOeEuWeSoUDH1o9qW4LRNzD4F+TyW6aZHgdXJICs/z4hOHbY3+iqWBBG3zk=
X-Received: by 2002:a05:6402:1f8f:b0:6bc:ab23:9866 with SMTP id
 4fb4d7f45d1cf-6bcc1f30f33mr8378613a12.41.1796738538085; 
 Tue, 08 Dec 2026 06:02:18 -0800 (PST)
Received: from [10.100.0.17] ([102.117.153.51])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6bcbc00ab54sm4171725a12.33.2026.12.08.06.02.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 06:02:17 -0800 (PST)
From: Jean-Paul Etienne <fractalclone@gmail.com>
Date: Tue, 08 Dec 2026 15:02:06 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261208-rock-pi-4b-v4-2-903547f4c575@gmail.com>
References: <20261208-rock-pi-4b-v4-0-903547f4c575@gmail.com>
In-Reply-To: <20261208-rock-pi-4b-v4-0-903547f4c575@gmail.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Jean-Paul Etienne <fractalclone@gmail.com>, angelo.compagnucci@gmail.com
X-Mailer: b4 0.16.0
Subject: [Buildroot] [PATCH v4 2/3] package/radxa-firmware: new package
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

Package containing firmware used by RADXA-based boards.

This initial commit only installs Bluetooth & WiFi
firmware for RADXA ROCKP4x boards when
BR2_PACKAGE_RADXA_FIRMWARE_ROCKPI4=y

Signed-off-by: Jean-Paul Etienne <fractalclone@gmail.com>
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
