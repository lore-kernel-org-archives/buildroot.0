Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D8A5606A325
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 09:59:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Ya8IKFZk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Ytr7D+6X
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 141FF606AE;
	Mon, 30 Nov 2026 09:59:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rcIJzYtHcCwV; Mon, 30 Nov 2026 09:59:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3632E606EC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796032760;
	b=Z3aCjl6HMQdTiC0ZMRpZfE6z50GWv1NcjgVkRT/R1t9xXT53pAk6P9f0TVbgQ/pQU25M
	 uKwUEwGTSmpbSYwVEgRI320QmPahf8s8K9tXsghMruzmytxEJSXfysB/v3u3oiZ2NYe8o
	 cNS6pIG293KmZw69a/kTaK2iy2W/2FnsT9fV2uDgoN/uQPkwAB0+AXzltRO2AB6EmCM6u
	 9MOGL705SYQsr/rDQ356yKlomavVeQq48VpyV91jszk+nPD9MsZKrhkF6+dAjXLYJ6OJ6
	 dwybqQUtYwcrbIuEgUTQ/i7LmXsuBm4L/lcE6ZXtuWYiMExrbIL7DB9FVC7boJz6KkA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796032760;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=edcXqYlvoUxzkRBSZnvoOcUhdOCBmwClQ2JXfNz67VE=;
	b=r1PAG8bP2SLSYv4xi2kDjT4H0Vl/01HZXyNkHTd9zVRlSiN+w1w+rxcYb3k+umr/ZJVY
	 sFp8CkGyaUfD/bPO+lZwDMrO2oulLKj/qM+4FycrwqoEr7088jdrv/EtvPcFtAMbwMEGT
	 1/nCXPDefnCvAmFBkBmN4unHVN2dOKM8Brn+evpvy1CQMSo4sFbalRL9YAOdYwWjK6dWS
	 yxTpNWOPcTlPByqeM3Ny0AhdXOhtscNrjIu1sftnIDNSpsACH22HEK0+gsS5QaKj4Xy52
	 3lyH8n2WtmRKig49JO+IRMPT8hdJHlUsubMu82vpi7++mubn2/mwmyKOPxq8OyQ9/fQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796032760;
	bh=edcXqYlvoUxzkRBSZnvoOcUhdOCBmwClQ2JXfNz67VE=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Ya8IKFZkMgCnywimnrQsfu40ZM9qRA6qf+OrIMas693yKvzXI2leRLutGHrs1/tm6
	 ehHcJ3QHlmmpDOJ6boCYWfzSIPOidf9hz9zsPk4uYW/g+ii/AvyRpTqEiz0Yo5lWLp
	 rSJ0Rd/HDEPa3IWLN6ps3QgFYMD7nFHI2gFibnHhZb55Ir+hb3tQlrz8UO4t65OHDA
	 pye70qTUAQhZon1aPZWoUffDIpA5aZ5VD+kivN/wYDZyYAv1ejmFku16BNgojWeaTt
	 qoIagLcCwG2CzmPi8nyoxnimyeWPAxFxfrjanpLkO7wmlJpVFDXf5ZW3rLxQGDv696
	 jmS0vHCfsi+4g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3632E606EC;
	Mon, 30 Nov 2026 09:59:20 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9BD1049D
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 6279840064
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vLgjnM0TTGiL for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 09:59:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 80F3140122
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=Ytr7D+6X
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 80F3140122
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:02 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id XyA0x1emC7fl5XyA2xu4y9; Mon, 30 Nov 2026 10:59:02 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796032742; bh=hOnqVyQQXHZbPknZoweFJmCIiNyKkqfIAkY/IYsmhA8=;
 h=From:To:Subject:Date:MIME-Version;
 b=Ytr7D+6X35Oi+wWdh4aRnTBmwmWOTWvCpAmDhwP2JkAB3FhrEeC4j95BGt2A08t6X
 ICdva3k9ktlCkMSZYPQywB8ISOZxNkzinsM1ejVX19kOfaAgHrP3Xh80OBL5kBnoVt
 6oU3+3Ayz8P3Ziw7//LUpxuCE+x1w7GweBf7IDdIps7eFr0B2l+bxe6oCuM2/jhJQI
 zqw8R4wM/DNA+egxiN3rhtde0SPZiDFegYwo6qT6zmgdiv6MYA/bC58SWtAFb9EI7/
 b9ymZtdEEcEFn5OI5ed8GzWVw6ObotvKo/NwCag46jGi6cMYVOUqyb6sDUddWFzn8U
 50e2+hNR0wpQA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Mon, 30 Nov 2026 10:58:45 +0100
