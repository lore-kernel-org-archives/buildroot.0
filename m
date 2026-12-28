Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 017D2606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 02:47:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=sDMQlG4S
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id BBA26605E9;
	Mon, 28 Dec 2026 02:47:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4qeg_dNojCSl; Mon, 28 Dec 2026 02:47:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 2BA9E605F8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798426069;
	b=Odyw4wZdq4Gfwx1XC2rwAWyj4AYqEiAhxUTHGdlj0NuAmMclY3R3IkBdgCXjShIh3S3X
	 8mNd2D6vCHapUh6v4H3e/Q8sX2YTPCQ29sOkZdPbF5xwb9hv9Gfh9hW7EUw2w2yOM9V4C
	 PFaWVkvnImohrHvwx14l0tul/oV5VSjxnMjq7m+3u5SSYSebdNstq6UVK5xPlef/aldgY
	 +dIoR8CPzu35C4/SOTxwfDsrKKceCkwc8dHPZoERukh1tmTO/MoDoTOhNJW05o4VaSBid
	 KrPzAf24dGYPPG4yJGy2Bw4hG6clA5Ao4dxhn2oqLkZ5rvIVTNAsubFrTkXRQFSsYGw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798426069;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:Date:
	 To:Message-ID:Mail-Followup-To:MIME-Version:Content-Disposition:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=jSllVbhPGNa3IYUWCwOQUQ0SOeFatQRsfc/Gw3Htk80=;
	b=m5KCYCeAPmouY8UbUwB+1LlCTX+lIONpCSNiUUFpVGfXyirYfQDO/53txxHP5+Xu82iW
	 GQjpF3tsA47xToFdVsoUEin1dArhgjEOcJR7v7mBNBYy6WXEyMqtv8LUCt56YznqrP1lk
	 acjea3wrrsr8mtGrhxZVy+atbI98KUHq3E20Cns+bcnA+pNq/Rcw+uWtLTIyzB3jiKlUb
	 mZFzywRzqg6ohxuXBfJ104ivgO1hxhvpdv6VXZGnUeThMsgdTO2sLTiDmwoT6aRmtUmlO
	 uppE84cr4s5qNv6J0lgjl77+nzZuPmyegIOLY8dK2cnjiiBbmpF8BhgTRg0fFS0lyzw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798426069;
	bh=jSllVbhPGNa3IYUWCwOQUQ0SOeFatQRsfc/Gw3Htk80=;
	h=Date:To:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:From;
	b=sDMQlG4S0TOv/yNsUNjHXZVMmCR7q7wgdkyH5SkySIJuFK09K6gStra/igkPJkuE1
	 +6j0AO5MZUjCF4RH6mUcKhDHDKl+0WbbS1Tjv+mWuuvxAFIqIW0t3kKCtKsTHIziOb
	 TzqT14huWVKVNX0Pc0QRreAECSlCCXi3Ffws7y8E9+rlxcEVy/d3J+GEFe6TXCJFGs
	 Ej/c8UcBX3jipyX1lb18jfootw3Lj4mX9vTYlUyHVDPeDlRRjCuiaEUJWj4Q4hGthX
	 T4P2WKEVrFCYT1gWCTaZoVJFQBpKpnbeUqwn7l+uLDJQKCf0u1wreRxdVB4OITBA9P
	 zCpj/ao3/zQSg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2BA9E605F8;
	Mon, 28 Dec 2026 02:47:49 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 6853043
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 02:47:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4E604605F8
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 02:47:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LjoyEYwZVwVZ for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 02:47:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 9342B605E9
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=89.238.66.15;
 helo=helium.openadk.org; envelope-from=wbx@openadk.org; receiver=<UNKNOWN> 
