Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10EF4606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 16:39:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=TUopiIym;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K6HEM9Al
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DDFA160638;
	Sat, 26 Dec 2026 16:39:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DOtugNbMj3Kt; Sat, 26 Dec 2026 16:38:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 4E0126066A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798303139;
	b=BUbYLJHUU/mqw0wwcTn9fW2LjAG0AlRdQ9JNBQdBpizeHtTSbUdSGS9Kab07jSqA2INx
	 zWdiokEbgD80WVQpGCClSId9iivsqwivb/359N85hLXMMK0eD74TWez1WnxTZUJ7BwqOB
	 B2uxMImJ3/rAjZ+uCI3ChSqFD8ZiyC+wqaLn3dI5+/43XuaDA/nrBywH+kB+CiJAkITby
	 jvYwD5Jon9amXtGaPFdGb/OG1hWMcS49rYUcFoFXYF6+txsKzbIy92kLsFYK3ERcpFxsv
	 j9pEZQhuZF30swi5oh0RwIKGr2aXR3SoMdcZs97PnHRoeYoYI0UjokVAKfxT9n5d8Ow==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798303139;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=yDAqWzIY2qE8DCJVmOIjGTomgRXyHJlhW4sKkb7CgcM=;
	b=PhEk4hrocGI86W11fqW6kujwVaf7mIGvf3Z7x3Zmke7S/sVf6sBV8mX7qVtGb+LJJMzM
	 LoZqYwfimCD9a4X7xXeLEG7TEFrudtTOFBN3lYBNM9gvk/Gm3vlvfHm64dm7TsR3qlJfa
	 SgnRP6ZxgIxNOwI/ha8e1oAAct/GGjFo2wouSKE1kJRu3i/ADHStsxBIOJKcneYl0D29M
	 z3PUvHb0W3TWZHapLet6e94eYQHPJWemjSFI8QfwwJ/Nb83cfGxFOS5axvHZZEwxy9CnC
	 PpOxn2rxC6HY2NmU7l2wjPWGPCphpamOW414acXAJEzPN6hATBlpAW/jaNSUHd2ukLQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798303139;
	bh=yDAqWzIY2qE8DCJVmOIjGTomgRXyHJlhW4sKkb7CgcM=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=TUopiIymXlC6T9ano2Pdk+7QBNkO3BjXry+U5KXHwfFIl5j9HUccKWmvdkxd8Ej32
	 3oFdQz+HUCVKq2qVAMFb5OvrkhTI0c5l4rtJUvJIr6qn2vpX3qTI9/Sqgx917azsR0
	 N4wpGDVghq7Otgpm9qMa1vf1CLxwoNH7OS9/Y5eNVY1XuWZVXwYF4g29gQrhA9U1lH
	 QvboWHtbf6lGvvfZy2NjwfqIfppsMXl446LlIkeaGXHJ2QCa9SPST474KWtfCpKYz2
	 ceeEV0eQkViQDaj2RC9FCTYe/z1QZW2OFtb+dvigqI6ZxsEHCX3OSuFi4rFXGtdZ9o
	 surkD/KiAGyVg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4E0126066A;
	Sat, 26 Dec 2026 16:38:59 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 50CD822B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:38:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 36EB64065D
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:38:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id psIcq4oop-T6 for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 16:38:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 07E844063A
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32f; helo=mail-wm1-x32f.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=K6HEM9Al
Received: from mail-wm1-x32f.google.com (mail-wm1-x32f.google.com
 [IPv6:2a00:1450:4864:20::32f])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 07E844063A
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:38:54 +0000 (UTC)
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4bbd2c5931bso26011225e9.2
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 08:38:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798303133; x=1798907933; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mXPWd0m5naoLHQey1r8ufO2MGzJUEPjudbq62h3kPl8=;
 b=K6HEM9AlLkRaOBxRf6s5gXxwyRxG1OJ7LRWoTJaLPz6kkBDPCU5VjKMJo7r+5LboF1
 mz0q5mvtMbk1/i24VGHd0Mszm08LuDuqe2Gd5a62zZPq8vJOROE9S3U1oG2T85KIQ4KS
 QfyWyfijefIkzyJvEq6fma1nzKneJ+F0OniJqUS6ppcGi2wiMwfSQlUgYXrx1R+umzXP
 Gb5ZjC8htrke/hOlbhv9sUNCp4wbwN2vzcxG251CEVzxGkQHsw5X7B9NRsm4e5XpYCV8
 yd2Utql2fZNnekIwIT54xr/oKRWmdD0j0XsS8AjZSzrI1ByDymZZAtU4hsRiY74YwrDX
 F0uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798303133; x=1798907933;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=mXPWd0m5naoLHQey1r8ufO2MGzJUEPjudbq62h3kPl8=;
 b=x0qHejfLb+8Dxk7KhQhIMRNYSL3FQhAd5HckiNH3w7mdMckmTTbZ3R9J1g7jtMIN0K
 Cf1XPg2FzA94WR5VjFI4kwwUV0a05fjaGZdVXMIU/CQ8ajsIDkNmZMIbtNSDNBBIVSir
 J9DzE6UyHl5T3i5LjDohhYM+PgQl8dUdDoWK1LoqMrs1PHJFDy71EJby18G5094Bqmh4
 s93FiqKjvchIZnEE+naVw5i16ip3E3EJ3NALs1XAWOR9ArGGRhihtTOQHvBv4mpF4TMp
 qaIdTn4EqY4eTzbwpT6c3fJXyqiJd1uyV9NZB2k0jox+W2YLPfsDN3nAsQWejSd2pUKK
 rcnQ==
