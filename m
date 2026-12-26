Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFBD6606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 16:38:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=EbrLD2gZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gXl9iRyL
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C0AE26062A;
	Sat, 26 Dec 2026 16:38:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6LswM4PHkZLK; Sat, 26 Dec 2026 16:38:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org D25626063A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798303137;
	b=kyr8x+4ZauILNyp8C5JaR2u+/R5cqjohvjR+GBiG8nUDDPW7UZus3xU2HwNTaycq+uxb
	 THA3yLvtxLIi09DvCuG6sHBDKHmUoebcLNGnMOkPofcEGtErFkuIzSGFkRCQ+aK1EXy/+
	 j3iWvdolv4VN3HQ0tdafBjoM3YZ4qJ1/KMLtdUPT1BpPl022QBsEkEup219fi0Uhm11Dx
	 yAUbY+PZJUPt9EbMfIX6RHzKcSwQ0oJSKVLtngvdd8iy+kGgqy4svLCNNifOjPXppM4Kp
	 /wWa5bUmDnaz8JmemjcSQ6zhAY4XEalT0Ar5Jif9yHiX4DuW5xf95U5v1n/9nbfQRCw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798303137;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=w0aZZFYVNBaNwDtsy+vf0ocHGJ/OqQJeFO3beAtTd5Y=;
	b=ZRRJZMS8U3kB+cwK5cRzNIJyloCc56LIIy1h9ITpi+p08eammm0ue1HRYLq8tNfCKc5o
	 f7BKVY4I0IqHnG0BIjdgV0HslderASsya2+REyDhZk7J1V11CEMvlJQfy5qDzV73hre9n
	 faE/3XT0NwBFRQ5G2F7PyjKwK9LM0/cLNKu6PrQP8Nrp2Lbb1P9FULs/TN6Bi/fI72BVP
	 rsljeAWpuW8G4qyhpAyMU6OUYpXIzunNl4nvnSrQ0EcfokSPpDDpjBIRbDdSAHhp1aZDj
	 upb6tjQUefNVR0Y6JEL2ipR5C9u1ZK5EuF2s2aBPdAtw+fA762XA4czTJTYyNWTTgtQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798303137;
	bh=w0aZZFYVNBaNwDtsy+vf0ocHGJ/OqQJeFO3beAtTd5Y=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=EbrLD2gZEWa4xZ1UC95Kq/u1YZjVW4G+9OXssyxVEPjTxI/AMd7zSN3mjNZllD7Af
	 Jq6Pk5VvfDEHri7/4XG67KTpC9YVcpV8bIKk1p3pP76pxCCvqy7BG8l1FJ71RZLvpe
	 vo2k/sO+miD0CR8WNf0OjU4oz8hJIopJzgaJjtjOVeH68F92zjfAxQRDzDfZaefQ/m
	 01FRbw5y9DjdK328qGDAK6AJawz1k3gMD81RbFSUGsnFR/dmUDc4Jk+qdWRKbEQo+v
	 6+y0Zlak8gq6g89jysEBKN+zS2kUMwVfry7Zz5rjgBlyeRh6+HSaIqSR/T/kXVGJ5u
	 2xdRSaLARJbJg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D25626063A;
	Sat, 26 Dec 2026 16:38:57 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 28432266
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:38:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 19A134009B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:38:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FJbdSMYPsms5 for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 16:38:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org F316140082
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::333"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::333; helo=mail-wm1-x333.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=gXl9iRyL
Received: from mail-wm1-x333.google.com (mail-wm1-x333.google.com
 [IPv6:2a00:1450:4864:20::333])
 by smtp2.osuosl.org (Postfix) with ESMTPS id F316140082
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:38:52 +0000 (UTC)
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4bdc46187d0so28221355e9.3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 08:38:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798303131; x=1798907931; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=iI6vdkNP7abmbiHNIDeouzbnbjIUC4GI5xosRuj7DvQ=;
 b=gXl9iRyLzFNr7SiFUkJBHf4AEN+DOOqm5Tig8OMP++bTSCX685aDcVZHnVzPSnNtQt
 6b22sLOuA6mX8a4pY4PK+WVns3wrdFHCqRUAEbPL/zH1M0uQYG7UuqutEN5V+4YUEtbR
 +k/1i5v0YzKO1m5K90b3DpeGsNSim6TuLgYkqW7tQtv4032zZPmoQWrWsRifhRvpndBy
 XsZoTFQCr3Iozx6yOt8mp8Z0fMs40LcZSavovCsR8KxFZtYgDRTK7/AJvapbzxwrpoPl
 ZjD0paG5cXkVynXfgxWZzTJmw10P/HcSUA3KWN6pYsfCFsOf6AEBPJI8LhfUVz65DwED
 0CZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798303131; x=1798907931;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=iI6vdkNP7abmbiHNIDeouzbnbjIUC4GI5xosRuj7DvQ=;
 b=14BkuI+rxO/Q+8uqYHxNFUY7rcDEkID2eCZinCpJj/xs+p3ZL3XJzW2ntOLezrmGHF
 /a/Z2xqilzQzIM/QcLBJ/bSv6+Bm77TkEj93JKemMETaQ4WAdjFTzMglBN1FfifMd8zW
 WZpUl7fofyULYMkrfvRqXWFya3AGnnuqh0tRR1pSE+s03qp9pa+w3K02BeNVFvNTHNI8
 0cL5XMgAT+vIahODR1RcIlwRuFqTo9MF3D4YiMscrBn61yB8pJbByZZ5PPIHAVVHBOIn
 OwUnW6emd2uv18DxAn1ToKcIQrbALsj7Hyl91Cw7UTJUk3XMdYp6JMH/nBKwFmTeC4oY
 Xgnw==
