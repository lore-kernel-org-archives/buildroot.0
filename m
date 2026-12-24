Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30A7C606A322
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 18:01:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=kBFWzq/D;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=jSAT0n5L
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 11D9480DCA;
	Thu, 24 Dec 2026 18:01:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xO-Xn1lmZ8_N; Thu, 24 Dec 2026 18:01:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 2A12B80E25
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798135275;
	b=aKmUZc3olJ2Stujh7AYlTBlqr9zqF+pPjLfELOyJYqENmCdZB++RzpSVVGkfDuXLFLun
	 c/LpOxTJMD5u2UC4+StBnSaN4va6tgjBi3MMQWLflC0s3m4P2iZuq8S4fjCbt+t+nN/ns
	 wiJmMUuIYSW7Rf0DxWsWnK1tCVaUTAFAKhg3hS9syJgwrXR/IBuPr036zYTCFaZTowoYt
	 XQfTguadaAoDptVFzkvGXAbvaF40++B15rHeCRAMLsxUb6scQ5CgNMTggicLIYfQkp5Al
	 eDv2MOl/n4119WlaDjyMmmuWAIDpIeP2WSLisbUSIsY1zVdR7eTyTZcIRvBa2vaU9Uw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798135275;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=wt4D2wqNztqnaL77CIUgPkJXLSmxoYVikH2o1rjOl9w=;
	b=pCUPyW9LkASWjcXYHSbpr5FAbvVhGqfjQY/3sQzgS94aVKbR/F/qahjAPTh2pJDB9xk6
	 rzvzC0ArwHSjnwmCnL0vXxrCzAhv5+AUoWMLQ3dowlyj2VYYCtwBrdWxPKZ8tQZ+VabBJ
	 Mp8jUivtPRp0ccwDWU7mIPUUsfZd/k7rqU6onoWcuVQX5qm6EHDyRRs/De2WK3+7lJcoS
	 arAMIiGMntQOW4/rMfjaStZFN7Ic7x/uvFELrVqEIAhHyOkf8v9tPqGZrD/WMP1Zlb51w
	 W0iKStTHwm74i8Sg947oLiGkVpjraD44tnJ81m5tfPO42GUgLo+LS5UMGa38jXO/yYg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=jSAT0n5L;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798135275;
	bh=wt4D2wqNztqnaL77CIUgPkJXLSmxoYVikH2o1rjOl9w=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kBFWzq/Db8JYbzGEod7mOX06bkbqK7gia0w82D3dDVG81JMc4B01ckbG/6R1HRLip
	 B5WMQm7KR8mBXoA9ClDljg6HR77dsMNqGiL22/vXw+LFiuCzwI6e6aSh88mJOLapz6
	 ERufP9ivXQlAcjHs33Vv5GWZIqGflagZajGDmv9eyJIny3PGxkAbPZePNT7M9QFhCD
	 psCbvYjeKhUIFk3XrJM5Bwr0XAJe+InD2gCON8JGGW8TDN0d/88ZUqzCbEN7jolK3F
	 gY8DDhSE4oAo/yURsshGl1UiSknOpmAEGm4MRAl115qRveDBcpe1TQGT9QYXOj+gU5
	 w2eD2JgUjSnAQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2A12B80E25;
	Thu, 24 Dec 2026 18:01:15 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id AAE2C75
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:01:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9143480E25
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:01:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kD9Ln7gbUsCr for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 18:01:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 6867280DCA
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.101;
 helo=smtpdh16-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=jSAT0n5L
