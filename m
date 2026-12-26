Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B67FE606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 16:39:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=UZ+zU0W7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yvFZ1hMc
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 915B260703;
	Sat, 26 Dec 2026 16:39:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SoJe49h5M_Wk; Sat, 26 Dec 2026 16:39:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 629AF6063A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798303161;
	b=H3fZG5PTe5EZlb5UekKmhRSA+Du1YkJSyK+bxiXDkTlzeKKimIFk4KgVldff5oeCSsce
	 LMgMtAwZlRG4vY7wct5oW0Hpt4oBFlTUJfhehEQXKuIY8xFkdN0AvaSt0gVZeSD90Vrih
	 BM+43KUmbOXm5z8NGH0hKyqSB3gAXZbwp0JNscjtp7vKd4zm5240OJ4XQMjQQyHRK47Qb
	 sRK/sRssImEfq22/c/t94h0QCXhgwoVJUgd7hqo7UTSsE42yHBjImti5EZt88reCnRTr2
	 HMOfwzxHxneI/XN+PePCrh8yos54vxKJMYXh7CqDDzsi2gy28XrHlNIw0VneheKnYmg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798303161;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=5lXYLfB+mm32M7cnDrubXlgJz2z2ntKelWMwpcsBlg0=;
	b=HUKFOR09znZrlDCHZzdMrIwZN4Nqwmiw15FVVBnCyy8jPCIC0BkoBWuFT+MJ8XXdfzrW
	 4rBTCBGWA5RS/ENHFCkfQqU7e0VL85cABPEtebhDb3jCwzpU8v1Gr6moftOL9+9GegEpy
	 WLn/NtlQIMys2L2JGiMpaXVASbCuWHoBBpmyCKGRbPcaXR3SG/0w9chb22VL34kXH8ZW+
	 MkPG1HpSbn2m8pWZZU81re/2Hzf+K/SJQEFP+uMbQcA009FR2pKfUV+mvNZaC09qwTJaR
	 xsL9D2tBy625XI5+Y1Gis7ajrmzYHM7giHKP2oKKbZkjkNirLfRejKgLxzXOpNbN69w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yvFZ1hMc;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798303161;
	bh=5lXYLfB+mm32M7cnDrubXlgJz2z2ntKelWMwpcsBlg0=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=UZ+zU0W7uSi64aD6qQWHfiOd2ulkbuAl9vmTYKkyInte/WUUhJUECzJrxOdSBGqvw
	 id7N+/lXBfknVns2rS4gjLDqNgBWh72aWSB/j4H/Bz1yMiw7HPlOiEOAHGF9GtGLZi
	 RIv0SEn/FQ4j3u1RXbkdoEigQXB2RWgcuwxo+Y3+s7LUDsNPwmkD4ROYAN4J9uCiUd
	 a2fNwMLDXncYO/J12if56tx3g0R1q7n01kQcuqSM2bt14IfiivmEPA0QFDnTSqxcFR
	 iLaXPYYdlZ+M+UBR47OLyrwXbfcbNvGyr+aVe1bKCuMPPiZ1Z0fSz9m5fqmNQNJjIF
	 Ut47NxlYE4y/w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 629AF6063A;
	Sat, 26 Dec 2026 16:39:21 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9063922B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:39:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 74DB160686
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:39:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sHogNSndNMWK for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 16:39:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 15B0C606A5
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::335"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::335; helo=mail-wm1-x335.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=yvFZ1hMc
Received: from mail-wm1-x335.google.com (mail-wm1-x335.google.com
 [IPv6:2a00:1450:4864:20::335])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 15B0C606A5
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:39:13 +0000 (UTC)
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4a2000d5fb1so21714845e9.1
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 08:39:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798303152; x=1798907952; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/0GQwJ3Pq+W8MPpEpsb2CLbGRkYR8iijCl6W0EI6zo8=;
 b=yvFZ1hMcgIGNOm/TXss/xNYfStwRNaB2Fex8r8cn/4NCkLRKNsNWWinEb7XcM8Zu4d
 eYOZoB5+LASgg5sQbXobH/UtS+YRkbuOGZGkDo/zcE2u9Y39sX6UqrCNpzQotgYxYcT4
 HvxfWmn4DGcXY8eTPz/i47jPJuMxI+6eikkmLZWM/f/6AKXuvcbuFqtPHuDp2awOC4Mr
 F0qL+zIGoCy0sHCDKhiOBvIQ4ejIM4brRNko1JOpJhILfGWNcTLcYFtofx+QRHWTe/8v
 0Et1akl6PMjAnAZIk71vKZgsIkLkOVlpMgCL1WtM5OroUdHvlAGVhBd8DFb2dccmGky0
 qblQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798303152; x=1798907952;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=/0GQwJ3Pq+W8MPpEpsb2CLbGRkYR8iijCl6W0EI6zo8=;
 b=EaWbIhr+va1DauZA01QMebpGGwtpD3a4fOnMzkeV4ll/oG0L+BoouVCgfp2zN3tMSG
 Kah2LNjplq5eV/lcB6KEw0TVXZaX8us7/Vleh3V3guBl01O7zPSzWGxaCM4He/3qRur5
 0zB/YHOi8A5SzJ9wDjKPJkciBv/b3f64A/4hbP0ZJXtTCqnvDi8L6ZWtIHC5CYfkgGyF
 voSGE+wvBVyHWIg2m1ouZm18wR+H8YgFbNcjMJALjW1zks50B5MpGMbB7mURfWjyGRjI
 aNXyR+VmV1YEcpRA61vAODj3luKy/Hjd886PniGZqK7oBt5qIuIH7qBFoDb1/3TnoK7v
 1HDQ==
