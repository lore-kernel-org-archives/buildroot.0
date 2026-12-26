Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7988606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 18:24:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=PLmDOSw5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fZ1Hrof4
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 862D4406BE;
	Sat, 26 Dec 2026 18:24:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CH09oFfzkFdP; Sat, 26 Dec 2026 18:24:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org AAF37406B2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798309445;
	b=SotNufSbO3FO6GwQbv+v1b7hJtojvI8+JZ2a6twZQL9qX/eHLrvhBhfeh1Ma8aCA9zGI
	 GSFr5bDqIddfJBkb0dPeAi+TD/h6MPAF49ZugRNtgl6FuNtz+ZFirHEmP3/6WXl/9tWtS
	 TjBw9/9fpVbtjpcOdHWDLJlcCAnPiok+W0JmmeOYm7alMakmnrR4BkoNC4+nXnkbi3EoH
	 w9Zurclvqv8HKEBajgw8JT25nFaeBsXrPJ5ESMLP45ZAPWciUuZUSrwODqSTpODupB2Fi
	 Y2DVc3HwK126MukNI1hE/lQ6VSUqnnEl+3OGl2xOZnz/APWV/2avuJL3YJxc/3GUmUQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798309445;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=mLvPEicHsqyYz78xIcicp4jzAl/CEI7cvpw0y7DxXOc=;
	b=Llq9qGTdUEVKXKEQARJ/uWaMUxzrcBXEhtTB24bVxqHLNFh5xZBqCZ/E0/AMl1l50WZ2
	 5mJt6F9f6pcXWn6naeLomxOOjk6ZSRa8Y7LV4CD31bPkM4o6eGXSe5kJDv84fHL5SngHi
	 QCruhUBkndSthaiJOq76I2vvnAF9eihunzZheRrpdLNzRJl6b9IrxRPLrKB4Osj190EDk
	 v0TzIjGcCmWjRkZ/5Zgw2Ya5m7se+fxb4WJa0UCpYmmkbcrY7co3u0VpNkTgXZ7RQDZ+N
	 L2A4PgCZPL+oEF5Xpq0qrLKFkvLmkMfVHEMMNJopk8fo8XBq/oZ6zgAP0It1ZlAOA/Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798309445;
	bh=mLvPEicHsqyYz78xIcicp4jzAl/CEI7cvpw0y7DxXOc=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=PLmDOSw5ob1pqvjqpse/oYih3h618cv6p2jlBBGGfQmaY7zS9X0EExDEyylo0EL7K
	 Yc/7KQDx67z6hSWFPppUSh0gFwBEGfBKdNKhLjUNvfZWr5pYIb5AAaBHV21T0RR4ET
	 6cV97aSfXz1QN1TCF7yj+vGGoCjC1ohFKqu20LWRcaxFHMyZ625qb4B6NXfrhKY7dF
	 1eL62/QOVnynzVCBVsBT0cdSC7xaR049k+UGge83L/oAKcYg9DHodpcIznVql1Hm0v
	 GTgXmsBKUI86bj5cwFxv3ahQgrppXKl80PkLnJGHG7sAVMz5lsDBs2cISoILVX9BtB
	 ScVxk5leDy7ww==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AAF37406B2;
	Sat, 26 Dec 2026 18:24:05 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 9F61122B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 18:24:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 85BB780BFF
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 18:24:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oVJu48cEkyPB for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 18:24:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 631B980BED
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42d; helo=mail-wr1-x42d.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=fZ1Hrof4
Received: from mail-wr1-x42d.google.com (mail-wr1-x42d.google.com
 [IPv6:2a00:1450:4864:20::42d])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 631B980BED
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 18:24:00 +0000 (UTC)
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-4f15bc78ad7so510645f8f.0
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 10:24:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798309438; x=1798914238; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=F4Vm7zMHPKcjUIhC2TgbuUbDVA7ik53UjHGD2bvFASE=;
 b=fZ1Hrof4egNXlvTloNKzWe/3NYT8xh8xFTnAh1lpFXniExy3YzIWGsL7TYa3uGQUQV
 QNT88FgVHdOhjB5B8TCE2lKXlkaA6NDFLqJW4LsiW0o5ljwWX736DktCHOgZl8/Xkhxb
 88mdCgsAudryox6DhlycAaeVxyHvsoLqvvxP08bx1goddam5pj/lhXDzhUycPEoarL2i
 1/u9ac7NbJIwyRAufxvphlny8AOrVXz20rzW4CwH8dXWp8pO+3epPtOOun1ZUNp0cEzU
 zjgQj/A+F+VXEj7B/j5bXyLhEZb6llZp03zj4kBVoZmBXnuiWsKk44HtqOvHRoUTVlEb
 z2wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798309438; x=1798914238;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=F4Vm7zMHPKcjUIhC2TgbuUbDVA7ik53UjHGD2bvFASE=;
 b=H/18opVk2fQKXnpxWbE8KWpWR4oa0y1h+pWIQVMcoZdVjtn9Qna3P6Qeh9wbiiQmT1
 xxbgybsfVkOCrAQOGv+SANWwDqR35ttfC+VpXstZMP4lchist8jJPOSJx5R24wE/Js/w
 WkiZPmnrBAGzWJXrkyRuOdcubTID2QyqcIrg66arqjpfAOzM08p6dTONI/79pR0Pe2Us
 j6rKT16tPNRl70RwUfMJYJPvzA2HOilSKi3FZMnmRTChRPzrtoSMiZ3mnprvjY88FdlL
 sZHArqmCZkZKo0OU/+qwraEV3/XxPOgWf+ockXleaEdSBZbGIxch4kT5D73nOBUwIQAb
 GQcQ==
