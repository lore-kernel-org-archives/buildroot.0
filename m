Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 745DD606A31A
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 21:42:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=SSj1ayhr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=POslKzBM
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4A73F60A42;
	Wed,  9 Dec 2026 21:42:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xRfyBAcqSmaJ; Wed,  9 Dec 2026 21:42:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A0D4360B00
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796852574;
	b=adinqaDO1areYqu+pBxfQ72ugZpxG6WmDKBgk+Oa74zZ39Slo9vt6YwJw5nKucdZq2yT
	 XBImgN9qWRCe6U2irxN7o7SOXZ9UdgYLSl+hG0eXyeaon4adPFWnPhZ0UgpEneZvKK7M7
	 MeQr+iaZbAzVpn/lsbnpRyjl483TzKLhGhNHEjOBW3p2HebQTLP6cBkuBb4R9p/+PFhND
	 apr5uDyMcipMR5BPCMmGzv8o+Z7PdblUz6N27URbdJe0Xsj1BZXmGZPOga80Bzt/VxkYq
	 5A/IqOjbmi1tq+y1M0d4Yd9uMUAad8El6PhQDD7IjWKvCkfZ2HhtyWlTC8ywx8bZaxw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796852574;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=bzedD59LwC3VnBkNCfq57B44+fRo5K7usR1qNhRGo9o=;
	b=fyeo+KZO80n0TDfUNMhljzZCd5xmSe8UOYLWoKLXiZ1eugBHZLcSKgAnONcHqsezqN99
	 BxJ8MgVN/+xngaMGaBpBRW4n6zgXOcyGR3yT36nL8zNX2J+mtrHFz39p4nYKaV06KsbEM
	 755oTsEZTv/apEm5l6i4xWGkPBrWmuzobckmPt3bJP2jmYSMHtvxGOfSlkvwSS4ue0wyS
	 kogFXXjgTidBeXjNACEeIXpkDto36aZWy1+egLA8BzOjvH+NoWqp3VkGfcdeoI3We06Fv
	 eYRKjsZSk77y28ZP+5hLY6K9N2rjkUnbCn1SPBMlPkBheGYpIkudIBRd6IAByeeX7sw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796852574;
	bh=bzedD59LwC3VnBkNCfq57B44+fRo5K7usR1qNhRGo9o=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=SSj1ayhr1s+KBowq+cOBwA3sCs0mZyCzgZ6S/rPqFhSnwC+nco/6bPLO0khIEbQ4r
	 pl20rB/I0+vV+WO3frK4kd3BbEyrHUaksu1eiNxciHf15A0cOZu8g/Z0mxGd60QLVZ
	 HDfyeuC6lUyQO12LpPV2HV5qP9A5NYjWJQNmlUdkJcpNqJeEHGdvkLxwiuVjcHxuRD
	 lPua7+t76VymfWr2qE11KPMYJPnCn8SjDEWvkN2LMcHSiO3+D1jalEuOpH0V2DWS3D
	 YKhn+nA6etXgSunZT5OAQwJaMokA/jMntYCmMDWOd4T6Fq4ajH9k4rT0+itJn84tfe
	 2cCK3XKEcd3jQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A0D4360B00;
	Wed,  9 Dec 2026 21:42:54 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 5F166372
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 21:42:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 45E6780CA9
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 21:42:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XWoW-iRBh8hm for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 21:42:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C90A681157
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.132
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.132;
 helo=smtpcmd04132.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=POslKzBM
Received: from smtpcmd04132.aruba.it (smtpcmd04132.aruba.it [62.149.158.132])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C90A681157
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 21:42:49 +0000 (UTC)
Received: from localhost.localdomain ([80.183.149.96])
 by Aruba SMTP with ESMTPSA
 id bPR1xLh9RtleFbPR2x17SV; Wed, 09 Dec 2026 22:42:48 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796852568; bh=x49AZa8T8F1Qzzg86iNqUeBfcU/TKz8RtgHKUyO7K5s=;
 h=From:To:Subject:Date:MIME-Version;
 b=POslKzBMPTfSqQUQLs2SPfXRYQ8s4zue6TuldGIEKKemeokfcvld1owA5reDJqbD3
 sFfozMwSVFFMKKNQfKDwZXBliv3WK3WvpoA7Q5WdztouTEg7E51muDMqJIKryTpEes
 58wzK/v8r987vJgm8IurUDcF4LLSYQSjb2tIuhklsq5RSukyMfQJAmp3+K5HSkeSYr
 44FNqrwMGuXISrqfR8OL+e8I14cllSkEJ3zM/NRK/ftDHFSIkw5D3NmuIeZX3WwhDg
 9XyW6U2jsMUR36rqWbZ62yRmifw6NGpSEzh22wOG1JSRKNuLsPLa4K2aFkhxgB0+nU
 c8yPtLJkm9lZw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Wed,  9 Dec 2026 22:42:47 +0100
