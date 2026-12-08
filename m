Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB190606A32D
	for <buildroot@archiver.kernel.org>; Tue,  8 Dec 2026 06:42:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=EwIIVtV9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=SX7j+iz/
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A7C2660A88;
	Tue,  8 Dec 2026 06:42:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id e4YRnCJfiGpn; Tue,  8 Dec 2026 06:42:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B713460808
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796712157;
	b=FcqsSwbPwS/l9svtPcJ1Zn18OXzxdmWsioNirMga3HJb4cvreKPrKs9mgAAwmt2c3wM8
	 TEzczl6Hjp2iv6adwXrIsgVaSdNaL55eYUriecJz70/yKSQDD45cDv5GFRttIwLpSOx8f
	 Sv73O/6+SgEDt6J7BLpxcgN101yyZCPVqHAmwDkIcaAayEgNAXub3HKR5heTZlF9QGSDM
	 0CXm8wriPbzT8b/wkMa2WXn+Cixr1xmVnIiKs381uJ+FsCX1CtDENePFPQjc/vjPn8JUT
	 PcMZ6QjZs047ezitA9o49HN/PrrTNNXGFHE1bDdjCMxyWWa0MNp6Hyg/QdLeXzGjP6g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796712157;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=fKDOPg+zkosxhcYGQ853/0JVsLA43MpZCIVxm4V3024=;
	b=jqUV5MaUvvbAtYg41+BRTEBBueex2PljfoMwN8f1xKmc3eSFS0qEOm8uK3IPDcnM/yRM
	 w0+G0U5+ObXBk8isxPSGTFpxO20k2u17fIOM9em56EcZ15jTVlGtZiy3UT9hf2CGLokIF
	 ozcrTsdNzGzNJ3DbvOUSFpwup7cJjdcmKx4VR7Y76uocoNGv0INsb0NlUBY7qtwUAksBn
	 mNnOP7iJsVbKU7/4i9ojxhfaekgGWLJ8tftl6D7kfsj7OPB0v/oYcgj/zgD1ZkUASb3Kf
	 Lar6L+hYMyki2VkyfLs/t9VLcruz6lj1k3b34rYOT2I0T3JYFaN1yUQV13UjSY9faUA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796712157;
	bh=fKDOPg+zkosxhcYGQ853/0JVsLA43MpZCIVxm4V3024=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=EwIIVtV9PacfvPh4U7se0gP5YCu9GfWDEBL/nBEaZZwhd8JvQ/5DRPqIEjts3Tg0I
	 nV7LMH8LTVfZtYOMMkuDTdL+dfTVfbSUMPcqLi0RHvl455ahAYHxjWFiC/gjM2GlmH
	 xa5mJ7a17ydFEXzELtvueHPHLGD9FG/w2QkqJYh3nohek5bbx4xg40Hk98cAd8Gy9v
	 ITSG+dY1pKvE4exdkub96OqN585JP6ylaVXVbk7wCGcS5mdihVnZcVitRFY1b64E7P
	 zI0RoyMbBKlMm521H6j1SUS+jM/GUVu5njFAwCTvh2D+gAsmTEnLVGIzSn0chWgZID
	 ZUNgHfdUP23xQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B713460808;
	Tue,  8 Dec 2026 06:42:37 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1DEAC1BF
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 06:42:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id F2CEA406BA
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 06:42:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fRtbLplSmgGh for <buildroot@buildroot.org>;
 Tue,  8 Dec 2026 06:42:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B63A1406A1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256
 header.s=kas202611250045 header.b=SX7j+iz/
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B63A1406A1
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 06:42:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1796712152;
 bh=1XqJqVlXk9+EoH/43MZZQPiVrPmSZRbK9Hy436hBZ+Q=;
 h=From:To:Subject:Date:From;
 b=SX7j+iz/AnbSJpD5pLuI33CdvqQde42eextAvkdFL6OLE0SF19pGBZjpMMOfgpvko
 7xXzsDMTDuE0XUOnzzBi7HllJMZSI3F8qRvR6YTB56aFmDjconBkbStvtPFUhNds3u
 CZVLT5V+8KXlHj/goa2pWF0ki2XQuBBor3PPEWbqj7yKD8C5Ok2K5eXkjlMDPlP5QR
 1Pe+YxhZeVYFqVv4WTmGFLZCAVuC0J26OttFMrwL0in8iHz58P/XLJ3YuIpzcL5Hpd
 HJF/xR7Ytd9575gu2Pcp1rCAV1FXVzGwi1yG+d4aqY/k6c7YweYDUj2m48E+SYfrzx
 4nOc5n+/e3G8Q==
