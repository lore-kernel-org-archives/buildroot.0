Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26F23606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 18:23:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ftnBrtRA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hK2p5zAv
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 039FB6060D;
	Sat, 26 Dec 2026 18:23:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Bx2v4XMy6aLi; Sat, 26 Dec 2026 18:23:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org F131E60631
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798309430;
	b=cjbu2Hyg5+7jXRh2J5sg7pXS7QHrHxhe/XMmn3x1e+wmwWj2JgkA+IqkmAHHnPvbbnU9
	 DqZAXBJXpfof85mTqX807+zCyYMwpUHDEZ7+eD0qDOswdwh/3SX4aw7//IFJ6BifBkx4K
	 i9nhlQSqninZTw0yZwwGbWgIzzsCtjcrZcZMlJi3fw2XcaXtrPEPDzUa5QDlnaHKBPVHl
	 RXVugC5qkR+FFybSAqAyc7Oo5y9JZlP67lwQdAtjoA8NQUhuZBl7QodJTA37fDLQuaUCr
	 0Hh1flUsmZXwG/GpycA510cLj5MiRViOdYmYYPxOOCEVkAEvkVMO5jpgxrFXnOBdJqQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798309430;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=VzCYQMFcaZWIoIrLjwDdk2f2036Wcq3BFHmboZ/85fg=;
	b=DnwQZCOfg3TtoFX432Cugx+YwdHE2FOTt2YP18eWOJ9YWd2KUmGt6yX6MzUbIpaP4NYJ
	 wjaCprJ9EJz9U6AU9IjuYdvoIYiPr7IAr8oVnQJiKcr3agdBpqfeERrehoRNho9dw0L3C
	 vAHxTNLIX5fThWpUvi5lJbL0YYE578unJQDmtnbHQBNUDJ4ePFdJ/CPXFK6eANzr6PO0y
	 eoaUJmDzPON9JLTDLChbZNE/zDBcQnYJV5rq5mivkWRYvsZby4eklVhMGc/2wcPeuHwaO
	 T8wVFN2b2AMOn+EYSlRA1jfIg7VZevugWeF/e8sS4psXhte7Ol9QKBiI0dRJ6odf8cQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hK2p5zAv;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798309430;
	bh=VzCYQMFcaZWIoIrLjwDdk2f2036Wcq3BFHmboZ/85fg=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=ftnBrtRAOeKOQYH2IV9wrqvohKgNWDJ/ylbxL2ErBwJK6vINO2C+bb7lxQEnb/t0P
	 clOBM2OlBDPLX6xZZE5Yk8yCmLD2d07aoqAjps3bpYSXWUJq6iiZQJqr4O00K6NJ/n
	 XR8UUcXhmLSmpNiVpYi5Qr1m2pAr2PWiqND+PMhHEgZGjYXyxE001JBEGWbwF89x1i
	 u/wImFat22R19hqCFu1IKMupxIq7UxDeoMNlrnHHThG28Ahn/K7wjVaUxaoKV/pbCE
	 bSLXB6E8XA7CfC9Qo3YQj5secbVO6mYf8W93Ojy6kHUMNVD4Lwt8LE2Yn1KSEZfwLb
	 goxjs7GwFUSuw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id F131E60631;
	Sat, 26 Dec 2026 18:23:49 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 272D922B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 18:23:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0C0646060D
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 18:23:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MglNwiUrZOBN for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 18:23:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org DA3CF60631
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::431"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::431; helo=mail-wr1-x431.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=hK2p5zAv
Received: from mail-wr1-x431.google.com (mail-wr1-x431.google.com
 [IPv6:2a00:1450:4864:20::431])
 by smtp3.osuosl.org (Postfix) with ESMTPS id DA3CF60631
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 18:23:47 +0000 (UTC)
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-4f15e363f36so747891f8f.2
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 10:23:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798309426; x=1798914226; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=K1Ixdnh0fruyRu8n4vyGNmEb+sqSyscospP1uFVgR+A=;
 b=hK2p5zAvcyjrGc71iGX3a0Mhk9y/vH6rD/BOnsOxY+cNuQ7nB6YwsKmLJz7pGDhecl
 jfhhqcPsZO1WYK93oGbb00fcRpveJbPZWBx2ZrUHZbDjORYX900mdBSJJFg/6edtgaWU
 cATmXduybNSfesFoIdeK3TEl8d8oQdW8jck5wNqbJ9/ufM5cSDUYsMmT8egB0dj7KCpE
 8ODpRRZ/gN8U8EM2JjZ4MvX22v09cswbOeZO+lDxqY6R36NvoEAKlUpYZHCjZ1dIJgGY
 B5t+E1/IKKB4xP9SYt/91nTeuRC7YPIp+JRgc8ZmQsbcBMeJzm4m236r/CONoKg7shRh
 jX+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798309426; x=1798914226;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=K1Ixdnh0fruyRu8n4vyGNmEb+sqSyscospP1uFVgR+A=;
 b=bq/lOIHZGyJP0GEaH9EqfuAsndNDduw3/msY+4dCrBPZDUxqLBuiI9GeQqPaCCIWyi
 BfOZumWVPbaRJpUGBHQy3/PpIweCl5+Ny3Kkh/6d4WWSdcIGb+xQbsVIS1oWEAci7uuA
 mTB9eCmwXuVFWhl41TUXJS+3sMzAC3mGW6p9fNY8qCb7aJivyTX/Zwhp93J2S6R2Ys/D
 rgpEcTPiIRE5QqLbmULUN5nOSR+PsONoYaIP+K29R1+50bhg4rnWTCsLZm4qwMbvzJY7
 sJUhRVZMHiw4Oo+xWWddmx6AUzrY2kUDgSAi/GEhlA6cycEN73VlLTtrjltgpf9KLjRh
 fDFA==
