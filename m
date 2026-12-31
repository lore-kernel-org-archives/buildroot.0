Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2406C606A31F
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 11:07:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=SuTtSh4I;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=eEx+tiCN
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1615A40636;
	Thu, 31 Dec 2026 11:07:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OcGLZhjRmrDt; Thu, 31 Dec 2026 11:07:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 1DC4240626
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798715256;
	b=QdXDtI64WkYnq/soYB1fHxToFmleifUc9QHzbwaPe5eq238bm33iTbZehVwYyPVJec9e
	 xcxX49XNQxRZGhN68Nm5xTW7uIYsM2/8CeqKCVQWOn6Z5WzO4FQuHpVPUJFQiczC/KxV9
	 ixYilm+5OIV5f7PmVySPMZAG+d/O5gmVMuCoZazkxlgG1QGkHbhAAUGeIX7TzFcUzrhNP
	 8r3rTtxHzRFzk+dICL9X8Gu6N1eAtzIVbOJa2lzYxcxxy5aiRterdhel/VzrrnsRNDXiv
	 CSrUrrYVV/k4BQdkvvPZEWSXjo9iyF6qOBY5EEJC2Eu4WgJEzoaalWs8f09pjod+LMw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798715256;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=7akQPH7eERmViKr4QPSy5/BxLN1bffS4pTLngMCYkAA=;
	b=UpdAj4+ZOfwCiQRstE8LR03+SUP7uIMFqtsV/nMotj6Cj7kWJ1zdNF4A12wgCeDTBXTA
	 0Iqc2LrouL8iPX8S0j05OlkDUAiP3MXfdcZ7gs/kZ+6aNPdQ5FqfFhzQic50RoDe7Jd2v
	 p66NWMDpTh5V9pPLhUR1qtxp5S9b3/sO6ht0brLPziqJb5tMYFxiR+t1YUsc84rV/+Vb8
	 96luAbOIXOSrEgySUrPUvZRsVVfm38dUlHmzlSDQInqNYuybMjVci/u/cQc2xjztfk+jc
	 V3l3WGdhs0PGm6np1rcTOZhzx2M50KrAWsSLV+7PKdCqR5aiIGhxsEUp1Ov3FZHYntQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kuhls.net;
	dkim=pass header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=eEx+tiCN;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798715256;
	bh=7akQPH7eERmViKr4QPSy5/BxLN1bffS4pTLngMCYkAA=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=SuTtSh4IqN9sPZ1+DasL2BCa1qGRw0xD5TLMAKsro4rrh5W6/+pfsy6hc7zYLOG6s
	 H2WVclPlcRbBykuy/Od3TYVRoU02tAKuDfW2sRi7VdshAhW/mvnJUj9PrIw4LUyhCI
	 tMDQ7wB4e3Cf3w/5eBc353iwIyd3XACsvxjE83UOkLsqULQIxH+om/S5wrALx68IRK
	 EeIR//3PrwjLlzkzjvC8HKjZMIDixFHuxewXSiV4z/eyMtvHm2BZM4PZS0JIQEgK7l
	 bnYqC03RbtdTERMs2m7OXvojVQjVsF9meNQxeMIes7F6BRwFKuDonx+Yb4RA+aK9rE
	 iHIpLq+BTVEHg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1DC4240626;
	Thu, 31 Dec 2026 11:07:36 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 4C4C63F3
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 11:07:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 3D9A040626
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 11:07:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id b9hlyHgruk0l for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 11:07:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 166D040587
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256
 header.s=kas202611250045 header.b=eEx+tiCN
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 166D040587
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 11:07:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1798715249;
 bh=CPf14KDdYFsZW5QlBms25kEVvloRguffqsxtyhW5uqw=;
 h=From:To:Subject:Date:From;
 b=eEx+tiCNmw1oz/rmZkoHM2jk9Rs2GxUbCEI90CaiBYzvLUCiC37adco4s7OZst19K
 pgHeNavRmpSehgqck8zsiaGtB8mTdM0Ea4IMK6fiasX8unsIyWQP10UYJqvwbaFAI1
 evj+J9JOpVwjhwAOOCPZzediswEyECcsiu3mScHqArak+oZTV1BQElQKXtjTE05i01
 AEYWLKWbG7hi4JK4tmqcWFi/5N9Av8BEKWutwtKIHNndJDuwvkSty9YCpLsISLdLuH
 Bhlc5mTUjgKXRpUT1th9xXwn6hAw1oCxLRA5DLIRCHDF9lKCW8SD2MsmmaOICHDkqh
 BLTEiuqo75BuQ==
