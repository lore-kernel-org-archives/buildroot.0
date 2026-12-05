Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC3C7606A31F
	for <buildroot@archiver.kernel.org>; Sat,  5 Dec 2026 18:03:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=lZQ9cvkP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=WiCY+KgX
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7F70640A32;
	Sat,  5 Dec 2026 18:03:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hRo8x_SH6qHM; Sat,  5 Dec 2026 18:03:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 74521409F8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796493783;
	b=lVIfuoPH+4EMMyj0U8xIO+uPmhrzJun6OrTrZfFzuyMG7AMEnnUmXs/nkDu3Q/O808cC
	 p/giryDgy5tBeGyNk3WoEAQaxEPY5+DRuXOKeQi/K80A6GQvhpTvNQD00XfK90IbStVaZ
	 3TVdQlg7o0EiD7WVkwFdN8YTF0Uy1xPmU32Mwm3mRfsKTqtt9jWtGDJyRV7uRk1f3+zzE
	 vZM2PE6+f8GW12c+quIGNlgL1LchLO/8bYxtgkil/A8FChOusoePz55cW1KYR6iclFwzR
	 bVtzWxdK8gj2259He8FgzjD0dSQiS5u8NQ9WVilRG1Pbziabzt0rXVtfwhjBBrC4iqg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796493783;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Roiai8oC7O3Aq4UCw0wMGtbYxiDkHn/NpF+bZpoFHBo=;
	b=bNLCuw8u7kwYoPDFXnJjsCKxrdgzgOu5ZbDMoKVB47jajVi/hSw6YdTU4TiNVCPaFp3P
	 TEVpFPHERdTajpbywiUc4Sgl0Nvt13/WZtuu7JTBxqUduw6ruZB1xcSIXaAWcP7FivSFC
	 ZDaav5Yz5QaFxDfoNrnuNtVTFj8hx+rJNS1A7hiOjl0miPCY7GmsM5g3zswSRswDdi7aJ
	 psIsPqjS/5EpX35pTMYx4W0NoOmvLbJXUT63VIbD997hlajNo8+F929mIuouailzYzkJo
	 J1cXmx33xVmKcgW/oBaqBSfNjYt3KzqG9A9w7/NZhj2y6P4IWQ6FWFUgoJl+YUlUFdg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796493783;
	bh=Roiai8oC7O3Aq4UCw0wMGtbYxiDkHn/NpF+bZpoFHBo=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=lZQ9cvkPs/1Ak68AC8xbLk+8MBtKkWyjKPEwRz+3Xsc58FmkdkXi/wgkoq09egCE3
	 fDO5N+Cq5EPIE6CZ/MJl+t1AKFFcpx/7bXtv9whsb+I2/Jyct96mGpnvapC2TZOzQn
	 f/zwdHQ9nFroqhhFs9NBvZm9obZHisXR4D477RDezPhMtV0JPHmCpLJHvo6JE543ea
	 oV05n7zdaowzyChPjZTg4xuDJLL8Dwq/L8pRuyyNPrlOMTFrOCkrUzQBSj70PqvVsq
	 oEwJvZbUPN7p/qIoZEEk305Y+V38RtrEm+/EGdc1UuuL+ChQ/Q0mSvVzMLg25PaeJw
	 fiQ3MktSOjAmw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 74521409F8;
	Sat,  5 Dec 2026 18:03:03 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id A51DE2BD
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 18:02:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 92300814B3
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 18:02:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PDxvEcjh_RTZ for <buildroot@buildroot.org>;
 Sat,  5 Dec 2026 18:02:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 49A8F81494
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=62.149.156.42
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.42;
 helo=smtpcmd0642.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=WiCY+KgX