Received: from smtpdh16-2.aruba.it (smtpdh16-2.aruba.it [62.149.155.101])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6867280DCA
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:01:10 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gn7lxRelLFTWRgn7lxBSQ9; Thu, 24 Dec 2026 19:01:09 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798135269; bh=rVhsDGti7ea3z/dB+qT3svFVcpT59q7D6SObrSBQ2RQ=;
 h=From:To:Subject:Date:MIME-Version:Content-Type;
 b=jSAT0n5LaJ+WETnW9KXEdeadgvUUPMH++5bH+vxBUYaEAJbDbZ0Zt1yrYIFLIM1PN
 X4qKyXgB8u8ELeZl1jwRPneRWWHToZDpL6Q1gEOTrViFxSl7g1dOGpBfzREvmmuvA0
 0r8BTKj8w37GqR+iTMLcDqx9zDXS+RKLLVrYPv1bW3olBrV6T+x8CJep8BJjWLe7iy
 WEBxH9uN4WP9rvy9ARD2c9NFEKY8gqJBRNdKxHYUw1+qPl7GHdUmOCV/BsjvNyCf3B
 uoi0eQnaD1cUQrcF4zGc45t1tjnoPnbCjzW5v9+VKg/P6cVt1FApk3R8FpiuRPF1v0
 PUQD+q7lk14Pw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Jagan Teki <jagan@amarulasolutions.com>
Date: Thu, 24 Dec 2026 19:01:09 +0100
Message-ID: <179813526919.2708924.5902361731472957055.br-v2-9@benettiengineering.com>
In-Reply-To: <179813526844.2708924.4322343485569607673.br-v2-8@benettiengineering.com>
References: <179813526844.2708924.4322343485569607673.br-v2-8@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfFAObgu+CpWaTSeCV7NaB76wRXa8mQN1QkOkiyzlT355hnCUi6n3wAVRt5c7M0MekdcZeM6+o8StV7fReXU3goECV056L3g8IfvXzNJDIGtQGNaVV1Dd
 svwqu5rH80ahFlN18y5HrlZLlkMnSD058rgC2AtgumuqoTGfqBouSLOjr9lY45pDrodTdnhItOvcLfUQTMcqpiOOYVBoQD+IX0nYemn4xRkAXqdtNYMwW9bz
 dTfNwyt0vci+OnbgWTLkfssct/N60yM6LWY4JgHJU4yGkAUhlaryTgiQvpomC3aCaRYImB+12uxAWYLZxwv6IA==
Subject: [Buildroot] [PATCH v2 2/2] configs/rockpro64: bump to Linux 7.3.8,
 U-Boot 2026.10 and TF-A v2.16.0
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fetch the TF-A submodules to provide libfdt for the RK3399 build.
Use the hash of the new archive with the submodules suffix.

Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Changes v1 -> v2:
- Select the new option and use the distinct archive name.
  I built BL31 with both the original and updated defconfigs.
  This replaces patch 20/21 of the original series.

https://patchwork.buildroot.org/project/buildroot/patch/e82823dc3a61f3ee92c97ee7d1dd2f882b130ad4.1798074661.git.giulio.benetti@benettiengineering.com/

 .../patches/arm-trusted-firmware/arm-trusted-firmware.hash | 2 +-
 board/pine64/rockpro64/patches/linux/linux.hash            | 4 ++--
 board/pine64/rockpro64/patches/uboot/uboot.hash            | 2 +-
 configs/rockpro64_defconfig                                | 7 ++++---
 4 files changed, 8 insertions(+), 7 deletions(-)

diff --git a/board/pine64/rockpro64/patches/arm-trusted-firmware/arm-trusted-firmware.hash b/board/pine64/rockpro64/patches/arm-trusted-firmware/arm-trusted-firmware.hash
index 0bf70b5542..59c653062e 100644
--- a/board/pine64/rockpro64/patches/arm-trusted-firmware/arm-trusted-firmware.hash
+++ b/board/pine64/rockpro64/patches/arm-trusted-firmware/arm-trusted-firmware.hash
@@ -1,2 +1,2 @@
 # Locally calculated