X-Gm-Message-State: AB4q+uEV50wDTTtidCo0sWqBK6fuAS5yJjGvVr5jC0NuqmO0XMLaK3ej
 x1skfZBLG1nFbQn3pBsD6YHwhTEmAEFIBFy44plFo0NDNK4MLGm6eRRDWwx1Np/x
X-Gm-Gg: AZFdTZcMXGIynGM6AEl/Y2UQp4s/zwG3bUKrKT7TtQ41PC/zaLaLoqT33i3dBtcjMa5
 7VPttubYjmmC3MDoe49qArg7earzXOpRvV4pcrez3iOR5700JpTv0p6GNY9BmKXZd2w3ONBUI5r
 CH1fyxPIgE2NQzcjPCD/d7rj64WnaIP4ASUB6WNQSgDPG4+OfsdXn4QUHkkh5/j84zePDyE4asX
 vAfO4GxG2lC+lqkaZ72a1R7aSC6Xvp5YmrPWf/7OqghoiXxKRbjj2/ctFMWZ4M1SvSGk4gV4QKy
 CrORWvn8OM/DErYm6PkyVhjnbdX/Z3wHSpA2j+Q8uO/B8PUOEkbHXutcA+yqIk/J4na3cIozdMI
 zsDvN/s/rfyHa7SL3mYuYKUtEOnBeBoTRRclGzmUYOcRikFhvwGBkvSkLXs2ijE6/2HYlhXFmTu
 GC1hlyvIPxqxcvqpnDjQQnZ4NjW0LGkv9cGbfMb7hj5GoKGKVE4X049u56aYPT3i7Ohr55YpiAl
 EnNjBVLRqPbY0Th0OoOwpWxbmuQT/NKorIvmtZLmd6QndIT0nVVoSr5W+6yQpjhcxL/LgVQjAdr
 kZI8DCwaU6PXsRuY4t2DfCR5ePQ/LjZ+0gdvsmscYk3R+vGqhyepcQ6rfIx/DDnY0nqKLEVR
X-Received: by 2002:a05:600c:6610:b0:4bd:c1d2:ef1c with SMTP id
 5b1f17b1804b1-4bdcf8c0573mr225701985e9.32.1798303151662; 
 Sat, 26 Dec 2026 08:39:11 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf2a0125d5sm177394965e9.0.2026.12.26.08.39.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 08:39:11 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Sat, 26 Dec 2026 17:38:35 +0100
Message-ID: <20261226163840.397707-15-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226163840.397707-1-angelo.compagnucci@gmail.com>
References: <20261226163840.397707-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 14/19] configs/olpc_xo{1,
 175}: use common Wi-Fi setup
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

Use mdev, so that the Wi-Fi driver is loaded at boot.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Depends on:
  - package/wpa_supplicant: let wpa_cli save the config
  - system: add an option to set up Wi-Fi at boot
  - docs/manual: document Wi-Fi support in defconfigs

