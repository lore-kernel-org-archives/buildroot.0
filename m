Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2709C606A31F
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 16:39:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=VKtmPp3m;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wCZ8n/vj
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 04A4C80C17;
	Sat, 26 Dec 2026 16:39:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cnUpymb1eNFQ; Sat, 26 Dec 2026 16:39:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 1AA1580C1E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798303141;
	b=pW16fBdB6WP9VUn3yeUYfw6GQcP1ag+1Z3CrEQ06kOBVlXxFsnGXbBWkeFrVirUjrQf9
	 hmkQkAS+fZH/6InADz2B+3TGu1paciObDjwZ8gXiIb09P//Da3Q94mPjgBVQe8r1rWJyy
	 PggLDx2lFbGKCDI18CI0BLmTa+Y2aE3hQmMejmSMX1CcQIL4823L4OIWT9OT1bau8HL9f
	 bu7Y6cy1MxOKh4vLyd2fgT0x0H0JVB7JQt/bgFEFfPdJ9FhJkYJdFJjLqJRjp7NFOWBpu
	 Rgj7HCwMK785dDL+PkRvwuwnvfOqFzNR5IaXt9z80LjjeQ/lEjvfKSUB/CPFIzNniCw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798303141;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=8zL8OrbxjBOR0wWl9iR5LJyXM9lFZ2194g9nyyiX0ps=;
	b=GQQsJIqsEkw3fYqtm+4HGpRduHnwIQQfImC24T8CmzzvHabenJRsBDTDGE2qL2x99J8B
	 QwnnRR+dZ4ktOjZIFlkJZgF6WuBd7GjbeMdCvtIuuivAG4W5Yg/HS3RogBga1G7g5KpNn
	 a1zcSAjbXYfSTHKEQ9PGRw+dhwJNHsJzBw3fAvm001RyIXr9vuCU/NoUJBDZmHy+QYNt9
	 L2F8Yor+GEVQYDBXeGQ11YJOuAyzetN+Z3wQG8zcPyy6q7/37950CmlKAe+Lt063gWJ1A
	 3XOXDtrhe1iWt4bECt/7WAQTbUwi0yg2Cbk7KlBc1uTLe3Ww5Q63bKOVg0ftqdU4GOA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798303141;
	bh=8zL8OrbxjBOR0wWl9iR5LJyXM9lFZ2194g9nyyiX0ps=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=VKtmPp3moosG0tqhMMY2tNPtm40S4vBYiN3HNduYodPrs/lsiIta0MjwtVnCwuwLv
	 zq6NNVcbQCtrcPTR6l0D4oQVJd9lxtvgTROPpvnZJ9ubeC3vlNT7/UzemSV2aEnJ2q
	 w4RTfaX47Eop4HupomknncZ317rwHWf6OGBtJmrgO5vA60kZgAFC/AiZ3Kgec/aFcf
	 5IDSZHVZWzSQa0v+5P3EyBVeb02jF95nMjweKp6DV2ZbCEWnpftVHKYQtn31lrgpCN
	 2dKtoCyNJiey7OyRdadaoI6x3AlJczSqiVftHZDSxJNep0MRyjkXh95xZPxwismk+C
	 9UjlKXeMrVVtw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1AA1580C1E;
	Sat, 26 Dec 2026 16:39:01 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id C9B7D266
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:38:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id BB25A40354
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:38:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XnyvbAkfxpEz for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 16:38:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 929A74063A
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::335"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::335; helo=mail-wm1-x335.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=wCZ8n/vj
Received: from mail-wm1-x335.google.com (mail-wm1-x335.google.com
 [IPv6:2a00:1450:4864:20::335])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 929A74063A
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:38:56 +0000 (UTC)
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4bdc46187d0so28221565e9.3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 08:38:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798303135; x=1798907935; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Zg3HGhwGmxB9HQYbt7JK9zbn3Tmb/NAjkt2P2s1Trbo=;
 b=wCZ8n/vj2mmF7ZU13J960yhiEJCLy6N8kaTriYQfzvzkFlhRXzGeLTr8JhhrxJIzXA
 7/XUs3HwbdxjoJYbwaUuG6fTCtXDNxqt9e6lqzauj6fqfM12yXuQWBO+RDZbMCui15xz
 YwnRY6pHzIFvQtkGhBnugZCOaAbKj1V7bmKd7BlkvipWgVUHZlU8fTyzPBP8acoe3CRB
 K8xTsw3ql+Du+BqC6jk2iSfHzBVBBgp7p20dsL+sMEwQ3GPN+4YAFYXMNFEdjrjfopDT
 uxU+BF/8fDyRAO2n6lJ17x7l+YLwYBXK/ajt6Xf9XfQdBkESJSXH7fCFrwcYwEYxnBVf
 1YuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798303135; x=1798907935;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Zg3HGhwGmxB9HQYbt7JK9zbn3Tmb/NAjkt2P2s1Trbo=;
 b=VOxpKDUDaVTF9mf4sFaFWwt0XNX8ilIoGcWiB4wy1WcgG2J97e/yRWEDH/2zbD/CXw
 VFXUN1iyE768BwoABtpysD5yHDT30Fv+RyNJ7zfOKv7ykT+PxJpu9G8WwaHQ0jLPjTQf
 XT5LS2e/gnTKVEysBkugWOI47Gq/xf8Iwfsy6KO2YFSK6KNYdCtFpouLd23btjTPdz24
 1wEVoQwpa1ac14FwL/p0+EE0DTvyGFddLExwBclg65MjwzE3mOBrF9qYE8VLtLaTZkeM
 yLBb5B7cBfsxrG8Xqpap7lEljJ/QCFoPMi02lPKS/JZMheMzkIkVwQoOaN7Xz9SF0cee
 +VwQ==