X-Gm-Message-State: AB4q+uHxQlb4H3rO0ZvumYFhhZTSWIswND/4uKK8T7H7LDvoRBsYLeFp
 V0Hj9iLsJue8b8+z25IvyCd4uM7boNYXjPLt1i7x05v9m7a2Gbgmv1eYy4WLIZqh
X-Gm-Gg: AZFdTZduzRUv0CQFDh+6BjeAI8wolnYxi0ZSd6nqUGWhX7jNZm5KujjirGO/ir3bl4a
 d/xgUFoI9Mu34Hs4jB96jqZNNXF59xlT52nKnd7GMuWIgUZLbBaWKkYl+mNdS9L9SoQz2HJOr6A
 bhjuD9R2dR215xLZj9UF2B/8/u0P5J+6zVYYcQppspuJg+EJVyt9yw9Sfvk//inh9te72m0+tYF
 mfcYF6NW5MeYD4sjanNmdVJGWFhtR46quFSn+S2uWTPYiyanWTvjVL1wikvJ6va1z86+cV3hBT/
 5Vp1oRQmNkHktvBR4dSo7HJnC6Hibb3kQDKHt2b8q91SJXgvpDnc/R/QONonjugg4txt0OjLWcs
 KKIBQ4/edCJbG4ueNsk/3Rhqcfd0iO13YVplAl5vIwq5fYl+IKFzQp3Et41ztvtRKlz7BPJireU
 0ej9vTvJLZGpFDEs7E6pUfomk2INMBal0SjhISIIX9ZnO7NzeLWCBjmue9ytXDL8fNLWlcLA0/6
 2suYnpcdqZ6ZRK8HWJi08iiSSlmjFJfDqUkVD5G1y7lDOmon1fb4fDipnCUWIV5qesEml0QEJYy
 22e2euvmJwBvNqo0f6OpLA87O/MTv/kFlYgC0E+9dA+90wnyJb4iVj8PpGDcNRDtqPYHbawT
X-Received: by 2002:a05:600c:3b8b:b0:4bd:be32:98b2 with SMTP id
 5b1f17b1804b1-4bdcf891323mr223891165e9.9.1798303130841; 
 Sat, 26 Dec 2026 08:38:50 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf2a0125d5sm177394965e9.0.2026.12.26.08.38.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 08:38:50 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Sat, 26 Dec 2026 17:38:25 +0100
Message-ID: <20261226163840.397707-5-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226163840.397707-1-angelo.compagnucci@gmail.com>
References: <20261226163840.397707-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 04/19] configs/sipeed_lichee_rv_dock: use common
 Wi-Fi setup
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

Wait for wlan0, as its driver is a module and can be late.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Depends on:
  - package/wpa_supplicant: let wpa_cli save the config
  - system: add an option to set up Wi-Fi at boot
  - docs/manual: document Wi-Fi support in defconfigs

Tested on the board, with the interfaces file still in the overlay.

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
