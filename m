Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA6F7606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 16:39:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=lfKJZout;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zTS3mAQ/
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 965F260644;
	Sat, 26 Dec 2026 16:39:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F7c6sF0Dej0d; Sat, 26 Dec 2026 16:39:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 310F16067D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798303147;
	b=iOjGyXBGEJaE8ObjwhGQAkYRTumkBGKIGm2K05nXBlxhWYCRLvQ7f4FbSRmt3EEIibQ5
	 iM5AgfKKchnIqEKL3gfi8vVd0EHR9z+MdYwmLWBfYRuhPrUS7xF8csqLz9XGAr44aBfye
	 /1WsamLEVDPxUIo7dBCBgkcPZzf6UxdPHNqNeHwBpQaEniHFu2tsTcS+y1WvAT2jba+hZ
	 hgYhMM6e3kD0/TDkwe45KRH17X5Y/TozFTojBoR+F2RvHtIohk5yYI0NXdCX0aFi0I4Sr
	 oWkD3X9EBcKdT7pgPt/JQNdPVquVZ3BbUVrwTlB3uLLH/PvdPP45lPpJ2Gjdb8C9G8g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798303147;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=ncqPykXom/j5/vf3jOlVi24rHUflAovLL3BoY65jmq0=;
	b=rjA2fnhCz7SOSyF82wqcuH1zB6ALLxcIJsiM2BXyfCHgE4zefX2K4zY/ZZ83kNRcgMTt
	 6IK3Y4tInHpFq/o7rCexT//DpkKIrUaYquIjlmfSKhOr9uUcMR+vOcmWJFHcDqNuy3TyU
	 YuGE+u3lgBL1C7dzX4Mj8Km99fKf9dJcTKj/FefUvAi9TmerQ3+6exfVmakApp9Di1cL7
	 FcPSSFDKCFJrvrSA3cylDbcJtHxbfPv2SfTRWtgG21wmgix/cSMy+nJqF1kX1ym42/3zZ
	 nwbUXg4xaSHTvAplbTTox1lsRYVAeiXytWYTHVvsUTai+spvwtEr6fEPerR+rV4zQ7w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798303147;
	bh=ncqPykXom/j5/vf3jOlVi24rHUflAovLL3BoY65jmq0=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=lfKJZoutjAq/cV4MtdeMNf9v2qqgWRp4W1Q2XXNhYfzplk6LlVWM5ttyFtyVjUHJK
	 sIy7P7HCV8ighhnOmlyf08QqFcEQHdmPhZoO2Qr3IlZT6Cs1Z4N0AGOugnbLBcFTBu
	 xXjjkWPRSKgeKOgeFG0Z/lgqjI/g4k95j1Wmcwc5UdKTKb1Vy23OW+P7sqfO/1MFN5
	 C3BbnDk1M4H2fahaXoUK8XH1C1AbrnQNw2ard1qW6Ta+v+du1FiT8+TyaHAitAIyKw
	 LBA3GfAfb96R4tukQm/TKqW/h+hctgew9N5MNpy6f2UG0TkhNkQLTtkt3MmGBClB37
	 KSpwjje+und1g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 310F16067D;
	Sat, 26 Dec 2026 16:39:07 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id B20B122B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:39:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 985D140354
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:39:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nXRHQBnoww9i for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 16:39:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 703954043A
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::330"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::330; helo=mail-wm1-x330.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=zTS3mAQ/
Received: from mail-wm1-x330.google.com (mail-wm1-x330.google.com
 [IPv6:2a00:1450:4864:20::330])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 703954043A
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:39:03 +0000 (UTC)
Received: by mail-wm1-x330.google.com with SMTP id
 5b1f17b1804b1-4bdc46187d0so28221965e9.3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 08:39:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798303141; x=1798907941; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dLh9ymByCNPUskCTE1tEXFEnXxpEcbsextKOKEtMrtA=;
 b=zTS3mAQ/kKcYHPZf4sI6UUMe9OV8Ns2yEFQ4QZMH+0B1NECD+uVzOOEKS/kzc/Ax4O
 aOm9SF3ODs681DmJfgxki+qY80pVaY4TawPx08tndZ3+bwhay4gWqEZfW2na9iGo76zt
 wYR1tv7kzgqk5vKb4V6GpKYZGy48dSOevzPcZR2te1gNWZMeHV1trFSTCNDUUVsNvdSB
 E5yWK2Ye9uVViD9iPislJzFvhfNb+4V3/wRn4TRvSsbgTpqnuZ+msHjtcmOplmhM4ESR
 tzoe8lTIJ2PSOnM7+I4jvoLHassM4jAxo9CXexYJ8F6JOMMwyMkYaySGzeXyY/a4ZBLE
 7whw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798303141; x=1798907941;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=dLh9ymByCNPUskCTE1tEXFEnXxpEcbsextKOKEtMrtA=;
 b=re6GGaFtftUEUrJ5bwpiENnikVZ4ikee9E51pytzkO3RPW7HcZ6XBwONGgsSIItPQp
 4byBW4MPgMWVBCxVaKpRMFZYiw9gnW5I4ZWbz/w0gj21Fpykps4fmpuZuHdSIq60rFEZ
 /Huvi+fADOQ01wRHokay2XUU/7fD6TTqCI2wtIxltHXH/JdyRfSi/PmiwWWyBGfvwYB/
 2PTIw/bZ7iFrNdL03WtlpVxw8IfYzvASXSehKPW8kBsCV//YDbomqawnYi6ShSFpcYD/
 2ELzUS1Mp7fadPfjhtSuAHwKfMRFGrdkVHopIOypGs3stoIMXnL+cB5cCFIEgRKPL50H
 Pt8A==
