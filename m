Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3DA7606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 16:26:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jRQgJULL
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B38EF60618;
	Fri,  1 Jan 2027 16:26:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uYdRGWtKm0P8; Fri,  1 Jan 2027 16:26:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org A41036074F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798820814;
	b=k0D7ZcOA2CIP6lcXwxMjoAj4yrwwFX3Zd5T9Q0PoPKTxB4FDqV5Eru2UdG3A9pl418av
	 y9CdzA+m+81sbjdipf+5OI7W5XnbqJnEJwrUw/1MiHe9mKPJWmHx7KyX/A2k1N5eL5/Am
	 WruX7xTdnYjkhr5xJhR2HKmgG5nmuPf/DCe4MpUeM7RRCYxqYtslDs2R04IaOP6OOw1zy
	 +XOJlrMTMSxpJpk26oGuWvcjuhmyz8bWh/GRMF1twBNEWuG8w+yo8OJ7YUzuj/0dZ3Jt/
	 cX7wQL4greYOaK4+nTvy0E6/uns4n34xqOoqQD4pRHo6lCACA8QepYHlCRaL4RLvspw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798820814;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-Last-TLS-Session-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Type:Content-Transfer-Encoding:
	 Errors-To:Sender;
	bh=pEQogaBJo8Wu6BeYTh2zP9nz0LzVWQ/3bfDzRwQfLAE=;
	b=ZhwSlowvxND+ADdUeVs1taUWXkOynNrWi9CpYY3EJpwO9F+0u4w44Ti5Mmz7ztnIXJeo
	 6bQkNn14C05iuVKUMC+wBnqQP7Hry5WW6cZ95JsYNZMeOLxkvwZAjH/R79czzNejrnBg5
	 hT9yhqUOU6tEJQXCuti9F1elEgDBYGPPxccg+hQ+Oa7d9A8ptd+elWUE2347dDqyr0sFh
	 8SbYmBLdWUk1OqnvRywUZbkTPkri+Ye2M40YvZH8YmPZfb11tpBvdY0UzZElj5p6jpHL3
	 aZGmVxlhncElHbZUwJ3RLh/4PaDf5vcnOxYvDxgvu/dOf6A/a7PfaRO1AQfGzxY0E+Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798820814;
	bh=pEQogaBJo8Wu6BeYTh2zP9nz0LzVWQ/3bfDzRwQfLAE=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=jRQgJULLtHMD9/QlR6ku0FgLxy3yFL6LpEL1dMa9PYwHUrv3quLqmOpPYj7aTJBTd
	 RsVzzNL2ji9GWLpx3ZrFgqHqMm+eJIP+mEIGVhbgDGjGz5XoBY+TVao5X8NOTmDjAX
	 QqCI6nLz5giDeu/ruSNjGLCchF51sK/T3HYtXYR4r71RKBJsJJJzai7v97FVHBVIsL
	 OZtKIlkWTp5sHb28uImULVumGeT9EKD5mtW3Lb1rjgviqvFPcVvt7DXFA6/p25Tibz
	 EbMEL3DI5st8hkANg0edtysdzLyKfevLUxHFZgmMRbjRIB6ZwNtfg33Kf1/NVNkbjQ
	 4hEmdVqwGiiYg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A41036074F;
	Fri,  1 Jan 2027 16:26:54 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 62C62106
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 16:26:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 543156074F
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 16:26:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uo_tywcUiv0o for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 16:26:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 5769560618
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5769560618
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 16:26:50 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 106401A03BB;
 Fri,  1 Jan 2027 16:26:48 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id D0CC2608D0;
 Fri,  1 Jan 2027 16:26:47 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id B0A6811550051; Fri, 01 Jan 2027 17:26:45 +0100 (CET)
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Daniel Price <daniel.price@gmail.com>, Martin Bark <martin@barkynet.com>,
 Thomas Perale <thomas.perale@mind.be>
Date: Fri,  1 Jan 2027 17:26:42 +0100
Message-ID: <20270101162643.1284306-1-thomas.petazzoni@bootlin.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
Subject: [Buildroot] [PATCH] package/nodejs: security bump to v22.24.0
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Petazzoni via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is a security release. For more information about the release, see:
 - https://nodejs.org/en/blog/release/v22.24.0
 - https://github.com/nodejs/node/releases/tag/v22.24.0
 - https://nodejs.org/en/blog/vulnerability/december-2026-security-releases
 - https://github.com/nodejs/node/blob/main/doc/changelogs/CHANGELOG_V22.md#22.24.0

Notable non-security changes:
 - deps: update openssl to 3.5.10
 - deps: update undici to 6.29.2
 - deps: update llhttp to 9.5.0
 - deps: update corepack to 0.37.0
 - deps: update minimatch to 10.2.6
 - deps: update simdjson to 5.3.0
 - deps: update zstd to 1.6.0
 - deps: update nbytes to 0.1.5
 - http2: send deferred RST_STREAM on stream destroy
 - src: fix build with --shared-brotli