X-Gm-Message-State: AB4q+uH4E3XD/qdlwaYbzzZN58H1dTiJyfeVmkfUdFuy7Isqnh80YFHx
 DqMduopu9DvkJ/VITSrqnqhkky/jpnHRJ0InuDtJptMRhLdkKUEeccVdfG0nFVxa
X-Gm-Gg: AZFdTZetGiaJ1pIunvfEY5Mmmbe5+MJUhmgg75CZgRz5YDb+MtgbpkL0CPs4aNFedzM
 fxYSMrGrYguKXBMHUO4L1Gov2+QmEjsomoFp31f840DOGMrYllyQAV4MJfHppvEjDkOv/VWTyO9
 cDKAOJjmlHB3iKqq6GLHvRnNJyxar7zKzQll974ByMRTJjCUjNuKUAEI6kCuDnp16TZh6/23If9
 8KqSJl22O1KLFPTPO8Oymn1z4mXGM5jbSa+d6Z2QiYWgUZlrj89kZ4FvL/TGHUu4yQeXiONntyD
 DGrmb2KPjA18u0VwMSZAYh7XA21mD7x4HDOQsddL06H419Cg7auSu0Q2C6zMqn//kMyN2lLAPkm
 LZ2IXSwNxcYVOqcib1OTHo2O5JUFrvv87CrPxnKg9VqJ3c1kOHXFgDbKAU+oII8FyPndGaTJbxi
 6KtX5BfjOuZPx20+Rdy1fjlY3TPTzkighk2ztM05AAd0w6G0vrLFRNntWtHzWkgPfAWKRQI7ORm
 6TWdclERIL1iS+ImpskoyijJW4g6Uh8BuhQAXRf4NXhl+zAJc3Xf71R64n9lM8LFtgSSY1/hccn
 zrGo9DmN+gupAUQSeMqN8oY6v5Z3AR4ZioSEFYZVkSbqOcLpmxgz0VtEu/ktVZR5HKBw+8Co
X-Received: by 2002:a05:600d:4:b0:4bd:df9d:577c with SMTP id
 5b1f17b1804b1-4bddf9d58e4mr138269825e9.35.1798303132672; 
 Sat, 26 Dec 2026 08:38:52 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf2a0125d5sm177394965e9.0.2026.12.26.08.38.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 08:38:52 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Sat, 26 Dec 2026 17:38:26 +0100
Message-ID: <20261226163840.397707-6-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226163840.397707-1-angelo.compagnucci@gmail.com>
References: <20261226163840.397707-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 05/19] configs/mangopi_mq1rdw2: use common Wi-Fi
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

Wait for wlan0, as its driver is a module and can be late. Add
net.ifnames=0 to the kernel command line, so that eudev does not rename
wlan0.

Remove BR2_SYSTEM_DHCP="eth0": it had no effect, as the overlay replaced
the generated file.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Depends on:
  - package/wpa_supplicant: let wpa_cli save the config
  - system: add an option to set up Wi-Fi at boot
  - docs/manual: document Wi-Fi support in defconfigs

