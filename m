Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF5A4606A31D
	for <buildroot@archiver.kernel.org>; Fri, 11 Dec 2026 13:40:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=dv/Bk6hH
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A9D8D40B44;
	Fri, 11 Dec 2026 13:40:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4e0RH1_T5yCS; Fri, 11 Dec 2026 13:39:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9702640BB9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796996399;
	b=bupo9vfh0iKRQDYe8BA7+PGUKgyCc8wpKpDkLMC03JY+9gZU8mWQgrNkrlKJTwZqHOXh
	 8q/dIX8m90y+wyLo+L6tiu1awTs6yWpJiBAH8/PQjeUYCxpwgvvUWYy97Q79TT8G22uOP
	 dzyr4ZcUshblgrnLggZcsOkWUdEQ1hFBTUSSzj++fhyfAZlvz/wDSslsAhlkpcKTQwwco
	 zedM0ipkii1luyvGf9xcv81GT1qS68BgbeWY+goUzbGzZ6hromdKiDGrj7kiaIF+itPxx
	 sRCDUrCv+ZJdHD1dmaI8sXeWiQvX5Mi4HL0wn+y38IhIARbepP4hfM4blfCiZBLwspA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796996399;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:To:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=90SAMdDn9geWpOdSH1OzHmyGQbNLpKHm/mbnbOkzdjk=;
	b=lSR/Lcu7ABmjJ6N7/vj38WgLAIrKxeOuVFnJt4cLUuLTt6edZw0yxCRTCS2c5tlh7AY3
	 ryhM72trhwgx8nxHTRlNZ8dRJf4AAFlGDdqgYcGSdTK2spx4sQeOYPeUL+1WFrsHtstsb
	 I/GeuajEMXo39KOLjvgAQkWJFW8tqieBZTUECEEdwGDJxi297P5QPOjtsHMwy0EpJVmJt
	 Xv2RrlyVeXmIZnborHdTmX+draik5tFsq0yUBbtCH6E5TxweRvlNWz/JPFoh1ziEelueJ
	 f+BdpYaSgCSGpQwyWy+MUyhb7jLHlbCQqYTnqzmbIYeLUJ8sqIzQAdGW1GvZEDKhAOw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796996399;
	bh=90SAMdDn9geWpOdSH1OzHmyGQbNLpKHm/mbnbOkzdjk=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=dv/Bk6hHFouh98sDIx0JHG0BOm5gSlqtVOm1iRSpUSWU412VfD1ZzJQZWX5ppFxOg
	 IDBMyr71atxfNdKLM5/5tq59u/mf5ADyRACNFqU2McSy9cJR58s/g20uSkGiiISk1V
	 FdTpfGEd1MkIHd/O6NbORgnyP696xXSVGKT4L1+sWUoa9CY7U+EWZoTqFDFgNIpWUf
	 +NGT4jXTtYAoZQJNA4IuDGrPls/msK2v8pmyX3BlQEUdMs0xjM10724dMEypwF9AiR
	 B7yMEhTyCj5mJpMqFhN8AkJ5xSjjl3YI3wJIOVp3B17ulZfChAlt8/MakzrutV9L5y
	 pgJoC5TQ2sVBA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9702640BB9;
	Fri, 11 Dec 2026 13:39:59 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 86674325
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 13:39:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6C8B380D77
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 13:39:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uWDpV1XgyLM3 for <buildroot@buildroot.org>;
 Fri, 11 Dec 2026 13:39:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BBCD1810BA
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=mwalle@kernel.org; receiver=<UNKNOWN> 
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id BBCD1810BA
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 13:39:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 194EA4161D;
 Fri, 11 Dec 2026 13:39:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 900551F0092B;
 Fri, 11 Dec 2026 13:39:53 +0000 (UTC)
To: buildroot@buildroot.org
Date: Fri, 11 Dec 2026 14:39:27 +0100
Message-ID: <20261211133936.3760767-5-mwalle@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211133936.3760767-1-mwalle@kernel.org>
References: <20261211133936.3760767-1-mwalle@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v1 4/9] package/freescale-imx/firmware-imx: add
 i.MX95 LPDDR5 support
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

So far, only LPDDR4X DDR memories were supported in buildroot for the
i.MX95 SoC. The 19x19 EVK has LPDDR5 though. Add support for it.

Signed-off-by: Michael Walle <mwalle@kernel.org>
---
 package/freescale-imx/firmware-imx/Config.in  |  6 +++++
 .../firmware-imx/firmware-imx.mk              | 22 ++++++++++++-------
 2 files changed, 20 insertions(+), 8 deletions(-)

diff --git a/package/freescale-imx/firmware-imx/Config.in b/package/freescale-imx/firmware-imx/Config.in
index cebbad4b98..68504481da 100644
--- a/package/freescale-imx/firmware-imx/Config.in
+++ b/package/freescale-imx/firmware-imx/Config.in
@@ -84,6 +84,12 @@ config BR2_PACKAGE_FIRMWARE_IMX_LPDDR4X
 	help
 	  Use LPDDR4x binaries.
 
