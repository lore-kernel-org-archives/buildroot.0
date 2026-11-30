Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A0B0606A31C
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 09:59:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=iq4xN207;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=hAiaYhb6
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2CFEA606EA;
	Mon, 30 Nov 2026 09:59:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3ytfEekxGIR6; Mon, 30 Nov 2026 09:59:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E871760726
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796032767;
	b=R0TCIRdWU5e+f2H89FkOFPoQr2ZXvcbLapZ+hCbI44fsTFmJjkIPBEgAT8Iei2QN8x+6
	 c/OMUEhEhuZfSngUQb1AoVdrC4EbD00Ll2rX2z7Z8xHHC4+8gEKbRMwtrhjsiKIUitpMO
	 BO+8SULfQmZCGXPHPeuHCDLO8VXWFUCwGxg306pQERDnxM56W0fhYq0fKGf0Z08hWUjVH
	 g3jcN6v/AmAjqpzvMLMlt2PEMVxaPJW4oHfPe4H28kUOsUxR3KQllUHxn4MgVH2/yxIPU
	 cWM2RWd8KEs6aTGIOk/WOECqOTRkH4m19Ukx0HgQzk4c23xF81zduLb4HFHXMnjGeiQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796032767;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=jn1KxO+STchdtDvMOyToiemcj9+LtwEslSFCpeSblCA=;
	b=YrJVOQQPuebR3QrdNHteZWsIpjVP7y5tVweUxyZxTjXoVUwtLxh8eWbNNnl7Nr1mr0GA
	 EXNSL3AHnJWuiHfF1gMkSYad72uMNhTh07tVneuhrfJnsNIKmBk10qbnSPfi3bWQ/bfK9
	 LFlemTNHkvS0kZKWsohGbivuRP5zxEKiX8kSWMPQyszphCGHkNwXdMuN7p9onniLEB2aT
	 42WPvGSu0fXixkQ9hAIXYT/y1ko+d2wbmmTRceQp8sesc7HzhdUIpbjBzrF4tm0ni+fqH
	 22I0hA0hi/r18Pyxyi797NTT6o7VhvQsetZ8UMduXCrjJb2GizAOZUzqSx3OTLCalVQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=hAiaYhb6;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796032767;
	bh=jn1KxO+STchdtDvMOyToiemcj9+LtwEslSFCpeSblCA=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=iq4xN2077kRFRwpPY3ZGeZjBP6SQ0JviZi/cn3yZO6mw4plgoaAC98OCkSORZ9wiw
	 Ge+16zG6wDS8jLm/kcA+B9vveTIRQntWCQQXX4knhMd4lz5fWNogYtPjNyQIy/zylP
	 OwvTsbfnob7kG+IYTMlttyL/kN0y3l0rTX2DE+ZrB4JIwzF0cPLmgB7VCVHm/dQDpO
	 gS+agqNA0uMsCNS12pnkF5irhS0IXO5W1NzaIEmA9BGV9acrUHk4GswxwhmsC+CR8X
	 TuS3zSabZ1UWXLSATyod6qIAGAZizSpzqgMXhESmTA69nvjZN9UGuwv6TXW+NcwuZy
	 EfOgvAwYBFlUQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E871760726;
	Mon, 30 Nov 2026 09:59:26 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 3676F373
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id CB87D60697
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NfWdxmqlIYfk for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 09:59:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B1450606B6
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=hAiaYhb6
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B1450606B6
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:02 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id XyA0x1emC7fl5XyA2xu4yL; Mon, 30 Nov 2026 10:59:02 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796032742; bh=thNkkJxR2j+tVB7QNWc9h1Yut9+TuakIivBIdQxD6qQ=;
 h=From:To:Subject:Date:MIME-Version;
 b=hAiaYhb6/v9VDQVqwQPabNdNh/fMSHJd9+4E483mrrtF6Gzkzg5TFezKzh/2KCVPm
 SKH4Oi4ibkfICHFADpkK79B8CcefvPAmlA6P4IVfxOjtj16kIF2iCl8ExSjBgxx76x
 5YPh93svOxAHAJsEWNKzGyShTwz7gCtBjmUJtlhTR48L4DeeV1RTh0/pfWR+w0waBB
 VVVh24Je4X8VNBXmSepAUN03kHCfu6IGuAfIX22zpYL7sXOCmCMcv/TvA+XmrdevVz
 1IMA9Sx7UOlrQrxsC9mpU8TjFuDSuifHZXd2EIROYJ7GaqBnPnKOPFX9QMSzqiYTci
 6cVRhSElBdC6Q==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Mon, 30 Nov 2026 10:58:47 +0100
