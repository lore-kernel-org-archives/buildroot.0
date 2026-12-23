Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B8C1606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 20:34:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=n7z2i4zE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=OfAuhlt7
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D99C5810D0;
	Wed, 23 Dec 2026 20:34:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WBU2jje3xTdm; Wed, 23 Dec 2026 20:34:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org C2BC880FA7
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798058093;
	b=TOnmwDZgHEZw05eMcs21SKj7XQDC3ynR7omuoYzM9+gc7VwMHaPPhNHJ0sWhfqdmE6sv
	 /h969yGTesIVI9dZ1vtmmDANlSvMwS8USG5SXUALDYBmTgYx6jxYjUq31g0XiGISyaCGz
	 T7KU+xYGJhh6Lg9eLtJLjMMJhEKM/9qwHJi0y+6MM4wr7/MHX1jfqNceY1DdmLlfoaIv6
	 FN23HN82uohG6Qwu8wpJzmU7wzoYu7kGZOuGip4Otna8l98SsOIbMgNsIePugNUuzQkoH
	 aMTRoBRZ4oWseiXESlmqKeO26wg6I4W/8pnchvf6BHloRGlJQ/vGNXit5CrCY2VJM9Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798058093;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=/NG8BkSacNa0J8osFxC+aGnKrNYsUSzD5ly8oaZ9WmA=;
	b=qyS8ZnR13BWDjnUHk6vRIrVtZ75XT2+QXYUgYdqtEOPLRYTYPj80exJaUnh1UFIvkNza
	 2fV5Mnq1BYdaLiaaSszImQvgglJVsJnRhUsf4e6NNLMUbGKLrOdPkcO2X6XFYbgrZDM+T
	 bKBBjYfWRIPr9PeA9ZKFPXwycZP45tKIEaxTtUhWf4w60hPJDaA0klwmu7PAyJzdduwuc
	 GEVA56MbZjgueL7UjvWdHK2P6IY9KblEabO0CHTCiGnEnRHlsw3IqpVG9Qe8MP5jkwUUd
	 a92zVVxTKK0SCpv4zEiQ6qhiCcmjtOqskqLQIH4bcR27foLTqh4orwvuvIVYLbBslgg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=OfAuhlt7;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798058093;
	bh=/NG8BkSacNa0J8osFxC+aGnKrNYsUSzD5ly8oaZ9WmA=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=n7z2i4zET1UFWDoT/yEPHmwhxQVah3gEd+W5IabWkaJds4gXA8vsNXRdMach+hITR
	 s+U7KyPQRLt0tBNQ0AR+0RmNBNOZmAR4zHWeA5llsmnTp/E3F7+oMYMxPzVIoFrQsa
	 Ip9aTBZDTPg0mmW8bg1hXtUcVEE/O66bvfQ+yykjaM5olt5wCECfljZEenjfMU7th8
	 C2AlcqivXAUcMc3q+dWDyi4v6mvoGsHh0NPxaJvjUvOYKDH1iP6uSvqV+chIqihv2n
	 gDD9xw6+CuNoIcDYWZmqpy4VuroWy57EnoBrJsdXz0BHPGPeu33cUG5zWOFNMsHXOh
	 MHrWoO4/81OKQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C2BC880FA7;
	Wed, 23 Dec 2026 20:34:53 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 45FA1345
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 20:34:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2ABCF80E86
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 20:34:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KrZbbBptPnCO for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 20:34:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 60E3880E0F
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=OfAuhlt7
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 60E3880E0F
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 20:34:45 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gT2oxpLaGkTaPgT2qxQe3c; Wed, 23 Dec 2026 21:34:44 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798058084; bh=cHw1aQsdQELskUG6Xg6EHvH797WBF9Vip3Xg0d7hD6M=;
 h=From:To:Subject:Date:MIME-Version;
 b=OfAuhlt7VFpg6Uvxtin0/irbeR9V9/UBT1RmZ2J9T9lCccad6REcItbTG0TjRyK5D
 FN2tOTyJ5z67iXK4dUOE4d21dp8wt5lysvA/+nX0xgGJwsOBLgbLHIc+6TkwBtKeJV
 Ii9UA4n1M0bqWMzRIfEz8Zua0SkoCMSDCHZ2pHcK5t+tKdlp0+yTVBwZ4Q2zx/6j24
 dk7rAl/+f6x/JXsBvQ97BatHLyoAgnD8hjXr7gxWkOhKHicN1c+HUnIgdOPbCdhzgZ
 DN1lI2PhWzVqJ5Gzc7uIRFS1BUNvPMkr7xbKkYemJgLWqEGx/zaDRutMY6k7qCpwcI
 mFBCEumc3dZ8A==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Alexander Egorenkov <egorenar-dev@posteo.net>
