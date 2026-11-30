Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C728606A32D
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 09:59:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=bvrw1YhU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=OBa+Xrnr
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D92E440560;
	Mon, 30 Nov 2026 09:59:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CR3gPCZOTwyL; Mon, 30 Nov 2026 09:59:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 016C34034A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796032764;
	b=iwrkQc6+kq3EljRa61tDjBhfMxkEuSwR9tGqHqOVNlurL4FxaFZON/HcKMMkw2I+6L0E
	 PtEq623NfSbD3skPId9khwS3TSiPbwOLV+bOhdrCRHpRoRvUYUtBJpuBg6c7VG6rfX3X8
	 fm/0wRqDGkOjPir74mFGV4qN1NKEhmpk6r/PC2JLUSNwD3Ob9vc2dDcyswL9dttF+ogxx
	 g2Z730ax121srKeVj9lIiIi5fSziicU+GlbBRXrebruqJTNeE59TpX935JvXJl8DIihYS
	 0GBHTnkAydHxCdddosGug+iCK5SjVkddZY2XeK+uxPQjSXhT+3NWTo2P7DfRoSYrKsQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796032764;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=p/U6XEhKirq8YjC7MSOmZ/DPsk7SFPBtVN0flQ92d7w=;
	b=Se6mfJwaTByhWVP5V/ONppETMPkzkKPpYK/qJZbizyNNomsmzXkoUz6O7GOyrjJBgTCZ
	 kAMMu5Zr2mdt8I3EZ9UPosqJ301jUJ46WXQss8wyviHiw6lBuhC46Y5mwUiv3YnzRZQen
	 N/IUPI2Uk3r2S39uSHi0UPbXYc3T0Of2IJBZ9IjTD2RUjn98uQYaV1zS5zROJQ8lCZUy7
	 736rKfD5L9TiwhqWaObdPIMiF+n2TQhRrly311AvuiY1K1dSCJAafZ49scn4WjzUxvY0T
	 cRCsKi05ImsGKfmMafAfh1onJg40ppeO54l2P7gO1jxOj4M226ozmWIKUiOAkdw+1tg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796032764;
	bh=p/U6XEhKirq8YjC7MSOmZ/DPsk7SFPBtVN0flQ92d7w=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=bvrw1YhUD8gzmVXvm/lXE/y6k3L8gjcI/GEczBuFBaEDXDTrwF97sXzzU3kyk3IYc
	 r2N+btwL5wfeWnI1W1D0Chde+xJKrEJyjJM4Cics6jcZcR6Xzij16Ux4yuV8Scdra7
	 sOPpgWhapVyvbHYUqs+JMfeBtEgI0PkAeDQ3Rt6hzQSbWkB4wusVU8BoQI1YTc09Rs
	 vRrgx0cly6GGFdpKKqGaKzaXo61ZsRgvKfcZ+C1DVJu5gapraLmwRs320UTBArv9GC
	 zn9V7oGZhiFZCBWpDYPvMuKp1Z+DpIU9y9nWyH5eeH/oZS5TwrXK0EG6zNMbo6bLiq
	 bL9FpaNrZ6Tng==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 016C34034A;
	Mon, 30 Nov 2026 09:59:24 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id E93F0373
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id BDFED606CA
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XznEyzsezh_z for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 09:59:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A2A4E60697
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=OBa+Xrnr
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A2A4E60697
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:02 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id XyA0x1emC7fl5XyA2xu4yF; Mon, 30 Nov 2026 10:59:02 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796032742; bh=Ka3QKBImUF3UC9tphfCML9zQtFqnr1qfMP0w8At613k=;
 h=From:To:Subject:Date:MIME-Version;
 b=OBa+XrnrFDR3SLtUwR93LoMurBHmpEEXQR9ejNeriR+H1HDxVh1K90uf2FzPPUs8i
 hMbp8e+abSaA5fKB5wKNNF1GutIWu0EuJpRPg+SZVfyC6Egi/vcgE1K/WUMiet5CW8
 ob5gLo4rrUPoy1xvOeka0xCLIZ6VrJSzlht3iG587XJ7d1Hmt75+DToVViB3vhAjHi
 1triThO7R5ftI7yIPvb4PxihmYrQTv6lo3Ki8mij9rc0mOxCDkIOhhNu0M3ywQ+lwI
 3fCMn38vEJeiGZ0RwncOU1itmmZ71U/tmPSb0jjp7CSiNO+R34PxVnLT6ulBEsuxHd
 IDhd6MuIobGiA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Mon, 30 Nov 2026 10:58:46 +0100
