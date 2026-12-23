Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D338606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 14:52:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Pj4PvdSF;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=V9viZJLe
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 19CF140B48;
	Wed, 23 Dec 2026 14:52:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3KC-7qM20SqC; Wed, 23 Dec 2026 14:52:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AB68640B3C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798037532;
	b=JZ6fFhBAFdtid7olpya9mChTOltiu5Kr/mNwEas0LxoBXEi1mU2+/tx6lQUZ17nhfZyw
	 TgA0vs/VNCeV9f+PsXGJ3y1O5f4ImAgVObwDsaXBoR5+ASByUKYhsy1oqWvoJfnq+Z3pN
	 ITJMdRXuJrGFArwTd4ZxeHCEj7U3MksvbSUUaSzP/zbyKSe4eUuxZnJKswJdmW9DiVtMs
	 idmMLw8dZRnBcHb6QtbbinvQJmQpGgjzdJMbmzXF8WqQ0ZXqAxX7LE0fts8fl9aFIY6ix
	 algnnrU6kCxqIEIeYrueBVcZDAt81xr7qVPlWA4U8pnQSFZaX1h/uy7QJ1G833/Fveg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798037532;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=Cqk+CPfwv4CcKvhxKpaDA3k/Eu04BtH908L/fxERqOY=;
	b=jdz2d5Y+ALEzE/aKniro99uJ81iTjy2Iw2PbdOh5Ms1DuweXdC9WsVOTRQqsVHrxrtXf
	 kXW2nbBhf22DvzHGZXXHGGKc+r3MU7bpilRLUa08PMweFCGOcIeDOTwA8sYLc/SCxvWIn
	 HhdmyGXNkaqvS2AiSNPU6JyZ10jIWZ7rV3zI4m6OpMfV//0k12/7qGyWbpfSlvCNFwXE0
	 f5aMe/Xh4WtzBVz5WVRlTQ4A0z9rFO+243zF+WuB69r6gqNzYzxyqUX7Zs5hoGTuMGm+e
	 1L+0CPdN5CmsAIZDN0RlS7Q/1K+ziC7CyX+Ul1YnwZKNczxssgIIRlqWruetPf6HGiA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798037532;
	bh=Cqk+CPfwv4CcKvhxKpaDA3k/Eu04BtH908L/fxERqOY=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Pj4PvdSF5ZFRIUTf8aMVZWphNDRViwXxWp2BRfDD+Ic6Q46TVCn51vLO8YJYXRCQB
	 FSBrOh1jDhsrFn3rFm2+SyIF+3joopoRl/Wk4WF4m4KhJ7DzH9n1Dw8l+YLcBETlG0
	 jGQpE9/9He+YG4tvnlZ4KzS9qeCNfUnH0YhihAbp6DBgfcrfgOwUSCklR+Wxzw+6UV
	 NK85AIdlsf42YWHHzUtycRKSsNyDAwPk6qV8GXiJL3kqlFxvh+SVT0pLvtJlROjgVV
	 XIgY6w4bsBaJoM12DwFKXjIp+eXwKJEKzz161KvdNzoBsF//gZ0jDQxRpt0xZjHQI/
	 Fwi52LN/TLMPQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AB68640B3C;
	Wed, 23 Dec 2026 14:52:12 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 6A9E22A8
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:52:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 592D960B43
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:52:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YFsuuobNaaws for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 14:52:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 34C7D60B3B
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::432"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::432; helo=mail-wr1-x432.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=V9viZJLe
Received: from mail-wr1-x432.google.com (mail-wr1-x432.google.com
 [IPv6:2a00:1450:4864:20::432])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 34C7D60B3B
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:52:09 +0000 (UTC)
Received: by mail-wr1-x432.google.com with SMTP id
 ffacd0b85a97d-4ef78b685b8so1523685f8f.3
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 06:52:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798037528; x=1798642328;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vYwF9guLhWO1fJFwUU/zQsrakMbd4hBRg/jyuN/nfKc=;
 b=V9viZJLeaap5ejrucxpHFpfinv/VkJmsTRzanDOsJE6kBNFvhCIS64g237/gaqcVlU
 5djExr0QKF6yY3EA2XNIAxcTjWL2+0M181mpfgVEGDrSwuP5rBOgIh4/iBvSRaVoxNFE
 AucxLshwISzoX8ATLPzuebNqK8/I0YPNLE02o=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798037528; x=1798642328;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=vYwF9guLhWO1fJFwUU/zQsrakMbd4hBRg/jyuN/nfKc=;
 b=eomfqnc8lbcLolXq0GPPCkZILfnORRZr+9c35pEJNf/4C74RzKUo17q9bcJknTYNLs
 g8I4toOpxtyijD8eAjEckpwWeG4jL521kT8cN8gOxGHbYMjW1TTZBNYw2LwpdDp8buVL
 O6z2+XSQQFlEF6Hru+IFuPDurPDyf2lcFTiQO+3bRcAc8x0U+fhqy2qo6/DYl0uSHtpN
 /y+52SRznf/Qv0PgYxMU9KkohXB0BEvU56QXV/VF1DfC3PV7GnFi0WbcNz5wAaR/9pFq
 Xwk3ugXQqIH8nyn4EuAB2BNT1Vr5nijFbGOPlFy74SXo5Pl+FuIqITBbCQAR6HXlLirz
 w8Eg==