X-Gm-Message-State: AB4q+uHG9Vnlz9SKNmgspyknQFDO+K6xTt6XsH2fQq2iVRpHNJD8/WgX
 fKVLmyjWkb4mpysQIOJ6c+HPNlBVjkAvd3NyV1wL9PsQGXYjC6l7jGzxWuqqhbiI
X-Gm-Gg: AZFdTZfW3Ob2XbfQR/GZneQ1ly+I28HDt8bAom2ShopQS3O0ps/pGBZeiZfWZQFIo04
 PtfVdzQqripZ7IKuIvq5ai6nahdAmxdhh59Wa16BRYGKn7uggltnuyM6MAnCvWCvITPcnDkOLM/
 klvPbyEcjhOSqoT2a3qutxrR90fMmwJf86u6lUvfaKLARQDtLQjE+mL2FVSdcJ5BeE9tBdnLfot
 VPvfr5W8pR0tHsvVyIUN0llbtxqiI0hVDZf+1VRMhaOmdPgLy33q/nFiOQXGWHo0KXw4ohD+Rsf
 j7e+oD6y+Gz36M87bMypL2f3KCATEMWNBAkQKLb/iZUBsSZZmeQBowXGkgckTavLyZMLnW6/Hsc
 DFlGwapZuIa2Rjgta3Idtu3CS3Fk9HiSMxQTxDL9jsY5qKErUcS0jlwPO+QZVEw34Ta2LygieqS
 3FLuIf9xFdCcakHZAbaoKmG2GR8VwcVb6MBD7vtWLf/sG7l7P3pKawEjjJAPOC6qOGy+NiquGYG
 CVn6khO28lZCTZPQ+p5B/LCFVLjo5ZgQY55QIiPw7QjPwS5FpYP9qHQ+odN6JEW6G2TaXntX9Oy
 fzdZg/8oeXha8YBtbUej71DxCSG/ZP41yRiPliz4vyST6ltr7VK9Np4spB3Nj7NFZ+XNleTC
X-Received: by 2002:a05:600c:4e91:b0:4bd:a2ff:c0c6 with SMTP id
 5b1f17b1804b1-4bdcf8bfc73mr224058375e9.32.1798303135251; 
 Sat, 26 Dec 2026 08:38:55 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf2a0125d5sm177394965e9.0.2026.12.26.08.38.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 08:38:54 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Sat, 26 Dec 2026 17:38:27 +0100
