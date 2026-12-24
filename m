Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 067F3606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 18:01:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Htaplkix;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=nrvzduFd
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id DAF2F80A76;
	Thu, 24 Dec 2026 18:01:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oDoqTECiicN0; Thu, 24 Dec 2026 18:01:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org D036E80A80
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798135297;
	b=s71Pqq8AHwoljzKoAgpxl76Os7GVaH8h5lClc7lru9nIw5RN2um2BgHMfLIQ6CEQBkmN
	 H/eUvR6Ses0DUqB4GhIVuhRJgC3MyNYjwIGvFsubc1Ys5b4+ScR+qYjdgTK2UI3q5PLPs
	 q8o5VeCbAnqAMEePi7DEzirfcsVATQfuZZjEpK7wo+YIvSk7EKWgA4gSIJ+ABgRHq3vDL
	 IK9wwPEz6iUjGtMXXQp6DTKWuZeetaNSgi88zLtyhz84GEHDRJechqPq/yJ8+qcHzBnVd
	 ao0xMmro8l326iWfHWB751NG1zS79e4XnFkgBUpLRwWua/OX9WDLhYIzdutb3s9oWhw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798135297;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=66imufBvBsii4Sn+EZ8NcuU0UoS3jzoOybbBQ2hQHd4=;
	b=YGFoLDCFjegr1RRiuB5YNJrvz6qcfG5iAOVgUEsIxlSezxW9c8G7o7VA+dTD0F7jEXJ+
	 lAyoxAaydJ2F36ZKpIkdkxKwvY4poBLiEYy0UFySYTYoaqRL/kPuaB0BQ+NWsnpuH6jWV
	 u6/e1PVsUlp2QHDNDzF1UoeqwR8XmfzGeyIyAnibWTC9t+rorVr7omywbkgXU0qvplQQ0
	 HhnZXl2FOdFIn6BORkTmZK+3rTkCB0tJI0iLjGMg7YEf/CPZeXAjSkXNoD40WXe6c8gqF
	 llmv6dwBV/XHi40qYO5izn1r+hg1Wu5z3gtrPXEEli6CiLgAcn+08glCG6/aMnZgX5g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798135297;
	bh=66imufBvBsii4Sn+EZ8NcuU0UoS3jzoOybbBQ2hQHd4=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Htaplkix2PMfgsgVOf3PoCHXh5yOaesJNF8PbZYntdOPkWq9UUqziuCVKhz8ix01/
	 dkiXXVofwnICCC3zjtG9P/PrAzfmIkwaOyz1kBylg4mv+/6J/asb589I4oxWtGAZvO
	 vBMSyO3U+uWf8xR43z3ox8ggnS/4lwo2FLTWHUOb4qOcWPI/pDAOC016os+lJZS6ih
	 tflot5kUNZpaCJPqjbEU9OhZ+FifrR08MuMInroBjNus+6y6FsP/IAsZgYQchSxIBj
	 Tx40dIJPO/2eJglI7FUqaDRUSlAOZ83E2xFGhvbLF1U6QhxT+RHhH9o8f3tAhMFsCk
	 rfsaf0pdms8yA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D036E80A80;
	Thu, 24 Dec 2026 18:01:37 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 0F0C12F5
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:01:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 00933407F8
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:01:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5tzKmQJQL1sc for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 18:01:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org B1A124074A
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.101;
 helo=smtpdh16-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=nrvzduFd
Received: from smtpdh16-2.aruba.it (smtpdh16-2.aruba.it [62.149.155.101])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B1A124074A
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:01:32 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gn88xRexQFTWRgn88xBSUM; Thu, 24 Dec 2026 19:01:32 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798135292; bh=o3LV6sawuDWp7f2V5O2pLgQINXrELH/CPhtHCKbi+I8=;
 h=From:To:Subject:Date:MIME-Version:Content-Type;
 b=nrvzduFdy4OtrtpYauKxJOTMkOHk5rlDW5VAW9aU4KfHh4IbBXQ1MO6OofVEcZkD2
 GiBdutqxMrERmjvsz0OgVIx5humjRb5LtwTx/mSBfvHlUTglL3SQkO130hTIYtg+i5
 Epdbg9wQoJJl/I8ptqUwYOHLxS/bgIpnziIGbwY5MEdjGPgB6mdwVMKDApirEmSQ+1
 UB0N67lh3531x/WITHtU4EfFrr8WoEppRWEmr7oZbIeVZ35Y50uMxtty4payGcDvZz
 +PTFMo8lEnVRAyII2x9fKQAPubVvfMUfUQFnF0en0iT2CzWuAyoE/NRUGcUc4/lKRA
 ZaP7E/c/CgXfA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Francois Perrad <francois.perrad.86@gmail.com>
Date: Thu, 24 Dec 2026 19:01:32 +0100
Message-ID: <179813529231.2708924.3445407833850343714.br-v2-11@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHTFwxPmOu7jY+ygHXQxcEemBgpe2vUqXDnCBQfgat4R0kP9Q1NclnKrz2aERHOpUNT1IdE+2CJiHyvZ4DmvyP0iJc5jOB8twID5J74Wp/iXiRQOZRjN
 pGIgZZZyWRuwlIaEjx9FjhIUrYvOEg00y6kvvLgDXlAVT8sH9UA0dCavB5YXkvNZnApf7ScBIqJO/lk0rVvwGI51RI0Y4Xi6jP88DBXmAimoBmHxUr0ZSpZH
 5oXBVH++ErXuXffq5hIoeQ/0sjXf4DI5IpPEZv53XG7sjMEnWGhikfCRA6IcdN80xN2U5MFlzhRSi/QQX+DofkseXaAsu+JjApO0LHOwYqU=
