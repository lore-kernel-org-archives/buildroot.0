Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44E28606A31A
	for <buildroot@archiver.kernel.org>; Fri, 11 Dec 2026 13:40:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=NePuE4oi
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1665340BF4;
	Fri, 11 Dec 2026 13:40:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lKVqxyk7SHSH; Fri, 11 Dec 2026 13:40:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 18D9D40BB9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796996401;
	b=lb0H1uS9vQwqV26t3scZ6ILE69UpEtsdZzS8auLLi4Py49ykzdw6yxF8iKNh64xIhRSa
	 ft0h/Op4Kr+rEdhllUPJeMVQZ+RYi6cnPkjTv5TzjcwrWUBWQh9SHo8e5mxOTIBuX5Rbn
	 jTSmLdzwiaCRxRt0bhhua8c9tX9p9W4aEVz7EdzaqrPGy9PYCp9YUKJoI141pFM60dEzL
	 edSy/aaQyxuSIt3R/KFsN6yshUq9meCto/BWZyw5DEdeaYFfEPyx1PXCmSe5vgDO8c0+0
	 RLhlKeLIOhNLU8UQGn5/qLdg7tnBdPfIheD9XePA/MTFvESiCvqYyJtv3ix4u0GaBPQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796996401;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:To:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=UnmcDEWdiFF6s6BXYTAIKtukyBbAeP5A7xeVyYnyazQ=;
	b=BwYR/bUUBwN9kKpSUvBsUJ9nTqXa+IwLXmhnlk4G8NdR2Lha2b7C8JuwOCGM6+KTM/mF
	 duL3CUuaqJX+b7b+z+x/HJpqavcRS41TnOb0m778FOykjY2hQWPpvE6sjxXpF88lZLgBZ
	 hFvdBfK7uXZiUL6FMXVJai0teh8Makyd68DeZx8Se7xRaPWT/CVp7YggKsjs4pErYYACa
	 zQwvKEI+uvqWDktJgWTohX9Cjc4uvkX77yIoeqtwz8zSvT1N2rXg4yJz2bqbOkNmv8dlq
	 KLSIxSzSABuNjOFGUVpouQH5DqlnbAHebbafglB7sE+fMT498VUlt3AUIITIAhWq6BA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796996401;
	bh=UnmcDEWdiFF6s6BXYTAIKtukyBbAeP5A7xeVyYnyazQ=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=NePuE4oirnvzR/OZgK9fVqwV2/0qFe0IXc2NKUEkryORg/t4DPNMOSAN7jmi45NwN
	 6gcRHElzwi1YPqxa66JM5Qt3p7sJ0k1KaErRX3y9ImNyuhRhuTjCsIL83nmvBf5ePV
	 WWCSfdT4R6sB1u1su/n5XpIUZHRqceWwSubRGeWQGsy0fa7LL2XNMuSMiZd8BAVJeJ
	 byagH8BUlK+3jrh+rfZL7FOau2bAga3v+WAz+u6XkVDG8GGdCsIHnx4d0o6/qY0oCR
	 BKt8iahpRLyIpGN6yL6Tpr2ku0KydEacOKhyMZ+9QDAAhyL9cxNS7GoKS9LByE2Ty3
	 FUxJN3ZgcYlpQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 18D9D40BB9;
	Fri, 11 Dec 2026 13:40:01 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id A244436A
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 13:39:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 940FD810B9
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 13:39:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sIMk2IszzR2D for <buildroot@buildroot.org>;
 Fri, 11 Dec 2026 13:39:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org ECE8180D77
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=mwalle@kernel.org; receiver=<UNKNOWN> 
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id ECE8180D77
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 13:39:57 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E5D8940480;
 Fri, 11 Dec 2026 13:39:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D1531F00A04;
 Fri, 11 Dec 2026 13:39:55 +0000 (UTC)
To: buildroot@buildroot.org
Date: Fri, 11 Dec 2026 14:39:28 +0100
Message-ID: <20261211133936.3760767-6-mwalle@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261211133936.3760767-1-mwalle@kernel.org>
References: <20261211133936.3760767-1-mwalle@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v1 5/9] package/freescale-imx/firmware-imx:
 install raw i.MX95 DDR firmware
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

Mainline u-boot builds the complete flash.bin with binman instead of a
self-invented script. For this to work, we have to copy all needed
binaries to BINARIES_DIR. Do that.

Signed-off-by: Michael Walle <mwalle@kernel.org>
---
 package/freescale-imx/firmware-imx/firmware-imx.mk | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/package/freescale-imx/firmware-imx/firmware-imx.mk b/package/freescale-imx/firmware-imx/firmware-imx.mk
index 4d945f1358..2757792fa5 100644
--- a/package/freescale-imx/firmware-imx/firmware-imx.mk
+++ b/package/freescale-imx/firmware-imx/firmware-imx.mk
@@ -100,6 +100,15 @@ define FIRMWARE_IMX_INSTALL_IMAGE_DDR_FW
 
 	rm -f $(BINARIES_DIR)/fw-header.bin
 	rm -f $(BINARIES_DIR)/fw-header-qb.bin
+
+	# U-Boot supports creation of the combined flash.bin image
+	# (using binman), which needs the raw DDR firmware files. To
+	# make sure that U-Boot can access them copy them to the
+	# binary dir.
+	$(foreach f,imem dmem imem_qb dmem_qb,
+		cp $(FIRMWARE_IMX_DDRFW_DIR)/$(FIRMWARE_IMX_IMX95_DDR_TYPE)_$(f)_v$(FIRMWARE_IMX_DDR_VERSION).bin \
+			$(BINARIES_DIR)/
+	)
 endef
 
 endif
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
