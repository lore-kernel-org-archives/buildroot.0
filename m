Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 315D6606A330
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 09:09:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=sb1myXY3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=TiJIgaiu
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 44C0A80E48;
	Wed,  9 Dec 2026 09:09:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pxzZd_5AgyKx; Wed,  9 Dec 2026 09:09:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E59BD80C53
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796807392;
	b=nXSZjE/vBk4z5WBWvPEP6hjzffezm8l4HFRnaNoNLtiBUsbFgA7svM+ZdMC4UmPWCK39
	 uKWwXbyFCYqnttgvz9VT0Ye8DNsshPIy7WgnIHx6dkKQpqVOZ4PhhrPlETbsQwCEgo2V1
	 vCGFye7p2DGy7BwPQ31OzEUkNXOjkeRP7w42Bl681nlYF7oXpdFho0eKF1I1GaAyWoumY
	 s5cP2lqmaUr5iZsqntTkwlRPwPLHGloohZ3szQi++X+26kja0e1Ca/vgF1jqkW7soe7gi
	 tyOGkuf2w1pjysY6QCvtUhbo/H+SBjaZIDy2TWy5d4AdsjzSXCYR3fmP6pBGqu8+Mig==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796807392;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-Id:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=odka7+z9Sw2ArqeWr0aq1Egk9x6KOFutKtcNPngvmqE=;
	b=X60dGx9gaSYfFSGSxZwEKzKg3HFrIwSV9nuA/cZvLzD3HmI45YrJkJQW3zgwDI3ciO0u
	 VBYOmrUdaeylnZc87l5Qpa8V49uRq/Gbvq/MOKUBkpE9E2JdXVINzPm1ubUfN9V/baW/l
	 WPrsjpYzUSjGI7QRvY2sAXL3bZCxZHqbnHvAFstpqiaHFAr05mTPMua+cn8EyhFpod5xV
	 OplkU5v9+X+M6mZPBVcN2N6/OyvIy0b/RZAyqRPgFYF7LiCiNIivduSYm6mHvYZrPgHap
	 RilWtSW0yVxmTWvIlqLINLV4NiciIYkRRW06wiYRgoW/9mhQ6fk+OeVVOgjcmsl1vXg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796807392;
	bh=odka7+z9Sw2ArqeWr0aq1Egk9x6KOFutKtcNPngvmqE=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=sb1myXY36CErZdO74eRVdn0QegkrU9pG2FXPiuXwWatVE8S19UISvSHhVSphH2Lur
	 7G9PtEM8+ns1RjXipwN1pGSlk13QetrsgtpbNgyj9wXAUSXQQkB1pRQhsvgriikZty
	 Xe43kzBaM35swEepemq32wx8cXslNdHfJSAlhr3PU2H28Ry7bVmlptV7071GX0jlf2
	 8uF7RIl8OacBl6RKtORD2yJq2J4GysSkAuqk7PVSla+GLcKdLq71oPMSzkLhJ+wL9/
	 or0xdydCzAUOOk5tj4ggZdtmyYaRrTYuFsRiVTR0ok4cF/5uqipThagc2HsAP/fetW
	 UtXmWGwSLaeYw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E59BD80C53;
	Wed,  9 Dec 2026 09:09:51 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id AA1E02FF
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 09:09:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 90346400EA
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 09:09:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BFxh5PmD1gI5 for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 09:09:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 1C91D40076
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::62c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62c; helo=mail-ej1-x62c.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=googlemail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com
 header.a=rsa-sha256 header.s=20260707 header.b=TiJIgaiu