-sha256  6fd749e53c455aec3418288630544e7552bbffab4442ddc48b20ebef9aee87ff  arm-trusted-firmware-v2.14-git4.tar.gz
+sha256  1266bf7ee72f39384b35b78b39846ab1765fdf9183fb712b55857aab614c8529  arm-trusted-firmware-v2.16.0-submodules-git4.tar.gz
diff --git a/board/pine64/rockpro64/patches/linux/linux.hash b/board/pine64/rockpro64/patches/linux/linux.hash
index 5810d3d580..937a8f554d 100644
--- a/board/pine64/rockpro64/patches/linux/linux.hash
+++ b/board/pine64/rockpro64/patches/linux/linux.hash
@@ -1,2 +1,2 @@
-# From https://cdn.kernel.org/pub/linux/kernel/v6.x/sha256sums.asc
-sha256  f850139ca5f79c1bf6bb8b32f92e212aadca97bdaef8a83a7cf4ac4d6a525fab  linux-6.18.4.tar.xz
+# From https://cdn.kernel.org/pub/linux/kernel/v7.x/sha256sums.asc
+sha256  92e118f37ec9971bb20f91144cc5907fac4af7899f60109681ce2462e0e22eec  linux-7.3.8.tar.xz
diff --git a/board/pine64/rockpro64/patches/uboot/uboot.hash b/board/pine64/rockpro64/patches/uboot/uboot.hash
index b6a925ea4e..66c72d3afd 100644
--- a/board/pine64/rockpro64/patches/uboot/uboot.hash
+++ b/board/pine64/rockpro64/patches/uboot/uboot.hash
@@ -1,2 +1,2 @@
 # Locally calculated
-sha256  b60d5865cefdbc75da8da4156c56c458e00de75a49b80c1a2e58a96e30ad0d54  u-boot-2026.01.tar.bz2
+sha256  3f856da3cbbc93af51ff95fde18588a348b4a26723b01d9841e999d988481015  u-boot-2026.10.tar.bz2
diff --git a/configs/rockpro64_defconfig b/configs/rockpro64_defconfig
index fae585f446..b7caee3a73 100644
--- a/configs/rockpro64_defconfig
+++ b/configs/rockpro64_defconfig
@@ -11,7 +11,7 @@ BR2_ROOTFS_POST_IMAGE_SCRIPT="support/scripts/genimage.sh"
 BR2_ROOTFS_POST_SCRIPT_ARGS="-c board/pine64/rockpro64/genimage.cfg"
 BR2_LINUX_KERNEL=y
 BR2_LINUX_KERNEL_CUSTOM_VERSION=y
-BR2_LINUX_KERNEL_CUSTOM_VERSION_VALUE="6.18.4"
+BR2_LINUX_KERNEL_CUSTOM_VERSION_VALUE="7.3.8"
 BR2_LINUX_KERNEL_USE_ARCH_DEFAULT_CONFIG=y
 BR2_LINUX_KERNEL_CONFIG_FRAGMENT_FILES="board/pine64/rockpro64/linux.fragment"
 BR2_LINUX_KERNEL_DTS_SUPPORT=y
@@ -24,14 +24,15 @@ BR2_TARGET_ROOTFS_EXT2_SIZE="128M"
 # BR2_TARGET_ROOTFS_TAR is not set
 BR2_TARGET_ARM_TRUSTED_FIRMWARE=y
 BR2_TARGET_ARM_TRUSTED_FIRMWARE_CUSTOM_VERSION=y
-BR2_TARGET_ARM_TRUSTED_FIRMWARE_CUSTOM_VERSION_VALUE="v2.14"
+BR2_TARGET_ARM_TRUSTED_FIRMWARE_CUSTOM_VERSION_VALUE="v2.16.0"
+BR2_TARGET_ARM_TRUSTED_FIRMWARE_GIT_SUBMODULES=y
 BR2_TARGET_ARM_TRUSTED_FIRMWARE_PLATFORM="rk3399"
 BR2_TARGET_ARM_TRUSTED_FIRMWARE_IMAGES=""
 BR2_TARGET_ARM_TRUSTED_FIRMWARE_NEEDS_ARM32_TOOLCHAIN=y
 BR2_TARGET_UBOOT=y
 BR2_TARGET_UBOOT_BUILD_SYSTEM_KCONFIG=y
 BR2_TARGET_UBOOT_CUSTOM_VERSION=y
-BR2_TARGET_UBOOT_CUSTOM_VERSION_VALUE="2026.01"
+BR2_TARGET_UBOOT_CUSTOM_VERSION_VALUE="2026.10"
 BR2_TARGET_UBOOT_BOARD_DEFCONFIG="rockpro64-rk3399"
 BR2_TARGET_UBOOT_NEEDS_DTC=y
 BR2_TARGET_UBOOT_NEEDS_PYLIBFDT=y
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