Received: from helium.openadk.org (helium.openadk.org [89.238.66.15])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9342B605E9
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 02:47:45 +0000 (UTC)
Received: from waldemar-brodkorb.de
 (ipservice-092-208-068-011.092.208.pools.vodafone-ip.de [92.208.68.11])
 by helium.openadk.org (Postfix) with ESMTPSA id 840A331E01CB
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 03:47:42 +0100 (CET)
Date: Mon, 28 Dec 2026 03:47:35 +0100
To: buildroot@buildroot.org
Message-ID: <azHNx0mTyMuX1F_J@waldemar-brodkorb.de>
Mail-Followup-To: buildroot@buildroot.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
Subject: [Buildroot] [PATCH] package/uclibc: security bump to 1.0.61
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Waldemar Brodkorb via buildroot <buildroot@buildroot.org>
Reply-To: Waldemar Brodkorb <wbx@openadk.org>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

All three patches are applied upstream.

See here for changes in this release:
https://github.com/wbx-github/uclibc-ng/commits/v1.0.61/

See the mailing list post for the two security issues fixed:
https://lists.uclibc-ng.org/sympa/arc/devel/2026-12/msg00165.html

No CVE's assigned yet.

Signed-off-by: Waldemar Brodkorb <wbx@openadk.org>
---
 ...s-parenthesize-the-syscall-arguments.patch | 185 ------------------
 ...02-renameat2-add-new-syscall-wrapper.patch |  70 -------
 ...th.h-declare-isinf-isinff-and-isinfl.patch |  62 ------
 package/uclibc/uclibc.hash                    |   4 +-
 package/uclibc/uclibc.mk                      |   2 +-
 5 files changed, 3 insertions(+), 320 deletions(-)
 delete mode 100644 package/uclibc/0001-mips-parenthesize-the-syscall-arguments.patch
 delete mode 100644 package/uclibc/0002-renameat2-add-new-syscall-wrapper.patch
 delete mode 100644 package/uclibc/0003-math.h-declare-isinf-isinff-and-isinfl.patch