X-Gm-Message-State: AB4q+uESeT5Z1eErsQzN5fKLQsOxIXeffLHjcAxkZLXfxnQsrb6CMw6c
 ad4IUa64FyqXIbzV6cEory6kC9RT0vjMu5d/v0ICXFfzS98VbQcVTCSYjsiJMSVXBYzmxYWRcpd
 rbjrEFdM=
X-Gm-Gg: AZFdTZcZVdRly5mHAx+O6oTS/5vG3hEEsRFWhzKsxw2jvBJVWOI+sBZx3Cx8XxF0Len
 sO8hd01oB2ocqGXsp+ATKGFfeMcAlyWrLBj8AYgX4de4AsO0m2AUbyN0v/CyeInyId+Qz9iX18y
 7Sm9y5ohVyiveu2dtweHZVWB/0tDH2sjE7hKsutkd4c1dJvP3rxPr8nDanCyLBMJbe8shmoUH+M
 fEZoItxlLLG7X+udeyuCk7ckymvy/QkC8nUMH8qpxNsFxdeb4hwhHHxOXuTNBLzZ4hEm1H49T3c
 5b+E1PMzOEIuQUFXQ2xVUh1ewTeUTI0BBLo3lUo9vhQBYcNxqP9qqcSIvx9DVgeMD3435ohuXSo
 rBRk9RZ1tWmuRBS++4pCc67LilZ70vyBEQ8+BX7pPleJBz6lWI15v8P3SI9LNsThJ3ySAMo7XYS
 xT/d7HR+m9D81awTHMvkHeo9SIVo0USvUGZxyO7iWG9qrEW0pw6bHwuw6PMBxu9Oe55GqHn2A+o
 Ogej/MCP4n8ghtTKvqXIeQBZzjMteBjTSEuw6tHzW9QGXN3BZFUAXKZUbszOpjY4OboVLLQIi1N
 vRfJ8jpOTGpDupm+0OyyqDtCfbO445g+T5sSUkHHY86X1/yLEfTwnM4JWQuxWxp2b7GWSASrsGZ
 zUuexFIMi5yIWtkqD2g8MeadDxyLf0ylmNv5dUA477jbDqXjnCjdIx0sb1Bnjo4gbUNYxVechEL
 ehpvD9AARaRjyluVde5VbFvH6FRIEH8ZBPOpWbCSHWTX8TX1mFVw==
X-Received: by 2002:a05:6000:2285:b0:4ef:debc:4031 with SMTP id
 ffacd0b85a97d-4f005f070c8mr10019073f8f.22.1798037527976; 
 Wed, 23 Dec 2026 06:52:07 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-50-119-237.retail.telecomitalia.it. [79.50.119.237])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef56b43259sm29884135f8f.30.2026.12.23.06.52.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 06:52:07 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: Dick Olsson <hi@senzilla.io>, Sergey Matyukevich <geomatsi@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Kory Maincent <kory.maincent@bootlin.com>,
 linux-amarula@amarulasolutions.com,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Wed, 23 Dec 2026 15:51:48 +0100
