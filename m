Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5145606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 19:59:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=BoI47cOC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M071AbQ0
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 35BF040A76;
	Thu, 24 Dec 2026 19:59:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2oChc9eH-875; Thu, 24 Dec 2026 19:58:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 66FA3408A5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798142339;
	b=KeskzCS5FCL7uiXdc+/zvjUXehqdW71ccDRDgDoDTIDrmIIoeFTjWNuxcPkcr67ZAe5C
	 IgC4k9pjd/5mXwBmL4Ynv/bcoe7irU7OmfViIGg9IRUA7w+B02mb8IE2iRDwzvooLJrMa
	 06gJNs81TkCxgEDjdjVBVOLzj0aunN9PiViPDZblIjIMtBxivGghHKA8lSq8zRsOh+qZQ
	 JaSuU/c3RBfjy6NXyCJcYTeIaq2gb9H43zxPQuSO6Npr/UqTe95QnYvPhI9ys2C7oIW1X
	 TWg8yd5RY1j+X+13uc5wYUUa6S8xely60CRmvJUOGl/irui0Lr32Xm9VEENryATbQRw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798142339;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=w5+PeLy3vo46ybpY+Zv3NyqLpIKs6y6NqgmUJkvUE4M=;
	b=mtoduMumErxKSkjLQ5f3THkhdN9u27eUblzrPaCDSsc2MI5pvzojNX1qC/uKzktpNf5Z
	 T6PJ8Q+uFerqruzwsYFEYxqb2tKE/INuT9n+F4HEKs3aSLkGHaiG2Z8yM4jnzRhMwzZzw
	 aP2b/jzw26mmFE1cxfZ/5LMOvE7E6S+y6yWBFgzJvmEDMfcWmOM8c92zLVqRBzj85LP+q
	 nZHLbUCo1Sd9NHN3P/+JtW2xdSfmhBcX0kipgopt6WrubaOjKYplYPzrEnIeMNBLRoVQK
	 cg7VWQRL7im8igXEqhDtxhFXlEywSOoKXK+t773xYUqERY6lyKH/QA2l4hi1B2KQ1fA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798142339;
	bh=w5+PeLy3vo46ybpY+Zv3NyqLpIKs6y6NqgmUJkvUE4M=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=BoI47cOCc87YLEaGnEkiLsYNy3FhKGN48NKON7ZDArIXKchinW2MUh+081l/vVT0l
	 P6A7CH1k2EXTbP/RMQpfAc6TE9I1ufd/snrfNCgPc4POThwUI9uaDD8T87MUsoW2+n
	 TOWlWwOS6Pb2vT3vYTqlBbCI0zkC/2J49JIPJUWhxcx3myFd17d7U/AUAJoJyIJrAH
	 UYnYHjjLg2lXaNtXfMSTU7re4eUMlUmvmgs5zExDxk4I5BFRFpwGRsr2vUXj3aV90F
	 +HRYyHWfxytVhayo1+5IUBveFh7iHxnqFuu6CYLUkGJj8NxwtfJ5Bt2Eh+3v8C6ySu
	 +R6sH8uhV+0Zw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 66FA3408A5;
	Thu, 24 Dec 2026 19:58:59 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id C7B51389
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 19:58:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A87AC60703
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 19:58:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0lnSpPqD5GCO for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 19:58:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 0EE7A605C9
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::230"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::230; helo=mail-lj1-x230.google.com;
 envelope-from=geomatsi@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=M071AbQ0
