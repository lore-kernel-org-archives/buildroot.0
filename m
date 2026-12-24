Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B041606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 06:58:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ejYaA9xa;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ED4LIGkN
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1B1D040B33;
	Thu, 24 Dec 2026 06:58:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ivxhbUth2VvV; Thu, 24 Dec 2026 06:58:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 0038040B38
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798095496;
	b=P34dlOhw9nIAwMg6CYAEqQaAB2LHLNpNOv8xszA9Pod8BdzoqJ35yq71r0RAqwdLR95u
	 vEQKzgehHxiuEXjadEmxQV2UljXsdJ/2FRmvr/0LJjH9dKsU9SaClITsJwL8GRX1FmhTw
	 AhxVKgZ+QiSnlcYJ292Ucz7kImmVZnPMheJY29sv6Se2W4fkLgVKAFHuE68eQaPQdTXeR
	 6B9P/DvwA4+y5vtBlKFXV0GFaQq0p8HA2tR33U1cQtFQu5SABoILc2nNDTB7l4uQMHjoC
	 hZV3vqLEJmUlGXLMHhyeyL7swgH/CoJQz09/DwjGizZwV/MyiBRUWVZGj+Xqw3+K38g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798095496;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=4Tq1Ln89hhSaUauTFI7FuOntNji0l2c+LKo7ekSNwvk=;
	b=HXUJwaPuDOQTnoiuJz4/pSaKcocZLf5N8cm20oWtEzEUKvzy+UraAc3rJPbIhPoOuNeB
	 NcuzfPYwxaIXBJitRBWTZ5z9fyzlLEWRtwJQRHb6+kl+HVymixdACZyUabHT2cWmhsa4L
	 uULOMu7g/baSiDD/iQ7r8jKhg+FCIm7GVwGWwXj3qEgsEjSkqelFJdZfHuIWgL0n71PtX
	 WOLGN5jZV/AEE3X6PbDqUWBh8JrouhLTqtzIHohUjvFAgXmuv92p+e/v63IG/YrKAQgL5
	 +GTNaXg/t81dWODFkz1Ba/TZBgtZooDz2FThtTv5fl2/JMq3RYLtFFupqnX2dQkTjVQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798095496;
	bh=4Tq1Ln89hhSaUauTFI7FuOntNji0l2c+LKo7ekSNwvk=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ejYaA9xalv/xZzHxem7yJwRRuilZoQHAbN1vcVioMo/BoqEK6DORZNLe4ZOq/MUCZ
	 Z9bKAGd2pRYMNQ/MiSmPOn3Aa7a8X4hTUSst64OGDhzKSKf2wC0gjr1j7/d6sD4nlu
	 CxIpKqVrgkgLNy3S6Ue/rgKxF3jlB3NQvt5vLWI2BbD5l4X+el8RgfC2uizAptorFZ
	 KYwhLRvLp9U216i9VD8TY8wotsXealBUsUL2MdUjAtW8i2TAP82haIF313Y/Dg4s9G
	 WmCrAqrph17zs+3l7rWAwd0WzzRXySEQra9CMeORIzL9Fe3Tfnwr0efBdwgFpRVmUe
	 W5WMV+8lrFEcg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0038040B38;
	Thu, 24 Dec 2026 06:58:15 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 102A22A8
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:58:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id EB2054029F
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:58:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tCUHfTgLZHV3 for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 06:58:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org C32114008F
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=62.149.156.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.56;
 helo=smtpcmd0756.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=ED4LIGkN
