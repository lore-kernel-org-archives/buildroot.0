Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B5EA606A320
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 09:57:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=IveIdrcl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=SCtofwsd
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4BA65405E2;
	Mon, 30 Nov 2026 09:57:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id E1A9nT6dGx3g; Mon, 30 Nov 2026 09:57:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6B30C405D8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796032635;
	b=i4d4BSzTpYIgstPl8A1xJhAf55ha7psrrHVCJ9WVvumeKgrImADal0WFf93N3paSiSyg
	 4QJWrsWmTF6kvTcqZPg1OXCKmDIZIYQWX4AAYYVi/Va+OmovnacqRgE9N4YRRhup3vGig
	 bDSDp99It7IdEPw6akPUEzoglNqZAr5PsU3SUap77bflD2PfsxnyI/Eo2b9Ix1V0RTLxj
	 j2sWFKN6y5RGxpjoAjtxVYbcoU6n9f8ZB3xkzb74jPmPu4UMTSeOCUminNJqqpXdotpe3
	 V59t3qSAEOR4U0up1LZtkWRp7BGUFRtMSEm5FgdN+c/CePTY3hFLqVquCPSz1lTUCFg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796032635;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=r2u2/Cav7Ry5aNWOXkpdGKuYYjDzWPzYMFe4mi5Nar8=;
	b=LF3+XfD72jCK/AlNIzC6j0ZNJxyK7sdbrDNCe0njpillbnJ15WeefRry/etB/BkRFC0i
	 pWHtSCJJDDuy14kkhWT7HAuGT7IPx1+o+URYwDrTTWUaK3xAR9hqwKk/PaU0w5Q9v05EN
	 Zk1J/FlWM1qU8v8piYf1v1PIaOGGQzP0PRXK97KArrWeZK/8FejjjTmKV+TUZ1ZJiiXgR
	 rOoR333WG2a0mX4A9ZxfpuekFQD0MefdP/0hnR+WX9S7SYAT4bglCoDFQSiWGXP2piVrc
	 VUambccAlw67FP/DMlxh5VCgy2XsngjDkGeAabCepNfuzM1OOUFFThJ4Y8pbOJseNHA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796032635;
	bh=r2u2/Cav7Ry5aNWOXkpdGKuYYjDzWPzYMFe4mi5Nar8=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=IveIdrclR+jV45xCpSpJs63kfg/f3dMNiwGr+mLZytuCgzQZReiiQwTzj++s09/uS
	 wPoxIPgXrFC8EcLkGw+++WMxyvCBo3mSsZsfQ75QFeKXy5F1Ifa/EQxCRl6A1JcSkL
	 eU7ACd7er6yGqYAymzvoX25sLv0c2hibJndn+eqvA8ZhwEcbZGDfYilGQB5wCpWg/I
	 GaBv1VlyskynGdsdUUqPoq01yeHJSqDRCoTkyDT7QsZIrCdfSu5d4sdZo/XT+0HUvv
	 wD8HWlHIsDEDeRi3Kmkpov7fKOG2Z0ea4L5FtO0vbRqh9qXS2rzAYps6H592jLbmx3
	 NtCO1hfu0llaQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6B30C405D8;
	Mon, 30 Nov 2026 09:57:15 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 28C78373
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:57:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 1AE2B60660
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:57:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id teZmwzTW2eKQ for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 09:57:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DD378605DE
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=62.149.156.46
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.46;
 helo=smtpcmd0646.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=SCtofwsd
