Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2F77606A333
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 18:20:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=YftBc8Ca;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T5uqAkCx
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id EB37F60B1A;
	Wed, 23 Dec 2026 18:20:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id w8mUHaBLOPD8; Wed, 23 Dec 2026 18:20:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org AF6E960B05
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798050010;
	b=iX33M/3DH8TNq9iuu7wFqkQFYXNp+jkbA5uasfyZ8uEGAgdST7u5ArDRW/EbWAN1qJ5S
	 t5ItCzpu5aH0TWzlt2Jj83rfWRN+fmgJnaafSp9lhR8qM0nKdb7Tpv+npRrdSWhfzmpry
	 +CeohuLeNbBc8Nk0DADTFrEDlTYpaxBk6lnyHVU9zpnzs0TrJEeC6jqiezv+ysu+GpmdN
	 m2Jbor+j3Yd0bMMkqO4q2lpMFbQZJTMAH4GwrvT+/6c1D8D7mruwJoJDDaOtRac1sv58g
	 oo+t03+jt3vGAnS3eJWUqc0Q+PTDlc1GwRrF2sboV2zZGnYWvAvfLEeo7taGWXzr8Og==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798050010;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=e/ROJ7YqJLOfj3VGpVXQy1voYG2PPUrsp6URbV9+6Qo=;
	b=RqGlGaejdACuP8A3mZlBD8RBDGmOL0HKjxXFFDe3me1m8NNjZ2Ah0CV+PaOri00pBv/W
	 aZ4Xevtl7TLMl8equZDfietPEMJ4w2AenS2igYR+hehSpBb8FqhA47wtpHKb39GJ96KVG
	 2RqzvC+aIB85ai/5N/RlmgG2OakL4VJOPl+mqIzG2uff5hliWC804WDizZbva+QQspgCK
	 Yfl47mp3FH1x4QtctbLI46rjbcl1h6JZdZbIlw1nKbk+BtPVRz+EfsUuJRbujyBMsiFBu
	 GELmTQIsMR8coBVVj6+lUBEg5HMqHxSNe3qfBrgxiaDxBwO/tHwV8NtHRVRIW0iz3ew==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798050010;
	bh=e/ROJ7YqJLOfj3VGpVXQy1voYG2PPUrsp6URbV9+6Qo=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=YftBc8CaDFBGTbsWF/v1bs0rv2vP7BoaTJl40g0Q64z/evYra4xBlQqN5TkU6/Z4y
	 Rd/8wU9b0rRkuH6cXyF3AZpAGrfUYhLC4YBdBW4+gmcxfYwvPys2HWqRB44V/SUtDU
	 /fACOaNUXKOHU/dibcz/o4bcR7XxZn3GCKITd9PG3/gdyiy361KmKfi5SZ8MML4oUv
	 tGLgmIc/XEekB8stgS0+Ek/yhJiJ4/Vr57q1awFXEPs79dMdDH5ZjiZitFLXZssEzq
	 NfF/AipNyqu+NOzpHgMn6iKv7CQ6k4k4NH/yeMJ9rFRno/4pUXezLeQqUlgtSBK3C4
	 jNdHcWZWWPfkA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id AF6E960B05;
	Wed, 23 Dec 2026 18:20:10 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9B87F1A6
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 18:20:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 81B80403DE
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 18:20:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 73SVy5m37nLe for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 18:20:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 36307400A2
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::232"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::232; helo=mail-lj1-x232.google.com;
 envelope-from=geomatsi@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=T5uqAkCx