X-KAS-Sym: v3:f51bdf72230551df:km5m+fVBbatA6QBb9bdjT+dRD2FJ5OLuKEMmw2ECKOnEn
 bzOW/vpFAZxEeICVhW5Hwv9rd4yB+1CtREjno3HBEm1WU7vhm5xc+LvqR8R+18U3uaeL4PcI9oA
 dyDiXer83FiF7nEyb/Jlkj/sAxinYvKkOVoBWB/hivrMHhHIBN2Tkdl0Q+10LmFngkXQBIHnkS/
 39jkhoZNx2/+B6TCxDWfpV+/S8hy+Xp8kyj/9xdPgCGdb1QmlIRZqW1f5iqOzHs6rYQMq3i+bEm
 m9VpQtIYem7LVi7iEyBItyAvIbci5ZHePXPW7WRmnMHypNKUEiA7bBkiRg7XwYZDfp/Hyd6g==:
 AxufDiwe4VhYvwI0bPiD/QLPuc1jiUMG2nIW1fdSBvGB6zxocQCl40O8PIA4eiCsM5DG2oXAR0x
 z3juWCyroSSbyY/dv9t/7LFDH1jiCifUHXNTm/vIRbgVYK1llHRBUU4jUbfoRG215K/tADOdu5u
 92EMdbMpRpCw9Xyqzxw+1rG+lWsSTgVOlTBWWYrKUBj9ydUnkfjUdMTCkkF/lI7S7JpOO7UC7rX
 nfK/ISHnPEvFXb1cs/8dkzojLgi9vlvTRgsXgfEj4anah/I7clIuEeQ3oNVNFjasEiU80Wyx0uR
 Az3L3qamU9xMNU9SmWOymw6zOrWug7VT60DzjVOUXx7vIuSb+2JnYfNyocRjPIice0dBazkPdt7
 EKvmLbwNABVbffIgxuX13EZit3jpu5kfyjI/dfLVzW1JxbA4x0cBqd3f7SxqKoBerv55Km8Y1hZ
 BYI0vehi4gkJiSfkSybYwH3CjOT7G1toP2lgUG4kD3QHgHeW5RPM43PknNmyeLVS9rvwmYynaP7
 Hk6/2xQmZHUpKqx/Viuga7NK2g1KWJSec320pyPulZoSbH0/EsItPJXM2QxFd11vcuGUoiHgDoR
 sYpNOli7BVtr6IXZIh0RP/OPEC/U5hBCerk6YJI86sg+wg8=
Received: from fli4l.lan.fli4l (p5b3a0e37.dip0.t-ipconnect.de [91.58.14.55])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 310C0A4C2FC5
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 12:07:29 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:57692)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.4)
 (envelope-from <bernd@kuhls.net>) id 1xjE0G-000000003ZH-2IwG
 for buildroot@buildroot.org; Thu, 31 Dec 2026 12:07:28 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Thu, 31 Dec 2026 12:07:28 +0100
Message-ID: <20261231110728.3741057-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: -
Subject: [Buildroot] [PATCH 1/1] package/rsync: security bump to version
 3.5.3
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
X-Spam-Status: No, score=-22.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://download.samba.org/pub/rsync/NEWS#3.5.3

Fixes CVE-2026-155834 & CVE-2026-155835.

Removed patch which is included in this release:
https://github.com/RsyncProject/rsync/commit/fe924da54a25303700accd55fefa5b4278cc97eb

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
Gitlab pipelines passed:
https://gitlab.com/bkuhls/buildroot/-/commit/f339f632034bc9ec9a773b6e6682dc0cf1ba98c7

 ...-pkg-config-to-retrieve-openssl-depe.patch | 48 -------------------
 package/rsync/rsync.hash                      |  4 +-
 package/rsync/rsync.mk                        |  4 +-
 3 files changed, 3 insertions(+), 53 deletions(-)
 delete mode 100644 package/rsync/0001-configure.ac-use-pkg-config-to-retrieve-openssl-depe.patch

