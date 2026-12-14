Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8736D606A31D
	for <buildroot@archiver.kernel.org>; Mon, 14 Dec 2026 13:23:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=E6disXPc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VKQ/jQda
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5CAD580C5D;
	Mon, 14 Dec 2026 13:23:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fxig7aQms7Di; Mon, 14 Dec 2026 13:23:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 35DF780C76
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797254611;
	b=JWqJ42W7huqUVHytaY+z6BLD/lXCyvJrhEv1FoO7/azn0E1RqhgIeMwkPLxgynDJpfm1
	 yZaiNnv+lNAzfkGoVSiS47X648YkMBELORmv47jC8QK/V8axvEJ5lVQoVttDvHRJ1bPkX
	 GUCx0kzatWbb//J/dbEzKf/s46PwkcAkHYV8wvZ3fK/uDY68cx4wiY6tl9MJRecCHmuwL
	 OL2BODZ0i9aagMmgUopwAPhMkmrlGiQZV6a6LJiV/R4raCx1Ygp972W9b4j1aXdPD0LBf
	 TQemW6EyAUSk2Reqz0BbYb0FYywBInEJGvZ8Bb/FpKhc7zqw2yTgEma0oXX+U6PPgag==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797254611;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=SdERb1dapqGT/FEK2TDvTSVidBFLQ+rLMphVlIkKP4Q=;
	b=bs5AVw4HArNQd1h02Mk4R1c40IPCNjezT/pk0n+dfHhNP06meRKvFwKdzHznhUGyFrS1
	 9Pr2lns/2/jw7/zx131qoa7xvg+ErGcvPp/hekMupqq2F2/X0m3223C0P3M7jJO+Hy919
	 1Y+I3s6UIcgSm/ub7UbR6zhVpBBFXlCVunVhcKWGVUnr/erGgwGUA5p6F6nJ5a58Kh3AZ
	 9PQhzImIwEDMbzNRf9an2/Xbma6hMR33/h9UItNlpxsqvFJzdA9/4+1YydrEbbcKVt4Fh
	 rKu/SlT9qJfD2+BwYJQuOHRGs4/SFjZPhxZNm3gSPB16P6X7mI4eEdTeDME6whVkGyw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797254611;
	bh=SdERb1dapqGT/FEK2TDvTSVidBFLQ+rLMphVlIkKP4Q=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=E6disXPcQ00AilajYVIPtQ+2KLgH2i+23BQcJkC4lm6A8huTj6+zrGpw1EtMiG2pg
	 vx2o0M8z33TezYT1kblP0Zn8Z1T9fhqvrTC6HxyK66Y88o7qrpTyCTd7ob9b/DgNxo
	 1Kbt7KWlXnFQDyIQfh1m/umomULylTsoa469tG1AfXbLQlbom1xLNcl4RjSBCaOkby
	 +E/OZnsaV7iSRk0W+kSos7O9Cqc2jlNHL1rrAJVPOVfRHXxspKkWI0bZo4RWOWHAlO
	 ESwBrlhkqoxLhxILptd5tvOk2Cz8EEl9t2M+kX1H+WXXsV+V4T8B+CEHf9a91n+X3w
	 to0Z5XcZja7EA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 35DF780C76;
	Mon, 14 Dec 2026 13:23:31 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 13D2F111
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 13:23:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 114C060726
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 13:23:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PQdN_W6L7HnJ for <buildroot@buildroot.org>;
 Mon, 14 Dec 2026 13:23:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E24C960724
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::62c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::62c; helo=mail-pl1-x62c.google.com;
 envelope-from=chakrabortyshubham66@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=VKQ/jQda
