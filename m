Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53C78606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 16:39:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=QPCTxvtG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=INsUMs3k
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2B89F6068A;
	Sat, 26 Dec 2026 16:39:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id orQ7LBZKllaz; Sat, 26 Dec 2026 16:39:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 21AC660631
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798303146;
	b=V9HF8phyjFGgY9VxWagVv/uk3RzHxS+MXORtvsJ/TU7AB/9vRX0lWMuq5kFOjO5af+aw
	 3vs4moCSvzVs6bQYIFwrBlb0Kykp+vt3u4XRKExHMdFAvDLPnsLLNporqX/FfoUhH2tTE
	 KPvzVSAip+Tj856WlsYZEVu4zazlQxwJDnA7HIlUdbSTz1trw77dnIN02pmdrSOxRhetG
	 beUGzFAFW+wq7p7VuE8ldALPMNlsJCWSAi4gwyd04lPclnpTgKfwKXJOWdUZ1EJb6oFzG
	 GUlsr/X+zhlfGGzZ2AQHowtmsKcU8xknwuybxsVbWSoS214nl9KJu7rAr1mVOf3DW5w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798303146;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=J4GPzU7oHMz1bW6teMHgVHsmUYkEKHPDAW0L10GYlUg=;
	b=gb7J3OzQvKLPRBsll9BGDai7yixMwrMnTly3DJHCb7qrEjf4uDBAQlImZlUeD7RFll3C
	 TrVTqIcLJG8qpgnBCOeDL9cf1bCwtFvHeoX6wF4QPQKS6G9bE7bGgiz8mAtEYJAJaPkXi
	 OhIOG/Jv9wZpJY/bLxCbrnYkUFSDKrkmYWvdB5CIQgzfKOAMsUMIX5RbShVQlBF4PJWDN
	 pp5IVm7xwqNb+SZzdnldK2SEDtLTd8eAeH/vQEm0BqxAG2WjnxfkMuppJf12iOvZPFgRM
	 Wh/d5JbmUMGgLQq8Riyhu8KYOcQRYfnfEUDdZHHiVZjfHDp4IXabJcVCp71h3/ovCcw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798303146;
	bh=J4GPzU7oHMz1bW6teMHgVHsmUYkEKHPDAW0L10GYlUg=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=QPCTxvtGHJK2xURXSxBOU8M5p4mPM/DLcJu85bNOs/727S3syvtTU/dc7sxBt27ny
	 BdgkVJwMRf8VETMCF/MQYAMsqHpG6EqVrp3jgQbJ6ucApUZxYoI8kUj1439zSmMJ7x
	 ia5y4nRHhDoDZOybguPG0Ep/4AKS03IqtRsKizupjcGYhQ8F7b+GRSTwGZ58PEDtev
	 8wXS6R8/BHziT+a7NXU+PSd73uNTyTeMVto0IGkVCAWxAay15veP5DMoKJyicK+5NX
	 E1C7ZPsc5gbeLBMbr8cGxWqzU89iNbsn8uSh1cLeF1h3J/DNpZZT88Sq6ISz/nLbTG
	 DXl5/QMv+XLfQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 21AC660631;
	Sat, 26 Dec 2026 16:39:06 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 0D3DD22B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:39:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id F3111400D0
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:39:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vhDRtzWVQul4 for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 16:39:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org B8F5E40082
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::336"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::336; helo=mail-wm1-x336.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=INsUMs3k
Received: from mail-wm1-x336.google.com (mail-wm1-x336.google.com
 [IPv6:2a00:1450:4864:20::336])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B8F5E40082
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:39:01 +0000 (UTC)
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-4bd97590eb2so33988185e9.2
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 08:39:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798303140; x=1798907940; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8ieFpS0YLc7j0HKaILG+46awZmSiTqA4M13Qzc81DZ8=;
 b=INsUMs3kZ+omMMlhTNlnXnb/dUeWEVYMMxetgB/uXRn+1JKYQooPk9mH4ja/lrZX22
 ZpXiC6g8eho7/FM/XganKhnVs4U3LPwD80HP4e9xq9cWw1gxrOzqfJ9uU1NVAMWX1jAz
 R+H1YZtx9bzJkKsnv6zT/zw+jmD+FGghdF+vQ2n7XPzR7d2puGv3quqxFC28UdzKLQ+0
 dxXSDhPfazoYtSYc1YQcIfoSMvonsKJzJiKPYX21HD0s1XB8hzLIoeZeaQAVMUxY1EDz
 eDjjZEjd13a/noAMjU9gOMWyb1+2aRnmd0QW7oCeOXixMexHIvUGleDu4YkisBpWEeak
 uNOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798303140; x=1798907940;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=8ieFpS0YLc7j0HKaILG+46awZmSiTqA4M13Qzc81DZ8=;
 b=J0CXHJhTJFhskXVCRpQ/HOpqSXc/KLeW5lFAPcIFxiFlSUcfHIulKVS7kGlED+5GwS
 PYri4DBzmXPkExBpmZriDvkxmoQgdxwQHdhl+z2GnPjSML+XrSu6ZNQwUfeXzEO21B9k
 dDKRrz7xNMLFL29+jMcXCFMrWpwpoPOz3UQuO1mY4lubC9oUxhjokz28RvUHZ0vjmSpX
 lvBkH1rVueKN6Z4BtMUyhvOA0zDmgNvDQymd33zNxyFZyGA36nuH9JMFuCrYJHpWrxFF
 cfkrSouR/csihd86FQlGNzb+E94+CManNoKx+n7sOwq2RG8AnZt+VnuaHwTtowa3p6vw
 Kgjg==
