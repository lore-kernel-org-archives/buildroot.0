Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7361F606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 19:58:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=F8/tMn/I;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hWwAHzml
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4958B40980;
	Thu, 24 Dec 2026 19:58:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TWzRDbdLK86h; Thu, 24 Dec 2026 19:58:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 45EDC408A5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798142338;
	b=m687VDZ71h7kSOoZYDf5kdXmmcPdPUsHf71LbGGLOagjL0ROw0aAe0ZPTji7eVoc+YVC
	 +1aqrT6lLRn4GHwkWy2bU/kMoLjvAi5ULR5lwLXGV6adf3qsYm8wZxjqAcqKUnQ7R2xKp
	 jgvgPNxp39VSQmRsLGYGhaItKFdHzDvKGCT3YhBtqy0lvAPnlXY3g/lHlBEdsQKqLHjnN
	 Q9rceWXBh6FK6RVGx2HqdK+qdJJaIFVY9YLGcxZutA01BJTAmPKt+gNfCtOyP4GLMDPfK
	 a8GDl0B42fQ0ZH/atnUYERIEhyHTrIsvLSSf6OTowKnBw+Vajx9h+uc1je3pxBzF8gw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798142338;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=3vbgxUmrLj3F74fRsqvvS8dXsXRxQm04bY5nfVSVhHg=;
	b=BG6ytggVZTjt5pUgEHHGrlQOii4mG7pbNGFYrYKIOlsWma4IHvjzqPEYqzLDw7TtOuv1
	 7/srZytrDceSvT+Q7rZJVXLQTcZJpWKQ0V35BCbCzCNQeyLuDyDTw8LoZ9UExDcbyIL54
	 8PWk5fNqM/2eQKhWij2fI3tPb1y2tMRhu0AzMoXHOSfrAYgxT3xE+giRWI2jdFKYNogna
	 u4in4lUGiM2hiugFMp83eB2g7b5WTG3MBiG8fLdCJqE6EJDPzx6ZopWwDC6T7cGTK++B2
	 B1E6Do5OEHRNU/J0UV6sEFVF0VaHJPv0QUHtNZKeLxNLhcmQgVresqulGnqr99BBaDw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798142338;
	bh=3vbgxUmrLj3F74fRsqvvS8dXsXRxQm04bY5nfVSVhHg=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=F8/tMn/IlQcmwqPfDdftt3Hf0p7bg8hfMx4962vmnNl1g6rv6J7sdPrT+x7hRHRU+
	 2q2xj0GtKcoo0Cb400HJoprDd1JBYQBoWMcer/pG5wAEh5sDD7D3v0uSljE8uNnT3X
	 Wa+aHa3nS7utMrFSwP7BZe7Ubsc/ABfesoMgstEcS2pKAj/yedGic+p7pg5LVA+4cO
	 P9fJYIzd2N2iOtiOAWaXY+4CnDRBabSatNvMvhmXRQ/UxoiVJ9KI+ffwi8mjPWwO5r
	 1pL4gibesSkM+cJXwY8ts2dH3D/n99jnRD53/3J0q+59yDV8Waq24SSa2MQv572STY
	 F1d4cax0H8QuA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 45EDC408A5;
	Thu, 24 Dec 2026 19:58:58 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 83873389
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 19:58:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4500060884
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 19:58:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BWPWkX_M4aA6 for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 19:58:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 2320260718
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::231"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::231; helo=mail-lj1-x231.google.com;
 envelope-from=geomatsi@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=hWwAHzml