Received: from smtpcmd0646.aruba.it (smtpcmd0646.aruba.it [62.149.156.46])
 by smtp3.osuosl.org (Postfix) with ESMTPS id DD378605DE
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 09:57:10 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id Xy86xHaIcghIEXy8CxTjOz; Mon, 30 Nov 2026 10:57:08 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796032628; bh=gR5FZzWQMlUZfo3YMv73XY39TT6ij/Y0cd04cL3jx4A=;
 h=From:To:Subject:Date:MIME-Version;
 b=SCtofwsdcwBeDPcfpJWcZkaQ9yXxKA4wgm1+FxcYvZ46VzGyV2fd2h4e7zpufZWn+
 daxsfGG7bBI/ewuEh8pyiGnMhFAzvY84oxI26AqnhUucvyQXR7tnI6evp5VVfI76p/
 7IDi7uAQMCU2gW/31lP003SJvGLx32UNmT9ndyc5GF5sOVBJS+vNcOsO2WMrQcxmAD
 mwDmWAEJYP98xYr8mpCldCQsNLjUotv9qHrSRCR8V/d0xORsJAS9oy1u5pHWkarRW7
 2PQ56/9RMHcuhQoTSQg8jNh6sk95mfAjT6ehgfzaUGJC9RHt+MzrKe8KulREMECEFN
 T4zfKIDeBHM5A==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 10:56:19 +0100
Message-ID: <20261130095702.2521737-4-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
References: <20261130095702.2521737-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfCMqHJNIrA1GidpK3/IOJ07d+aIUKguJHx02TZI16NBfhONYdr4MvNa496s9XyhZyuXtR2jABu72tuQGjfJIuN5f/DP2LrhxqKH9iSj71Lz9XcEzl4N0
 j5s20wrEx0VzaBwqapeuohepkdwDQd5n00OVQpRN3MctMb7M5Mo/RpwMiX6kmsGe6kRwQRby9CRnp5t31z1BZPCWoqobkms0DxTnK9g6L5/SJohToVLJIU3R
 Qdaz1g9MqqW/gilXcORBVvseevpDyPatOGKGehRpjy3sJPsDirA307hNAbVzRHiTNRA72Uj2M6GojejGQIm/1WWhkuyDrCOm/pZhQHieZBeSopTJnoex7HZF
 4ee8SlYPpEY1e6pvxvaUfDEIpl/2Zn5zwnwFN7Q1d4WJFLTPhn3tJkUA3GLE///w6upoMJj/iLnk+6Vm7kVBt4y/zWtp8syh+GfLFedCPzSZItHszbXTaVx7
 xNhwRzaGjPv2zw4aHSX3DffJwirWXjRQn6TXtgf50nMJT1PEFgXKzVDfIZfYmg85oboBpO9dOYODu5UwGFxy9sMYm5jS978tM0J9Jtw0XvuMv50KQFP1lkYI
 BbSjuEUyjwrzrALtZ9mw5NKRtP34VTHNkt5dI9PHfqo7eL6UebEaXgSwiR9RA9rFPc25whnG0Jpjp6X/oUNGfZ0vYUlrh94bvfWUOfpCDpK79z5Ic/I2otnV
 5wuFLgIazHLochijf1xMJ/bQ/qtsD4yCIF/ONyv5DLE3mrXTbF9m/Dby39dpdqiIO40b7fS1uqqJRyprp1SJyntesKZBXqGj3dOr0Avjqv45Os371wqXSk25
 bpHyfmJYq843HA4TKR47kY+uTPqndA9vMkmguWgjCE97HhMLP2hQNUGR29RepOtbKH6aMXdaXEk+Q+IsCSrFAzXZ3A5icyCht1HNkXOPc53fPiD7Nhz4lSRe
 hOLgF7DaQA9jLcwxoMg/daiAGC7OMzkwYC0yPQBWT+Y+LZXa05i2OhXWs8nv9BGg5wM+V28ixdVjmakUEXZd/SjpxBl5CEIN5LJLxNfn97itW/lnPIiKclEH
 KkX++RQeq5172JdVLVwk4NfBRNqgiDQIf8IQ2neDG896t7kv7ZoKfi5SMGA+zOThI9fBVpgcbf6axJ+jK3VEdcNmTOXdjLWpQAF9gN+QwY0dXRdPRJFf8BjC
 1BntHc/z73JJvZUXyKaOD9JRcJtsx9OLvkXDnDja6VVC/3qqJDngm820XXWMSC7bqVbU9UItYjEbaVPiMnbUkqK6LXl9I/LE6yAQxcxvrBWHgqbHgq2xkf0t
 xO2AdvmSeT8OJYQZyGlb2SBydLviJROeWMy9G87bctrRxkvmuDpbfWysBLCQ7D34PCphEChWlS+RCW5n1QfI7Dd5X/ZGqA==
