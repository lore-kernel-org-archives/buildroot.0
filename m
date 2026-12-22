Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEF7F606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 08:47:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Ne1VQk8D;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=TkcdrI5P
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 84DA74062B;
	Tue, 22 Dec 2026 08:47:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id a-E_Fp2Ahnhx; Tue, 22 Dec 2026 08:47:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8C58A4062D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797929268;
	b=KQAHeLo7JL3N57y43PI5F3CmYvTjSehn2yz/rU+f2YmwC3rgav8jNIyJqs96Sr1OciRs
	 iHYOJdFU6yW0YXVq1cCaXG/TD35FZG/pjXvISBlpsQ2yC3mxh9iLO1ivBHshXPQtwxXmy
	 VEPnzD4m9/OBAzou3nyeQa9phCsWyzBe1j9YtA16NsOldsXuo7lrk7eN2+7ZjRJ6b88nj
	 VcujNgmj3iCvVi1V4Z4Y9j4ueLOcuCIJH9dHJy/QriRgG3xguh4apkx/bEPYsRajt4O3b
	 sRznpMW1sYpmN7IsVfohurF4eYICIhi2XZbTqbSJHcaX5qrL3GDI0jbJnNWRI0+zAGw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797929268;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=t/YDzH86yky7+3R68o+guTAejFmGRT+BWH3RMnFHSRc=;
	b=QhYHtvbQKCvKRilJO119SDHaN4fNRi/bMGjVDfwHonlkq9yhLkq89zxEFEq6aK4kbdYj
	 15jA6aWQR+7T/vzDoDsiIKxlQuB1ki+2cCQhMbfufcWI8RiRz2N1f5XV2iv2vYmB8icHF
	 3VK237NAggQkmcLYPr5TcNpANoIL93LLvOQFnRQFxhLipcP3EANOpJhNdrAaCvd6etCmH
	 lVC76soPXVUuCfm1qWuOdwYCBsLmWg9JkXjGSRHDyrFjf4Jnp/eXGLGRfskcLKDByJaNL
	 B3vc6VxCVeJHoPyOGQciGpU9xjqQR6x/mKu2gRhQBps/3j6kY+wrGLuioVY1xtQ/t+A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=TkcdrI5P;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797929268;
	bh=t/YDzH86yky7+3R68o+guTAejFmGRT+BWH3RMnFHSRc=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Ne1VQk8DM57nDuaZzdQrFMd8mQKBkfQojsLCF1ZC+lEdbY/m1sMntVnjtwGe6xqir
	 8cLwCvetKsD6wWVFBekQw/89j4gBk38n9igg6WTI6giN9H8yY9j3F+XyMc6pGPgQKS
	 F8uai13WE8rn0vbLAOGvCPRuUeg0rh8y8vJUSC7l7YiYccHMpyi4zBREkEXDBaqIeC
	 Hf/H4F3Y7iT5+F24Us+RVTxO1oEJix9QxZc1RpT6m0UQvdBnk+DJJ0AWEAbhpc1rmJ
	 WA+AbHfRPzOeApZpRPxX9wcGEtBntnf+vry4qH8DVq+lUKCrlUZ5U2oz9io1kA1dAu
	 0GBUTMIqoj5Ug==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8C58A4062D;
	Tue, 22 Dec 2026 08:47:48 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 459F71A6
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 08:47:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 364534062D
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 08:47:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id i4-obbddefqu for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 08:47:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AFA174062B
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.132
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.132;
 helo=smtpcmd04132.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=TkcdrI5P
Received: from smtpcmd04132.aruba.it (smtpcmd04132.aruba.it [62.149.158.132])
 by smtp4.osuosl.org (Postfix) with ESMTPS id AFA174062B
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 08:47:45 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id fvX4x6i5UtleFfvX4xIf1m; Tue, 22 Dec 2026 09:47:42 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797929262; bh=p6ujsR2X2li8gUFB8OJSXxTj4tUVEgVJj0k8/pQWF3Y=;
 h=From:To:Subject:Date:MIME-Version;
 b=TkcdrI5P+L8N9Hiw6Isc79mMh58OFDis8egBK/aLB0tXWsMAI/yOqAiuMmy5IXH/4
 5COV7QZl3caEYOwpyzM5fZxQuCxbr+cl3WZvPkuNlfFeGMo2Atq+gOhz4dhv9mnvcY
 QsC+R5RNzXtXtlgU7beAMSvHVzrCH3dm07phtbkyudJo6Dp/KJg0F1DcEMt5oBKF+J
 yHTJAe51qekVBAlqgykg93Eg7moIuOhVVgRnYGutdL8z4wjkjI0hUf/MnKopPN0Rc4
 7896ZJnQuVOwGDXXXifjZdusm+3/qcRbG5sANhA7UGe2t2m0D6CAU+EOieN5r5xJQN
 ELZGMAwjLmYrg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 09:47:41 +0100