Received: from mail-ej1-x62c.google.com (mail-ej1-x62c.google.com
 [IPv6:2a00:1450:4864:20::62c])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1C91D40076
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 09:09:47 +0000 (UTC)
Received: by mail-ej1-x62c.google.com with SMTP id
 a640c23a62f3a-c55725f83eeso80241966b.0
 for <buildroot@buildroot.org>; Wed, 09 Dec 2026 01:09:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20260707; t=1796807386; x=1797412186; darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=zzK82Aj4EoLaSTm7sPK8KZZX4gfoBJ26/KqP/FsM1rM=;
 b=TiJIgaiuhb9vtsJSkUlscC5GC6NVJkN2i4Dp6JCqvAfIYOOB72u0ZTOXB9Yo2YJEW/
 tV1zrcxM577K30KYCqWtzDuWiAi5vsFv+VLDDrKMfFhtl/cmvWTdUTB1PsZ9QDjj3KQz
 xJUM69bolbXBNP8NZn4gYZouQNn+s7kFKkKThvPg7GgC6IN4mW+fPFWx4XeLv2uA9BTa
 DgyaFXPTFxzb3B5aLUN/xNMMDo7fexO1aUOlL/OS1k3XFsJ2c+U/HkjoQdJKYS8axi3u
 l+m0gjql+gDSF1Bbp24Desg0aiqb9kc2GIY2R/tqW+iOkz0H70snuS6wE60DADRhDqTp
 xUxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796807386; x=1797412186;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zzK82Aj4EoLaSTm7sPK8KZZX4gfoBJ26/KqP/FsM1rM=;
 b=MU+7ikL4IFALw21QGNuL500YZkaXLRT1ucKkj24Kmk5MDdlpBa075zeSnmxe4WnUiH
 Q7DkzB3bmzEWUuPbp86ScizYFluRIK0Ca3dFloI6wXSp0x1LnD6nVwLdlkl2oZpWaGGJ
 RwxrlMycQuqZyDHFSt6AJZOFlwVGTTv95F8F7w7vUoCPqFYiKP3W71BOoa9ERMnUPFM9
 xXdX8H6Qzs8QEAe8KBaN0oNuV0OM5z35Iol4Ig/W1ReTyMAITlE/5LmQQFiSMfAfBcqr
 EXuYYhf4RYSGsAn6OZ61k7fTz1HTT7Fw8k8pkiLNZfhlADnQ/xU8bQJg7ZPfivtwqlFK
 2ReA==
X-Gm-Message-State: APuU4Z88te2fMzJuK5pZijYLucUd+m8XcaFOCsD1vpTXH5zWFvRUX8d9
 kqe9n2WRnAasNoSXnXj3zF7orwdbTCncrxhDaeGRFMJvdIbNLwW2pm+TINIWRw==
X-Gm-Gg: AZFdTZeH9icp7OAdQ55SPp/CP3LZ9gQRE6m9gEP5zy4EXZnnh7XKvqA3pHJi1bFrbb+
 oXELz35q5qNTfVGJLa+R6rCGTpGw5CDoRpc2CwEzuOGt46xV57QaKx59fm9EavqaiRd2cY0j06M
 CAAxaqQyAuoppH2mJQ1ft2DstyHMy9k99OifcLQb1LiwFDAk5Atq5QjVZmoMTH5vlTJFaTLHEaM
 eUpTLa2m/rzQhO3sKvha7Lz12dUZgPsQu2czbNyOu0uAK9E+WNAkL5SC7bp+g2bJzE1YYWi17Ev
 E2wsIMtFILMWTUM7E3KgUl68ZxIfLb11NlQJSTfS5MU05kZmYrv/q2iCvs5cyVQGe9V5qPkYu0b
 Lhe1K2ov4Iut834PfaevlhM8f55F3WaXb6izKFj8LrcivdFUwGD9IikEyyJs1REVTtGnP/Sfwx0
 452sljeoEvDhZXOQM/yJ4MqdeRBBVNaDalgydBeZ8nXuVl7RPK2TuwfkowkcoL9tQXbSnDQILcE
 XtuqN9QyerPeE9gj6fdvA06AwGxR6fRx7OzgHRy6+mVNnBDblA0j+D5/3Ak6bZDplfa6D/SrFSq
 4vEi0Nk9CuvT7ITdDu2TFe8tGqkjYEbk0A7fL1Gw6JtRpY9LHyEc19tDjrf0GGOJIzLFQEZGtoB
 +/zw6j5YH
X-Received: by 2002:a17:906:3a85:b0:c55:8652:d131 with SMTP id
 a640c23a62f3a-c5596065ed0mr116812566b.10.1796807385622; 
 Wed, 09 Dec 2026 01:09:45 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5597983fedsm62357966b.8.2026.12.09.01.09.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 01:09:45 -0800 (PST)
From: Yegor Yefremov <yegorslists@googlemail.com>
To: buildroot@buildroot.org
Date: Wed,  9 Dec 2026 10:09:44 +0100
Message-Id: <20261209090944.8524-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/libcurl: security bump to version 8.24.0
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fixes the following vulnerabilities:

