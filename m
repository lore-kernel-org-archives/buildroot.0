Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB51C606A32D
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 14:08:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=eNNwehWN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=XOIQ5hnf
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id ABC7C608BB;
	Thu, 10 Dec 2026 14:08:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id n8RiG4VyOlSX; Thu, 10 Dec 2026 14:08:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A028A608CB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796911738;
	b=iJqtE6i0bXxYL66zMcXEkjH8DDK4rO4aN8DPSLI7s40mbZIbhP2T27aO8cqvzPQGpmEn
	 1itlLK/L/q81agBaow0WzEY8WU/41aRLRbvFjLlGX8xsRGTbXmILiP9oUOYU9tqpJXDrK
	 Fmwu2uM7Kv/D+d7G6YRuZTb3G/ghYyEZIdoZt8kDFwTInvkTxVJjvQslt5P8IpRT8ZSub
	 hSHeRbKHo1AGO7bavNaPvns0lHu146GqriQT06SRQ0NbCeQEiSAZC2U7ZO00TA9ejaZoa
	 4k6TzElIa9Z7r6xWjqX0d1q4o3WCBwOFLcw/78NbvVW+iwMJfMWx5qGJqJcVM/fuusw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796911738;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=xvR/k/iKeDbhtjj2XQu0cRa7MFt4ZF+1eU65u+efRco=;
	b=F7I/skYFhXCpkF+M60JWpsEI6DmjF+jygWJBU6M7RUFONQPjJnDvj0McW8oDSTQ9dtKJ
	 RiJ6sNIpqnayWPwhR8krC72KUgnOmO294K+XN0ME8DmFv18HTtg/094oCpfMCsN2Yfkld
	 0dt6kBa5ZHQyFyfm6cOCLAkTjPlTw9dvV3K1x5pvOpuu26JmSOwSwvNR1713Rcheb8E+w
	 VRiWO66NU3Zx9QHFAaVHJNun1+Y4vUBfXJ3uLnPoPZSSXv+zAf1uzoDupIGZ3hXIjWjV0
	 NT6bu7n9cjsFnUujD+p/8uuzLoFYQX1uwyl0FrD0JTEvkQCYo+XO+YhfFdXwaQNKeIg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796911738;
	bh=xvR/k/iKeDbhtjj2XQu0cRa7MFt4ZF+1eU65u+efRco=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=eNNwehWNaJo7gyet6At+CIg08zi2KnXkEvsgTIMAgT5QqArtb996jihyRe4oPFjR8
	 Z65YlB9G1VVqzel+iGWEKYck/Y6X1+w/nFR+uDZvZjsr8i/yN9AdVRj0iUyw6vHHSy
	 yaanQ8yOXVP5pKk+FhQHDt9CKiCpJ/LdPvQnK4KKr9QAl3GUJOsTkH+84B08JDgD1C
	 t7E3F6kWpGc+3c5tqlQnUVqcgEFRfsWx2Evrm4OO3NGnlnX3V0S5V1Bds1CMao95GJ
	 kC5XEz+wJ7B3P6S6C0NVOCDkPLlwQ+bRMmN5MBUNVwKoY31IZcLCJTNOP9igR0VjBz
	 RsakzSJ+OqjuA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A028A608CB;
	Thu, 10 Dec 2026 14:08:58 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 214A8325
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:08:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 12FE340B38
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:08:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hAEIYLs-fZAG for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 14:08:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CD5CF40B06
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.117;
 helo=smtpcmd11117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=XOIQ5hnf
Received: from smtpcmd11117.aruba.it (smtpcmd11117.aruba.it [62.149.156.117])
 by smtp4.osuosl.org (Postfix) with ESMTPS id CD5CF40B06
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:08:47 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id bepBxcoWR6VShbepBxX6ga; Thu, 10 Dec 2026 15:08:45 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796911725; bh=cpKdrQW2wYleYiFp8YeHuk+5i1hvt08wIv9LDDDJmvw=;
 h=From:To:Subject:Date:MIME-Version;
 b=XOIQ5hnf3bILpxiIVyspQZwIg9tPDN+w89IIchvTG7E0EALIFp3FvEy2vom7R8Gwe
 CBqS1BNfRc1YN13Mis447uzjv7xLEMgSrNQOo8I6degcxv/Ip7xTU3p3pkRjqnq4OK
 2Nu/Ml3UdigsshfcATughCnlRcuHbIREHUOm89ppQYGuTWO7D5kYTYj/h325eSL18K
 lzbZDaTrGpJUjugY9k2af9x5U/DveU5qcd22drdsUrj+Sn31nakG+RDDqYtu3QO5pb
 3ilpL6Q4rrN/6VX9WkG97hFGOd9JOoQokjp/pCwQ7Uko3lBM9oBoi4oEESDigeovNx
 IOMokAHJpFySQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: paul.elder@ideasonboard.com, buildroot@bubu1.eu,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Thu, 10 Dec 2026 15:08:44 +0100