X-Gm-Message-State: AB4q+uGiEHpmaloklAAFA9qYnc6UD2TQ+Rnh8b/PhLxc6aGR8IohRHrL
 pbB/yHLodswz5FYvL++4ecwUw7UmXi+jVuv45HRNKo2eOqBTjR0gd/Z0KNe+q9tM
X-Gm-Gg: AZFdTZdYyZKC3MSB5AvMEwu8At9sBaYBq32Z30Be6qKr2f8Gn7QIFLh1z0PjOnEG1MW
 CJtFKn2DPT3lhfx+J0IhgB3+HnRohbKPb65R1KeedVqWRj4MGR21Wo/TfskcJQq6tYhtkVVklQ/
 oB83q+r1bqpd5MkEHY0cZ9iPY7K3EALndj0iPucVY8LFNZM88A+P/S/sr6V871gTbHA6wWrX+s3
 NEkdDhfdVBerZnVkr+P5NhIAT05JxwZe2XF+kPi5AjiOv6zytdjb+4eCT9ediQK2CdujBJ5dO3b
 eo3MsPPbmupMhQzYQPZ/lAoO6ibi0SYFJXrLyT/HWctJx+WMBDwkIYhTEYitWxpjmR/konSU4G0
 GaJZkvvXHWiDsPqvmbjEbymO+MjeqYclazR/AhGA8x5YH/uwi+BtY27tOESmab+/ewzyTuf2Rhx
 zfpYKiF3TWk8THJvAPuQ/oOird2AXOuGs9u4siUdtyDuPDFEgsG6554l5eh8U8tchTPr8gXRSnR
 xtO254F6fequaeScfNURAR5XGkhutTajXZFSZfvekdg1y+VrBdHAMEvrVREwXy7153RPIexc67n
 kKXZAQ2coAuIydWXR0xYG1faJqBJyUkT+nXJouVkcQps32SheuYKaJZsXe9+9rISJZBTnL/I
X-Received: by 2002:a05:600c:e557:20b0:4bd:c227:de7b with SMTP id
 5b1f17b1804b1-4bdcf896452mr155559275e9.12.1798303141441; 
 Sat, 26 Dec 2026 08:39:01 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf2a0125d5sm177394965e9.0.2026.12.26.08.38.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 08:39:01 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Sat, 26 Dec 2026 17:38:30 +0100
Message-ID: <20261226163840.397707-10-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226163840.397707-1-angelo.compagnucci@gmail.com>
References: <20261226163840.397707-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 09/19] configs/warp7: use common Wi-Fi setup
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
Depends on:
  - package/wpa_supplicant: let wpa_cli save the config
  - system: add an option to set up Wi-Fi at boot
  - docs/manual: document Wi-Fi support in defconfigs

Not run on the real board, a test is welcome.

 board/warp7/readme.txt  | 9 ++++-----
 configs/warp7_defconfig | 3 ++-
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/board/warp7/readme.txt b/board/warp7/readme.txt
index 39d845bd32..9ffa0025ef 100644
--- a/board/warp7/readme.txt
+++ b/board/warp7/readme.txt
@@ -107,10 +107,9 @@ To boot your newly created system:
 Using Wifi
 ==========
 
-# wpa_passphrase ACCESSPOINTNAME > /etc/wpa.conf
-(enter the wifi password and press enter)
-# wpa_supplicant -iwlan0 -c /etc/wpa.conf &
-# udhcpc -i wlan0
-# ping buildroot.org
+The Wi-Fi interface is wlan0. To connect it to your network, see "Wi-Fi
+support" in the Buildroot manual:
+
+  https://buildroot.org/downloads/manual/manual.html#board-support-wifi
 
 Enjoy!
diff --git a/configs/warp7_defconfig b/configs/warp7_defconfig
index 5fec15d4ba..d8969bf9a6 100644
--- a/configs/warp7_defconfig
+++ b/configs/warp7_defconfig
@@ -4,6 +4,7 @@ BR2_ARM_FPU_NEON_VFPV4=y
 BR2_PACKAGE_HOST_LINUX_HEADERS_CUSTOM_6_12=y
 BR2_ROOTFS_DEVICE_CREATION_DYNAMIC_MDEV=y
 BR2_TARGET_GENERIC_GETTY_PORT="ttymxc0"
+BR2_SYSTEM_DHCP_WIFI="wlan0"
 BR2_ROOTFS_OVERLAY="board/warp7/rootfs_overlay"
 BR2_ROOTFS_POST_IMAGE_SCRIPT="board/freescale/common/imx/post-image.sh"
 BR2_LINUX_KERNEL=y
@@ -17,7 +18,7 @@ BR2_PACKAGE_LINUX_FIRMWARE=y
 BR2_PACKAGE_LINUX_FIRMWARE_BRCM_BCM43XXX=y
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
