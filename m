Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14047606A31A
	for <buildroot@archiver.kernel.org>; Fri, 11 Dec 2026 13:40:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=lsOhXdG3
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D9A9660AD0;
	Fri, 11 Dec 2026 13:40:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dNuP1sireHfH; Fri, 11 Dec 2026 13:40:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 017E960A9F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796996404;
	b=fZCg8xDZXUkCvNNN5ly6PJ6cyomtcmosLx2y+5lNcmkloL0B5TeD0AM4JhEH1uOgBmRC
	 5rIVpbpw6f0L0W1fSA99t4VdvlfegOJJPtT0MjEECwn8y3aaQJQLbFOVY0XpY9mONRxNv
	 WP8F9z49ALMDV62F7RiJMTsaH84bSbzvtVMoZ2njCM8H2P/BsdvJhgUlfWP6aDn19IiDi
	 pUbQHiwVJjlQ6q/1UpuB+ih0b8sFsOjHH2i5l5t4Q8ji8Q/z6qbJvfVQcC42rBdJ1Wdiu
	 jzEphhS6YnRXjj9jJtx7ru/mB2NETZHsc3fIBj7uAA2kGnC/iAgGWKgxeUMXLxmMl7A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796996404;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:To:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=H5XFD/bPswBgxEgpYMojphOpndFz81P0chlaDcj+dI8=;
	b=ZqZmpeYCF5k9r+ufWsayyI0mcD4EWa/8cYrbIy2a9AiZGY3wMGL4dYxzUbZI6qHb8TDC
	 8resD10rLmCpOepHbMyUTfcq9Su65e+U6L5Y6ezQACea8agb0Wd7NEwMvMui8jnaHPAfY
	 H5ZBIWfsw9bcJ6NLoNuS9iBPea5sggnvIWjNbKZTTVOCZDXMTWWth80x3QHvGl6fu+JTk
	 2nVK0hIuIfr/VLx8t4jclrNMpRY4V4r6HUsFM1ot9esmhfnOz14ZLA9AVTO70+GdMqlIl
	 7oML4pWD5/u3x5zoMLKf1B0MQb5/a4hW7e0/w718N0yBx7nOlxtWdv2A702Z7dIM6UA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796996404;
	bh=H5XFD/bPswBgxEgpYMojphOpndFz81P0chlaDcj+dI8=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=lsOhXdG3Luwh6c+oWvb6zZPBtCG9RxldDSsu6aDahe58DUFH2+Vk1d2TaAAxh2T2k
	 pNvzzxcVruaQxNIGYE9D/ywjcPFUvYmNwha+xy39SZ1y4KQKXqPaZuvaF+IfYcLlsC
	 alIxkc9bFelC5rUSis8m6qzGDy114ukISr+uydWYKL7YNNF/A6pSYa5AfH67ac3FCB
	 zyF2nYjRX/agjOnxdPGYqJvgGMViay9ZPqGP+cimHYhmlyNevzcbXmpMGgpn3CO1wC
	 +eCl0x+qjkrP3OvBQP0WzwhWEI48QbE7NQkDwAFP/wcRuBoYU1PloudmrpAAFdjw9t
	 aYjt8ZQbZ25RA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 017E960A9F;
	Fri, 11 Dec 2026 13:40:04 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id EFBC236A
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 13:40:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D5E7040BEC
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 13:40:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cReQca2B0gg1 for <buildroot@buildroot.org>;
 Fri, 11 Dec 2026 13:40:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C609E40BDE
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=mwalle@kernel.org;
 receiver=<UNKNOWN> 
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C609E40BDE
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 13:39:59 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id F050560F9B;
 Fri, 11 Dec 2026 13:39:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 476B51F0092B;
 Fri, 11 Dec 2026 13:39:57 +0000 (UTC)
To: buildroot@buildroot.org
Date: Fri, 11 Dec 2026 14:39:29 +0100
Message-ID: <20261211133936.3760767-7-mwalle@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211133936.3760767-1-mwalle@kernel.org>
References: <20261211133936.3760767-1-mwalle@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v1 6/9] boot/uboot: allow firmware-imx for the
 i.MX95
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

Mainline u-boot uses binman to build the complete flash.bin for the
i.MX95. It needs the raw DDR training firmware files. Make it possible
to select the dependency in Kconfig.

Signed-off-by: Michael Walle <mwalle@kernel.org>
---
 boot/uboot/Config.in | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/boot/uboot/Config.in b/boot/uboot/Config.in
index 691087e9ef..62d2e5c626 100644
--- a/boot/uboot/Config.in
+++ b/boot/uboot/Config.in
@@ -343,13 +343,17 @@ config BR2_TARGET_UBOOT_NEEDS_IMX_FIRMWARE
 	depends on BR2_PACKAGE_FIRMWARE_IMX
 	depends on BR2_PACKAGE_FIRMWARE_IMX_NEEDS_DDR_FW || \
 		BR2_PACKAGE_FIRMWARE_IMX_NEEDS_DDR_FW_IMX9 || \
+		BR2_PACKAGE_FIRMWARE_IMX_NEEDS_DDR_FW_IMX95 || \
 		BR2_PACKAGE_FIRMWARE_IMX_NEEDS_HDMI_FW
 	help
-	  Some i.MX8 platforms (such as i.MX8 M, i.MX 8M Mini, i.MX 8M
-	  Nano) encapsulate NXP specific firmware (DDR, HDMI) inside
-	  U-Boot.
-	  This option makes sure that the i.MX firmwares are copied into
-	  the U-Boot source directory.
+	  Some i.MX8/i.MX9 platforms (such as i.MX8 M, i.MX 8M Mini,
+	  i.MX 8M Nano, i.MX95) encapsulate NXP specific firmware (DDR,
+	  HDMI) inside U-Boot.
+	  This option makes sure that the i.MX firmwares are built
+	  prior to U-Boot and, if needed, copied into the U-Boot source
+	  directory. On the i.MX95, binman picks up the DDR firmware
+	  directly from the images directory, see
+	  BR2_TARGET_UBOOT_USE_BINMAN.
 
 config BR2_TARGET_UBOOT_NEEDS_IMX_ELE_FIRMWARE
 	bool "U-Boot needs firmware-ele-imx"
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