Received: from smtpcmd0642.aruba.it (smtpcmd0642.aruba.it [62.149.156.42])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 49A8F81494
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 18:02:51 +0000 (UTC)
Received: from localhost.localdomain ([87.20.76.210])
 by Aruba SMTP with ESMTPSA
 id Zu5vxP1XJNNN9Zu5xxnSO6; Sat, 05 Dec 2026 19:02:49 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796493769; bh=8i94Fy7mSxzLajoTUcQJnWPxa4TPSfspa7Xx2N2VLig=;
 h=From:To:Subject:Date:MIME-Version;
 b=WiCY+KgXvS9ayF9DXRNCPcqJa/PJsxeDPMeEsWtJoeiNyf0k+njMLBWomjNFfClZn
 eiPHfrd0hO9WE1xrf27nvhCnuYweW2aou7j4OcukPelHUSDfXynNuZz/GixXxSVJj0
 eMylYSDO9WmIDJRX/szRNHAHm5hODEdBWdlfKE2eVtKsk55T8WGCRc8Q8LshhdwpFn
 tAlWCyamc7Kf0EZlqI02K5sji4bpCp6HbzQmzYEiE9Vh3t3Rq4wKrgpcYRHC34Sspb
 uSMI66RESla7sAxzid7/4JHMWvxWu9eFMjKkWkzgJog7z8zFtAwb7jo50cEoH9w9AQ
 LlLG0B8qpSHGQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Sat,  5 Dec 2026 19:02:38 +0100
Message-ID: <20261205180247.13158-3-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205180247.13158-1-giulio.benetti@benettiengineering.com>
References: <20261205180247.13158-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfOqPKk5szb2Rs4NP4YBv/jgYcFLgRIpGLl4kupBNMAmoMd4DR676/GIFkUp79QD2jM7d4OM8gVxL+0z2HviWs5TnmT5BNh97Il5yrerJA2SKqLV4V418
 Srjgo//29tXCn1cfmWleExEyCwioXvnBHGi5fWljEW67IwWfpTEEKMyU7YKTPkimsqe+MJUpL5XmJYPAg1b7G+9pbdbsI5Qt5LOccOHUif15WWgIVVfIzePC
 hc58aXfpQIAkNBLkyNMc0PeoH1l69CE54hhdPjfPi+E=
Subject: [Buildroot] [PATCH 3/9] package/libesmtp: fix build with musl and
 GCC >= 14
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
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

libesmtp assumes the GNU variant of strerror_r() as soon as _GNU_SOURCE
is defined, but musl only provides the XSI variant returning an int:

../errors.c:282:12: error: returning 'int' from a function with return type 'char *' makes pointer from integer without a cast [-Wint-conversion]

Once that is fixed, the mail-file example, built when OpenSSL is
enabled, fails because musl doesn't declare getpass() when only
_XOPEN_SOURCE is defined:

../examples/mail-file.c:400:21: error: implicit declaration of function 'getpass' [-Wimplicit-function-declaration]

Add two local patches to fix both build failures.

Fixes:
https://autobuild.buildroot.org/results/01f/01f75be314bb74c242834a383a42fd4778fd56d0/

Assisted-By: Claude Opus 5.5
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...strerror_r-is-really-the-GNU-variant.patch | 46 +++++++++++++++++++
 ...c-define-_DEFAULT_SOURCE-for-getpass.patch | 23 ++++++++++
 2 files changed, 69 insertions(+)
 create mode 100644 package/libesmtp/0002-meson.build-check-that-strerror_r-is-really-the-GNU-variant.patch
 create mode 100644 package/libesmtp/0003-examples-mail-file.c-define-_DEFAULT_SOURCE-for-getpass.patch

