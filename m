Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3D9B606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 16:39:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=YEKO5mnM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QSZMkLGg
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8ED4380D16;
	Sat, 26 Dec 2026 16:39:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SfWLDDpXjouo; Sat, 26 Dec 2026 16:39:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 9CA2980CD8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798303144;
	b=g1Wk91ztK0hnJm7pxLpTkgN1wqjnMAS+7h78cP/5gLdiqSAE5qz+M2W0rqW99jaha60m
	 zGxKLZWamrG2diPMn38ZMVafKImLewNaOw0YXbyR21W5dcC63I7w6u2U6kUYAztu6W9Zq
	 DWqI6sgHSDvY0WwJXxL4K2cyhuJrqs1jozl6kBt9J/bPvo9UFrCA5SnoCrw5FXuALcPKi
	 eSJawpN3japTJUMr56TH8uOiP3qNza6NqB0EU6nqVq4hFVdR8Q1ZhjJWVXnFWyG2lWC34
	 rDbrB30G+aRkaUoM2erylDjoIrQucvnigHHzvdzxVVQBYicqXEQD97RH5yzqkj8pWbw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798303144;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=AsYAGk//ffkZgMehEh0CXD2wnrBm+4PH98BlJcxV5HM=;
	b=eIqLe6EWr8VbnlguaO+GNFEyo9lCEqmlmBFUMnbizF6spYlhHX268m+8fXtivMfRxAL1
	 +frjEcUTjPvrb+RYE1Z7WkjJ2B41egTFoHmbjv1gGj+dbqmIUjOGowU69vDjHZvhIqpvk
	 I1jnJmE8Cx+C9OUaCUZtsx33SZwExn7sBKSmlaEylIh0Sk1rH9T2ZFRZGKkV6J+P9UazW
	 0hi4MRJ52KRYlfdf2LXNB3H3lO6yfibcQMy70Lj6iWL4ESJPydQ9XO78s69+YK4hKKuS+
	 U37a4VXsW0ZIam+c8PqTUSi3t4nD3pohwT2Q6VmuTvTwBF0zXUsvTiKykrrxVjv3A+g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798303144;
	bh=AsYAGk//ffkZgMehEh0CXD2wnrBm+4PH98BlJcxV5HM=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=YEKO5mnMhAYeGQ8CTmoFNEBpZ+kY73XDr4UHZlR2uqCokOPt7dFSeV8pEJAbVKwsk
	 WF8AeU2votb+k7hc2ASNDW8Qvg1EmNXLZpeaoFvaW1pgPsCNYzoqP3Grqx1yw45M57
	 29XAVWuau5N+Zbj8CgdwH2kW3JluiUsSjbM7KHm2v2Gez89NvJJd70hRzAlm/wK16C
	 jnOjuBkTxxEa5NPku95GQ0RHt7xVsSOn6ep/f28WRUdlBwgEXHrxw74Ohw9kPMC6Ta
	 KOjh8t9WUDRRwJw7LBW1zQ4GALCiogXf1THFqRKGDYorejzJ0wC9aW7YaYTyq+Ifrp
	 0aRdYTzn9po/A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9CA2980CD8;
	Sat, 26 Dec 2026 16:39:04 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 3AD34266
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:39:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2A9A660617
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:39:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GbZO3U29kZ_A for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 16:38:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 3555860664
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::334; helo=mail-wm1-x334.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=QSZMkLGg
Received: from mail-wm1-x334.google.com (mail-wm1-x334.google.com
 [IPv6:2a00:1450:4864:20::334])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3555860664
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:38:58 +0000 (UTC)
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4bd882d75dcso35665395e9.0
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 08:38:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798303137; x=1798907937; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=eNqDIXdkOQQK2X1qg1Biqu1V5JRv2Djw5Rjv507d6lw=;
 b=QSZMkLGgw5zGMVJaCVM6kavUl6U/IaapQb3wgKZEpl/vt04TQMtWHTorBQYLGrAMRx
 6JT3v7sQSyNdx0fJdDr1nlwfPcsRaf9aVocHYnc3kmGbn2doGSsrrwyKLrGjTAn9HbQE
 ayzIRPpUlE+6nQhYr7XdHqYTQRm5y+H17DM587Sk2mkeYWzc0K0HfrwJ7IFcclDYxVh6
 o3r5zjkDM9tCAf7aurBiNEDp+4dMFeA61MNvNby/1684St8/VdkuDvAHSkg+6dMFH/9g
 coG1MMoT6+qz9Wy/zvrppEFJ7ZWPWv4xRB9RjvVAANJaDYQFY/q7q3w3poxEKB0U6lVV
 Ju6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798303137; x=1798907937;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=eNqDIXdkOQQK2X1qg1Biqu1V5JRv2Djw5Rjv507d6lw=;
 b=PlJr3OmZdvNN2kqAuDjk4LLEn/6GkeTkkFV/kUjty0DZZAi3CQJQyBYFT1fuaV45X4
 WT+Gy3zwJ6ZP0h6AXpJmRwVIKGmQhfxG8D3CuxK7YyKkm86DaXfrN8kLRDMBVu0rPC8s
 pLpIF9rKAou/mpdJsZzhrhbQ+JrwAf/nDsW6wjQdO3p2qTCXKaaXAdlXZAfpguONG20A
 HcwRnaAKjjdFH/Fi/ULJiARMEw9kusC1CptNv+28V76+Dzb+T7iioUfxnW+j3WO82gW1
 bLZNDdoyyOCWx7Of9yG+GgbBUB5gIlBECfGcaFl76VHBqsMqZzxo2Q2XCfkHl981rdoj
 CkcQ==