Subject: [Buildroot] [PATCH v2] package/luasyslog: check for strerror_r and
 strerror_s in configure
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The bundled Lua 5.1 compatibility code assumes C11 provides strerror_s.
On musl this fails to build because strerror_s is optional. Probe both
functions and use strerror_r when available.

Fixes: https://autobuild.buildroot.org/results/e91de4fc5ff4bbedaf9aaf67167446cb2377d734
Fixes: caa32ac23790 ("package/luasyslog: bump to version 2.2.0 from a fork")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Changes v1 -> v2:
- Replace the musl-specific flag with configure checks for both
  strerror_r and strerror_s, as suggested by Thomas Petazzoni.
- Tested example.lua with Lua 5.1 on musl and glibc.

https://patchwork.buildroot.org/project/buildroot/patch/f8f62e431658bfb4a5e6b714759316abf30d09fe.1798024579.git.giulio.benetti@benettiengineering.com/

 ...-check-for-strerror_r-and-strerror_s.patch | 86 +++++++++++++++++++
 1 file changed, 86 insertions(+)
 create mode 100644 package/luasyslog/0003-configure-check-for-strerror_r-and-strerror_s.patch

diff --git a/package/luasyslog/0003-configure-check-for-strerror_r-and-strerror_s.patch b/package/luasyslog/0003-configure-check-for-strerror_r-and-strerror_s.patch
new file mode 100644
index 0000000000..facd379a9c
--- /dev/null
+++ b/package/luasyslog/0003-configure-check-for-strerror_r-and-strerror_s.patch
@@ -0,0 +1,86 @@
+From 47e1a0168e52efff54b60e99579dc299b5c60b30 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Thu, 24 Dec 2026 16:22:09 +0100
+Subject: [PATCH] configure: check for strerror_r and strerror_s
+
+C11 does not require strerror_s. With Lua 5.1 on musl, the bundled
+compatibility code calls it even though only strerror_r is available.
+
+Use the configure results in both copies of the compatibility code.
+Keep the existing strerror fallback if neither function is available.
+
+Fixes: cdd7499eb653 ("Add Lua 5.1 support via lua-compat-5.3")
+Upstream: https://github.com/ntd/luasyslog/pull/5
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ compat-5.3.c | 23 +++--------------------
+ configure.ac |  2 +-
+ 2 files changed, 4 insertions(+), 21 deletions(-)
+
+diff --git a/compat-5.3.c b/compat-5.3.c
+index 370027a..3a2fde5 100644
+--- a/compat-5.3.c
++++ b/compat-5.3.c
+@@ -1,3 +1,4 @@
++#include <config.h>
+ #include <stddef.h>
+ #include <stdlib.h>
+ #include <string.h>
+@@ -27,31 +28,13 @@
+ #  include <share.h>
+ #endif /* VC++ _fsopen for share-allowed file read */
+ 
+-#ifndef COMPAT53_HAVE_STRERROR_R
+-#  if defined(__GLIBC__) || defined(_POSIX_VERSION) || defined(__APPLE__) || \
+-      (!defined (__MINGW32__) && defined(__GNUC__) && (__GNUC__ < 6))
+-#    define COMPAT53_HAVE_STRERROR_R 1
+-#  else /* none of the defines matched: define to 0 */
+-#    define COMPAT53_HAVE_STRERROR_R 0
+-#  endif /* have strerror_r of some form */
+-#endif /* strerror_r */
+-
+-#ifndef COMPAT53_HAVE_STRERROR_S
+-#  if defined(_MSC_VER) || (defined(__STDC_VERSION__) && __STDC_VERSION__ >= 201112L) || \
+-      (defined(__STDC_LIB_EXT1__) && __STDC_LIB_EXT1__)
+-#    define COMPAT53_HAVE_STRERROR_S 1
+-#  else /* not VC++ or C11 */
+-#    define COMPAT53_HAVE_STRERROR_S 0
+-#  endif /* strerror_s from VC++ or C11 */
+-#endif /* strerror_s */
+-
+ #ifndef COMPAT53_LUA_FILE_BUFFER_SIZE
+ #  define COMPAT53_LUA_FILE_BUFFER_SIZE 4096
+ #endif /* Lua File Buffer Size */
+ 
+ 
+ static char* compat53_strerror (int en, char* buff, size_t sz) {
+-#if COMPAT53_HAVE_STRERROR_R
++#ifdef HAVE_STRERROR_R
+   /* use strerror_r here, because it's available on these specific platforms */
+   if (sz > 0) {
+     buff[0] = '\0';
+@@ -68,7 +51,7 @@ static char* compat53_strerror (int en, char* buff, size_t sz) {
+     }
+   }
+   return buff; /* sz is 0 *or* strerror_r wrote into the buffer */
+-#elif COMPAT53_HAVE_STRERROR_S
++#elif defined(HAVE_STRERROR_S)
+   /* for MSVC and other C11 implementations, use strerror_s since it's
+    * provided by default by the libraries */
+   strerror_s(buff, sz, en);
+diff --git a/configure.ac b/configure.ac
+index 997d8c0..81d6100 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -37,7 +37,7 @@ AX_LUA_LIBS
+ dnl Check for functions
+ AC_HEADER_STDC
+ AC_CHECK_HEADERS([syslog.h])
+-AC_CHECK_FUNCS([strdup])
++AC_CHECK_FUNCS([strdup strerror_r strerror_s])
+ AX_LUA_HEADERS
+ 
+ dnl File generation
+-- 
+2.47.3
+
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