diff --git a/package/libesmtp/0002-meson.build-check-that-strerror_r-is-really-the-GNU-variant.patch b/package/libesmtp/0002-meson.build-check-that-strerror_r-is-really-the-GNU-variant.patch
new file mode 100644
index 0000000000..aedceac35a
--- /dev/null
+++ b/package/libesmtp/0002-meson.build-check-that-strerror_r-is-really-the-GNU-variant.patch
@@ -0,0 +1,46 @@
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Fri, 4 Dec 2026 16:00:00 +0100
+Subject: [PATCH] meson.build: check that strerror_r() is really the GNU variant
+
+HAVE_GNU_STRERROR_R is set as soon as _GNU_SOURCE gets defined, but musl
+only provides the XSI variant of strerror_r(), returning an int, even
+when _GNU_SOURCE is defined. This breaks the build with GCC >= 14:
+
+../errors.c:282:12: error: returning 'int' from a function with return type 'char *' makes pointer from integer without a cast [-Wint-conversion]
+
+Add a compile test and fall back to the XSI variant when strerror_r()
+does not return a char pointer.
+
+Upstream: https://github.com/libesmtp/libESMTP/pull/38
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+--- a/meson.build
++++ b/meson.build
+@@ -88,6 +88,16 @@
+ have_memrchr = cc.has_header_symbol('string.h', 'memrchr',
+                                     args: '-D_GNU_SOURCE')
+ have_localtime_r = cc.has_function('localtime_r')
++have_gnu_strerror_r = cc.compiles('''
++#define _GNU_SOURCE
++#include <string.h>
++int main(void)
++{
++  char buf[32];
++  char *s = strerror_r(0, buf, sizeof(buf));
++  return s == 0;
++}
++''', args: '-Werror', name: 'GNU strerror_r')
+ have_gmtoff = cc.has_member('struct tm', 'tm_gmtoff',
+                             args: '-D_GNU_SOURCE',
+                             prefix: '#include <time.h>')
+@@ -131,8 +141,8 @@
+ conf.set('HAVE_GETTIMEOFDAY', true, description : 'POSIX.1-2001, obsolete POSIX.1-2008.')
+ conf.set('HAVE_LIBCRYPTO', ssldep.found().to_int())
+ conf.set('HAVE_LWRES_NETDB_H', lwresdep.found().to_int())
+-conf.set10('HAVE_STRERROR_R', not gnu_source)
+-conf.set10('HAVE_GNU_STRERROR_R', gnu_source)
++conf.set10('HAVE_STRERROR_R', not (gnu_source and have_gnu_strerror_r))
++conf.set10('HAVE_GNU_STRERROR_R', gnu_source and have_gnu_strerror_r)
+ conf.set('HAVE_UNAME', 1)
+ 
+ conf.set10('HAVE_LOCALTIME_R', have_localtime_r)
diff --git a/package/libesmtp/0003-examples-mail-file.c-define-_DEFAULT_SOURCE-for-getpass.patch b/package/libesmtp/0003-examples-mail-file.c-define-_DEFAULT_SOURCE-for-getpass.patch
new file mode 100644
index 0000000000..be984b85f3
--- /dev/null
+++ b/package/libesmtp/0003-examples-mail-file.c-define-_DEFAULT_SOURCE-for-getpass.patch
@@ -0,0 +1,23 @@
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Fri, 4 Dec 2026 16:00:00 +0100
+Subject: [PATCH] examples/mail-file.c: define _DEFAULT_SOURCE for getpass()
+
+getpass() was removed from POSIX.1-2001, so musl only declares it when
+_GNU_SOURCE or _BSD_SOURCE/_DEFAULT_SOURCE is defined. With only
+_XOPEN_SOURCE defined the build fails with GCC >= 14:
+
+../examples/mail-file.c:400:21: error: implicit declaration of function 'getpass' [-Wimplicit-function-declaration]
+
+Upstream: https://github.com/libesmtp/libESMTP/pull/38
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+--- a/examples/mail-file.c
++++ b/examples/mail-file.c
+@@ -23,6 +23,7 @@
+    and dirty program to give a feel for using libESMTP.
+  */
+ #define _XOPEN_SOURCE 500
++#define _DEFAULT_SOURCE
+ 
+ #include <stdio.h>
+ #include <stdlib.h>
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