Message-ID: <20261130095900.2656857-13-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
References: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfLNvIv15j74rsMQQzydid0srqqXQgHi1c6BUCGfVSiu4nyyBUpV/qVOb1aH7TXp19NoWc1ZRSEe7vTacupLuVr4KBc6ByNk/JTWvxE96FlfsjHO9hgsf
 uMz2Tw9vrKKzdOB+j4PRMS1nV/uGBay/2vxxhvKYY3zJw+Ae02PusYllNhmIoETgPoxqEfN6pG8mgaRvpnOz2T4z3/G1RGBvCnTuxhlfehI8LdI7W0So5JmT
 BSX1veWQ2tERf13Bl0WoY1FmsuReSE26ft3rvqUq9EUCzfz5O072bGBATQQ677VY
Subject: [Buildroot] [PATCH 32/46] board/pine64/rockpro64: fix style and set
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

 - use the genimage shortcuts for partition-type-uuid
 - set partition-type-uuid for every GPT partition

The partition-type-uuid that was missing is set to L, which is what
genimage uses by default.

The generated image is not modified.

Drop the corresponding entry from .checkpackageignore.

Assisted-by: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 .checkpackageignore                 | 1 -
 board/pine64/rockpro64/genimage.cfg | 4 +++-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/.checkpackageignore b/.checkpackageignore
index d023c82c92..0b36cfa32c 100644
--- a/.checkpackageignore
+++ b/.checkpackageignore
@@ -38,7 +38,6 @@ board/orangepi/orangepi-zero/patches/linux/0001-ARM-dts-orange-pi-zero-interrupt
 board/orangepi/orangepi-zero/patches/linux/0002-ARM-dts-orange-pi-zero-enable-spi-nor.patch lib_patch.Upstream
 board/orangepi/orangepi-zero/patches/linux/0003-ARM-dts-orange-pi-zero-enable-spidev.patch lib_patch.Upstream
 board/orangepi/orangepi-zero/patches/linux/0004-ARM-dts-orange-pi-zero-enable-uart.patch lib_patch.Upstream
-board/pine64/rockpro64/genimage.cfg lib_genimage.GptPartitionTypeUuid lib_genimage.PartitionTypeUuidShortcut
 board/pine64/star64/genimage.cfg lib_genimage.GptPartitionTypeUuid lib_genimage.Indent lib_genimage.PartitionTypeUuidCase
 board/qemu/aarch64-ebbr/genimage.cfg lib_genimage.PartitionTypeUuidShortcut
 board/qemu/aarch64-sbsa/assemble-flash-images Shellcheck
diff --git a/board/pine64/rockpro64/genimage.cfg b/board/pine64/rockpro64/genimage.cfg
index 94fa2f7c06..5afe81505d 100644
--- a/board/pine64/rockpro64/genimage.cfg
+++ b/board/pine64/rockpro64/genimage.cfg
@@ -17,11 +17,13 @@ image sdcard.img {
 
 	partition loader1 {
 		image = "idbloader.img"
+		partition-type-uuid = L
 		offset = 32K
 	}
 
 	partition loader2 {
 		image = "u-boot.itb"
+		partition-type-uuid = L
 		offset = 8M
 	}
 
@@ -33,7 +35,7 @@ image sdcard.img {
 	}
 
 	partition rootfs {
-		partition-type-uuid = b921b045-1df0-41c3-af44-4c6f280d3fae
+		partition-type-uuid = root-arm64
 		image = "rootfs.ext4"
 	}
 }
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
