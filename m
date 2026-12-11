Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FF85606A330
	for <buildroot@archiver.kernel.org>; Fri, 11 Dec 2026 13:39:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=XlN4Hwxz
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5032F60623;
	Fri, 11 Dec 2026 13:39:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id S8acbgzcDlVE; Fri, 11 Dec 2026 13:39:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5B98160A9F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796996398;
	b=cIXG4xLvrVacdMdw2UzTMYRJkU14gA34iD08onhAmi9sy2Y5ZTYHYmyGWJeY+FG0CnAc
	 ZqkIkgArpzrhhZFJIqfHPBNksOT1iV+7OcDIZAZyfdE/wEe0fkJR6NXd7JaVanlUKNfYm
	 ZHnIgNsfn0HkbsDLwd2P2q0gRuavx1y7H9Op/HDGZcqGK6SamArQmCV6FYJtiF6WHWc3C
	 SqErT7/oghHoHXBm9/pgRMhBmkzvU0V/wtnbb5xZpieqDm3hgxRRIVtjNna02oGQS5+jL
	 yXXQZWioNJzREZ8PPf765eQhBiRh5Bc2/AMG5of/UxJPbCKyB2WMdz5AlN2P5PeYyyA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796996398;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:To:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=6azhKNmxvxBAt9y9I/q9GIwC45Bhow4pSyHdJeExIIw=;
	b=jaNmOVVh/0uwS6g/zeJWbRfKQuGU8Y1em8Fxd7gps2BRKqle+RSiXBQVFeSoEHFWIAEz
	 8xn1qZtVsN/8vp0osf+x3bKmxF4KIapw9yK7MYTzXo0t0SvENgMzaD5Sh4JkW3sYFrVfU
	 RjGtDgeyw0RPcgP0AtcHqm36t8FALm+9GPi/32CYJjwsmzE2seLUcs8VounbJfPoUDXO4
	 RgZAGvMWy3nIcbkDFrdkqd5UgS/hOROultJ0TZWQdCk3yMvTrxCSa0oqu5vUQy8j34t2f
	 LDcp0CfghOQSAOICz+oFSjJGU9lmhdX6UT2/YIkj8YscNjoK7/e60/k9vwNSQSoz92A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796996398;
	bh=6azhKNmxvxBAt9y9I/q9GIwC45Bhow4pSyHdJeExIIw=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=XlN4HwxzYYAiCfoLVTFeoO/3JW0CUp7G/96d+diDWbwRqFfZWqlGUlJb9PZp5NdJs
	 RgTmtKZGOIRw+y9e/M8dNQuow1FkBIAgd7dkbhfOGm/+bRkC8mTR47qndsb5+c2zfu
	 6JYpd5HoIH5F9ydWSkAf3cqJyYT49v3nSGRUwICoZvg+mhVqoVbYbAMjeH/73L3bbG
	 zny/zCHwMTiOja1LJQ0fUsQINSFTSL5AcYWqQ7M8j0J7n16dJuXC5tdyE9jKH1mZ/V
	 zQlhxuKB1BFb00Nc7Oo152JtnMW1++ZnWo5dwtr8HAaj/x/aEy1G3bu3riubVrct1v
	 MV408Glv3gJ7w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5B98160A9F;
	Fri, 11 Dec 2026 13:39:58 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id E41EE36A
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 13:39:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CA701810B9
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 13:39:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rzFXKLAkewUz for <buildroot@buildroot.org>;
 Fri, 11 Dec 2026 13:39:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7D40180D77
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=mwalle@kernel.org;
 receiver=<UNKNOWN> 
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7D40180D77
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 13:39:54 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 6C06B62635;
 Fri, 11 Dec 2026 13:39:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD1CE1F0093B;
 Fri, 11 Dec 2026 13:39:51 +0000 (UTC)
To: buildroot@buildroot.org
Date: Fri, 11 Dec 2026 14:39:26 +0100
Message-ID: <20261211133936.3760767-4-mwalle@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211133936.3760767-1-mwalle@kernel.org>
References: <20261211133936.3760767-1-mwalle@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v1 3/9] package/freescale-imx/firmware-imx: make
 i.MX95 DDR FW version configurable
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
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The i.MX95 DDR firmware files contain several different versions for the
memory initialization. Instead of hardcoding them in the recipe, make
the version configurable.

There is already a BR2_PACKAGE_FIRMWARE_IMX_DDR_VERSION, but it is
unused for the i.MX95. Use it and reword the description to make it more
generic.

Signed-off-by: Michael Walle <mwalle@kernel.org>
---
 package/freescale-imx/firmware-imx/Config.in  |  8 ++++++-
 .../firmware-imx/firmware-imx.mk              | 23 ++++++++++++-------
 2 files changed, 22 insertions(+), 9 deletions(-)

diff --git a/package/freescale-imx/firmware-imx/Config.in b/package/freescale-imx/firmware-imx/Config.in
index 3e0f0b9f5d..cebbad4b98 100644
--- a/package/freescale-imx/firmware-imx/Config.in
+++ b/package/freescale-imx/firmware-imx/Config.in
@@ -107,15 +107,21 @@ endif # !BR2_PACKAGE_FIRMWARE_IMX_NEEDS_DDR_FW_IMX95
 endchoice # DDR training FW
 
 config BR2_PACKAGE_FIRMWARE_IMX_DDR_VERSION