X-Gm-Message-State: AB4q+uFvZfnAKV6Ws0oHzty5lVn6L7oWtLFw9NYmxXfeNEckdvP+TsVS
 wug5HR3cb7oBw9oEcHQHe1Lbpb137/hEYD5VYgTpkbd0gViqglq80f4vThYHyo5M
X-Gm-Gg: AZFdTZfH7sRtPgzr+MhMtXkci2Eky5fz/teQe1kzR9Gfr4sNEe97w7vtXWXKO0bpc6T
 rstanRXwtCzYfM087lhDoj/ODeI9jphMaauZTMSu8aqHpMNvXiflJw1i/xroLazf1+vbMEIu6iw
 dLeGQxTjhhRYtMG4r/jJpXrxxmQ88v6XnH1doYnZZVwEoC6v8iGl654iNcFiFsN/HPk/Qje144V
 EdIilHhspDHOaL64jjH3glgPa6cYilvfnukF+KNBHwumFF6gGHc9Q4p7bKmh+lDNfpBb9O6bI4X
 OLyns+X0bINXiPZs1lIr/MTYAwnIxSsBotFw7hsW9Uzq3W0CLFcdjMVZmPal6p/Pb1nWhenfsah
 nk7XlHk6N97WG+1Bo5iUtopOlwkjM4f32fPU/4M0zEiLD08G6BN3seT3yiDaue2uuKixyEhAAru
 gWiuDiM7cTYVNT3Y0/XwVjrdfPy9FUrdWqbpltqgs8X3U7kz1Q7usK24vc6ThvPxCe21iuyorHJ
 6JcTwx4OeYaqzJ1Ho7hsaWa9rT4iOA1s9iRCNHO6dUMSPFwdp+LINz8ZYKDgIaaovIZgGJZt8nF
 0wwo2y4TCLNZhB0Jduq9Rec14BrH5SK5iRC22cOI07XwP0rAIT+orhNhiO9sga6KtUpy+LVa
X-Received: by 2002:a05:600c:34c3:b0:4bd:a4e3:a6bb with SMTP id
 5b1f17b1804b1-4bdcf8be5cemr249884845e9.10.1798303139652; 
 Sat, 26 Dec 2026 08:38:59 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf2a0125d5sm177394965e9.0.2026.12.26.08.38.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 08:38:59 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Sat, 26 Dec 2026 17:38:29 +0100
Message-ID: <20261226163840.397707-9-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226163840.397707-1-angelo.compagnucci@gmail.com>
References: <20261226163840.397707-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 08/19] configs/imx{6ul,
 7d}pico: use common Wi-Fi setup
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
Depends on:
  - package/wpa_supplicant: let wpa_cli save the config
  - system: add an option to set up Wi-Fi at boot
  - docs/manual: document Wi-Fi support in defconfigs

Not run on the real boards, a test is welcome.

 board/technexion/imx6ulpico/readme.txt | 11 ++++-------
 board/technexion/imx7dpico/readme.txt  | 11 ++++-------
 configs/imx6ulpico_defconfig           |  3 ++-
 configs/imx7dpico_defconfig            |  3 ++-
 4 files changed, 12 insertions(+), 16 deletions(-)

diff --git a/board/technexion/imx6ulpico/readme.txt b/board/technexion/imx6ulpico/readme.txt
index 7eab3f6b86..8262bd63c0 100644
--- a/board/technexion/imx6ulpico/readme.txt
+++ b/board/technexion/imx6ulpico/readme.txt
@@ -59,12 +59,9 @@ To boot your newly created system:
 Using Wifi
 ==========
 