Received: from mail-pl1-x62c.google.com (mail-pl1-x62c.google.com
 [IPv6:2607:f8b0:4864:20::62c])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E24C960724
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 13:23:25 +0000 (UTC)
Received: by mail-pl1-x62c.google.com with SMTP id
 d9443c01a7336-2f066274caeso21209055ad.2
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 05:23:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797254605; x=1797859405; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Fn6O1aNocSVTeDnqu8gzk3M8t5uRC6/H9W7WiZurrCo=;
 b=VKQ/jQdajMi/eOOhlSY2BHrbDX7YCK4juBpCqM+dtOWPEPWdgUalyfADatjRBv4pOS
 M/xMGSSROLo1YrEhaU/ZWRH/8E2+7NhhjwPu8+QESNvqBHKiMjc8fX0YexbYdZafAoHQ
 moMe6KWwsGaLZZtpPjpvr9HAg5vwRyZivKzjaNuxUK5Hi3ZDaHNr0cFjDbHHQcmRKnZC
 LYOJvi1itY/VzuuuEOw6+R1NTxz7A89imb5wacBv6QkErE6Q1j5/b5F8jRJj+W5CtmGX
 uYnKWXM3ojhMj2Bg8wzweZWmDLgzxshOayKEPk524purTUhM/SL5pkInXrP+TYoYqFFM
 JezA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797254605; x=1797859405;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Fn6O1aNocSVTeDnqu8gzk3M8t5uRC6/H9W7WiZurrCo=;
 b=dv5uVPDPImY4wYiBv18rSYzkxbktWRvIG6bbX3f/ePfwjxBGakO7l/UTK+RzEcQbQF
 oDs0RM+eDEvU8mrgdBSbNITF/Mv6CHpDfc7IQopUsdsu44ieyDZiBs9bMQ0mVxiEW19Z
 VRyA1BFAJ8iUezuv0K+aNV/IJL9z84n1cqxvRk1fs/yV33CHsrzNudFwZwhyZYf7EkaL
 huOHoYSWfkuW8Z1vi5YeJVT0qIhmM6urPQDtbeP/8LhXbNE1nV7wXXfTzCf51xiAbMdg
 +dsL+twXD5OHWuE12iQVnnujQ3b1DIlMFctDgL2oUj9jMKykOeiXwY7HdaSEN3/tSyrE
 fwFQ==
X-Gm-Message-State: AB4q+uGJJiZMWbxagLnBz1DIo8xQSnSeXHu2Kdsf//wyhLXOdSov/FUj
 ijJnYz/WN+OKWauapt0twFyFx6Vi50pQz4Syunb8jVIkUFOh9LP6IIvmPSId0Q==
X-Gm-Gg: AZFdTZdJY9ndJkh0agRRmUXijNAmTuwKV2/Ln4/HICVVf9xJLGdUEjpTv0MhS7AdeEk
 ox6DOCAjUJdr1rWdlrFeXFvf7kEwddMY0LX5hYLZ3ULhsm19+e6CtDFyET/ATL2rLlCettqLEQ2
 ciNBCZGfECFFvW2I6i9oKEbXhh976wubo2XdHjorFK4BOtaN680YIwlSn6h0gumOCLBAHsk4VRF
 pAMHiJiA82qUG0hculuUOIxh6WFoEYDSnCniZKzbLhbKQqLAAz0DCBcUQjz/avLtLTH6JBBoymI
 T696rQrNYrQU3Wv2qZo31O+9hBLPumXDUVkCLGYo2X/tWGKkJNB9HPtPq2ciXOz+Iixk0WGqFQc
 +LepOgFI1NeeFgkKhMOnySfsIdblsBZhl+3hbUea1QvwDcivW9pocRqEf1hA9bPzNK2m/6CgJHw
 hqy/F2f4w0kPAMswjlzdaE+pacrJtYrXnpia6t5TKk7B8+NbmZxPifk+zhIJQgkCEF3bE50Vz8u
 J0EXC7KVzvAOxLMK6qfwpy4xxUmTVPZyDRFdJPjcUu9oIRfFWtS3yLdNn9nYv/SDsHypR5ke/Gp
 7IADq0HMtHcNHNPa2C14Y93qRfURaXYpI9XppCoVDdAzjMQSqphooRomSroTHg==
X-Received: by 2002:a17:902:da86:b0:2f0:943:118c with SMTP id
 d9443c01a7336-2f4a92cb9a6mr51046205ad.25.1797254605110; 
 Mon, 14 Dec 2026 05:23:25 -0800 (PST)
Received: from fedora.taildae27b.ts.net
 ([2409:40e1:13:cdb2:46cf:e836:5c4f:e2aa])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f4b3b70e18sm45326775ad.44.2026.12.14.05.23.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 05:23:24 -0800 (PST)