Received: from mail-lj1-x230.google.com (mail-lj1-x230.google.com
 [IPv6:2a00:1450:4864:20::230])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0EE7A605C9
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 19:58:54 +0000 (UTC)
Received: by mail-lj1-x230.google.com with SMTP id
 38308e7fff4ca-3c3a4fd233bso17046651fa.3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 11:58:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798142333; x=1798747133; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4mAH9H28wZkXsNH+LqpoutimNj1CdWIER3jUH/neCTs=;
 b=M071AbQ0cQyhf4M3WafM7ZUIx/KbPWR+/hxHVk8/XwOJYCOmwSIMRPP6Z+a5W+J/dn
 4jspGnRG4ZZ017OcNhf5zwCx425bmc9ZYGJ5r1Dqx2gKUSqU7siQGpKkhBZJiVs3Lvyc
 ksPzQu9pnKUmCg771Z8SwDO6pjkLt1ic4Pjo10cnNqyj5tDi36pMLzPgKHVWvJFSIQtB
 0KMWUlUgAfsc5/V4TDvYC5JTR2Emx2EluJJKUbkMh5Dndyxp/6rcufiWQB9/qKApTH8t
 Ck9ehHJq62l/Fw+XX6rf1SEr48Itgwl3CSgUlVHYqhT41PfRijZdClaRVUGynpcqmgan
 sdoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798142333; x=1798747133;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=4mAH9H28wZkXsNH+LqpoutimNj1CdWIER3jUH/neCTs=;
 b=UDbZCW2fxw9PvTL3ToAK6ng5V14/1YIQtL/etpVaa73a6+C9pKGh/zcMIEnwvsqcYq
 cqfrysOgvrex1+MCJD3kzVgqyZ4pnyGfrjVgPdDyc5C3tfKjd+m/fjDQGT8VIa+shZho
 FmZwwaC/8w7Ho//o1NHIF7XdwJ4uDZ8piibbH7mQKRg+3p8rOD7f1udEzvv9jIUSFDQ2
 azsGdkALpQ0ur+dhp5o/IU+HLurj6yRjMs+v8aPCfEobU7TKeOw7DRu60Cuhpsg6N+66
 X9wMJafabWhhPWi/ziy0oNHAObuggCzUiNDrPbNxl1qgSqPsDzzU2f7GzsXmvjRV6Ik3
 4xwg==
X-Gm-Message-State: AB4q+uFkC+hNTZiUhGGMxncPLyRNT8s63YmBlProPUKYDW1HdX3qGJO6
 Z1FB7XltBf07Azo2hPzUMa9jWW2EurO4IoZRejs04vqYZar21SFICt2fTMnJyN5B
X-Gm-Gg: AZFdTZe8Ws1bXA7MfHSCTbDGQXBRzCi3qIEjybv113rrGVhJJg3lUjbwoeeFtKQa5Un
 6IROS8/GQX3pOuCJTw45qR+/hpAlXlZUTVe1tMXc0CUS2dVjsbb1TK6FkTb0LK1HDvKaFLQZ0N+
 4HND2AwQ69kKCyMRBORq6TM7sXmUqpLmy5a/o5YfepmEqU9x+1566BEyR0crIz1z8L8cOa6zL6p
 7OsW3jG/WnF/cybCOaiOmr/eu8jHm3+bhkhQrWqUWOBr99bBt6gzB5dXBopZw9+Kjqf4qRf1KNb
 wDio8d5rda4EttaX2mgumsaxoMsGcSWY7huRj0qHcZX3QQrBVmInmcT2V9Yn1dYIuleU+JtA04+
 Hb2pEZ0rHYqJvBd0+BCig4YzKOGOGWxie9Iub0elDOyzFa4rPV0fsYlwD47mqxsVCxuMeev2qaa
 JevdZb5OwzZrIstYbiAkcTTS2tvJD94R/7wQ9RiKLccRgckAYQ7x0cs8L1qFB6JhnCb7FVEKiKf
 8xwAa7TBKdrVBmaC9z0G689sK3d5S2mSD0P7EGi2rnHvetCthjOC5c8LPATerzlEx0AuqFXi77o
 yGGfRF9w04ELML6Skou55YfnQOOzRN7c8U32ajxmW9qW
X-Received: by 2002:a05:6512:3b06:b0:5c5:d8a5:8eae with SMTP id
 2adb3069b0e04-5c5d8a5a91amr283144e87.51.1798142332438; 
 Thu, 24 Dec 2026 11:58:52 -0800 (PST)
Received: from curiosity ([5.188.167.245])
 by smtp.googlemail.com with ESMTPSA id
 2adb3069b0e04-5c5af6b5226sm1424709e87.4.2026.12.24.11.58.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 11:58:51 -0800 (PST)
From: Sergey Matyukevich <geomatsi@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 24 Dec 2026 22:57:58 +0300
Message-ID: <20261224195833.1740508-4-geomatsi@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261224195833.1740508-1-geomatsi@gmail.com>
References: <20261224195833.1740508-1-geomatsi@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 3/4] configs/orangepi_pc_plus: update bsp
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
 .../patches/linux-headers/linux-headers.hash              | 1 -
 board/orangepi/orangepi-pc-plus/patches/linux/linux.hash  | 2 +-
 board/orangepi/orangepi-pc-plus/patches/uboot/uboot.hash  | 2 +-
 configs/orangepi_pc_plus_defconfig                        | 8 +++++---
 4 files changed, 7 insertions(+), 6 deletions(-)
 delete mode 120000 board/orangepi/orangepi-pc-plus/patches/linux-headers/linux-headers.hash

