Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30005606A331
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 10:28:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=bK9fjXDV;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=UrJYbXjw
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id F3CB3411DC;
	Sat, 19 Dec 2026 10:28:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EPpM_RW4qDag; Sat, 19 Dec 2026 10:28:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C868741116
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797676107;
	b=oHYWnVIk+k7g4D9Pj6w/6vl8/YyldZ6IXMcvbtLXDT+w6yfeMUsMT0GDSvU2TniwAxP/
	 +xVC6Q26iuuzJwxJkxnqiMb29mJQCK2BjuQ+qrq4wYE4JhME/zeEMMPivvAKhDzXWdM7l
	 50DbJ5tSUlLO+W0YPV3ndn4UZCmW/p2JHVFIIHJp71UltLtDxQzzP7LGSjjfvVufr2Tds
	 lnlVjRyF4mXzblmbP8rz5tAhg1T2LaLpwnpEdORQn3JYQXZNEZqLUDIIx6mZvjQ0ffnq2
	 VMqrM94EV3E301Vy2VLNJgmDXpf6/xzUgo5ghCkJboLAZJe3gZumP1nE+CcwMC698tA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797676107;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=B98uHqgstf/2qEuNhTUw6NcqCP13zJx+Ifc8Yi4LZG8=;
	b=lqRBnBO0h0iHFl4eDI5okPoYnNLgGf7Cfn/z6Bigl980TbbQ4DJsRRVYD3VZUac9rk9s
	 2qb7aBJn2wNXOx+VuoLPhfaBmro7XBF7eBEF30gQ8iIbilXYHnAQR6vVObt6TUvXNw4+d
	 UtbFn0TYvYiK2tWsuKav6Q38/N8mbUSQwRmX/Y8c/o7Zal5VUiXhc4NE3Ub4wH+pVtpDp
	 tnQH9uUyfXXIg5Edose2MOho1FG0XHB+ds2xqQ5qxWMfNCPNf2i7WRXD3s3MWFdn/Q71C
	 0aLQivNWqBdg6O0J1gsXbgRDucFO7QOh/NWGJgApnsgC2BlNG3kbW8h2Sqraskiwc4w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797676106;
	bh=B98uHqgstf/2qEuNhTUw6NcqCP13zJx+Ifc8Yi4LZG8=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=bK9fjXDVnz0rcUWRs8lmsukJ1Eg2oMxbKYEyRhaWt1hpVqiTcUCZxJErQ8xzw+pA9
	 yxj5feEiD6Qt1XhtglRXUebDwp/4HPA2HHamYW3cilnk+h1rSKHXEUQgcapDzZgB+I
	 KEMh10eOL5MbULsb6CMtoT1LhK/4LRQFHC3Zc679noq1aAvuz7bw6lx9GajY4RjGaE
	 JH4nC8DEc8CAN6vGCUpKMny8qy8/lmPrapiZAKG/atE0Pv27Rr2KjlXA9yTBYswuC/
	 y+Bb7NYgi1CNh21eiyINqGoGHVuqMFwk3Q6PQH3j+mc+QvYWMuRho3R6GvUU8vb5gW
	 +fGFb+kAOSj0g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C868741116;
	Sat, 19 Dec 2026 10:28:26 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 26DE3E4E
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:28:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1259582123
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:28:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dIjerg-wGGsI for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 10:28:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 03400820D3
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.117;
 helo=smtpcmd03117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=UrJYbXjw
Received: from smtpcmd03117.aruba.it (smtpcmd03117.aruba.it [62.149.158.117])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 03400820D3
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:28:14 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id erffxsgFAW4WderfgxMsc8; Sat, 19 Dec 2026 11:28:12 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797676092; bh=1qiu+JZqKzwcmY3Bf8z479NOOcwEGvHvz1YyaGl8Zks=;
 h=From:To:Subject:Date:MIME-Version;
 b=UrJYbXjwaMRNhzbuSUXILrACWjxe1KXv67j+jYdgHv8lZYsvbHkul3FNNp0u8s64U
 4LNgAcu2iylEImN2mpyUT6d94zYr2O/r7M8FhvyeEgW8A7BVjrpTSrBS233NCbJG53
 I3uVldY/uNxxtjPibRvLAEUHD5VEe7LEbU0c9J8ytHPR7HAwODdh2pGHbfZlvtSr8s
 dHm579IEbWwEXYTmJU7vN8KtGS0pDN8KZuJLuqpZ8bfb7DL+9iIoPUH4Ho6W7mtvSg
 ox1USNDSlxtzQ2JfoWVtyfbNsYw6H8Ak3S5GEb0vqATGXMTIxe3syGGGZ5YLI4MLK2
 GBZVSMBErgw+Q==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sat, 19 Dec 2026 11:27:53 +0100
