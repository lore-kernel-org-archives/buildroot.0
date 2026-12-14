Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51EEC606A31D
	for <buildroot@archiver.kernel.org>; Mon, 14 Dec 2026 18:10:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=RdiI590R;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=GyvqkLUl
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 320A880E6F;
	Mon, 14 Dec 2026 18:10:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vRaJMZO7m0Ik; Mon, 14 Dec 2026 18:10:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5B6A880E01
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797271847;
	b=XCQ3Kv+TgP7qu8hSYR2VT+coNc0+PBYKCqpXiaXyjWCB40NsMRcqa5X7wu1hRZRbLrer
	 jb7rtXTpO1UDjzUu8DZ4oUH6bd4QB5YQQ312cyv+r3UX04kOq22Z9vEdzpLSeqa6dGvLi
	 YAnpciqxRKDWtPXRH4wcWSoyiKB4YodL7tHWwHPHZjhavz7+P4IO0UG2aLcgzL+Pb+mHa
	 DTTWkm6oGqUf/zMHqIS9xzSa6IMtTqUWfBQwe+lnBin9wLLEa/AryI7TVEvpkc9TsKIG7
	 4Y5OuVFE9YHzBr3MQy1mlI2fwmQD61lXeHwZEcDTIlEUOVW96K9eCdPKNJLLQPWrutQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797271847;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=K50VjOozPNPQUn924YUcrK/5cd6t6u4qNQK051hAWkw=;
	b=AHz5/MZCGhyj4PbRHKenvKITfJt2LgotXzCJngbINgXFZB9q0/djN9N5w7mEdZJkp0hK
	 OGSuRS2ZQFY8UvBxzbKnqrRotGmBnu/BOThtaqxMPN4D4qhhk4lOmX2baUZ/w6kjmYOIv
	 hsi7Lcxdc0pk5f2zuxccGWvVyphI78UJXmP96MaE2WmgHUjW2ASMR/8p+LOtF7QsY742D
	 miBKvLOY5lMgnub0J/PNDG2nGvdtnasTmVD++Yim7H5LoKMwNdexfd/FdmpoO/okt0z3t
	 yL1qxbOdk0RGuLSChym9TXXZbxVX19yb8yvKsDcAuN/kqxUsWKUJ5HCFoPqKN/Cnlzw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797271847;
	bh=K50VjOozPNPQUn924YUcrK/5cd6t6u4qNQK051hAWkw=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=RdiI590R+PPdJgUFt3xWHuuabFZh67Yom+xY3Y5aFdpmLql4KC/H+ICyHxXX+h0Uz
	 uWON9on9UAQrRayhIUWxNWTyeSso5Wth3bjhuVW4rMb5+l53IdUqcEsKeS09cAXLC1
	 8mEhBWLAVfyf+sr/fqw4USN1JCb8L+X5wYFlbw2G721WyHLn+T4P3hRJfxwAa1eNb9
	 AiLCp4ZaojUP65z2g96zL1CJvBcr9w6t6jv8T6giThVRxCtC3VUWug51vRppburRuB
	 DfVJvvUVvzPWXFqlCFBcZNnGAOsK1HruJxyl0Fs1Hl9v330OaAfbdAcgZOvmnvY40Y
	 AfwcJfoQdFN0w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5B6A880E01;
	Mon, 14 Dec 2026 18:10:47 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 112E74AB
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 18:10:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id EAC4840697
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 18:10:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tRPkDYvRvKVR for <buildroot@buildroot.org>;
 Mon, 14 Dec 2026 18:10:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 629EA40685
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32e; helo=mail-wm1-x32e.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=GyvqkLUl
Received: from mail-wm1-x32e.google.com (mail-wm1-x32e.google.com
 [IPv6:2a00:1450:4864:20::32e])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 629EA40685
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 18:10:43 +0000 (UTC)
Received: by mail-wm1-x32e.google.com with SMTP id
 5b1f17b1804b1-4bd882d75dcso3073915e9.0
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 10:10:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1797271842; x=1797876642;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=fMjZGLZew2/ESd6K9PJULpNOoZ7l7LdJOk8x4sic1OU=;
 b=GyvqkLUligthDmaoPDrPW7mIXWXC8im9KULMaq3R6sjWdbyrszVrAbtMjOWu2FLxB7
 /99OYnoFpfSfBQbkac5CoeemOzA3pD+epkoq6BgcPWPEvzj5Degs2AaBL2HNiO5UD0qa
 RAdCOfv4A2fLBj2QQWI6hqwEJsRTtbjr1DMQg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797271842; x=1797876642;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fMjZGLZew2/ESd6K9PJULpNOoZ7l7LdJOk8x4sic1OU=;
 b=SCmEwBkee1krb8H6qyBV871kJ6bsXT/IJXxxiyobLHC5zcmzx+blLG4a04A6Mf2qoM
 8ysTTWGhOpRUVKKkjHHDR3cuEhuu85IgSKmIl6hUZ5MJPJ09TgjmzAF+vn6dq1oJHius
 60FBi6EOPQLtIqFwSWo5FDmmaF3WmaDZiZW2n2RsjV/ZRjHvHfey5MXFHBt1dKuahBKU
 1X49syKmPgXsVwV0LfJYyftxdYvLylJdAYjFygZZkfBaW2hXvXiipjBy3/hghurVyYF5
 lrjbpvWOFyecSUe5TdrfdKRwGFKE14SdQ31a3i1Yb/0Bu+8GCMkpp24KqJsFIaeUAsUW
 XZzA==
