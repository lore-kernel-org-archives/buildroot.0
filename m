Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F316606A31F
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 16:39:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jArzHyIA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gJ56/bnG
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D8293605E0;
	Sat, 26 Dec 2026 16:39:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lHqP0J4V-QYU; Sat, 26 Dec 2026 16:39:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org D95F3606A3
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798303165;
	b=kQR4XjiukKWCvSGiRYcq4Px/EIBeO0fajKBcDtakuMrPfhRJrPOvy2QNYrOJxj/FX8IR
	 +Jo+sBsnNcQKq7VbX/bb6v7Ao2egWyNtQC+1avXea3WD46PWa6bJN7lqjzWMD3RCucddr
	 twrD8JJsnnMEIa59MhO9VYcaGBfDm/DscMmtNnrkB8nomUA/9z4NNebS88R/0Z7ayEFLK
	 Rl8QL03nhLx+JI+d0lWzXUMDDRQnw0dSPQ3g+9RVLnzxxsHwWcAlw4fFJBZ1vzRf/uTDQ
	 n+oSbTIKOvocBytSu2O4HttWfTSNLRvUK6ivmpqDTOx6FHLcGVW6zOAJsW17tBpCCRA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798303165;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=r+dE7Y/h2tJ2+0t+zkV0Yos7+l6wDhw0omsxQXJKl/I=;
	b=mJOL+eJajxd0aMSk5V7PmI+cUBy9RybDZoJLoz6aNT7z/eR1Oa6pL0DObpvXXRpbAvR1
	 n61JI5nKZQe3RTiJeXXAPuhqgQiysXdzKio/rI//YQdC23tOZ4f2anYIYpFKbMHlOSK+e
	 pBCR55v0US0uyekxU26hL6QBGfFu0g8XQHDTwSD1/6vUH6EAHhEToMhD0Evg3NVnSIhgL
	 qT+6UPRufDXR+JpZG5kY1NVoaXUcC1gFy3tD3dqQLavGkN4TqAtFwLxBEvs9vD0mPqT01
	 Ah71VPzAxYjS9eS3jVRQKO8OF4y5gw+a8YWLZOQrMiSANbHljEkKEkDsmAT1pPR7BHQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="gJ56/bnG";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798303164;
	bh=r+dE7Y/h2tJ2+0t+zkV0Yos7+l6wDhw0omsxQXJKl/I=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=jArzHyIAb64Sz4+kzmm/BIo5v6MebAR51Wf6nZxB+CmIvXSHA5f/reWFqR23aptMA
	 zGTLMaONV39Q3Rby5VbplqJrd5aqZJM6qTwldJLImlMU/1stej50rW3XE8dgKZYKRm
	 xYVQK3DlB8Aqu8p2BhM+zv0TmiJeibDvSY4eoQRzO4AzZVi/Rz3cT39iZf/7WlYSCr
	 6CL2Ap4/GinN2uwiXYaRjLs37MKZCgTJX45+DjV6Ynt1miOx2bvphe8eAm4yj5ziI7
	 doZsIUaxj6PHGvlXecHzxVHyYKZP/MUsAotGKzHCkFEfeuu7sZsiQJDvf1yyHzE6ah
	 3vOe3hM2dY14g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D95F3606A3;
	Sat, 26 Dec 2026 16:39:24 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 205A6266
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:39:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0F78A6063A
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:39:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aKOlGQtxbaph for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 16:39:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org E6D966062A
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::333"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::333; helo=mail-wm1-x333.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=gJ56/bnG
Received: from mail-wm1-x333.google.com (mail-wm1-x333.google.com
 [IPv6:2a00:1450:4864:20::333])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E6D966062A
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:39:19 +0000 (UTC)
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4bd46dde6e3so24382275e9.3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 08:39:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798303158; x=1798907958; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0QdLuvlWR9vTiQnxF4uIatUQU6MaCSDDXdHyzYHX9pI=;
 b=gJ56/bnGUuQlHy/FmxJflVjt0rydcpiklzbKXO2j0zBD2vUNL9mXPwDCG5uSHBUHlO
 AzesBI8gkYiIqGWFSdW63TVJ8+SMaC2AgE1z518AQ4jOdNLULvZXRPY7kMF0Uxk24HRH
 avdUXPGm614ECgLLMQA8VR+OjoTs6Xk26398tpyx0OTIHKlem3uC+LOd9XBQKORR6k9W
 VkMM1cmx3cdqU8SxjqM9htsei6Jotr1v6NL8cnxc9Yc2rp1IzTgjsoTNsX7r18uTtvMS
 ZEr26GgugTZs4tLluVcBmzirqRfbFjJxNXDXLvoibBVaIWqybcqmk20f0oh7Pqhe/A8E
 yXVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798303158; x=1798907958;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=0QdLuvlWR9vTiQnxF4uIatUQU6MaCSDDXdHyzYHX9pI=;
 b=Tbp6C68Ts5SNTgE+UNbDiWbKLRnBWbMbtm87hRu/u7NW5beJgsvmcKtCCz7zRD6mV3
 FJAfNfZewG4r+l7YtYY7pA3edJ5589WXGzexnNOBkNT1k9os+0+1UJ1tsBC1GdrUclYc
 VPNA95i4frrxOjKf0DeipyFHLcvDLK8dpLaU/rRxdZ/R+lfAb8VGe0I7D8WnYCKMVJc6
 nyj1jyeDUGHCmO/0LqekaN7b/Tx7JyseRydgFoAFAFpPROwfwBk7CjKPIC051yTBq/Pd
 LFWRPOgYsezRY+Me8RjnhBBNZzIoUiBA9JynOTGr5LCEIId7QfUvMveslBrv3oa6l42E
 o5ew==
