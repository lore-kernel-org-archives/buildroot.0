Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49647606A320
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 09:59:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=i2QUiufE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=dmyzD+TV
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2185D6075E;
	Mon, 30 Nov 2026 09:59:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VsX3JPu7JvIc; Mon, 30 Nov 2026 09:59:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2B3326070C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796032755;
	b=CBxesgBhFBa8C6hod3t9CBlwpGIJM3eb9NPf1A+TJEa5WYKbtvIRAzRBnkH5FndHrxY+
	 LpsGtYROlOQvhhTPPgVAH7KG42V2f0b/SiL4N7GmPAVi/nOjG+9Qwaw1MwPAeJKyBkT+5
	 uOQFazDM88k5kgotwAnTfkFAsOtSl7LGjMQ7psapaZiuHfxagFUR/O13kOmeDngWR3M9b
	 nuh6IporZi2ggq4DlpHf2PmdObk0acP9rBdx1bFbLsinnSzfi1RQzneGKIP/RIwsDA0e5
	 koxcjoqUGgOjM//rTCrDjlat6fmsqmssoHLnhBquJCf07mHdgJ4UaPcVWF5YUCNoWZQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796032755;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Zn1BFZqRaEB1Y8y/flo978FMsi47knOzcIHV5cq+PFI=;
	b=MaX2oOY4/65nTIS2/+Mi7Mt61jp2KO0gFGq04pGubzqKwVT2YVbC17cjr24dQ00TkN9h
	 FezI/W8yN/UAJCssG1+M0Ucm+KFM+sB+en8Q71fGyP+NjDI0q9zK4+wPzANS9wAmlL9wk
	 a3cPcyFO/INKMIZP0qxXfLbfl96OG7BPlEIUv3pAbWllWzBhfwd2dH29Oq93zGSEZd9RD
	 zp/coywBpzoegMxcbzZ85AhDOqX+36JnUvKsmF1yePADDkE0uvf6wQgacZWBtkKF8jUcX
	 lwYEm5tZ9zsogB3FC/5mFRVHoEJXZdqdMf+MIe7dsJdb+iH8KrYAbAsQLgl7IDcW6aw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796032755;
	bh=Zn1BFZqRaEB1Y8y/flo978FMsi47knOzcIHV5cq+PFI=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=i2QUiufEjXBja+GKp7vLWDhuralx54OT9Rf42wdRzUSUEmp4ruhkTjZDkc/RC+a/E
	 H1blPusvUhx9cSA8M1P9C+6Le9F59VslaziaRUBEBliUNxs/5W+p5eAGlBUnk332LS
	 tMiOEX0afRTZVzfjFy2bMntw+NyE0aTPNRcUc6HBz3i57Q94Y8Vi8UeD6vy7XdtDuw
	 ExpZuSY4RFHMKRVCewzyH2Vt1JS+COeEcgXDP30letibPSU8doK2yg5Bx+APmjkpIP
	 mvUzjiCGHuGH38pBUQcozPRz31EmeSNf/A/C7vkfzFp0mny84Roe0OL93YUMqvFE1F
	 igKycrSWXtdig==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2B3326070C;
	Mon, 30 Nov 2026 09:59:15 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2DA54B6A
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 1472B40603
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id li9MtOADFLSF for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 09:59:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2112C405F3
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=dmyzD+TV
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 2112C405F3
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:01 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id XyA0x1emC7fl5XyA1xu4xj; Mon, 30 Nov 2026 10:59:01 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796032741; bh=aTnyn0L1ru012FlP/Sih+zfLcg0nRR4v2gD11ZsQGfE=;
 h=From:To:Subject:Date:MIME-Version;
 b=dmyzD+TVm752TZkC3iBuabqet1S5RbfDd49AdVt+9O+VNEVkZQr2TMA4j/BfVkEzh
 ki2x9HC13mZb2XC860lyelOllONlm5wEIPALUrDV4l8wfDSn+bx4sXYqyZ9K2/r1pn
 8o4ZQdi4c8MfU2R3jajac+4eksEXcLohCYdtw2OXpsrzKN+5OPPV/ppsropP30bw+4
 CwWM/OiHGNt2RmJMK7+prb+Sw9Kz0JkwtUZ0jubS6Fv2G1z7xM3ucw8I3Pjkq3ZHiR
 h/WI2Z973vdn1HZwr/+/KlCC3VDqx//Hb7/zyBut88xJrcEYC8f4eTVGiKM6ZEerGH
 2fXZW/mlX82Kw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Mon, 30 Nov 2026 10:58:42 +0100
Message-ID: <20261130095900.2656857-9-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
References: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfFhWiZqgsZM5gJVS5/u5HhHKD9iDdyLoq0YTDnXVLwpxsl1v57Ozc8vKuvPnVSHermdcIJfulPj78debUq2WRFuuVwixfM7gram0orCgBhjj4ViqJBNP
 XvdM7ecqLyLs6aE3I3sQL+NxPHb9gGqniC6Rby8GyHahJ7cHz8mpWObF5ZQJZG45fNYD74hQIcmhauI23MTcuxybWeetANx/kQsNAqJgZlb6cTz0ShVIaLYH
 LUf/ZNcVP8ZDOrskecAg+T5fKJYyUjpPbXxCA12NfBahNmTJDxh+p/7ABnkSNO2V
Subject: [Buildroot] [PATCH 28/46] board/orangepi/common: set
 partition-type-uuid in genimage.cfg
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

 - set partition-type-uuid for every GPT partition

The partition-type-uuid that was missing is set to L, which is what
genimage uses by default.

The generated image is not modified.

Drop the corresponding entry from .checkpackageignore.

Assisted-by: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 .checkpackageignore                | 1 -
 board/orangepi/common/genimage.cfg | 1 +
 2 files changed, 1 insertion(+), 1 deletion(-)

diff --git a/.checkpackageignore b/.checkpackageignore
index be07b1188d..664d2e3130 100644
--- a/.checkpackageignore
+++ b/.checkpackageignore
@@ -33,7 +33,6 @@ board/octavo/osd32mp1-brk/patches/uboot/0002-Add-OSD32MP1-BRK-build-config.patch
 board/octavo/osd32mp1-red/patches/uboot/0001-Add-OSD32MP1-RED-Device-Tree-support.patch lib_patch.NumberedSubject lib_patch.Upstream
 board/octavo/osd32mp1-red/patches/uboot/0002-configs-stm32mp15_trusted_defconfig-disable-environm.patch lib_patch.NumberedSubject lib_patch.Upstream
 board/olpc/post-build.sh Shellcheck
-board/orangepi/common/genimage.cfg lib_genimage.GptPartitionTypeUuid
 board/orangepi/common/post-build.sh Shellcheck
 board/orangepi/orangepi-5-plus/genimage.cfg lib_genimage.PartitionTypeUuidShortcut
 board/orangepi/orangepi-zero/patches/linux/0001-ARM-dts-orange-pi-zero-interrupt-triggering-xr819.patch lib_patch.Upstream
diff --git a/board/orangepi/common/genimage.cfg b/board/orangepi/common/genimage.cfg
index c748108ca0..1e78f52b60 100644
--- a/board/orangepi/common/genimage.cfg
+++ b/board/orangepi/common/genimage.cfg
@@ -15,6 +15,7 @@ image sdcard.img {
 	partition rootfs {
 		offset = 1M
 		image = "rootfs.ext4"
+		partition-type-uuid = L
 		partition-uuid = %PARTUUID%
 	}
 }
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
