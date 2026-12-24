Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1E62606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 06:57:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=b7bwhXvl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=OtEKnqsK
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7C36A40D36;
	Thu, 24 Dec 2026 06:57:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tqWTLg5tQdmi; Thu, 24 Dec 2026 06:57:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 3739040CF2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798095472;
	b=QCpA6koIo/x/VOKBcFwVhBZjn6035fWTnuT+R12ds8wxBfFi57IhLhIWh8rQpGZz6TJU
	 v026vQ5d3J1ixpCOBSIhTKQIbqAmZCYEZXIU5nlcTq1KWXG1DmCCdc4bJLSNoW+05kFsI
	 7nNSrgHshQWf/knTRPqmXqFknfYL/gPgsSp9NvctuSr+ZfAyATPmTO/biQNq1L95BmkZn
	 B4u9RTibnBCkPDkVJUnN9Duk8XZ7zYtFzdGvaTLlnbDqSOeyXn+XSwYrKsUBMymxLjYmW
	 T01SyAQvvX7/xlL9yvJxCvTi+Tp6xAahze65+V0TDI43V2wYpg1Vh6Dy58nz+4DSfEg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798095472;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=NZA53hT8YMY1qSWU7K1BsYg7EFDftTULiH6Z9FEURRA=;
	b=RncifuU/83h+m7oX51ZpJEonO5akhToUamxs1yHFVCZjUuSq/Nh73m5OrB2sOlVFC1Yo
	 KfXwqWMma0aFeIMb2p47gWkx2ITeFbQO3HDIJcSmee8OKbIXDzQzMpS30fWgoHgnDStlI
	 jH4pLzfoUofWo4fUkCxNk36ev1sX3cntHU7z8OsoVL+A9AqsmYD2QipxYueIZ5YYt0bih
	 xkaYDDDWhUa1A/RL4sLHYBvNr8qrwC0gM+VMsBT6gRCaue3LOjEyS7F06eFKfEEJlyxtn
	 +8vXO2gjTkI87ViRLb2/9YMVbeMScr5h6TRxyBs3ObnyjSuYWi9Rk5j8uquDsy9f/oQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798095472;
	bh=NZA53hT8YMY1qSWU7K1BsYg7EFDftTULiH6Z9FEURRA=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=b7bwhXvlwI3AE6nxa6xjfO1p7vUXkBp65inFNb3gSRSJE9Yn3PeNGwlobXeCrkR2q
	 Z4Dgpk7jpMgN5wG2fSqPCoAVBBk6/3KFk7t2ZiCuYQxZ8GI1K/ZKTmTBEgyAa/NH4i
	 CJ1zr41nV9Uf4q3ULOSEXJnW2xpmtVmge6PJ1pd6K4LxMVf8x+rXNaNq2K/x/GlMSZ
	 RWokddz6oZhyyaA1n1kbxRhclN1kQFbbMlRO+NnFa8TRKkYlagqBZ4nmr6tH+NLQtF
	 69AYHBwrAHMZynRu/Kpk8NExvw3u1Oxnu/UnI4aclYH0W2k6xk5Mg2Ig5E+J/1XWY1
	 5eGDtVKh7phgA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3739040CF2;
	Thu, 24 Dec 2026 06:57:52 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3E98C3A4
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:57:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 306BA80A55
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:57:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZBzVSqRUgZBB for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 06:57:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 191E28071B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=62.149.156.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.56;
 helo=smtpcmd0756.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=OtEKnqsK
