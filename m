Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC1F6606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 19:58:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=gHbzaXzA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qqhCSIzP
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5531260718;
	Thu, 24 Dec 2026 19:58:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sy-qjLIS8Qmk; Thu, 24 Dec 2026 19:58:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org DFB22606CE
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798142334;
	b=V5jUPJrRrZvf0iil/wySC0BD9dx/FandcBhK4hcpbKSxd3sV5U7FDgb9+M4JpsWIdSe4
	 fCNDbby33d98TYFBNnbiJcTfx524b7xrBIfGOe/mEiW9/nHDbL7AhzKpPMqxA3mhFoDKj
	 V/IylIAw3qW73euwPDJyAPz/U6OuL+X/RH+5H2A1DBGk8lcrUmfsGDf8ivXLLQNdYmge8
	 Pmrfld0OgDz0EJNlQKsV9JJogt9eEdwWsdOmhHIitLmeNuPMDjz2anpnUaHopxJHybAwT
	 EGrRKuoDW81z7BBAaBRLCeE8FiSrUFPlHTNltQ/3X3X1wmo553nL515gc8vk+RDuQqw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798142334;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=YK4jRRPx/lpCA/ip6mLIj92KRQj/MyayNKPHd9RIacs=;
	b=cPGW2rokkb5wTWFrl+US096ma3IHR+syzb+o9WaqSy2wmg7IO924Pw7ScLhp84mHA4VL
	 ZNEfFzYK/dYztGWdAO/u9ifFLmdj/MsBRjAkuIYbnppLy567oN4Xh/wbzK0lF+UQeJdOS
	 YRWTEthhYda7Y43ihwdMDp3U9ONhGD6GcCp13GUt2bVQJWp7ff/xz380PUV/60XGoOb2f
	 1Cf+7M0JhNeEHdh0etxcKPfTffuRz7aVxA6pG16u7IUioyAzmsMz7Y1fXFKQjvhEOZuff
	 tBVkk70DLo7aMjQTdCxKD36nXdwB+yqoFrQ/a7/LbkLXUmTTZepZFu0vrzRzRyoSWlg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qqhCSIzP;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798142334;
	bh=YK4jRRPx/lpCA/ip6mLIj92KRQj/MyayNKPHd9RIacs=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=gHbzaXzAd5++LqGR671dc3/1QdDTY5EcJYIGwISRPKjNlpIPfEpxRmB9j9v/n47qB
	 ZqaST4cMDeTyLGdHnaOeAPDfb+q9kuhfC6eUizif2//7T2fyxDLYnGF2CuWm1FdjgW
	 WZelw1kVg5zFxS2gl1h3yOMI0s74Tfp7nl3YsFAtqyR7CIKQkR7mUpJ43iSfDNI9GW
	 tvDUCe3LdXxLgISra9imWecAyvJny9Cw1gI1F6uLBWIc/rX8H+ge/KSo2hzksI/Qym
	 wkGZZl53JH0z+oVsqY3q55IzqaXLM5Cx+CvJEyc/UXvnk57ODr0e6qRIF1AB50Ym8L
	 ELOOhHdTaNucA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DFB22606CE;
	Thu, 24 Dec 2026 19:58:53 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id AE656330
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 19:58:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9FDBE606CE
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 19:58:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YXg0sr9ztmvC for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 19:58:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 72B4A605C9
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::130"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::130; helo=mail-lf1-x130.google.com;
 envelope-from=geomatsi@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=qqhCSIzP