Message-ID: <20261226163840.397707-7-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226163840.397707-1-angelo.compagnucci@gmail.com>
References: <20261226163840.397707-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 06/19] configs/phyxbe_tess: use common Wi-Fi
 setup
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use the common Wi-Fi setup described in the manual. The network is now
added on the board with wpa_cli, there is no file to edit before the
build.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Depends on:
  - package/wpa_supplicant: let wpa_cli save the config
  - system: add an option to set up Wi-Fi at boot
  - docs/manual: document Wi-Fi support in defconfigs

Not run on the real board, a test is welcome.

 board/phyxbe/tess/readme.txt                             | 7 +++----
 board/phyxbe/tess/rootfs_overlay/etc/network/interfaces  | 7 -------
 board/phyxbe/tess/rootfs_overlay/etc/wpa_supplicant.conf | 8 --------
 configs/phyxbe_tess_defconfig                            | 1 +
 4 files changed, 4 insertions(+), 19 deletions(-)
 delete mode 100644 board/phyxbe/tess/rootfs_overlay/etc/network/interfaces
 delete mode 100644 board/phyxbe/tess/rootfs_overlay/etc/wpa_supplicant.conf

diff --git a/board/phyxbe/tess/readme.txt b/board/phyxbe/tess/readme.txt
index 0bc12867a3..f45ca612ed 100644
--- a/board/phyxbe/tess/readme.txt
+++ b/board/phyxbe/tess/readme.txt
@@ -67,10 +67,9 @@ must already run the network_adapter firmware of esp-hosted-linux
 from the same commit as the esp-hosted package, as the driver refuses a
 firmware of another version.
 
-Edit board/phyxbe/tess/rootfs_overlay/etc/wpa_supplicant.conf, or
-/etc/wpa_supplicant.conf once on the board:
+The Wi-Fi interface is wlan0. To connect it to your network, see "Wi-Fi
+support" in the Buildroot manual:
 
-* Replace YOURSSID with your AP ssid
-* Replace YOURPASSWD with your AP password
+  https://buildroot.org/downloads/manual/manual.html#board-support-wifi
 
 The MIPI DSI display is not enabled in this configuration.
diff --git a/board/phyxbe/tess/rootfs_overlay/etc/network/interfaces b/board/phyxbe/tess/rootfs_overlay/etc/network/interfaces
deleted file mode 100644
index ef4b2be584..0000000000
--- a/board/phyxbe/tess/rootfs_overlay/etc/network/interfaces
+++ /dev/null
@@ -1,7 +0,0 @@
-auto lo
-iface lo inet loopback
-
-auto wlan0
-iface wlan0 inet dhcp
-wait-delay 15
-wpa-conf /etc/wpa_supplicant.conf
diff --git a/board/phyxbe/tess/rootfs_overlay/etc/wpa_supplicant.conf b/board/phyxbe/tess/rootfs_overlay/etc/wpa_supplicant.conf
deleted file mode 100644
index b43292b0a7..0000000000
--- a/board/phyxbe/tess/rootfs_overlay/etc/wpa_supplicant.conf
+++ /dev/null
@@ -1,8 +0,0 @@
-ap_scan=1
-
-network={
-        ssid="YOURSSID"
-        scan_ssid=1
-        key_mgmt=WPA-PSK
-        psk="YOURPASSWD"
-}
diff --git a/configs/phyxbe_tess_defconfig b/configs/phyxbe_tess_defconfig
index ce436dbb8c..b58e8ee752 100644
--- a/configs/phyxbe_tess_defconfig
+++ b/configs/phyxbe_tess_defconfig
@@ -10,6 +10,7 @@ BR2_TARGET_GENERIC_HOSTNAME="tess"
 BR2_TARGET_GENERIC_ISSUE="Welcome to Tess"
 BR2_ROOTFS_DEVICE_CREATION_DYNAMIC_EUDEV=y
 BR2_TARGET_GENERIC_GETTY_PORT="ttyS3"
+BR2_SYSTEM_DHCP_WIFI="wlan0"
 BR2_ROOTFS_OVERLAY="board/phyxbe/tess/rootfs_overlay"
 BR2_ROOTFS_POST_IMAGE_SCRIPT="support/scripts/genimage.sh"
 BR2_ROOTFS_POST_SCRIPT_ARGS="-c board/phyxbe/tess/genimage.cfg"
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
