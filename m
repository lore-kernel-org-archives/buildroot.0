Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A64D5606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 21:52:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ac1/SFQq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=OKA2QW2g
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 847E980F59;
	Wed, 23 Dec 2026 21:52:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xmExBQcn-fDU; Wed, 23 Dec 2026 21:52:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org A7936808C1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798062720;
	b=mJD60UwA8zAFwY3oQbO1f8hOZyesSYWRb2zzijoLdV0uxtXWwOaoaqMRvpIUNXrNBZaW
	 5JIaB1YgPej7e7I5m+x6R2ZdRT6ntvl2tULVaIJGDlBT1QFDBTIP9aoYmp5nVNgQpRETR
	 n5w6N18VLUg93XThglopJ2Ps1OP/JfY5oBGD4MzTfGmaBF3Bk/jNirGOBzYsAhWFXZ0LO
	 1gtzsVXSzc/k65XGbCVY2Oq7k+cOaLuuKoGKwyOOZiE5dcyP//cGSL0r06zrvfVMZHTQc
	 uVit6HKwQI2lWzbHnQLCSrG4ulbKdpk5ntLiW5uNXNk7iDl5C0lXmX48lGf4rorhCWQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798062720;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=b5FlyerDSBwk79QUQFvZaIM6luuZ+jBa7kenECwOWMk=;
	b=awR1J2feZw4abHJawJKm1V5Wb1lzu5cd01cVwzYzQqpiCUciqzcqr8APRYkKdQM8xrxn
	 Ssucr4dXV7ktY2yx7iESWSzYSYd4plgMe77FbHx3r398C8YG2jm4NF8ZE8qVt91nzt+d4
	 JAgqHps0qQURzkT+bwajvd5o1pJubu7OIlwY2mQxhVYZzuO2M9bWy1ZcGFiV/ahuyDAYf
	 Wj00FvCPdBwY4DH7kCCuKP3fkhpfSuxtmZ14+ABGrRCvZwzXprcFsU0Q8sgu6EJXl5XRk
	 dmF4a1Hx3Y4KhpTG13OfOG2OQUqihNWh8/sbH90VPmJTnk28Z6ktT6XgkkjbYZ/e7Fw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798062720;
	bh=b5FlyerDSBwk79QUQFvZaIM6luuZ+jBa7kenECwOWMk=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ac1/SFQqT4PVQlQ9bkHvXMi9n3xBIu3AyL212liPpCI5GdrhDu78lUYZ1CGhO+G83
	 gW/XlwG4RjbcSijbshgHdPItSpA9g/86BhosfreTjtMqgw/fYPdtG1bBpBWKhMuWKL
	 rn0C/BFGNEA2CEhZif/G9AvW1BOJdXS8EWqIuqQKvRoBWOlFXqqVQu9xAh7jjWNx2k
	 q2zCCflgDUIKoZ49y766qf2aCkBtRqpEMSq4xaleOHe0GSxEbtziUdQ70TY/4FoGNy
	 8DUStbCj399gc83b11lPgEU8PWNjpnr+fUuO/A1Edo3w2pqY6JJ2pb7JZND0vcSz1R
	 Jy0+qQokVuitg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A7936808C1;
	Wed, 23 Dec 2026 21:52:00 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 652262F5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:51:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 57A5D60AE1
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:51:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Cehz5Nbb2SJD for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 21:51:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 34863608B9
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=OKA2QW2g
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 34863608B9
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:51:52 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gUFTxpew9kTaPgUFUxQkd3; Wed, 23 Dec 2026 22:51:52 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798062712; bh=KS/m66VHp1kpEUopZ0bP0w3ROO2y1mp1VpMXwrSbMJA=;
 h=From:To:Subject:Date:MIME-Version;
 b=OKA2QW2gFJM5S4JpNv3iQgtT+Nd++juuwc6tL+OkKBxHLhso2mST0MRltJu0zzGKq
 dwKqU7Xu9mqs+i2vZWv/2RURySzp+sQJJBy0zy4Zi8OBwFfrImPze+I+Cc/XmMXqMH
 LJVI50ah8HS05X4fC7g5cjinR0hfW6xI15+xMgDERces3jTo7TXrrWJQztDzmqrysj
 Q4KWEP9D8RPxLJfNt6KWPildlpqNaDmj2G7kPSKUL3fzpoTnEvsIEgrqy85psFpVTz
 IelRdUqB/f6V6jtUnJZPW8737/4DL5GN29YatKZ6xkHZyV9HlDtz2MwV2F2Q4QAcO9
 SeO1HNhtgyDJA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 23 Dec 2026 22:51:47 +0100
