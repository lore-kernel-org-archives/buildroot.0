Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92439606A31A
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 21:43:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=n+DLpiXM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=D6cr+zQz
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6DEDA81FDE;
	Wed,  9 Dec 2026 21:43:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0F4rR8CBixBY; Wed,  9 Dec 2026 21:43:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8A60F812A4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796852595;
	b=n98DBsZg1c1tL2xPvZpkfGMud/DLGtpVt7xtQs5A3IcOx3yXMoA9XT2AmZdjVM1UR7Jz
	 YUo5UFJg8Aa3CMAA2LhRoaNRQDKfBUCnl/B6I8OlF2ExH/2ErCC01SSZh1yQQYUBfzJvs
	 ACboinxnjj+4b3HV1OUz9eX/FwjFwzlhIu/yUtDkeqH7TOOGlSGd5qKbf1EkkFYS1DKJN
	 RkVRWhKitgIKEMgDrYWlpu5WgJU5rwvo+DbALLq9vNdOraASnfuBIzMGeulyjxvzZ1XqI
	 DItEzThfzN1fWg1fdc+/RrH1PiMDvN17g1BhqaJH5GvCjiJ5JqiEa7DvK0mAg4rXNXA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796852595;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=+c4s2omJ5skqkH/H7LuznvfiGo8oTiMt2WalDAZSA0M=;
	b=SoA599Q9rpUDyRQu1N0iiPXrucGoa2NAgNt7ksuZljAWQvZH3laGSAF8F+ju91f3pdNd
	 oMrkXRczTWMSFcFeQo+8uYhs0gcJYxFNWFplgj+/kFQPEjq9WzHa19L/rlxRKsMPXMSv1
	 OwKKqgdvB5kfGKklBpYU3F5qyBWcRoXZrS9BRaUbQRavwhsVTlUNSnILrRUiZ4UOp9Z7U
	 2k+ItB78RhJztKz82dX4tasaZWBPSvoeXt5fedUhzGHxmJRW/zz7GQF5hqM366/Eh4U0e
	 XhtAKOXhldkk3m3WxilsL+H5TErS+m4TQlw2ZXI31vTK9zegwLQh2+J7F0mTZchYKiA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=D6cr+zQz;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796852595;
	bh=+c4s2omJ5skqkH/H7LuznvfiGo8oTiMt2WalDAZSA0M=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=n+DLpiXMHTfFSHgeOD0VxqBqiSp3O9ohzzdWBlKUn7SA/NLQ/bW51a7ukCevBu4Hg
	 CbdHDoSQn2gl2+hyX5l4zvqbnaJiNWi1vlsbtePphEL65bAFoNzTF6gYNMBhNedQGr
	 9z4AIy4Eq/OOCgKfNS4ii/jFNQ0njacQnL5nFZfx5sZxKDJ6eABddKMqkohbkIEfWm
	 PYxIo3Z+FNOOyM3gqdMRMgdhM86SgjbAtDqXgHrwcjVzH7dBAlYJX5hrZSaSE1F2au
	 Vsz+rrHGE7hnlNnNhV4gi8FZ4cP6pbn4ZNlw+8E9O1Bw0qkRUHI79QpuYNqeqjPZzk
	 BL2ULJmuGHSGQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8A60F812A4;
	Wed,  9 Dec 2026 21:43:15 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 7F24D317
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 21:43:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 710B781FDE
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 21:43:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BYKQmukiWOpU for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 21:43:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 532DB81E85
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.132
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.132;
 helo=smtpcmd04132.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=D6cr+zQz