Received: from mail-lf1-x130.google.com (mail-lf1-x130.google.com
 [IPv6:2a00:1450:4864:20::130])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 72B4A605C9
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 19:58:51 +0000 (UTC)
Received: by mail-lf1-x130.google.com with SMTP id
 2adb3069b0e04-5c5c38122fbso1548546e87.0
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 11:58:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798142329; x=1798747129; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xR9t26glJV5lUn2fT+Tdc78Fb7i9vNbqSwZbs3E+JIk=;
 b=qqhCSIzPF7oaKt3dnw/JTEcZ8fIFwv/ZtvmyVeXr1OdsxzBK4Cbzog6gOlEk3dFurB
 /RuD9TddEjMPUXwAz1vllp9yV29+W5NaJdRdR/PFTj/4CcuMH7ph+FYyuzM3Rq29BATw
 vnyEDl9zeMrTO5gFbzx2xIZ490Nh5MlvNAVUG7vNuM9Y2XzhlFc53/CKjofHppYaM2WH
 eT3gLlYnYPeGImncv0m4YRb5Hfz0ezJ/L12mC+/jLP9x1AnLltnv3va/evYpZreLPFS0
 AhJJplwgJZiIkap0H0g5ScXHiTmahuVGmZkU/IJZzMTnQ3TTyOTuke/DHey4k2PmkToj
 5GaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798142329; x=1798747129;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=xR9t26glJV5lUn2fT+Tdc78Fb7i9vNbqSwZbs3E+JIk=;
 b=MehXfD9WibF8TUK68p2Hkk7MSNdTQ5NfTYi7tUXU5AhVgXilF0P7FQOUnxob3yMJn1
 2zCn0Bn9COaTYLkPYp1hfJVCXeiLOBbkGlx8WzgMoOboEfh4FpTu0hAcev+ltND7F14O
 gCCt9+5Keoc26iQL7L8n1czORfDRBGFmITM8VbOnqyBak7eA1U62nJsx5i2BWIGRFcEZ
 fnX4x8wmbzbMgKBfvkxnw6uC5+IeovujGvqlfT3zQKOlwFff8SlpZZ8tIN6Wlm+nhe8c
 ed1CERMImPF1f/h0++C5oBVUdHT81I5oWHwuJCCvutlTqa6vTQt12oqEbxxn/6xaW5VL
 E5Fw==
X-Gm-Message-State: AB4q+uGhJLFMTtc0d29vyNiEbDVM5wATdVTuq+KjBqOJ4JkxrZQI0Het
 uqPzaJTlw5U1w60Qnc24VvlIVex/AGr6eLQRP1wd28dHmJWs4pHqBT5gxI9W9f48
X-Gm-Gg: AZFdTZcYGgBWy2zqznvQRs4CybEKwNA3pSddHfF8FJmTyMrL/MCp2zeTBTWEWTmNcSj
 pEI+NkqhWE9XHmUPuHc8Fw3xD2BxRmovQb5/L6VrELk3UdP5Jkp4PDqLqa1oxWlwjLIpe0q9HfT
 Xm8+GekoHZlqB/TN+NLUAwFTjmQkrjWqZdznriGwL/rMCZUAE3FT5ZRaeqAwn1ruTZ8d1bqdeKy
 0hsseiMBtSPiXnmGTiC79kSwaLs3dqN45tSWxvZdWnL/yPbqlRw+wQhS1nvFY1U5r+UFKWHI4ji
 SURZ6EVtwTx7LLZW+DrxQwlyDzbG521ewOXaRo1pZ3/z5TACRxV5Y1OUE/TMCYEf5mHNI8YgSxx
 vC6mKkjz+LkfaFYErqmyhKLYRoWbTzrLXO0VYzdNZtyX8uuQJrUfJnMbui9rYet2yDW+x5IKrxf
 dkGGdcpUkXdYUF12jH841dEQ+uvnxdjz51xekFsPXLy5BLQvmwZHzk+YEKChNwO9XdZ0z07A1z5
 WEwrd8VMDzMLAEHF9J7fd/vkIvQZia7gib8bkvG/jgPtrmRzdTDWe+SBjWUNb6SUkRSRLEzAAPe
 fQADGzKc0PoXTQ0pdBg6LVzWhZJEGttovDtqnDuM4UAzUmgyqYjjkdqbwMV5w2typQ==
X-Received: by 2002:a05:6512:108c:b0:5c5:6e2a:a873 with SMTP id
 2adb3069b0e04-5c5a401441bmr2535557e87.64.1798142328869; 
 Thu, 24 Dec 2026 11:58:48 -0800 (PST)
Received: from curiosity ([5.188.167.245])
 by smtp.googlemail.com with ESMTPSA id
 2adb3069b0e04-5c5af6b5226sm1424709e87.4.2026.12.24.11.58.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 11:58:47 -0800 (PST)
From: Sergey Matyukevich <geomatsi@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 24 Dec 2026 22:57:56 +0300
Message-ID: <20261224195833.1740508-2-geomatsi@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261224195833.1740508-1-geomatsi@gmail.com>
References: <20261224195833.1740508-1-geomatsi@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 1/4] configs/orangepi_one: update bsp versions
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
 .../orangepi-one/patches/linux-headers/linux-headers.hash | 1 -
 board/orangepi/orangepi-one/patches/linux/linux.hash      | 2 +-
 board/orangepi/orangepi-one/patches/uboot/uboot.hash      | 2 +-
 configs/orangepi_one_defconfig                            | 8 +++++---
 4 files changed, 7 insertions(+), 6 deletions(-)
 delete mode 120000 board/orangepi/orangepi-one/patches/linux-headers/linux-headers.hash