Message-ID: <20261210140845.1421817-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfN/lFeQDycdp35Oy9Ll0gnpvq3lJyTj6BE+H5Mz2ofSoA54+u1oLt4n0iG2XKfb69Jz320a2nTff6OhQT92HJiAhym5/B5q3VOgdsGUuRG/f3zN+5XUP
 lYNQS2khsgP6Xxrtf0nC9v9Oc9cNOFw16oZyxW1/7ryznvFQsnku1CQZxmJaRvDnqtzVPjGF4XTUyvvHHmUSwVR3+13kkge21fIX0HTRa/XfkObhxJm4E9B1
 kG6nExUt4FmmtV3gnLGAQiemPtvAfsim5fwnocHYh+q7EWZRswo5ZRRxvpDja661DKaFpgLdj0ZEhZUmguEsonIDCRNbFcmGliiENypqTT2xZT+4fGMz7eke
 uW2MwZ7d
Subject: [Buildroot] [PATCH v3 1/2] package/raw2rgbpnm: fix build on 32-bit
 architectures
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

raw2rgbpnm enables the werror meson option by default, and on 32-bit
architectures, where long and unsigned int have the same size, the
comparisons between the long file_size and unsigned int values trigger
-Wsign-compare:

../raw2rgbpnm.c:173:36: error: comparison of integer expressions of different signedness: 'unsigned int' and 'long int' [-Werror=sign-compare]
../raw2rgbpnm.c:185:23: error: comparison of integer expressions of different signedness: 'long int' and 'unsigned int' [-Werror=sign-compare]

Add a patch, submitted upstream, that checks the file size against
UINT_MAX right after ftell() and stores it in an unsigned int, so that
all the comparisons are between unsigned values.

Fixes: 218a6b7a7440 ("package/raw2rgbpnm: new package")
Fixes:
https://autobuild.buildroot.org/results/800/8008fbc421bee58be3e180b118710be2c0fe1f3a/
https://autobuild.buildroot.org/results/f1f/f1f070bc5ac72d8b0f2ed403273635b7459a9ae5/

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
V2->V3:
* add Fixes: tag pointing to the commit that introduced the issue

V1->V2:
* fix the sign-compare warnings upstream and backport the patch instead
  of disabling -Werror, as suggested by Marcus Hoffmann
---
 ...compare-warnings-on-32-bit-platforms.patch | 58 +++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 package/raw2rgbpnm/0001-Fix-sign-compare-warnings-on-32-bit-platforms.patch

diff --git a/package/raw2rgbpnm/0001-Fix-sign-compare-warnings-on-32-bit-platforms.patch b/package/raw2rgbpnm/0001-Fix-sign-compare-warnings-on-32-bit-platforms.patch
new file mode 100644
index 0000000000..3cf05456d4
--- /dev/null
+++ b/package/raw2rgbpnm/0001-Fix-sign-compare-warnings-on-32-bit-platforms.patch
@@ -0,0 +1,58 @@
+From 2a0acfeac7df4f0e4d19ef8f852b2bba20f84efb Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Sun, 6 Dec 2026 17:42:21 +0100
+Subject: [PATCH] Fix sign-compare warnings on 32-bit platforms
+
+On 32-bit platforms long and unsigned int have the same size, so
+comparing the long file_size with an unsigned int value triggers
+-Wsign-compare, which breaks the build as werror is enabled by default:
+
+raw2rgbpnm.c:173:36: error: comparison of integer expressions of different signedness: 'unsigned int' and 'long int' [-Werror=sign-compare]
+raw2rgbpnm.c:185:23: error: comparison of integer expressions of different signedness: 'long int' and 'unsigned int' [-Werror=sign-compare]
+
+Check the value returned by ftell() against UINT_MAX right after
+getting it, and store it in an unsigned int variable, so that the later
+comparisons are between unsigned values and the casts can be dropped.
+
+Assisted-By: Claude Opus 5.5
+Upstream: https://lore.kernel.org/linux-media/20261206164303.1570127-1-giulio.benetti@benettiengineering.com/
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ raw2rgbpnm.c | 13 +++++++------
+ 1 file changed, 7 insertions(+), 6 deletions(-)
+
+diff --git a/raw2rgbpnm.c b/raw2rgbpnm.c
+index 0c71be3..fcff6a0 100644
+--- a/raw2rgbpnm.c
++++ b/raw2rgbpnm.c
+@@ -159,8 +159,11 @@ static unsigned char *read_raw_data(char *filename, unsigned int *width,
+ 	if (!f) error("fopen failed");
+ 	int r = fseek(f, 0, SEEK_END);
+ 	if (r!=0) error("fseek");
+-	long file_size = ftell(f);
+-	if (file_size==-1) error("ftell");
++	long size = ftell(f);
++	if (size==-1) error("ftell");
++	if ((unsigned long)size > UINT_MAX)
++		error("too large file");
++	unsigned int file_size = size;
+ 	r = fseek(f, 0, SEEK_SET);
+ 	if (r!=0) error("fseek");
+ 
+@@ -182,11 +185,9 @@ static unsigned char *read_raw_data(char *filename, unsigned int *width,
+ 	if (!line_length || UINT_MAX / line_length < *height ||
+ 	    line_length < *width * bpp / 8)
+ 		error("stride %u is bad", line_length);
+-	if (file_size > UINT_MAX)
+-		error("too large file");
+-	if ((unsigned int)file_size < line_length * *height)
++	if (file_size < line_length * *height)
+ 		error("out of input data");
+-	if ((unsigned int)file_size > line_length * *height)
++	if (file_size > line_length * *height)
+ 		printf("warning: too large image file\n");
+ 	if (file_size % *height == 0) {
+ 		padding = file_size / *height - line_length;
+-- 
+2.47.3
+
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
