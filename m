Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9C53606A321
	for <buildroot@archiver.kernel.org>; Tue, 15 Dec 2026 15:58:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=pVU99g5j
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C8B2E81062;
	Tue, 15 Dec 2026 15:58:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ahyG3voGflpJ; Tue, 15 Dec 2026 15:58:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3D89981094
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797350296;
	b=qpbEjVcTNfI3wCXuByDCUqwuQrclt2EWswsupMWjsojWqRREqIrbx/YSpa318Ib0vN9N
	 QSVEhWylM0otEerHBhkmqpVme0PBYy5/zEoHOjPKczHTTTuY9ajKEsOhMDoyeIoSJWhFO
	 Yd4H8FVA+CDcLCer2Hw80ZI0XTKl7/NwC6DEizTA6D7mcgvTZ2fo4cA4yj1YnrIIfKCbr
	 NR1jIs60ZEuQe3dI8/4X3ImGTWMg/vIJZ+Nq8ZY5YmhfQsrVte3gadigRKTW+Z8BjRQkn
	 SXGEVQDTPD6V/1KrmrKsgmUwipHGKZkc6JwhTNR6Ij5fp1DWXPlB2HQjTuYXPCXuPvA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797350296;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Date:Message-ID:X-Mailer:MIME-Version:X-Last-TLS-Session-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=VnUOecgMxKpNjT/tkLLSb41r5ZCKwcruIJBoi85IG6M=;
	b=seysKtQP+ryqOVYjfgTn+xumZmA+cwd482BNtHgKSjK3vFexesan37/ClZIkot17XHIX
	 Y/D6f+KvqyWqbDVxwFFIk+Vu8ZyAYklPtYzq1Z6p1Fa3cRe0jV5qHeRCQHDjHfaT32kTq
	 eiYdKqUQZx/b//u18yjjZpkcwhUa3IBwnwKEo4LlTVphUldGRu7CEZXwPmQdjyP3jr/XS
	 RfPZDgwdG0LHlvH+JJc7DMYIk/XYwL7YdVavTKw/pS2DzZCJLZsQhonNI6Ko1PbpykXCw
	 MWWbGOjyMr+stly5OTHDYuYyiJoOmPYQYQ7vPO1UETHksQQScUKkbM2WS53hw+cq9zQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797350296;
	bh=VnUOecgMxKpNjT/tkLLSb41r5ZCKwcruIJBoi85IG6M=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:From;
	b=pVU99g5jC4J6NIskOQ6QWi9b0fAluhhthZ8aMZZyIO8utXHhmbqTkL9yMjFoKBqcK
	 gHbNdxTV33PrSp1ZjLHFzFeJWZ2D0DnnH7YdP6a1RGpO+IAoHaKOq2v/SPYeOrtsXJ
	 lXJoNzKRCTHQFkYf55z8hdYyA/hMDdWT9LjajcE3sGx8Mk1nAVUqYGd2LZ3zvCsni7
	 UpjBeNk7z26TKOGxWbmniezYz82PG52ok97OrJeedUvE9Qx3AFKAf2kVGlSC17RD9s
	 sGw8rAM2ir8A4ZXMg6Ry9qKnnfKYumnNHMvMSuNrKJqvGHF2QLRNv8i3PupgdnwkDw
	 mbKmGTt8O+/Mw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3D89981094;
	Tue, 15 Dec 2026 15:58:16 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id ADD6E372
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 15:58:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9277E4043E
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 15:58:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id L7nwb36khOho for <buildroot@buildroot.org>;
 Tue, 15 Dec 2026 15:58:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E9BCC40CEB
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:4f8:1c0c:5073::1; helo=mail.heine.tech;
 envelope-from=buildroot@heine.tech; receiver=<UNKNOWN> 
Received: from mail.heine.tech (mail.heine.tech [IPv6:2a01:4f8:1c0c:5073::1])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E9BCC40CEB
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 15:58:06 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id D5B891814BE; Tue, 15 Dec 2026 16:58:03 +0100 (CET)
To: buildroot@buildroot.org
Date: Tue, 15 Dec 2026 16:57:48 +0100
Message-ID: <20261215155757.737658-1-buildroot@heine.tech>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
Subject: [Buildroot] [PATCH 1/6] package/boost: drop Timer dependency on
 Chrono
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Michael Nosthoff via buildroot <buildroot@buildroot.org>
Reply-To: Michael Nosthoff <buildroot@heine.tech>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since Boost 1.83.0 Timer dropped its dependency on Chrono.
See:
https://www.boost.org/releases/1.83.0/

Signed-off-by: Michael Nosthoff <buildroot@heine.tech>
---
 package/boost/Config.in | 1 -
 1 file changed, 1 deletion(-)

diff --git a/package/boost/Config.in b/package/boost/Config.in
index 55de357beb..e3ff965253 100644
--- a/package/boost/Config.in
+++ b/package/boost/Config.in
@@ -364,7 +364,6 @@ comment "boost-thread needs a toolchain not affected by GCC bug 64735"
 
 config BR2_PACKAGE_BOOST_TIMER
 	bool "boost-timer"
-	select BR2_PACKAGE_BOOST_CHRONO
 	help
 	  Event timer, progress timer, and progress display classes.
 
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
