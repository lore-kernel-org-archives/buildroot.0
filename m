Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE17C606A325
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 09:59:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=EkEdQfAF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=A3dyT/D0
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B7C384035C;
	Mon, 30 Nov 2026 09:59:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fK5RJJ_ISwjt; Mon, 30 Nov 2026 09:59:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D436C405E9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796032759;
	b=ZQzP2ixtryVlAm7+AJXCuZXreii7VKemSGF5gwdkKbMosmrokH7rqy3oR3iR6TxMseKg
	 7YhwAr5yN9SLUOwQ0x/n/SROHzWTWdcfa+KbQ9R/MHs8pAS0yMksiVr7adO96Crlb+LZN
	 IkZ3XAXmRJi+y9zCSEM8UTZCngQdA683stB3WAcBrEi8O7asp80m9EUhsD182iJXBOyxk
	 BpwQ+Q0CHmG4HA0R/0yxgYDSRO9QzOGAg6vfJhJEGwZlFWvOVntgldT2OKAwUAB0+ZYN3
	 RQ57DbMAIbdaa6zkmmP6YF35FkCO2HmTRcjoq0mfYjYuqF5/fGK9cS2oxeetY88t8HQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796032759;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=FLee/N/mXIEfxztHxpxVaDaMHkKJPedDkdL+Wx6k/DQ=;
	b=grcmr3vSNFoyJmncTcQnU9wx/L/GT+rjfywGAJezFz06d7Io83jpjLtHNU6jbDxDu/l4
	 sjej9CIQRWnjBxAR2cl0NWnCznluB5AFKkQtZgEdzsPcQIV5aEaF5pNdu5h1x3kWuvjim
	 nwpjGrxfVeAccb8IOTQJL5tA95x9nGuXwlR0Ka3gtpaJOofcSQlZAuG9oDHQGSJG0GJxQ
	 eYv1IILGhS12xuP9xbanmd8pxiXHuay8EYAAHgHN6yz+zgns4FRSeGllaaJLosTStb6u/
	 HHD74pTteBVQ2h1fDXv6BNI6df7JgBS+x+31RGNFT2s1+ra/lKvGOB353Lmdm9XJ6Cg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796032758;
	bh=FLee/N/mXIEfxztHxpxVaDaMHkKJPedDkdL+Wx6k/DQ=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=EkEdQfAFbmlybzPqlxlDdyMBwK+Z2PzuGQ6LSpg2CcAEsh2EqEbBNgsBniHcWhK8P
	 2kKcluvAknmt2h76Na3f1FLPIdIt1l/+SsmTJQpn6PPYjsVfrMIjmCsGUaZKHw9CZe
	 W3dMSOOvot0gDqrI4/+sap9ywQvvB6EwkH7bnm433vhYId5PXNiTsy7LCd4U84dGz9
	 mWgkx4mxAqSTUJ+eBIzcvj0VFK+AYs0sOLh8jlXMOlsZWnkf+QBiGgwkh/4WhGd6VE
	 YabVA2FjZ2E7vw1Rz6Z3NN4TUCNG4lWhuQYR54/60l2eQ4Nj2agEV9KMOaby0o+/ok
	 6vzE73ACszHYQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D436C405E9;
	Mon, 30 Nov 2026 09:59:18 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6564449D
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 4A8FD4018E
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Nwtp8up_UCtR for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 09:59:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 62B5A40064
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=A3dyT/D0
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 62B5A40064
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:02 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id XyA0x1emC7fl5XyA1xu4xx; Mon, 30 Nov 2026 10:59:02 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796032742; bh=amvUdzo1S49DJ7k1XVnl8r3K1pdhN4cpiyDEIz05AG8=;
 h=From:To:Subject:Date:MIME-Version;
 b=A3dyT/D0fbCoGmwiN0qEcxTZ4jke8Dt/7oHf9AdOZNE5Vo3VCaQGWQLEvll8PN4xz
 rgm+1gWegt/+KdWkYBdCMedKeKIRXUlm3G13HNk8inOdTov1bxm5HhiXt6De5gD/wp
 6/mZ1fJrTsBsKTg1OV1sLWuvlEPv0fGYT5+VOK9al2zyB9Cu+Az+4xK689xDQMAs9c
 +BiEWAfJWzoJxl6GbDGQG49tTH7B38GFBFSn5WsYG2Yqbx7Qgjfu3SmyxFV7JAJP3E
 QzU0tTvoOqr8yAW5uOSUxnjMBIQeGfUNspF140syJuanhncuBX/jkr+96r0pGFy5LP
 iPAzb0iOB7naA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Mon, 30 Nov 2026 10:58:44 +0100
Message-ID: <20261130095900.2656857-11-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
References: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfLNvIv15j74rsMQQzydid0srqqXQgHi1c6BUCGfVSiu4nyyBUpV/qVOb1aH7TXp19NoWc1ZRSEe7vTacupLuVr4KBc6ByNk/JTWvxE96FlfsjHO9hgsf
 uMz2Tw9vrKKzdOB+j4PRMS1nV/uGBay/2vxxhvKYY3zJw+Ae02PusYllNhmIoETgPoxqEfN6pG8mgaRvpnOz2T4z3/G1RGBvCnTuxhlfehI8LdI7W0So5JmT
 BSX1veWQ2tERf13Bl0WoY1FmsuReSE26ft3rvqUq9EUCzfz5O072bGBATQQ677VY
Subject: [Buildroot] [PATCH 30/46] board/pc: fix genimage-efi.cfg coding
 style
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fix the check-package warnings:

 - use the genimage shortcuts for partition-type-uuid

The generated image is not modified.

Drop the corresponding entry from .checkpackageignore.

Assisted-by: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 .checkpackageignore       | 1 -
 board/pc/genimage-efi.cfg | 2 +-
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/.checkpackageignore b/.checkpackageignore
index a26d98f3fd..3015418ee2 100644
--- a/.checkpackageignore
+++ b/.checkpackageignore
@@ -38,7 +38,6 @@ board/orangepi/orangepi-zero/patches/linux/0001-ARM-dts-orange-pi-zero-interrupt
 board/orangepi/orangepi-zero/patches/linux/0002-ARM-dts-orange-pi-zero-enable-spi-nor.patch lib_patch.Upstream
 board/orangepi/orangepi-zero/patches/linux/0003-ARM-dts-orange-pi-zero-enable-spidev.patch lib_patch.Upstream
 board/orangepi/orangepi-zero/patches/linux/0004-ARM-dts-orange-pi-zero-enable-uart.patch lib_patch.Upstream
-board/pc/genimage-efi.cfg lib_genimage.PartitionTypeUuidShortcut
 board/pine64/rockpro64-ebbr/genimage.cfg lib_genimage.PartitionTypeUuidCase
 board/pine64/rockpro64/genimage.cfg lib_genimage.GptPartitionTypeUuid lib_genimage.PartitionTypeUuidShortcut
 board/pine64/star64/genimage.cfg lib_genimage.GptPartitionTypeUuid lib_genimage.Indent lib_genimage.PartitionTypeUuidCase
diff --git a/board/pc/genimage-efi.cfg b/board/pc/genimage-efi.cfg
index c231e1b9b2..7d3d69bd06 100644
--- a/board/pc/genimage-efi.cfg
+++ b/board/pc/genimage-efi.cfg
@@ -25,7 +25,7 @@ image disk.img {
 	}
 
 	partition root {
-		partition-type-uuid = 44479540-f297-41b2-9af7-d131d5f0458a
+		partition-type-uuid = root-x86
 		partition-uuid = UUID_TMP
 		image = "rootfs.ext2"
 	}
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