diff --git a/package/uclibc/0001-mips-parenthesize-the-syscall-arguments.patch b/package/uclibc/0001-mips-parenthesize-the-syscall-arguments.patch
deleted file mode 100644
index e2f9beb29c..0000000000
--- a/package/uclibc/0001-mips-parenthesize-the-syscall-arguments.patch
+++ /dev/null
@@ -1,185 +0,0 @@
-From bbc1470d5d1c0f206cfdc3e9ebf60f6fd9cd3961 Mon Sep 17 00:00:00 2001
-From: ramin <lordrasmus@gmail.com>
-Date: Sat, 7 Nov 2026 12:04:15 +0100
-Subject: [PATCH] mips: parenthesize the syscall arguments
-
-The register setup in internal_syscallN cast each argument without
-parentheses, (ARG_TYPE) arg2.  An argument like "value ? &itv32 : NULL"
-then reads ((long) value) ? &itv32 : NULL, and the pointer goes into a
-long without a cast.  With UCLIBC_USE_TIME64 on 32-bit mips the build
-stops in getitimer, sched_rr_get_interval, timer_gettime and
-timerfd_gettime:
-
-  error: initialization of 'long int' from 'struct __itimerval32_struct *'
-  makes integer from pointer without a cast [-Wint-conversion]
-
-Upstream: https://github.com/wbx-github/uclibc-ng/commit/bbc1470d5d1c0f206cfdc3e9ebf60f6fd9cd3961
-Signed-off-by: Ramin Moussavi <lordrasmus@gmail.com>
-Signed-off-by: Waldemar Brodkorb <wbx@openadk.org>
----
- libc/sysdeps/linux/mips/bits/syscalls.h | 72 ++++++++++++-------------
- 1 file changed, 36 insertions(+), 36 deletions(-)
-
-diff --git a/libc/sysdeps/linux/mips/bits/syscalls.h b/libc/sysdeps/linux/mips/bits/syscalls.h
-index ee569ee22..10d759a71 100644
---- a/libc/sysdeps/linux/mips/bits/syscalls.h
-+++ b/libc/sysdeps/linux/mips/bits/syscalls.h
-@@ -85,7 +85,7 @@
- 									\
- 	{								\
- 	register ARG_TYPE __v0 __asm__("$2") ncs_init;			\
--	register ARG_TYPE __a0 __asm__("$4") = (ARG_TYPE) arg1;		\
-+	register ARG_TYPE __a0 __asm__("$4") = (ARG_TYPE) (arg1);		\
- 	register ARG_TYPE __a3 __asm__("$7");				\
- 	__asm__ __volatile__ (						\
- 	".set\tnoreorder\n\t"						\
-@@ -107,8 +107,8 @@
- 									\
- 	{								\
- 	register ARG_TYPE __v0 __asm__("$2") ncs_init;			\
--	register ARG_TYPE __a0 __asm__("$4") = (ARG_TYPE) arg1;		\
--	register ARG_TYPE __a1 __asm__("$5") = (ARG_TYPE) arg2;		\
-+	register ARG_TYPE __a0 __asm__("$4") = (ARG_TYPE) (arg1);		\
-+	register ARG_TYPE __a1 __asm__("$5") = (ARG_TYPE) (arg2);		\
- 	register ARG_TYPE __a3 __asm__("$7");				\
- 	__asm__ __volatile__ (						\
- 	".set\tnoreorder\n\t"						\
-@@ -130,9 +130,9 @@
- 									\
- 	{								\
- 	register ARG_TYPE __v0 __asm__("$2") ncs_init;			\
--	register ARG_TYPE __a0 __asm__("$4") = (ARG_TYPE) arg1;		\
--	register ARG_TYPE __a1 __asm__("$5") = (ARG_TYPE) arg2;		\
--	register ARG_TYPE __a2 __asm__("$6") = (ARG_TYPE) arg3;		\
-+	register ARG_TYPE __a0 __asm__("$4") = (ARG_TYPE) (arg1);		\
-+	register ARG_TYPE __a1 __asm__("$5") = (ARG_TYPE) (arg2);		\
-+	register ARG_TYPE __a2 __asm__("$6") = (ARG_TYPE) (arg3);		\
- 	register ARG_TYPE __a3 __asm__("$7");				\
- 	__asm__ __volatile__ (						\
- 	".set\tnoreorder\n\t"						\
-@@ -154,10 +154,10 @@
- 									\
- 	{								\
- 	register ARG_TYPE __v0 __asm__("$2") ncs_init;			\
--	register ARG_TYPE __a0 __asm__("$4") = (ARG_TYPE) arg1;		\
--	register ARG_TYPE __a1 __asm__("$5") = (ARG_TYPE) arg2;		\
--	register ARG_TYPE __a2 __asm__("$6") = (ARG_TYPE) arg3;		\
--	register ARG_TYPE __a3 __asm__("$7") = (ARG_TYPE) arg4;		\
-+	register ARG_TYPE __a0 __asm__("$4") = (ARG_TYPE) (arg1);		\
-+	register ARG_TYPE __a1 __asm__("$5") = (ARG_TYPE) (arg2);		\
-+	register ARG_TYPE __a2 __asm__("$6") = (ARG_TYPE) (arg3);		\
-+	register ARG_TYPE __a3 __asm__("$7") = (ARG_TYPE) (arg4);		\
- 	__asm__ __volatile__ (						\
- 	".set\tnoreorder\n\t"						\
- 	cs_init								\
-@@ -187,10 +187,10 @@
- 	int* array = FORCE_FRAME_POINTER;				\
- 	{								\
- 	register long __v0 __asm__("$2") ncs_init;			\
--	register long __a0 __asm__("$4") = (long) arg1;			\
--	register long __a1 __asm__("$5") = (long) arg2;			\
--	register long __a2 __asm__("$6") = (long) arg3;			\
--	register long __a3 __asm__("$7") = (long) arg4;			\
-+	register long __a0 __asm__("$4") = (long) (arg1);			\
-+	register long __a1 __asm__("$5") = (long) (arg2);			\
-+	register long __a2 __asm__("$6") = (long) (arg3);			\
-+	register long __a3 __asm__("$7") = (long) (arg4);			\
- 	__asm__ __volatile__ (						\
- 	".set\tnoreorder\n\t"						\
- 	"subu\t$29, 32\n\t"                                             \
-@@ -202,7 +202,7 @@
- 	".set\treorder"						        \
- 	: "=r" (__v0), "+r" (__a3)					\
- 	: input, "r" (__a0), "r" (__a1), "r" (__a2),			\
--	  "r" ((long)arg5), "r" (array)					\
-+	  "r" ((long) (arg5)), "r" (array)					\
- 	: __SYSCALL_CLOBBERS);						\
- 	err = __a3;							\
- 	_sys_result = __v0;						\
-@@ -217,10 +217,10 @@
- 	int* array = FORCE_FRAME_POINTER;				\
- 	{								\
- 	register long __v0 __asm__("$2") ncs_init;			\
--	register long __a0 __asm__("$4") = (long) arg1;			\
--	register long __a1 __asm__("$5") = (long) arg2;			\
--	register long __a2 __asm__("$6") = (long) arg3;			\
--	register long __a3 __asm__("$7") = (long) arg4;			\
-+	register long __a0 __asm__("$4") = (long) (arg1);			\
-+	register long __a1 __asm__("$5") = (long) (arg2);			\
-+	register long __a2 __asm__("$6") = (long) (arg3);			\
-+	register long __a3 __asm__("$7") = (long) (arg4);			\
- 	__asm__ __volatile__ (						\
- 	".set\tnoreorder\n\t"                                           \
- 	"subu\t$29, 32\n\t"                                             \
-@@ -233,7 +233,7 @@
- 	".set\treorder"						        \
- 	: "=r" (__v0), "+r" (__a3)					\
- 	: input, "r" (__a0), "r" (__a1), "r" (__a2),			\
--	  "r" ((long)arg5), "r" ((long)arg6), "r" (array)		\
-+	  "r" ((long) (arg5)), "r" ((long) (arg6)), "r" (array)		\
- 	: __SYSCALL_CLOBBERS);						\
- 	err = __a3;							\
- 	_sys_result = __v0;						\
-@@ -248,10 +248,10 @@
- 	int* array = FORCE_FRAME_POINTER;				\
- 	{								\
- 	register long __v0 __asm__("$2") ncs_init;			\
--	register long __a0 __asm__("$4") = (long) arg1;			\
--	register long __a1 __asm__("$5") = (long) arg2;			\
--	register long __a2 __asm__("$6") = (long) arg3;			\
--	register long __a3 __asm__("$7") = (long) arg4;			\
-+	register long __a0 __asm__("$4") = (long) (arg1);			\
-+	register long __a1 __asm__("$5") = (long) (arg2);			\
-+	register long __a2 __asm__("$6") = (long) (arg3);			\
-+	register long __a3 __asm__("$7") = (long) (arg4);			\
- 	__asm__ __volatile__ (						\
- 	".set\tnoreorder\n\t"						\
- 	"subu\t$29, 32\n\t"                                             \
-@@ -265,7 +265,7 @@
- 	".set\treorder"							\
- 	: "=r" (__v0), "+r" (__a3)					\
- 	: input, "r" (__a0), "r" (__a1), "r" (__a2),			\
--	  "r" ((long)arg5), "r" ((long)arg6), "r" ((long)arg7),		\
-+	  "r" ((long) (arg5)), "r" ((long) (arg6)), "r" ((long) (arg7)),		\
- 	  "r" (array)							\
- 	: __SYSCALL_CLOBBERS);						\
- 	err = __a3;							\
-@@ -290,11 +290,11 @@
- 									\
- 	{								\
- 	register ARG_TYPE __v0 __asm__("$2") ncs_init;			\
--	register ARG_TYPE __a0 __asm__("$4") = (ARG_TYPE) arg1; 	\
--	register ARG_TYPE __a1 __asm__("$5") = (ARG_TYPE) arg2; 	\
--	register ARG_TYPE __a2 __asm__("$6") = (ARG_TYPE) arg3; 	\
--	register ARG_TYPE __a3 __asm__("$7") = (ARG_TYPE) arg4; 	\
--	register ARG_TYPE __a4 __asm__("$8") = (ARG_TYPE) arg5; 	\
-+	register ARG_TYPE __a0 __asm__("$4") = (ARG_TYPE) (arg1); 	\
-+	register ARG_TYPE __a1 __asm__("$5") = (ARG_TYPE) (arg2); 	\
-+	register ARG_TYPE __a2 __asm__("$6") = (ARG_TYPE) (arg3); 	\
-+	register ARG_TYPE __a3 __asm__("$7") = (ARG_TYPE) (arg4); 	\
-+	register ARG_TYPE __a4 __asm__("$8") = (ARG_TYPE) (arg5); 	\
- 	__asm__ __volatile__ ( 						\
- 	".set\tnoreorder\n\t" 						\
- 	cs_init								\
-@@ -315,12 +315,12 @@
- 									\
- 	{								\
- 	register ARG_TYPE __v0 __asm__("$2") ncs_init;			\
--	register ARG_TYPE __a0 __asm__("$4") = (ARG_TYPE) arg1; 	\
--	register ARG_TYPE __a1 __asm__("$5") = (ARG_TYPE) arg2; 	\
--	register ARG_TYPE __a2 __asm__("$6") = (ARG_TYPE) arg3; 	\
--	register ARG_TYPE __a3 __asm__("$7") = (ARG_TYPE) arg4; 	\
--	register ARG_TYPE __a4 __asm__("$8") = (ARG_TYPE) arg5; 	\
--	register ARG_TYPE __a5 __asm__("$9") = (ARG_TYPE) arg6; 	\
-+	register ARG_TYPE __a0 __asm__("$4") = (ARG_TYPE) (arg1); 	\
-+	register ARG_TYPE __a1 __asm__("$5") = (ARG_TYPE) (arg2); 	\
-+	register ARG_TYPE __a2 __asm__("$6") = (ARG_TYPE) (arg3); 	\
-+	register ARG_TYPE __a3 __asm__("$7") = (ARG_TYPE) (arg4); 	\
-+	register ARG_TYPE __a4 __asm__("$8") = (ARG_TYPE) (arg5); 	\
-+	register ARG_TYPE __a5 __asm__("$9") = (ARG_TYPE) (arg6); 	\
- 	__asm__ __volatile__ ( 						\
- 	".set\tnoreorder\n\t" 						\
- 	cs_init								\
--- 
-2.47.3
-
diff --git a/package/uclibc/0002-renameat2-add-new-syscall-wrapper.patch b/package/uclibc/0002-renameat2-add-new-syscall-wrapper.patch
deleted file mode 100644
index 86818452ce..0000000000
--- a/package/uclibc/0002-renameat2-add-new-syscall-wrapper.patch
+++ /dev/null
@@ -1,70 +0,0 @@
-From 8201708234efe3ce182beaac42cee84166bea78b Mon Sep 17 00:00:00 2001
-From: Waldemar Brodkorb <wbx@openadk.org>
-Date: Fri, 20 Nov 2026 05:37:52 +0100
-Subject: [PATCH] renameat2: add new syscall wrapper
-
-Upstream: https://github.com/wbx-github/uclibc-ng/commit/8201708234efe3ce182beaac42cee84166bea78b
-Signed-off-by: Waldemar Brodkorb <wbx@openadk.org>
----
- include/stdio.h                       | 16 ++++++++++++++++
- libc/sysdeps/linux/common/renameat2.c | 21 +++++++++++++++++++++
- 2 files changed, 37 insertions(+)
- create mode 100644 libc/sysdeps/linux/common/renameat2.c
-
-diff --git a/include/stdio.h b/include/stdio.h
-index a48fa9b78..5069bc65e 100644
---- a/include/stdio.h
-+++ b/include/stdio.h
-@@ -157,6 +157,22 @@ extern int renameat (int __oldfd, const char *__old, int __newfd,
- libc_hidden_proto(renameat)
- #endif
- 
-+#ifdef __USE_GNU
-+/* Flags for renameat2.  */
-+# define RENAME_NOREPLACE (1 << 0)
-+# define AT_RENAME_NOREPLACE 0x0001
-+# define RENAME_EXCHANGE (1 << 1)
-+# define AT_RENAME_EXCHANGE 0x0002
-+# define RENAME_WHITEOUT (1 << 2)
-+# define AT_RENAME_WHITEOUT 0x0004
-+
-+/* Rename file OLD relative to OLDFD to NEW relative to NEWFD, with
-+   additional flags.  */
-+extern int renameat2 (int __oldfd, const char *__old, int __newfd,
-+		      const char *__new, unsigned int __flags) __THROW;
-+libc_hidden_proto(renameat2)
-+#endif
-+
- __BEGIN_NAMESPACE_STD
- /* Create a temporary file and open it read/write.
- 
-diff --git a/libc/sysdeps/linux/common/renameat2.c b/libc/sysdeps/linux/common/renameat2.c
-new file mode 100644
-index 000000000..efab4e019
---- /dev/null
-+++ b/libc/sysdeps/linux/common/renameat2.c
-@@ -0,0 +1,21 @@
-+/*
-+ * renameat2() for uClibc-ng
-+ * Licensed under the LGPL v2.1, see the file COPYING.LIB in this tarball.
-+ */
-+
-+#include <stdio.h>
-+#include <fcntl.h>
-+#include <sysdep.h>
-+#include <errno.h>
-+
-+int
-+renameat2 (int oldfd, const char *old, int newfd, const char *new, unsigned int flags)
-+{
-+#ifdef __NR_renameat2
-+  return INLINE_SYSCALL (renameat2, 5, oldfd, old, newfd, new, flags);
-+#else
-+  __set_errno(ENOSYS);
-+  return -1;
-+#endif
-+}
-+libc_hidden_def (renameat2)
--- 
-2.47.3
-
diff --git a/package/uclibc/0003-math.h-declare-isinf-isinff-and-isinfl.patch b/package/uclibc/0003-math.h-declare-isinf-isinff-and-isinfl.patch
deleted file mode 100644
index 46a40e385b..0000000000
--- a/package/uclibc/0003-math.h-declare-isinf-isinff-and-isinfl.patch
+++ /dev/null
@@ -1,62 +0,0 @@
-From 4d4a92707e06d769ccd9293591f94278933984ad Mon Sep 17 00:00:00 2001
-From: ramin <lordrasmus@gmail.com>
-Date: Wed, 9 Dec 2026 23:13:24 +0100
-Subject: [PATCH] math.h: declare isinf, isinff and isinfl
-
-4eff1032b exported isinf, isinff and isinfl from libm, but <math.h>
-still declares only __isinf, __isinff and __isinfl.  A configure check
-that only links, like safeclib's, now finds isinfl, and the build then
-fails on the implicit declaration:
-
-https://autobuild.buildroot.org/results/cb3/cb3eafb317d4867b2213fb48ecb474fd558905e6
-
-Declare them under __USE_MISC like glibc, except isinf for C++11,
-where it conflicts with std::isinf.  finite stays undeclared: libm
-has no public symbol for it.
-
-Upstream: https://github.com/wbx-github/uclibc-ng/commit/4d4a92707e06d769ccd9293591f94278933984ad
-Signed-off-by: Ramin Moussavi <lordrasmus@gmail.com>
-Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
----
- include/math.h                             |  2 ++
- libc/sysdeps/linux/common/bits/mathcalls.h | 10 +++++-----
- 2 files changed, 7 insertions(+), 5 deletions(-)
-
-diff --git a/include/math.h b/include/math.h
-index 39d0a9b51..5e9aeacda 100644
---- a/include/math.h
-+++ b/include/math.h
-@@ -100,7 +100,9 @@ __BEGIN_DECLS
- #define __MATH_PRECNAME(name,r)  __CONCAT(name,r)
- #define _Mdouble_BEGIN_NAMESPACE __BEGIN_NAMESPACE_STD
- #define _Mdouble_END_NAMESPACE   __END_NAMESPACE_STD
-+#define __MATH_DECLARING_DOUBLE
- #include <bits/mathcalls.h>
-+#undef __MATH_DECLARING_DOUBLE
- #undef	_Mdouble_
- #undef _Mdouble_BEGIN_NAMESPACE
- #undef _Mdouble_END_NAMESPACE
-diff --git a/libc/sysdeps/linux/common/bits/mathcalls.h b/libc/sysdeps/linux/common/bits/mathcalls.h
-index 425a43983..15b668235 100644
---- a/libc/sysdeps/linux/common/bits/mathcalls.h
-+++ b/libc/sysdeps/linux/common/bits/mathcalls.h
-@@ -231,14 +231,14 @@ __MATHDECL_PRIV (int,finite,, (_Mdouble_ __value), (__const__))
- _Mdouble_END_NAMESPACE
- 
- #ifdef __USE_MISC
--#if 0
-+/* isinf conflicts with C++11, isinff and isinfl do not.  */
-+# if !defined __cplusplus || __cplusplus < 201103L \
-+     || !defined __MATH_DECLARING_DOUBLE
- /* Return 0 if VALUE is finite or NaN, +1 if it
-    is +Infinity, -1 if it is -Infinity.  */
--__MATHDECL_PRIV (int,isinf,, (_Mdouble_ __value), (__const__))
-+__MATHDECL_1 (int,isinf,, (_Mdouble_ __value)) __attribute__ ((__const__));
-+# endif
- 
--/* Return nonzero if VALUE is finite and not NaN.  */
--__MATHDECL_PRIV (int,finite,, (_Mdouble_ __value), (__const__))
--#endif
- /* Return the remainder of X/Y.  */
- __MATHCALL (drem,, (_Mdouble_ __x, _Mdouble_ __y))
- 
diff --git a/package/uclibc/uclibc.hash b/package/uclibc/uclibc.hash
index 19c328471e..fa9216b70c 100644
--- a/package/uclibc/uclibc.hash
+++ b/package/uclibc/uclibc.hash
@@ -1,4 +1,4 @@
-# From https://downloads.uclibc-ng.org/releases/1.0.60/uClibc-ng-1.0.60.tar.xz.sha256
-sha256  4ff2ca4de4fe47e85b8ce9a62f73e3f05c9bc675de8349fccd0d224574357c44  uClibc-ng-1.0.60.tar.xz
+# From https://downloads.uclibc-ng.org/releases/1.0.61/uClibc-ng-1.0.61.tar.xz.sha256
+sha256  73feed8589884bc0810ac3dc496702d59ed1d6691aa5152a36c34bb5ea34f945  uClibc-ng-1.0.61.tar.xz
 # Locally calculated
 sha256  ec60b993835e2c6b79e6d9226345f4e614e686eb57dc13b6420c15a33a8996e5  COPYING.LIB
diff --git a/package/uclibc/uclibc.mk b/package/uclibc/uclibc.mk
index cf5cb6cc75..ee0c950590 100644
--- a/package/uclibc/uclibc.mk
+++ b/package/uclibc/uclibc.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-UCLIBC_VERSION = 1.0.60
+UCLIBC_VERSION = 1.0.61
 UCLIBC_SOURCE = uClibc-ng-$(UCLIBC_VERSION).tar.xz
 UCLIBC_SITE = https://downloads.uclibc-ng.org/releases/$(UCLIBC_VERSION)
 UCLIBC_LICENSE = LGPL-2.1+
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
