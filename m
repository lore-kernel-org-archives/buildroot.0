Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57048606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 18:24:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=h590NC3h;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C5Pb9HWK
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 30DA66066E;
	Sat, 26 Dec 2026 18:24:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wEtTltnWWJcr; Sat, 26 Dec 2026 18:24:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 280DA606BD
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798309442;
	b=mcByxIDlJJc77Qn67i9C8h4pYzwzu7zJ3R171kZIS2xD6RQf6TgR8rieyPEdF0GobqJm
	 H+n2hFVJxp1RLRkZrh6WM8C4Fe9q9L3rp5cAzY9Ov/pAa3szVJYwO/ktolPNnMUNPbrhQ
	 W3KAKjGwy0+Yl1B7fSL+db1xPCLVb6pZUfkb4v7r6ujL0sHXaQrKodr/YiNWq1pYq1LZI
	 xlp42zBawfERnqhZ202llIw1+E7d+/7pvWh9oE5UJVHQwJ4v6hqeLukFXrPaFqh7Ty5Kc
	 hcubOw9Z1GH5Lp5ZywTRZJV1ZzHiBF6e01xO9fHTs6J8vtoBhTQQ+RFmncaP1kNf6HQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798309442;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=6Wr4l9cOWKJ+XNICjns5thDHfz1Z0LFatenluiNWS2Q=;
	b=ZmSrhcQjknJ3kEH/q0hN0ybUxILh7ulA7d4muv1sjhG8nc3w5RJoRdrhKT3VCpC1Awsj
	 NkoBPgYjfbGSHZzYsv6MiGprwv+cnI8oadhCxAd02lrl4yZVcyVMNwJ5bhmUPFvTNSVTM
	 tFbIFYtXa7w5xqa5XwCxi+jkGqxOn5S9isLaQgeMuYNxHTWh5XdSB0YePcLxGtmPQ/gUt
	 QQFpe9UYPd674bSiJaS30jTKWILa8MIfdlU7VxERa3l4Kosw/r6vmbobY/4XKzvAtubRk
	 oAiCKh8ky4oGu7OKWSzMIVUhMNujXjb+5e/cxJPlc3I5hEtR/lBDn4i+ek034mZVPXw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798309442;
	bh=6Wr4l9cOWKJ+XNICjns5thDHfz1Z0LFatenluiNWS2Q=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=h590NC3hNXCyWqA0AHC7Dz/hLr7o02Hj9ZBixJtu/nZDbZKge0vYCN3/1lH346K6O
	 u711mRirQUrzXHLRStClI9OcIDj0bpfcFyH0DVu3X76u1X0JgKBj/5a2kekP4Ffb1s
	 pE+zpaNwHi865j63jUENAhYbRu+h13tkfradEZSuqt6K9m5TWbE0LGZAip+QKFtiWD
	 D/Y+tUbZRu7C1W1f9vTlcAfgq6Sz/e7IKpxRo9QHhkXV4zIf6GNWaOK577oCzaaS8s
	 JOC/FlCO5bPxBE55B5DQW9XLVHeQEOS9Zz+bRU15TXx/DKZGUqiB/TeYI1pgHDe6kp
	 H527W2x5dDT6g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 280DA606BD;
	Sat, 26 Dec 2026 18:24:02 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 5B67D22B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 18:23:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4D61A80BED
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 18:23:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kiCUmiNofrGB for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 18:23:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 301C480BF3
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::433"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::433; helo=mail-wr1-x433.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=C5Pb9HWK
Received: from mail-wr1-x433.google.com (mail-wr1-x433.google.com
 [IPv6:2a00:1450:4864:20::433])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 301C480BF3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 18:23:57 +0000 (UTC)
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-4eff3b8cf92so2340227f8f.0
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 10:23:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798309436; x=1798914236; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7TUigkWHhcFk92QIqQhSHB5aUcOrCcysLIkjjBfa7Kg=;
 b=C5Pb9HWKGTZ9OrojAOn7VYixPOndM0kSh7H7Hu/3gXVCW9rWItKG1ny+YYiw5REBT6
 musEh83KA94xH1M0RH7T/xp83pdCCzSH/05LwWGI3Ynd81i8STXNnviXUJecBxBsA7t0
 5ruFKzBPhNZrmyp1poqGtozcT1eGJLqhsZ7pGZwTJhWPllUPq9WJA1Zbj8qWcfzKrLM+
 5+4BEcuDimI5XjryMZuwMEuo3pjcM1QlLRbAo/J5bZFNHHWYP97gRiWjF0OP5MuRybc/
 oVy3oOFFfDV4fpd3o+Rl0uRnQIqieCXrPpeZOXCFW9NeKKfG5D6MlqTu2XOi3roajm6Y
 oR6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798309436; x=1798914236;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=7TUigkWHhcFk92QIqQhSHB5aUcOrCcysLIkjjBfa7Kg=;
 b=xiaF7A8h3YtRCn8vpmhPFVd4bW5b2jBEO5vAKQYdS4aISKShCui6woKjKKSXP16N/h
 cWEZqmemo5sXCCwfNRT4dAmb+KL3o4vdT3kxodLl+N1GdCeAcvE2ad7nfN/UCvCZR57I
 Y0pnnXzZxsF4iWFS/dOjggsUZg5DD/Zxyq1ekCG9Xn95Xf4o/PNqiVLOL0eurIV0s+y9
 q+0ipcXZ6m/ioBLgTymhfo/dPJY45tUmJUAOyXHSTDXmJmJTBlIOw/arBPpVtjfuksDl
 dIKSl6dzy/5aY7ocEbDJWsgl4JwiORDmR+AclncG8avz4botG9A5tYvKOeaG1ijnJ4hB
 S/+g==
