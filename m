Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7177606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 08:40:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=mIszS/i7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=RTEJRWyx
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BB88380DC0;
	Tue, 22 Dec 2026 08:40:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nzPk_VkOTbdw; Tue, 22 Dec 2026 08:40:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D21D280DC2
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797928815;
	b=WBVwIDO8lVDDTW85+i1vWwf0awzNVX7hSBbtExaYQas+wTAMSRIMD1CBYQHFULcpv9et
	 y3NUR+igaidP09Q9NmWFjCdFFQQ3hgF5jDfI/iCfqKMQpLE2tJq5uJxQSSwL1kmwf2NLZ
	 CHGfs8OwJ//DgXIqL91oZC/nZAYYYi/wfRptUoKc4Q7q08aFSujKPkOnyCwKSe3O6rvhf
	 alIdrvM05TX3SAkDTcRwIcJMkjlDo8PoKxFO8BbeNQzN7Wy7VMaFxXJHRLTqr8b4vhYre
	 6XAwuJy1j76jj7wDb+WO4JX5I2m78a6QhqVSHADFS66h7Eyqkb4iXHmLtzrcIbhLfPg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797928815;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=6/HeH9cqH3BHMfY4zaDpCuXx9X7BdjzdbO7JwcmaM+o=;
	b=PBJsusDPKzJIoQjHMm5XZplWg4Y/mPp6gBcnuEesWBukhrTKg6FFqEBUC6DRSi1zBPHS
	 Auuree5t9GiJx3tfjhZ8dAcc6p22DqPThEWocbHhUaEjS0JfFksl0JVN90c+oy9TG0vbh
	 hS1eyeca+i1RP9HzqaepuHBpiUWfW3eTcU+Bu+b51OwcPtzIe9X3vEzummFuwF1BsV+Aq
	 fXiN73z3siHN33r4U2damqPvcIIDG0M/zXCVIMAfloB4TOQV0W9t2UMPu+H1K79himcdV
	 4JAz5aNPBerZe0XFXX+7UTY7kb3Ea1k+pAtMMYPP4JBI05pNZyoIg2ayXuHPtHhmluw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=RTEJRWyx;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797928814;
	bh=6/HeH9cqH3BHMfY4zaDpCuXx9X7BdjzdbO7JwcmaM+o=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mIszS/i7aIOvCmRcPbLUW6xSN1jlhhS9xK9uIJSIfR5j4zirZT480fRmwWTzaEfGV
	 6s9497MlyTDB5PzS0ZyVoAyITQBk0xGtUudmescWfjeJMf1bnsiaOn7Z+7lYFzXn5u
	 zZa9woV4qna3yAz3+0lxl+nY0d1hG4mcEg2lvpGKnrfiARzS55Uy2JZE6fAhIX7RpY
	 4ky4RNcgzKXdtLJLyJ5PqCGfJUW9ik+X6D/zGIX1ziFCM+SmhSNOUO23eZf9z0EBHC
	 uHqDMOTvG7UcOmI2KgOdKA1F7C5yjKFp22z5yJRh7fTY5kpcppccFtOlc7RdRWZQZB
	 +7cURr1CDskYQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D21D280DC2;
	Tue, 22 Dec 2026 08:40:14 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 08302EC9
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 08:40:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E168980DB9
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 08:40:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zXHNVQbjEQuO for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 08:40:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B7EBA80DC2
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.131;
 helo=smtpcmd04131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=RTEJRWyx
