Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75519606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 18:24:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=nWp3oYbT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bIFqB8K5
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 462F060653;
	Sat, 26 Dec 2026 18:24:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TnKFgc2bDyz3; Sat, 26 Dec 2026 18:24:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 5872C60720
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798309464;
	b=dcJYJyWwLGK9lzefs6N4oMF2yLzt1yRvqLhSnTnhfyFyeORQZcD0SKE2GhWLZ0/fFf7r
	 /iZs6jeKHAvTefldJglEBO7HtYE3pA3azMsx5x/O1DPOxYUD4oVH/SsY3Ll1u406AEygp
	 3/MRaX82XUrcIcLRRQ7o4Lzg3d6Zy/5w/NqgUUkrSY68RLjZJifkMH9HyjWOmqott+dmb
	 DVpUCDEp2dc4U+unk1Oue/Aigu+8wix5sv3/NtJECiR/EyApsEpV4DwkwsKsZXBQVrqmC
	 RlO0oAPGNPbjN+w5DTRjIY7F+u1MIzgbRHYNzCP1xMsnmW9Dpm/Mvr6FxGA4yss5QWA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798309464;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=UshR7NQo9o/gzeILIyYqtA5IdARXYlU1FdlwqU1RcVY=;
	b=jIR+40TIXWuBXct7/0hP5p2a7S/0HUWP4ZruNmd7QpPLc5ClhszsgoBtOGTpVyv4jcsV
	 hyVcfrZIwpZPFRcwnyIYBt8cjQNOqGlX2+lA49o/dBQ/p+zKQeLopQ1KZENBaNicupG4L
	 YhRyaNY1H7Z6O12sWF93zoRzWjb7YBT7uns1LsgmH1iyuH6TsFoSyUaUlOi/WnefoEUc8
	 v3NpckzQkRKKt6Zis2rr2pzbQnOMepYK8Aun6zbtkdCEraVK3aXYaEdeaMXpMghPi2HJb
	 6m289G9+gsAkZmGg+ejJVTNOh5ecx1RSDvDtDC8B9+3O8yRmpbDdsGCqvxdOgP5s1Xw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bIFqB8K5;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798309464;
	bh=UshR7NQo9o/gzeILIyYqtA5IdARXYlU1FdlwqU1RcVY=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=nWp3oYbToTgLKkhHPKzAAdL6JwvFfRkii3I38vRvuDvw2BLJ9sMij3JC1bQ45OXqB
	 WBIEqNdq95hvko/40fLZQlfeMNbOFWOLurSLiu72dBIWfjvpSWt6SRuLxQt8OQUnCq
	 ukLnnh8bh/MfPYPwcv4tnpvBVHyOrkLDtnKa0L6WBLPHCHFMAadrl0WKJgc4N9LiSY
	 +0AISYoCOo+CxVGtQqBGqimcOLpiab8XIZ5JwxKkUoM2gcNximjFC//vjJJvew8I0i
	 O45TTurtLKl/yVNKSg9A97iEpIroQIjKXgWTYC4snWzNDEIJJzZkyK2c8GkWJIptws
	 jOqTssEuc2Lpg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5872C60720;
	Sat, 26 Dec 2026 18:24:24 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 22F8B2F5
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 18:24:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 13B2260653
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 18:24:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 356vLLnQZcY2 for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 18:24:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org CC2A960617
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::434"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::434; helo=mail-wr1-x434.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=bIFqB8K5
Received: from mail-wr1-x434.google.com (mail-wr1-x434.google.com
 [IPv6:2a00:1450:4864:20::434])
 by smtp3.osuosl.org (Postfix) with ESMTPS id CC2A960617
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 18:24:19 +0000 (UTC)
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-4ed62c3bb67so2439115f8f.3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 10:24:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798309458; x=1798914258; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VagUzFDDWO2e+LTJkN/V3QEd4pP7gE+6lc1rfnX9q7g=;
 b=bIFqB8K53pSiTnnhyQan0T0l5hbp8MoNl5eqqQrIKJxOWS+m5MXwIhFJlljk5AsRAj
 KmfubiXvuyfNsRkzX/2KkOZSqKTW5Wvo6GxB2+I08pPd+WMvStaGiEd8VfbTrtE6BgZw
 9xbwvh0WZuLZ/GOlPcFdwt01BkgJdH1aWPHI2pOc2n1H8Ma/pgCGP7G17F1Xko0MGSLl
 rPIL+7z1QtX/xej742hBNTndHXFUbRpjgYEoQGnOT45YTv19JkGId2yiE3U2oBpVqUlg
 opdkNo5bmOcwr4ZZgmgYE0Q7XDCQzkRE8MZDIITl15NryIzunydNRjGCVU9CDxZN3VJ9
 paJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798309458; x=1798914258;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=VagUzFDDWO2e+LTJkN/V3QEd4pP7gE+6lc1rfnX9q7g=;
 b=dPJk6NgO3s8k2k7Tw1iF19RmtburwMky4z9c2BDTJMeqna3uWAbugn4bqKeZ3NOYw4
 i3H5jFOglZY8R12DgAwZkcc4uTUb9xLCH+1EzpjldddU9wQ7BrG0+hmywFCaj7XWt7aP
 bCOBBRELccwr1DG9GRXv2sQP4iFzXRcNFc/bHr3YQEegDidBK3DMvghEysjFMSH7WZ1x
 X/T1ayeLFrPLL8lB7rq6fFFyoqsAXvk7l9HhBW1PHI2lFmnAh/wE4MCg8lt2hFTjFzQM
 KyfBaTZfeOdxucrZjp71yMWyjCSnJIdn1wxhHb7pkjCXrrQ/xx2sSesVmDVwxnpOlNL0
 oFKQ==
