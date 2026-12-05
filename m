Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA632606A322
	for <buildroot@archiver.kernel.org>; Sat,  5 Dec 2026 14:03:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZRQ75C9Z
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A628F40A5A;
	Sat,  5 Dec 2026 14:03:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wQD3Hf3IZ67H; Sat,  5 Dec 2026 14:03:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8CB9C40A55
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796479407;
	b=I5BnyZkqK48AoXxTExdPjO8Kr2UbqKhoH20s/PwKwRzMOJAtPVUHeKrHg1S2sShQRQqU
	 ir5KI7eqXhbd/S6HFyb4lG9akCMhfb/SdEuEJqVtNp2lx2UYO8oc/YzQXctFG0kpsClbC
	 Kr7ddZ6HPcObrj5s0ls1ViDs+/vD07lOTT7ejdStNG+pN4dN5Z3T4lrmdevpa8XGzFoVz
	 FsU8bNxZ7t4TFf5FmzurqfkIfr9wdSVH0n4x+i53FO2u4C4NgZop2NQX8trCbg7JfhN1u
	 yTxTOO0OiDKzyHG+QEx8Hr+bfR7M/254u1x9m/cEwN4jLcrfvFjPIveW38CVxKYdfLA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796479407;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Mma0lMuJw6RXJoRvHSbIkKi6TFScQZeRPp55TSX9r/g=;
	b=IryobDiqWGkLo+1/6BXocxJHeKytLrDc8Zw52hw89iP9FCZB2ZnxAHvn1SjeFdRWr527
	 1t0juZM1KyI/9fqtfju5RyL+WnFWiKWWOMmeGCwl5asbmVjxtU7Rjd8AumyC9Bp9aCeNM
	 K2jXwLmh5F9Kbx0ygfpN1PAZRvQ2TrLIsbbpjQghnjMIlOJt5/XUJ8ElFxbjqfHFvKW5Z
	 IgIh9Yh5Dk9bwA6loIGL0JkA/7e+a7bssVPX3ik7nq2hdo4GrByC+riZYDRZRFjSb9Eq1
	 78hPVC0GtQQpw+6eZc8P2+JKLITrQ3ciWjQZXhAsqRqOfbvW1wAwnx7+dE7CkdJPgXQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796479407;
	bh=Mma0lMuJw6RXJoRvHSbIkKi6TFScQZeRPp55TSX9r/g=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZRQ75C9Z4M5qlvJnqdh025IM1ozlV+ySJhbOYGAZ4w424wdjj65fUK/5zcE5UioaC
	 K+F+9IQEuTAhnoCj9mkmsgr/Gd/d1i8I8WcKdfMPQn3VgBwKK8kMPnslBP3BVyu6iE
	 c/03oraxWZJaNyaA+fBRMEJfUIMi0jiOq0nYJnOoUPnr9hLllT2hDpruA73lSfzzuX
	 sPK/s1j34uY5nJunDfhE7cKZ2FA9ene9cXjYHrb6zfmHPtmquWZucbtPBr30mYkILm
	 QP0JxvggqKOpg9oXdU2E6wGDVT5nL4txcgw1TpUZndiOvEVEL6yKRyhkkF0XPSvGHb
	 H3jel2j/TJB8g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8CB9C40A55;
	Sat,  5 Dec 2026 14:03:27 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2791C2A8
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 14:03:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0E129400A8
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 14:03:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id d1lx3MG1G0eG for <buildroot@buildroot.org>;
 Sat,  5 Dec 2026 14:03:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org CC6F24006F
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=209.85.218.51
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=209.85.218.51;
 helo=mail-ej1-f51.google.com; envelope-from=thomas.devoogdt@gmail.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=none (p=none dis=none) header.from=devoogdt.com
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com
 [209.85.218.51])
 by smtp2.osuosl.org (Postfix) with ESMTPS id CC6F24006F
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 14:03:24 +0000 (UTC)
Received: by mail-ej1-f51.google.com with SMTP id
 a640c23a62f3a-c553eed3da8so31753366b.1
 for <buildroot@buildroot.org>; Sat, 05 Dec 2026 06:03:24 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796479403; x=1797084203;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=LihnsbyirVnlTdNHnczuVARi4TSsBrELx+lytunGiwM=;
 b=mlVwCKqo7HdPuXX2kKgHg0aWVrYEsx2ldG9Rl3oP3e0BnZYs6xcyWJ/q2bhqdo9927
 BVJS+PjX/JWENDwRZ1haLLHBiwtF20ERRFGlfPrkjTBGUhx1YexRlqrllDKq0gahI9Ni
 hp69uqR/uHNeOsIEms8p0uCwxsWuvZ1/XyhgsNSqx2LD0LE4o1RqF54+19hKNS7TBFQR
 Klh8pW1/JhFxu6A/nRRgaTRRboPelswa44pg6k7XKBNjfcevYv1qem9pQCy1SkbNwFFO
 jI+93qzCjldn0bkrWeDmBBi5Iti9IAE0yoVIc5NWeTivkrBx9sQvxDqraY7s+CxBasdz
 gibA==