It fixes the following vulnerabilities:
 - CVE-2026-143941: http2: keep FileHandle alive during in-flight reads - High
 - CVE-2026-143942: tls: reset authorized when renegotiating - High
 - CVE-2026-143943: tls: handle bracketed IPv6 server identities - High
 - CVE-2026-143948: crypto: avoid prompts when parsing public PEM - High
 - CVE-2026-143884: http2: detect termination after GOAWAY is sent - Medium
 - CVE-2026-143936: http2: retain inbound DATA memory until consumed - Medium
 - CVE-2026-143937: tls: disable resumption for PSK servers with no session id context - Medium
 - CVE-2026-143938: tls: treat an explicit empty ca list as own trust store - Medium
 - CVE-2026-143940: tls: apply crl of a certificate-less context - Medium
 - CVE-2026-143947: tls: harden external sessions with SNI binding - Medium
 - CVE-2026-144275: http: redact credentials in unparsable proxy URLs - Medium
 - CVE-2026-144276: https: prevent per-request identity check reuse - Medium
 - CVE-2026-144277: tls: only resume authorized client sessions under verification - Medium
 - CVE-2026-144283: tls,http,http2: stop dispatching on destroyed sockets - Medium
 - CVE-2026-123873: permission: check heap snapshot destination - Low

Assisted-by: DeepSeek Flash Latest
Signed-off-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
---
 package/nodejs/nodejs.hash | 12 ++++++------
 package/nodejs/nodejs.mk   |  2 +-
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/package/nodejs/nodejs.hash b/package/nodejs/nodejs.hash
index 8f76b8ad95..c3c874859f 100644
--- a/package/nodejs/nodejs.hash
+++ b/package/nodejs/nodejs.hash
@@ -1,9 +1,9 @@
-# From https://nodejs.org/dist/v22.23.5/SHASUMS256.txt.asc
-sha256  2babb9eb5264860d540849f4b064a6fbdebcdc323657d9d382ce23d313fd5e09  node-v22.23.5-linux-arm64.tar.xz
-sha256  1c3e15d38e4cafbbf74377ac070cd9d7e0418c673e1f6332f38f1d4762a699f9  node-v22.23.5-linux-armv7l.tar.xz
-sha256  578bc696ade54f85439f6fdd5bd7695c2dea40d307565f573b9ea6ad7b1e5615  node-v22.23.5-linux-ppc64le.tar.xz
-sha256  cdeb8670a0c81f51b4dc4ac61919f9b1ad917b304bf8221eb939570663d240f8  node-v22.23.5-linux-x64.tar.xz
-sha256  6cce7c58bf058700c643944903d60a325e8c9ceede1f5c2c088b435f2ada091a  node-v22.23.5.tar.xz
+# From https://nodejs.org/dist/v22.24.0/SHASUMS256.txt.asc
+sha256  2c80687029b236cb3db838be270e061391b6cee0bf32ac9aa303a3f15c405152  node-v22.24.0-linux-arm64.tar.xz
+sha256  94948a384274ed827f2c4cdb0e1c0a903fea0dd115d3b26b7118d40df06c6eb7  node-v22.24.0-linux-armv7l.tar.xz
+sha256  3203ee4dab9ec56bdc61b322156af7b97e0c786eff2585485fdf6fb80d6f3d6c  node-v22.24.0-linux-ppc64le.tar.xz
+sha256  d97f6cf3dcda8aac8401ffc168b0e6b6debb387a10816752e40e4bc88de33fa2  node-v22.24.0-linux-x64.tar.xz
+sha256  96126a642227a60dc2c2b30d8ded771141da9e126903618e6ce2a6ac6d452102  node-v22.24.0.tar.xz
 
 # Locally calculated
 sha256  c738ae413cf561f174e34f6961f8ca458aae2369a73640dda6234c629b98bcc4  LICENSE
diff --git a/package/nodejs/nodejs.mk b/package/nodejs/nodejs.mk
index c617f91b53..f02a60c634 100644
--- a/package/nodejs/nodejs.mk
+++ b/package/nodejs/nodejs.mk
@@ -5,7 +5,7 @@
 ################################################################################
 
 # _VERSION, _SOURCE and _SITE must be kept empty to avoid downloading anything
-NODEJS_COMMON_VERSION = 22.23.5
+NODEJS_COMMON_VERSION = 22.24.0
 NODEJS_COMMON_SOURCE = node-v$(NODEJS_COMMON_VERSION).tar.xz
 NODEJS_COMMON_SITE = https://nodejs.org/dist/v$(NODEJS_COMMON_VERSION)
 
-- 
2.98.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