Received: from smtpcmd04132.aruba.it (smtpcmd04132.aruba.it [62.149.158.132])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 532DB81E85
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 21:43:13 +0000 (UTC)
Received: from localhost.localdomain ([80.183.149.96])
 by Aruba SMTP with ESMTPSA
 id bPRQxLhJstleFbPRQx17WQ; Wed, 09 Dec 2026 22:43:12 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796852593; bh=Zq3VC+73azgbRNZLVhDXSGkjUowWAa3uUvzw9Ijjncw=;
 h=From:To:Subject:Date:MIME-Version;
 b=D6cr+zQzTCM4AR+63eQLMeQ4fvb4hpjMSUQgQUYckU9AhvbSufVBbkJ4vuyWwB36m
 jsA94WFSBD3U4UvEbvLKucHkOGecR4z/m2uPMIxeEx95O2FeWGUk/9dTDJM055gaKM
 fXNrOpc+hkR5ctKnjYbBmAyBaT6H2TIy3ZAFMxnffHZ4Ukyy2vfOJ4ni+Or/W+x7qs
 t3eNCpRrLk9XsTeJ+ltdWCDp+Zoba52bcVOjhP1r2+CUrlnh+wtp7K0rNLIrVqjKhs
 YJpIj7+FNRrp6p6GjmxZ05nuPzuxQPN4lIU6UXLMI1t9fsUkhRbCGbE1YLBkElQqWk
 l91LfjGLCs3zg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Bernd Kuhls <bernd@kuhls.net>
Date: Wed,  9 Dec 2026 22:43:11 +0100
Message-ID: <20261209214312.3307129-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfJhmyP44TUCSriJjfK4Nqm9fQTL2hKNEgZDAKf5/4NJ180H3PAKVmBGUkdG6plA6NxwPj1SbKm/teoCDU/Ze7LbhXcvRN+IsN2L+wiSmMFkzHoHnjFUe
 MN/HbqzlLpi5dR7VBfaXd1WASfGcEzofCeOzpBaGWO8QscOOdh5qo4l0tyLDCDHrOgxul29MQaBwLZqGMxllWWPa8sAzlrwWPPjmQ21VupdSRamM7nOPKryD
 RF8qGphYOyHGkTtFpUZ79Ww8OU/jU1id4NzPtpOmhY1MC4wQvwcIuOzl0aBWqC22eOtZHVG5wCpvoKsTfcMQeA==
Subject: [Buildroot] [PATCH] package/wireless_tools: fix build with musl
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

ifrename.c uses basename() without including <libgen.h>. Recent musl
versions no longer declare it in <string.h>, so the build fails with
GCC >= 14:

ifrename.c:1816:15: error: implicit declaration of function 'basename' [-Wimplicit-function-declaration]

Add a patch including <libgen.h>. The upstream repository is archived.

Fixes:
https://autobuild.buildroot.org/results/c5c/c5cbfe5392ca03fda6d0957c29864d6a2b84e0b0

Assisted-By: Claude Opus 5.5
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...rename-include-libgen.h-for-basename.patch | 33 +++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 package/wireless_tools/0002-ifrename-include-libgen.h-for-basename.patch

diff --git a/package/wireless_tools/0002-ifrename-include-libgen.h-for-basename.patch b/package/wireless_tools/0002-ifrename-include-libgen.h-for-basename.patch
new file mode 100644
index 0000000000..39bc1f7e83
--- /dev/null
+++ b/package/wireless_tools/0002-ifrename-include-libgen.h-for-basename.patch
@@ -0,0 +1,33 @@
+From e23a4ed86cdb25df814efd46896414bedbca6588 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Wed, 9 Dec 2026 21:27:43 +0100
+Subject: [PATCH] ifrename: include libgen.h for basename()
+
+ifrename.c uses basename() but does not include <libgen.h>, it only
+works with C libraries that also declare basename() in <string.h>.
+Recent musl versions no longer do, so the build fails with GCC >= 14:
+
+ifrename.c:1816:15: error: implicit declaration of function 'basename' [-Wimplicit-function-declaration]
+
+Include <libgen.h>, which is the standard header for basename(). The
+POSIX version may modify its argument, which is fine here since
+linkpath is a malloc()ed buffer that is freed right after.
+
+Upstream: dead, the repository has been archived
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ ifrename.c | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/ifrename.c b/ifrename.c
+index 7b07a67..a9b32a2 100644
+--- a/ifrename.c
++++ b/ifrename.c
+@@ -48,6 +48,7 @@
+ #include <getopt.h>		/* getopt_long() */
+ #include <linux/sockios.h>	/* SIOCSIFNAME */
+ #include <fnmatch.h>		/* fnmatch() */
++#include <libgen.h>		/* basename() */
+ //#include <sys/syslog.h>
+ 
+ #include "iwlib.h"		/* Wireless Tools library */
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
