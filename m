Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02A6C606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 11:18:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ggtbqiJ1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=SLg94A6+
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D4B9960B10;
	Wed, 23 Dec 2026 11:18:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Fq2Zmopx---P; Wed, 23 Dec 2026 11:18:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DE20660B15
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798024685;
	b=jlZa7LgP/OlAIR9/ScKyn328sBNtQAYM+35riT7TEOXb8Dq4FstqBkUW1pM4cbNLocmj
	 TyS3bLiR990RB5xum6Ozg5RGbMnpskS+Cbzj8pU8+E8HUiMkf3IlL7LLrO6W4vBA4DbsY
	 1OMNBlks4BYnewGzL2QVS2QZFZV7fuKZMT17sTKJ5iBClLVqcCzSUDZfcftdjG1JJPAwd
	 zU/ap3mm7dBR/zkj+F0xSFvPGgsEQSG9A8CuPxQsZww/bK6Q5oXfaWOMyEWjkXkT/DAR9
	 rthgmjpPTHmKjxuSYFWtXHZVXisKHEhuUIRNDdDhXQM5sPkt3TTEaSyE1aITSXqUZuw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798024685;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=DT8jNPlaYBSTpEuwKPVn1MY6OxKQXrmRH5lABe4WkRM=;
	b=mfz9z88KCXsZwC7j4/EJqNmQqWVeFjOpTUm/s+B08QSW+bdqN7qFM/MWCgWlbFUHR0do
	 /Gi2dnsb6XrbO3gBXrcqK5N9Jokco3nXZZw3B5JiPt3MpyNMNjWz3rvuZXM7XSE3fyqVK
	 LqwkEDllOMw+4TdT5/eAKKdDOxF5kDAJSqYPLJqf03teDM21CryFECXuh3/6+SpRjhPat
	 0/D+eFpqbY98UJYJ7Mtv7VHZL1lLQ9EC7G9uK0PFiC1gQsxKA40p1qceOxKsSaq49IH+l
	 nesWgrUBzYKmNff1WzHaYuHXkxcr/bZ9XQ2J1ULBJdq4jraPk4c7r8l5L2uq4m82lxA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798024685;
	bh=DT8jNPlaYBSTpEuwKPVn1MY6OxKQXrmRH5lABe4WkRM=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ggtbqiJ1aM88NdrcHKI54mW+Y13grc8nEhvlNhqhg7rU9izt3Ht4Xq0JVhY20vyS2
	 pIAycrCm7bYqfVnEkuTsCUyfqkPMTpBXcjMNvr3sA17spZNHuQl5JgWo7e4nKrVB6D
	 cb1EnhjpjWO9EpLfGEK7CyyVfev/QhD17pHHzHyHgqFwxKg3bbKhXkFQsbO7reENyJ
	 q6YZwzZ6UO9oUoEw6p47i/0LVucVSIIQvgME0FRifmPaxVspF6AuCqmNApmiWg8nFo
	 m6DX1gqPr0x/wnHb2h3B1ogqvB60VAChjdgGUz144U8sUl4OJbO1wJV4l9wp/VgXpd
	 lq6Q8296tEbCg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DE20660B15;
	Wed, 23 Dec 2026 11:18:04 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 568F6352
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:18:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 4871E40A7A
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:18:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id z49zZY9RIAHp for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 11:18:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 052BD4062F
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.131;
 helo=smtpcmd12131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=SLg94A6+
Received: from smtpcmd12131.aruba.it (smtpcmd12131.aruba.it [62.149.156.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 052BD4062F
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:18:00 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gKM1xTesiV5J9gKM2xEgkK; Wed, 23 Dec 2026 12:17:58 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798024678; bh=N0qXy2WwArZiETN+LxfHDUEyEaiuk5LhvIgImCVzy4M=;
 h=From:To:Subject:Date:MIME-Version;
 b=SLg94A6+AO1lQLZZvIdKH5JIGnDRuMeF1nfcMn+NJC7KsYrVHCXiVcXYANjcbKM2W
 gz2q96VXFz+E5cvKvpKpw08CMKDO53PCgRj8uPC/SBkG63ggEJ3gbJ01h+uEjIRhnZ
 L/KEyiaZBHNlXP6nJwsTPuslXeREF1C7mZ9U5lrr+TlMsxAVbTzMTfPDRGpUrYTotG
 Yf+ZQhIPiG5fIdlamyihMkgBFvsdVKaqX39wXQl+bwwQ4H18JADCdp1FSINZBAl6T+
 ROu5b0a4iC/fEAy0w7gn9gj9VlxhhQWRi+atgQGiE1CQx0/kf+g1BIkk6o7CFI9QPw
 ZkVStu6YkKQZA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 12:17:47 +0100
Message-ID: <223293f1a607b5032ab8bed62881ca0b60afe096.1798024579.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <6a4cf38cedcfdcce654ac19581917a11a8a31ca2.1798024579.git.giulio.benetti@benettiengineering.com>
References: <6a4cf38cedcfdcce654ac19581917a11a8a31ca2.1798024579.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfDkD16XqdaFTTRV4dHnAaNJCZemM3ki1ulY9GkziwcWy7Pg+JzKFRA5ztYBbqUT4Bq9JLCmO3tbOv7q7iCU2zsVuu2lzC/LoG96/+GSChntx3oS1v9Mx
 OjsHPIhHGeKfTSwIMZd83HIYFEFVlp/VjON6cILU1HQ1U0GUo+cPZIIXTlZdTDzkW3aSayhpmKLUax1Bi/QshOS3CkG4J/hKdOSI9Kky3XUekPqtNTPK4PkE
Subject: [Buildroot] [PATCH v2 2/9] package/e2fsprogs: fix fuse2fs build
 with uClibc-ng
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

fuse2fs.c includes linux/xattr.h before sys/xattr.h, which doesn't work
with uClibc-ng, because both define XATTR_CREATE and XATTR_REPLACE:

sys/xattr.h:31:3: error: expected identifier before numeric constant
   31 |   XATTR_CREATE = 1,     /* set value, fail if attr already exists.  */

Add a patch to include sys/xattr.h first.

Fixes:
https://autobuild.buildroot.org/results/2c1/2c14abd9fb9bf7969791b71117ffdbb1ecf9ae6e/

Fixes: bb004ddba26e ("package/e2fsprogs: bump version to 1.47.3")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---

Changes in v2 of this subset of series 2682 (originally v3)
- Identify the introducing commit as requested by Thomas Petazzoni.

https://patchwork.buildroot.org/project/buildroot/list/?series=2682&state=*

 ...ude-sys-xattr.h-before-linux-xattr.h.patch | 49 +++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 package/e2fsprogs/0001-fuse2fs-include-sys-xattr.h-before-linux-xattr.h.patch

diff --git a/package/e2fsprogs/0001-fuse2fs-include-sys-xattr.h-before-linux-xattr.h.patch b/package/e2fsprogs/0001-fuse2fs-include-sys-xattr.h-before-linux-xattr.h.patch
new file mode 100644
index 0000000000..e8e40f4618
--- /dev/null
+++ b/package/e2fsprogs/0001-fuse2fs-include-sys-xattr.h-before-linux-xattr.h.patch
@@ -0,0 +1,49 @@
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
+Upstream: https://lore.kernel.org/linux-ext4/20261219141856.1244859-1-giulio.benetti@benettiengineering.com/
+[Giulio: backport to 1.47.4, which has no fuse4fs]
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