Received: from mail-lj1-x232.google.com (mail-lj1-x232.google.com
 [IPv6:2a00:1450:4864:20::232])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 36307400A2
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 18:20:06 +0000 (UTC)
Received: by mail-lj1-x232.google.com with SMTP id
 38308e7fff4ca-3c33b8374ceso10240201fa.3
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 10:20:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798050005; x=1798654805; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lPFpeZsxXr+s/By4DgqZaNfc20bN5fZf+fFuMLe+zR4=;
 b=T5uqAkCxHPR5ixpIvOR9lwk+tt+nuVPI3OO0Ir4end1cUFtMgLKHqOv8UikvlhptDv
 SwVOmALhwQWlaUABvmHUYzdU8HihzLDoZF9s6e7JyPeNXIw4RdmL0kUbsInEv4XfHNxr
 2x0+QbBjD3scX730xSNRgoV07wloG31tFbVyRi0Ul8Oe1Rsu0+lnTr1vg+/vCFU8ZYq5
 sPtlJAti+KSRfm7VWIspkwv8W/pkHr8rDmIZ0vcgstmauDzEqqeGF7GMxdDRYj4sI/U3
 tXtnNtOkQBUUYJSRcHjDAIOmKqsh8ZB1wTSk1jaD2rOV5jwelm10eSh/eBGIY96xFHuy
 +f4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798050005; x=1798654805;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=lPFpeZsxXr+s/By4DgqZaNfc20bN5fZf+fFuMLe+zR4=;
 b=O60AyOLcr1da5EhudLfE4OiifLab/4+r1qBxQonZXQBsDl71cblXU85MeOlHN8zqqu
 Dr21LdG3xuvVMPfdTJVsHTAlMV88MyJyRtCVqVQURuCrANj7piTIdyGVDVY7DkKPwwdL
 dcD1mS9EQdWFmfz5muRtQ8oIxgi0cXXxwDqCRk2ajZPjFSb3QCAs0xOrslXBpvqwMZ69
 cL0b8BAIYt+cenUG+p0FXkwukFo2ddLs5Fx/Fslbh0wVb02rPJ3eorFo5Usn6vArRrK/
 o/lgrQryXZ8YDkee9Bz8gtZ5b4FlJxH8N6Sgb8QyknOlH4/px8tOUvSG/U+f36L1XsuQ
 R4/w==
X-Gm-Message-State: AB4q+uFxRsyCW08ET3zDy5lHbfcXiyYbYY3QMlPRkVqZbRTTZ7lqLkMI
 uYWXCn0PpTX0rs/PhZ6fI63CXEd+uKEF1USAEApncFE4q4qiuj6fj/A3JbotJske
X-Gm-Gg: AZFdTZdzA8PjZEQNpPJSLUEgzEfq1rF5/fD7oQYYA/81Sc5QXGfRRGneCm0DMfNA1BN
 s++Jd3RPQu3Z5SjpW+zph4DFZKEneHU+HzABje9ITqy64rTgNMCl2JVYufuxo6QCy29hAQ71AaK
 9rmLQR6HZefChgfMnE7u9zNc2spI7dHDKDy2St9Cz6+FyORWrVmYse6SwVuN0XrfNWZF29E2+La
 AgPRbm96nmXV6WUcd9Ync29UpXHSqBoEvS0UqeyfNfQwg2xETR634eDTQEN6HwpfeAy/1YQzuxl
 rj3ex1U2+UOhlnTASYIZr8DcyP6+7nWf4+F81SPi69jB/sSMlps/MZ543BxXmbcDzyTvlq6PVdO
 eR8UUsm/qDhcjqxW5iXW885MupGU7SGfQli7PPeHiGeimuh3bH1MnWQw1rfKEsDLGC7FHp8Qvg8
 fqlYowkpSZM6T/tsPOQEEjA5agbSAMxqnKlz6kuNotfxqkU0rTDDxa7Irj9x04Gdi/pNvqpVofw
 vVWfYD/rz9KxuLgeHb+5exQyomzafyp4XWit0QhXdNfSLIv3J09yc4Rq/W1tf2HC7Qug0jvbIl/
 cN9xpxShJwxgi39CxiWA6/USuRT+MG4g/74e7cJFS2FV
X-Received: by 2002:a05:6512:1307:b0:5c3:b41f:8d6b with SMTP id
 2adb3069b0e04-5c5c3851b03mr897343e87.0.1798050004262; 
 Wed, 23 Dec 2026 10:20:04 -0800 (PST)