From: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Shubham Chakraborty <chakrabortyshubham66@gmail.com>
Date: Mon, 14 Dec 2026 18:53:20 +0530
Message-ID: <20261214132320.2296291-1-chakrabortyshubham66@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260817155413.2644351-1-chakrabortyshubham66@gmail.com>
References: <20260817155413.2644351-1-chakrabortyshubham66@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2] package/vorbis-tools: fix build with GCC 15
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

vorbis-tools bundles a legacy 1999 GNU getopt copy (share/getopt.c,
share/getopt1.c) guarded by ELIDE_CODE only when __GLIBC__ >= 2 is
defined. On glibc and uClibc-ng, ELIDE_CODE is defined and the bundled
implementation is skipped. On musl, __GLIBC__ and __GNU_LIBRARY__ are
undefined, so vorbis-tools compiles the bundled legacy getopt (which
skips <stdlib.h> and declares unprototyped extern char *getenv ()
alongside K&R definitions) and shadows <getopt.h> via
-I$(top_srcdir)/include with include/getopt.h (which declares
unprototyped extern int getopt ()). Under GCC 15 defaulting to
-std=gnu23, () means (void), failing on both getenv ("POSIXLY_CORRECT")
and getopt (argc, argv, ...).

Add a patch to check for <getopt.h> and getopt_long() in configure.ac,
elide share/getopt*.c and delegate include/getopt.h via #include_next
<getopt.h> when HAVE_GETOPT_LONG is defined so musl uses its own C
library getopt / getopt_long / getenv, and fix the fallback prototypes
and K&R definitions to ANSI C. Enable VORBIS_TOOLS_AUTORECONF = YES for
the configure.ac change.

Tested with ./utils/test-pkg -p vorbis-tools -a:
32 builds, 0 skipped, 0 build failed, 0 legal-info failed,
0 show-info failed

Fixes:
 - https://autobuild.buildroot.org/results/dda/dda9e20f43368898b913bf2b00a8491ba089643f/
Signed-off-by: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
---
Changes v1 -> v2:
 - Dropped the -std=gnu17 CFLAGS workaround in vorbis-tools.mk.
 - Explained why only musl fails (__GLIBC__ >= 2 sets ELIDE_CODE on
   glibc and uClibc-ng, leaving musl to compile bundled share/getopt*).
 - Patched configure.ac, include/getopt.h, and share/getopt*.c to use
   system getopt_long() when available and convert fallback
   getopt/getenv prototypes and K&R definitions to ANSI C (with
   VORBIS_TOOLS_AUTORECONF = YES).

 ...re-getopt-use-system-getopt_long-whe.patch | 195 ++++++++++++++++++
 package/vorbis-tools/vorbis-tools.mk          |   3 +
 2 files changed, 198 insertions(+)
 create mode 100644 package/vorbis-tools/0002-configure.ac-share-getopt-use-system-getopt_long-whe.patch

