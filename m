Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93222606A333
	for <buildroot@archiver.kernel.org>; Mon, 21 Dec 2026 19:59:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=MdzBkdwD;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=j5cgmHmD
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A97DF4055C;
	Mon, 21 Dec 2026 19:59:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4qNsZNUHHCYy; Mon, 21 Dec 2026 19:59:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 24F5240505
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797883150;
	b=cMn5RGt53SZnWgr8+JioOL1JII/8nI2hAwkQCaPMAyrMNMlRqmVPrxGxTsbv1GVOrkGI
	 vZarraoS8eZQyPPwPMteBbW1zKLU717XbozAYrm+9ysFoFC6XtANamYvyTDCWD1ZOWVOd
	 M3mqvWf7pNRW6+2w6E3/VidIvEAyT+t14eNwYgrTB7Gw0d/F4rATpEhEx9d4vUGSNcNKg
	 qILO4gMjavqDH6MeeJCrK95nmPr9FS2pyW5ip1uVmmmgMRDj9JAqR75GuIDjyBtCgzMWy
	 rRm8fI9BPnOhgTR56aBV8ipKopBRJkrPW4wdPeBp5cVgVLm9CEIE/f5ThJ6B+pbRX6g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797883150;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=lQLYzkhpFTYKErnRt3h1vLdPoHvqMmJC7Rf8tcavJm8=;
	b=TPUW4/Al3F0drJkmv9spmFpIm4+hFa9zhLeTsH4Ir1j9tJJKc6Oomiib5bnVctKaUm4D
	 DH959a/cg/Wd6/bcu5TyJcoh9RMucmp7ub6y0PTyBdrVvLbGvDmDkwCJO5csobcCukAw4
	 9X4V6/2aBkkjCaDHfvQAS6Aq1JKdD8XtxzUC3G+JkbOf4rd6V27oQGGTY9L1wQv6Tqazm
	 w70OfqSOJuh65LLDiPT5xruUv/6QmBfIlP8v6/+FuEXEH9zrj3Mu0SNpC6JLj0GLpjUAV
	 YxyE17kOQW8w+Lwsd54Xx2xp/q5kr2uxVfzUN3E3ODnisCp54FBy7CwSac1URpN+Hzw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797883150;
	bh=lQLYzkhpFTYKErnRt3h1vLdPoHvqMmJC7Rf8tcavJm8=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=MdzBkdwD2/B5NY735+hjMkR7VYtcc1nbEM3jRCQfdtVpq77n8/j1mTSgcHmsNh3gM
	 y5f5eN+htwn8IhqhYxnThipNub48giSrRMsmMT/8kIvYVnA8uz/hYbSJICAFzELc59
	 wBPHzd4N7T8CPumuJtO+5g6wQFBlHjONwJS0cxMrRlysgUD3nnJcBak0sfn9hZeRso
	 PHdlgyhfBZFEMxlT1XmpgPTqKf762duq1oJwv2v94uTOTMBGAXWAFSSt+zkG6j8F08
	 mdCj4tF3x2OCc8RSUjaMT3MzqNZ99NaR+Yj5Y9IfrJm2ckhJiwuKe6VuJQGBwDr2jJ
	 v/G/xPYVBel4Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 24F5240505;
	Mon, 21 Dec 2026 19:59:10 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 235D2F3
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 19:59:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 095F5401BC
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 19:59:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GZpL6IS9PHzS for <buildroot@buildroot.org>;
 Mon, 21 Dec 2026 19:59:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org EDA3040173
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256
 header.s=kas202611250045 header.b=j5cgmHmD
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp2.osuosl.org (Postfix) with ESMTPS id EDA3040173
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 19:59:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1797883142;
 bh=/AmRrFfqGZLGOs22xxFSDeAvxy/WufHfZkpJWAfKqMA=;
 h=From:To:Cc:Subject:Date:From;
 b=j5cgmHmDmzYEYOWHkJdt26H2eMHKupcyYCFdojXIQ1HIcsbbot2CIUnA6ZDel734r
 pTyyX8DMrOR6ksbWV4tiwcWzZo7FlnYZE2pFcqGJE9oZ4t0gIfYAy/05vkoPOZqxB9
 /9NwgvuKiJ/sNkxD8pPQ+vDDkP2nkCLlwlw2noYT08bxFefY7NPOlhPKmUKQmYLswD
 ur6ar3RJkBwwadWBU1cLlOd7sjO8PH7Q9H1Vix2pMyMTUWg7B277raKsRNlBgCwTvF
 cRiOlBC6pjWyQZsZoCO+HF5ftn+13VEvIZM3diXZKaJ4zHZ6OJBrOdU6zdbsPTDB2V
 3g1q7ccovMSww==