Received: from curiosity ([5.188.167.245])
 by smtp.googlemail.com with ESMTPSA id
 2adb3069b0e04-5c581735ec2sm2605356e87.75.2026.12.23.10.20.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 10:20:03 -0800 (PST)
From: Sergey Matyukevich <geomatsi@gmail.com>
To: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 21:19:19 +0300
Message-ID: <20261223181949.3763170-2-geomatsi@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261223181949.3763170-1-geomatsi@gmail.com>
References: <20261223181949.3763170-1-geomatsi@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 1/2] configs/orangepi_zero2w: update bsp versions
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Switch to the new Linux release 7.4. Switch to U-Boot 2026.10 and
ATF 2.14. Switch to Bootlin stable glibc toolchain.

Signed-off-by: Sergey Matyukevich <geomatsi@gmail.com>
---
 .../arm-trusted-firmware/arm-trusted-firmware.hash   |  2 +-
 .../patches/linux-headers/linux-headers.hash         |  1 -
 .../orangepi-zero2w/patches/linux/linux.hash         |  4 ++--
 .../orangepi-zero2w/patches/uboot/uboot.hash         |  2 +-
 configs/orangepi_zero2w_defconfig                    | 12 +++++++-----
 5 files changed, 11 insertions(+), 10 deletions(-)
 delete mode 120000 board/orangepi/orangepi-zero2w/patches/linux-headers/linux-headers.hash

diff --git a/board/orangepi/orangepi-zero2w/patches/arm-trusted-firmware/arm-trusted-firmware.hash b/board/orangepi/orangepi-zero2w/patches/arm-trusted-firmware/arm-trusted-firmware.hash
index 8b77e1f165..0bf70b5542 100644
--- a/board/orangepi/orangepi-zero2w/patches/arm-trusted-firmware/arm-trusted-firmware.hash
+++ b/board/orangepi/orangepi-zero2w/patches/arm-trusted-firmware/arm-trusted-firmware.hash
@@ -1,2 +1,2 @@
 # Locally calculated
-sha256  c0f23ccc71c49989e9ad238acf334473c17b7c88f79a20c829c3d443e3794a22  arm-trusted-firmware-v2.11-git4.tar.gz
+sha256  6fd749e53c455aec3418288630544e7552bbffab4442ddc48b20ebef9aee87ff  arm-trusted-firmware-v2.14-git4.tar.gz
diff --git a/board/orangepi/orangepi-zero2w/patches/linux-headers/linux-headers.hash b/board/orangepi/orangepi-zero2w/patches/linux-headers/linux-headers.hash
deleted file mode 120000
index 5808d92afe..0000000000
--- a/board/orangepi/orangepi-zero2w/patches/linux-headers/linux-headers.hash
+++ /dev/null
@@ -1 +0,0 @@
-../linux/linux.hash
\ No newline at end of file
diff --git a/board/orangepi/orangepi-zero2w/patches/linux/linux.hash b/board/orangepi/orangepi-zero2w/patches/linux/linux.hash
index aea771e7bf..f78c437ec3 100644
--- a/board/orangepi/orangepi-zero2w/patches/linux/linux.hash
+++ b/board/orangepi/orangepi-zero2w/patches/linux/linux.hash
@@ -1,2 +1,2 @@
-# From https://www.kernel.org/pub/linux/kernel/v6.x/sha256sums.asc
-sha256  c89809cc777d50f1ea484a118630281a26383707a0e752c96fd834f6e765deae  linux-6.12.3.tar.xz
+# From https://www.kernel.org/pub/linux/kernel/v7.x/sha256sums.asc
+sha256  59e4a4492710120c2bbbb4308a230137d40e5c3addfda656ef443153f02c5db6  linux-7.4.tar.xz
diff --git a/board/orangepi/orangepi-zero2w/patches/uboot/uboot.hash b/board/orangepi/orangepi-zero2w/patches/uboot/uboot.hash
index 904fa56c02..66c72d3afd 100644
--- a/board/orangepi/orangepi-zero2w/patches/uboot/uboot.hash
+++ b/board/orangepi/orangepi-zero2w/patches/uboot/uboot.hash
@@ -1,2 +1,2 @@
 # Locally calculated