Received: from smtpcmd0756.aruba.it (smtpcmd0756.aruba.it [62.149.156.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 191E28071B
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:57:47 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gcllxIOnOiOfWgclnx6MH7; Thu, 24 Dec 2026 07:57:47 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798095467; bh=wfxuJzOqyHRAuWMGkE/SJM+9RJZ1R9jcElNN2vVVqos=;
 h=From:To:Subject:Date:MIME-Version;
 b=OtEKnqsKnfSlz4wPfFrOGdpC7refZCwXBme9r4jlYcDKXEC/5Gk70dbWgJxjKDUnK
 UHCEqApDXbVqcYSlUUGX+nR3sYgDVRWc7a5AnoOWZEsUx3qvIoUvZVxvGVc/8+yz4K
 qIeyq5U3DbCZ2xqmmU/yEjnzB42lpBag0wexZU/4v6QAdSiKaJnKGNuhubqkwmtNSt
 e5zalQ4doj33jPg6NFt/f6dCFGI87LfiYkG1Kfy2OVP3X/ehBs7faG+4n7t1wG0lQq
 IWslKAPeLnXo31ZvZlsQT8/bhTTAD29oCe2eCfCM5ic29oqdHdMCqfzgICJfSV4Cci
 Wc6ji3iqTSTRQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Jagan Teki <jagan@amarulasolutions.com>
Date: Thu, 24 Dec 2026 07:57:40 +0100
Message-ID: <81c2177a1c925cd6c707a8f0cba85ddfa699b45a.1798074661.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1798074661.git.giulio.benetti@benettiengineering.com>
References: <cover.1798074661.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfGydrdSX/md9CwPYnWGpWJIolfl8zBdEDLwfkDPrFRNRZ6kfUl3O7HTgi5xLZuDgXJzXims9pgL6qspqfNnoedPYjw9v7hfmZI73P40UBl45zsOtnDWP
 /QTodgqX/+qbQg0quBRNv6jAvoCPaICrFr6I88tA7cKlL9v6m3XyDKr34hLw1Eo6nAOadX+M/YM+Z8GCdsikKV2KujycsMf9r6odGOfMqgrMiT8QumpzmuSC
 WQKyOAeWBA+XQvrl3bTKCNjz1EZ5WMzH4Cew0SFwTwaXD7bI3+cQ0KbNW8MxioIGckcE5/CSIryBe/iWTkZPaA==
Subject: [Buildroot] [PATCH 17/21] configs/asus_tinker_rk3288: bump Linux to
 7.3.8 and U-Boot to 2026.10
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 board/asus/tinker/patches/linux/linux.hash | 4 ++--
 board/asus/tinker/patches/uboot/uboot.hash | 4 ++--
 configs/asus_tinker_rk3288_defconfig       | 6 +++---
 3 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/board/asus/tinker/patches/linux/linux.hash b/board/asus/tinker/patches/linux/linux.hash
index f83883b936..937a8f554d 100644
--- a/board/asus/tinker/patches/linux/linux.hash
+++ b/board/asus/tinker/patches/linux/linux.hash
@@ -1,2 +1,2 @@
-# From https://www.kernel.org/pub/linux/kernel/v6.x/sha256sums.asc
-sha256  37f0c5d5c242c1d604e87d48f08795e861a5a85f725b4ca11d0a538f12ff8cff  linux-6.18.8.tar.xz
+# From https://cdn.kernel.org/pub/linux/kernel/v7.x/sha256sums.asc
+sha256  92e118f37ec9971bb20f91144cc5907fac4af7899f60109681ce2462e0e22eec  linux-7.3.8.tar.xz
diff --git a/board/asus/tinker/patches/uboot/uboot.hash b/board/asus/tinker/patches/uboot/uboot.hash
index 60971ee74f..66c72d3afd 100644
--- a/board/asus/tinker/patches/uboot/uboot.hash
+++ b/board/asus/tinker/patches/uboot/uboot.hash
@@ -1,2 +1,2 @@
-# Locally computed
-sha256  b60d5865cefdbc75da8da4156c56c458e00de75a49b80c1a2e58a96e30ad0d54  u-boot-2026.01.tar.bz2
+# Locally calculated
+sha256  3f856da3cbbc93af51ff95fde18588a348b4a26723b01d9841e999d988481015  u-boot-2026.10.tar.bz2
diff --git a/configs/asus_tinker_rk3288_defconfig b/configs/asus_tinker_rk3288_defconfig
index e5ab25124d..8cb76db499 100644
--- a/configs/asus_tinker_rk3288_defconfig
+++ b/configs/asus_tinker_rk3288_defconfig
@@ -1,7 +1,7 @@
 BR2_arm=y
 BR2_cortex_a17=y
 BR2_ARM_FPU_NEON_VFPV4=y
-BR2_PACKAGE_HOST_LINUX_HEADERS_CUSTOM_6_18=y
+BR2_PACKAGE_HOST_LINUX_HEADERS_CUSTOM_7_3=y
 BR2_GLOBAL_PATCH_DIR="board/asus/tinker/patches"
 BR2_DOWNLOAD_FORCE_CHECK_HASHES=y
 BR2_TARGET_GENERIC_HOSTNAME="tinker-rk3288"
@@ -11,7 +11,7 @@ BR2_ROOTFS_POST_IMAGE_SCRIPT="support/scripts/genimage.sh"
 BR2_ROOTFS_POST_SCRIPT_ARGS="-c board/asus/tinker/genimage.cfg"
 BR2_LINUX_KERNEL=y
 BR2_LINUX_KERNEL_CUSTOM_VERSION=y
-BR2_LINUX_KERNEL_CUSTOM_VERSION_VALUE="6.18.8"
+BR2_LINUX_KERNEL_CUSTOM_VERSION_VALUE="7.3.8"
 BR2_LINUX_KERNEL_DEFCONFIG="multi_v7"
 BR2_LINUX_KERNEL_DTS_SUPPORT=y
 BR2_LINUX_KERNEL_INTREE_DTS_NAME="rockchip/rk3288-tinker"
@@ -23,7 +23,7 @@ BR2_TARGET_ROOTFS_EXT2_SIZE="512M"
 BR2_TARGET_UBOOT=y
 BR2_TARGET_UBOOT_BUILD_SYSTEM_KCONFIG=y
 BR2_TARGET_UBOOT_CUSTOM_VERSION=y
-BR2_TARGET_UBOOT_CUSTOM_VERSION_VALUE="2026.01"
+BR2_TARGET_UBOOT_CUSTOM_VERSION_VALUE="2026.10"
 BR2_TARGET_UBOOT_BOARD_DEFCONFIG="tinker-rk3288"
 BR2_TARGET_UBOOT_NEEDS_DTC=y
 BR2_TARGET_UBOOT_NEEDS_PYLIBFDT=y
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