Not run on the real boards, a test is welcome.

 board/olpc/readme.txt        | 8 ++++++++
 configs/olpc_xo175_defconfig | 3 +++
 configs/olpc_xo1_defconfig   | 3 +++
 3 files changed, 14 insertions(+)

diff --git a/board/olpc/readme.txt b/board/olpc/readme.txt
index f1110c82cb..2b8d2793be 100644
--- a/board/olpc/readme.txt
+++ b/board/olpc/readme.txt
@@ -96,3 +96,11 @@ Booting the machine
 Once your machine is unlocked, it will automatically boot from your media
 wherever it will detect it attached to the USB bus or the SD card slot,
 otherwise it will proceed booting from the internal flash.
+
+Wi-Fi
+=====
+
+The Wi-Fi interface is wlan0. To connect it to your network, see "Wi-Fi
+support" in the Buildroot manual:
+
+  https://buildroot.org/downloads/manual/manual.html#board-support-wifi
diff --git a/configs/olpc_xo175_defconfig b/configs/olpc_xo175_defconfig
index f4ef283e00..bafa09a611 100644
--- a/configs/olpc_xo175_defconfig
+++ b/configs/olpc_xo175_defconfig
@@ -1,6 +1,8 @@
 BR2_arm=y
 BR2_pj4=y
 BR2_PACKAGE_HOST_LINUX_HEADERS_CUSTOM_6_13=y
+BR2_ROOTFS_DEVICE_CREATION_DYNAMIC_MDEV=y
+BR2_SYSTEM_DHCP_WIFI="wlan0"
 BR2_ROOTFS_POST_BUILD_SCRIPT="board/olpc/post-build.sh"
 BR2_ROOTFS_POST_IMAGE_SCRIPT="support/scripts/genimage.sh"
 BR2_ROOTFS_POST_SCRIPT_ARGS="-c board/olpc/genimage.cfg"
@@ -21,6 +23,7 @@ BR2_PACKAGE_LINUX_FIRMWARE_MWIFIEX_SD8797=y
 BR2_PACKAGE_LINUX_FIRMWARE_MWIFIEX_SD8887=y
 BR2_PACKAGE_LINUX_FIRMWARE_MWIFIEX_SD8897=y
 BR2_PACKAGE_WPA_SUPPLICANT=y
+BR2_PACKAGE_WPA_SUPPLICANT_CLI=y
 BR2_TARGET_ROOTFS_EXT2=y
 BR2_TARGET_ROOTFS_EXT2_4=y
 BR2_TARGET_ROOTFS_EXT2_LABEL="XO175"
diff --git a/configs/olpc_xo1_defconfig b/configs/olpc_xo1_defconfig
index ea7f3df0ef..e1d6c1e0d4 100644
--- a/configs/olpc_xo1_defconfig
+++ b/configs/olpc_xo1_defconfig
@@ -1,6 +1,8 @@
 BR2_i386=y
 BR2_x86_geode=y
 BR2_PACKAGE_HOST_LINUX_HEADERS_CUSTOM_5_7=y
+BR2_ROOTFS_DEVICE_CREATION_DYNAMIC_MDEV=y
+BR2_SYSTEM_DHCP_WIFI="wlan0"
 BR2_ROOTFS_POST_BUILD_SCRIPT="board/olpc/post-build.sh"
 BR2_ROOTFS_POST_IMAGE_SCRIPT="support/scripts/genimage.sh"
 BR2_ROOTFS_POST_SCRIPT_ARGS="-c board/olpc/genimage.cfg"
@@ -17,6 +19,7 @@ BR2_PACKAGE_LINUX_FIRMWARE_LIBERTAS_USB8388_V9=y
 BR2_PACKAGE_LINUX_FIRMWARE_LIBERTAS_USB8388_OLPC=y
 BR2_PACKAGE_LINUX_FIRMWARE_LIBERTAS_USB_THINFIRM=y
 BR2_PACKAGE_WPA_SUPPLICANT=y
+BR2_PACKAGE_WPA_SUPPLICANT_CLI=y
 BR2_TARGET_ROOTFS_EXT2=y
 BR2_TARGET_ROOTFS_EXT2_4=y
 BR2_TARGET_ROOTFS_EXT2_LABEL="XO1"
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