-sha256  b28daf4ac17e43156363078bf510297584137f6df50fced9b12df34f61a92fb0  u-boot-2024.10.tar.bz2
+sha256  3f856da3cbbc93af51ff95fde18588a348b4a26723b01d9841e999d988481015  u-boot-2026.10.tar.bz2
diff --git a/configs/orangepi_zero2w_defconfig b/configs/orangepi_zero2w_defconfig
index f532eff8c9..a52cf7031a 100644
--- a/configs/orangepi_zero2w_defconfig
+++ b/configs/orangepi_zero2w_defconfig
@@ -1,16 +1,18 @@
 BR2_ARM_FPU_VFPV4=y
-BR2_PACKAGE_HOST_LINUX_HEADERS_CUSTOM_6_12=y
+BR2_TOOLCHAIN_EXTERNAL=y
+BR2_TOOLCHAIN_EXTERNAL_BOOTLIN=y
+BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_AARCH64_GLIBC_STABLE=y
 BR2_GLOBAL_PATCH_DIR="board/orangepi/orangepi-zero2w/patches"
 BR2_DOWNLOAD_FORCE_CHECK_HASHES=y
-BR2_TARGET_GENERIC_ISSUE="Welcome to Orangepi Zero2W"
 BR2_TARGET_GENERIC_HOSTNAME="orangepi-zero2w"
+BR2_TARGET_GENERIC_ISSUE="Welcome to Orangepi Zero2W"
 BR2_ROOTFS_DEVICE_CREATION_DYNAMIC_MDEV=y
 BR2_ROOTFS_POST_BUILD_SCRIPT="board/orangepi/common/post-build.sh"
 BR2_ROOTFS_POST_IMAGE_SCRIPT="support/scripts/genimage.sh"
 BR2_ROOTFS_POST_SCRIPT_ARGS="-c $(BINARIES_DIR)/genimage.cfg"
 BR2_LINUX_KERNEL=y
 BR2_LINUX_KERNEL_CUSTOM_VERSION=y
-BR2_LINUX_KERNEL_CUSTOM_VERSION_VALUE="6.12.3"
+BR2_LINUX_KERNEL_CUSTOM_VERSION_VALUE="7.4"
 BR2_LINUX_KERNEL_USE_ARCH_DEFAULT_CONFIG=y
 BR2_LINUX_KERNEL_DTS_SUPPORT=y
 BR2_LINUX_KERNEL_INTREE_DTS_NAME="allwinner/sun50i-h618-orangepi-zero2w"
@@ -23,12 +25,12 @@ BR2_TARGET_ROOTFS_EXT2_SIZE="256M"
 # BR2_TARGET_ROOTFS_TAR is not set
 BR2_TARGET_ARM_TRUSTED_FIRMWARE=y
 BR2_TARGET_ARM_TRUSTED_FIRMWARE_CUSTOM_VERSION=y
-BR2_TARGET_ARM_TRUSTED_FIRMWARE_CUSTOM_VERSION_VALUE="v2.11"
+BR2_TARGET_ARM_TRUSTED_FIRMWARE_CUSTOM_VERSION_VALUE="v2.14"
 BR2_TARGET_ARM_TRUSTED_FIRMWARE_PLATFORM="sun50i_h616"
 BR2_TARGET_UBOOT=y
 BR2_TARGET_UBOOT_BUILD_SYSTEM_KCONFIG=y
 BR2_TARGET_UBOOT_CUSTOM_VERSION=y
-BR2_TARGET_UBOOT_CUSTOM_VERSION_VALUE="2024.10"
+BR2_TARGET_UBOOT_CUSTOM_VERSION_VALUE="2026.10"
 BR2_TARGET_UBOOT_BOARD_DEFCONFIG="orangepi_zero2w"
 BR2_TARGET_UBOOT_NEEDS_DTC=y
 BR2_TARGET_UBOOT_NEEDS_PYLIBFDT=y
-- 
2.56.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
