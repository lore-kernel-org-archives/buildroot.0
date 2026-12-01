Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33F55606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 00:20:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=h+hsiMLO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dGDHOoHL
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0839A80F75;
	Tue,  1 Dec 2026 00:20:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ULqRdUu5mDZP; Tue,  1 Dec 2026 00:20:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2A91C80F7D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796084451;
	b=mbZjgbZqjFb/b0wEjZzMRzuD59y2Aj4GAgkKByZHZVqL9dNckdpg01TtekpUOcIOYfL+
	 rUcMA0LIniKBtEF7AICBwpAgMwBi5IYNsV8oZxF4OyU0oAtSKtEaM2yhSlpR6fFnZkbfW
	 tQdiwcbih/h3yPQTqbK6TNGHCM/BTKT5ssDblhYiXhEB7WcSlqrgoVdFWkqNkbUoMNCeH
	 VmCIsZQssaUikqsqZyBzOYozS0FZcYFNT2buZSQUV3QVNqcElnhBr7BzYX8QM2P6w2ztR
	 4VBBQIVu04sSst/Cr/SDg1BPNvtsAS1QpTRLdbSK91FPyLRtrdpe086WqGYspoLLk/g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796084451;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=gAYDspsQs+ksbcdGm82JPocIiNZz5PgciyxPOxpsX2g=;
	b=aIP/JOqOGhBKe0mYbnlY45Us/i6fU47KOHRdsH9Pf5xFj9qvi5IrVzBa42IFEGnmj+IJ
	 X5bUnQaNsl6TEMhuvBKcL3Nc03Qf/vSIzyiu2rOgcaTdDXj2ENEtdmooCfgsMuqUXEzIh
	 nZ6i3h82J4MLXaOGynH7xpscwLGQABWdiRRJJKjUm/jKmu6GzsE0XNggBkn8iynLYjeQw
	 fswSm/b+3Jg0zUZDR8syRMJo4cgsixU0E3v5KrVKcsrQ4HuK7XEY+Ra1+ahQ3v8JUy58w
	 AKFGfiNWS4MJDk9JEPVUdSr0rqeMG+EW1pl5pkzZC5n8DRgWuZFlCC9aJpYerrfpTZw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796084451;
	bh=gAYDspsQs+ksbcdGm82JPocIiNZz5PgciyxPOxpsX2g=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=h+hsiMLOXcmc/ESdKJd+fhYcPZ5Msqnb+hPkfhxTgG+BFxOAJsegKXYBme8Lmbw4Z
	 2NNXsOVoNBOEQfya3nYj3sN4RpKv1mvCBUXB0VIguzKBSu88UlWy+5yMXFZ2fZMfTv
	 DpKmJTY+7jKW6qkOWK1nnQs3bwwICEKlTtWcn8dUMXNk97J0zK/UVZ12/6/+EjjTAq
	 veqa9rZugnWcJz9KNl4XSuSeWA2PtHZzAc+fDtffUcXGO8GP7b2+PFEmIo2tshis0A
	 YLKYpNTAi/gqA0AR5m9aR4MuXwbNTUjZLlUDj6q/VKM9Oyl9fGt4j4M4EH0mw/ZTBz
	 JItwoxZHecPzA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2A91C80F7D;
	Tue,  1 Dec 2026 00:20:51 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4871B325
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 00:20:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3A49440079
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 00:20:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fROMwsjRON4d for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 00:20:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 4D76540349
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c31"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c31; helo=mail-oo1-xc31.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=dGDHOoHL
Received: from mail-oo1-xc31.google.com (mail-oo1-xc31.google.com
 [IPv6:2607:f8b0:4864:20::c31])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4D76540349
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 00:20:47 +0000 (UTC)
Received: by mail-oo1-xc31.google.com with SMTP id
 006d021491bc7-716b58a4365so6230935eaf.3
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 16:20:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796084447; x=1796689247; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=WJ8HUu7u6ua16nPCdpDIRbp+eDyR1/g36/b3FHkgqrs=;
 b=dGDHOoHLfX8Nn2Gn5Cc0c3mYw5XxIrLNEAU8n8jR0RftuwdKDco1F+8D57nJUmKByY
 qyC8aTRJw/WAfdFIaOW8YoJWb9BM42dxcshYEESqpprU6XvBxacRhPP8h3lS2TPSEWaK
 26fg6hcQ4MovA7tcxTIYl1+YxzhlGtL7gPT2UUmLWvWwsE8dDdGV7PI2EiSa6egiE4EG
 9/ZkF4/AHAMirnXyt46ySlFSUtebolmOEErU3o5D3Ss3c/UMoR2Q0hkAemi/swpaZApp
 BE38a1a+a4tb/44MjNTT25b5wiKdrxl3kYaAEhEXF2Tw/219xs1tRE1GJf9QK9WTsM44
 Hs7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796084447; x=1796689247;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WJ8HUu7u6ua16nPCdpDIRbp+eDyR1/g36/b3FHkgqrs=;
 b=z9QJtU6Sg5aeVsC60kMep58jHdGIwTnjdmqDhGDecaowNCMyGQzz4h8ZFQ9X5u3qBJ
 SMZFqW2Oprolf7SUHS6psRrKZjIAAFXqvB/1r9qxLss0Xgm+LEggVJAe3XO0X9hBGKVm
 wOeXEVIi3gVvFOdOXFa/qlGgrIUGmp0RVUAynBOOhtj+128EEnzoC3VHU+GoqP8QboIk
 9s/YutWBMUcg7dCjh4vtCSPydPRl4oqBtfSP6Tut3/x/N51Bn7XGOH4o5+fgxnGiH/0v
 DKCObebCIDVDLxcLyETOAfgOLhs10gm7bhw5p1Kzm/kzn9JmOOgfYBiUo1JgWKP4FLFZ
 +AoQ==