X-Gm-Message-State: AB4q+uGSEpGkFaGtIGmO25Gm9452fQwWSuf5PVNqoJd0Kq7Ak+VFvRj5
 23sVACSeMvj/TZUg9WLY5kY9elhe1Asc/tW4n586G8wI+mc6HMkznyJGE56tg/sN
X-Gm-Gg: AZFdTZe+EF+f2dyr4dJgPFcUzcbRAuW1kNlz1E0vfG33cdUTw3Pr+HUdsh3F8LrTCpi
 34nj4PurTVLjWJIOhliV5SHAVUTQhGr8b8r9IKzn6g+20OFEsdC1lf9UZNwkNecGts6rZ/AfJ/I
 X7KMs7TqXHuq/tzGpgMGAtqM8uTv4NhWp+3d0hcI4EhiIq30D7Bc6UMwWgMIr88hIwO1HBlJ1Fz
 IAVPd9SXKjPbLZgDlZB6bbkfkQEzUECQPXqSGLQD85M+JLhSESAGUWLpt2O9nGQEAgJRzXIZ9ak
 ul4Mk+6AJZdoDvmq5yCFcxhgLm3SDTo8ULX1r/G9EFyQPONj2OGG2UVQG4oHjJ7gr1abmOAdl9T
 OsQkLJixQOe92cKG6aAzFKMgPTm+gyDoUaXt5DMoxY7gr0ld59ol6d1edFfV49TyjUb2nClu5U1
 2+qk9mMKcSF1dPeiorQj75dm9r1pZOmV3ylBv23f9brg677w42dqJG3UXRCPgrjVxZ+p5c8/FeK
 RztpN/Ms/4fCU+lQQak9jJ0q74G6M1R+V6fspSfPp0pHDM2029PzJ/FGVKpFSik1NvJKTZd09kd
 da5IZVNhDnk4t0Tqy0EWPCGmmerpM59w1HMbYr90GoRM0YfpYXTifqlfVfz73SSxVaypsBop
X-Received: by 2002:a5d:5f88:0:b0:4ea:70cc:fbdb with SMTP id
 ffacd0b85a97d-4effe8b891emr24619670f8f.52.1798309457686; 
 Sat, 26 Dec 2026 10:24:17 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef56b43259sm47872303f8f.30.2026.12.26.10.24.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 10:24:17 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Sat, 26 Dec 2026 19:23:30 +0100
Message-ID: <20261226182332.679010-17-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226182332.679010-1-angelo.compagnucci@gmail.com>
References: <20261226182332.679010-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 17/19] configs/sipeed_licheepi_4a: use common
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The defconfig has wpa_supplicant and the firmware, but no Wi-Fi driver.

