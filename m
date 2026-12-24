Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5175A606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 19:59:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=lMLHI9dq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q7pPZgwn
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2F14460762;
	Thu, 24 Dec 2026 19:59:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gR7P16_dU76u; Thu, 24 Dec 2026 19:59:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 3CF1560787
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798142342;
	b=Yr5BHjWtlm+9DPefuQvsdoIoSDoERX48aNPB941JNGqqT10pPKD3aoHJr432ErqDOOZz
	 KH0PGtsF8SMOt8cY6LVI7w+DfoJkLlxyfXRgsPb+GS7P4/5YZJ7qPt75y4aEH1fQT8WQx
	 1ruTgEj1+UfeYjw9BjQJI/tedehVAIaWtgHEDw0CJDN5EUUt81lQE6DmpAsfVLi2xEsmJ
	 lOszCZg1yfpw++ApGZkaf9Y6h2iy8ygzBNxIrT6R3So4Ar/WYh4nuTGuiyHgTgju41GeQ
	 g0SFaH3e3qQXTjKA4RGJMKmz5DVxwRoyS6C0FG9zFPwveV0rGnjqzlnl9AAKKqLh0VQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798142342;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=njidjhUnAj1Bwo/t2YX5MOvbA6YvMfOPB0iVCQ5t2+8=;
	b=ReUekYIe18q0uwhmpcWodwoeegrqoZI4JQlFdHq0jo18+58S8AeVGof8Tq5c1IezxcrT
	 25K4HJqZJ85ZB5FxmJ7ol15iij8MDndFtQfxESo363tpa90iT7vVBAXDp78e5bQD62GiP
	 gdAQnpvo6qpW5P58tscsMHm3RImr6E6uuZyrJak1W2YMDtwqcQpTzjugpDkUWO1KKwYCF
	 +JAigX3L7JysI7Vc1d8+ZQ+Ttz2+bH/4eam1tA29ZKDyk/4ZsZiM0v9l+jIbpec+9GqG5
	 q2O32VDDC9ywWnHdasMq1+JLHbnPBVag7NSqwD3K10LcNnzsHYmN6Zy+MvPSUXyUAOQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q7pPZgwn;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798142342;
	bh=njidjhUnAj1Bwo/t2YX5MOvbA6YvMfOPB0iVCQ5t2+8=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=lMLHI9dqMynoFYjXHV3pb5BuH+BnEi7SNmmeDaExry4nzVej+Ub5K+4UardcSMw87
	 cFHOO3zyKQ5VGfj/yLwUb+cpo0n0vA2GI6jzfta062jGbjNRVqCCdoaW1H0hAEm9Kk
	 N4NtJQpcfDcozMEjfncR8e9FroveoyO9oqSKv7cqsnmZbLLPoSbSr0rApNzUxFa106
	 Mr9fZkk+OSQ6LlUepCgL3JM1orbqpricXttdDSz/Oz5HmkCfvjx+TXwUGJLTI/TFLH
	 Rao3bXrlvSN80/uBEWEEqqiP4178iR+yVCoq9EMjQxvJhOmdgtbW5k7K9PaqzTDb/a
	 Lkd0XQegp2c8g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3CF1560787;
	Thu, 24 Dec 2026 19:59:02 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 96905330
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 19:58:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7D05F60762
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 19:58:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LqmBMRyrAKZW for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 19:58:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 494D960703
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::230"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::230; helo=mail-lj1-x230.google.com;
 envelope-from=geomatsi@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=q7pPZgwn