-	string "DDR3/DDR4/LPDDR4 firmware version"
+	string "DDR firmware version"
 	# Needed for backward compatibility, the package used to
 	# unconditionally use HW version 201810 when DDR3/DDR4 was
 	# selected
 	default "201810" if BR2_PACKAGE_FIRMWARE_IMX_DDR3 || BR2_PACKAGE_FIRMWARE_IMX_DDR4
+	# Needed for backward compatibility, the package used to
+	# unconditionally use HW version 202409 on i.MX95
+	default "202409" if BR2_PACKAGE_FIRMWARE_IMX_NEEDS_DDR_FW_IMX95
 	help
 	  Use a specific version of the imx ddr binaries. Leaving this
 	  field empty will select the default version.
 
+	  On i.MX95, a version is mandatory (e.g. "202409" for
+	  lpddr4x_imem_v202409.bin).
+
 endif # BR2_PACKAGE_FIRMWARE_IMX_NEEDS_DDR_FW
 
 if BR2_PACKAGE_FIRMWARE_IMX_NEEDS_DDR_FW || BR2_PACKAGE_FIRMWARE_IMX_NEEDS_DDR_FW_IMX9
diff --git a/package/freescale-imx/firmware-imx/firmware-imx.mk b/package/freescale-imx/firmware-imx/firmware-imx.mk
index 2883928cc8..bce1aa5547 100644
--- a/package/freescale-imx/firmware-imx/firmware-imx.mk
+++ b/package/freescale-imx/firmware-imx/firmware-imx.mk
@@ -52,6 +52,13 @@ ifeq ($(BR2_PACKAGE_FIRMWARE_IMX_NEEDS_DDR_FW_IMX95),y)
 FIRMWARE_IMX_DEPENDENCIES += host-vim
 FIRMWARE_IMX_DDRFW_DIR = $(@D)/firmware/ddr/synopsys
 
+# There are no default DDR firmware files in the i.MX95 firmware tarball.
+ifeq ($(BR_BUILDING),y)
+ifeq ($(FIRMWARE_IMX_DDR_VERSION),)
+$(error No i.MX95 DDR firmware version specified, check your BR2_PACKAGE_FIRMWARE_IMX_DDR_VERSION setting)
+endif
+endif
+
 # The i.MX95 DDR firmware handling is different from other i.MX.
 # The commands are coming from:
 # https://github.com/nxp-imx/imx-mkimage/blob/lf-6.12.49-2.2.0/iMX95/soc.mak#L235-L245
@@ -69,21 +76,21 @@ endef
 
 define FIRMWARE_IMX_INSTALL_IMAGE_DDR_FW
 	$(call FIRMWARE_IMX_GENERATE_DDR_HDR, \
-		lpddr4x_imem_v202409,
-		lpddr4x_dmem_v202409,
+		lpddr4x_imem_v$(FIRMWARE_IMX_DDR_VERSION),
+		lpddr4x_dmem_v$(FIRMWARE_IMX_DDR_VERSION),
 		fw-header)
 
 	$(call FIRMWARE_IMX_GENERATE_DDR_HDR, \
-		lpddr4x_imem_qb_v202409,
-		lpddr4x_dmem_qb_v202409,
+		lpddr4x_imem_qb_v$(FIRMWARE_IMX_DDR_VERSION),
+		lpddr4x_dmem_qb_v$(FIRMWARE_IMX_DDR_VERSION),
 		fw-header-qb)
 
 	cat $(BINARIES_DIR)/fw-header.bin \
-	$(FIRMWARE_IMX_DDRFW_DIR)/lpddr4x_imem_v202409.bin \
-	$(FIRMWARE_IMX_DDRFW_DIR)/lpddr4x_dmem_v202409.bin \
+	$(FIRMWARE_IMX_DDRFW_DIR)/lpddr4x_imem_v$(FIRMWARE_IMX_DDR_VERSION).bin \
+	$(FIRMWARE_IMX_DDRFW_DIR)/lpddr4x_dmem_v$(FIRMWARE_IMX_DDR_VERSION).bin \
 	$(BINARIES_DIR)/fw-header-qb.bin \
-	$(FIRMWARE_IMX_DDRFW_DIR)/lpddr4x_imem_qb_v202409.bin \
-	$(FIRMWARE_IMX_DDRFW_DIR)/lpddr4x_dmem_qb_v202409.bin > $(BINARIES_DIR)/ddr_fw.bin
+	$(FIRMWARE_IMX_DDRFW_DIR)/lpddr4x_imem_qb_v$(FIRMWARE_IMX_DDR_VERSION).bin \
+	$(FIRMWARE_IMX_DDRFW_DIR)/lpddr4x_dmem_qb_v$(FIRMWARE_IMX_DDR_VERSION).bin > $(BINARIES_DIR)/ddr_fw.bin
 
 	rm -f $(BINARIES_DIR)/fw-header.bin
 	rm -f $(BINARIES_DIR)/fw-header-qb.bin
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