Enable the driver of the RTL8723DS, use mdev to load it at boot, and use
the common Wi-Fi setup described in the manual.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes v1 -> v2:
- none

Depends on:
  - package/wpa_supplicant: let wpa_cli save the config
  - system: add an option to set up Wi-Fi at boot
  - docs/manual: document Wi-Fi support in defconfigs
  - configs/sipeed_licheepi_4a: bump Linux to 7.3.11

Not run on the real board, a test is welcome.

Superseded: https://patchwork.buildroot.org/project/buildroot/patch/20261226163840.397707-18-angelo.compagnucci@gmail.com/

 board/sipeed/licheepi_4a/linux.fragment | 4 ++++
 board/sipeed/licheepi_4a/readme.txt     | 9 +++++++++
 configs/sipeed_licheepi_4a_defconfig    | 4 ++++
 3 files changed, 17 insertions(+)
 create mode 100644 board/sipeed/licheepi_4a/linux.fragment

diff --git a/board/sipeed/licheepi_4a/linux.fragment b/board/sipeed/licheepi_4a/linux.fragment
new file mode 100644
index 0000000000..2466d5e1c7
--- /dev/null
+++ b/board/sipeed/licheepi_4a/linux.fragment
@@ -0,0 +1,4 @@
+CONFIG_CFG80211=m
+CONFIG_MAC80211=m
+CONFIG_RTW88=m
+CONFIG_RTW88_8723DS=m
diff --git a/board/sipeed/licheepi_4a/readme.txt b/board/sipeed/licheepi_4a/readme.txt
index 90a0347046..42b98b8ffb 100644
--- a/board/sipeed/licheepi_4a/readme.txt
+++ b/board/sipeed/licheepi_4a/readme.txt
@@ -89,6 +89,15 @@ When resetting or powering up the board on the USB-C port, the U-Boot
 prompt and Linux console will appear on this System Serial Port.
 
 
+Wi-Fi
+=====
+
+The Wi-Fi interface is wlan0. To connect it to your network, see "Wi-Fi
+support" in the Buildroot manual:
+
+    https://buildroot.org/downloads/manual/manual.html#board-support-wifi
+
+
 References
 ==========
 
diff --git a/configs/sipeed_licheepi_4a_defconfig b/configs/sipeed_licheepi_4a_defconfig
index a85bfbfb5a..13d2cffb06 100644
--- a/configs/sipeed_licheepi_4a_defconfig
+++ b/configs/sipeed_licheepi_4a_defconfig
@@ -7,15 +7,19 @@ BR2_GLOBAL_PATCH_DIR="board/sipeed/licheepi_4a/patches"
 BR2_DOWNLOAD_FORCE_CHECK_HASHES=y
 BR2_TARGET_GENERIC_HOSTNAME="licheepi4a"
 BR2_TARGET_GENERIC_ISSUE="Welcome to Buildroot for the LicheePi 4A"
+BR2_ROOTFS_DEVICE_CREATION_DYNAMIC_MDEV=y
 BR2_TARGET_GENERIC_GETTY_PORT="ttyS0"
 BR2_TARGET_GENERIC_GETTY_BAUDRATE_115200=y
+BR2_SYSTEM_DHCP_WIFI="wlan0"
 BR2_ROOTFS_POST_IMAGE_SCRIPT="board/sipeed/licheepi_4a/post-image.sh"
 BR2_LINUX_KERNEL=y
 BR2_LINUX_KERNEL_CUSTOM_VERSION=y
 BR2_LINUX_KERNEL_CUSTOM_VERSION_VALUE="7.3.11"
 BR2_LINUX_KERNEL_USE_ARCH_DEFAULT_CONFIG=y
+BR2_LINUX_KERNEL_CONFIG_FRAGMENT_FILES="board/sipeed/licheepi_4a/linux.fragment"
 BR2_LINUX_KERNEL_DTS_SUPPORT=y
 BR2_LINUX_KERNEL_INTREE_DTS_NAME="thead/th1520-lichee-pi-4a"
+BR2_LINUX_KERNEL_NEEDS_HOST_OPENSSL=y
 BR2_PACKAGE_LINUX_FIRMWARE=y
 BR2_PACKAGE_LINUX_FIRMWARE_RTL_RTW88=y
 BR2_PACKAGE_SIPEED_LPI4ABIN=y
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