Message-ID: <20261223145152.30176-2-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223145152.30176-1-dario.binacchi@amarulasolutions.com>
References: <20261223145152.30176-1-dario.binacchi@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v3 1/5] package/uboot-tools: add host mkfwumdata
 support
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

Add an option to build and install the mkfwumdata tool on the host.

mkfwumdata generates the raw image of the FWU (Firmware Update)
metadata, which is needed for the initial installation of the FWU
multi bank update on the board.

The tool is linked against libuuid, hence the dependency on
host-util-linux. To avoid adding this dependency to all the users of
host-uboot-tools, the tool is built only when explicitly selected.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Reviewed-by: Kory Maincent <kory.maincent@bootlin.com>
---
Changes in v3:
- Rebase on current master (conflict with the host fdt_add_pubkey
  install hook).

 package/uboot-tools/Config.in.host | 10 ++++++++++
 package/uboot-tools/uboot-tools.mk |  9 +++++++++
 2 files changed, 19 insertions(+)

diff --git a/package/uboot-tools/Config.in.host b/package/uboot-tools/Config.in.host
index 622070405db7..e7251ca8bd54 100644
--- a/package/uboot-tools/Config.in.host
+++ b/package/uboot-tools/Config.in.host
@@ -39,6 +39,16 @@ config BR2_PACKAGE_HOST_UBOOT_TOOLS_FIT_SIGNATURE_SUPPORT
 
 endif # BR2_PACKAGE_HOST_UBOOT_TOOLS_FIT_SUPPORT
 
+config BR2_PACKAGE_HOST_UBOOT_TOOLS_MKFWUMDATA
+	bool "mkfwumdata"
+	help
+	  Install the mkfwumdata tool on the host system
+
+	  The mkfwumdata tool from Das U-Boot bootloader, which allows
+	  generation of the raw image of the FWU (Firmware Update)
+	  metadata, for initial installation of the FWU multi bank
+	  update on the board.
+
 config BR2_PACKAGE_HOST_UBOOT_TOOLS_ENVIMAGE
 	bool "Environment image"
 	help
diff --git a/package/uboot-tools/uboot-tools.mk b/package/uboot-tools/uboot-tools.mk
index e161ee2131f5..a85cd2d46989 100644
--- a/package/uboot-tools/uboot-tools.mk
+++ b/package/uboot-tools/uboot-tools.mk
@@ -158,6 +158,14 @@ define HOST_UBOOT_TOOLS_INSTALL_FIT_SIGN_TOOLS
 endef
 endif
 
+ifeq ($(BR2_PACKAGE_HOST_UBOOT_TOOLS_MKFWUMDATA),y)
+HOST_UBOOT_TOOLS_MAKE_OPTS += CONFIG_TOOLS_MKFWUMDATA=y
+HOST_UBOOT_TOOLS_DEPENDENCIES += host-util-linux
+define HOST_UBOOT_TOOLS_INSTALL_MKFWUMDATA
+	$(INSTALL) -m 0755 -D $(@D)/tools/mkfwumdata $(HOST_DIR)/bin/mkfwumdata
+endef
+endif
+
 ifeq ($(BR2_PACKAGE_HOST_UBOOT_TOOLS_ENVIMAGE),y)
 
 UBOOT_TOOLS_GENERATE_ENV_FILE = $(call qstrip,$(BR2_PACKAGE_HOST_UBOOT_TOOLS_ENVIMAGE_SOURCE))
@@ -242,6 +250,7 @@ define HOST_UBOOT_TOOLS_INSTALL_CMDS
 	$(INSTALL) -m 0755 -D $(@D)/tools/mkenvimage $(HOST_DIR)/bin/mkenvimage
 	$(INSTALL) -m 0755 -D $(@D)/tools/dumpimage $(HOST_DIR)/bin/dumpimage
 	$(HOST_UBOOT_TOOLS_INSTALL_FIT_SIGN_TOOLS)
+	$(HOST_UBOOT_TOOLS_INSTALL_MKFWUMDATA)
 	$(INSTALL) -m 0755 -D $(@D)/tools/env/fw_printenv $(HOST_DIR)/bin/fw_printenv
 	ln -sf fw_printenv $(HOST_DIR)/bin/fw_setenv
 	$(HOST_UBOOT_TOOLS_INSTALL_ENVIMAGE)
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