X-Gm-Message-State: AB4q+uETUZU6kfX/Liq/04Yj8r99d9Ni2RccWykDjaGjTkqapkLTnd9z
 FJ3izXZWe0wVT7Cdr1mHwnV882+xLl5siHqZdL1FgbqwA5fXoQE7PhB1U5FJUS/k
X-Gm-Gg: AZFdTZdgqtYkEemIQ/DbUoq0TDIWSoS7hTgEhFoXWZpYSARR37xy4Lv/Dvkmby/BbUf
 rcw5OD25WPDHbI/4VnqHLJILbx+qgc5YM9p+BK6kLYSu9okbmwb6UbcCCcQkXa5/x2J0Vcg64U/
 nzKK+vJTw80iPelmCSSW4qhks8ZSFEGqJjVymn3Hw6xpSKIAvLWAI6vmtHPOKdOjhHoi6swTnu8
 v8DHs/RVjqxS7xxz7PXmC0wExbmNhzHBK/6r3c/UqI1HcS4GJEurVTt9FkFYybGpEEe7wpB2+GE
 LW8p2TECrsOPKXRbSFZk/ZIv2U9mBCUm5FdIkJdnKiQCSIPGoOiS33rppu3Lf7wscQ5jhO2FFFP
 qgYgHJ36FY1Ih05jg8Y5Gk90/m1zN6wWWW3P8PA/b33g3qbtferDR4H+pidjJQ6mgKphwN3o29c
 SjwLzX4zsQQlYXxjGFc/X9OYYT5VSERESluZMr3EJr0woGhsmmrAPLXac1/bae7/lG8FMV3evYk
 jbwAc46oIaIKTKD59Inv7kpVls8H0oXOw7BlS8ZE8AzX44Oq6bgd7b7PbWx8QJmPYij4Tpxao8E
 FxgUpC6V95gFI9cdp5Nr+p6S3GUKjSES1JkVJkXDkEuCnkj3u0gfI+52f/YttgeZ5AOb+qo1dn5
 FgjQxHtWEdBbP/S8iE8c=
X-Received: by 2002:a05:6000:220e:b0:4ef:f933:e492 with SMTP id
 ffacd0b85a97d-4f00e1d5c7cmr26111069f8f.48.1798309425653; 
 Sat, 26 Dec 2026 10:23:45 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef56b43259sm47872303f8f.30.2026.12.26.10.23.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 10:23:44 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Sat, 26 Dec 2026 19:23:17 +0100
Message-ID: <20261226182332.679010-4-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226182332.679010-1-angelo.compagnucci@gmail.com>
References: <20261226182332.679010-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 04/19] configs/sipeed_lichee_rv_dock: use
 common Wi-Fi setup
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

Use the common Wi-Fi setup described in the manual. The network is now
added on the board with wpa_cli, there is no file to edit before the
build.

Wait for wlan0, as its driver is a module and can be late.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes v1 -> v2:
- none

Depends on:
  - package/wpa_supplicant: let wpa_cli save the config
  - system: add an option to set up Wi-Fi at boot
  - docs/manual: document Wi-Fi support in defconfigs

Tested on the board, with the interfaces file still in the overlay.

