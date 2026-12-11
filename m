Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EDB5606A31A
	for <buildroot@archiver.kernel.org>; Fri, 11 Dec 2026 13:40:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=HVtr0Ban
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1BA3B40B8E;
	Fri, 11 Dec 2026 13:40:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Km3HeNhbWqU3; Fri, 11 Dec 2026 13:40:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4747740B47
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796996405;
	b=TaE/2MuZvI0ZcpW/+Vhq1i4S+Wv6sXRfrXbzUPl+67tZNmnMEuOSvq2hRhHRkTNCmG4q
	 DvLhary8CPTVtlAZZ/lWrOMfz6erOmHhAjXyv8dX+Suyv+W7GPH6fcUYS2JQT0wJ/NcF+
	 A1Tpw+WOyrp3KnRJkzOz5GwulwOsEgPJCQJbs9rbdvTaOwabYYozsM/tbk4XIVAua5xzO
	 8t9mesugvlj+JInSUyy9mlE+vRxdIug3RrUZ487rFigtKPiT7WJsf4JyIdAoUDoBjlij8
	 L5pALUe5GTWiI/z2RRtA5DpbarsclAyYmsvGTRGCxBmyKQrRCa4uAKO8A5wlYIVqhOg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796996405;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:To:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Bc/hzp0XAN6ze/BZG4L1JTcIBx35aMmZZm0ZkpxqDzY=;
	b=V6xsnZ3cu1O2EguIxLeGEAZ7DtBTwaMYm6qAVGIcWGiFGbYnDdKx0zrvj0o7FEJJq62u
	 IGPGuxm1+Xy0RgSM2dAraSbk3UOOW2abTjhLl/x0kEkk5Y3CQakfscEjHhUDyhfD5C4O0
	 1aXvSI/yQN5qVzVS8R+oG55d1IP5/LTuOOz586FhBlLrjyABSSN9OhkkR5cjkgoXMeY25
	 fE37ZB8mgBcG5iFReS5VvrqSzl5aPoPGgNCEnVMC9jMGAJLOEqL9Yw1sv9pF7qc5BP6PY
	 DSgfVElIsKyw4fdFIiZ1rNcrvPPqUoq24s7jE4b91aBwy1fXyHe4UP5sSZ3lyT4pGPA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796996405;
	bh=Bc/hzp0XAN6ze/BZG4L1JTcIBx35aMmZZm0ZkpxqDzY=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=HVtr0BansRcISFUrpV3gSif1MmxdJcwwPhoCvjo8Hi13KbY6gAhh3H/p8YvDUDN7S
	 1jaoAbU0oenUMmrA32eyqehNCJVdKOqip+AFzTjjyQm4v2zNwBoGb6+odOWHzjPzBk
	 P0DjwE2n4r+hnyfXBs8q3ev72B45RboVr/bwwDqUhi3F1AMhzXn8p2fCzvJ9cRT49y
	 fE49kTPQsUR2bmiy9X28jblJD9/GMHBxmBp+CTMkOQgysHPAUqXZZZmL4nKhuBX7n0
	 XBHJFIgxuT0NAncD441KsDwXoXJRyczDE+B578i8o5jo+CWyIlsvNfgl/9PNhFlWvd
	 ly2J3ocY9QQsA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4747740B47;
	Fri, 11 Dec 2026 13:40:05 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 18255AF2
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 13:40:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0A21F60ADC
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 13:40:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QLeREOkp6r6v for <buildroot@buildroot.org>;
 Fri, 11 Dec 2026 13:40:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 42AB260651
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=mwalle@kernel.org;
 receiver=<UNKNOWN> 
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 42AB260651
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 13:40:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id CE6D862B75;
 Fri, 11 Dec 2026 13:40:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21AD51F0092B;
 Fri, 11 Dec 2026 13:39:58 +0000 (UTC)
To: buildroot@buildroot.org
Date: Fri, 11 Dec 2026 14:39:30 +0100
Message-ID: <20261211133936.3760767-8-mwalle@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211133936.3760767-1-mwalle@kernel.org>
References: <20261211133936.3760767-1-mwalle@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v1 7/9] boot/uboot: add support for imx-sm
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

Mainline u-boot builds the complete flash image using binman. For this
to work, it needs all necessary binaries included in that image. For
i.MX95 that is also imx-sm (the NXP System Manager firmware,
m33_image.bin). Add a new option BR2_TARGET_UBOOT_NEEDS_IMX_SM.

Signed-off-by: Michael Walle <mwalle@kernel.org>
---
 boot/uboot/Config.in | 10 ++++++++++
 boot/uboot/uboot.mk  |  4 ++++
 2 files changed, 14 insertions(+)

diff --git a/boot/uboot/Config.in b/boot/uboot/Config.in
index 62d2e5c626..51110f96fa 100644
--- a/boot/uboot/Config.in
+++ b/boot/uboot/Config.in
@@ -364,6 +364,16 @@ config BR2_TARGET_UBOOT_NEEDS_IMX_ELE_FIRMWARE
 	  This option makes sure that the i.MX EdgeLock Secure Enclave
 	  firmware is copied into the U-Boot source directory.
 
+config BR2_TARGET_UBOOT_NEEDS_IMX_SM
+	bool "U-Boot needs imx-sm"
+	depends on BR2_PACKAGE_IMX_SM
+	select BR2_TARGET_UBOOT_USE_BINMAN
+	help
+	  Some i.MX9 platforms (such as i.MX95) encapsulate the NXP
+	  System Manager firmware inside U-Boot.
+	  This option makes sure that the System Manager firmware is
+	  built prior to U-Boot for it to be picked up by Binman.
+
 config BR2_TARGET_UBOOT_NEEDS_ROCKCHIP_RKBIN
 	bool "U-Boot needs rockchip-rkbin"
 	depends on BR2_PACKAGE_ROCKCHIP_RKBIN
diff --git a/boot/uboot/uboot.mk b/boot/uboot/uboot.mk
index ba6f608751..b823fa47f7 100644
--- a/boot/uboot/uboot.mk
+++ b/boot/uboot/uboot.mk
@@ -248,6 +248,10 @@ endef
 UBOOT_PRE_BUILD_HOOKS += UBOOT_COPY_IMX_FW_FILES
 endif
 
+ifeq ($(BR2_TARGET_UBOOT_NEEDS_IMX_SM),y)
+UBOOT_DEPENDENCIES += imx-sm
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
