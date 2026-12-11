Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81CAE606A33C
	for <buildroot@archiver.kernel.org>; Fri, 11 Dec 2026 13:40:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=UkWiZp/m
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 61B5F60623;
	Fri, 11 Dec 2026 13:40:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mfcOfdfbtEkm; Fri, 11 Dec 2026 13:40:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4BC3260AD6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796996409;
	b=JO6f8P3OMF1+QvT6gS/HjqsB/+6e1o1vlUFFqnQAw98o/JUeo5HUq1Ny8T6EtO5m9Ot5
	 jYJ9CTe2fBu+LmWbcCCCRxNe4nyy4LjxLTmv3XPGfViHSumhqpR3cQkspMkylQHKSus4b
	 c1v2kFW3Ar8ri91XQKzJ8oUgF78gPFC5Qy4M11PoLW7UVpP3iaxcV5lXLcspvGuGLszTL
	 i3uihCManTwJcDHxFhcHjBsHQS3+HxKcKISCieHWpUyShI43oAkWezwOIuFfiBd5mj+4B
	 Yc0xLTQ+becHNum1QoJztZNFC8uVyyNIYb3VQId5kaP4i3ZRR4ZJPSe0HlCviW8Wi8Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796996409;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:To:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Jbq5lYhZmwK9DRwubZG+csiwB5e7/eS0Lijk9SleqSM=;
	b=ngOuvQovrqP6Fvtjgau4mWyoNNcl6eZxBTvLL2fUwMdTRn/HkMxpRcuAaPgOsNwkr39O
	 mU+JFcnwiuE0TvSm4IRcu5opB4TC0EgbG+4/84yuprqnAj2FbiKQUfFgnL3CILU0XoZ9x
	 rpJxT2EKLaQEvXC5fPCx0YpLRJJ4cFWybyIFCOGGjHcfUtVGoIrnf1fMrW5nw0UpJYGq4
	 nBZhX9sJQ4m3s6L7CrG17FL6vJXSw4bD26DMLEUj/R2tGDoYcrXwMZCSGeQbzMR8rd7Gr
	 nl59IqoJn/GL2Ksd52CqvHMQI5PQV+uQDq8ah4fhwsCkM2IC009X2gJcLgTz9WJoCbg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796996409;
	bh=Jbq5lYhZmwK9DRwubZG+csiwB5e7/eS0Lijk9SleqSM=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=UkWiZp/mh3QLzch93el0UVWaQxhVSkD8AKez3YhrELlJzZ4qXPV0UwxiDHbnWv5U0
	 RmrPncucTe3diC9ptarWNWGYdM4g/KKHCBHWeeN/eBL6Vxn5AIoOTJEz0YN9zQ/QhK
	 aJ0ncB/cAMcvMH+7Aq/3RXTwsdt3FC35lHO6e4gqlHqHneetymR/3PLRhBE7NavaIA
	 ktNwtBojxzaFwYY7UXwdUaqA2Q7Lg9bNj/yZfSsygdymg03bANo8/z5ZlPlfANU84f
	 J+DEEuqqgPa/l9x1UgVJ6tIHSoTsRZxMfeBlb9YQXxmF/++iEA+1WKcGzzdh10BBRQ
	 D9hcQ6BVbwfug==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4BC3260AD6;
	Fri, 11 Dec 2026 13:40:09 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id B08E0325
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 13:40:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 965C7810B9
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 13:40:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AXPMcoY9g7-V for <buildroot@buildroot.org>;
 Fri, 11 Dec 2026 13:40:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 53AFE80D77
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=mwalle@kernel.org;
 receiver=<UNKNOWN> 
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 53AFE80D77
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 13:40:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 88CF762709;
 Fri, 11 Dec 2026 13:40:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3B4D1F0092B;
 Fri, 11 Dec 2026 13:40:02 +0000 (UTC)
To: buildroot@buildroot.org
Date: Fri, 11 Dec 2026 14:39:32 +0100
Message-ID: <20261211133936.3760767-10-mwalle@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211133936.3760767-1-mwalle@kernel.org>
References: <20261211133936.3760767-1-mwalle@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH RFC v1 9/9] configs/imx95-19x19-evk_defconfig:
 new defconfig
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Michael Walle via buildroot <buildroot@buildroot.org>
Reply-To: Michael Walle <mwalle@kernel.org>
Cc: Gary Bisson <bisson.gary@gmail.com>,
 Refik Tuzakli <tuzakli.refik@gmail.com>, Michael Walle <mwalle@kernel.org>,
 Arnout Vandecappelle <arnout@rnout.be>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a defconfig for the NXP i.MX 95 19x19 EVK (LPDDR5) using mainline
u-boot, TF-A and Linux.

In contrast to the current i.MX95 support which uses the
imx95-bootloader-prepare.sh script, mainline u-boot uses binman to
assemble the flash.bin image.

Signed-off-by: Michael Walle <mwalle@kernel.org>
---
For now, we have to use the v2027.01-rc3 because it contains the patch
for binman that will enable external directories (for i.MX95 images).
Once the bootloader is released, this patch will be reposted with the
released version.