Received: from smtpcmd04131.aruba.it (smtpcmd04131.aruba.it [62.149.158.131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B7EBA80DC2
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 08:40:07 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id fvPfx6cgktleFfvPhxIbHI; Tue, 22 Dec 2026 09:40:05 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797928805; bh=QoeIAlR5cJP0GU6EsO1GuWtftcKWR0hJ2GSGvC80oIk=;
 h=From:To:Subject:Date:MIME-Version;
 b=RTEJRWyx7csS9Ur/ePX0OSXGpK/oXuotcn8Za5cnrSTtzsoT08ITmMyYGmmumg4Dm
 dNw6fbdapATCjUxvq+KhlP1m8QmYIpDn1q38dLRnK/8EwvgtKKS4wkTMQG2U0s1W3w
 R3+HgxvTtmQRtE7Bp+9/Y/nswjRzaUkbp/9/3Qd5Ia2V1bAxn6l4ie/+y0F+Ee9AxV
 T29Lgb2Na1g4fbalCjgTt+GSCBsBrms8Ke5oy2kuIrbzSHjeWR56x2l4J0GzpJzgoe
 zRlX3Mp4qhmnm7JO9bfnSocRU3OLybJS39bTe86d0cO5GQ7snLB5o/zaoowYMj8qO/
 dHk05BdRG1LBg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 09:39:39 +0100
Message-ID: <20261222083950.198742-10-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222083950.198742-1-giulio.benetti@benettiengineering.com>
References: <20261222083950.198742-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfOrxSqivZGI9lHwiyKRdqW6gRuVmdf60C4lRRkZGPk3x92oO3EPsMC6OXihCEQTZBhHPeuGNYURgBCzhtSwh/TtK2N3ZT8YoO2IfeEnUl0cLceM9QWMw
 IwMJ56oIMpk15Uywss/62cCWn5bBIJg8TQ+IgYbOq51GV6aQTsImDoVnT+QXzTR1shI8tt7xYlzA+XQMF0dQRWJFqWEjWnKq38VDigWPDHjsR1FDUhGZbYhm
Subject: [Buildroot] [PATCH 10/16] package/pkcs11-helper: fix build with
 LibreSSL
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

With LibreSSL, pkcs11-helper uses the OpenSSL >= 1.1 prototype for its
ex_data duplication callback, but LibreSSL still declares CRYPTO_EX_dup
like OpenSSL < 1.1 did, with a non-const 'from'. GCC >= 14 rejects this:

  pkcs11h-openssl.c:1112:17: error: passing argument 4 of 'RSA_get_ex_new_index' from incompatible pointer type [-Wincompatible-pointer-types]

Backport the upstream commit that uses the old prototype for LibreSSL.

Fixes:
https://autobuild.buildroot.org/results/4927901ba61cf219fb0004ee3e4735ba15d0dbaf

Assisted-by: Claude Code
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...fix-build-with-LibreSSL-and-clang-16.patch | 49 +++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 package/pkcs11-helper/0002-openssl-fix-build-with-LibreSSL-and-clang-16.patch

diff --git a/package/pkcs11-helper/0002-openssl-fix-build-with-LibreSSL-and-clang-16.patch b/package/pkcs11-helper/0002-openssl-fix-build-with-LibreSSL-and-clang-16.patch
new file mode 100644
index 0000000000..1b9ec64f2b
--- /dev/null
+++ b/package/pkcs11-helper/0002-openssl-fix-build-with-LibreSSL-and-clang-16.patch
@@ -0,0 +1,49 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Steffan Karger <steffan@karger.me>
+Date: Tue, 10 Nov 2026 12:40:16 +0000
+Subject: [PATCH] openssl: fix build with LibreSSL and clang >= 16
+
+LibreSSL reports OPENSSL_VERSION_NUMBER 0x20000000L, so we use the
+OpenSSL 1.1+ prototype for __pkcs11h_openssl_ex_data_dup(). LibreSSL
+however still declares CRYPTO_EX_dup like OpenSSL < 1.1 did, with a
+non-const 'from' and 'void *from_d'. Since clang 16 treats incompatible
+function pointer types as an error, the build fails.
+
+Use the old prototype for LibreSSL too. While at it, change from_d in
+that prototype back to 'void *', which is what both OpenSSL < 1.1 and
+LibreSSL declare. Commit 6b7674a changed it to 'void **' for both
+variants, but only OpenSSL 1.1+ uses that.
+
+Upstream: https://github.com/OpenSC/pkcs11-helper/commit/360ab252eedc06b915038e105b067acaba74bd04
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ lib/pkcs11h-openssl.c | 8 ++++++--
+ 1 file changed, 6 insertions(+), 2 deletions(-)
+
+diff --git a/lib/pkcs11h-openssl.c b/lib/pkcs11h-openssl.c
+index 611740f..8614911 100644
+--- a/lib/pkcs11h-openssl.c
++++ b/lib/pkcs11h-openssl.c
+@@ -334,13 +334,17 @@ static struct {
+ #endif
+ } __openssl_methods;
+ 
+-#if OPENSSL_VERSION_NUMBER < 0x10100001L
++/*
++ * OpenSSL < 1.1 and LibreSSL (which reports 0x20000000L) declare from_d as
++ * void *, although it actually points to the ex_data pointer.
++ */
++#if OPENSSL_VERSION_NUMBER < 0x10100001L || defined(LIBRESSL_VERSION_NUMBER)
+ static
+ int
+ __pkcs11h_openssl_ex_data_dup (
+ 	CRYPTO_EX_DATA *to,
+ 	CRYPTO_EX_DATA *from,
+-	void **from_d,
++	void *from_d,
+ 	int idx,
+ 	long argl,
+ 	void *argp
+-- 
+2.47.3
+
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
