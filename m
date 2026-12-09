Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81CED606A31D
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 21:57:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=NcPHwAFh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=bsEahKxp
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 52E5D80C38;
	Wed,  9 Dec 2026 21:57:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Hsxns16zbEsw; Wed,  9 Dec 2026 21:57:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0FEA280C4D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796853444;
	b=grn0M3FzZmKIHq10jIXQNsSngJqTS0r8fPClTb9KTXCwtj7uazN4i12wDyqfTGOb9B9a
	 G5d9iVS07pvox+NiO3C3C5M7zSFLdvg3sUMRH6nRwhopsvu8UQRPAxgJpgjIWcupMH/Yr
	 gzuWVHe9wwcQboFnCoHYRd38GNSKuUbbbI4DvJ5RoJJFBpOAIIDHn57cATSUNqMSxwewF
	 iv2/xNmAe2jz2GoW4iYAdagRqd9JoK1ULP5FFcG8CLiF4CvR6WR3b9bMEb7+oRa6GI0D9
	 0SFRErXH6EtvabQgSi1N02de9AHT7b7CyhZVyL+mdrSqB4YPMrpU8yqc6qGbLuDs+hw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796853444;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=BG0/fgZRx640yWQvGaCmvpG8ZUT8GDlLzbhUE8y7VL0=;
	b=QOtBN5XtnyLbQXo6zZHn67S0IetwLT1rT+dz9e9fN44zPWQCp2P6j2ZFMeocItNit1gf
	 Ua8zuweZS40FXPJwe7kpxOn8bg3X1QV/X170+oAvczv/GW2boiMT9i6QWNTIvP9suHGMu
	 83L5+bmjqy7Fmx0eUBfCA/2F7N8ShYxHi+BPNKDq8zW/CV9Q6tl5KYqPkjvYiFKZGRGtk
	 7nFoIgYJdh670zX/hRp/nSBFPZw98d2X7bqpdfOunDh3M2b/D58hayU3jgAlZsP52ZW3w
	 cMUR2Qf3L6pxfUzvsTPgdSxSsUUyypZK1DI/agAMm5YNKv8KYepI5pANOUv42CiXAeg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796853444;
	bh=BG0/fgZRx640yWQvGaCmvpG8ZUT8GDlLzbhUE8y7VL0=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=NcPHwAFhQuA6LjqklUAg0a8vxKcDoMjP9wczs9cqzp6gLzO1NKHnxmdHJOwX8xflY
	 xrfPD44P7afXOvFSGFHkN7Zott2C/IvMeiKEyEF8oruFg4dUkJ4vAzp4HUKlFTaH7i
	 RSuZ6U0b+xV+3Mnx8j04houQY1Lp6HvLXs5lxTgnQLrhAcEzGpyM25nTJfGkspJveS
	 tNXZCXqNf+KxX7WIYfbA+4d6JGLxNL3RWKq54cH4+aajj5xHGLF+7RoE6Gk/tpkapv
	 btNjWXoclWUPm/C3+qNxryEAYrbb3pv6PzSStIXizMzUHfMHO5JAS0cEA3NBZDe4PX
	 flr6vUXF5siMw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0FEA280C4D;
	Wed,  9 Dec 2026 21:57:24 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 3A0062BD
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 21:57:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 2BB44400F3
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 21:57:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7LzXM78YfqIN for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 21:57:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 273E8400EA
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kuhls.net header.i=@kuhls.net
 header.a=rsa-sha256 header.s=kas202611250045 header.b=bsEahKxp
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 273E8400EA
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 21:57:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1796853439;
 bh=ftjHcKzcwVQTKUGKCOKGN6dvtNeREPozAmHPH+AWmz0=;
 h=From:To:Subject:Date:From;
 b=bsEahKxpAz41M324kLwCqkH8uwmPoqbSMJPkId4yMa6lgG9bJ92nte9PWpFH3n4un
 Qz76wMd3rSvydSCbeK7P9zD2ZBwijn2uiE/4oiEN3zc1uW2/yotYw4bEhGJQDi2y/r
 /jSSZvt4MpoT/0mb9gtLh57jGttG0asCoAHdgiGnVP8w4oTpKHtZkv7bDxMSAv0tKe
 a+GciIeNNW8qnx3pXp89zeTdvvlkAvZ7yMeVcwJFoN1gGG8V4pKHFqZzLyla83fQw3
 zayDYYH/Rfvf6G6jY1PTwKh9d/jLXppnuwWMiU53HJL6Wc3LCONubIsZZmb2V1hlC5
 zl5OXeIx+LsJg==