Message-ID: <20261130095900.2656857-12-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
References: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfLNvIv15j74rsMQQzydid0srqqXQgHi1c6BUCGfVSiu4nyyBUpV/qVOb1aH7TXp19NoWc1ZRSEe7vTacupLuVr4KBc6ByNk/JTWvxE96FlfsjHO9hgsf
 uMz2Tw9vrKKzdOB+j4PRMS1nV/uGBay/2vxxhvKYY3zJw+Ae02PusYllNhmIoETgPoxqEfN6pG8mgaRvpnOz2T4z3/G1RGBvCnTuxhlfehI8LdI7W0So5JmT
 BSX1veWQ2tERf13Bl0WoY1FmsuReSE26ft3rvqUq9EUCzfz5O072bGBATQQ677VY
Subject: [Buildroot] [PATCH 31/46] board/pine64/rockpro64-ebbr: fix
 genimage.cfg coding style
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fix the check-package warnings:

 - use lower-case GUIDs for partition-type-uuid

The generated image is not modified.

Drop the corresponding entry from .checkpackageignore.

Assisted-by: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 .checkpackageignore                      | 1 -
 board/pine64/rockpro64-ebbr/genimage.cfg | 4 ++--
 2 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/.checkpackageignore b/.checkpackageignore
index 3015418ee2..d023c82c92 100644
--- a/.checkpackageignore
+++ b/.checkpackageignore
@@ -38,7 +38,6 @@ board/orangepi/orangepi-zero/patches/linux/0001-ARM-dts-orange-pi-zero-interrupt
 board/orangepi/orangepi-zero/patches/linux/0002-ARM-dts-orange-pi-zero-enable-spi-nor.patch lib_patch.Upstream
 board/orangepi/orangepi-zero/patches/linux/0003-ARM-dts-orange-pi-zero-enable-spidev.patch lib_patch.Upstream
 board/orangepi/orangepi-zero/patches/linux/0004-ARM-dts-orange-pi-zero-enable-uart.patch lib_patch.Upstream
-board/pine64/rockpro64-ebbr/genimage.cfg lib_genimage.PartitionTypeUuidCase
 board/pine64/rockpro64/genimage.cfg lib_genimage.GptPartitionTypeUuid lib_genimage.PartitionTypeUuidShortcut
 board/pine64/star64/genimage.cfg lib_genimage.GptPartitionTypeUuid lib_genimage.Indent lib_genimage.PartitionTypeUuidCase
 board/qemu/aarch64-ebbr/genimage.cfg lib_genimage.PartitionTypeUuidShortcut
diff --git a/board/pine64/rockpro64-ebbr/genimage.cfg b/board/pine64/rockpro64-ebbr/genimage.cfg
index be1aadbaf8..637eb5337a 100644
--- a/board/pine64/rockpro64-ebbr/genimage.cfg
+++ b/board/pine64/rockpro64-ebbr/genimage.cfg
@@ -19,13 +19,13 @@ image disk.img {
 
 	partition loader1 {
 		image = "idbloader.img"
-		partition-type-uuid = 8DA63339-0007-60C0-C436-083AC8230908
+		partition-type-uuid = 8da63339-0007-60c0-c436-083ac8230908
 		offset = 32K
 	}
 
 	partition loader2 {
 		image = "u-boot.itb"
-		partition-type-uuid = 8DA63339-0007-60C0-C436-083AC8230908
+		partition-type-uuid = 8da63339-0007-60c0-c436-083ac8230908
 		offset = 8M
 	}
 
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
