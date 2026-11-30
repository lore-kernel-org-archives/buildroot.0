Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66A36606A334
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 09:59:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=BpO3Xr5R;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=LgoA37pg
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id F2C88606E9;
	Mon, 30 Nov 2026 09:59:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wU4ZDyacxIK7; Mon, 30 Nov 2026 09:59:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CEFAF606EC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796032762;
	b=kJrCnHoeuzb+YgEvb/JHpt/FtR49MFMeYFvuPiAiQl4Jnmw49LoRachGaAsnJzSUqvkQ
	 0DDKwx0uzgir8lYdjAHqqbRXrv7TtUaCrv6M5Uamza0cXmRCt9PvJMQMFH3RuRsoUg1Ou
	 kSDppM1N+NahbjzKeouyFejKKJVU6cv9+TIknnvS2vMzovCPyeZ9Qu4nIx7odiew/tPRx
	 KZbijdAtsLxeoTypmHWvsusCj68zS1qtdp/kFjvR6/W8wGMgUXZ9sZhRVXrCdHdN2MbXk
	 otr8wrf2/WVyNRDSsu+NeIboiBQIn+VUsk69uZRptKr2Zz77ipsGf2Sn8AFL3IxfOMA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796032762;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=KFBavmhTOMUNzDysFJd4Z6d1OUsiQOM1TFx1eMr2UtE=;
	b=GbgLSP9uhB8OyhAk+LSEATHH2IeN1BOZBay/Hsz6cYZ420HYdOGsUtbM6G26hDuMfKdJ
	 godKDnN7yTTy7pGISbW0FqaXxpcfFssmzxfKigSpwM208Mb85rrD6uPFXhdQ+izfV6kIV
	 5s3TD/gG569erpu71v3yendn4SmVS15yyibMeeEgkeZiKGL9vl83XI3bRvGMM2L58Izs6
	 vKDUF6mmO9TLSZKjW6GIOfqtBQ1kVKhi/XFCWQiUsJUCUm9M3ICap5n1Zt/2jJ1rEc1HF
	 5yJrxW+nqIsKztYB27fXj5rtL+B4pKthTREFW82glP2U4PHg3Vjx+sDS9qgmg3ItrmQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796032761;
	bh=KFBavmhTOMUNzDysFJd4Z6d1OUsiQOM1TFx1eMr2UtE=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BpO3Xr5Rhv6ra+kwEZkQpwZ+2oy8mw1l/NMnNKGAmt8V1w42Lm4Ewrx7HytMQCRv5
	 Om8Y11sYml9eFe9QfhloB+OlONYZxWJbM01DpJRJiV39Q+mVuQ3CozpNyNjhdFmZxf
	 9uM0cKhuH4SSR4mMWO6r2DoJ7/NYeZ/n7PWaQT5EVV0pz6/NVuzTn2P+eoSmRlUoZ2
	 2hf+82haVBSQT3xtxTki4KaSAdDjR9JfGUftKbiqCI/j6cFeL9rowz9gAHcDRSBuen
	 42fqIhCnGcnn/xdC1uo4U8ZKFUV6xxuzyJDCtk50EsQ4wr5gv5Qb6AOea1qA0En/mL
	 MEB/yzef8lFWg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id CEFAF606EC;
	Mon, 30 Nov 2026 09:59:21 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id CD44C373
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id BF75080BC0
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3NCSx4y_xovG for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 09:59:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D8F43809BB
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=LgoA37pg
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D8F43809BB
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:02 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id XyA0x1emC7fl5XyA2xu4yO; Mon, 30 Nov 2026 10:59:02 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796032742; bh=gOfiVsJIbrMh6I+45ueKbbqgDWj4GIP8gzo69Mc6FXc=;
 h=From:To:Subject:Date:MIME-Version;
 b=LgoA37pgioFeCfudqIbf2QRAAwWtMibs2IepufCnCrOOuf+xLgfbAgWRIEEeftzTB
 U4jReLTMHkVCEEUfW3npO//g08U413AQ/P9bOGhmc0wWZ1jILnM3OuQTALogcRGuLF
 FbtU/hXMo2KBTGTaMZO9Ucb1yoT62svFkVgi06VnS+/rMbP5ia5Rvhp2P2UITc3l0x
 8AISUZyODi0fuLaQ2QW5oLdZw25JG1kZJPOVrZRkY4gEE4ql3OHydBgASDYkFjlZVA
 vc6PGNPG0Dq6S2ZqV5Tl11dvqTa9Etxr+eEcyOL9S5WtzdEV1J8FVdDcJQncvAVD//
 IoaeDdIkzRNCA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Mon, 30 Nov 2026 10:58:48 +0100
Message-ID: <20261130095900.2656857-15-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
References: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfLNvIv15j74rsMQQzydid0srqqXQgHi1c6BUCGfVSiu4nyyBUpV/qVOb1aH7TXp19NoWc1ZRSEe7vTacupLuVr4KBc6ByNk/JTWvxE96FlfsjHO9hgsf
 uMz2Tw9vrKKzdOB+j4PRMS1nV/uGBay/2vxxhvKYY3zJw+Ae02PusYllNhmIoETgPoxqEfN6pG8mgaRvpnOz2T4z3/G1RGBvCnTuxhlfehI8LdI7W0So5JmT
 BSX1veWQ2tERf13Bl0WoY1FmsuReSE26ft3rvqUq9EUCzfz5O072bGBATQQ677VY
Subject: [Buildroot] [PATCH 34/46] board/qemu/aarch64-ebbr: fix genimage.cfg
 coding style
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
 .checkpackageignore                  | 1 -
 board/qemu/aarch64-ebbr/genimage.cfg | 2 +-
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/.checkpackageignore b/.checkpackageignore
index 3190b69fd5..466c2f81a4 100644
--- a/.checkpackageignore
+++ b/.checkpackageignore
@@ -38,7 +38,6 @@ board/orangepi/orangepi-zero/patches/linux/0001-ARM-dts-orange-pi-zero-interrupt
 board/orangepi/orangepi-zero/patches/linux/0002-ARM-dts-orange-pi-zero-enable-spi-nor.patch lib_patch.Upstream
 board/orangepi/orangepi-zero/patches/linux/0003-ARM-dts-orange-pi-zero-enable-spidev.patch lib_patch.Upstream
 board/orangepi/orangepi-zero/patches/linux/0004-ARM-dts-orange-pi-zero-enable-uart.patch lib_patch.Upstream
-board/qemu/aarch64-ebbr/genimage.cfg lib_genimage.PartitionTypeUuidShortcut
 board/qemu/aarch64-sbsa/assemble-flash-images Shellcheck
 board/qemu/aarch64-sbsa/genimage.cfg lib_genimage.PartitionTypeUuidShortcut
 board/qemu/arm-ebbr/genimage.cfg lib_genimage.PartitionTypeUuidShortcut
diff --git a/board/qemu/aarch64-ebbr/genimage.cfg b/board/qemu/aarch64-ebbr/genimage.cfg
index 1ca8332b9c..0d468953c1 100644
--- a/board/qemu/aarch64-ebbr/genimage.cfg
+++ b/board/qemu/aarch64-ebbr/genimage.cfg
@@ -25,7 +25,7 @@ image disk.img {
 	}
 
 	partition root {
-		partition-type-uuid = b921b045-1df0-41c3-af44-4c6f280d3fae
+		partition-type-uuid = root-arm64
 		image = "rootfs.ext2"
 	}
 }
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
