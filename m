Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E79C606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 18:24:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=nmjunWRm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C5UQCSaN
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6EA93607A0;
	Sat, 26 Dec 2026 18:24:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id i4S7wutDIH-D; Sat, 26 Dec 2026 18:24:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 0B05C606CC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798309457;
	b=qXQ387RSvoj3rHrcU1nM+AliJhtq3iQeO9kR8c4g8HTrm14cOjY72NIM/M3AXncjiYmh
	 6+rh3pY4VUoC4bnxvzIKVDWDz/p+LT3kLVKXtYFWv1VU9J1ZhLvXRNwYXZqT9qCybmTt+
	 /M/eIlUCvqDTZ2lepWY64y55FTBdU9uMRnxxy/nzpQPCk0jg0k7DRMDafOPF9bqDDo5OK
	 dalmR5iKep3Od1VY5LEd25bn3fH61xmU7I9J2Nevbs4AysbK/9ZUNrCw4ZU4ja9q+r6C+
	 Pz8gqIyFdsyAa+noVyqmtMb8DAd6OXdeYX/cbzgSC1DVcBprbjpnPeKVrMBb9LbSEyQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798309457;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=aKKipycUHVHhou7Id0yadQwMHu+KubsoI1DOJOE02Yw=;
	b=tesf8iGYVyIY7IwhrNw+xb0K5Cpd60iC1ZXpcgcKtSCYC8xkckf6tuyJIvCJHM5pMXeo
	 8QrQOEFAt3VvsmWoMZ5tepBmcXaf2UmRhSgOrOLWXOdK0CnqWeD66nSnPzlleOEgb0Wfw
	 IMVhTQiRjHDfoLuNjAGnsraVmkXpMXCB8iJnP+wApKBWusSe+qFbqrVw9z8yJTatoQ/M7
	 27AuDukQP8YJisY9ZbFQ9sUqGwLBDLRSrmfwvJv60neoA/0T5xEKm+TXWBKQo4nsFcGIa
	 NSvEYGxTZ3XyZM4CY7ID7CCL2v1sa1/f7fF4dEmbfzAKlPWHv7PsTR62o4qLkxIJD5Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798309457;
	bh=aKKipycUHVHhou7Id0yadQwMHu+KubsoI1DOJOE02Yw=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=nmjunWRmg3EcvqUDNnTAqShjvxI4wOOkHq3ttmaTvsx52PJ71tZWMcBZuK3lu5o9z
	 7WAF4HjCtQKLst+uF47iwYAJR6yz88AaPPCZhijaVWfbmob3DJ0BimliDR6gNIH4Zq
	 tmMFIupIwPATePGPjWINyWWTJ1Du0J/bF6kudeuyb3lu51dSCVfcfVLHPh3iKpFW9C
	 sIMEDLpBk4bfB2LTQonXbhSUtefqd/huOXYBPFMFdhpU8yB+pWZqcZxKJ7f89/Vv34
	 arcKLBQDp29i71kxUsl/bdOOJKqnXj9FNjBTKNQ7VJevGqjJ4QSPYv1NkR1zuMU0Lu
	 HnuS4GObTixlA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0B05C606CC;
	Sat, 26 Dec 2026 18:24:17 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 862A449D
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 18:24:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6C1A680BED
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 18:24:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xRpuhgV10OGa for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 18:24:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 5730080BF3
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32c; helo=mail-wm1-x32c.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=C5UQCSaN
Received: from mail-wm1-x32c.google.com (mail-wm1-x32c.google.com
 [IPv6:2a00:1450:4864:20::32c])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5730080BF3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 18:24:14 +0000 (UTC)
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4bbd2c5931bso26276365e9.2
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 10:24:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798309452; x=1798914252; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MxEqOTmI1UtaVJ8LQ8KnE7EdMbiOjEr377pHRvpS908=;
 b=C5UQCSaNhvs7oyTQXGnLuhaQ2UmRLUtWPkk8vITFjvm1dTr4gm5GrtntrGlhDAY+lM
 bY6IpEJ1UhMfx02mZkBgqNs3gWAB6Bn40FD+uhcr/F5mKHuj1My9k8YXyR/wQncFnD9a
 14A1iVQG2Hm/mkbPQ6zz58vTbJaPZrGEMjNO/s2DxfE3A6l0e1hKGndNRXGZwSCFKO7i
 276F6NRKxEMw3Acbm27sydCzVS4yGsNF2G6DYMKu6I9R1mDGZ86ISNk6nG+avkzN+qHu
 FrAeB9GXDpC/ggWT6hNiH9A5xo+ESlrJYoQQeBx19LMdwZc7fY/ZzzQ84BktxrU6XjOL
 kDBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798309452; x=1798914252;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=MxEqOTmI1UtaVJ8LQ8KnE7EdMbiOjEr377pHRvpS908=;
 b=z19Vshy1KUNvfcz/yuOQaN/cVs/yWHSx0gQIFbeX5kJw6L/w1JZu8VKhRApy73rhqr
 XiitbnI060DExUQaH8zOyX539XwSFDf9YUTbA3hAC74paq8zi+TV3HnGQsx1JOEQYbXe
 GmTDYJJsufQ0KgDiHclqwpo3zP8otlji1IICJaFxRO5M/chgp4LlOPf8mkmhETXkJrSA
 /l5wdi5L4VxceVkma6ZnehyEt08vZ2ws7Mm8E8r08gZKBVIVs8OwdWhQWzo6PCKt99Qa
 rtNrKL/OEWLIpJj1pOM6HmtnVgMR9NZzxMRjfWwFtUB4z+WpyoT89M7IHv0aKXo64U6t
 YN+A==
