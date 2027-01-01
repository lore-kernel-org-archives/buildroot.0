Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F227606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 15:27:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=FtikphJb
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4164A80C46;
	Fri,  1 Jan 2027 15:27:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id a6B0BKvL_U_9; Fri,  1 Jan 2027 15:27:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 42F7080C2A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798817247;
	b=lR0aG3oyChsr7QSYSvRQplh/9kXju+S3H9OwoMB6EnQ+TBwmInLLyqlBBPWJ7ROOFUC1
	 FeAJsKl2lckkuoM6JPe//0LrUVYEVeOQUO2HtGSaxvSICWUNeqjdUN1WDUJqLhd6D6Gl1
	 R5sZfpgTb9A9O+sRGmzCCvClXT27W1YhHOEAV3VaRaRgk4u/plwT/gqrJMFVXw8qIdA9t
	 lv2M0ijjbBTVrVc5FPPRp3dyZE43adXa8C1J5LzPQA5aFyBoDF/oXac/TEvbvSeqhwc5e
	 UjPbGl1A9e+k6EWJo2GgL1+D3MRFAQ9fVQHniYl2iAoNHfRNI9YNL2gzChWVzFiaq3w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798817247;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=QzAB8klxI0BBgcRwtm1h4l4s9YYxy/doa//xs0m/ZNo=;
	b=OZh4PO/NgJZwXiEU/2Op/C6VrojMtAr+05LNKbynpVWl//mTnw+rJ7cNJiShpWEP3iBQ
	 a9YpHfKNaQ/U3O5V/6Rbl5OkFexfrLtohriO4EF+UEcvFo5lBsp7LUhRli1ahVUkjfv/v
	 84uq2vq5rs4oS8f8X8xGZFtRpGk231wwa5KPCKu5xWAc37uPZo9uxZgQ8CdEF+lc5Lt0w
	 nbfe2G2IeHin4neQNKF44P79jvI58hHIolZ0qmZjQWEq8lY6GkJ5SLTW3po1pGXsU7nNx
	 f7nybKCRoMldzAXNntOlgwAFnu6iNFK1/CkXmTZvu/6vPrsRxPCEyUYjuLllTnud3PQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798817247;
	bh=QzAB8klxI0BBgcRwtm1h4l4s9YYxy/doa//xs0m/ZNo=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=FtikphJbCEjLEFa4fB/M429pqBs1ZJMQMw7NpL+bihjm7KGtSzvKZWVVWC5bTpXsL
	 glBDGojjFNqJV2q34mdMxXhmwiTDuDkJC1u32j2KKAkNjjl7kNBcZ5j1mHCKOgbDK/
	 HdqpHumRaWmGjMi16yaQ5w1OUy9lzcPuDzVctvNbqb8RPlFh+eS73qeKLoLz43IoQN
	 uDJzcdU44Z10KwvsXBA87ZP8xAnW4VYuYwkHkbDu6uL0Pl4guqZed4UHoCn+NKl1F5
	 54ObUzJer9C2yLeTHkmtjpDyLARbMKRY7LvMjh2OMv0EAnmJz4kiLOuxuxuE7pATo3
	 WWNtiHyR7js7g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 42F7080C2A;
	Fri,  1 Jan 2027 15:27:27 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id A4F54960
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 15:27:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A1ECA408E3
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 15:27:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pYGww9lN2lbm for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 15:27:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org A1F5A408A1
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A1F5A408A1
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 15:27:23 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 454EBC63441;
 Fri,  1 Jan 2027 15:27:20 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 370BE608D0;
 Fri,  1 Jan 2027 15:27:21 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 01F3D11550051; Fri, 01 Jan 2027 16:27:19 +0100 (CET)
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Daniel Price <daniel.price@gmail.com>, Martin Bark <martin@barkynet.com>,
 Thomas Perale <thomas.perale@mind.be>
Date: Fri,  1 Jan 2027 16:27:09 +0100
Message-ID: <20270101152711.1163767-3-thomas.petazzoni@bootlin.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270101152711.1163767-1-thomas.petazzoni@bootlin.com>
References: <20270101152711.1163767-1-thomas.petazzoni@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
Subject: [Buildroot] [PATCH 3/3] package/nodejs: fix build with low
 optimization levels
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Node.js/V8 and its bundled dependencies use always_inline functions such
as HeapAllocator::AllocateRaw. When Buildroot is configured with
BR2_OPTIMIZE_0, BR2_OPTIMIZE_1 or BR2_OPTIMIZE_G, TARGET_CFLAGS/CXXFLAGS
pass -O0, -O1 or -Og to the compiler, which overrides the -O3 flags set
by Node's gyp files. GCC then refuses to inline those functions and the
build fails with:

  error: inlining failed in call to 'always_inline' '...': function not considered for inlining

Building at -O1 is not sufficient either: GCC 15 still fails to inline
ada::unicode::is_forbidden_host_code_point() through an indirect call,
failing with "indirect function call with a yet undetermined callee".

Append -O2 to CFLAGS and CXXFLAGS when optimization is disabled or set
below -O2, so that all always_inline functions are inlined.

This issue is also present in the nodejs-src 22.13.1 version used in the
2025.02.x branch.

Fixes: https://autobuild.buildroot.org/results/8b13c6389398e6a840c9548295c8ccd8e88e9724/
Fixes: https://autobuild.buildroot.org/results/05c03bba5fd194621933506a16d0879f8cb058d9/
Assisted-by: DeepSeek Flash Latest
Signed-off-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
---
 package/nodejs/nodejs-src/nodejs-src.mk | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/package/nodejs/nodejs-src/nodejs-src.mk b/package/nodejs/nodejs-src/nodejs-src.mk
index bae6185518..8414e63818 100644
--- a/package/nodejs/nodejs-src/nodejs-src.mk
+++ b/package/nodejs/nodejs-src/nodejs-src.mk
@@ -53,8 +53,19 @@ HOST_NODEJS_SRC_MAKE_OPTS = \
 	PATH=$(@D)/bin:$(BR_PATH) \
 	JOBS=$(PARALLEL_JOBS)
 
+# V8 and its bundled dependencies use always_inline functions, which
+# GCC refuses to inline when building with -O0, -O1 or -Og.
+NODEJS_SRC_CFLAGS = $(TARGET_CFLAGS)
+NODEJS_SRC_CXXFLAGS = $(TARGET_CXXFLAGS)
+ifeq ($(BR2_OPTIMIZE_0)$(BR2_OPTIMIZE_1)$(BR2_OPTIMIZE_G),y)
+NODEJS_SRC_CFLAGS += -O2
+NODEJS_SRC_CXXFLAGS += -O2
+endif
+
 NODEJS_SRC_CONF_ENV = \
 	$(TARGET_CONFIGURE_OPTS) \
+	CFLAGS="$(NODEJS_SRC_CFLAGS)" \
+	CXXFLAGS="$(NODEJS_SRC_CXXFLAGS)" \
 	PATH=$(@D)/bin:$(BR_PATH) \
 	LDFLAGS="$(NODEJS_SRC_LDFLAGS)" \
 	LD="$(TARGET_CXX)"
-- 
2.98.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