X-Gm-Message-State: APuU4Z8tdtzzHmgGmb0r1BUnZphcftczRFJkknDrJ3kZObFum0WU8NRf
 YQssGdR8y87pyaJj5jp4/qYV+hyu5CRUCUSzjYGnfZUg81LaU6KoVyn8KoaiPounXld21g==
X-Gm-Gg: AZFdTZc961Ugr2feYM3F8cYG14zIus/+yYW23wHnVx3na90qNxL9Qhi8DFdw6f9Hn1z
 lnJQfOfYLCsCc7iWOEJHNf3yCpLETueT5xbIkjbvUOGXFqBHCwA/nBGNctqtzb8a35rTSP2QR9D
 8V0HU4GT5LyDA5mJVBm/fCLKZ4cXZm2TSOi94ca5sQYhkXsGGlQWYNSj+OzAGDQhPmc+GHBeYqQ
 xa158vS6intsAr7WCOebVky1BqQ+2Q3MpyQYFra3nNWT34+sycyoQk6Gfean9U82n15iR6Qeebu
 D2DnfyVLKO2oEGu/AEeW+MQ9/9J/iRsws0n+597cV4qHOxMOG9ZrlSSIT/1E7vyOg9egxnCdRGi
 LB4+upJc1CUGSxo2Hd93AZAXJ0o+F/X4xn6tu7Cr8viFF6LNzx7hezFYwvsTLj1zM4UDB0ncOgs
 hAYrh6FBDru2OAf47sbBpY75tUKZsqOvoESKyHZ2EpH/jDf05OOxALxbGg3nWUb7SNDavL/59s3
 N1BNYnkhPa8d50p1jqpvdkuDzdYYd9+tDkrHwo4Z/C/h6faJIN8uKAh6f3T0o2C2FtubDI5ZwvP
 /q7JALTOdq9QniXuy9VMh8N+1dVVgxgLr0UMk2Gsxsu2wYd2L/u15SEygkvrJOfkgnSFZA/Dlx2
 NazjrHtvg2oPlhM83wJrjLnJtQ4L5p4tmKl5Ee+oFwx/tTkOFFpioqfrpUkhGZ16I
X-Received: by 2002:a17:906:99c4:b0:c4c:c997:8711 with SMTP id
 a640c23a62f3a-c52624b747dmr333023466b.38.1796479402721; 
 Sat, 05 Dec 2026 06:03:22 -0800 (PST)
Received: from KORLIN44614.barco.com
 ([2a02:a03f:eb5f:fa00:c0cb:2a56:d41a:ab8a])
 by smtp.googlemail.com with ESMTPSA id
 ffacd0b85a97d-4d17302b0f6sm9246756f8f.31.2026.12.05.06.03.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 05 Dec 2026 06:03:22 -0800 (PST)
From: Thomas Devoogdt <thomas@devoogdt.com>
To: buildroot@buildroot.org
Cc: aperez@igalia.com, fontaine.fabrice@gmail.com, gregd72002@gmail.com,
 joseph.kogut@gmail.com, ju.o@free.fr, judge.packham@gmail.com,
 thomas.petazzoni@bootlin.com, thomas@devoogdt.com
Date: Sat,  5 Dec 2026 15:03:03 +0100
Message-ID: <20261205140310.2400263-5-thomas@devoogdt.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261205140310.2400263-1-thomas@devoogdt.com>
References: <85f2856a44d51d39836c38b1b475affd@free.fr>
 <20261205140310.2400263-1-thomas@devoogdt.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 05/11] package/libsoup3: bump to version 3.8.1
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Move from the 3.7 development series to the newest stable 3.8 release.
Drop the dlopen patch, which is included upstream.

Signed-off-by: Thomas Devoogdt <thomas@devoogdt.com>
---
v2: regenerated for 2027.02 release cycle.

 ...use-dlopen-when-dlfcn.h-is-available.patch | 67 -------------------
 package/libsoup3/libsoup3.hash                |  4 +-
 package/libsoup3/libsoup3.mk                  |  4 +-
 3 files changed, 4 insertions(+), 71 deletions(-)
 delete mode 100644 package/libsoup3/0001-soup-init-only-use-dlopen-when-dlfcn.h-is-available.patch