diff --git a/package/rsync/0001-configure.ac-use-pkg-config-to-retrieve-openssl-depe.patch b/package/rsync/0001-configure.ac-use-pkg-config-to-retrieve-openssl-depe.patch
deleted file mode 100644
index 61fe4b0269..0000000000
--- a/package/rsync/0001-configure.ac-use-pkg-config-to-retrieve-openssl-depe.patch
+++ /dev/null
@@ -1,48 +0,0 @@
-From 93865bad4c00e7d3c867965663fdb9a1a0448db8 Mon Sep 17 00:00:00 2001
-From: Fabrice Fontaine <fontaine.fabrice@gmail.com>
-Date: Sun, 1 Jan 2023 16:53:23 +0100
-Subject: [PATCH] configure.ac: use pkg-config to retrieve openssl dependencies
-
-Use pkg-config to retrieve openssl dependencies such as -latomic and
-avoids the following build failure when building statically on
-architectures such as sparc:
-
-/home/autobuild/autobuild/instance-1/output-1/host/lib/gcc/sparc-buildroot-linux-uclibc/10.4.0/../../../../sparc-buildroot-linux-uclibc/bin/ld: /home/autobuild/autobuild/instance-1/output-1/host/sparc-buildroot-linux-uclibc/sysroot/usr/lib/libcrypto.a(threads_pthread.o): in function `CRYPTO_atomic_add':
-threads_pthread.c:(.text+0x208): undefined reference to `__atomic_is_lock_free'
-
-Fixes:
- - http://autobuild.buildroot.org/results/49abbaa1eab94b248bff434b40728065d687e278
-
-Signed-off-by: Fabrice Fontaine <fontaine.fabrice@gmail.com>
-Upstream: https://github.com/WayneD/rsync/pull/426
----
- configure.ac | 12 ++++++++----
- 1 file changed, 8 insertions(+), 4 deletions(-)
-
-diff --git a/configure.ac b/configure.ac
-index ccad7f13..b9591866 100644
---- a/configure.ac
-+++ b/configure.ac
-@@ -432,11 +432,15 @@ AH_TEMPLATE([USE_OPENSSL],
- if test x"$enable_openssl" != x"no"; then
-     if test x"$ac_cv_header_openssl_md4_h" = x"yes" && test x"$ac_cv_header_openssl_md5_h" = x"yes"; then
-       AC_MSG_RESULT(yes)
--      AC_SEARCH_LIBS(EVP_MD_CTX_copy, crypto,
-+      PKG_CHECK_MODULES(LIBCRYPTO, libcrypto,
-           [AC_DEFINE(USE_OPENSSL)
--	   enable_openssl=yes],
--          [err_msg="$err_msg$nl- Failed to find EVP_MD_CTX_copy function in openssl crypto lib.";
--	   no_lib="$no_lib openssl"])
-+           enable_openssl=yes
-+           LIBS="$LIBS $LIBCRYPTO_LIBS"],
-+          [AC_SEARCH_LIBS(EVP_MD_CTX_copy, crypto,
-+              [AC_DEFINE(USE_OPENSSL)
-+	       enable_openssl=yes],
-+              [err_msg="$err_msg$nl- Failed to find EVP_MD_CTX_copy function in openssl crypto lib.";
-+	       no_lib="$no_lib openssl"])])
-     else
-         AC_MSG_RESULT(no)
- 	err_msg="$err_msg$nl- Failed to find openssl/md4.h and openssl/md5.h for openssl crypto lib support."
--- 
-2.35.1
-
diff --git a/package/rsync/rsync.hash b/package/rsync/rsync.hash
index 183ffe1af4..61ce20ef5a 100644
--- a/package/rsync/rsync.hash
+++ b/package/rsync/rsync.hash
@@ -1,4 +1,4 @@
-# From https://github.com/RsyncProject/rsync/releases/tag/v3.5.2
-sha256  a10d591825251e070f74c98df3daad195def4ed81b4a2de16169026aea33f6c8  rsync-3.5.2.tar.gz
+# From https://github.com/RsyncProject/rsync/releases/tag/v3.5.3
+sha256  5e7bf581746e89bceb8f07ee0737e8e507ce8502a939354a24da1411c4dc8446  rsync-3.5.3.tar.gz
 # Locally calculated
 sha256  85c19ea50a224c2d0067a69c083584e5717b40b76610ec1218f91385775067dd  COPYING
diff --git a/package/rsync/rsync.mk b/package/rsync/rsync.mk
index b0932f3d6c..86a67a4203 100644
--- a/package/rsync/rsync.mk
+++ b/package/rsync/rsync.mk
@@ -4,14 +4,12 @@
 #
 ################################################################################
 
-RSYNC_VERSION = 3.5.2
+RSYNC_VERSION = 3.5.3
 RSYNC_SITE = https://rsync.samba.org/ftp/rsync/src
 RSYNC_LICENSE = GPL-3.0+ with exceptions
 RSYNC_LICENSE_FILES = COPYING
 RSYNC_CPE_ID_VENDOR = samba
 RSYNC_SELINUX_MODULES = rsync
-# We're patching configure.ac
-RSYNC_AUTORECONF = YES
 RSYNC_DEPENDENCIES = host-pkgconf zlib popt
 # We know that our C library is modern enough for C99 vsnprintf(). Since
 # configure can't detect this, we tell configure that vsnprintf() is safe.
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
