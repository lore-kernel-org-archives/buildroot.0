Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDD36606A31F
	for <buildroot@archiver.kernel.org>; Sat,  5 Dec 2026 18:02:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=qmrl2f9a;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=N8hWQZio
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 960396064A;
	Sat,  5 Dec 2026 18:02:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 93d_wHpkl0WV; Sat,  5 Dec 2026 18:02:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B47516064E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796493776;
	b=rXKOPkB3rBwyT/+MTLcYVi3Sh0FsNm8AFey+ZzUAG0/v/uYDflg5Mh78jcefBvvSFWzA
	 zl22C7NDEdkJo7lCGZkr32x001JqzMDeva5wPI6650V0S9wj1e4CQFqjHS++xtrnPfUeK
	 XVUdNKIq3TzJqJhsEj52Y9LoKvEtoB0UTBJn6B0e1Jkp/fVCi2vs3MCQ8BNni9Ufkm1X5
	 +CDR8VbU8t1WKZDccFX4awoe6Vui4tgcbMkIvhaXPz6hoFs3RnV6ha8UzeF+qdjyeFEB6
	 XeCr3tsGyqc/1RqWKGoWK+l3G5S1CJecAlIWKqKTXFJPz/tpvRasvgRGed10mvrWoBA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796493776;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=TGK4dbwiqUeUf+IDuWKobuqEzImg52GuhbKnkA55jRE=;
	b=rj6yndqidHiG58Xhz/LqvfUt1Aw8dnlQhCKUqVidffVmhGOGzQn1n6lFzuz4flDm/pQ4
	 a9Hh2nSSeCtYQc5KC01Wl2HIO1Qa/6NAXivRWwx9dHl29wbdrMmtA7r8L4SgGsLmvmMbW
	 s5wjjPJqzD7vuMyMF5D4E2driJXY/TY/MMgf/2sEowraOCWMel7GpBNHa+PHpfzpj89Kk
	 ku+vdNjtYTDqqZss9YT1nv9WpBGtlKwKMf5saxQGRPr+yE+/CIKYePjUchhZ4Z7sHFskw
	 UXS6/iAqBR7BGsz8ZG2CvFdHLX6ib16ep3krgxYkqp6jGrmqeBxAgYUHvs8B/NXZdJw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796493776;
	bh=TGK4dbwiqUeUf+IDuWKobuqEzImg52GuhbKnkA55jRE=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qmrl2f9aXPfiERWHqTz7pP5dYPrQ8Ag19IPZdmO3STA7p+TWUjJffIxS95DvlhIIL
	 TpS6hCdyB5qxptIyUrHgQ5Yhdn4lf+XxvPNuFSplqkRgWELT8yh3i+nx4TI4aovYZY
	 s4/JxrTY0+7F7QTfQGj2zaUzazOjZwaAibI2j2QkiEenpWyFwaMYH4VHrD0x/PUizB
	 qNDg+jj3JH6R8542TFXhTRz2yIPzcAbzgUHObGkW89u7H3WKv7SH0mmg8tgWtMRQvF
	 Mtjs057fK+eg9umGJqzd4d7JABnTz+dtQLtcoq0hQgS62PJVRR0+fcmRsclJ5pGrcG
	 Vlc5QRrVG6eWw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B47516064E;
	Sat,  5 Dec 2026 18:02:56 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 8656F2BD
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 18:02:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7872A400AB
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 18:02:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RNJAQWCz2KzB for <buildroot@buildroot.org>;
 Sat,  5 Dec 2026 18:02:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 6E686400B5
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=62.149.156.42
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.42;
 helo=smtpcmd0642.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=N8hWQZio