diff --git a/board/orangepi/orangepi-one/patches/linux-headers/linux-headers.hash b/board/orangepi/orangepi-one/patches/linux-headers/linux-headers.hash
deleted file mode 120000
index 5808d92afe..0000000000
--- a/board/orangepi/orangepi-one/patches/linux-headers/linux-headers.hash
+++ /dev/null
@@ -1 +0,0 @@
-../linux/linux.hash
\ No newline at end of file
diff --git a/board/orangepi/orangepi-one/patches/linux/linux.hash b/board/orangepi/orangepi-one/patches/linux/linux.hash
index aea771e7bf..78bf94de49 100644
--- a/board/orangepi/orangepi-one/patches/linux/linux.hash
+++ b/board/orangepi/orangepi-one/patches/linux/linux.hash
@@ -1,2 +1,2 @@
 # From https://www.kernel.org/pub/linux/kernel/v6.x/sha256sums.asc
-sha256  c89809cc777d50f1ea484a118630281a26383707a0e752c96fd834f6e765deae  linux-6.12.3.tar.xz
+sha256  87363c24f10e06321eb362765521094e94471f6bff8bce2d6b3e40f39f004953  linux-7.3.tar.xz
diff --git a/board/orangepi/orangepi-one/patches/uboot/uboot.hash b/board/orangepi/orangepi-one/patches/uboot/uboot.hash
index 904fa56c02..66c72d3afd 100644
--- a/board/orangepi/orangepi-one/patches/uboot/uboot.hash
+++ b/board/orangepi/orangepi-one/patches/uboot/uboot.hash
@@ -1,2 +1,2 @@
 # Locally calculated
-sha256  b28daf4ac17e43156363078bf510297584137f6df50fced9b12df34f61a92fb0  u-boot-2024.10.tar.bz2
+sha256  3f856da3cbbc93af51ff95fde18588a348b4a26723b01d9841e999d988481015  u-boot-2026.10.tar.bz2
diff --git a/configs/orangepi_one_defconfig b/configs/orangepi_one_defconfig
index aef7eb6c77..c76137a80b 100644
--- a/configs/orangepi_one_defconfig
+++ b/configs/orangepi_one_defconfig
@@ -1,7 +1,9 @@
 BR2_arm=y
 BR2_cortex_a7=y
 BR2_ARM_FPU_VFPV4=y
-BR2_PACKAGE_HOST_LINUX_HEADERS_CUSTOM_6_12=y
+BR2_TOOLCHAIN_EXTERNAL=y
+BR2_TOOLCHAIN_EXTERNAL_BOOTLIN=y
+BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_ARMV7_EABIHF_GLIBC_STABLE=y
 BR2_GLOBAL_PATCH_DIR="board/orangepi/orangepi-one/patches"
 BR2_DOWNLOAD_FORCE_CHECK_HASHES=y
 BR2_TARGET_GENERIC_HOSTNAME="OrangePi_One"
@@ -12,7 +14,7 @@ BR2_ROOTFS_POST_IMAGE_SCRIPT="support/scripts/genimage.sh"
 BR2_ROOTFS_POST_SCRIPT_ARGS="-c $(BINARIES_DIR)/genimage.cfg"
 BR2_LINUX_KERNEL=y
 BR2_LINUX_KERNEL_CUSTOM_VERSION=y
-BR2_LINUX_KERNEL_CUSTOM_VERSION_VALUE="6.12.3"
+BR2_LINUX_KERNEL_CUSTOM_VERSION_VALUE="7.3"
 BR2_LINUX_KERNEL_DEFCONFIG="sunxi"
 BR2_LINUX_KERNEL_DTS_SUPPORT=y
 BR2_LINUX_KERNEL_INTREE_DTS_NAME="allwinner/sun8i-h3-orangepi-one"
@@ -24,7 +26,7 @@ BR2_TARGET_ROOTFS_EXT2_4=y
 BR2_TARGET_UBOOT=y
 BR2_TARGET_UBOOT_BUILD_SYSTEM_KCONFIG=y
 BR2_TARGET_UBOOT_CUSTOM_VERSION=y
-BR2_TARGET_UBOOT_CUSTOM_VERSION_VALUE="2024.10"
+BR2_TARGET_UBOOT_CUSTOM_VERSION_VALUE="2026.10"
 BR2_TARGET_UBOOT_BOARD_DEFCONFIG="orangepi_one"
 BR2_TARGET_UBOOT_NEEDS_DTC=y
 BR2_TARGET_UBOOT_NEEDS_PYLIBFDT=y
-- 
2.56.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