---
 DEVELOPERS                                    |  2 +
 .../arm-trusted-firmware.hash                 |  2 +
 .../imx95-19x19-evk/patches/linux/linux.hash  |  2 +
 .../imx95-19x19-evk/patches/uboot/uboot.hash  |  2 +
 board/freescale/imx95-19x19-evk/readme.txt    | 69 +++++++++++++++++++
 configs/imx95-19x19-evk_defconfig             | 49 +++++++++++++
 6 files changed, 126 insertions(+)
 create mode 100644 board/freescale/imx95-19x19-evk/patches/arm-trusted-firmware/arm-trusted-firmware.hash
 create mode 100644 board/freescale/imx95-19x19-evk/patches/linux/linux.hash
 create mode 100644 board/freescale/imx95-19x19-evk/patches/uboot/uboot.hash
 create mode 100644 board/freescale/imx95-19x19-evk/readme.txt
 create mode 100644 configs/imx95-19x19-evk_defconfig

diff --git a/DEVELOPERS b/DEVELOPERS
index 5304e8320c..d47eaa3c90 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -2519,7 +2519,9 @@ F:	package/jasper/
 F:	package/libstrophe/
 
 N:	Michael Walle <mwalle@kernel.org>
+F:	board/freescale/imx95-19x19-evk/
 F:	board/kontron/smarc-sal28/
+F:	configs/imx95-19x19-evk_defconfig
 F:	configs/kontron_smarc_sal28_defconfig
 F:	package/libavl/
 F:	package/rcw-smarc-sal28/