X-Gm-Message-State: AB4q+uHJ7TmItmVMKNQGDB++U26a9idjZQFkAoEGR3yJUIK8PerIZ8Ns
 rI6LnDmJgVNQgJxtZid7xc9CX7ONdu9ldWXPgiD2s5NoK2JRxcv1QnoJ/icPgjbY
X-Gm-Gg: AZFdTZeQ83/Ld13ecOTu2g94rBjuprjnZ+v2baCO2phDXnUWzrAd0D4FTuByKyeFVjO
 dEJ0BxwTx49L5+dNBaHO6bUsKuESxMHPcRWNVOg1mHP9fm2+7iaIh2VOaJn6X/favP0lKL2JASn
 6zgFggI5DpaagLfcivvR1U+5HmMjNm273x1GkxeEFUQZWg2pY92FreFI4LZN7TN7d9cnR8a9F/l
 dVYj6pTFsPX2dW1CczzPkudxW06HcXlSKQsgyFalcTkIfMGsceSJomWh7gKeKWP85bOJshCbpuy
 QlY/IDgKjKnTBSgK0Y85ZoJsCbOTM/tmRw6zV2shGytcMo5ku9Bsfzmeq5x+K/XTUrPMjsr6l7b
 lZ7c9rTzYQRVEYTmdJ5YavmP6F6hQnB0EkpzjQvb4i8bMDQCd6odplyrfQ78Tp8Fgg6A9E//nL1
 VOOKss4tnOhwgEmaaRnqpjUYb3w38vaty5YT0FOB+SxFznlsxL1RU0FO1XzdvkJrR9DXUW+sMnS
 mRDuwWhjh33y3EGWBvl/Pa6IRh5020BxuRW/crHysXmvf2shiQyhBMUygjbq9gVHZwWzNwZQCFV
 ONVages6mxv62Y7H/KmAZhj7Fgz9gGae7dyEfVBBzArmirE05jl5jQ16YXgECjXUtQ6JI3zD
X-Received: by 2002:a05:6000:2f86:b0:4eb:b9bb:6c48 with SMTP id
 ffacd0b85a97d-4effe8b8679mr24082622f8f.33.1798309438502; 
 Sat, 26 Dec 2026 10:23:58 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef56b43259sm47872303f8f.30.2026.12.26.10.23.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 10:23:57 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Sat, 26 Dec 2026 19:23:22 +0100
