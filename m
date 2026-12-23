Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31D19606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 18:20:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=BIjanAxH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JcFUtuAE
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 07F1081086;
	Wed, 23 Dec 2026 18:20:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hqtWtAFQZA-P; Wed, 23 Dec 2026 18:20:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org F30C3810CC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798050013;
	b=IBVf2LWdUqL0QNlg/gEXAqWa+Y31hQs7onC8bfyf85DiiTuYBoLHLFqPZXaIaLzn9W3E
	 djeetRW7Ij/jhuIbMbKjs7MlE8AqykaP/7EiCN0La1Fxj0HW0crFcoVmg2ceFZi7oSt9f
	 vNxegg4k9zDyHZyyKRmSoKtXl6VI+pjWZbW2dLVNumt2N8o6WcvnLl9lvs/U7zk9cqZGD
	 gh6V2jvKLKu0nwaGuXkqer1kD6uBjUIAMuX1bd4YWa3ussCohH5v+umiidB5iXXxxQNyJ
	 fcqRGe0jGwUcVQNwZ9XhD5RelNW8PrTelho2neNIrLVhwbA0IXbf+mqlTBQX9hOCe9g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798050013;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=7wKw/+Y41w7golTZRy96fGZ0BuY82pYIqShiWwVuMXs=;
	b=Ipkke+V1m/EJjvC6jXFyxstq7HYXJHajIk+z89YYrWNglekc9eFVzTjALHvaefjDgWTP
	 cjslX/B4si2k9KbRTmvzV/Liz1YW4waW+dj6bpNP+kgKyOQejb3juoHC56YnfYdaFkYim
	 nqOrhflkkvCR8ZeCZY1tLZLYEHc1azSs5rtbjs8y2TgBQYcrD+dAtLCB5nLytOYTzkCAy
	 qeuts0gnuYcN1AiE1I3x5g+I5PdBuM9cx1WurDTZa5Lkd4PsCN1LeedxnFhHeFLRuvLSf
	 YXZdFRndyYLV3+ellzc74ZlhVSyzqEvleD4TLdZRISLMXzsQqwAhW0g3mk1LZCN/08w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JcFUtuAE;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798050013;
	bh=7wKw/+Y41w7golTZRy96fGZ0BuY82pYIqShiWwVuMXs=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=BIjanAxH2vlwsZE9hcblLpclf9/F6GU+A0Qce0+POgQKF1MZ8C4C6MGPoDvxym8rv
	 1BeRCs8WIWr7KLOCdfMLsxx5RGM0GEBQz4bg9XCyn27g7ilTnJmKVqSQ/Ql3xMOFbw
	 hlhbEPVR10ODFjAeATQQClF3RUr/QBKopsv1b59NXUfVgto6G2fM6CmBZ2pWo9i9GI
	 XuvjMjltlW2tioO75fKOq21XmzFoFXi9PfmzwBFLeSNaWGOqB+1zHws/b2KrQcREQZ
	 sAnLA5NXrlUs+VSF7dhgz1n5KgRXP7LNWe0AIpHIcmbnEqQHz05EDX73PQlz1N1CVc
	 RGjaTBF2N/jaQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id F30C3810CC;
	Wed, 23 Dec 2026 18:20:12 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id C6B2C1A6
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 18:20:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C421F81086
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 18:20:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xpQHKbJIoANh for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 18:20:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 97545810CC
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::229"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::229; helo=mail-lj1-x229.google.com;
 envelope-from=geomatsi@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=JcFUtuAE