X-KAS-Sym: v3:f51bdf72230551df:CUOGEseNu/5z2pXLqwGDKkAg0ojLHjs+XuTyGemobgb0/
 Vb8S+Mesmrq9YQ2v7edkOyUdQOfyT4Gcf6VmYjRjMyA8CO90O8C2mnBP+XpbZA+uVdOhPpdxlK2
 MCjpH/UOaR/iBjfCyC7TkcUUJ7LvNAwMP1uRMiJ/Gg3Tuoxb9pUHNvFQWPJDdSVtizJdIL1G7SM
 UmvlAZxLgfPRJl2iZMUsad6MeCPnisihi+34G7++S3NAPROgianuVvfhyifcCX2Vu9BZw/lNt3u
 Fb/2+pdTYJ/BaaXuE7FBrSYAofjkpIyzatQMkVnxlG34TC14Bi1zXQONS0f1TUXddH2/fBDA==:
 aPwac2WJZZI+UURUUgkPg8JyCM9zjHt/b6TKEH4uoWrU8Wjl+bqdmsL/iNWhGs31D9LxCROO94F
 /91GpYNvNn9l0h6Q8BBz4dtxoLgilnz3lzk3bf8OYMzTyQs/dgOPoyQEOzFgOEDOIsusYyukr+9
 jHO9+i2iJlwD1HNTDER8y10AzVTKM4bU6j4RLRI/EkMO/4+H0zIVUcjfUgrA14tJ2qNwkicinCg
 7nSmL3IklPaT2Aqt49AFhHZ3y1d2SKm5LHlgWGkysj4T7Yf92QlXEjzHTKp3hFu3/sz4IXTE5fX
 DbkXthZmSVkJLh9rztsxUh69WXGVDrMR0n8biNofz8PhZ0FVqms3zLoBn4IgCGGoWQb39NqxHjX
 81z/HSmo3tQiXw3JXQpj4yq2wf0vaWBNVTDWtkJbppufdN6xuuzlGHq3emrrTFPx6bxftylZYtT
 4RhqY4SXAhy6qQPbKlrmo9xKuvKb+gQTztX6aBGVbuVXyCOcGdQINMrJlOUwufxI4gbU1U/Et0X
 dhQPuON/mgOXdQJtFWpzaqaEEz8vHNf50PZ6Ni4IyCpN1ofE/rgyIN0C+fiEF9bX6cmF+bpKEbH
 h2BGPlVPusFGlpKLiAtHJ5wq7kq9n32b96OHYzdVO7qLg+SrJZ6s2VoMlsU5dmmodg1RABiF8dV
 WprjqvhsR/lQDC8UT
Received: from fli4l.lan.fli4l (p54a1b1f3.dip0.t-ipconnect.de [84.161.177.243])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id E9E83A4C318F;
 Mon, 21 Dec 2026 20:59:01 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:55784)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xfjXB-000000008Ci-3QT5;
 Mon, 21 Dec 2026 20:59:01 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Mon, 21 Dec 2026 20:58:58 +0100