diff --git a/package/libsoup3/0001-soup-init-only-use-dlopen-when-dlfcn.h-is-available.patch b/package/libsoup3/0001-soup-init-only-use-dlopen-when-dlfcn.h-is-available.patch
deleted file mode 100644
index e2caa3c52be..00000000000
--- a/package/libsoup3/0001-soup-init-only-use-dlopen-when-dlfcn.h-is-available.patch
+++ /dev/null
@@ -1,67 +0,0 @@
-From 9dae8238db84a1ce2aeb61cce41af4718157172b Mon Sep 17 00:00:00 2001
-From: Yegor Yefremov <yegorslists@googlemail.com>
-Date: Sun, 27 Sep 2026 12:03:53 +0200
-Subject: [PATCH] soup-init: only use dlopen() when dlfcn.h is available
-
-Commit 1296cbf983f0 ("soup-init: Use libdl instead of gmodule in
-`soup2_is_loaded` check") unconditionally includes <dlfcn.h> on
-non-Windows platforms. Static-only toolchains (e.g. uClibc-ng built
-without shared library support) don't provide this header, so the
-build fails:
-
-../libsoup/soup-init.c:21:10: fatal error: dlfcn.h: No such file or directory
-
-Check for dlfcn.h at configure time and skip the libsoup2 detection
-when it is not available. Without dynamic loading, libsoup2 cannot be
-loaded into the process at runtime anyway.
-
-Upstream: https://gitlab.gnome.org/GNOME/libsoup/-/merge_requests/571
-Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
-Assisted-by: Claude:claude-opus-5
----
- libsoup/soup-init.c | 9 ++++++---
- meson.build         | 4 ++++
- 2 files changed, 10 insertions(+), 3 deletions(-)
-
-diff --git a/libsoup/soup-init.c b/libsoup/soup-init.c
-index 3392e8e..a57db6e 100644
---- a/libsoup/soup-init.c
-+++ b/libsoup/soup-init.c
-@@ -17,7 +17,7 @@
- #include <windows.h>
- 
- HMODULE soup_dll;
--#else
-+#elif defined (HAVE_DLFCN_H)
- #include <dlfcn.h>
- #endif
- 
-@@ -26,8 +26,11 @@ soup2_is_loaded (void)
- {
- 	gboolean result = FALSE;
- 
--	/* Skip on PE/COFF, as it doesn't have a flat symbol namespace */
--#ifndef G_OS_WIN32
-+	/* Skip on PE/COFF, as it doesn't have a flat symbol namespace,
-+	 * and on platforms without dlopen() support (e.g. static-only
-+	 * toolchains).
-+	 */
-+#if !defined (G_OS_WIN32) && defined (HAVE_DLFCN_H)
- 	gpointer handle;
- 	gpointer func;
- 
-diff --git a/meson.build b/meson.build
-index 4422215..3140ceb 100644
---- a/meson.build
-+++ b/meson.build
-@@ -167,6 +167,10 @@ libpsl_required_version = '>= 0.20'
- libpsl_dep = dependency('libpsl', version : libpsl_required_version,
-   fallback : ['libpsl', 'libpsl_dep'])
- 
-+if cc.has_header('dlfcn.h')
-+    cdata.set('HAVE_DLFCN_H', '1')
-+endif
-+
- if cc.has_function('gmtime_r', prefix : '#include <time.h>', args : default_source_flag)
-     cdata.set('HAVE_GMTIME_R', '1')
- endif
diff --git a/package/libsoup3/libsoup3.hash b/package/libsoup3/libsoup3.hash
index 588390b9575..4cc6e590566 100644
--- a/package/libsoup3/libsoup3.hash
+++ b/package/libsoup3/libsoup3.hash
@@ -1,4 +1,4 @@
-# From https://download.gnome.org/sources/libsoup/3.7/libsoup-3.7.3.sha256sum
-sha256  4e6a67fb8ff1376577afc24a26c842a347b0034eabf71ef13d0382b1c5bc05e7  libsoup-3.7.3.tar.xz
+# From https://download.gnome.org/sources/libsoup/3.8/libsoup-3.8.1.sha256sum
+sha256  5013dcef9136f6f861e6529fca578af50c1f52a39219027fb5aff652d1371a04  libsoup-3.8.1.tar.xz
 # Locally calculated
 sha256  b7993225104d90ddd8024fd838faf300bea5e83d91203eab98e29512acebd69c  COPYING
diff --git a/package/libsoup3/libsoup3.mk b/package/libsoup3/libsoup3.mk
index a850fbaa21e..8197f33191f 100644
--- a/package/libsoup3/libsoup3.mk
+++ b/package/libsoup3/libsoup3.mk
@@ -4,8 +4,8 @@
 #
 ################################################################################
 
-LIBSOUP3_VERSION_MAJOR = 3.7
-LIBSOUP3_VERSION = $(LIBSOUP3_VERSION_MAJOR).3
+LIBSOUP3_VERSION_MAJOR = 3.8
+LIBSOUP3_VERSION = $(LIBSOUP3_VERSION_MAJOR).1
 LIBSOUP3_SOURCE = libsoup-$(LIBSOUP3_VERSION).tar.xz
 LIBSOUP3_SITE = https://download.gnome.org/sources/libsoup/$(LIBSOUP3_VERSION_MAJOR)
 LIBSOUP3_LICENSE = LGPL-2.0+
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