Message-ID: <20261130095900.2656857-14-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
References: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfLNvIv15j74rsMQQzydid0srqqXQgHi1c6BUCGfVSiu4nyyBUpV/qVOb1aH7TXp19NoWc1ZRSEe7vTacupLuVr4KBc6ByNk/JTWvxE96FlfsjHO9hgsf
 uMz2Tw9vrKKzdOB+j4PRMS1nV/uGBay/2vxxhvKYY3zJw+Ae02PusYllNhmIoETgPoxqEfN6pG8mgaRvpnOz2T4z3/G1RGBvCnTuxhlfehI8LdI7W0So5JmT
 BSX1veWQ2tERf13Bl0WoY1FmsuReSE26ft3rvqUq9EUCzfz5O072bGBATQQ677VY
Subject: [Buildroot] [PATCH 33/46] board/pine64/star64: fix style and set
 partition-type-uuid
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

 - indent with tabs
 - use lower-case GUIDs for partition-type-uuid
 - set partition-type-uuid for every GPT partition

The partition-type-uuid that was missing is set to L, which is what
genimage uses by default.

The generated image is not modified.

Drop the corresponding entry from .checkpackageignore.

Assisted-by: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 .checkpackageignore              |  1 -
 board/pine64/star64/genimage.cfg | 35 ++++++++++++++++----------------
 2 files changed, 18 insertions(+), 18 deletions(-)

diff --git a/.checkpackageignore b/.checkpackageignore
index 0b36cfa32c..3190b69fd5 100644
--- a/.checkpackageignore
+++ b/.checkpackageignore
@@ -38,7 +38,6 @@ board/orangepi/orangepi-zero/patches/linux/0001-ARM-dts-orange-pi-zero-interrupt
 board/orangepi/orangepi-zero/patches/linux/0002-ARM-dts-orange-pi-zero-enable-spi-nor.patch lib_patch.Upstream
 board/orangepi/orangepi-zero/patches/linux/0003-ARM-dts-orange-pi-zero-enable-spidev.patch lib_patch.Upstream
 board/orangepi/orangepi-zero/patches/linux/0004-ARM-dts-orange-pi-zero-enable-uart.patch lib_patch.Upstream
-board/pine64/star64/genimage.cfg lib_genimage.GptPartitionTypeUuid lib_genimage.Indent lib_genimage.PartitionTypeUuidCase
 board/qemu/aarch64-ebbr/genimage.cfg lib_genimage.PartitionTypeUuidShortcut
 board/qemu/aarch64-sbsa/assemble-flash-images Shellcheck
 board/qemu/aarch64-sbsa/genimage.cfg lib_genimage.PartitionTypeUuidShortcut
diff --git a/board/pine64/star64/genimage.cfg b/board/pine64/star64/genimage.cfg
index 20326710c5..65b8aad851 100644
--- a/board/pine64/star64/genimage.cfg
+++ b/board/pine64/star64/genimage.cfg
@@ -1,24 +1,25 @@
 # SD card image for the Pine64 Star64 board
 
 image sdcard.img {
-        hdimage {
-                partition-table-type = "gpt"
-        }
+	hdimage {
+		partition-table-type = "gpt"
+	}
 
-        partition spl {
-                image = "u-boot-spl.bin.normal.out"
-                partition-type-uuid = 2E54B353-1271-4842-806F-E436D6AF6985
-                offset = 2M
-        }
+	partition spl {
+		image = "u-boot-spl.bin.normal.out"
+		partition-type-uuid = 2e54b353-1271-4842-806f-e436d6af6985
+		offset = 2M
+	}
 
-        partition uboot {
-                image = "u-boot.itb"
-                partition-type-uuid = xbootldr
-                offset = 4M
-        }
+	partition uboot {
+		image = "u-boot.itb"
+		partition-type-uuid = xbootldr
+		offset = 4M
+	}
 
-        partition rootfs {
-                image = "rootfs.ext4"
-                bootable = true
-        }
+	partition rootfs {
+		image = "rootfs.ext4"
+		partition-type-uuid = L
+		bootable = true
+	}
 }
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