X-Gm-Message-State: APuU4Z/dDmEMi63iufPJ3QYIT+wQOQVkVq9c5HTxu0ESYNp3JzMrzLy4
 oPn5JplnbyyAw3HkJZRp8HS5YvURrzCLtdYS4IklpNNC15KSeACxu6RxWgxtXQor
X-Gm-Gg: AZFdTZfDsPfOxDDPB5vcAyCXne+yk0qxNVGQ94WF63OPw4Z3GzEE3uJuDoepwUlnF2u
 5nkjZq4aGUH2wR2RC316S2CTagXCHLZac/en3o/gAyANY6X1QA+SYsmv6hc9b1wTkCRw14ZrYTe
 48rVKexSufdXX4oD6TqKcPMIlfhdHExIniqwLjnxs+5AreAaqF1cjpsvB4Lg23obVztz8OTvqyV
 cmj1csRj+4HS7MzKh7FvCaTHl5l1Z7r5+39rLZmdDv6dsdCK3H5DFqklnJChsxTCqHrgv8CT4ds
 GayfeGSux3nlUnbNUbnFwX9KQ8Jc+jtbI83CAgOtDYuNifbnZfEps6VK1tQYNPumQwKivqj/yKv
 DPf9wjnn4zhSFSdDDGTISWrqmtplqGrAv3Oqg9/ZVDmWvS/42C0c6q9dXQgM87oEgYA3S7Ij6kR
 jc+GwBSsUN/TH09VSektry0tzOWkrUsvbXYwh2qqrVXNr5CNDKCiD+gsj8qKQA9VlzaDjcS6f7J
 4aeOuWwGMKIR1H2jNrDMzZvqrHFSYPuaQEUPamFDRiOVdLbKWWw5uicRWq0ns+W6EGErw9jt0n6
 geB/uKWvKw6H804c5WJ2v7VfmXIX2a6HLg79PNDJ7itva+atDnVDuAnzwtVx1QZcfNnctTqyto6
 ApMbS3GZRvGcgYRJscEWyNdhUf6EYHEEShJzwyjmb68M1sunED8EWbBtIfpQl+UUVbuhXxfvoq2
 yyln5eQNQW4HMnLtaHTBDdPUlC1/I1+kQHVlwU9w/mDkWwmTcVuJHpBxpfdQH3iF4P41wsXeo1r
 85d
X-Received: by 2002:a05:6820:16ac:b0:71a:de3e:e334 with SMTP id
 006d021491bc7-71b3940043fmr31651129eaf.16.1796084446971; 
 Mon, 30 Nov 2026 16:20:46 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71b38015c51sm23726743eaf.3.2026.11.30.16.20.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 16:20:46 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 17:20:08 -0700
Message-ID: <20261201002025.1461003-12-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-tornado: security bump to
 version 6.6.1
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fix CVE-2026-126347: the open redirect check in RedirectHandler did
not cover all redirect paths.

https://github.com/tornadoweb/tornado/security/advisories/GHSA-5cjw-f85j-cv6r

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-tornado/python-tornado.hash | 4 ++--
 package/python-tornado/python-tornado.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-tornado/python-tornado.hash b/package/python-tornado/python-tornado.hash
index fcb8a26d67..de99507111 100644
--- a/package/python-tornado/python-tornado.hash
+++ b/package/python-tornado/python-tornado.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/tornado/json
-md5  2c34bf303447660611db3086cb66ba5f  tornado-6.6.tar.gz
-sha256  34c4aa916d7f2b2d5cadee2c6850f5a4a7f3d688cbf58399ea9bd3057af4abd5  tornado-6.6.tar.gz
+md5  850fe7cdf146289e986315f5daec9be2  tornado-6.6.1.tar.gz
+sha256  28e6311402af59c8b02e3fa0f5e7d8eb465b25081381803b127d97e6a4395d5a  tornado-6.6.1.tar.gz
 # Locally computed sha256 checksums
 sha256  cfc7749b96f63bd31c3c42b5c471bf756814053e847c10f3eb003417bc523d30  LICENSE
diff --git a/package/python-tornado/python-tornado.mk b/package/python-tornado/python-tornado.mk
index a57e274b8c..e0b030d4f3 100644
--- a/package/python-tornado/python-tornado.mk
+++ b/package/python-tornado/python-tornado.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_TORNADO_VERSION = 6.6
+PYTHON_TORNADO_VERSION = 6.6.1
 PYTHON_TORNADO_SOURCE = tornado-$(PYTHON_TORNADO_VERSION).tar.gz
-PYTHON_TORNADO_SITE = https://files.pythonhosted.org/packages/d0/02/5f549b1ad5da6267ed1e1fac2eef69257b1979cc812497002499b7895ff9
+PYTHON_TORNADO_SITE = https://files.pythonhosted.org/packages/64/2b/8ff2b41620cbba0eeb0862fed21dcaa5a2ad36c6dd9bb465f9ff7a147be2
 PYTHON_TORNADO_LICENSE = Apache-2.0
 PYTHON_TORNADO_LICENSE_FILES = LICENSE
 PYTHON_TORNADO_CPE_ID_VENDOR = tornadoweb
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