Superseded: https://patchwork.buildroot.org/project/buildroot/patch/20261226163840.397707-5-angelo.compagnucci@gmail.com/
Superseded: https://patchwork.buildroot.org/project/buildroot/patch/20261226113637.2904687-3-angelo.compagnucci@gmail.com/

 .../sipeed/lichee_rv_dock/overlay/etc/network/interfaces  | 6 ------
 .../sipeed/lichee_rv_dock/overlay/etc/wpa_supplicant.conf | 8 --------
 board/sipeed/lichee_rv_dock/readme.txt                    | 7 +++----
 configs/sipeed_lichee_rv_dock_defconfig                   | 4 +++-
 4 files changed, 6 insertions(+), 19 deletions(-)
 delete mode 100644 board/sipeed/lichee_rv_dock/overlay/etc/network/interfaces
 delete mode 100644 board/sipeed/lichee_rv_dock/overlay/etc/wpa_supplicant.conf

diff --git a/board/sipeed/lichee_rv_dock/overlay/etc/network/interfaces b/board/sipeed/lichee_rv_dock/overlay/etc/network/interfaces
deleted file mode 100644
index 89e7d74aff..0000000000
--- a/board/sipeed/lichee_rv_dock/overlay/etc/network/interfaces
+++ /dev/null
@@ -1,6 +0,0 @@
-auto lo
-iface lo inet loopback
-
-auto wlan0
-iface wlan0 inet dhcp
-wpa-conf /etc/wpa_supplicant.conf
diff --git a/board/sipeed/lichee_rv_dock/overlay/etc/wpa_supplicant.conf b/board/sipeed/lichee_rv_dock/overlay/etc/wpa_supplicant.conf
deleted file mode 100644
index b43292b0a7..0000000000
--- a/board/sipeed/lichee_rv_dock/overlay/etc/wpa_supplicant.conf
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
diff --git a/board/sipeed/lichee_rv_dock/readme.txt b/board/sipeed/lichee_rv_dock/readme.txt
index 048ba64d26..fd1d0f9d35 100644
--- a/board/sipeed/lichee_rv_dock/readme.txt
+++ b/board/sipeed/lichee_rv_dock/readme.txt
@@ -16,11 +16,10 @@ $ make
 Wifi
 ==========
 
-Edit board/sipeed/lichee_rv_dock/overlay/etc/wpa_supplicant.conf or
-/etc/wpa_supplicant.conf once connected to the board:
+The Wi-Fi interface is wlan0. To connect it to your network, see "Wi-Fi
+support" in the Buildroot manual:
 
-* Replace YOURSSID with your AP ssid
-* Replace YOURPASSWD with your AP password
+  https://buildroot.org/downloads/manual/manual.html#board-support-wifi
 
 Bluetooth
 ==========
diff --git a/configs/sipeed_lichee_rv_dock_defconfig b/configs/sipeed_lichee_rv_dock_defconfig
index c82d27888f..382975e5c1 100644
--- a/configs/sipeed_lichee_rv_dock_defconfig
+++ b/configs/sipeed_lichee_rv_dock_defconfig
@@ -5,7 +5,8 @@ BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_RISCV64_LP64D_GLIBC_STABLE=y
 BR2_GLOBAL_PATCH_DIR="board/sipeed/lichee_rv/patches"
 BR2_DOWNLOAD_FORCE_CHECK_HASHES=y
 BR2_ROOTFS_DEVICE_CREATION_DYNAMIC_MDEV=y
-BR2_ROOTFS_OVERLAY="board/sipeed/lichee_rv/overlay board/sipeed/lichee_rv_dock/overlay"
+BR2_SYSTEM_DHCP_WIFI="wlan0"
+BR2_ROOTFS_OVERLAY="board/sipeed/lichee_rv/overlay"
 BR2_ROOTFS_POST_IMAGE_SCRIPT="support/scripts/genimage.sh"
 BR2_ROOTFS_POST_SCRIPT_ARGS="-c board/sipeed/lichee_rv_dock/genimage.cfg"
 BR2_LINUX_KERNEL=y
@@ -23,6 +24,7 @@ BR2_PACKAGE_BLUEZ5_UTILS=y
 BR2_PACKAGE_BLUEZ5_UTILS_CLIENT=y
 BR2_PACKAGE_WPA_SUPPLICANT=y
 BR2_PACKAGE_WPA_SUPPLICANT_AUTOSCAN=y
+BR2_PACKAGE_WPA_SUPPLICANT_CLI=y
 BR2_TARGET_ROOTFS_EXT2=y
 BR2_TARGET_ROOTFS_EXT2_4=y
 # BR2_TARGET_ROOTFS_TAR is not set
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
