Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6663606A31A
	for <buildroot@archiver.kernel.org>; Sat, 12 Dec 2026 19:01:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=YlXKZl3z;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=noFdkx+U
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A261B80FB0;
	Sat, 12 Dec 2026 19:01:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JxGx0hMv5KFo; Sat, 12 Dec 2026 19:01:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8217B80FF3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797102067;
	b=K+3rouGS6BP4dwe+VV/npUKe2rDaGSI0OlZYEktr6qPCdn5gGs2jZzdQq3facCxAU2rU
	 c4NMP0i4briTm5mdnbokFHtUWKsBkxKYclqL3KLT6S3WL+ynY3u8gPd04Q63HAGympcSy
	 InegarAbdqQkjoC0H9v3C+9Uo2kMmLNzEbe6B9rkgvYBapqM5fM0A90rhjuZN4c+2uIeG
	 J//BgBNCTWkWHv+epn4s/sUlFMoqTsvZzLc63gG8XApqtQi5fkurbY0NpQhN37a4Z9uis
	 F/68RPYD8L1ek7D9TALwSHJwhQGpb2GoaAwBUj23HyLg9pJfm4A1lb8ReauhHY9uqEQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797102067;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=6dEMrHvdSJiHI04p16CM8anqAS8dJHwUatPiYEDlgh8=;
	b=WNv6cCn9xVoia2tgmUQyDAJE7WlvUnnOLbSTcTEDE6q+Oups2XyEZ4xr9eGxNi/lxAMx
	 QmFZTDXMpEsNcQcUBvF4PPKz+qZlSmqDZ01NY0zIbYQG2pDyD6LrGTtaQs573e+LRNU4S
	 j6bhqOYk8AXYjzdgf6gdqjN2n7PR2YN6p8/WdznVqBMvipGADHPs5uFF04F8Dd/I7BFZF
	 XOkiH/8UtONr2Br6tKBPQRAbuHa8k3mKyT5NR6+ywFdvYqxo5uA7A/nQKmvc+bR2AOpaz
	 ub80RnwLxvvqnaZwin5HpAXvz3S3/tny6I0tzIYjPUgS6vhr85pgSsjFXV2K2pnh1Ug==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797102067;
	bh=6dEMrHvdSJiHI04p16CM8anqAS8dJHwUatPiYEDlgh8=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=YlXKZl3z/tJMiL6ExorpHDIIPIHR7nWiHVbPxNlENLO7GIzDSqWH7dkqH/RFMJxwy
	 gi8lbm84aV539M5TSq/WCSyDStyWXdT3xjf4d6jHeZl/3/Q53AKEZ9aYrwHA1i3Zem
	 UAienKtgQ0awlENRxrcykeyhPgXl1IUh2YNxrmb2/WG25nrQdHdQ8xr+GH2nI+93Sw
	 S0Kmymk9vrX0EULCwphb51WWAI+AwnhuJqqlLPH2zpdGN2Fc/9OfCphpP2zrHSyooU
	 L4GAD4gGQOHuLk5rBRHuFDrf/kIsHJScBv5sPlPZ+ctYG7/jvaqbZLShAASRAiBCE3
	 DMD8FlzZEB/2g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8217B80FF3;
	Sat, 12 Dec 2026 19:01:07 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id C1CD0364
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 19:01:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id BF5144004D
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 19:01:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ad08uhJ-5ZKw for <buildroot@buildroot.org>;
 Sat, 12 Dec 2026 19:01:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org B22184008B
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=62.149.156.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.57;
 helo=smtpcmd0757.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=noFdkx+U
Received: from smtpcmd0757.aruba.it (smtpcmd0757.aruba.it [62.149.156.57])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B22184008B
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 19:01:03 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id cSL5xek2fiOfWcSL5xoaeW; Sat, 12 Dec 2026 20:00:59 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797102059; bh=YjAU0Gzq6fDcqXxeSFbDbDgd+7XvVW+rhgJRRUg9sto=;
 h=From:To:Subject:Date:MIME-Version;
 b=noFdkx+U3sutcXEowJ471MyuPa378eKEF+H4jbmA012uJKx1C/NkPpNS3m5pVMJxk
 YazuqDxfFYgt91+X1L9kjeWMEK5j6Pi5E03H3nIyELCN1i23IVHbDTr48tb21X5csL
 YUpFLWPkg4QxtlWPlQKNnrbqxzBVdJDRxiKBjvjNTKFresrfHe/CNowDcmuz6LvLwS
 KEayraHS4KdQqBKAEqRz/DlzCsR4yBlsxloLagp4M+cdwRsVv9ahaWhu2WRtA+ZIPI
 3jo3sbAaQHZnTlHGrB9xOwUZ01Z6hFxh8PovPtZHCR0nrjcRQ+IGAUR+ApGXSFxhNh
 X9sxkFFUD3LCw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sat, 12 Dec 2026 20:00:59 +0100
Message-ID: <20261212190059.3749100-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfAn2OPUkvYt51LZ9AyDw9b9ANMJlITfVs98byLdvk/jlpXElYJ0qTB05oOtVHWQfx9pPiWCU37turt3dtzbOiG/EkVz4sll/IYJ4aURxal+1BLi4eXEJ
 buGAQ0j745tBQ8eXcYFwlzY3SOA575NETfyC64v77GvpwJlSYC8S4H4hT3oMG6Ah+q2Lzw+ipkLvMRZ9wQc6GGnPO4AcxJ/wSdlZ0nXOH1gFL7/vja9p0cfN
 KyHFWjdVUJJ4v3wfCQzbzc9yXfzONiKri2Mg78xE72RMiu8Q3Ti2MwX++34Yn9QPcbdFf7iupMc8zOVROkKWNg==
