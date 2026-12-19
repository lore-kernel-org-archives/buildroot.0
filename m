Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D418606A32F
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 15:33:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=d4VW5lwL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=OJFcKb5H
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7C2416073D;
	Sat, 19 Dec 2026 15:33:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 45hCc-tOBiPN; Sat, 19 Dec 2026 15:33:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E6B96606E2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797694398;
	b=CUBHY8hoUgK4Y5Si7zQlxsytMFUL605e1K8BpH4OCta7xdjdBL1kbgHHYHTTDtW7eXb1
	 BXx1Qjsmj4Ww2lEIY8O1pPwHt33VYzIVoYrSIk3SqWLMvNlDVdvEbbU+ob8Z3w+mor+WK
	 mvzJ5EUvjDQskNWQmKhYJ4NgcynExh/Aita3aNUxPcihR1sarkurWHe0Uj2NS1RUkVtsJ
	 kXIRacPtfxMUeJVA7dO1Lh8F6fTeSHW6HCfHhBPODxzQdjzQYQF4wXYulcDscDFgCRwUW
	 9m2Kst6iYs6110+x40Qqkt3O6ikIDtLrc7fztkc2Wy4wNQY72zLei0Z73PUfUwDfbDg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797694398;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=OZGU240dJom0lab961WmPJoaIIL0UpzxQeBKCBJzzeI=;
	b=kxJ30swgDAhClzMNHidgVeJLwBrwaqR3qKrFJ0WPkBGJFDX/629UQu9rFsQ66eXYKEgo
	 xhDzvMRUb1qwnrTCNMocvukwKaTkEdLURffSNvD3bEWqKn+IehPx41cKnq3XDY22IKDec
	 YgcnfZKZl1UCA2Kq3qY7gogVorcraNAQbo4bsoiMqnKoHPLA0/i3HunOjcBWUypMBfHBf
	 YZSIPlH2cZ6Ox4NLUhOHZc8q17LUw5/eaDs4IYdG8qyzcJnhKuESiKzy6KyeyqOOrA0z3
	 626rmJiumvfbbr/fQqR66y45uuUtYM/FFhFKNTnT+r5R4jSTZzUizkf27pviqevnb5A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797694398;
	bh=OZGU240dJom0lab961WmPJoaIIL0UpzxQeBKCBJzzeI=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=d4VW5lwLDFmXEVHyhQv+rxG4kZiI6/DnvqQ7wI0499droBI8rxM8Bl+LzkRiXfSy1
	 aj2LYebnFrR9FdN4UApm2OHNqTYYgGp1K5zu5tIZa2ZSwcZhkPYVxcv0i7UfMUA116
	 pNz4NLno6pI3hZfkWU12yuA+CVvMtRpK/Gw4RqgteqKn2TdKG/gw75A1JLJsMr2Buv
	 1LDpQEzLUetNISi0G7WIGIr2cLW+AOLNUhNLA/8nb/pNz0bPF4JMZTyxeXAXIYsm+T
	 128QX8ZgK5S8OE49BPnhMDVoYUDDq2/UBbekrm2SfxkgcV57aL7shntgC3Q50X8otu
	 8hgCXI09OYNXA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E6B96606E2;
	Sat, 19 Dec 2026 15:33:17 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id DE0646C
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 15:33:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id C443A400B5
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 15:33:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2V88CTriHE0A for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 15:33:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org A19A840063
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.116;
 helo=smtpcmd03116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=OJFcKb5H
