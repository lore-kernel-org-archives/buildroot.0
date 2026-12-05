Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 871A3606A31F
	for <buildroot@archiver.kernel.org>; Sat,  5 Dec 2026 18:03:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=du2cNhH0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=cnzs8ZjJ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 48C0340A0E;
	Sat,  5 Dec 2026 18:02:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UNGGQXkmj0eE; Sat,  5 Dec 2026 18:02:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6A490408AC
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796493778;
	b=n4ccUO//sm5a0rA8zktw+rQJdjCrZMH8oTjsjQmbL0vty4iF0iVSdRu2kel9K++KARId
	 Ccxf88eSpI5TxF/J1aPQr1KuoIhCOmhk1Fwlvov0xsJXjuuj70aT8boD5B0xc6QzMJQSv
	 /KeYFAihibEdoYtOLxW6FVJLDpCeTNI1ePgwiAeWBwNQuttWIwAkgd1V8djT8nIXK5U/v
	 4GbuI0c7MI09XYsmLVJLmjoqUQ4NXMB0J2ql8REENfKcX9Mp3R+Rmt+roL+EQOnXPEME+
	 sfGZsDH1EEI1EfKoEWpeU6/oxd5Y6Nn82ZH7ppsd4plFwIsi2qrxvTrF+2cctZPLYUA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796493778;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=xuji21QrIOF2e+m7hV3cs6OLGl7TQHQTpjw3J1TBv5A=;
	b=KBVxOUFWmXlJ3pQB36PSawTR1GSP5Wem6QMVWYc9cBPZAkMyu5nHBBFnlnw6Pz/hGLi9
	 hTsubGXrheGU5xZBixsWgEGqbLtQRa+9FTTd50a1gaThh0kCho0+EFBfIPz2wX1AX6Slu
	 KHiqqa97VfbQA6clJG/MJGqfSK8qRV1CMNLGIJocrTn0i0GM5BT/j82Lf8tg4zYg0+Q/F
	 oZ36HiZuGRQKtipJwIyHH1KWVosDGtEfEOwVtdJ5vpdpcBWeorg5Lb9p4tnBC6rSKylAT
	 4sgEjxOrutrGiZRBdlrfNHrEXc9baXd0ee8hnX8upYzPITmszt5J409ddzkYOhlbjvg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796493778;
	bh=xuji21QrIOF2e+m7hV3cs6OLGl7TQHQTpjw3J1TBv5A=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=du2cNhH0KXTfUVedmYj9QTgJJ/e3wnnEODwaarvBxPxr10lPtVs49I/9cYC5Akyas
	 uPLQ/j27vJZnRURbzV1JK1bKVghdiVTQnXxOrKay6ZdcLD/ZdGXU3omuV+LJ0n8/r2
	 ovuNQkcafW9aW/i4l8UJDWKAnRY44ZkMAhF9vksI8yUhDxtNiSzvUFQUSAVq9G5lXY
	 UbSGVV5WTBi6zLmCFsvosBqvwlVELkSIB15LhAWflIv3IZiB6bF/5jw/e1K8jk8uZs
	 Ie4+GytMu8QJ0OqG1gBc+3/tBNRgis+tYXpQJ+6kAAOcYoyzL0Qhg6hBoMZqpCjMmK
	 YNuVvDKVN9SZw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6A490408AC;
	Sat,  5 Dec 2026 18:02:58 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 8EFC02C7
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 18:02:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 75590400BD
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 18:02:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Q-eUH-O9b3wV for <buildroot@buildroot.org>;
 Sat,  5 Dec 2026 18:02:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 96A63400AB
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=62.149.156.42
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.42;
 helo=smtpcmd0642.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=cnzs8ZjJ
Received: from smtpcmd0642.aruba.it (smtpcmd0642.aruba.it [62.149.156.42])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 96A63400AB
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 18:02:52 +0000 (UTC)
Received: from localhost.localdomain ([87.20.76.210])
 by Aruba SMTP with ESMTPSA
 id Zu5vxP1XJNNN9Zu5yxnSOI; Sat, 05 Dec 2026 19:02:50 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796493770; bh=pL+FtSb4qddwuXKLzwUGk1okrnG0NEIFa74rCQokJI0=;
 h=From:To:Subject:Date:MIME-Version;
 b=cnzs8ZjJiJnYcwhAvMdKptiTGc8jw6LfrpCjH4vCSrB5/HSgaxozAUauGWHhrQps7
 aLVAT+0p0XBaiqFMB1AAUOWiGJAUhJKKQoC12WsCZUfmBBcBt3VrjIppvcwgokq0zT
 ELxjvspveAnsX6sYa3BxaFdGxpQZM1WhCfWwxv0uJ4/6KNz9Dus4Rf0jhOumJf1a+m
 kEg3ZzV+xGztjkEJD4C/JqpD39GL4qtuEGeeR8NqoOvqGEhmesYL1mD/T3nH96Vwxm
 K0dt/jr+BhYw+ghfxRJ7lh6WLgQFXsEoDGOkuCBzmdC7cXmlQibu3I3FIwurKov14B
 G4NUc+7JMFvrA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Bernd Kuhls <bernd@kuhls.net>
Date: Sat,  5 Dec 2026 19:02:41 +0100
Message-ID: <20261205180247.13158-6-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205180247.13158-1-giulio.benetti@benettiengineering.com>
References: <20261205180247.13158-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfNK0LgPdNjgrsruvLFBUV3CPROAvnh6xs4DRZQzUDEHt2yQ0V9cow58rvreBPcL98VfG0VPwcyaVzfzSyPBYXDumTKNum6vIZRPw9iwJgVG/FW8MXhLE
 oCMZlIsaI7o+um6PdeKoS+er2AvRLvzvk8Hf3l3PSP0bOSqBG6W3JzLpJSJhrw2ptZWiTaijQBKzXNkAAsl8CtgqGYo/wmL8odngoM+FGuB6+CKZJkSZXdr1
 mJw/z5jTHvgjZyeNnSIEoq8kIdbBOKt2x8dXrSEtdjcqvhPXi9aXkFU0Adfv77AcFvaSIvL07VsQEkrcnXBt5w==
Subject: [Buildroot] [PATCH 6/9] package/rsync: fix static build with libidn2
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On static builds configure fails to link with libidn2 since its own
dependencies, like libunistring, are not passed to the linker:

checking for library containing idn2_lookup_ul... no
- Failed to find idn2_lookup_ul function in idn2 lib.

Retrieve the libraries to link with from pkg-config to fix the build
failure.

Fixes:
https://autobuild.buildroot.org/results/c6b/c6b69e8f286ddf68285ab51eb22e97f4bb05ae4b/

Assisted-By: Claude Opus 5.5
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/rsync/rsync.mk | 1 +
 1 file changed, 1 insertion(+)

diff --git a/package/rsync/rsync.mk b/package/rsync/rsync.mk
index 29250e928f..b0932f3d6c 100644
--- a/package/rsync/rsync.mk
+++ b/package/rsync/rsync.mk
@@ -36,6 +36,7 @@ endif
 
 ifeq ($(BR2_PACKAGE_LIBIDN2),y)
 RSYNC_CONF_OPTS += --enable-idn
+RSYNC_CONF_ENV += LIBS="`$(PKG_CONFIG_HOST_BINARY) --libs libidn2`"
 RSYNC_DEPENDENCIES += libidn2
 else
 RSYNC_CONF_OPTS += --disable-idn
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