Message-ID: <20261221195901.2343960-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: /
Subject: [Buildroot] [PATCH 1/4] {linux, linux-headers}: bump 6.18.x series
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Romain Naour <romain.naour@gmail.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Update the latest kernel releases to:
 - 6.18.69 -> 6.18.70

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
 linux/{6.18.69 => 6.18.70}                 | 0
 linux/Config.in                            | 2 +-
 linux/from-6.17/linux.hash                 | 2 +-
 package/linux-headers/{6.18.69 => 6.18.70} | 0
 package/linux-headers/Config.in.host       | 2 +-
 5 files changed, 3 insertions(+), 3 deletions(-)
 rename linux/{6.18.69 => 6.18.70} (100%)
 rename package/linux-headers/{6.18.69 => 6.18.70} (100%)

diff --git a/linux/6.18.69 b/linux/6.18.70
similarity index 100%
rename from linux/6.18.69
rename to linux/6.18.70
diff --git a/linux/Config.in b/linux/Config.in
index 34007fcc95..734b4d39c9 100644
--- a/linux/Config.in
+++ b/linux/Config.in
@@ -170,7 +170,7 @@ config BR2_LINUX_KERNEL_CUSTOM_REPO_GIT_SUBMODULES
 config BR2_LINUX_KERNEL_VERSION
 	string
 	default "7.3.10" if BR2_LINUX_KERNEL_LATEST_VERSION
-	default "6.18.69" if BR2_LINUX_KERNEL_LATEST_6_18
+	default "6.18.70" if BR2_LINUX_KERNEL_LATEST_6_18
 	default "6.12.123" if BR2_LINUX_KERNEL_LATEST_6_12
 	default "6.6.166" if BR2_LINUX_KERNEL_LATEST_6_6
 	default "6.1.196" if BR2_LINUX_KERNEL_LATEST_6_1
diff --git a/linux/from-6.17/linux.hash b/linux/from-6.17/linux.hash
index be274839f3..d148164079 100644
--- a/linux/from-6.17/linux.hash
+++ b/linux/from-6.17/linux.hash
@@ -2,7 +2,7 @@
 sha256  42d0e97a7573f377b98f372b69a71c4e7551c9694937917134f076d4961030a1  linux-7.3.10.tar.xz
 
 # From https://www.kernel.org/pub/linux/kernel/v6.x/sha256sums.asc
-sha256  c69bc4aeda5eb41d8b150b2a019b9fdddffb6286c772ff6631a88c1f42c93a04  linux-6.18.69.tar.xz
+sha256  92226180b2aebb92a50e71842f84d94d032ac5bbca38adbb9fd975ddeba4c31c  linux-6.18.70.tar.xz
 
 # Licenses hashes
 sha256  fb5a425bd3b3cd6071a3a9aff9909a859e7c1158d54d32e07658398cd67eb6a0  COPYING
diff --git a/package/linux-headers/6.18.69 b/package/linux-headers/6.18.70
similarity index 100%
rename from package/linux-headers/6.18.69
rename to package/linux-headers/6.18.70
diff --git a/package/linux-headers/Config.in.host b/package/linux-headers/Config.in.host
index 89909eb06a..9b6715e951 100644
--- a/package/linux-headers/Config.in.host
+++ b/package/linux-headers/Config.in.host
@@ -469,7 +469,7 @@ config BR2_DEFAULT_KERNEL_HEADERS
 	default "6.1.196"	if BR2_KERNEL_HEADERS_6_1
 	default "6.6.166"	if BR2_KERNEL_HEADERS_6_6
 	default "6.12.123"	if BR2_KERNEL_HEADERS_6_12
-	default "6.18.69"	if BR2_KERNEL_HEADERS_6_18
+	default "6.18.70"	if BR2_KERNEL_HEADERS_6_18
 	default "7.3.10"	if BR2_KERNEL_HEADERS_7_3
 	default BR2_DEFAULT_KERNEL_VERSION if BR2_KERNEL_HEADERS_VERSION
 	default "custom"	if BR2_KERNEL_HEADERS_CUSTOM_TARBALL
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