Date: Wed, 23 Dec 2026 21:34:40 +0100
Message-ID: <75bcc3e0e82eb7f161d2513f73024f0ef8664a9c.1798058051.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <b1b07d25df0bbd4c0ad6d46f9f162bbf20d4d350.1798058051.git.giulio.benetti@benettiengineering.com>
References: <b1b07d25df0bbd4c0ad6d46f9f162bbf20d4d350.1798058051.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfINJgWX6ZGvi+TnU84WHm377vSV/drfJCBgDnZNuY7Z43dXkkp1W/1bZdthQAX1ZAj495XkswgycJndFWsK/QFS8drHir87sxOnKYSsQZPEDuJV1KHOa
 3dK5fykUWr0VgYhxPvENrkyi/iRMizTIaiebENcgkMUg3nrdW8v1eSV6NcLvbO623aAHVSfbdRTgfuncxb6IuXjUGthoY5eznWwy94WQS3GyA/KymYIftf0e
 9Ko2jGfEDjTvhUkB+Pvvv3x1/Qov15tyLyou3Ld1U28=
Subject: [Buildroot] [PATCH 05/10] package/makedumpfile: fix build with musl
 and zlib-ng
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

musl defines PAGESIZE in limits.h. With zlib-ng, zlib.h no longer
includes limits.h before makedumpfile defines its own PAGESIZE()
macro. The later include in makedumpfile.c overrides that macro,
so the compiler tries to call an integer.

Include limits.h first and undefine PAGESIZE before defining the
macro for the dump page size.

Fixes:
https://autobuild.buildroot.org/results/df234d6c61e4a7c841a894455f06f90be39245f6

Fixes: 6a1c376492d6 ("package/makedumpfile: enable build with musl libc")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...03-avoid-PAGESIZE-conflict-with-musl.patch | 42 +++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 package/makedumpfile/0003-avoid-PAGESIZE-conflict-with-musl.patch

diff --git a/package/makedumpfile/0003-avoid-PAGESIZE-conflict-with-musl.patch b/package/makedumpfile/0003-avoid-PAGESIZE-conflict-with-musl.patch
new file mode 100644
index 0000000000..a050b63372
--- /dev/null
+++ b/package/makedumpfile/0003-avoid-PAGESIZE-conflict-with-musl.patch
@@ -0,0 +1,42 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Wed, 23 Dec 2026 13:20:20 +0100
+Subject: [PATCH] makedumpfile: avoid PAGESIZE conflict with musl
+
+On musl, limits.h can define PAGESIZE as an integer constant. If
+makedumpfile.c includes limits.h after makedumpfile.h, PAGESIZE()
+then tries to call that constant as a function. Whether this happens
+depends on which headers zlib.h includes.
+
+Include limits.h first and discard the libc definition before defining
+PAGESIZE() for the kernel dump.
+
+Upstream: https://lists.infradead.org/pipermail/kexec/2026-December/042941.html
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ makedumpfile.h | 2 ++
+ 1 file changed, 2 insertions(+)
+
+diff --git a/makedumpfile.h b/makedumpfile.h
+index 9cf59a8..29bd66f 100644
+--- a/makedumpfile.h
++++ b/makedumpfile.h
+@@ -16,6 +16,7 @@
+ #ifndef _MAKEDUMPFILE_H
+ #define _MAKEDUMPFILE_H
+ 
++#include <limits.h>
+ #include <stdio.h>
+ #include <stdlib.h>
+ #include <fcntl.h>
+@@ -169,6 +170,7 @@ test_bit(int nr, unsigned long addr)
+ #define PTOB(X)			(((unsigned long long)(X)) << PAGESHIFT())
+ #define BTOP(X)			(((unsigned long long)(X)) >> PAGESHIFT())
+ 
++#undef PAGESIZE
+ #define PAGESIZE()		(info->page_size)
+ #define PAGESHIFT()		(info->page_shift)
+ #define PAGEOFFSET(X)		(((unsigned long long)(X)) & (PAGESIZE() - 1))
+-- 
+2.47.3
+
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