Message-ID: <98a6f6fdf904afa0a73dfc05550c396d632a4eb4.1798062664.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <e788c9bb66cb5473ec05b0db0c500996a3f77f57.1798062664.git.giulio.benetti@benettiengineering.com>
References: <e788c9bb66cb5473ec05b0db0c500996a3f77f57.1798062664.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHyWFzfg0UC7d5wpher4TbDT553P+HsLZA52AM2YCtk9tyAUlLdNpegExSjHLHtiK6lbVxysRLgQLo7Jmw9I3LmCw2rwJiEGma5GlnzO8WnYYKiRmi3G
 dNOH664Q9YcklO5ranoUMY+Yullazs9zIojIBzkhtOds5Qe1wy+V/TqTV25Lwa1hvRld/tGpV4okz9Imezrp7KdT7hrNTwgGNJGr4YA5AJX+2LHOR4TkN7xP
 2DiLoYkblulvYXgFkQNXBl+bkh6iI4bxTQ9ZIxMq0u8=
Subject: [Buildroot] [PATCH 09/10] package/libjcat: fix static build with
 GPGME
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

Looking up libgpgme with cc.find_library() misses its private
dependencies. This leaves references to assuan_write_line() and
other libassuan functions unresolved when linking jcat-tool.

Use pkg-config to obtain the static link dependencies.

Fixes:
https://autobuild.buildroot.org/results/d008f8cca0b96898578028b206b82bef0e70e2de

Fixes: e52605c092d8 ("package/libjcat: new package")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 .../0001-meson-use-pkg-config-for-GPGME.patch | 38 +++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 package/libjcat/0001-meson-use-pkg-config-for-GPGME.patch

diff --git a/package/libjcat/0001-meson-use-pkg-config-for-GPGME.patch b/package/libjcat/0001-meson-use-pkg-config-for-GPGME.patch
new file mode 100644
index 0000000000..74ef4d6633
--- /dev/null
+++ b/package/libjcat/0001-meson-use-pkg-config-for-GPGME.patch
@@ -0,0 +1,38 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Wed, 23 Dec 2026 22:21:53 +0100
+Subject: [PATCH] meson: use pkg-config for GPGME
+
+Looking up libgpgme with find_library() only adds -lgpgme to the
+link command. For static builds we also need libassuan, otherwise
+linking jcat-tool fails with undefined references to assuan_write_line
+and other assuan functions.
+
+Use gpgme.pc to pull in the private dependencies. Keep the library
+lookup as a fallback for older versions without pkg-config metadata.
+
+Upstream: https://github.com/hughsie/libjcat/pull/237
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ meson.build | 5 ++++-
+ 1 file changed, 4 insertions(+), 1 deletion(-)
+
+diff --git a/meson.build b/meson.build
+index d664ac4..171329a 100644
+--- a/meson.build
++++ b/meson.build
+@@ -148,7 +148,10 @@ if get_option('ed25519')
+ endif
+ 
+ if get_option('gpg')
+-  gpgme = cc.find_library('gpgme')
++  gpgme = dependency('gpgme', method : 'pkg-config', required : false)
++  if not gpgme.found()
++    gpgme = cc.find_library('gpgme')
++  endif
+   gpgerror = cc.find_library('gpg-error')
+   conf.set('ENABLE_GPG', '1')
+   libjcat_deps += gpgme
+-- 
+2.47.3
+
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