Message-ID: <1a3124c0fc5979e96a967a2a38b6a1c032ebf3e3.1797676041.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <9ad454584a9dda96fdca5ed0c0417c3a0e93244c.1797676041.git.giulio.benetti@benettiengineering.com>
References: <9ad454584a9dda96fdca5ed0c0417c3a0e93244c.1797676041.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfGux2s08qKqk3QZtbGUpOFnfu9MKRQdn2wM1qRc0T2Jby2R+cj93onNjvrokoJnk72j5AIMrSzk3VkV8BQC8EbUOuWBvnXyTuQXjGHmACKbfQ0HYmMyi
 noteA4f7XRnVuC2nFt2rG0cADXqV8wgzimHinq5McjfF016UUbjIN1yLJKFftvFQsB0aNqU5KyIVCSlgKev8TxmQikkK9R2CkPP8tUYAcANpH1TKJzyDU4sv
Subject: [Buildroot] [PATCH 03/15] package/e2fsprogs: fix fuse2fs build with
 uClibc-ng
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

fuse2fs.c includes linux/xattr.h before sys/xattr.h, which doesn't work
with uClibc-ng, because both define XATTR_CREATE and XATTR_REPLACE:

sys/xattr.h:31:3: error: expected identifier before numeric constant
   31 |   XATTR_CREATE = 1,     /* set value, fail if attr already exists.  */

Add a patch to include sys/xattr.h first.

Fixes:
https://autobuild.buildroot.org/results/2c1/2c14abd9fb9bf7969791b71117ffdbb1ecf9ae6e/

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...ude-sys-xattr.h-before-linux-xattr.h.patch | 48 +++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 package/e2fsprogs/0001-fuse2fs-include-sys-xattr.h-before-linux-xattr.h.patch

diff --git a/package/e2fsprogs/0001-fuse2fs-include-sys-xattr.h-before-linux-xattr.h.patch b/package/e2fsprogs/0001-fuse2fs-include-sys-xattr.h-before-linux-xattr.h.patch
new file mode 100644
index 0000000000..cb461e7767
--- /dev/null
+++ b/package/e2fsprogs/0001-fuse2fs-include-sys-xattr.h-before-linux-xattr.h.patch
@@ -0,0 +1,48 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Fri, 18 Dec 2026 23:59:26 +0100
+Subject: [PATCH] fuse2fs: include sys/xattr.h before linux/xattr.h
+
+linux/xattr.h defines XATTR_CREATE and XATTR_REPLACE as macros, unless
+sys/xattr.h has already been included. uClibc-ng defines them as enum
+constants in sys/xattr.h, without checking if linux/xattr.h has already
+defined them, so the build fails when linux/xattr.h comes first:
+
+  sys/xattr.h:31:3: error: expected identifier before numeric constant
+     31 |   XATTR_CREATE = 1,     /* set value, fail if attr already exists.  */
+
+Include sys/xattr.h first, so that linux/xattr.h leaves the definitions
+to the C library.
+
+Upstream: not submitted yet
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ misc/fuse2fs.c | 7 ++++---
+ 1 file changed, 4 insertions(+), 3 deletions(-)
+
+diff --git a/misc/fuse2fs.c b/misc/fuse2fs.c
+index 83886fa..ec4d4c5 100644
+--- a/misc/fuse2fs.c
++++ b/misc/fuse2fs.c
+@@ -13,14 +13,15 @@
+ #endif
+ #include "config.h"
+ #include <pthread.h>
++/* sys/xattr.h must come before linux/xattr.h, see linux/libc-compat.h */
++#ifdef HAVE_SYS_XATTR_H
++#include <sys/xattr.h>
++#endif
+ #ifdef __linux__
+ # include <linux/fs.h>
+ # include <linux/falloc.h>
+ # include <linux/xattr.h>
+ #endif
+-#ifdef HAVE_SYS_XATTR_H
+-#include <sys/xattr.h>
+-#endif
+ #include <sys/ioctl.h>
+ #include <unistd.h>
+ #include <ctype.h>
+-- 
+2.47.3
+
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