Subject: [Buildroot] [PATCH 03/46] board/amarula/vyasa: fix genimage.cfg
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
Cc: =?UTF-8?q?Vincent=20Stehl=C3=A9?= <vincent.stehle@arm.com>,
 Bryan Brattlof <bb@ti.com>,
 Ricardo Martincoski <ricardo.martincoski@datacom.com.br>,
 Jiaxun Yang <jiaxun.yang@flygoat.com>,
 Marcin Niestroj <m.niestroj@grinn-global.com>,
 Francois Dugast <francois.dugast.foss@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Heiko Thiery <heiko.thiery@gmail.com>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Sergey Matyukevich <geomatsi@gmail.com>,
 =?UTF-8?q?Vincent=20Stehl=C3=A9?= <vincent.stehle@laposte.net>,
 Ludovic Desroches <ludovic.desroches@microchip.com>,
 Francois Perrad <francois.perrad.86@gmail.com>,
 Jagan Teki <jagan@amarulasolutions.com>,
 Thomas Bonnefille <thomas.bonnefille@bootlin.com>,
 Jamie Gibbons <jamie.gibbons@microchip.com>,
 Michael Trimarchi <michael@amarulasolutions.com>,
 Kilian Zinnecker <kilian.zinnecker@mail.de>, Joel Stanley <joel@jms.id.au>,
 David Lechner <david@lechnology.com>,
 Alistair Francis <alistair@alistair23.me>, Eugen Hristev <ehristev@kernel.org>,
 Julien Olivain <ju.o@free.fr>, Damien Le Moal <dlemoal@kernel.org>,
 =?UTF-8?q?C=C3=A9dric=20Le=20Goater?= <clg@kaod.org>,
 Romain Naour <romain.naour@gmail.com>,
 Kory Maincent <kory.maincent@bootlin.com>,
 Leo Yu-Chi Liang <ycliang@andestech.com>, Simon Doppler <dopsi@dopsi.ch>,
 Michael Walle <michael@walle.cc>, Dick Olsson <hi@senzilla.io>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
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

 - use KB and MB in comments

The generated image is not modified.

Drop the corresponding entry from .checkpackageignore.

Assisted-by: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 .checkpackageignore              | 1 -
 board/amarula/vyasa/genimage.cfg | 2 +-
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/.checkpackageignore b/.checkpackageignore
index 452668797b..62fa6f5e37 100644
--- a/.checkpackageignore
+++ b/.checkpackageignore
@@ -1,4 +1,3 @@
-board/amarula/vyasa/genimage.cfg lib_genimage.CommentUnits
 board/amarula/vyasa/post-build.sh Shellcheck
 board/andes/ae350/genimage_sdcard.cfg lib_genimage.EmptyLineAfterNode
 board/arcturus/aarch64-ucls1012a/post-build.sh Shellcheck
diff --git a/board/amarula/vyasa/genimage.cfg b/board/amarula/vyasa/genimage.cfg
index e7076679da..96237be11e 100644
--- a/board/amarula/vyasa/genimage.cfg
+++ b/board/amarula/vyasa/genimage.cfg
@@ -12,7 +12,7 @@ image sdcard.img {
 		in-partition-table = "no"
 		image = "u-boot-dtb.img"
 		offset = 8M
-		size = 30M # falcon mode: args @ 16M args, uImage @ 17M
+		size = 30M # falcon mode: args @ 16MB args, uImage @ 17MB
 	}
 
 	partition rootfs {
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