diff --git a/board/orangepi/orangepi-pc-plus/patches/linux-headers/linux-headers.hash b/board/orangepi/orangepi-pc-plus/patches/linux-headers/linux-headers.hash
deleted file mode 120000
index 5808d92afe..0000000000
--- a/board/orangepi/orangepi-pc-plus/patches/linux-headers/linux-headers.hash
+++ /dev/null
@@ -1 +0,0 @@
-../linux/linux.hash
\ No newline at end of file
diff --git a/board/orangepi/orangepi-pc-plus/patches/linux/linux.hash b/board/orangepi/orangepi-pc-plus/patches/linux/linux.hash
index aea771e7bf..78bf94de49 100644
--- a/board/orangepi/orangepi-pc-plus/patches/linux/linux.hash
+++ b/board/orangepi/orangepi-pc-plus/patches/linux/linux.hash
@@ -1,2 +1,2 @@
 # From https://www.kernel.org/pub/linux/kernel/v6.x/sha256sums.asc
-sha256  c89809cc777d50f1ea484a118630281a26383707a0e752c96fd834f6e765deae  linux-6.12.3.tar.xz
+sha256  87363c24f10e06321eb362765521094e94471f6bff8bce2d6b3e40f39f004953  linux-7.3.tar.xz
diff --git a/board/orangepi/orangepi-pc-plus/patches/uboot/uboot.hash b/board/orangepi/orangepi-pc-plus/patches/uboot/uboot.hash
index 904fa56c02..66c72d3afd 100644
--- a/board/orangepi/orangepi-pc-plus/patches/uboot/uboot.hash
+++ b/board/orangepi/orangepi-pc-plus/patches/uboot/uboot.hash
@@ -1,2 +1,2 @@
 # Locally calculated
-sha256  b28daf4ac17e43156363078bf510297584137f6df50fced9b12df34f61a92fb0  u-boot-2024.10.tar.bz2
+sha256  3f856da3cbbc93af51ff95fde18588a348b4a26723b01d9841e999d988481015  u-boot-2026.10.tar.bz2
diff --git a/configs/orangepi_pc_plus_defconfig b/configs/orangepi_pc_plus_defconfig
index 878c7294de..ee11ac3243 100644
--- a/configs/orangepi_pc_plus_defconfig
+++ b/configs/orangepi_pc_plus_defconfig
@@ -1,7 +1,9 @@
 BR2_arm=y
 BR2_cortex_a7=y
 BR2_ARM_FPU_VFPV4=y
-BR2_PACKAGE_HOST_LINUX_HEADERS_CUSTOM_6_12=y
+BR2_TOOLCHAIN_EXTERNAL=y
+BR2_TOOLCHAIN_EXTERNAL_BOOTLIN=y
+BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_ARMV7_EABIHF_GLIBC_STABLE=y
 BR2_GLOBAL_PATCH_DIR="board/orangepi/orangepi-pc-plus/patches"
 BR2_DOWNLOAD_FORCE_CHECK_HASHES=y
 BR2_TARGET_GENERIC_HOSTNAME="OrangePi_PC_Plus"
@@ -13,7 +15,7 @@ BR2_ROOTFS_POST_IMAGE_SCRIPT="support/scripts/genimage.sh"
 BR2_ROOTFS_POST_SCRIPT_ARGS="-c $(BINARIES_DIR)/genimage.cfg"
 BR2_LINUX_KERNEL=y
 BR2_LINUX_KERNEL_CUSTOM_VERSION=y
-BR2_LINUX_KERNEL_CUSTOM_VERSION_VALUE="6.12.3"
+BR2_LINUX_KERNEL_CUSTOM_VERSION_VALUE="7.3"
 BR2_LINUX_KERNEL_DEFCONFIG="sunxi"
 BR2_LINUX_KERNEL_CONFIG_FRAGMENT_FILES="board/orangepi/orangepi-pc-plus/linux-extras.config"
 BR2_LINUX_KERNEL_DTS_SUPPORT=y
@@ -34,7 +36,7 @@ BR2_TARGET_ROOTFS_EXT2_4=y
 BR2_TARGET_UBOOT=y
 BR2_TARGET_UBOOT_BUILD_SYSTEM_KCONFIG=y
 BR2_TARGET_UBOOT_CUSTOM_VERSION=y
-BR2_TARGET_UBOOT_CUSTOM_VERSION_VALUE="2024.10"
+BR2_TARGET_UBOOT_CUSTOM_VERSION_VALUE="2026.10"
 BR2_TARGET_UBOOT_BOARD_DEFCONFIG="orangepi_pc_plus"
 BR2_TARGET_UBOOT_NEEDS_DTC=y
 BR2_TARGET_UBOOT_NEEDS_PYLIBFDT=y
-- 
2.56.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
