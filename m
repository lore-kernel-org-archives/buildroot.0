Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFDBE606A31D
	for <buildroot@archiver.kernel.org>; Fri, 11 Dec 2026 13:40:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=T20LtL9t
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7E83040BA8;
	Fri, 11 Dec 2026 13:40:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7jADXjJIxR3l; Fri, 11 Dec 2026 13:40:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9EDC140BFA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796996407;
	b=W872hmVy1kSSfgJ2zdpaEveCROxN2O/7zEtflfsuvOhST3GtJfLr1WQvfBwIc6o6Vfz1
	 3NEQtH6L1TV9ihinrfcxd2oUMfYfqYN4kM1zTpSL9NjHYKoufA5RG70Atm3EDWqHMq7r6
	 CwEAHIe4zEywelsZm9bn00kRCZyH1DDAYeSQeGmcjsj8Apt+wSBn+frFgR4xiwRJ3lgPD
	 SY8E+O+JrthaAFiCVzvd/Ou5Eu2Qx4gelKYkKSKplLTDDXMYtzcl4U9TXaQ6I8lBtKt8t
	 222+72STsQAx/agVN0USSeKuik1tjE++ASQ2CZzwvN+2zIDBlN2ulOD7Spnsf0dkUxQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796996407;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:To:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=vj/zSnyXmgniki+LXj3tXyrlDrVYkkdhLT0WM4DuuEY=;
	b=TNlnTWUNHwcNNSesBSDBPMHeUv9O80vY+NlxN69xydsUNY1WqrgsiyopZvjOwocMJHvC
	 hXYlVOpy8RIOiMwFk5T5EbwKG3R5bqR9o9m15BxMbVgx2CXD/m/2PDURGY71HaG1VvDCD
	 NITmX+vP3AimueXKsUO45AZ2ZULAd0inrXf4FF3/hJGGtBub0gtXByaIcSU6DWKie0GUC
	 uixlPphV4EHTkdNvu95nZauCOx91F+1PpeiCa/qLCfyysadUCylZu8HS2pTYB1jvBH5OD
	 qsE7ap8AtTAHCFXCDh+K+joaGZSzRpH8frwxl7uNk2TgWqfc+mefEAksecerzRmiIuw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796996407;
	bh=vj/zSnyXmgniki+LXj3tXyrlDrVYkkdhLT0WM4DuuEY=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=T20LtL9titRHp1RGy9kItJ2I63j9ofL/631gmQNbOSiUG0itjc8jWcI3ynOOcyGnl
	 qh1qXkki+B5tBdLI3xsNO32niBY63lGp6gYvnoJ4BbjRKaPqamyphhQ+aHXLf0bXc/
	 ozyRYwBHVHeguZ6PDPTgyFpY5Jxd0AIviB26+VRIl+YbpwMjQpi85sI6/EFsTk6tGG
	 dsyWGOvksHJPBx4uPXU1iKGmsScV9l8zNA+rZtOTmgBFD+XSluS6E7YbzOzhNunExk
	 rPhZr/cEoBHTKZ4plfewspCQW08rVsBxYYeKBtS+0q7gNJv7nDmmNGmT1nEPHOtUCH
	 56hJlyjaPchGQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9EDC140BFA;
	Fri, 11 Dec 2026 13:40:07 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 2A5F036A
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 13:40:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 1C46A60ADC
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 13:40:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oxMHtJPXrt64 for <buildroot@buildroot.org>;
 Fri, 11 Dec 2026 13:40:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 625B360651
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=mwalle@kernel.org;
 receiver=<UNKNOWN> 
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 625B360651
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 13:40:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 80ED143C46;
 Fri, 11 Dec 2026 13:40:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 011881F0092B;
 Fri, 11 Dec 2026 13:40:00 +0000 (UTC)
To: buildroot@buildroot.org
Date: Fri, 11 Dec 2026 14:39:31 +0100
Message-ID: <20261211133936.3760767-9-mwalle@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211133936.3760767-1-mwalle@kernel.org>
References: <20261211133936.3760767-1-mwalle@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v1 8/9] boot/uboot: add support for imx-oei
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On the i.MX95, mainline u-boot builds the complete flash.bin with
binman. That image includes the Optional Executable Image
(oei-m33-ddr.bin).

Add a new option BR2_TARGET_UBOOT_NEEDS_IMX_OEI, which makes sure
imx-oei is built before u-boot and can the be picked up by u-boot's
binman.

Signed-off-by: Michael Walle <mwalle@kernel.org>
---
 boot/uboot/Config.in | 10 ++++++++++
 boot/uboot/uboot.mk  |  4 ++++
 2 files changed, 14 insertions(+)

diff --git a/boot/uboot/Config.in b/boot/uboot/Config.in
index 51110f96fa..e9201e4f81 100644
--- a/boot/uboot/Config.in
+++ b/boot/uboot/Config.in
@@ -374,6 +374,16 @@ config BR2_TARGET_UBOOT_NEEDS_IMX_SM
 	  This option makes sure that the System Manager firmware is
 	  built prior to U-Boot for it to be picked up by Binman.
 
+config BR2_TARGET_UBOOT_NEEDS_IMX_OEI
+	bool "U-Boot needs imx-oei"
+	depends on BR2_PACKAGE_IMX_OEI
+	select BR2_TARGET_UBOOT_USE_BINMAN
+	help
+	  Some i.MX9 platforms (such as i.MX95) encapsulate the NXP
+	  Optional Executable Image (OEI) inside U-Boot.
+	  This option makes sure that the OEI firmware is built prior
+	  to U-Boot for it to be picked up by Binman.
+
 config BR2_TARGET_UBOOT_NEEDS_ROCKCHIP_RKBIN
 	bool "U-Boot needs rockchip-rkbin"
 	depends on BR2_PACKAGE_ROCKCHIP_RKBIN
diff --git a/boot/uboot/uboot.mk b/boot/uboot/uboot.mk
index b823fa47f7..35f1baab81 100644
--- a/boot/uboot/uboot.mk
+++ b/boot/uboot/uboot.mk
@@ -252,6 +252,10 @@ ifeq ($(BR2_TARGET_UBOOT_NEEDS_IMX_SM),y)
 UBOOT_DEPENDENCIES += imx-sm
 endif
 
+ifeq ($(BR2_TARGET_UBOOT_NEEDS_IMX_OEI),y)
+UBOOT_DEPENDENCIES += imx-oei
+endif
+
 ifeq ($(BR2_TARGET_UBOOT_NEEDS_ROCKCHIP_RKBIN),y)
 UBOOT_DEPENDENCIES += rockchip-rkbin
 define UBOOT_INSTALL_UBOOT_ROCKCHIP_BIN
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