diff --git a/board/freescale/imx95-19x19-evk/patches/arm-trusted-firmware/arm-trusted-firmware.hash b/board/freescale/imx95-19x19-evk/patches/arm-trusted-firmware/arm-trusted-firmware.hash
new file mode 100644
index 0000000000..ba03a69293
--- /dev/null
+++ b/board/freescale/imx95-19x19-evk/patches/arm-trusted-firmware/arm-trusted-firmware.hash
@@ -0,0 +1,2 @@
+# Locally calculated
+sha256  6b1e6c172b920005178f2e66851f57c1457b1fc78b40183e9e49c66eacdc013f  arm-trusted-firmware-v2.16.0-git4.tar.gz
diff --git a/board/freescale/imx95-19x19-evk/patches/linux/linux.hash b/board/freescale/imx95-19x19-evk/patches/linux/linux.hash
new file mode 100644
index 0000000000..a28e591f36
--- /dev/null
+++ b/board/freescale/imx95-19x19-evk/patches/linux/linux.hash
@@ -0,0 +1,2 @@
+# From https://www.kernel.org/pub/linux/kernel/v7.x/sha256sums.asc
+sha256  87363c24f10e06321eb362765521094e94471f6bff8bce2d6b3e40f39f004953  linux-7.3.tar.xz
diff --git a/board/freescale/imx95-19x19-evk/patches/uboot/uboot.hash b/board/freescale/imx95-19x19-evk/patches/uboot/uboot.hash
new file mode 100644
index 0000000000..e4606aa454
--- /dev/null
+++ b/board/freescale/imx95-19x19-evk/patches/uboot/uboot.hash
@@ -0,0 +1,2 @@
+# Locally calculated
+sha256  b3863b989acae8f305ab3d0abc9287205991288ca1eff0e26a7c4db01e1dd6bc  u-boot-2027.01-rc3.tar.bz2
diff --git a/board/freescale/imx95-19x19-evk/readme.txt b/board/freescale/imx95-19x19-evk/readme.txt
new file mode 100644
index 0000000000..26e747ac78
--- /dev/null
+++ b/board/freescale/imx95-19x19-evk/readme.txt
@@ -0,0 +1,69 @@
+***************************
+NXP i.MX 95 19x19 EVK board
+***************************
+
+This file documents the Buildroot support for the NXP i.MX 95 19x19
+EVK (LPDDR5) board.
+
+The defconfig uses mainline versions of Linux, U-Boot and TF-A. The
+boot image (flash.bin) is assembled by U-Boot using binman. It
+contains the ELE firmware, the OEI with the LPDDR5 training firmware,
+the System Manager, U-Boot SPL, TF-A and U-Boot.
+
+
+Build
+=====
+
+First, configure Buildroot for the i.MX 95 19x19 EVK board:
+
+    make imx95-19x19-evk_defconfig
+
+Build all components:
+
+    make
+
+When this command completes, the generated image containing everything
+to boot from the SD card is located in "output/images/sdcard.img".
+
+
+Create a bootable SD card
+=========================
+
+To determine the device associated to the SD card have a look in the
+/proc/partitions file:
+
+    cat /proc/partitions
+
+Buildroot prepares a bootable "sdcard.img" image in the output/images/
+directory, ready to be dumped on a SD card. Launch the following
+command as root:
+
+    dd if=output/images/sdcard.img of=/dev/<your-sd-device>
+
+*** WARNING! This will destroy all the card content. Use with care! ***
+
+For details about the medium image layout, see the definition in
+board/freescale/common/imx/genimage.cfg.template_imx9.
+
+
+Boot the i.MX 95 19x19 EVK board
+================================
+
+To boot your newly created system:
+- insert the SD card in the SD slot of the board;
+- configure the boot switches as follows:
+  SW7: 1011 SW7[1-4] ("USDHC2 4-bit SD3.0" Boot Mode, see [2])
+- connect the debug USB port to your host and use a terminal
+  emulator at 115200 bps, 8n1;
+- power on the board.
+
+Enjoy!
+
+For more details about the boot process, see the U-Boot
+documentation [1].
+
+
+References
+==========
+[1] https://docs.u-boot.org/en/latest/board/nxp/imx95_evk.html
+[2] https://www.nxp.com/docs/en/quick-reference-guide/IMX95LPD5EVK-19CM.pdf
diff --git a/configs/imx95-19x19-evk_defconfig b/configs/imx95-19x19-evk_defconfig
new file mode 100644
index 0000000000..0278667bdc
--- /dev/null
+++ b/configs/imx95-19x19-evk_defconfig
@@ -0,0 +1,49 @@
+BR2_cortex_a55=y
+BR2_TOOLCHAIN_EXTERNAL=y
+BR2_TOOLCHAIN_EXTERNAL_BOOTLIN=y
+BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_AARCH64_GLIBC_STABLE=y
+BR2_GLOBAL_PATCH_DIR="board/freescale/imx95-19x19-evk/patches"
+BR2_DOWNLOAD_FORCE_CHECK_HASHES=y
+BR2_ROOTFS_DEVICE_CREATION_DYNAMIC_EUDEV=y
+BR2_TARGET_GENERIC_GETTY_PORT="ttyLP0"
+BR2_ROOTFS_POST_IMAGE_SCRIPT="board/freescale/common/imx/post-image.sh"
+BR2_LINUX_KERNEL=y
+BR2_LINUX_KERNEL_CUSTOM_VERSION=y
+BR2_LINUX_KERNEL_CUSTOM_VERSION_VALUE="7.3"
+BR2_LINUX_KERNEL_USE_ARCH_DEFAULT_CONFIG=y
+BR2_LINUX_KERNEL_DTS_SUPPORT=y
+BR2_LINUX_KERNEL_INTREE_DTS_NAME="freescale/imx95-19x19-evk"
+BR2_LINUX_KERNEL_NEEDS_HOST_OPENSSL=y
+BR2_PACKAGE_FREESCALE_IMX=y
+BR2_PACKAGE_FREESCALE_IMX_PLATFORM_IMX95=y
+BR2_PACKAGE_IMX_OEI=y
+BR2_PACKAGE_FIRMWARE_ELE_IMX=y
+BR2_PACKAGE_FIRMWARE_IMX=y
+BR2_PACKAGE_FIRMWARE_IMX_LPDDR5=y
+BR2_PACKAGE_IMX_SM=y
+BR2_TARGET_ROOTFS_EXT2=y
+BR2_TARGET_ROOTFS_EXT2_4=y
+BR2_TARGET_ROOTFS_EXT2_SIZE="256M"
+BR2_TARGET_ARM_TRUSTED_FIRMWARE=y
+BR2_TARGET_ARM_TRUSTED_FIRMWARE_CUSTOM_VERSION=y
+BR2_TARGET_ARM_TRUSTED_FIRMWARE_CUSTOM_VERSION_VALUE="v2.16.0"
+BR2_TARGET_ARM_TRUSTED_FIRMWARE_PLATFORM="imx95"
+BR2_TARGET_UBOOT=y
+BR2_TARGET_UBOOT_BUILD_SYSTEM_KCONFIG=y
+BR2_TARGET_UBOOT_CUSTOM_VERSION=y
+BR2_TARGET_UBOOT_CUSTOM_VERSION_VALUE="2027.01-rc3"
+BR2_TARGET_UBOOT_BOARD_DEFCONFIG="imx95_19x19_evk"
+BR2_TARGET_UBOOT_NEEDS_DTC=y
+BR2_TARGET_UBOOT_NEEDS_OPENSSL=y
+BR2_TARGET_UBOOT_NEEDS_GNUTLS=y
+BR2_TARGET_UBOOT_NEEDS_ATF_BL31=y
+BR2_TARGET_UBOOT_NEEDS_IMX_FIRMWARE=y
+BR2_TARGET_UBOOT_NEEDS_IMX_ELE_FIRMWARE=y
+BR2_TARGET_UBOOT_NEEDS_IMX_SM=y
+BR2_TARGET_UBOOT_NEEDS_IMX_OEI=y
+BR2_TARGET_UBOOT_FORMAT_CUSTOM=y
+BR2_TARGET_UBOOT_FORMAT_CUSTOM_NAME="flash.bin"
+BR2_TARGET_UBOOT_SPL=y
+BR2_PACKAGE_HOST_DOSFSTOOLS=y
+BR2_PACKAGE_HOST_GENIMAGE=y
+BR2_PACKAGE_HOST_MTOOLS=y
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