- CVE-2026-111480: pause UAF from within callback
  https://curl.se/docs/CVE-2026-111480.html

- CVE-2026-111481: server-set cookie still aborts cookie jar load
  https://curl.se/docs/CVE-2026-111481.html

- CVE-2026-111482: libssh2 known hosts prefix match
  https://curl.se/docs/CVE-2026-111482.html

- CVE-2026-111483: GnuTLS accepts non-successful OCSP staples
  https://curl.se/docs/CVE-2026-111483.html

- CVE-2026-111878: OpenSSL provider UAF on TLS shutdown
  https://curl.se/docs/CVE-2026-111878.html

- CVE-2026-111950: TLS session cache diff scheme reuse
  https://curl.se/docs/CVE-2026-111950.html

- CVE-2026-111951: curl -OJ truncate without filename
  https://curl.se/docs/CVE-2026-111951.html

- CVE-2026-111952: OpenSSL provider use-after-free again
  https://curl.se/docs/CVE-2026-111952.html

- CVE-2026-111954: upload reader failed redirect UAF
  https://curl.se/docs/CVE-2026-111954.html

- CVE-2026-115528: wolfSSL TLS connect without cert
  https://curl.se/docs/CVE-2026-115528.html

- CVE-2026-124333: pinning bypass with TLS early data
  https://curl.se/docs/CVE-2026-124333.html

- CVE-2026-124334: SCP upload failure ignored
  https://curl.se/docs/CVE-2026-124334.html

- CVE-2026-125700: borrowed header list duphandle UAF
  https://curl.se/docs/CVE-2026-125700.html

- CVE-2026-125701: HTTP/2 proxy CONNECT leaks auth to HTTP/3 origin
  https://curl.se/docs/CVE-2026-125701.html

The remaining five issues fixed in this release only affect Schannel
(Windows) and SecTrust (Apple) builds.

https://curl.se/ch/8.24.0.html

Drop patch 0001, which is part of this release, and with it
LIBCURL_AUTORECONF.

NTLM support has been removed, so drop the now unknown --disable-ntlm
option.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
 ...o-detect-explicit_bzero-in-configure.patch | 235 ------------------
 package/libcurl/libcurl.hash                  |   6 +-
 package/libcurl/libcurl.mk                    |   5 +-
 3 files changed, 4 insertions(+), 242 deletions(-)
 delete mode 100644 package/libcurl/0001-build-auto-detect-explicit_bzero-in-configure.patch