Received: from mail-lj1-x229.google.com (mail-lj1-x229.google.com
 [IPv6:2a00:1450:4864:20::229])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 97545810CC
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 18:20:09 +0000 (UTC)
Received: by mail-lj1-x229.google.com with SMTP id
 38308e7fff4ca-3c2b7c03566so13751821fa.0
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 10:20:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798050007; x=1798654807; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=e8dEFFQAt1/Zbh/WVg8u7uya/8gshs1ItlySm8OWIKA=;
 b=JcFUtuAEAl+vrSa7SUAL3b7HVsq1ItWT8OqNF5eeLqg9ihyouDlSTM9Iu+qIJgZk1K
 F9m31sw1esglrRD4IfaZFspBZHqZCTOy3DDjrhneLGLLfk8V3WTPZqDcVR/mabr8SSSP
 UeHzeEMqiaBBvEpJZ0K+aNN2NJCXnSQZ4ePzF0Amd6hlCyM/eIBgnKvWIe642SOUJdrv
 Z0StzSe4p+igu3ke3tGSyngXvvdXq4Wf6z10nYGvl5p2nam2Lge5I78BYHBHLxdo3wag
 8mAtkhm+OG2E7e2hSLBLbwo6OZgj4I1lT3oICLd7pEJdFm4ZpVij3uiNAGR4H209frgn
 ICAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798050007; x=1798654807;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=e8dEFFQAt1/Zbh/WVg8u7uya/8gshs1ItlySm8OWIKA=;
 b=lT2SGlqe59DbMzn0vXIXpStzlg4vJti8ITha+hqZO//I3L5q3H2IhMcehdzyASyXwl
 e1k4iGKVLPl3WHfX3XUmRIR6ZPC+R7uE8O5ymd+5tKNg3xniuXwmLQECvWohJwNVwHzq
 hZwL7pJ5f/3EWZH3wqcsvQ0MuUk9yg9sGwHY216xBsREEPH2n74wCDzspbid5PT2D7cx
 nDpIbHZNBqw7kHI5KG08l2Gr9kCnCr3I6jXOUZpB/ZLQTFzDmZXj8iKHjg9FoxKv5ETJ
 vWD99wMAIGscuvc+UyPs9MccALLLsZcovh7JuWHPnRn3uyT/B5TpkIVeV/0qfd/ngLo0
 KnXg==
X-Gm-Message-State: AB4q+uEoBly4ejaLz3ti/mENNXGtGsZPR+Oqv10IcLUq0ScWiwF3q75u
 gmShL2ovSMgZmftbtxqBsFiNsbeKaNYJt0mw5yerRNHXN+QYPRedPM6Lpoz1Tvl8
X-Gm-Gg: AZFdTZf82miCvDQ8+MYPkXIFVUTpioHjdu7XfFRKCHOYs8mD2vbTCEG2H9mGb+5odTY
 WvUsFhb+Af6KhXO5YqfoDvhPeMip5baDAXd7aQ0+LuHsJVg0eJp+G5oi6OUMIn0jZn4cpfDF/+h
 v69e/dnqrK0G57d0wMTOhfVVEQ1Td1sulLr7xkp7FIYWsHEKSnHW0ZsPVB3X6nkIerNhbway32Z
 pVc1ky+wEF5V93Fj7ralT5dFei/4o2H+KV7bG31EpGp6lkoEtW3vl2O0h5rec4N/fbw129orGGk
 EDc5gzBbnFgULseXtNljfR8Jl8hwQ+sKSsiZUmVi+yxZVPtBt9pFPLsq5CXm9Mt7GLT6hS9CKD/
 GlsUMK0a5afKB2/8ETS6jRMooBFEB7XZW84MiZryPrJxxUDwNiqi12zgpZJLPAABmT8rjX4jDPk
 Y4/FY713QuM6ZoI7ET23YQ0GQAFRTZ/ZY7uuz0BJlu9LA97n6iGIBJHAarEg/rjXSDt/4p+kMzU
 ChoL0/4TmpRevwLPZdJE4xko+HAZv6GZC36ezMwigVtrRRL8OOcAql5llAGGY6IhIq0yTM0NmmF
 v2ltgUcJbqBDZl8RXhQDryH0FN/2bL+79QJhfxdOJwXT
X-Received: by 2002:a05:6512:304d:b0:5bf:d6b6:888d with SMTP id
 2adb3069b0e04-5c5a3cfd8edmr1543073e87.18.1798050006714; 
 Wed, 23 Dec 2026 10:20:06 -0800 (PST)