+config BR2_PACKAGE_FIRMWARE_IMX_LPDDR5
+	bool "lpddr5"
+	depends on BR2_PACKAGE_FIRMWARE_IMX_NEEDS_DDR_FW_IMX95
+	help
+	  Use LPDDR5 binaries.
+
 if !BR2_PACKAGE_FIRMWARE_IMX_NEEDS_DDR_FW_IMX95
 config BR2_PACKAGE_FIRMWARE_IMX_LPDDR4
 	bool "lpddr4"
diff --git a/package/freescale-imx/firmware-imx/firmware-imx.mk b/package/freescale-imx/firmware-imx/firmware-imx.mk
index bce1aa5547..4d945f1358 100644
--- a/package/freescale-imx/firmware-imx/firmware-imx.mk
+++ b/package/freescale-imx/firmware-imx/firmware-imx.mk
@@ -52,6 +52,12 @@ ifeq ($(BR2_PACKAGE_FIRMWARE_IMX_NEEDS_DDR_FW_IMX95),y)
 FIRMWARE_IMX_DEPENDENCIES += host-vim
 FIRMWARE_IMX_DDRFW_DIR = $(@D)/firmware/ddr/synopsys
 
+ifeq ($(BR2_PACKAGE_FIRMWARE_IMX_LPDDR5),y)
+FIRMWARE_IMX_IMX95_DDR_TYPE = lpddr5
+else
+FIRMWARE_IMX_IMX95_DDR_TYPE = lpddr4x
+endif
+
 # There are no default DDR firmware files in the i.MX95 firmware tarball.
 ifeq ($(BR_BUILDING),y)
 ifeq ($(FIRMWARE_IMX_DDR_VERSION),)
@@ -76,21 +82,21 @@ endef
 
 define FIRMWARE_IMX_INSTALL_IMAGE_DDR_FW
 	$(call FIRMWARE_IMX_GENERATE_DDR_HDR, \
-		lpddr4x_imem_v$(FIRMWARE_IMX_DDR_VERSION),
-		lpddr4x_dmem_v$(FIRMWARE_IMX_DDR_VERSION),
+		$(FIRMWARE_IMX_IMX95_DDR_TYPE)_imem_v$(FIRMWARE_IMX_DDR_VERSION),
+		$(FIRMWARE_IMX_IMX95_DDR_TYPE)_dmem_v$(FIRMWARE_IMX_DDR_VERSION),
 		fw-header)
 
 	$(call FIRMWARE_IMX_GENERATE_DDR_HDR, \
-		lpddr4x_imem_qb_v$(FIRMWARE_IMX_DDR_VERSION),
-		lpddr4x_dmem_qb_v$(FIRMWARE_IMX_DDR_VERSION),
+		$(FIRMWARE_IMX_IMX95_DDR_TYPE)_imem_qb_v$(FIRMWARE_IMX_DDR_VERSION),
+		$(FIRMWARE_IMX_IMX95_DDR_TYPE)_dmem_qb_v$(FIRMWARE_IMX_DDR_VERSION),
 		fw-header-qb)
 
 	cat $(BINARIES_DIR)/fw-header.bin \
-	$(FIRMWARE_IMX_DDRFW_DIR)/lpddr4x_imem_v$(FIRMWARE_IMX_DDR_VERSION).bin \
-	$(FIRMWARE_IMX_DDRFW_DIR)/lpddr4x_dmem_v$(FIRMWARE_IMX_DDR_VERSION).bin \
+	$(FIRMWARE_IMX_DDRFW_DIR)/$(FIRMWARE_IMX_IMX95_DDR_TYPE)_imem_v$(FIRMWARE_IMX_DDR_VERSION).bin \
+	$(FIRMWARE_IMX_DDRFW_DIR)/$(FIRMWARE_IMX_IMX95_DDR_TYPE)_dmem_v$(FIRMWARE_IMX_DDR_VERSION).bin \
 	$(BINARIES_DIR)/fw-header-qb.bin \
-	$(FIRMWARE_IMX_DDRFW_DIR)/lpddr4x_imem_qb_v$(FIRMWARE_IMX_DDR_VERSION).bin \
-	$(FIRMWARE_IMX_DDRFW_DIR)/lpddr4x_dmem_qb_v$(FIRMWARE_IMX_DDR_VERSION).bin > $(BINARIES_DIR)/ddr_fw.bin
+	$(FIRMWARE_IMX_DDRFW_DIR)/$(FIRMWARE_IMX_IMX95_DDR_TYPE)_imem_qb_v$(FIRMWARE_IMX_DDR_VERSION).bin \
+	$(FIRMWARE_IMX_DDRFW_DIR)/$(FIRMWARE_IMX_IMX95_DDR_TYPE)_dmem_qb_v$(FIRMWARE_IMX_DDR_VERSION).bin > $(BINARIES_DIR)/ddr_fw.bin
 
 	rm -f $(BINARIES_DIR)/fw-header.bin
 	rm -f $(BINARIES_DIR)/fw-header-qb.bin
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