diff --git a/package/libcurl/0001-build-auto-detect-explicit_bzero-in-configure.patch b/package/libcurl/0001-build-auto-detect-explicit_bzero-in-configure.patch
deleted file mode 100644
index 475c55b6e6..0000000000
--- a/package/libcurl/0001-build-auto-detect-explicit_bzero-in-configure.patch
+++ /dev/null
@@ -1,235 +0,0 @@
-From e55a7ff40ebe1974735205135dfb3bf9e3db269b Mon Sep 17 00:00:00 2001
-From: Viktor Szakats <commit@vsz.me>
-Date: Mon, 9 Nov 2026 19:24:43 +0100
-Subject: [PATCH] build: auto-detect `explicit_bzero()` in configure
-
-Replacing compile-time auto-detection. Mainly due to MUSL, which offers
-no means to detect its presence or version via the preprocessor,
-requiring costly configure-time detection.
-
-After this patch `explicit_bzero()` is used with MUSL 1.1.20+
-(2018-09-04), and potentially more platforms which wasn't expliticly
-opted-in previously.
-
-This in turn avoids this link-time error, and suspect toolchain bug,
-when falling back to the local memzero, combined with LoongArch ld
-2.45.1 + gcc 16.2.0:
-```
-gcc/loongarch64-buildroot-linux-musl/16.2.0/.../loongarch64-buildroot-linux-musl/bin/ld: read-only segment has dynamic relocations
-```
-Ref: https://autobuild.buildroot.org/results/558c08d552920e45628254bdc029518120a35ae1
-
-Reported-by: Yegor Yefremov
-Fixes #23844
-Follow-up to 982e2e8c75f157940ef100f59dea94c4eb607058 #21989
-Follow-up to 066478f6346a2d987a9ecc3bd3bf45764d69c1c4 #21598
-
-Closes #23866
-
-Upstream: https://github.com/curl/curl/commit/e55a7ff40ebe1974735205135dfb3bf9e3db269b
-Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
----
- CMake/unix-cache.cmake     |  9 +++++
- CMakeLists.txt             |  5 ++-
- configure.ac               |  6 +++-
- lib/cf-socket.c            |  4 +++
- lib/curl_config-cmake.h.in |  3 ++
- lib/curl_setup.h           | 15 +++------
- m4/curl-functions.m4       | 67 ++++++++++++++++++++++++++++++++++++++
- 7 files changed, 96 insertions(+), 13 deletions(-)
-
-diff --git a/CMake/unix-cache.cmake b/CMake/unix-cache.cmake
-index b6b544442046..468bd3e4dc01 100644
---- a/CMake/unix-cache.cmake
-+++ b/CMake/unix-cache.cmake
-@@ -69,6 +69,15 @@ elseif(CMAKE_SYSTEM_NAME STREQUAL "Linux" OR
-        CMAKE_SYSTEM_NAME STREQUAL "NetBSD")
-   set(HAVE_EVENTFD 1)
- endif()
-+if(CYGWIN OR
-+   CMAKE_SYSTEM_NAME STREQUAL "Linux" OR  # glibc 2.25+, MUSL 1.1.20+
-+   CMAKE_SYSTEM_NAME STREQUAL "DragonFlyBSD" OR  # 5.6+
-+   CMAKE_SYSTEM_NAME STREQUAL "FreeBSD" OR  # 11 r272673+
-+   CMAKE_SYSTEM_NAME STREQUAL "OpenBSD")  # 5.5+
-+  set(HAVE_EXPLICIT_BZERO 1)
-+elseif(APPLE)
-+  set(HAVE_EXPLICIT_BZERO 0)
-+endif()
- if(ANDROID AND ANDROID_PLATFORM_LEVEL GREATER_EQUAL 34)
-   set(HAVE_MEMSET_EXPLICIT 1)
- endif()
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index a9df7a21bc3c..23f21dd37d47 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -1739,7 +1739,10 @@ if(NOT WIN32)
- 
-   check_symbol_exists("memset_s" "string.h" HAVE_MEMSET_S)
-   if(NOT HAVE_MEMSET_S)
--    check_function_exists("memset_explicit" HAVE_MEMSET_EXPLICIT)
-+    check_symbol_exists("explicit_bzero" "string.h" HAVE_EXPLICIT_BZERO)
-+    if(NOT HAVE_EXPLICIT_BZERO)
-+      check_function_exists("memset_explicit" HAVE_MEMSET_EXPLICIT)
-+    endif()
-   endif()
- endif()
- 
-diff --git a/configure.ac b/configure.ac
-index d6a542311116..ebefb158a27f 100644
---- a/configure.ac
-+++ b/configure.ac
-@@ -4242,7 +4242,11 @@ if test "$curl_cv_native_windows" != "yes"; then
- 
-   CURL_CHECK_FUNC_MEMSET_S
-   if test "$curl_cv_func_memset_s" = "no"; then
--    AC_CHECK_FUNCS([memset_explicit])
-+    dnl Use complex detection to avoid misdetection on old Linux.
-+    CURL_CHECK_FUNC_EXPLICIT_BZERO
-+    if test "$curl_cv_func_explicit_bzero" = "no"; then
-+      AC_CHECK_FUNCS([memset_explicit])
-+    fi
-   fi
- fi
- 
-diff --git a/lib/cf-socket.c b/lib/cf-socket.c
-index 97b5fa89d219..9073274ba0c2 100644
---- a/lib/cf-socket.c
-+++ b/lib/cf-socket.c
-@@ -59,6 +59,10 @@
- #include <inet.h>
- #endif
- 
-+#ifdef __DragonFly__
-+#include <sys/param.h>  /* for __DragonFly_version */
-+#endif
-+
- #include "urldata.h"
- #include "curl_trc.h"
- #include "if2ip.h"
-diff --git a/lib/curl_config-cmake.h.in b/lib/curl_config-cmake.h.in
-index 45c5de970dce..dbbbd04fdfb8 100644
---- a/lib/curl_config-cmake.h.in
-+++ b/lib/curl_config-cmake.h.in
-@@ -234,6 +234,9 @@
- /* Define to 1 if you have the `opendir' function. */
- #cmakedefine HAVE_OPENDIR 1
- 
-+/* Define to 1 if you have the explicit_bzero function. */
-+#cmakedefine HAVE_EXPLICIT_BZERO 1
-+
- /* Define to 1 if you have the memset_explicit (C23) function. */
- #cmakedefine HAVE_MEMSET_EXPLICIT 1
- 
-diff --git a/lib/curl_setup.h b/lib/curl_setup.h
-index d4d0f25bfe24..504b21210352 100644
---- a/lib/curl_setup.h
-+++ b/lib/curl_setup.h
-@@ -1638,9 +1638,8 @@ typedef struct sockaddr_un {
- #endif
- 
- /* For FreeBSD it is included from curl/curl.h */
--#if defined(__DragonFly__) || defined(__OpenBSD__) || defined(__NetBSD__)
--#include <sys/param.h>  /* for __DragonFly_version, OpenBSD,
--                           __NetBSD_Version__ */
-+#ifdef __NetBSD__
-+#include <sys/param.h>  /* for __NetBSD_Version__ */
- #endif
- 
- /* NetBSD before 6.1 did not set SS_NBIO for SOCK_NONBLOCK. */
-@@ -1660,16 +1659,10 @@ typedef struct sockaddr_un {
- #endif
- #elif defined(HAVE_MEMSET_S)
- #define curlx_memzero_low(buf, size)  (void)memset_s(buf, size, 0, size)
-+#elif defined(HAVE_EXPLICIT_BZERO)
-+#define curlx_memzero_low(buf, size)  explicit_bzero(buf, size)
- #elif defined(HAVE_MEMSET_EXPLICIT)
- #define curlx_memzero_low(buf, size)  (void)memset_explicit(buf, 0, size)
--#elif defined(__CYGWIN__) || \
--  (defined(__NEWLIB__) && !defined(__CLIB2__)) || \
--  (defined(__GLIBC__) && \
--    (__GLIBC__ > 2 || (__GLIBC__ == 2 && __GLIBC_MINOR__ >= 25))) || \
--  (defined(__DragonFly__) && __DragonFly_version >= 500600 /* 5.6+ */) || \
--  (defined(__FreeBSD__) && __FreeBSD_version >= 1100037 /* 11.0+ */) || \
--  (defined(__OpenBSD__) && OpenBSD >= 201405 /* 5.5+ */)
--#define curlx_memzero_low(buf, size)  explicit_bzero(buf, size)
- #elif defined(__NetBSD__) && __NetBSD_Version__ >= 702000000 /* 7.2+ */
- #define curlx_memzero_low(buf, size)  (void)explicit_memset(buf, 0, size)
- #endif
-diff --git a/m4/curl-functions.m4 b/m4/curl-functions.m4
-index 64046a834afb..2edbdf0fb5f4 100644
---- a/m4/curl-functions.m4
-+++ b/m4/curl-functions.m4
-@@ -3956,6 +3956,73 @@ AC_DEFUN([CURL_CHECK_FUNC_MEMSET_S], [
-   fi
- ])
- 
-+dnl CURL_CHECK_FUNC_EXPLICIT_BZERO
-+dnl -------------------------------------------------
-+dnl Verify if explicit_bzero is available.
-+
-+AC_DEFUN([CURL_CHECK_FUNC_EXPLICIT_BZERO], [
-+
-+  tst_links_explicit_bzero="unknown"
-+  tst_proto_explicit_bzero="unknown"
-+  tst_compile_explicit_bzero="unknown"
-+
-+  AC_MSG_CHECKING([if explicit_bzero can be linked])
-+  AC_LINK_IFELSE([
-+    AC_LANG_FUNC_LINK_TRY([explicit_bzero])
-+  ],[
-+    AC_MSG_RESULT([yes])
-+    tst_links_explicit_bzero="yes"
-+  ],[
-+    AC_MSG_RESULT([no])
-+    tst_links_explicit_bzero="no"
-+  ])
-+
-+  if test "$tst_links_explicit_bzero" = "yes"; then
-+    AC_MSG_CHECKING([if explicit_bzero is prototyped])
-+    AC_EGREP_CPP([explicit_bzero],[
-+      $curl_includes_string
-+    ],[
-+      AC_MSG_RESULT([yes])
-+      tst_proto_explicit_bzero="yes"
-+    ],[
-+      AC_MSG_RESULT([no])
-+      tst_proto_explicit_bzero="no"
-+    ])
-+  fi
-+
-+  if test "$tst_proto_explicit_bzero" = "yes"; then
-+    AC_MSG_CHECKING([if explicit_bzero is compilable])
-+    AC_COMPILE_IFELSE([
-+      AC_LANG_PROGRAM([[
-+        $curl_includes_string
-+      ]],[[
-+        char buf[2];
-+        explicit_bzero(buf, sizeof(buf));
-+      ]])
-+    ],[
-+      AC_MSG_RESULT([yes])
-+      tst_compile_explicit_bzero="yes"
-+    ],[
-+      AC_MSG_RESULT([no])
-+      tst_compile_explicit_bzero="no"
-+    ])
-+  fi
-+
-+  AC_MSG_CHECKING([if explicit_bzero might be used])
-+  if test "$tst_links_explicit_bzero" = "yes" &&
-+     test "$tst_proto_explicit_bzero" = "yes" &&
-+     test "$tst_compile_explicit_bzero" = "yes" &&
-+     test "x$curl_disallow_explicit_bzero" != "xyes"; then
-+    AC_MSG_RESULT([yes])
-+    AC_DEFINE_UNQUOTED(HAVE_EXPLICIT_BZERO, 1,
-+      [Define to 1 if you have the explicit_bzero function.])
-+    curl_cv_func_explicit_bzero="yes"
-+  else
-+    AC_MSG_RESULT([no])
-+    curl_cv_func_explicit_bzero="no"
-+  fi
-+])
-+
- dnl CURL_RUN_IFELSE
- dnl -------------------------------------------------
- dnl Wrapper macro to use instead of AC_RUN_IFELSE. It
diff --git a/package/libcurl/libcurl.hash b/package/libcurl/libcurl.hash
index 086f3d8978..33ac07f0c0 100644
--- a/package/libcurl/libcurl.hash
+++ b/package/libcurl/libcurl.hash
@@ -1,7 +1,7 @@
-# From https://github.com/curl/curl/releases/tag/curl-8_23_0
+# From https://github.com/curl/curl/releases/tag/curl-8_24_0
 # after checking pgp signature:
-# https://curl.se/download/curl-8.23.0.tar.xz.asc
+# https://curl.se/download/curl-8.24.0.tar.xz.asc
 # signed with key 27EDEAF22F3ABCEB50DB9A125CC908FDB71E12C2
-sha256  8dadd7d2536a314f982ad05a651b713f426bf7d02cc2c76cffb9796f2218e6c5  curl-8.23.0.tar.xz
+sha256  fc2186817a3966cc99567da5d7284bcd5ed0538d654a634f666ebeeeebe4b174  curl-8.24.0.tar.xz
 # Locally computed
 sha256  82f2f4427d6545ee5aaac4f0b80428da6cc8ba41c2cf5da3a03680ec327b9681  COPYING
diff --git a/package/libcurl/libcurl.mk b/package/libcurl/libcurl.mk
index a8cbe65385..0fe0cf741c 100644
--- a/package/libcurl/libcurl.mk
+++ b/package/libcurl/libcurl.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-LIBCURL_VERSION = 8.23.0
+LIBCURL_VERSION = 8.24.0
 LIBCURL_SOURCE = curl-$(LIBCURL_VERSION).tar.xz
 LIBCURL_SITE = https://curl.se/download
 LIBCURL_DEPENDENCIES = host-pkgconf \
@@ -14,14 +14,11 @@ LIBCURL_LICENSE = curl
 LIBCURL_LICENSE_FILES = COPYING
 LIBCURL_CPE_ID_VENDOR = haxx
 LIBCURL_INSTALL_STAGING = YES
-# 0001-build-auto-detect-explicit_bzero-in-configure.patch
-LIBCURL_AUTORECONF = YES
 
 # Likewise, there is no compiler on the target, so libcurl-option (to
 # generate C code) isn't very useful
 LIBCURL_CONF_OPTS = \
 	--disable-manual \
-	--disable-ntlm \
 	--disable-curldebug \
 	--disable-libcurl-option \
 	--disable-ldap \
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