Received: from mail-lj1-x230.google.com (mail-lj1-x230.google.com
 [IPv6:2a00:1450:4864:20::230])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 494D960703
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 19:58:57 +0000 (UTC)
Received: by mail-lj1-x230.google.com with SMTP id
 38308e7fff4ca-3c29300ebadso23414211fa.3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 11:58:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798142335; x=1798747135; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=uj3++oLEZFjdRQPzwcK0/JR7n9b7MbQH4fqP/qba3u0=;
 b=q7pPZgwnDBTpE3o07bC16Y5tpcnvl9sb+BHmeDL6KvXo42PsOcWn6pxiYPyt9U8MLA
 y6gH6NHrgsHnutcdx8sYtqe1A5XrCU9YpYWSnKQisr+LWOXra9Eh8fER0S75HXzdlxCK
 rKxs18HYNMqKFZ/qrAh7dfQE49ZBVomirKxoYNXb9xMcThRT8lums7fU6+WgZlwVZ1DC
 tRa/D8NUui+KzGWKqqVmP2Ket2JLPNe4O34bpClHygiXw6iSAtbBih1DHolOLrA3OXSD
 tZ9a+XiUZSa30auGnJAaJcmodfsyJUHjEKgiQ8zG7Mi5zM+5/tP+NATmd3wfswx3pk4B
 S0Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798142335; x=1798747135;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=uj3++oLEZFjdRQPzwcK0/JR7n9b7MbQH4fqP/qba3u0=;
 b=uhAaOD7FQcJ8fFASRmaZwFv9J9Q5zNIjy+kq2n3lRSfCh0ALNMqOOOmN865hAWQ6Co
 cG1IqfX6BWOLQxFyzzb1RVQbMOlfaqjm0DPFRE5n7qPmzZ7896ZfgCh/LgeFubmCzf8i
 i40Ja8EkT+wt0ePCJp0s4QKdnh09MNupOc+AWW/9E4mV2bqQOioaS4GpgID8JCF8i3xX
 hhGUg3QY804yZX0WHzRndBqV7iid9K+2Sb3mUgoMsEKMAwPVFmrF1SLVq0KU889pxZFH
 KY7Y80UBP4UAuDQKMryxxJyVVlQDKqkhv2Q0WJfP4lP7zrszT4TQTBBUq9oyTe8PQObR
 2z0Q==
X-Gm-Message-State: AB4q+uHws0v8vXM5pQihZlnJ1TxhDyI4JcCtO6V6ksWb2gGTwZeTjECb
 fjbyaCjV0ixuwUtWUhmoX/xtAjqjgmYMTatKYb3MS/MnwKtSJsFsMvqVVfZ7VSDz
X-Gm-Gg: AZFdTZebGscMfLvo4mbcY4jAaUpnwVTDoonhPX67hjOqtd+KQqnbJjJOM6f0k0dDlZv
 b+SEPyj8NB/bsKjoyi7J8c59cBPPxlnmf390ndyQrdLDBaYL5Ri0LORW60T+S039XgxAxqVQxyB
 DITY/Fr8NTlqMCBR1yOrZk3o4EsaNSZ8fRVcy/9r7IBtpCCj7/lGW8RhFVwC50dLYX8Z0eOwTBv
 McnyyKIiczCHojgVUlZhHX9iTaZSQj9tiLvLQUsk77nghPcLPhBby9wSD4Tr7B2HoI883D9lWnv
 ppKLRgfDPysqODnAtEphykFPhxyujyPM9gbFSWQWInVhmQ4msVEi0jHwBk/jE5mOpEk8FMMgRcF
 Jh1tTfrQEvfLXKuc75g5imftwQkrWq+3U8QsesXhZcmyPLYfWQ81tt79jSY3PYiR9fS5iIHhfV8
 s8Rl34ABKOeJshoPzb4lEscAuJle+VwETo+tNQIiPQ9Fo5WcjrQPf1+YRwsrzsoWig8H5MKfAMd
 QppOSFxWV5bHyZSelMbeiVMBEzlIriqVKAJs1cMwsd3BjpZ+K6WSUE+buXYZayL7h39P1Dg8yqx
 8QjChk7YRxDQxmtaygAGd5Ft7qE98t007b8oYUjyho0o
X-Received: by 2002:a05:6512:10d6:b0:5c5:cf10:6d31 with SMTP id
 2adb3069b0e04-5c5cf1078abmr858841e87.47.1798142334838; 
 Thu, 24 Dec 2026 11:58:54 -0800 (PST)
Received: from curiosity ([5.188.167.245])
 by smtp.googlemail.com with ESMTPSA id
 2adb3069b0e04-5c5af6b5226sm1424709e87.4.2026.12.24.11.58.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 11:58:54 -0800 (PST)
From: Sergey Matyukevich <geomatsi@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 24 Dec 2026 22:57:59 +0300
Message-ID: <20261224195833.1740508-5-geomatsi@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261224195833.1740508-1-geomatsi@gmail.com>
References: <20261224195833.1740508-1-geomatsi@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 4/4] configs/orangepi_zero: update bsp versions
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
 board/orangepi/orangepi-zero/patches/linux/linux.hash     | 2 +-
 board/orangepi/orangepi-zero/patches/uboot/uboot.hash     | 2 +-
 configs/orangepi_zero_defconfig                           | 8 +++++---
 4 files changed, 7 insertions(+), 6 deletions(-)
 delete mode 120000 board/orangepi/orangepi-zero/patches/linux-headers/linux-headers.hash