X-Gm-Message-State: AB4q+uHCCxSK4jdsAUKZYDHcarUncYof4ZQsS5I+CY9DmbILD5eiuELn
 SjbOqbbH61caMsS9gpLGLh63jYAg3tvnhfJ44cpjoeuvIg2Awy692yWmJaAz/hvQ
X-Gm-Gg: AZFdTZd2O/eSM8OL2Sz3PRzdUKNvLBES84+B4sTl46++GGFk72Tcp1d9tkCXcO0mt9B
 bz1glaUOw5WnG35q/2LI7ECgKho0UiqzJBl+XwBXeANhjErQwd5D9Wf38kjeMn6xZgs5sP4TGaB
 dkX/Nym+fK9N3D2QL15ofTIQC+FefqileF5PqBePynLmewU/pB8BkaVikIbSqQHePSWd2PMARq6
 YIsAWiIgWCgIdN3+tGUvaBGdPX8Vx5+SQs/yiB845nhY6SBkWl7u0FG8bYNfzTsXaQzsYwUdSJ9
 tLkSQpSrWVwbaIiS6f84g5KuSJcDtd+UiinOmIc6Ys2wU3Or6UmXsmyUXCzZCdLab6cLA/lHjYn
 A8IKC/HEsniBWOomGhkHxBHJWK27OgBKoewDqRlMI13/y1BTwg+EJZTL1Do+UUzZkZXdBmwMySr
 FvDKcVq/V4wfK79WTfc8jUS2A/B2XmkLSeOwebfmQCYO0TiM4YO4TdfUTPzewq5bZhcnRoPaax6
 TvpJ/aLKzoir4uCca9QHHPYE4ZYzvG7Lrw/eNqFtFPl22KXOyKtOFP4cyPFMeiw2moT9VegWb/6
 J6E7TzLOt8fUXcgHT6Zishdp5Pg32dOuV0obVP9kM4+35ORq9gRwxVyRWxrb/OCcnLwmM2jaoYj
 ipBNaE3rJqD+MrnEp6w==
X-Received: by 2002:a05:600c:4f49:b0:4bd:d20f:797c with SMTP id
 5b1f17b1804b1-4bdd20f7be9mr230238175e9.3.1798303157935; 
 Sat, 26 Dec 2026 08:39:17 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf2a0125d5sm177394965e9.0.2026.12.26.08.39.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 08:39:17 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Sat, 26 Dec 2026 17:38:38 +0100
Message-ID: <20261226163840.397707-18-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226163840.397707-1-angelo.compagnucci@gmail.com>
References: <20261226163840.397707-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 17/19] configs/sipeed_licheepi_4a: use common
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The defconfig has wpa_supplicant and the firmware, but no Wi-Fi driver.

Enable the driver of the RTL8723DS, use mdev to load it at boot, and use
the common Wi-Fi setup described in the manual.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Depends on:
  - package/wpa_supplicant: let wpa_cli save the config
  - system: add an option to set up Wi-Fi at boot
  - docs/manual: document Wi-Fi support in defconfigs
  - configs/sipeed_licheepi_4a: bump Linux to 7.3.11

Not run on the real board, a test is welcome.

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