Message-ID: <20261222084742.202866-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfBEw6CCJviXKZUPc3aBvA/QrUBJqzah1gjbH4NvQjpoObb9PpXzLRdd/FuAuCISA57jHlExTKOc+c5xizKDaF7qhLo5z8LUaHuJqqrl9VtXSc8vzt1OJ
 w+NinfV9oirfb5rKdOgxMVScaYM2LP8sgA9gC72T3BmRtpficFZ8KOBWGMPNU0gxVD1DSYaiKs1ugH5hBnEOCufhNSSSaZnPFnnJQp2DmXFauZan30q+N4eE
Subject: [Buildroot] [PATCH] package/procps-ng: fix build with uClibc-ng
 without locale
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

libproc2 uses newlocale() and uselocale() to parse /proc with the C
numeric locale, but uClibc-ng only provides them with locale support
(UCLIBC_HAS_XLOCALE), so the build fails without BR2_ENABLE_LOCALE:

  library/sysinfo.c:96:5: error: unknown type name 'locale_t'; did you mean 'socklen_t'?

Add a patch, submitted upstream, that only switches locales when
the C library provides that API. Without it, numbers are parsed in the
C locale anyway.

Fixes:
https://autobuild.buildroot.org/results/9feea39c9e1f3957df1046978785c293e44d0d19

Assisted-by: Claude Code
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...ld-without-the-POSIX-2008-locale-API.patch | 86 +++++++++++++++++++
 1 file changed, 86 insertions(+)
 create mode 100644 package/procps-ng/0001-library-fix-build-without-the-POSIX-2008-locale-API.patch

diff --git a/package/procps-ng/0001-library-fix-build-without-the-POSIX-2008-locale-API.patch b/package/procps-ng/0001-library-fix-build-without-the-POSIX-2008-locale-API.patch
new file mode 100644
index 0000000000..7129b56b20
--- /dev/null
+++ b/package/procps-ng/0001-library-fix-build-without-the-POSIX-2008-locale-API.patch
@@ -0,0 +1,86 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Tue, 22 Dec 2026 09:44:06 +0100
+Subject: [PATCH] library: fix build without the POSIX 2008 locale API
+
+procps_loadavg() and procps_uptime() use newlocale() and uselocale()
+to parse /proc with the C numeric locale. Some C libraries don't always
+provide that API, like uClibc-ng built without locale support, so the
+build fails:
+
+  library/sysinfo.c:96:5: error: unknown type name 'locale_t'; did you mean 'socklen_t'?
+
+Only switch locales when LC_GLOBAL_LOCALE is defined. Without that
+API, the C library has no locale support and parses numbers in the C
+locale anyway.
+
+Upstream: https://gitlab.com/procps-ng/procps/-/merge_requests/317
+Assisted-by: Claude Code
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ library/sysinfo.c | 6 ++++++
+ library/uptime.c  | 6 ++++++
+ 2 files changed, 12 insertions(+)
+
+diff --git a/library/sysinfo.c b/library/sysinfo.c
+index 35a9922..b9c0fa5 100644
+--- a/library/sysinfo.c
++++ b/library/sysinfo.c
+@@ -93,21 +93,27 @@ PROCPS_EXPORT int procps_loadavg(
+         double *restrict av15)
+ {
+     double avg_1=0, avg_5=0, avg_15=0;
++#ifdef LC_GLOBAL_LOCALE
+     locale_t tmplocale;
++#endif
+     int retval=0;
+     FILE *fp;
+ 
+     if ((fp = fopen(LOADAVG_FILE, "r")) == NULL)
+         return -errno;
+ 
++#ifdef LC_GLOBAL_LOCALE
+     tmplocale = newlocale(LC_NUMERIC_MASK, "C", (locale_t)0);
+     uselocale(tmplocale);
++#endif
+     if (fscanf(fp, "%lf %lf %lf", &avg_1, &avg_5, &avg_15) < 3)
+         retval = -ERANGE;
+ 
+     fclose(fp);
++#ifdef LC_GLOBAL_LOCALE
+     uselocale(LC_GLOBAL_LOCALE);
+     freelocale(tmplocale);
++#endif
+     SET_IF_DESIRED(av1,  avg_1);
+     SET_IF_DESIRED(av5,  avg_5);
+     SET_IF_DESIRED(av15, avg_15);
+diff --git a/library/uptime.c b/library/uptime.c
+index da94e78..0856456 100644
+--- a/library/uptime.c
++++ b/library/uptime.c
+@@ -127,19 +127,25 @@ PROCPS_EXPORT int procps_uptime(
+         double *restrict idle_secs)
+ {
+     double up=0, idle=0;
++#ifdef LC_GLOBAL_LOCALE
+     locale_t tmplocale;
++#endif
+     FILE *fp;
+     int rc;
+ 
+     if ((fp = fopen(UPTIME_FILE, "r")) == NULL)
+         return -errno;
+ 
++#ifdef LC_GLOBAL_LOCALE
+     tmplocale = newlocale(LC_NUMERIC_MASK, "C", (locale_t)0);
+     uselocale(tmplocale);
++#endif
+     rc = fscanf(fp, "%lf %lf", &up, &idle);
+     fclose(fp);
++#ifdef LC_GLOBAL_LOCALE
+     uselocale(LC_GLOBAL_LOCALE);
+     freelocale(tmplocale);
++#endif
+ 
+     if (uptime_secs)
+         *uptime_secs = up;
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
