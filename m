Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C4A9606A31C
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 09:59:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=GU9kxZ+g;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=gbY6Xgxx
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DEBEF60721;
	Mon, 30 Nov 2026 09:59:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sW9pFOW1QKVz; Mon, 30 Nov 2026 09:59:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CC15160760
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796032756;
	b=oYJjsuBniVkJDC7JaH6+3kz0jJXDkPhIqGKKagO8WBEkHTWWw4wG4hWHT2IwDtfNewdg
	 Z+O21ywqAIXw4uvqnzBe9ydAMSo0bRIyuP4HLKyJEwmjPAKWoSobZf2Mn50QQyCIk7m3x
	 WbRhfKtGx1qymqQkOVOVlWtNgOPJ0p1HwWkl/6bwFNlW2d291Dgd+FUwnUyljNVyq0Psx
	 e/0nbCJ0W+I0ol1k2U7WecUAt75lNqP+paxacDB9d4wBrt+HtUHemjC/v1b8qI+iYHuM5
	 TBlafr3Rgda8NARFJHO6aw+NdB48474dUChJDm3M8zYFsN4MgDxF78/x7siXGkxiYfA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796032756;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=P8nuRjuT995ikbFKKH+o7vRnfa+9+Dg/IIxczsq6ZWk=;
	b=qezdB5WAtN1WyVkLUQPF6u2qCJHo9jcaI4D8m2Ul920rClsfpljpMV1nE5WCodwD/LxL
	 uWkQ67LMlJQXsuA4l0r7TCPYC3mbz+VrcLod5eOlIk1Gt0tlfIk3rjwStNN3eq0k53lFz
	 gN5ocAj9IeR3VzIBryfQSi3vRBQLSdKcz5BnRo4H+DtHvMMCA/bDnjA7HSYN/1QZglWnH
	 9oxuvpRNRQLRykSM+QfTUmt1Te+WKUg4FISWOaL+2X5AwU1pERr2T0VuNjInJokcxU+eg
	 vm9a+1BPM4vALZTI84pBrNgBQPs0A3BN6U3lP9G6geCMbC1D/5iJlN4vo/jbLnsQMWg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796032756;
	bh=P8nuRjuT995ikbFKKH+o7vRnfa+9+Dg/IIxczsq6ZWk=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=GU9kxZ+gg7tbOvMke9bhduImQkG/okFSGxV7cHLiHhi4arMk69W0WjNiCwlKa5zah
	 YYfT2KAh1rcwFmE3QLMBJN3oM2zNmqnjQkJixg9TWB3jRNEY5DFRFgiW0j2k0mhqrr
	 xIfhpjGOSU1/v0fRPLqhLqyJQ42/eVbkdFVaKkbI4vfqoM4WxFFYejTAmJcynOnb7w
	 uzdzugQWTFBQfGSzjZXczkFLGeFvwqI+RV3xeF1CZcLm2FJRUihmALjy6SpZT0LdK8
	 2oYnnZ8CSsprTMzU0/lYrti4HB/036RSYGxSmtMtWZsNI1s+SX7xsxLqa29Xqyg4RH
	 SZGGoqXbYn4ew==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id CC15160760;
	Mon, 30 Nov 2026 09:59:16 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 41A6A373
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 23B6D80BC4
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id U6V-ous7imE5 for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 09:59:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3AE1680BC0
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=gbY6Xgxx
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3AE1680BC0
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:59:02 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id XyA0x1emC7fl5XyA1xu4xs; Mon, 30 Nov 2026 10:59:01 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796032741; bh=o8GpR05E9WQPmIPtEL5Puloc/Q6kx1AEQ4eSeFcfX4E=;
 h=From:To:Subject:Date:MIME-Version;
 b=gbY6XgxxajI0TFr7xO0mDIpIoEPa1NG073lyg+FPlDMorxWWaNr/um+GLE6Ci+41d
 xZ7kxnjtrjGRebjY23XP4UxZb79IOAEJJLuMN21zzUIQOYWBfK0+hDk96PvsnVCGLo
 Fi5kuX9azEuPc4jUIagvQ0faNqEdkjWflgD0j4VMG6NVv3Hbl/w5cXkyRYQ3hSmUX6
 WpDjVlKRMALgYlaqGOeGdr0mPeJ9csQ8FyBgtI34u4AwHAOOdBIpQpn+UbQFzRgQ1s
 d00vE9SovNoUZS8EI5Stzzd76pppPEAAOzCZZisLT3rz8gWEOmbLBOXg+rvzmh+qll
 hRf6lzZNUlzSQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Mon, 30 Nov 2026 10:58:43 +0100
Message-ID: <20261130095900.2656857-10-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
References: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfFhWiZqgsZM5gJVS5/u5HhHKD9iDdyLoq0YTDnXVLwpxsl1v57Ozc8vKuvPnVSHermdcIJfulPj78debUq2WRFuuVwixfM7gram0orCgBhjj4ViqJBNP
 XvdM7ecqLyLs6aE3I3sQL+NxPHb9gGqniC6Rby8GyHahJ7cHz8mpWObF5ZQJZG45fNYD74hQIcmhauI23MTcuxybWeetANx/kQsNAqJgZlb6cTz0ShVIaLYH
 LUf/ZNcVP8ZDOrskecAg+T5fKJYyUjpPbXxCA12NfBahNmTJDxh+p/7ABnkSNO2V
Subject: [Buildroot] [PATCH 29/46] board/orangepi/orangepi-5-plus: fix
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

 - use the genimage shortcuts for partition-type-uuid

The generated image is not modified.

Drop the corresponding entry from .checkpackageignore.

Assisted-by: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 .checkpackageignore                         | 1 -
 board/orangepi/orangepi-5-plus/genimage.cfg | 2 +-
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/.checkpackageignore b/.checkpackageignore
index 664d2e3130..a26d98f3fd 100644
--- a/.checkpackageignore
+++ b/.checkpackageignore
@@ -34,7 +34,6 @@ board/octavo/osd32mp1-red/patches/uboot/0001-Add-OSD32MP1-RED-Device-Tree-suppor
 board/octavo/osd32mp1-red/patches/uboot/0002-configs-stm32mp15_trusted_defconfig-disable-environm.patch lib_patch.NumberedSubject lib_patch.Upstream
 board/olpc/post-build.sh Shellcheck
 board/orangepi/common/post-build.sh Shellcheck
-board/orangepi/orangepi-5-plus/genimage.cfg lib_genimage.PartitionTypeUuidShortcut
 board/orangepi/orangepi-zero/patches/linux/0001-ARM-dts-orange-pi-zero-interrupt-triggering-xr819.patch lib_patch.Upstream
 board/orangepi/orangepi-zero/patches/linux/0002-ARM-dts-orange-pi-zero-enable-spi-nor.patch lib_patch.Upstream
 board/orangepi/orangepi-zero/patches/linux/0003-ARM-dts-orange-pi-zero-enable-spidev.patch lib_patch.Upstream
diff --git a/board/orangepi/orangepi-5-plus/genimage.cfg b/board/orangepi/orangepi-5-plus/genimage.cfg
index 1f3ff3ec25..5da0b4a2cf 100644
--- a/board/orangepi/orangepi-5-plus/genimage.cfg
+++ b/board/orangepi/orangepi-5-plus/genimage.cfg
@@ -10,7 +10,7 @@ image sdcard.img {
 	}
 
 	partition uboot-env {
-		partition-type-uuid = 3de21764-95bd-54bd-a5c3-4abe786f38a8
+		partition-type-uuid = u-boot-env
 		offset = 16M
 		size = 64K
 	}
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