Received: from mail-lj1-x231.google.com (mail-lj1-x231.google.com
 [IPv6:2a00:1450:4864:20::231])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2320260718
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 19:58:53 +0000 (UTC)
Received: by mail-lj1-x231.google.com with SMTP id
 38308e7fff4ca-3c574cc21ffso5049501fa.0
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 11:58:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798142332; x=1798747132; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=01v6hEWe5bFZYAZPNWdjzn/Z46UlgcFc+lyV5nsmQRc=;
 b=hWwAHzmlKue1v7Tdku4isOn55ZEN2ncFpZMppHD9BbBTfY8Hdi1pjZ+o4FNDd4+7FH
 EiybVBHj/o5FlRxDh3cB/BrePvXkP1aSJQUnb2WFdm4cA0rVuLnTL4XJFEXEY+zmr7ZM
 Tp4bAjfpIL4JeQicr0+9FUp8Zub4/BWLN+rKaTQadTKAKXVVo4QdhHcU30TGVYVswtXC
 TFvZuretg0Y0HbysAiHbC9P9y6aUqQzdJL36NPV6RpYETLOtpOQpxN/KDUWBihG/KfM5
 2OXo6OC5ZrNOWM5FenpK5bXgb6C8GgjZPxYOm7kNAp35XD4NMFQZPGyn7d0SKQS+UMKi
 RpuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798142332; x=1798747132;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=01v6hEWe5bFZYAZPNWdjzn/Z46UlgcFc+lyV5nsmQRc=;
 b=KtWdTNtHRrkucUyJmYtc8YyKRy9Ob2JUk5tNC1Edgzbod/bJCcpzG0kGgajg9YNrVi
 YwSPQi9w9FWBAuXUM+9TQYq0SFDcBJmllGYxXx68A1HdJHpzaSx5HASdsWUwU0ZgRvkL
 bwHOCkWbZXZsfG6Mqi84tmC6YG6t0fMUA94f8fwBG3MvOv7hs8viO47H3ZImqypfhWji
 WOzy5F+48cZV4ewbmnAExWoPqDaId0Y8rTokOPTR6UMwYU7zbJLF4B/HZcx7/kKkbTbn
 x3tlck1+7DmC6qBKr5ptqjExU3mmHheJOdhYh7xTiBu6psSFQqVErtZACEyhpRkRrDmA
 FxOw==
X-Gm-Message-State: AB4q+uFhaziFdU/KfF5OPd1gPLO7t+N5MBoAsVBdlCZmz0TEMOusXt6I
 GhyBmIXeEe+wCNoxRCNkSYL2IC01OyCkXBIFN2K9TeSC7XgvQh2CZWj9HfXBsgvA
X-Gm-Gg: AZFdTZfIPikteCK1831EYGzkkZdWUycBLZHw9jKzSnqzBfWUR/gh8rNx7uqKDEKmQxI
 Dxeap7tUhmEI+WncntIX3TqOTdXDmciAk28pNldkWO1xGyrbbkqeouP39IVt5ke1ZZaMTxGRxEF
 MtWG3S9qa42ySNMQ5zKteMwHIMF3zA6nAoH6/pmhYfDW+/6eYnYYYaDc2EuklZpLGyhArJ/WasC
 6T16nWp+YUl1VqQJln5/+YQpY5EmJDGz+YvzPTFd+noinldU6vn096hRBRtQk1BjeUXQgtdwEBd
 uRdna+FV9WMdAoh9xTo3E297cloT1unMFqmvei8q/4CElnaGz0gyC6aJXRJHZKwvZFW5hXDIpAh
 F89Vl5jowMlQs4GHuCAVjzpPKaUhInAqViSHDRrvzHEvQD5Wiec4qLodB1nN5BHGAh4ZrCUxueG
 K4km9M9Ms9Shnuqd9QFdHO3dR/yYRwIMx1ecq5/Sq0h+A7+HIueHLrPAxA/KpH7mEdLmkYgZcKY
 UfWNTQyV10YmZD2zvl3DvYoT849eZbNs+aP7BFcfR+GAHwY7vLdvZl4WQafxHW1+/ojkMV2ORnj
 npHeehPu3M4NY2SYkyQCkcGNK0ER/pyLPs93YbiqYc51
X-Received: by 2002:a05:6512:1195:b0:5c5:db80:e2c2 with SMTP id
 2adb3069b0e04-5c5db80e376mr126633e87.22.1798142331381; 
 Thu, 24 Dec 2026 11:58:51 -0800 (PST)
Received: from curiosity ([5.188.167.245])
 by smtp.googlemail.com with ESMTPSA id
 2adb3069b0e04-5c5af6b5226sm1424709e87.4.2026.12.24.11.58.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 11:58:50 -0800 (PST)
From: Sergey Matyukevich <geomatsi@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 24 Dec 2026 22:57:57 +0300
Message-ID: <20261224195833.1740508-3-geomatsi@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261224195833.1740508-1-geomatsi@gmail.com>
References: <20261224195833.1740508-1-geomatsi@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 2/4] configs/linksprite_pcduino: update bsp
 versions
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Sergey Matyukevich <geomatsi@gmail.com>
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

Switch to the new Linux LTS v7.3 and to U-Boot 2026.10.
Switch to Bootlin stable glibc toolchain.

Signed-off-by: Sergey Matyukevich <geomatsi@gmail.com>
---
 .../pcduino/patches/linux-headers/linux-headers.hash      | 1 -
 board/linksprite/pcduino/patches/linux/linux.hash         | 2 +-
 board/linksprite/pcduino/patches/uboot/uboot.hash         | 2 +-
 configs/linksprite_pcduino_defconfig                      | 8 +++++---
 4 files changed, 7 insertions(+), 6 deletions(-)
 delete mode 120000 board/linksprite/pcduino/patches/linux-headers/linux-headers.hash