Message-ID: <20261209214247.3306219-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfNurjIinWp7jlZVGgqhB26g3tHgpAurLkDJnAt2nn6Ev4E0630g5rU2zEZZZP6RCvohRkRmItuI/ky3NTt2vytF5v6ZWk8jnUd1b/yLi1heSyhN7SW5Y
 2rz6v4JKpHzZNP28ofxxFsM5sR+TY3vw6CYpmVH86HBP1sulIsHXHJ14vWfsKXwKJQ1qswr/Po6zJ9eWq5EkQTpSTwHLHJLTVKdMhUXHac3AsBPSj7sWOkMh
 WTACoRpoFQmEMDFtoY12RVOuKdFK+L8Lu6gOSWUbDDnzY6f4LK4jW8pnrJiawUOJTM0WZATA6myhBwAMfZepTg==
Subject: [Buildroot] [PATCH] package/acl: fix build with musl and kernel
 headers < 6.13
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

struct xattr_args is only defined in <linux/xattr.h> since Linux 6.13,
but musl already defines __NR_getxattrat and __NR_setxattrat, so the
build fails with older kernel headers:

libmisc/xattrat.c:37:16: error: variable 'uargs' has initializer but incomplete type
libmisc/xattrat.c:38:18: error: 'struct xattr_args' has no member named 'value'

Add a patch defining a local structure with the same layout.

2.4.0 is the latest release.

Fixes:
https://autobuild.buildroot.org/results/4a7/4a783a3f96f6ac93a982e6672254b88a13a755e6

Assisted-By: Claude Opus 5.5
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...ely-on-linux-xattr.h-for-struct-xatt.patch | 71 +++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 package/acl/0002-libmisc-do-not-rely-on-linux-xattr.h-for-struct-xatt.patch

diff --git a/package/acl/0002-libmisc-do-not-rely-on-linux-xattr.h-for-struct-xatt.patch b/package/acl/0002-libmisc-do-not-rely-on-linux-xattr.h-for-struct-xatt.patch
new file mode 100644
index 0000000000..9965b65292
--- /dev/null
+++ b/package/acl/0002-libmisc-do-not-rely-on-linux-xattr.h-for-struct-xatt.patch
@@ -0,0 +1,71 @@
+From 6336f4a8da9bb97830fcc562864823af9ac75f79 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Wed, 9 Dec 2026 21:29:27 +0100
+Subject: [PATCH] libmisc: do not rely on <linux/xattr.h> for struct xattr_args
+
+struct xattr_args has only been defined in <linux/xattr.h> since
+Linux 6.13, but the C library may define __NR_getxattrat and
+__NR_setxattrat on its own, which is the case with musl. When building
+with older kernel headers, the build then fails with:
+
+libmisc/xattrat.c:37:16: error: variable 'uargs' has initializer but incomplete type
+libmisc/xattrat.c:38:18: error: 'struct xattr_args' has no member named 'value'
+
+Define a local structure with the same layout, which is part of the
+kernel ABI, instead.
+
+Upstream: submitted to acl-devel@nongnu.org on 2026-12-09
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ libmisc/xattrat.c | 17 ++++++++++++++---
+ 1 file changed, 14 insertions(+), 3 deletions(-)
+
+diff --git a/libmisc/xattrat.c b/libmisc/xattrat.c
+index a85ad78..cab8c93 100644
+--- a/libmisc/xattrat.c
++++ b/libmisc/xattrat.c
+@@ -18,7 +18,7 @@
+ */
+ 
+ #include "config.h"
+-#include <linux/xattr.h>
++#include <stdint.h>
+ #include <sys/syscall.h>
+ #include <unistd.h>
+ #include <errno.h>
+@@ -27,6 +27,17 @@
+ 
+ #pragma GCC diagnostic ignored "-Wunused-parameter"
+ 
++/*
++ * Same layout as struct xattr_args from <linux/xattr.h>, which only
++ * defines it since Linux 6.13, while the C library may already define
++ * __NR_getxattrat and __NR_setxattrat.
++ */
++struct acl_xattr_args {
++	uint64_t value;
++	uint32_t size;
++	uint32_t flags;
++};
++
+ #include "xattrat.h"
+ 
+ ssize_t
+@@ -34,7 +45,7 @@ getxattrat(int dirfd, const char *path, int at_flags, const char *name,
+ 	   void *value, size_t size)
+ {
+ #ifdef __NR_getxattrat
+-	struct xattr_args uargs = {
++	struct acl_xattr_args uargs = {
+ 		.value = (unsigned long)value,
+ 		.size = size,
+ 	};
+@@ -52,7 +63,7 @@ setxattrat(int dirfd, const char *path, int at_flags, const char *name,
+ 	   const void *value, size_t size, int flags)
+ {
+ #ifdef __NR_setxattrat
+-	struct xattr_args uargs = {
++	struct acl_xattr_args uargs = {
+ 		.value = (unsigned long)value,
+ 		.size = size,
+ 		.flags = flags,
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