-# modprobe brcmfmac
-# iwconfig wlan0 essid ACCESSPOINTNAME
-# wpa_passphrase ACCESSPOINTNAME > /etc/wpa.conf
-(enter the wifi password and press enter)
-# wpa_supplicant -Dwext -iwlan0 -c /etc/wpa.conf &
-# udhcpc -i wlan0
-# ping buildroot.org
+The Wi-Fi interface is wlan0. To connect it to your network, see "Wi-Fi
+support" in the Buildroot manual:
+
+  https://buildroot.org/downloads/manual/manual.html#board-support-wifi
 
 Enjoy!
diff --git a/board/technexion/imx7dpico/readme.txt b/board/technexion/imx7dpico/readme.txt
index 53197d458d..cd61bf745a 100644
--- a/board/technexion/imx7dpico/readme.txt
+++ b/board/technexion/imx7dpico/readme.txt
@@ -113,12 +113,9 @@ To boot your newly created system:
 Using Wifi
 ==========
 
-# modprobe brcmfmac
-# iwconfig wlan0 essid ACCESSPOINTNAME
-# wpa_passphrase ACCESSPOINTNAME > /etc/wpa.conf
-(enter the wifi password and press enter)
-# wpa_supplicant -Dwext -iwlan0 -c /etc/wpa.conf &
-# udhcpc -i wlan0
-# ping buildroot.org
+The Wi-Fi interface is wlan0. To connect it to your network, see "Wi-Fi
+support" in the Buildroot manual:
+
+  https://buildroot.org/downloads/manual/manual.html#board-support-wifi
 
 Enjoy!
diff --git a/configs/imx6ulpico_defconfig b/configs/imx6ulpico_defconfig
index b8d713c4de..0a130f2dde 100644
--- a/configs/imx6ulpico_defconfig
+++ b/configs/imx6ulpico_defconfig
@@ -4,6 +4,7 @@ BR2_ARM_FPU_NEON_VFPV4=y
 BR2_PACKAGE_HOST_LINUX_HEADERS_CUSTOM_6_6=y
 BR2_ROOTFS_DEVICE_CREATION_DYNAMIC_MDEV=y
 BR2_TARGET_GENERIC_GETTY_PORT="ttymxc5"
+BR2_SYSTEM_DHCP_WIFI="wlan0"
 BR2_ROOTFS_OVERLAY="board/technexion/imx6ulpico/rootfs_overlay"
 BR2_ROOTFS_POST_IMAGE_SCRIPT="board/freescale/common/imx/post-image.sh"
 BR2_LINUX_KERNEL=y
@@ -19,7 +20,7 @@ BR2_PACKAGE_LINUX_FIRMWARE_ATHEROS_10K_QCA9377=y
 BR2_PACKAGE_LINUX_FIRMWARE_BRCM_BCM43XX=y
 BR2_PACKAGE_WIRELESS_TOOLS=y
 BR2_PACKAGE_WPA_SUPPLICANT=y
-BR2_PACKAGE_WPA_SUPPLICANT_PASSPHRASE=y
+BR2_PACKAGE_WPA_SUPPLICANT_CLI=y
 BR2_TARGET_ROOTFS_EXT2=y
 BR2_TARGET_ROOTFS_EXT2_4=y
 BR2_TARGET_UBOOT=y
diff --git a/configs/imx7dpico_defconfig b/configs/imx7dpico_defconfig
index 3fbdb898a1..c52b4b024d 100644
--- a/configs/imx7dpico_defconfig
+++ b/configs/imx7dpico_defconfig
@@ -4,6 +4,7 @@ BR2_ARM_FPU_NEON_VFPV4=y
 BR2_PACKAGE_HOST_LINUX_HEADERS_CUSTOM_6_6=y
 BR2_ROOTFS_DEVICE_CREATION_DYNAMIC_MDEV=y
 BR2_TARGET_GENERIC_GETTY_PORT="ttymxc4"
+BR2_SYSTEM_DHCP_WIFI="wlan0"
 BR2_ROOTFS_OVERLAY="board/technexion/imx7dpico/rootfs_overlay"
 BR2_ROOTFS_POST_IMAGE_SCRIPT="board/freescale/common/imx/post-image.sh"
 BR2_LINUX_KERNEL=y
@@ -18,7 +19,7 @@ BR2_PACKAGE_LINUX_FIRMWARE=y
 BR2_PACKAGE_LINUX_FIRMWARE_BRCM_BCM43XX=y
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