diff --git a/board/linksprite/pcduino/patches/linux-headers/linux-headers.hash b/board/linksprite/pcduino/patches/linux-headers/linux-headers.hash
deleted file mode 120000
index 5808d92afe..0000000000
--- a/board/linksprite/pcduino/patches/linux-headers/linux-headers.hash
+++ /dev/null
@@ -1 +0,0 @@
-../linux/linux.hash
\ No newline at end of file
diff --git a/board/linksprite/pcduino/patches/linux/linux.hash b/board/linksprite/pcduino/patches/linux/linux.hash
index aea771e7bf..78bf94de49 100644
--- a/board/linksprite/pcduino/patches/linux/linux.hash
+++ b/board/linksprite/pcduino/patches/linux/linux.hash
@@ -1,2 +1,2 @@
 # From https://www.kernel.org/pub/linux/kernel/v6.x/sha256sums.asc
-sha256  c89809cc777d50f1ea484a118630281a26383707a0e752c96fd834f6e765deae  linux-6.12.3.tar.xz
+sha256  87363c24f10e06321eb362765521094e94471f6bff8bce2d6b3e40f39f004953  linux-7.3.tar.xz
diff --git a/board/linksprite/pcduino/patches/uboot/uboot.hash b/board/linksprite/pcduino/patches/uboot/uboot.hash
index 904fa56c02..66c72d3afd 100644
--- a/board/linksprite/pcduino/patches/uboot/uboot.hash
+++ b/board/linksprite/pcduino/patches/uboot/uboot.hash
@@ -1,2 +1,2 @@
 # Locally calculated
-sha256  b28daf4ac17e43156363078bf510297584137f6df50fced9b12df34f61a92fb0  u-boot-2024.10.tar.bz2
+sha256  3f856da3cbbc93af51ff95fde18588a348b4a26723b01d9841e999d988481015  u-boot-2026.10.tar.bz2
diff --git a/configs/linksprite_pcduino_defconfig b/configs/linksprite_pcduino_defconfig
index a9fe21991f..593f41f90d 100644
--- a/configs/linksprite_pcduino_defconfig
+++ b/configs/linksprite_pcduino_defconfig
@@ -1,6 +1,8 @@
 BR2_arm=y
 BR2_cortex_a8=y
-BR2_PACKAGE_HOST_LINUX_HEADERS_CUSTOM_6_12=y
+BR2_TOOLCHAIN_EXTERNAL=y
+BR2_TOOLCHAIN_EXTERNAL_BOOTLIN=y
+BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_ARMV7_EABIHF_GLIBC_STABLE=y
 BR2_GLOBAL_PATCH_DIR="board/linksprite/pcduino/patches"
 BR2_DOWNLOAD_FORCE_CHECK_HASHES=y
 BR2_TARGET_GENERIC_HOSTNAME="pcduino"
@@ -12,7 +14,7 @@ BR2_ROOTFS_POST_IMAGE_SCRIPT="support/scripts/genimage.sh"
 BR2_ROOTFS_POST_SCRIPT_ARGS="-c $(BINARIES_DIR)/genimage.cfg"
 BR2_LINUX_KERNEL=y
 BR2_LINUX_KERNEL_CUSTOM_VERSION=y
-BR2_LINUX_KERNEL_CUSTOM_VERSION_VALUE="6.12.3"
+BR2_LINUX_KERNEL_CUSTOM_VERSION_VALUE="7.3"
 BR2_LINUX_KERNEL_DEFCONFIG="sunxi"
 BR2_LINUX_KERNEL_CONFIG_FRAGMENT_FILES="board/linksprite/pcduino/linux-extras.config"
 BR2_LINUX_KERNEL_DTS_SUPPORT=y
@@ -31,7 +33,7 @@ BR2_TARGET_ROOTFS_EXT2_4=y
 BR2_TARGET_UBOOT=y
 BR2_TARGET_UBOOT_BUILD_SYSTEM_KCONFIG=y
 BR2_TARGET_UBOOT_CUSTOM_VERSION=y
-BR2_TARGET_UBOOT_CUSTOM_VERSION_VALUE="2024.10"
+BR2_TARGET_UBOOT_CUSTOM_VERSION_VALUE="2026.10"
 BR2_TARGET_UBOOT_BOARD_DEFCONFIG="Linksprite_pcDuino"
 BR2_TARGET_UBOOT_NEEDS_DTC=y
 BR2_TARGET_UBOOT_NEEDS_PYLIBFDT=y
-- 
2.56.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