Received: from smtpcmd0756.aruba.it (smtpcmd0756.aruba.it [62.149.156.56])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C32114008F
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:58:12 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gcmCxIPKAiOfWgcmCx6MXl; Thu, 24 Dec 2026 07:58:12 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798095492; bh=EsVGkfPd2XXLTQkAzvR7J725Uzos2wlHz3ZIukMmt4w=;
 h=From:To:Subject:Date:MIME-Version;
 b=ED4LIGkNgKVrrDimhdKILLUHPn8rhXPrYdWGbEbtWxMQadZo3iCDZR4N/3x44Jx1G
 h2O6jsAqjiGmNWJm5PuVFyPVoYqb8MbGvEpr0VDS8ydJsSRpceVq/lJtmSlxNLl33q
 927HP7UlmzYGqtKFYApLcC3QrvCSfw6S7tlAsMh4VJ07mHLz+OJVh7Aq0wHKkUJFdu
 QeM0w+mTs9DfSDGMUYnHyuF7IZOF+pbYAvg0scjdrYuZ4oY5eAE7TB+ft6B+xhTu9c
 FQg5jvAi74F4E7rIzkK70cMOvotRdtk8uNUkESV2WHL3gnCZPR5nujgfPujnYoH/rq
 0J6pfNmlBFvfQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Jagan Teki <jagan@amarulasolutions.com>
Date: Thu, 24 Dec 2026 07:58:09 +0100
Message-ID: <e82823dc3a61f3ee92c97ee7d1dd2f882b130ad4.1798074661.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1798074661.git.giulio.benetti@benettiengineering.com>
References: <cover.1798074661.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfM60LVb0TpriTkAcRvVuF1dMFynmd5MSwD0O4rOI+m38M8peSL722uVKO1Lf2Vo0cim82Kmw0KrafKQRsLbdJCbE//Dt+iu8yJdTuDSdKChGIMq+3xv3
 0iRaQK4EwHVYoiQltI8o04Mwo7V0H9Wayh8ihdlbDoB54htV2AHF/2yAQzEw8wNCNGXqrI/aPTAkNLSNx5K2Z+RalkELInQGrb429lOiXjlcjtPsW6tFpEjR
 YX4zjeZhBS16dsaiYRM34nae8LfvthUo1gTXX+tmzkDIY6ljf0fXCJdaGpXF3nkNVvHXs801+BIkYZC3HrLcKg==
Subject: [Buildroot] [PATCH 20/21] configs/rockpro64: bump to Linux 7.3.8,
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 .../patches/arm-trusted-firmware/arm-trusted-firmware.hash  | 2 +-
 board/pine64/rockpro64/patches/linux/linux.hash             | 4 ++--
 board/pine64/rockpro64/patches/uboot/uboot.hash             | 2 +-
 configs/rockpro64_defconfig                                 | 6 +++---
 4 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/board/pine64/rockpro64/patches/arm-trusted-firmware/arm-trusted-firmware.hash b/board/pine64/rockpro64/patches/arm-trusted-firmware/arm-trusted-firmware.hash
index 6b5f60745f..37a4d2dad4 100644
--- a/board/pine64/rockpro64/patches/arm-trusted-firmware/arm-trusted-firmware.hash
+++ b/board/pine64/rockpro64/patches/arm-trusted-firmware/arm-trusted-firmware.hash
@@ -1,2 +1,2 @@
 # Locally calculated
-sha256  b37f1c23fec6c390b1f6a9e83c484148260aad869bb4719b54d5bce7acd90125  arm-trusted-firmware-v2.14-git4.tar.gz
+sha256  1266bf7ee72f39384b35b78b39846ab1765fdf9183fb712b55857aab614c8529  arm-trusted-firmware-v2.16.0-git4.tar.gz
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
index fae585f446..dcbe244f69 100644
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
@@ -24,14 +24,14 @@ BR2_TARGET_ROOTFS_EXT2_SIZE="128M"
 # BR2_TARGET_ROOTFS_TAR is not set
 BR2_TARGET_ARM_TRUSTED_FIRMWARE=y
 BR2_TARGET_ARM_TRUSTED_FIRMWARE_CUSTOM_VERSION=y
-BR2_TARGET_ARM_TRUSTED_FIRMWARE_CUSTOM_VERSION_VALUE="v2.14"
+BR2_TARGET_ARM_TRUSTED_FIRMWARE_CUSTOM_VERSION_VALUE="v2.16.0"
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
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