diff --git a/board/orangepi/orangepi-zero/patches/linux-headers/linux-headers.hash b/board/orangepi/orangepi-zero/patches/linux-headers/linux-headers.hash
deleted file mode 120000
index 5808d92afe..0000000000
--- a/board/orangepi/orangepi-zero/patches/linux-headers/linux-headers.hash
+++ /dev/null
@@ -1 +0,0 @@
-../linux/linux.hash
\ No newline at end of file
diff --git a/board/orangepi/orangepi-zero/patches/linux/linux.hash b/board/orangepi/orangepi-zero/patches/linux/linux.hash
index aea771e7bf..78bf94de49 100644
--- a/board/orangepi/orangepi-zero/patches/linux/linux.hash
+++ b/board/orangepi/orangepi-zero/patches/linux/linux.hash
@@ -1,2 +1,2 @@
 # From https://www.kernel.org/pub/linux/kernel/v6.x/sha256sums.asc
-sha256  c89809cc777d50f1ea484a118630281a26383707a0e752c96fd834f6e765deae  linux-6.12.3.tar.xz
+sha256  87363c24f10e06321eb362765521094e94471f6bff8bce2d6b3e40f39f004953  linux-7.3.tar.xz
diff --git a/board/orangepi/orangepi-zero/patches/uboot/uboot.hash b/board/orangepi/orangepi-zero/patches/uboot/uboot.hash
index 904fa56c02..66c72d3afd 100644
--- a/board/orangepi/orangepi-zero/patches/uboot/uboot.hash
+++ b/board/orangepi/orangepi-zero/patches/uboot/uboot.hash
@@ -1,2 +1,2 @@
 # Locally calculated
-sha256  b28daf4ac17e43156363078bf510297584137f6df50fced9b12df34f61a92fb0  u-boot-2024.10.tar.bz2
+sha256  3f856da3cbbc93af51ff95fde18588a348b4a26723b01d9841e999d988481015  u-boot-2026.10.tar.bz2
diff --git a/configs/orangepi_zero_defconfig b/configs/orangepi_zero_defconfig
index 6372564e72..3beacda7df 100644
--- a/configs/orangepi_zero_defconfig
+++ b/configs/orangepi_zero_defconfig
@@ -1,7 +1,9 @@
 BR2_arm=y
 BR2_cortex_a7=y
 BR2_ARM_FPU_VFPV4=y
-BR2_PACKAGE_HOST_LINUX_HEADERS_CUSTOM_6_12=y
+BR2_TOOLCHAIN_EXTERNAL=y
+BR2_TOOLCHAIN_EXTERNAL_BOOTLIN=y
+BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_ARMV7_EABIHF_GLIBC_STABLE=y
 BR2_GLOBAL_PATCH_DIR="board/orangepi/orangepi-zero/patches"
 BR2_DOWNLOAD_FORCE_CHECK_HASHES=y
 BR2_TARGET_GENERIC_HOSTNAME="OrangePi_Zero"
@@ -13,7 +15,7 @@ BR2_ROOTFS_POST_IMAGE_SCRIPT="support/scripts/genimage.sh"
 BR2_ROOTFS_POST_SCRIPT_ARGS="-c $(BINARIES_DIR)/genimage.cfg"
 BR2_LINUX_KERNEL=y
 BR2_LINUX_KERNEL_CUSTOM_VERSION=y
-BR2_LINUX_KERNEL_CUSTOM_VERSION_VALUE="6.12.3"
+BR2_LINUX_KERNEL_CUSTOM_VERSION_VALUE="7.3"
 BR2_LINUX_KERNEL_DEFCONFIG="sunxi"
 BR2_LINUX_KERNEL_CONFIG_FRAGMENT_FILES="board/orangepi/orangepi-zero/linux-extras.fragment"
 BR2_LINUX_KERNEL_DTS_SUPPORT=y
@@ -35,7 +37,7 @@ BR2_TARGET_ROOTFS_EXT2_4=y
 BR2_TARGET_UBOOT=y
 BR2_TARGET_UBOOT_BUILD_SYSTEM_KCONFIG=y
 BR2_TARGET_UBOOT_CUSTOM_VERSION=y
-BR2_TARGET_UBOOT_CUSTOM_VERSION_VALUE="2024.10"
+BR2_TARGET_UBOOT_CUSTOM_VERSION_VALUE="2026.10"
 BR2_TARGET_UBOOT_BOARD_DEFCONFIG="orangepi_zero"
 BR2_TARGET_UBOOT_NEEDS_DTC=y
 BR2_TARGET_UBOOT_NEEDS_PYLIBFDT=y
-- 
2.56.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