Received: from smtpcmd0642.aruba.it (smtpcmd0642.aruba.it [62.149.156.42])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 6E686400B5
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 18:02:52 +0000 (UTC)
Received: from localhost.localdomain ([87.20.76.210])
 by Aruba SMTP with ESMTPSA
 id Zu5vxP1XJNNN9Zu5zxnSOV; Sat, 05 Dec 2026 19:02:51 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796493771; bh=Q4q5+S7VwuVcjIJAoGXdk6h6GFRf10UonaOJNPfbzXo=;
 h=From:To:Subject:Date:MIME-Version;
 b=N8hWQZioaXXB1y2Qe7bn84UwZobIpkS7dZDdTyupqgdC5V8DBQzVkUsRci4n9kP/w
 WrmGqmZUA1jJ0QQdk+JX6lUE8WO34bpMvGA0GJ2eRo9xfluGdhUoesokWumZGz4zwB
 7M1Z6vkYDZWfM2swl81P03J6A1S5j9nSkWoEIvO7/4jebGB/hzyP7bAzZB30sLmPgk
 3Y7AKGSj9O0Cu/982bhUa3QeHhKKy8jr6Y5PIRZLuxxDLCxo3aE4ooUfwtC8nO6+Ck
 A/YMteQUUAoEoX5VVON4EWArWD4fIDHM9Nt5sEzpjii5TZxnLLcMl3UhER8QAF5tzJ
 /A4RMbePt0qMw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Fabrice Fontaine <fontaine.fabrice@gmail.com>
Date: Sat,  5 Dec 2026 19:02:43 +0100
Message-ID: <20261205180247.13158-8-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205180247.13158-1-giulio.benetti@benettiengineering.com>
References: <20261205180247.13158-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfJaPyr+ygwnW9pDvEM0zitZSZSrtNSlSM0BBqCxfsYOE8FOnsj2qS9Yx1C6wpMTjRAY9FWF6OevEnDyLhUMciWrH8mDdhXRQanJMr8/lekez1sGgMdGY
 UrTnWWn8GnaYrOGJ9bOIFz1zXIuNWgkRjxE0txt1ezIi7dSvIzDlKbGAxdJ9ovOpUN45DqEqqpoNqPK4IxdrS5/qPYGbmUXHgdKb3QAwHbc82NhVgz1GKAS+
 9SgrOICW/Zzbh5r4LCMGQd7ddA7BU29OqD6ey3aelsyMg8yvGKAWM2OL6CdW6RSueSXFFlUA+f8ceujJco0B8A==
Subject: [Buildroot] [PATCH 8/9] package/igd2-for-linux: needs dynamic
 library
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
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

igd2-for-linux bundles its own copy of threadutil, whose symbols clash
with the ones of libupnp.a on static builds:

ThreadPool.c:(.text+0x1538): multiple definition of `TPAttrSetSchedPolicy'; src/threadutil/upnpd-ThreadPool.o:ThreadPool.c:(.text+0x1a70): first defined here

Disable the package on static builds.

Fixes:
https://autobuild.buildroot.org/results/4c4/4c44c46ee55d56fb9353ae3f3dbda5b7524f251a/

Assisted-By: Claude Opus 5.5
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/igd2-for-linux/Config.in | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/package/igd2-for-linux/Config.in b/package/igd2-for-linux/Config.in
index f1658d3aa6..ffb160310a 100644
--- a/package/igd2-for-linux/Config.in
+++ b/package/igd2-for-linux/Config.in
@@ -3,6 +3,7 @@ config BR2_PACKAGE_IGD2_FOR_LINUX
 	depends on BR2_USE_MMU # fork()
 	depends on BR2_TOOLCHAIN_HAS_THREADS
 	depends on BR2_USE_WCHAR
+	depends on !BR2_STATIC_LIBS # bundled threadutil clashes with libupnp.a
 	select BR2_PACKAGE_IPTABLES # runtime
 	select BR2_PACKAGE_LIBUPNP
 	help
@@ -20,6 +21,7 @@ config BR2_PACKAGE_IGD2_FOR_LINUX
 
 	  https://github.com/Orange-OpenSource/igd2-for-linux
 
-comment "igd2-for-linux needs a toolchain w/ threads, wchar"
+comment "igd2-for-linux needs a toolchain w/ threads, wchar, dynamic library"
 	depends on BR2_USE_MMU
-	depends on !BR2_TOOLCHAIN_HAS_THREADS || !BR2_USE_WCHAR
+	depends on !BR2_TOOLCHAIN_HAS_THREADS || !BR2_USE_WCHAR || \
+		BR2_STATIC_LIBS
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