Received: from smtpcmd03116.aruba.it (smtpcmd03116.aruba.it [62.149.158.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A19A840063
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 15:32:57 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id ewQXxvTI0W4WdewQZxOEfl; Sat, 19 Dec 2026 16:32:55 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797694375; bh=2+5r4YJDO8mMQdbkNbUFTHTyyoKUR8A0/rjLV0dEerg=;
 h=From:To:Subject:Date:MIME-Version;
 b=OJFcKb5HpqC4hIDDAh/IBolfUN9QYr8SKBFauL1Goz7Bk3zE9GjokO+myRPr1sUIE
 UHU+JKmWr9VUf3ivvHyTL+xkaA7RCQcXZCZg1i98OxclODzU0Or5sgjzFRK2GO1OY9
 TkdNJH6gQbULjT88u9heOjZxZ2y0D+8TERLwMeQK1hRukIIlLfhiG5FstqjDDlYqJX
 YMvn6tu5kVaM6YJq9ZDzKAhtLxPN43oUH/q1gbABGGd1eRK7lSdksKJSTh5tZzrhJA
 1mlkM4mDtkCRdFENGz42g0JreXcvpbxeHIhUHqyjrG/NxXyIaGSIf6PJ5aHCE0bUdM
 j4Hj+75ZYwf+g==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sat, 19 Dec 2026 16:32:36 +0100
Message-ID: <7d4a4da214d2e0c7f78c169b908893f9c1d76447.1797694348.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797694348.git.giulio.benetti@benettiengineering.com>
References: <cover.1797694348.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfD+dvv9gNYXP2tFZEPPSZLDSF4G72o5SWYn7AQ8wGM7X2dXShM68BptIHba/5OzHF1VjEh+/hhEmnDForvHFwpt8pTXhFl7V+r/cxu57ATunfL5MnYJi
 0a26v7rwGkykGyfWrPs9mhucqgjLqko+5J2fUPxVQjE4Y+KCN+whdw9ejOhheohUoxTwdAkUZEcEvHIo6PXK8ZwPSXry7UCOn0Z+R6l1mruDpGw6gJDqxVDh
 3v+X4U+DkVk15OAvhbLN52exWqzTG4sCPVEP4N2DduY=
Subject: [Buildroot] [PATCH v3 05/15] package/sane-backends: fix gphoto2
 build with C23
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

If libgphoto2 has been built before sane-backends, its backend is built
too and fails with a C library that provides the const-preserving
strchr() of C23:

gphoto2.c:589:60: error: assignment of read-only location '*(const char *)strchr((const char *)*(folder_list + (sizetype)((long unsigned int)n * 8)), 32)'

Backport upstream patch to fix this.

Fixes:
https://autobuild.buildroot.org/results/448/448abaa1c12a6d68f3fe190ea87128ab64945b70/

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Changes v1 -> v3:
- no changes

 ...ix-build-failure-with-GCC-16-and-C23.patch | 34 +++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 package/sane-backends/0002-gphoto2.c-Fix-build-failure-with-GCC-16-and-C23.patch

diff --git a/package/sane-backends/0002-gphoto2.c-Fix-build-failure-with-GCC-16-and-C23.patch b/package/sane-backends/0002-gphoto2.c-Fix-build-failure-with-GCC-16-and-C23.patch
new file mode 100644
index 0000000000..ea5bb42971
--- /dev/null
+++ b/package/sane-backends/0002-gphoto2.c-Fix-build-failure-with-GCC-16-and-C23.patch
@@ -0,0 +1,34 @@
+From d04d17b456d9847021b6df6eb08a3419a75172cf Mon Sep 17 00:00:00 2001
+From: Zdenek Dohnal <zdohnal@redhat.com>
+Date: Wed, 7 Jan 2026 17:11:27 +0100
+Subject: [PATCH] gphoto2.c: Fix build failure with GCC 16 and C23
+
+The function `strchr()` in the standard C23 now returns const pointer if
+const pointer is present as parameter and vice-versa, so if the returned
+string is about to be modified, non-const parameter has to be used.
+
+GCC 16 started to enforce this rule, which made sane-backends to fail
+during build when GCC 16 + C23 standard are used.
+
+Upstream: https://gitlab.com/sane-project/backends/-/commit/d04d17b456d9847021b6df6eb08a3419a75172cf
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ backend/gphoto2.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/backend/gphoto2.c b/backend/gphoto2.c
+index 758829aee..386cecb20 100644
+--- a/backend/gphoto2.c
++++ b/backend/gphoto2.c
+@@ -586,7 +586,7 @@ get_info (void)
+ 	  folder_list[n] = strdup (val);
+ 	  if (strchr ((const char *) folder_list[n], ' '))
+ 	    {
+-	      *strchr ((const char *) folder_list[n], ' ') = '\0';
++	      *strchr (folder_list[n], ' ') = '\0';
+ 	    }
+ 	}
+       if (n == 0)
+-- 
+GitLab
+
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