Subject: [Buildroot] [PATCH] package/uclibc: add patch to declare isinf,
 isinff and isinfl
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

uClibc-ng 1.0.60 exports isinf(), isinff() and isinfl() from libm,
but <math.h> only declares __isinf(), __isinff() and __isinfl(). A
configure check that only links, like safeclib's, finds isinfl(),
and the build then fails on the implicit declaration:

str/vsnprintf_s.c:558:24: error: implicit declaration of function 'isinfl'; did you mean 'isinf'? [-Wimplicit-function-declaration]

Backport the upstream fix, which declares them under __USE_MISC like
glibc does.

This issue has been present since commit 1ebfb47601e5
("package/uclibc: bump to 1.0.60"). It does not affect any release
yet.

Fixes:
https://autobuild.buildroot.org/results/cb3/cb3eafb317d4867b2213fb48ecb474fd558905e6

Fixes: 1ebfb47601e56ba414b724dfcc8709a510fc986f ("package/uclibc: bump to 1.0.60")
Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
This replaces the safeclib workaround:
https://patchwork.buildroot.org/project/buildroot/patch/20261209185428.22225-1-giulio.benetti@benettiengineering.com/

 ...th.h-declare-isinf-isinff-and-isinfl.patch | 62 +++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 package/uclibc/0003-math.h-declare-isinf-isinff-and-isinfl.patch

diff --git a/package/uclibc/0003-math.h-declare-isinf-isinff-and-isinfl.patch b/package/uclibc/0003-math.h-declare-isinf-isinff-and-isinfl.patch
new file mode 100644
index 0000000000..46a40e385b
--- /dev/null
+++ b/package/uclibc/0003-math.h-declare-isinf-isinff-and-isinfl.patch
@@ -0,0 +1,62 @@
+From 4d4a92707e06d769ccd9293591f94278933984ad Mon Sep 17 00:00:00 2001
+From: ramin <lordrasmus@gmail.com>
+Date: Wed, 9 Dec 2026 23:13:24 +0100
+Subject: [PATCH] math.h: declare isinf, isinff and isinfl
+
+4eff1032b exported isinf, isinff and isinfl from libm, but <math.h>
+still declares only __isinf, __isinff and __isinfl.  A configure check
+that only links, like safeclib's, now finds isinfl, and the build then
+fails on the implicit declaration:
+
+https://autobuild.buildroot.org/results/cb3/cb3eafb317d4867b2213fb48ecb474fd558905e6
+
+Declare them under __USE_MISC like glibc, except isinf for C++11,
+where it conflicts with std::isinf.  finite stays undeclared: libm
+has no public symbol for it.
+
+Upstream: https://github.com/wbx-github/uclibc-ng/commit/4d4a92707e06d769ccd9293591f94278933984ad
+Signed-off-by: Ramin Moussavi <lordrasmus@gmail.com>
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ include/math.h                             |  2 ++
+ libc/sysdeps/linux/common/bits/mathcalls.h | 10 +++++-----
+ 2 files changed, 7 insertions(+), 5 deletions(-)
+
+diff --git a/include/math.h b/include/math.h
+index 39d0a9b51..5e9aeacda 100644
+--- a/include/math.h
++++ b/include/math.h
+@@ -100,7 +100,9 @@ __BEGIN_DECLS
+ #define __MATH_PRECNAME(name,r)  __CONCAT(name,r)
+ #define _Mdouble_BEGIN_NAMESPACE __BEGIN_NAMESPACE_STD
+ #define _Mdouble_END_NAMESPACE   __END_NAMESPACE_STD
++#define __MATH_DECLARING_DOUBLE
+ #include <bits/mathcalls.h>
++#undef __MATH_DECLARING_DOUBLE
+ #undef	_Mdouble_
+ #undef _Mdouble_BEGIN_NAMESPACE
+ #undef _Mdouble_END_NAMESPACE
+diff --git a/libc/sysdeps/linux/common/bits/mathcalls.h b/libc/sysdeps/linux/common/bits/mathcalls.h
+index 425a43983..15b668235 100644
+--- a/libc/sysdeps/linux/common/bits/mathcalls.h
++++ b/libc/sysdeps/linux/common/bits/mathcalls.h
+@@ -231,14 +231,14 @@ __MATHDECL_PRIV (int,finite,, (_Mdouble_ __value), (__const__))
+ _Mdouble_END_NAMESPACE
+ 
+ #ifdef __USE_MISC
+-#if 0
++/* isinf conflicts with C++11, isinff and isinfl do not.  */
++# if !defined __cplusplus || __cplusplus < 201103L \
++     || !defined __MATH_DECLARING_DOUBLE
+ /* Return 0 if VALUE is finite or NaN, +1 if it
+    is +Infinity, -1 if it is -Infinity.  */
+-__MATHDECL_PRIV (int,isinf,, (_Mdouble_ __value), (__const__))
++__MATHDECL_1 (int,isinf,, (_Mdouble_ __value)) __attribute__ ((__const__));
++# endif
+ 
+-/* Return nonzero if VALUE is finite and not NaN.  */
+-__MATHDECL_PRIV (int,finite,, (_Mdouble_ __value), (__const__))
+-#endif
+ /* Return the remainder of X/Y.  */
+ __MATHCALL (drem,, (_Mdouble_ __x, _Mdouble_ __y))
+ 
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