X-KAS-Sym: v3:f51bdf72230551df:M4ZbFC1PMcY7oP2x1oAjFvBpjiYEey0hIy8fAyydb4K48
 zlDEnlnvix7thnUBo23QsOmQzfJqwPwBlbVwTH66SDAwA/BJFcQ1TksLI6x3iHepDPFP0tfMmCi
 aNN6tUTC6MRsrrA+ivd9e8FotETn92G3LSMl08jUBg3fp6OYXS5oENZEuIvLkXeh/qrTjCKIe2b
 lXZY4Cs7mtgK06yME2bjc2tq4yn+bm+cLz8Q2FyFTlcdmie0fTE/H2ZZtQcFmcCOl6uqbFKJ+/L
 aTAylHZpxqZJSz+xlqe1qj7iEnSN7cqG9j/ILbmUqpna7TRZpyZqyULm93VOEQ7vvKQl4vRA==:
 J39YaQJeiWy0r+RfAoYMzxiDDByabR0TjXaPP83eOrBFKuLfVO6iZKmrxIJdPk22mVEnyzITv6L
 UMC+HS+t/bD2+ZGwk8l2Lu8RAuMXW+JVMm+C8/sKixpU35ns9hMkREBMIg7AboV/DI9ngSsQ5Az
 qBcWS5LaHrp6T8uGh4vC/7FWqRvPUIxx21TT3zWA82QctCvv57klraA8sjxdHo67h3IlVoKeCkX
 pwui62VE1syFlpzXXKaNIxd4mldbSdxH5Bj/idn9mT01cQkvDhojsU1+WbP77gMoEm1MHcNn7SL
 KUw44BH7J5/4b4npqA44fABLgDz/B4DV4bcrjH8zseM2fOCoj/7ZniHd8ZV9dl2oPwFWwe+Dh1y
 r2VepsHGmSLbP74VlT9lAYK4TWekHLE4Jo6fSZuZsKPkQkpIV6mQ5gpjOD3Vc7WSHotGKHiO5do
 FuCPp9l/hGcJmoMf4MMMjMD4XJ1j//TDFHI1+sPLl8aS0r/l286NtpBUgL32Ki9E18w/skgw7ur
 3ySR3QkjjoC+6hEE4w8hNjCBaUdYpAnmhgnJNF6RAYPaWXVGaXDb3feYSlP2Ydsab5OMp6rtzgD
 ocixOA==
Received: from fli4l.lan.fli4l (p5b3a0ee0.dip0.t-ipconnect.de [91.58.14.224])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id A4855A4C59E4
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 22:57:19 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:39036)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xbPf5-000000005TJ-2tY9
 for buildroot@buildroot.org; Wed, 09 Dec 2026 22:57:19 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Wed,  9 Dec 2026 22:57:19 +0100
Message-ID: <20261209215719.3969540-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: --
Subject: [Buildroot] [PATCH 1/1] package/apache: security bump version to
 2.4.72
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

https://archive.apache.org/dist/httpd/CHANGES_2.4.72
https://lists.apache.org/thread.html/lybrz9hzyz79gbdmoy91dzlb050c2lv5

Apache HTTP Server 2.4.72 fixes the following 14 security issues. Users
are recommended to upgrade to version 2.4.72, which fixes these issues.

Summary (1 critical, 4 important, 4 moderate, 5 low):

CVE-2026-137827  critical   mod_http2 RCE via host name lookups
CVE-2026-121991  important  mod_ssl: use after free affecting
 ssl_callback_SSLVerify with per-directory SSLVerifyClient
CVE-2026-130807  important  mod_ssl UAF in connection shutdown with
 HTTP/2
CVE-2026-138782  important  mod_http2 method pseudo-header NULL pointer
 dereference
CVE-2026-141404  important  mod_http2 assertion in stream setup
CVE-2026-106165  moderate   mod_ssl HTTP/2 per-location authentication
 bypass
CVE-2026-128881  moderate   mod_authn_socache race conditions
CVE-2026-136280  moderate   event MPM defer_linger_chain UAF
CVE-2026-137884  moderate   mod_http2 mmap() use-after-free
CVE-2026-58577   low        mod_http2 Use-After-Free in nghttp2 user_data
CVE-2026-130902  low        htcacheclean escalation of privileges
CVE-2026-135118  low        mod_authnz_ldap incorrect authorization with
 "AuthLDAPCompareDNOnServer ON" and "Require ldap-dn"
CVE-2026-138785  low        mod_http2 race condition in allocator
CVE-2026-140065  low        mod_ssl per-directory SSLVerifyDepth bypass

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
Gitlab pipelines passed:
https://gitlab.com/bkuhls/buildroot/-/commits/apache-2.4.72-tests.package.test_php
https://gitlab.com/bkuhls/buildroot/-/commits/apache-2.4.72-tests.package.test_apache

 package/apache/apache.hash | 6 +++---
 package/apache/apache.mk   | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/apache/apache.hash b/package/apache/apache.hash
index 23a61ff530..e9ba393b8c 100644
--- a/package/apache/apache.hash
+++ b/package/apache/apache.hash
@@ -1,5 +1,5 @@
-# From https://archive.apache.org/dist/httpd/httpd-2.4.71.tar.bz2.{sha256,sha512}
-sha256  2bc5da5a33c247341de082717d4ebcb5cb49e8b73a05b7fddf7d5d6dc2f8de62  httpd-2.4.71.tar.bz2
-sha512  b0eca2692e7672226e9b80e21ad64d7eda48bd5f3a1b774e3719baaa8a38e618e0ba5a9ea4fd077db306699d6b77d4b122a1f5fdc330a105d29ce6fc96ed167e  httpd-2.4.70.tar.bz2
+# From https://archive.apache.org/dist/httpd/httpd-2.4.72.tar.bz2.{sha256,sha512}
+sha256  da1f6afbe82a8f4425a0b1990c7faf1f8dc0432e12ed540680c6d9054ec37051  httpd-2.4.72.tar.bz2
+sha512  c5f9e8b7e6c3c7ea79125ded7c6b45398fa55193d417266be71dbf5309622a6198e3412e4d83c3a2a72b474bf4e16b4e29fa7e9753406bde845873a45f0502a7  httpd-2.4.72.tar.bz2
 # Locally computed
 sha256  47b8c2b6c3309282a99d4a3001575c790fead690cc14734628c4667d2bbffc43  LICENSE
diff --git a/package/apache/apache.mk b/package/apache/apache.mk
index 6db0e06a4f..e13b52f304 100644
--- a/package/apache/apache.mk
+++ b/package/apache/apache.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-APACHE_VERSION = 2.4.71
+APACHE_VERSION = 2.4.72
 APACHE_SOURCE = httpd-$(APACHE_VERSION).tar.bz2
 APACHE_SITE = https://archive.apache.org/dist/httpd
 APACHE_LICENSE = Apache-2.0
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