X-Gm-Message-State: AB4q+uF9XhFPnlAvi6DrA34XbzFlHlOu12VSTe/IvBp5TUqCza13Zcmi
 LfR36hb3KOE/8Ae6dyVDuQijABYCQCqBuiWkP1KSU3qaLTjvoRllXKrIdPj6auhh
X-Gm-Gg: AZFdTZcfGNdGR4rFktmoy7e6w+dL0Bge3RCNc2xOm/r3unhzUB2L27WyRQaXi5veKFT
 fE4lRBdtG/5p3uNffThxK5RApvvO6C2k8KlWfSPNeKlSTy+LCityFOasz00DzTSwA8ce0508QjW
 QHIRBKSfnDr3+ZSH4u9+Ew6NtCgvBVHJ1iCXRBh83ftA7hHmV4ALmRrGMrcPWi4gcaPV/kvocD2
 I6Gcm74jM8yrRJuaaJWRepnAK8f+jrMQOvWbCZjqqWOU78W805ixtxaBp/2UJFK8+++dGnvlcHX
 Xm2ce4REePJ4qRPOImJt9qE6ZoRSCXMpD8z/i8eGEMTay3IBu5yACys6s82sHIwZfmR3mNmkllb
 e0Qt0TveYb+HRzfXFlHBKBgyvlAs6oSC0m3uRmHOEB/Z7IqwfWxnyyx5nXy0kK0Gr+PEXiVy0sO
 HEWlne4SEDqdED6veo1gvf2cVYl3udUk8RnAJ+sitbL3P8lf3QSoRKchkOJM22tQ0/NKPt5uCJc
 5JYrmwbycX4aFX2jcrMq7iJsyvFsrig4FRqXsnqB0P/lg2F1YsvVQxcDLohI47uu5jiulANbLZt
 3IvzE/Qq+KI0AcXw30DWfXJu3ZwQNn7UsT4w7If/nYH8b3qA++JVKZLFPfRL0NxTzFrELEhZMA=
 =
X-Received: by 2002:a05:6000:2382:b0:4ef:a41f:c178 with SMTP id
 ffacd0b85a97d-4effe8b80b6mr26563824f8f.50.1798309436084; 
 Sat, 26 Dec 2026 10:23:56 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef56b43259sm47872303f8f.30.2026.12.26.10.23.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 10:23:54 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Sat, 26 Dec 2026 19:23:21 +0100
Message-ID: <20261226182332.679010-8-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226182332.679010-1-angelo.compagnucci@gmail.com>
References: <20261226182332.679010-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 08/19] configs/imx{6ul,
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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

Not run on the real boards, a test is welcome.

Superseded: https://patchwork.buildroot.org/project/buildroot/patch/20261226163840.397707-9-angelo.compagnucci@gmail.com/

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