Received: from curiosity ([5.188.167.245])
 by smtp.googlemail.com with ESMTPSA id
 2adb3069b0e04-5c581735ec2sm2605356e87.75.2026.12.23.10.20.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 10:20:04 -0800 (PST)
From: Sergey Matyukevich <geomatsi@gmail.com>
To: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 21:19:20 +0300
Message-ID: <20261223181949.3763170-3-geomatsi@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261223181949.3763170-1-geomatsi@gmail.com>
References: <20261223181949.3763170-1-geomatsi@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 2/2] configs/orangepi_zero_plus2: update bsp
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
Cc: Jagan Teki <jagan@amarulasolutions.com>,
 Sergey Matyukevich <geomatsi@gmail.com>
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

Switch to the new Linux release 7.4. Switch to U-Boot 2026.10 and
ATF 2.14. Switch to Bootlin stable glibc toolchain.

Signed-off-by: Sergey Matyukevich <geomatsi@gmail.com>
---
 .../arm-trusted-firmware/arm-trusted-firmware.hash     |  2 +-
 .../patches/linux-headers/linux-headers.hash           |  1 -
 .../orangepi-zero-plus2/patches/linux/linux.hash       |  4 ++--
 .../orangepi-zero-plus2/patches/uboot/uboot.hash       |  2 +-
 configs/orangepi_zero_plus2_defconfig                  | 10 ++++++----
 5 files changed, 10 insertions(+), 9 deletions(-)
 delete mode 120000 board/orangepi/orangepi-zero-plus2/patches/linux-headers/linux-headers.hash

diff --git a/board/orangepi/orangepi-zero-plus2/patches/arm-trusted-firmware/arm-trusted-firmware.hash b/board/orangepi/orangepi-zero-plus2/patches/arm-trusted-firmware/arm-trusted-firmware.hash
index 8b77e1f165..0bf70b5542 100644
--- a/board/orangepi/orangepi-zero-plus2/patches/arm-trusted-firmware/arm-trusted-firmware.hash
+++ b/board/orangepi/orangepi-zero-plus2/patches/arm-trusted-firmware/arm-trusted-firmware.hash
@@ -1,2 +1,2 @@
 # Locally calculated
-sha256  c0f23ccc71c49989e9ad238acf334473c17b7c88f79a20c829c3d443e3794a22  arm-trusted-firmware-v2.11-git4.tar.gz
+sha256  6fd749e53c455aec3418288630544e7552bbffab4442ddc48b20ebef9aee87ff  arm-trusted-firmware-v2.14-git4.tar.gz
diff --git a/board/orangepi/orangepi-zero-plus2/patches/linux-headers/linux-headers.hash b/board/orangepi/orangepi-zero-plus2/patches/linux-headers/linux-headers.hash
deleted file mode 120000
index 5808d92afe..0000000000
--- a/board/orangepi/orangepi-zero-plus2/patches/linux-headers/linux-headers.hash
+++ /dev/null
@@ -1 +0,0 @@
-../linux/linux.hash
\ No newline at end of file
diff --git a/board/orangepi/orangepi-zero-plus2/patches/linux/linux.hash b/board/orangepi/orangepi-zero-plus2/patches/linux/linux.hash
index aea771e7bf..f78c437ec3 100644
--- a/board/orangepi/orangepi-zero-plus2/patches/linux/linux.hash
+++ b/board/orangepi/orangepi-zero-plus2/patches/linux/linux.hash
@@ -1,2 +1,2 @@
-# From https://www.kernel.org/pub/linux/kernel/v6.x/sha256sums.asc
-sha256  c89809cc777d50f1ea484a118630281a26383707a0e752c96fd834f6e765deae  linux-6.12.3.tar.xz
+# From https://www.kernel.org/pub/linux/kernel/v7.x/sha256sums.asc
+sha256  59e4a4492710120c2bbbb4308a230137d40e5c3addfda656ef443153f02c5db6  linux-7.4.tar.xz
diff --git a/board/orangepi/orangepi-zero-plus2/patches/uboot/uboot.hash b/board/orangepi/orangepi-zero-plus2/patches/uboot/uboot.hash
index 904fa56c02..66c72d3afd 100644
--- a/board/orangepi/orangepi-zero-plus2/patches/uboot/uboot.hash
+++ b/board/orangepi/orangepi-zero-plus2/patches/uboot/uboot.hash
@@ -1,2 +1,2 @@
 # Locally calculated