X-KAS-Sym: v3:f51bdf72230551df:cWrWXsRJ9MXHl7NLLFUs3HyxT4czH9QT257eqWKO9JDnN
 +56JK5o8ffiKF1NsRf9eQPkT/Mim3HHGXvzrxeqGZaoISK3tn6hcR+HklsVzAfQ2cx3DL47RuW8
 LFBzQ7cO8ahIqxWbTczbhAQ9ih5agqkT8pyHBJJwQWU559cTxTdUNGcLAzohw+1xsj5l7nrnlCH
 JYQ9xpKv6mLLxl6eY9opZvhZPeLKAVw47yUcSZquTWnY/S9vF6IwzWIVb65xHcTLTg9Ze8LVpGN
 0dF0E1UWUzoSiEzanOT9K/V5J3VeVYKrCcUnpFHLeYQUEI3zxZzQdW/K2SeiRmRDmGoVJsYw==:
 XZ8X3JcPe6PM9MnBKHma2uyAwg3Ik2xgW5AGLOLk/I9CbE962HvTFP80DgpCFiJAblTPDoSqzzq
 x3ja9brDzdWgqRUvCulccl/n6szrBEBw4Kxlz9H16ZB9OWPRWOF/hq4O6tZzw7HuYcZjVQbbIRx
 s53iQ8FffDdimz27VCm6z20cTwomQn++73WFYkNfwJebdbk7hH0GWZ6Ly0c1VOQSDq6jbNhNOIw
 rzCVMw+UL0k121yqgCCQvilLpaYHWW5jccppVQj1povT+d5wSvOWBlFK18Zu7mweTsZxkT0vKfE
 Wqu0IGUl94dXtZNDGGjrdsxMtGScUcfOrh8I94Fm0Pr7l5VxUd7Na24T/N8gRu5pFh1k2VgkS3n
 gpddkAhSI/lzAq81gk/8kfhLaw1N8Z/G/hqJgUmw27yCQz7UGjIYkp96qOp39mDW+FZsjc7mWmO
 BOGu76/TW+ebUJnH/6OnsMm7l9bE+Ag1lwOegtEUHmKDUnU7kusrYsx4nJUqbUH7bd7BG1COUcb
 7Zr8IzajA0uxngZh2rKk/5kfMJnbN3bMz+5znfeBUVsTFmnqEic88tWySuJQKvVslR/Fzh1hn+I
 kA==
Received: from fli4l.lan.fli4l (p54a1b160.dip0.t-ipconnect.de [84.161.177.96])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 7E46DA4C5991
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 07:42:32 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:49038)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xaouG-000000004Mm-28Eq
 for buildroot@buildroot.org; Tue, 08 Dec 2026 07:42:32 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Tue,  8 Dec 2026 07:42:32 +0100
Message-ID: <20261208064232.54542-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: /
Subject: [Buildroot] [PATCH 1/1] package/sqlite: bump version to 3.55.0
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://sqlite.org/releaselog/3_55_0.html

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
Gitlab pipelines passed:
https://gitlab.com/bkuhls/buildroot/-/commits/e003a86d2947e29bd7bcda2648f844ede1d1011f

 package/sqlite/sqlite.hash | 2 +-
 package/sqlite/sqlite.mk   | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/sqlite/sqlite.hash b/package/sqlite/sqlite.hash
index 80f1a5bad1..804f09f1d9 100644
--- a/package/sqlite/sqlite.hash
+++ b/package/sqlite/sqlite.hash
@@ -1,3 +1,3 @@
 # Locally computed
-sha256  926ef8d3eab93fbf6e06011901273eec076b25594a4e1cdadd50c987f4f6d64e  sqlite-autoconf-3540100.tar.gz
+sha256  1d9c4569215c99f8e8e1c4a8aa405a89105de45bb1ce010a6bfba9dfa74049e8  sqlite-autoconf-3550000.tar.gz
 sha256  66e056b6e8687f32af30d5187611b98b12a8f46f07aaf62f43585f276e8f0ac9  tea/license.terms
diff --git a/package/sqlite/sqlite.mk b/package/sqlite/sqlite.mk
index f77233bc6a..3e13ff40c4 100644
--- a/package/sqlite/sqlite.mk
+++ b/package/sqlite/sqlite.mk
@@ -4,8 +4,8 @@
 #
 ################################################################################
 
-SQLITE_VERSION = 3.54.1
-SQLITE_TAR_VERSION = 3540100
+SQLITE_VERSION = 3.55.0
+SQLITE_TAR_VERSION = 3550000
 SQLITE_SOURCE = sqlite-autoconf-$(SQLITE_TAR_VERSION).tar.gz
 SQLITE_SITE = https://www.sqlite.org/2026
 SQLITE_LICENSE = blessing
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