X-Gm-Message-State: AB4q+uH8Is0NKXjmemL9bjr4tTHeOMfvMeyTPB1hWuoj83WIQGX/f/cN
 gE/cRm/FjH/xhzOh2CHB2im3DuosnI7dPtyQ0CT2GG+MWmhI1J1BFIEsYbmgxMPd
X-Gm-Gg: AZFdTZdEWozBIaFAdwr53Uuolze+pK5szL+6GR/vCKawucoDmqFDkJH0kyjmmuAHcMm
 DxeO++amILmn3ZgjsH/LitW9F4n3eVZ42F/KwLqTaZYIX4DegYQquNOsefxEhDVGNRC9cmtjQpO
 H2jnnDGTygIXhdkNe9T2UfaZxVH0DO7LW4SSmNHTgCehPnvm0SE0317mAVqz50TbbUOOAfFWZP4
 ZxpWK5qEiN+/JpSEFhAaYUfKX9Oa1amVIn6HVXGAsBO8ozYcTlUQAUu/p1mus1aDtyt8M/FN5Ut
 J2Af6KCUR5ertJHxqLyUqzFS/0jfUh1kJqhNj05FP2ffPRO78KaBgqfmOm+5O40dp/aG29E1Nj2
 Wtpc0bHCRpFzYcAuvMsMn8ml/fpfHhuQ07FIx7u39goN42AVZR00OQaOy6gjciel8UzXOsAc1yf
 VpSKglvsExIQj0PZqFDn7WUujLdM1sUd4ktyAXdDwgiTZ0VSdykTI3cPr3ddr87j0cvQ/YHn21M
 RnWfRdpom96ihWgXULFS94rvXFwcPU7o3k/MRZoyi0lQrArLczZNLNLlHSlYcjBpndxeMTybBfS
 gx6oWraKfGK8NuxITvr9d+fOvZmoDB41ScQ90wlgrIAk5TIMT9oNCKgiSLqNdYQW8L1W297I
X-Received: by 2002:a05:600c:34c3:b0:4bd:bf05:dc7e with SMTP id
 5b1f17b1804b1-4bdcf85b852mr247786985e9.2.1798303137043; 
 Sat, 26 Dec 2026 08:38:57 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf2a0125d5sm177394965e9.0.2026.12.26.08.38.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 08:38:56 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Sat, 26 Dec 2026 17:38:28 +0100
Message-ID: <20261226163840.397707-8-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226163840.397707-1-angelo.compagnucci@gmail.com>
References: <20261226163840.397707-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 07/19] configs/friendlyarm_nanopi_neo_air:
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use the common Wi-Fi setup described in the manual: the board connects at
boot, and the network is added with wpa_cli.

Use mdev, so that the Wi-Fi driver is loaded at boot. wpa_passphrase is
not needed anymore.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Depends on:
  - package/wpa_supplicant: let wpa_cli save the config
  - system: add an option to set up Wi-Fi at boot
  - docs/manual: document Wi-Fi support in defconfigs

Not run on the real board, a test is welcome.

 board/friendlyarm/nanopi-neo-air/readme.txt  | 8 ++++----
 configs/friendlyarm_nanopi_neo_air_defconfig | 4 +++-
 2 files changed, 7 insertions(+), 5 deletions(-)

diff --git a/board/friendlyarm/nanopi-neo-air/readme.txt b/board/friendlyarm/nanopi-neo-air/readme.txt
index d398859940..db42108647 100644
--- a/board/friendlyarm/nanopi-neo-air/readme.txt
+++ b/board/friendlyarm/nanopi-neo-air/readme.txt
@@ -87,9 +87,9 @@ board).
 Wi-Fi
 =====
 
-    # modprobe brcmfmac
-    # wpa_passphrase <SSID> <passphrase> > /etc/wpa_supplicant.conf
-    # wpa_supplicant -B -i wlan0 -c /etc/wpa_supplicant.conf
-    # udhcpc -i wlan0
+The Wi-Fi interface is wlan0. To connect it to your network, see "Wi-Fi
+support" in the Buildroot manual:
+
+    https://buildroot.org/downloads/manual/manual.html#board-support-wifi
 
 Enjoy!
diff --git a/configs/friendlyarm_nanopi_neo_air_defconfig b/configs/friendlyarm_nanopi_neo_air_defconfig
index 9d9446eb1d..0acb99f049 100644
--- a/configs/friendlyarm_nanopi_neo_air_defconfig
+++ b/configs/friendlyarm_nanopi_neo_air_defconfig
@@ -8,6 +8,8 @@ BR2_GLOBAL_PATCH_DIR="board/friendlyarm/nanopi-neo-air/patches"
 BR2_DOWNLOAD_FORCE_CHECK_HASHES=y
 BR2_TARGET_GENERIC_HOSTNAME="nanopi-neo-air"
 BR2_TARGET_GENERIC_ISSUE="Welcome to Buildroot for the NanoPi NEO Air"
+BR2_ROOTFS_DEVICE_CREATION_DYNAMIC_MDEV=y
+BR2_SYSTEM_DHCP_WIFI="wlan0"
 BR2_ROOTFS_POST_BUILD_SCRIPT="board/friendlyarm/nanopi-neo-air/post-build.sh"
 BR2_ROOTFS_POST_IMAGE_SCRIPT="support/scripts/genimage.sh"
 BR2_ROOTFS_POST_SCRIPT_ARGS="-c board/friendlyarm/nanopi-neo-air/genimage.cfg"
@@ -22,7 +24,7 @@ BR2_LINUX_KERNEL_INSTALL_TARGET=y
 BR2_PACKAGE_LINUX_FIRMWARE=y
 BR2_PACKAGE_LINUX_FIRMWARE_BRCM_BCM43XXX=y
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