diff --git a/package/vorbis-tools/0002-configure.ac-share-getopt-use-system-getopt_long-whe.patch b/package/vorbis-tools/0002-configure.ac-share-getopt-use-system-getopt_long-whe.patch
new file mode 100644
index 0000000000..dccd493d38
--- /dev/null
+++ b/package/vorbis-tools/0002-configure.ac-share-getopt-use-system-getopt_long-whe.patch
@@ -0,0 +1,195 @@
+From 7313eb3df66ec3f82c7b35f20ed048c50550d669 Mon Sep 17 00:00:00 2001
+From: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
+Date: Thu, 26 Nov 2026 16:23:21 +0530
+Subject: [PATCH] configure.ac, share/getopt*: use system getopt_long when
+ available and fix C23 prototypes
+
+share/getopt.c and share/getopt1.c only define ELIDE_CODE when __GLIBC__ >= 2 is defined. On non-glibc C libraries that still provide getopt_long() (such as musl), ELIDE_CODE remains unset, causing vorbis-tools to compile its bundled legacy getopt implementation (declaring unprototyped extern char *getenv () and using K&R definitions) and shadow <getopt.h> with include/getopt.h (declaring unprototyped extern int getopt ()), failing under GCC 15 (-std=gnu23).
+
+Check for <getopt.h> and getopt_long() in configure.ac, elide share/getopt*.c when HAVE_GETOPT_LONG is defined, delegate include/getopt.h via #include_next <getopt.h> when HAVE_GETOPT_H and HAVE_GETOPT_LONG are defined, and update the fallback getopt/getenv prototypes and K&R definitions to ANSI C.
+
+Upstream: https://gitlab.xiph.org/xiph/vorbis-tools/-/work_items/2340
+Signed-off-by: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
+---
+ configure.ac     |  4 ++--
+ include/getopt.h |  7 ++++++-
+ share/getopt.c   | 30 +++++++++---------------------
+ share/getopt1.c  | 18 ++++++------------
+ 4 files changed, 23 insertions(+), 36 deletions(-)
+
+diff --git a/configure.ac b/configure.ac
+index 6751ec8..b336b91 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -345,7 +345,7 @@ dnl --------------------------------------------------
+ dnl Check for headers
+ dnl --------------------------------------------------
+ 
+-AC_CHECK_HEADERS([fcntl.h unistd.h])
++AC_CHECK_HEADERS([fcntl.h unistd.h getopt.h])
+ 
+ dnl --------------------------------------------------
+ dnl Check for library functions
+@@ -353,7 +353,7 @@ dnl --------------------------------------------------
+ 
+ AC_FUNC_ALLOCA
+ AM_ICONV
+-AC_CHECK_FUNCS(atexit on_exit fcntl select stat chmod alphasort scandir)
++AC_CHECK_FUNCS(atexit on_exit fcntl select stat chmod alphasort scandir getopt_long)
+ AM_LANGINFO_CODESET
+ 
+ dnl --------------------------------------------------
+diff --git a/include/getopt.h b/include/getopt.h
+index cfcc92c..5deb622 100644
+--- a/include/getopt.h
++++ b/include/getopt.h
+@@ -17,6 +17,10 @@
+    write to the Free Software Foundation, Inc., 59 Temple Place - Suite 330,
+    Boston, MA 02111-1307, USA.  */
+ 
++#if defined(HAVE_GETOPT_H) && defined(HAVE_GETOPT_LONG)
++#include_next <getopt.h>
++#else
++
+ #ifndef _GETOPT_H
+ 
+ #ifndef __need_getopt
+@@ -133,7 +137,7 @@ struct option
+    errors, only prototype getopt for the GNU C library.  */
+ extern int getopt (int argc, char *const *argv, const char *__shortopts);
+ # else /* not __GNU_LIBRARY__ */
+-extern int getopt ();
++extern int getopt (int argc, char *const *argv, const char *__shortopts);
+ # endif /* __GNU_LIBRARY__ */
+ 
+ # ifndef __need_getopt
+@@ -167,3 +171,4 @@ extern int _getopt_internal ();
+ #undef __need_getopt
+ 
+ #endif /* getopt.h */
++#endif /* HAVE_GETOPT_H && HAVE_GETOPT_LONG */
+diff --git a/share/getopt.c b/share/getopt.c
+index a11cf22..f40870a 100644
+--- a/share/getopt.c
++++ b/share/getopt.c
+@@ -55,6 +55,8 @@
+ # if _GNU_GETOPT_INTERFACE_VERSION == GETOPT_INTERFACE_VERSION
+ #  define ELIDE_CODE
+ # endif
++#elif !defined _LIBC && defined HAVE_GETOPT_LONG
++# define ELIDE_CODE
+ #endif
+ 
+ #ifndef ELIDE_CODE
+@@ -204,13 +206,11 @@ static char *posixly_correct;
+    whose names are inconsistent.  */
+ 
+ #ifndef getenv
+-extern char *getenv ();
++extern char *getenv (const char *);
+ #endif
+ 
+ static char *
+-my_index (str, chr)
+-     const char *str;
+-     int chr;
++my_index (const char *str, int chr)
+ {
+   while (*str)
+     {
+@@ -298,8 +298,7 @@ static void exchange (char **);
+ #endif
+ 
+ static void
+-exchange (argv)
+-     char **argv;
++exchange (char **argv)
+ {
+   int bottom = first_nonopt;
+   int middle = last_nonopt;
+@@ -383,10 +382,7 @@ exchange (argv)
+ static const char *_getopt_initialize (int, char *const *, const char *);
+ #endif
+ static const char *
+-_getopt_initialize (argc, argv, optstring)
+-     int argc;
+-     char *const *argv;
+-     const char *optstring;
++_getopt_initialize (int argc, char *const *argv, const char *optstring)
+ {
+   /* Start processing options with ARGV-element 1 (since ARGV-element 0
+      is the program name); the sequence of previously skipped
+@@ -505,13 +501,8 @@ _getopt_initialize (argc, argv, optstring)
+    long-named options.  */
+ 
+ int
+-_getopt_internal (argc, argv, optstring, longopts, longind, long_only)
+-     int argc;
+-     char *const *argv;
+-     const char *optstring;
+-     const struct option *longopts;
+-     int *longind;
+-     int long_only;
++_getopt_internal (int argc, char *const *argv, const char *optstring,
++                  const struct option *longopts, int *longind, int long_only)
+ {
+   optarg = NULL;
+ 
+@@ -961,10 +952,7 @@ _getopt_internal (argc, argv, optstring, longopts, longind, long_only)
+ }
+ 
+ int
+-getopt (argc, argv, optstring)
+-     int argc;
+-     char *const *argv;
+-     const char *optstring;
++getopt (int argc, char *const *argv, const char *optstring)
+ {
+   return _getopt_internal (argc, argv, optstring,
+ 			   (const struct option *) 0,
+diff --git a/share/getopt1.c b/share/getopt1.c
+index 3d264f2..f013278 100644
+--- a/share/getopt1.c
++++ b/share/getopt1.c
+@@ -48,6 +48,8 @@
+ #if _GNU_GETOPT_INTERFACE_VERSION == GETOPT_INTERFACE_VERSION
+ #define ELIDE_CODE
+ #endif
++#elif !defined _LIBC && defined HAVE_GETOPT_LONG
++#define ELIDE_CODE
+ #endif
+ 
+ #ifndef ELIDE_CODE
+@@ -64,12 +66,8 @@
+ #endif
+ 
+ int
+-getopt_long (argc, argv, options, long_options, opt_index)
+-     int argc;
+-     char *const *argv;
+-     const char *options;
+-     const struct option *long_options;
+-     int *opt_index;
++getopt_long (int argc, char *const *argv, const char *options,
++             const struct option *long_options, int *opt_index)
+ {
+   return _getopt_internal (argc, argv, options, long_options, opt_index, 0);
+ }
+@@ -80,12 +78,8 @@ getopt_long (argc, argv, options, long_options, opt_index)
+    instead.  */
+ 
+ int
+-getopt_long_only (argc, argv, options, long_options, opt_index)
+-     int argc;
+-     char *const *argv;
+-     const char *options;
+-     const struct option *long_options;
+-     int *opt_index;
++getopt_long_only (int argc, char *const *argv, const char *options,
++                  const struct option *long_options, int *opt_index)
+ {
+   return _getopt_internal (argc, argv, options, long_options, opt_index, 1);
+ }
+-- 
+2.56.1
+
diff --git a/package/vorbis-tools/vorbis-tools.mk b/package/vorbis-tools/vorbis-tools.mk
index d64fe0b1ee..46da3457b9 100644
--- a/package/vorbis-tools/vorbis-tools.mk
+++ b/package/vorbis-tools/vorbis-tools.mk
@@ -12,6 +12,9 @@ VORBIS_TOOLS_CPE_ID_VENDOR = xiph
 VORBIS_TOOLS_DEPENDENCIES = libao libogg libvorbis libcurl
 VORBIS_TOOLS_CONF_OPTS = --program-transform-name=''
 
+# We patch configure.ac to check for getopt.h and getopt_long()
+VORBIS_TOOLS_AUTORECONF = YES
+
 # ogg123 calls math functions but forgets to link with libm
 VORBIS_TOOLS_CONF_ENV = LIBS=-lm
 
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