Not run on the real board, a test is welcome.

 board/mangopi/mq1rdw2/readme.txt                          | 7 +++----
 .../mq1rdw2/rootfs_overlay/boot/extlinux/extlinux.conf    | 2 +-
 .../mangopi/mq1rdw2/rootfs_overlay/etc/network/interfaces | 6 ------
 .../mq1rdw2/rootfs_overlay/etc/wpa_supplicant.conf        | 8 --------
 configs/mangopi_mq1rdw2_defconfig                         | 2 +-
 5 files changed, 5 insertions(+), 20 deletions(-)
 delete mode 100644 board/mangopi/mq1rdw2/rootfs_overlay/etc/network/interfaces
 delete mode 100644 board/mangopi/mq1rdw2/rootfs_overlay/etc/wpa_supplicant.conf

diff --git a/board/mangopi/mq1rdw2/readme.txt b/board/mangopi/mq1rdw2/readme.txt
index fd37f63154..4b31bcc73b 100644
--- a/board/mangopi/mq1rdw2/readme.txt
+++ b/board/mangopi/mq1rdw2/readme.txt
@@ -26,11 +26,10 @@ $ make
 Wifi
 ==========
 
-Edit board/mangopi/mq1rdw2/overlay/etc/wpa_supplicant.conf or
-/etc/wpa_supplicant.conf once connected to the board:
+The Wi-Fi interface is wlan0. To connect it to your network, see "Wi-Fi
+support" in the Buildroot manual:
 
-* Replace YOURSSID with your AP ssid
-* Replace YOURPASSWD with your AP password
+  https://buildroot.org/downloads/manual/manual.html#board-support-wifi
 
 How to write the SD card
 ========================
diff --git a/board/mangopi/mq1rdw2/rootfs_overlay/boot/extlinux/extlinux.conf b/board/mangopi/mq1rdw2/rootfs_overlay/boot/extlinux/extlinux.conf
index c190ff7659..5c00cb4136 100644
--- a/board/mangopi/mq1rdw2/rootfs_overlay/boot/extlinux/extlinux.conf
+++ b/board/mangopi/mq1rdw2/rootfs_overlay/boot/extlinux/extlinux.conf
@@ -1,4 +1,4 @@
 label MANGOPI-MQ1RDW2
     kernel /boot/zImage
     devicetree /boot/sun8i-t113s-mangopi-mq-r-t113.dtb
-    append console=ttyS3,115200 root=/dev/mmcblk0p1 rootwait panic=10 ${extra}
+    append console=ttyS3,115200 root=/dev/mmcblk0p1 rootwait panic=10 net.ifnames=0 ${extra}
diff --git a/board/mangopi/mq1rdw2/rootfs_overlay/etc/network/interfaces b/board/mangopi/mq1rdw2/rootfs_overlay/etc/network/interfaces
deleted file mode 100644
index 89e7d74aff..0000000000
--- a/board/mangopi/mq1rdw2/rootfs_overlay/etc/network/interfaces
+++ /dev/null
@@ -1,6 +0,0 @@
-auto lo
-iface lo inet loopback
-
-auto wlan0
-iface wlan0 inet dhcp
-wpa-conf /etc/wpa_supplicant.conf
diff --git a/board/mangopi/mq1rdw2/rootfs_overlay/etc/wpa_supplicant.conf b/board/mangopi/mq1rdw2/rootfs_overlay/etc/wpa_supplicant.conf
deleted file mode 100644
index b43292b0a7..0000000000
--- a/board/mangopi/mq1rdw2/rootfs_overlay/etc/wpa_supplicant.conf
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
diff --git a/configs/mangopi_mq1rdw2_defconfig b/configs/mangopi_mq1rdw2_defconfig
index 469a45b967..2303786579 100644
--- a/configs/mangopi_mq1rdw2_defconfig
+++ b/configs/mangopi_mq1rdw2_defconfig
@@ -8,7 +8,7 @@ BR2_TARGET_GENERIC_HOSTNAME="mangopi-mq1rdw2"
 BR2_TARGET_GENERIC_ISSUE="Welcome to MangoPI MQ1RDW2"
 BR2_ROOTFS_DEVICE_CREATION_DYNAMIC_EUDEV=y
 BR2_TARGET_GENERIC_GETTY_PORT="ttyS3"
-BR2_SYSTEM_DHCP="eth0"
+BR2_SYSTEM_DHCP_WIFI="wlan0"
 BR2_ROOTFS_OVERLAY="board/mangopi/mq1rdw2/rootfs_overlay"
 BR2_ROOTFS_POST_IMAGE_SCRIPT="support/scripts/genimage.sh"
 BR2_ROOTFS_POST_SCRIPT_ARGS="-c board/mangopi/mq1rdw2/genimage.cfg"
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