X-Gm-Message-State: APuU4Z+pFkypafGN4aRtfchKAS0TGANaw0BFmpUmYU7CMhXPW5VzCn2u
 OYsE03YX4nWWSfHLGkHZB4RuGEuF1qL5w6WTaL9e9MDg1NhFT8HoxvykxaYMRJxKqlZHoaHHnbX
 MHMPG
X-Gm-Gg: AZFdTZeHDLQOjs97ZULSB6wTQespOU5W8snaesilgCAhb5MZVbPjX/0U3/M5qqswHXV
 5kHL4cgDp3PGrNE36K4DbgaytnLBtaztNd6JFVOeAZ3lIV9tkThgAQ/rERpaIMLSoqjJM7QNyUz
 1ENRiAzRLudog8SYxaCZI1mKYK9LbxVOw6h1H/LcKgm8+2pfZmKYJMTYCoSWjSVTPZ5ecFh+tAx
 wS44lOoF8RYeVn1KMtFwV6jp4d9p6BPpY4aB6PGm4cSH6PrrHn6iTZf76Y/A0J1oV5IRYa5c8e9
 RAjTwb+3c28iQUclZEW2QYXM2/MPYTUQuJ83o8Uw/F7uyoIrUQ148SzI5qn0d4Me+IuQ6wrCbOG
 0ne5Rd4d/kAE11IW/VWFH1dzpLRDH2yHRFqKJ8NYJ1Db0sk+2s0lA1jUv6eO504BpYTo0WvAu/D
 EXcx+kNNtNhKgZ1NM4PLwF0IrI8TgllqRkwfSXLBN43YD5QLPxEmBSlcbsgFfAmFdcHJUSinNCZ
 LigUKyhN++FtKOd1guki3cELYWVlmjLTtJru4nTutaYqxxDFAO97fePxioYCYPvn8noqb3162uX
 2c6C+l1uf60dhdC1Em2ehaj827SLWsKSFtX9VBrWley3+kXXNTOvgfAAm8eFBykWFYDLyWlaYb3
 fqpIJdbJ8I1ClqFHAUIMmcUyMv5mpSeTxm394pGdMlfqUHcot7I1ViWzED2mdDPTb/Ayd+nEY4D
 Jm/PE3UilXV5ya0rS6NOQVVtjEhANH
X-Received: by 2002:a05:600c:859a:b0:4bd:8348:62c1 with SMTP id
 5b1f17b1804b1-4bd896af863mr14388735e9.15.1797271841963; 
 Mon, 14 Dec 2026 10:10:41 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-82-88-50-146.business.telecomitalia.it. [82.88.50.146])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd897b559fsm14272785e9.13.2026.12.14.10.10.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 10:10:41 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: buildroot@buildroot.org
Date: Mon, 14 Dec 2026 19:10:38 +0100
Message-ID: <20261214181038.842161-1-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 1/1] package/cmocka: bump to version 2.0.5
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 linux-amarula@amarulasolutions.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Changelog:
https://gitlab.com/cmocka/cmocka/-/blob/cmocka-2.0.5/CHANGELOG.md

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---
 package/cmocka/cmocka.hash | 4 ++--
 package/cmocka/cmocka.mk   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/cmocka/cmocka.hash b/package/cmocka/cmocka.hash
index 4bd27aebd203..b8a4c2ea2923 100644
--- a/package/cmocka/cmocka.hash
+++ b/package/cmocka/cmocka.hash
@@ -1,4 +1,4 @@
 # Locally computed, after checking pgp signature from:
-# https://cmocka.org/files/2.0/cmocka-2.0.4.tar.xz.asc
-sha256  3791c0dbdb3f685a6f199c1f80b75a02b3eb5f43c807163eb7e684f2342a6565  cmocka-2.0.4.tar.xz
+# https://cmocka.org/files/2.0/cmocka-2.0.5.tar.xz.asc
+sha256  84303d93cff31654a52deb500b2593dac188abd4420bafa9cf7ed346670368c1  cmocka-2.0.5.tar.xz
 sha256  cfc7749b96f63bd31c3c42b5c471bf756814053e847c10f3eb003417bc523d30  LICENSE
diff --git a/package/cmocka/cmocka.mk b/package/cmocka/cmocka.mk
index 32f98d2d132e..c83ec1831e65 100644
--- a/package/cmocka/cmocka.mk
+++ b/package/cmocka/cmocka.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-CMOCKA_VERSION = 2.0.4
+CMOCKA_VERSION = 2.0.5
 CMOCKA_SOURCE = cmocka-$(CMOCKA_VERSION).tar.xz
 CMOCKA_SITE = https://cmocka.org/files/2.0
 CMOCKA_LICENSE = Apache-2.0
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