X-Gm-Message-State: AB4q+uHoaao7Wt+2sdrg7gIVeMdEEPGpD9aUrA7C2RCg0xbxY3h7H4gS
 sWwK+0EWCJeIWgKpga/psT7LldhRBrEHyMclcc20fsiy/AipSCe57WSDI7TpS+OX
X-Gm-Gg: AZFdTZckMf8OPfuTBWz5fBMl3UbzFH33ESNf8uzFwBs0sIXWJL9yDi0/zvJ0njQnSTL
 eRLACxIILbsfOUk3wCVeo5FVvHRjLBfeB6AMS4tYlct/Vb/kSUc8fd1lYJQFcTqZavyVjLtWtTr
 gr8EH4p/uHWQNpzn89O6M8E+gH3pEjG4/9aaDl36BMJ3iZuPscSx592vM7JMwbEnAeD1k4btJ98
 Xp8F1mbXyKscBaMJJHUSaufaKQwPQzgZX2OepURMpXi5sQ4O6f/4ZDSF7dpOVhP9TOsIAeq9600
 b6oUBTTwtEasOW/b64CZzkprWOD71j2NrAcGphLje5OK3Jur7N3spv8S+2OEqD/zAjTGyDMeqgJ
 pqyjJxAWFt5GlokE44WUd9SCNVp0S9gDQpoI3buxwm5tfmo5YIFSY6cVoU4S0usUNm8oAjSi3xV
 Cs4zMzhPZIg818rHM0ZGsGnR3snj12J+hJX4Y3w8ccadsQYdsfMZN0QoRBZx21TF9j3wiH/lgOs
 /pfUWy3+AoiPeSMJGioJWk3koxdaYFEssoq7pxIMxgWix0gp8Hml+QJSMI9CD3CfaqVBsTl3TK3
 QOtQavCS531xx2VptAh3a2ZVt+6NIh4yWy40TYuKgsypRxG9Frcbk/8tLrUD/NwNQIbcz1k2VGp
 WOK4rjke9TvrR5MgClz4=
X-Received: by 2002:a05:600c:4e88:b0:4bd:bb06:c60b with SMTP id
 5b1f17b1804b1-4bdcf8bea84mr268437415e9.8.1798309452142; 
 Sat, 26 Dec 2026 10:24:12 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef56b43259sm47872303f8f.30.2026.12.26.10.24.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 10:24:11 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Sat, 26 Dec 2026 19:23:27 +0100
Message-ID: <20261226182332.679010-14-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226182332.679010-1-angelo.compagnucci@gmail.com>
References: <20261226182332.679010-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 14/19] configs/olpc_xo{1,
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use the common Wi-Fi setup described in the manual: the board connects at
boot, and the network is added with wpa_cli.

Use mdev, so that the Wi-Fi driver is loaded at boot.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes v1 -> v2:
- none

Depends on:
  - package/wpa_supplicant: let wpa_cli save the config
  - system: add an option to set up Wi-Fi at boot
  - docs/manual: document Wi-Fi support in defconfigs

Not run on the real boards, a test is welcome.

Superseded: https://patchwork.buildroot.org/project/buildroot/patch/20261226163840.397707-15-angelo.compagnucci@gmail.com/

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
