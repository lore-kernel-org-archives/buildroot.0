Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B0EA606A327
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 14:08:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=MBPMF3yQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=dRnk/hn1
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D76DB81EB0;
	Thu, 10 Dec 2026 14:08:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JzbZVNqXINmf; Thu, 10 Dec 2026 14:08:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BB09D81EA1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796911734;
	b=gfJolsswNDlKWpUDV++pQujxiYkRgNc+ARNQ3p81HGAzlVphtiFeORXQ4U2cUqkzZYZN
	 M0Ud10C+hu5OzG7whZlZRCQ8JfCNICmywFMFcX4IRhcwydu1dinaJHWS6D6BxtfcgekUR
	 eXddoC5FOaCGWz7nK7ukLk6ODAmSMpDxVxetrlP4m9RcORvDOAZ09jPbhVpHPxtf41Uqv
	 rDqrqsPnkhWdLF0YHcJhQF8Qd5VVsE4VYiCn03LwQ9aKQeDceLXBonxBdqRSedpvrLkNz
	 3je/EK3hLabZjn9FuYC/PDeukxsHjKeYln9m0Z62y2Q1phS9iUJTHyeJKBGyssIkFEw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796911734;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=1wkKlobasVaMfI6Rea73vK1XAzFt6KLz0e1dG6jqQOo=;
	b=dmcuHDxn89LU07IYeoUoWDpifRKaOHkJ3QGsrzt73mSXLZ2WUmaDIgJWR3voYhx2I4LE
	 rpvgMJymdz4/0MabNaxmXeK790dG9WKqMsCSFI1YFrDKvi+1A23Wpg086tqFtj8926WXI
	 rYo/wpNz1he4hcBjXPDys4w+2X0MBlBxTbkNdjiMlfh0fppVPBvR1FWiTmFlZx49pMWnD
	 Dqy9QmBfVEed/RbnRNPIua/9cw/31krEpIkh2HbHfcA3xvCrk5OG3ObOKH1MiMNcP2e+6
	 erHPQPuTWEACVtdDR7if7jsde7OVvdtMtciTZURVEwkJGyRJRs7dAZSWeN8d2oyJDCg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b="dRnk/hn1";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796911734;
	bh=1wkKlobasVaMfI6Rea73vK1XAzFt6KLz0e1dG6jqQOo=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=MBPMF3yQa7/ZecZqQukdPyayeBC5mDm9pM5+fMhsQFACW9cN15P+yFGFf/OTmOHmO
	 KSVyNXd/uwJ5da6qE3R5HQvbckfZzWbIwotojgMBKwo435aA8lJ/uqTOVW8FcYRh7t
	 K0jYjihOXEZDO/b4S7QiaAbtEfAex0jry8ribRCNuF6MLczd8/CDopHH5UmJKoJb5W
	 3Spx9FGzNRbm2OmdCKfXSZPOpY/4JZboh+N7oQpE0ICsSgMKiFBhzA35EFXUhAweGk
	 K6tSAXCZs7yQcF6njsf+0q2pa/QhRgLcvlUgS4elOOpFT0VOLJifRfIeprSAL/avAH
	 x/6J6e/tMVylw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BB09D81EA1;
	Thu, 10 Dec 2026 14:08:54 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 69080325
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:08:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 4F4A981339
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:08:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BCwRZoCYB8ic for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 14:08:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org EBE0181E54
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.133
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.133;
 helo=smtpdh18-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=dRnk/hn1
Received: from smtpdh18-2.aruba.it (smtpdh18-2.aruba.it [62.149.155.133])
 by smtp1.osuosl.org (Postfix) with ESMTPS id EBE0181E54
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:08:46 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id bepAxA7RxFYYXbepAx3vih; Thu, 10 Dec 2026 15:08:44 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796911724; bh=IruElZbqJ2qVo2xAyAgPzaiJ9uclKWCOUTE4WnL7k2w=;
 h=From:To:Subject:Date:MIME-Version;
 b=dRnk/hn1uhVZExsT3gSROG4vSSVRfnSs4T66Hme47hkseyJOfJgj+AJtSHSV1LBsS
 q6CaesLVU9AEG32fzu72iuHwQlX80/UIFTCa/i2vdgi6QKBx9iGxeliD15ZHoMK8m4
 wbdMqcDQk/LlOXyC3yOT/EAcV3Nndueah99IsSFJfDgHj089bDKHPgmwUMfAmXQyId
 5T7eqZWsiLWGmBUG6k8qGmX0/kSMGgjcMW/3dffUjoBTMF/dfSMMVB+eLNC3xCBshy
 e3p0ttcrhWqWhKNPZWyivhzFOQvTfSMrDQPYvK8y0obWNcM5VihDwYDBSrQ1PwEoSw
 +8r38mdZ7rDgw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 15:08:43 +0100
Message-ID: <20261210140843.1421767-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfJVhciMMsWZos0MkpMApCrlukUA+0fO5PJvpHDg0ZLkg8B1N2/nnMpOkXEYH6Yw/kgr1ar8GEGmew964ejWlcRuA8TtWrmSIKdbs1NTUDlbj7lbtBwSh
 1Uhg9BPAmDAechbedUvsYRxNOJS4ZhAlVLVkdTBuYCS0qUk2+ZszFyma0NSq/ZUyKAmPDhSdYXFRcjL+Sw1WHlKOFd9SGJkvvqsnOszePf9KP8C0D2LVfSNK
 bo3HhkmTUzUcu9Nbb+Yf57pMSXe0evD9CwmvG9l2BrzKEijPFPabtWS/+G9HHmssMp750MOzvD8VwmSwAwJHzg==
Subject: [Buildroot] [PATCH v2] package/acl: fix build with musl and kernel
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

struct xattr_args is only defined in <linux/xattr.h> since Linux 6.13,
but musl already defines __NR_getxattrat and __NR_setxattrat, so the
build fails with older kernel headers:

libmisc/xattrat.c:37:16: error: variable 'uargs' has initializer but incomplete type
libmisc/xattrat.c:38:18: error: 'struct xattr_args' has no member named 'value'

Add a patch defining a local structure with the same layout.

2.4.0 is the latest release.

Fixes: d1111db6fc1b96579d799acba3edc177de9dc7a9 ("package/acl: security bump version to 2.4.0")
Fixes:
https://autobuild.buildroot.org/results/4a7/4a783a3f96f6ac93a982e6672254b88a13a755e6

Tested-by: Yegor Yefremov <yegorslists@googlemail.com>
Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
V1->V2:
* add Fixes: tag pointing to the commit that introduced the issue, as
  suggested by Yegor Yefremov
* point the Upstream: tag to the acl-devel archive, as suggested by
  Yegor Yefremov
* add Yegor Yefremov's Tested-by
---
 ...ely-on-linux-xattr.h-for-struct-xatt.patch | 71 +++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 package/acl/0002-libmisc-do-not-rely-on-linux-xattr.h-for-struct-xatt.patch

diff --git a/package/acl/0002-libmisc-do-not-rely-on-linux-xattr.h-for-struct-xatt.patch b/package/acl/0002-libmisc-do-not-rely-on-linux-xattr.h-for-struct-xatt.patch
new file mode 100644
index 0000000000..2e87b631b4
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
+Upstream: https://lists.nongnu.org/archive/html/acl-devel/2026-12/msg00000.html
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