Message-ID: <20261226182332.679010-9-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226182332.679010-1-angelo.compagnucci@gmail.com>
References: <20261226182332.679010-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 09/19] configs/warp7: use common Wi-Fi setup
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Sergey Matyukevich <geomatsi@gmail.com>, Lubomir Rintel <lkundrak@v3.sk>,
 Julien Olivain <ju.o@free.fr>, Kanak Shilledar <kanakshilledar@gmail.com>,
 Jan Kraval <jan.kraval@gmail.com>, Kanak Shilledar <kanak.shilledar@axis.com>,
 Damien Le Moal <dlemoal@kernel.org>,
 Michel Stempin <michel.stempin@wanadoo.fr>,
 Jagan Teki <jagan@amarulasolutions.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Fabio Estevam <festevam@gmail.com>, Bert Outtier <outtierbert@gmail.com>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use the common Wi-Fi setup described in the manual: the board connects at
boot, and the network is added with wpa_cli.

wpa_passphrase is not needed anymore.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes v1 -> v2:
- none

Depends on:
  - package/wpa_supplicant: let wpa_cli save the config
  - system: add an option to set up Wi-Fi at boot
  - docs/manual: document Wi-Fi support in defconfigs

Not run on the real board, a test is welcome.

Superseded: https://patchwork.buildroot.org/project/buildroot/patch/20261226163840.397707-10-angelo.compagnucci@gmail.com/

 board/warp7/readme.txt  | 9 ++++-----
 configs/warp7_defconfig | 3 ++-
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/board/warp7/readme.txt b/board/warp7/readme.txt
index 39d845bd32..9ffa0025ef 100644
--- a/board/warp7/readme.txt
+++ b/board/warp7/readme.txt
@@ -107,10 +107,9 @@ To boot your newly created system:
 Using Wifi
 ==========
 
-# wpa_passphrase ACCESSPOINTNAME > /etc/wpa.conf
-(enter the wifi password and press enter)
-# wpa_supplicant -iwlan0 -c /etc/wpa.conf &
-# udhcpc -i wlan0
-# ping buildroot.org
+The Wi-Fi interface is wlan0. To connect it to your network, see "Wi-Fi
+support" in the Buildroot manual:
+
+  https://buildroot.org/downloads/manual/manual.html#board-support-wifi
 
 Enjoy!
diff --git a/configs/warp7_defconfig b/configs/warp7_defconfig
index 5fec15d4ba..d8969bf9a6 100644
--- a/configs/warp7_defconfig
+++ b/configs/warp7_defconfig
@@ -4,6 +4,7 @@ BR2_ARM_FPU_NEON_VFPV4=y
 BR2_PACKAGE_HOST_LINUX_HEADERS_CUSTOM_6_12=y
 BR2_ROOTFS_DEVICE_CREATION_DYNAMIC_MDEV=y
 BR2_TARGET_GENERIC_GETTY_PORT="ttymxc0"
+BR2_SYSTEM_DHCP_WIFI="wlan0"
 BR2_ROOTFS_OVERLAY="board/warp7/rootfs_overlay"
 BR2_ROOTFS_POST_IMAGE_SCRIPT="board/freescale/common/imx/post-image.sh"
 BR2_LINUX_KERNEL=y
@@ -17,7 +18,7 @@ BR2_PACKAGE_LINUX_FIRMWARE=y
 BR2_PACKAGE_LINUX_FIRMWARE_BRCM_BCM43XXX=y
 BR2_PACKAGE_WIRELESS_TOOLS=y
 BR2_PACKAGE_WPA_SUPPLICANT=y
-BR2_PACKAGE_WPA_SUPPLICANT_PASSPHRASE=y
+BR2_PACKAGE_WPA_SUPPLICANT_CLI=y
 BR2_TARGET_ROOTFS_EXT2=y
 BR2_TARGET_ROOTFS_EXT2_4=y
 BR2_TARGET_UBOOT=y
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