-sha256  b28daf4ac17e43156363078bf510297584137f6df50fced9b12df34f61a92fb0  u-boot-2024.10.tar.bz2
+sha256  3f856da3cbbc93af51ff95fde18588a348b4a26723b01d9841e999d988481015  u-boot-2026.10.tar.bz2
diff --git a/configs/orangepi_zero_plus2_defconfig b/configs/orangepi_zero_plus2_defconfig
index 6433517be8..9c06a7b3d3 100644
--- a/configs/orangepi_zero_plus2_defconfig
+++ b/configs/orangepi_zero_plus2_defconfig
@@ -1,5 +1,7 @@
 BR2_ARM_FPU_VFPV4=y
-BR2_PACKAGE_HOST_LINUX_HEADERS_CUSTOM_6_12=y
+BR2_TOOLCHAIN_EXTERNAL=y
+BR2_TOOLCHAIN_EXTERNAL_BOOTLIN=y
+BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_AARCH64_GLIBC_STABLE=y
 BR2_GLOBAL_PATCH_DIR="board/orangepi/orangepi-zero-plus2/patches"
 BR2_DOWNLOAD_FORCE_CHECK_HASHES=y
 BR2_TARGET_GENERIC_ISSUE="Welcome to Orangepi Zero Plus2"
@@ -10,7 +12,7 @@ BR2_ROOTFS_POST_IMAGE_SCRIPT="support/scripts/genimage.sh"
 BR2_ROOTFS_POST_SCRIPT_ARGS="-c $(BINARIES_DIR)/genimage.cfg"
 BR2_LINUX_KERNEL=y
 BR2_LINUX_KERNEL_CUSTOM_VERSION=y
-BR2_LINUX_KERNEL_CUSTOM_VERSION_VALUE="6.12.3"
+BR2_LINUX_KERNEL_CUSTOM_VERSION_VALUE="7.4"
 BR2_LINUX_KERNEL_USE_ARCH_DEFAULT_CONFIG=y
 BR2_LINUX_KERNEL_CONFIG_FRAGMENT_FILES="board/orangepi/orangepi-zero-plus2/linux-extras.config"
 BR2_LINUX_KERNEL_DTS_SUPPORT=y
@@ -30,12 +32,12 @@ BR2_TARGET_ROOTFS_EXT2_4=y
 BR2_TARGET_ROOTFS_EXT2_SIZE="256M"
 BR2_TARGET_ARM_TRUSTED_FIRMWARE=y
 BR2_TARGET_ARM_TRUSTED_FIRMWARE_CUSTOM_VERSION=y
-BR2_TARGET_ARM_TRUSTED_FIRMWARE_CUSTOM_VERSION_VALUE="v2.11"
+BR2_TARGET_ARM_TRUSTED_FIRMWARE_CUSTOM_VERSION_VALUE="v2.14"
 BR2_TARGET_ARM_TRUSTED_FIRMWARE_PLATFORM="sun50i_a64"
 BR2_TARGET_UBOOT=y
 BR2_TARGET_UBOOT_BUILD_SYSTEM_KCONFIG=y
 BR2_TARGET_UBOOT_CUSTOM_VERSION=y
-BR2_TARGET_UBOOT_CUSTOM_VERSION_VALUE="2024.10"
+BR2_TARGET_UBOOT_CUSTOM_VERSION_VALUE="2026.10"
 BR2_TARGET_UBOOT_BOARD_DEFCONFIG="orangepi_zero_plus2"
 BR2_TARGET_UBOOT_NEEDS_DTC=y
 BR2_TARGET_UBOOT_NEEDS_PYLIBFDT=y
-- 
2.56.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
