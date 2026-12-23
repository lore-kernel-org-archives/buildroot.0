Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD18E606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 05:58:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=s4kZ1/T9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ykcB9qd1
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A0A64605CA;
	Wed, 23 Dec 2026 05:58:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Gv55nh6-jYal; Wed, 23 Dec 2026 05:58:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3560D605F7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798005507;
	b=F8t0Zhl497Ob0yGCof4oNalYSzu/VVRMP//uwekemUbeFHjLDVmIib+0+OYS8m7AqwSk
	 gvQGlzIu3pqUm8nAxN//dWQ1b9azCmuYXVsq+s/z6R2ODta1Pb0oWLIRzxnimI0e/sEkV
	 4ukfnuZF0r1wIXRogScWTxCCuxHSsz8dCCUFPKypQ/WmCeVWJ1daeXxT5xwGkxHLaOheb
	 iYXJLYNYDxrlDc26BJhGPNxSpSaPiLXQ6EvCrnQk6On9l6yC1pRuJAhJJ2Wt7kdf47aSg
	 f8vAk5MOmBIr8COGeY5NrNFuojjIulCZYOJcBQyhOrr8M6zzVqmoRDpl9ri6Ih5m/DQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798005507;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=FhIVSMCpgBrBVDOOQt13tRC3sGVvPB5Oq64U+sCvmoA=;
	b=V+65WxVQpXmEtkdwIIG+54rUe8W07Pq2TrvyBHC+r15QMhDGcWxtzN91iEJ/ZnH0F5/4
	 5b+6GqATBvo5iSSyxb4LLjs1OjhlOrEJ2ozPEaRB6389ZtLKKBCeiqp6r9ECTQTQipvY6
	 /CPbHhDhTTC/is1Tz+cLTj8WlTmn2PIk9RDHBOYSUbihNohsglvZjlDNRd05L9PSN5Dc1
	 I7QXMaoUDnA3lJusmQ5TVsvdy/9asJQsefTC1oZ9sGB7wd4baZ9/MzMutEq/++QBRyss0
	 WC+DVZsWaCBZ7t/e5TR1seEOlkCSvmZL31OBE3ek/GstxvebiB7qibLRAxpAziPesPQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798005507;
	bh=FhIVSMCpgBrBVDOOQt13tRC3sGVvPB5Oq64U+sCvmoA=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=s4kZ1/T97do6gxb3dEDcyEMJI1csWOQX0PvaqtbtindC/WQYm9/O5hDfCLuQ4K+BU
	 GqQd6Ze6YBhIMiUb+KD9V0NWSqEVkzuEDKBpAgsAwyTTFVvVhROIXTcFmW1vOi/6Ok
	 ohj6s1Sm8zLJWDUgiE/sPDu+ZB890xhGK6PoDrLenPa0eqki6yXroYcnUSLZnA4CY7
	 2hKspjiXfdcWtX4VEGhTVULURj3uIoNnhpfa1ANSqOtEwHs+3uR5DjkMseF49qS49J
	 M0GVkXKwl8YTEgzsoZqUztaiogSMrsrxF1wY2UyiRO5KZZnLY+NTHF3f2Krq5g5BRa
	 AjtIjeNxmabMA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3560D605F7;
	Wed, 23 Dec 2026 05:58:27 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id B2692352
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 05:58:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A4076400CE
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 05:58:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rzfEPS7esOIy for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 05:58:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 7229540201
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::62e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::62e; helo=mail-pl1-x62e.google.com;
 envelope-from=chakrabortyshubham66@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=ykcB9qd1
Received: from mail-pl1-x62e.google.com (mail-pl1-x62e.google.com
 [IPv6:2607:f8b0:4864:20::62e])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7229540201
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 05:58:24 +0000 (UTC)
Received: by mail-pl1-x62e.google.com with SMTP id
 d9443c01a7336-2f71743cfafso9632025ad.1
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 21:58:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798005503; x=1798610303; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ELmbLONsT6GTUwKYQcfZrTszuWk9HeDpaDgmqyCgfUA=;
 b=ykcB9qd1td4lB3+OJvisUN/jQ5Enc9UaywcwSZ4mldz8QikMXaCd6DVYpTzmm8LBQv
 Ax7SGoRBUwyKXp5NTZrK2wqqd9D7l2DLDB1DnlUmwzr5+hQQl73sppYQe3pgipGIy452
 2a6mxk/UTCkH4pHmC7O4QkqIUFqGPJ14GDeVPlqXIWyo5Jc2OCRsoloKL4ikk+bZsaRY
 488WaqAFvGNph/eQnzO65Yz0L+zjeqgFkhiA/bxw0+mlPq4jOj+dFaMoretuTWm46DHk
 zWKF7QH/HJzoRiHnKIf1LBp3Lqc9YS8HCc6rIwNfp9DSMAxJ23oRuGGLhipXhIUscv84
 a9FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798005503; x=1798610303;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ELmbLONsT6GTUwKYQcfZrTszuWk9HeDpaDgmqyCgfUA=;
 b=SDIDUBz9q2vM3daDaT3eAvaZR4NXuordqZHUh9xmT4f2r4OOL6Lw8L23nCn73r2RBO
 f2y7A//oFGfAtmo0YUROvaFpov8nXi4CVWOmF8ld3xTrjb7AB0b2kNrAi/p0mt7YkH7b
 ng2nvYG6Qv7aW//yAYzy9HH8oSJxVBIJTLO+T0EMFix51fxTxK7vxN/qyUFud+B0PGKv
 eEAiwmPWit7CZyVcxZ4QXzoRUqfsVwp9tvLJMF825FOI6yHd7QRjtQc547+PBzmP8ZDu
 i3e27RSpmyDxzvhRf9HJXqHFpNNk7tIk9eUybHHW1xKZAFnoybtp5llgsWItLG+KMAln
 Op3w==
X-Gm-Message-State: AB4q+uHRGK7fECexGCGRIYa/1gv4z5qDpYPvuYxxqZqNuWD/oYG2/vGr
 fowJVGjTvTzn0uRo35QwKCYxIJ8m+SwhZHi2h/AF38yPrpS+jlFexL/afO/SMw==
X-Gm-Gg: AZFdTZerofYQFXl73H/9ey/CfOqV3JU0vg2O1BsYpYdmTi3TbkCsWGtSzLllHO/WILC
 oEDBbm7/5LGFSQj9H3gZYB2H2+alb3kpfITdroYQzVUdeU890x70IAPFMZKVV7oQo6HmBv1mT1p
 arI/nu12wx+WDh6CoD9EHYKFmxYNeJkBvJzAiwdfdc69u1PmKLdrQh+5xWfXs4JquAdyl4x/Ehg
 6q15nN9RhKt0BA2fQWRZi2AhoJVCZtQEum1n/LpzVQpiHcpeox+AMB0ceYs7Jlw05QXbNVHsnr5
 xXMBLBm2DEf0OaHf3FpSVAaS425LYY/5NIaqgbIaY5dt0h+ZxyqGgv0Xf6EjevpvC+IwG/aaL1L
 RzctbvsUIh4y5xjtd0oln+eFHFLN76f0DcRqUj8qghNixzAlVa+CDv9CdoKYT6SVhMW55qqWM4K
 TcK+oC+ctzhCGJEgzA5CxA8SN0yYOSd2SZW5yZT62cyljJGCDEQsvos8aND7cRNI1lqK98I6BPW
 RVffk6YQ27rMrmC6viV0TFHUhurR+LMT/cdNOv+t2MGO4gPbUX04Nzk9O+URwCOKTvDk/fqxbYj
 gjqjtfMSwchGLcUqTN2i+2DS4ykf/atn1d6rlDNI/S1P6ywJULzFXXlUAuOtWARFqJQmzrctpQp
 8oH4nmQvw
X-Received: by 2002:a17:90b:35d1:b0:3bb:ca6b:1d74 with SMTP id
 98e67ed59e1d1-3bbca6b2668mr2834503a91.35.1798005503217; 
 Tue, 22 Dec 2026 21:58:23 -0800 (PST)
Received: from fedora.taildae27b.ts.net
 ([2409:40e4:1a:75ce:6823:84c8:16d0:5938])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b98db38120sm14137846a91.3.2026.12.22.21.58.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 21:58:22 -0800 (PST)
From: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Shubham Chakraborty <chakrabortyshubham66@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Wed, 23 Dec 2026 11:28:16 +0530
Message-ID: <20261223055818.606350-1-chakrabortyshubham66@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260223065911.11327-1-chakrabortyshubham66@gmail.com>
References: <20260223065911.11327-1-chakrabortyshubham66@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2] package/proot: new package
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
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Added PRoot 5.5.0, a user-space implementation of chroot,
mount --bind, and binfmt_misc that lets unprivileged users run
programs inside an arbitrary directory as the root filesystem.

Built only the proot binary (not care), so neither libarchive nor
uthash is needed. Passed WITHOUT_PYTHON=1 to prevent host swig and
python3-config from enabling the Python extension. Included two
minimal patches generated with git format-patch to fix builds on
uClibc-ng without backtrace support (execinfo.h) and musl
(get_current_dir_name()), both submitted upstream.

https://proot-me.github.io/

Tested using:
 utils/test-pkg -p proot
 (Result: 6 builds, 2 skipped, 0 build failed)

Signed-off-by: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
---
Changes v1 -> v2:
  - Updated version from 5.4.0 to 5.5.0 (which already includes
    <libgen.h> in src/cli/cli.c):
    https://github.com/proot-me/proot/blob/v5.5.0/CHANGELOG.rst
    https://github.com/proot-me/proot/compare/v5.4.0...v5.5.0
  - Propagated depends on !BR2_STATIC_LIBS # libtalloc and updated
    the toolchain comment in package/proot/Config.in.
  - Dropped libarchive, BR2_USE_WCHAR, and the extra uthash download
    because src/GNUmakefile only builds those for care (CARE_OBJECTS),
    not for proot.
  - Switched to PROOT_MAKE_OPTS with CROSS_COMPILE, PKG_CONFIG, and
    WITHOUT_PYTHON=1, and removed the unused -fPIC/-Wno-* flags and
    stale static-mode comment.
  - Replaced the four hand-written v1 patches with two minimal patches
    generated via git format-patch -N and submitted upstream:
    https://github.com/proot-me/proot/pull/456
    https://github.com/proot-me/proot/pull/457
  - Guarded execinfo.h on (!defined(__UCLIBC__) ||
    defined(__UCLIBC_HAS_BACKTRACE__)) so uClibc-ng builds with
    backtrace keep support.
  - Folded package/proot/ into my existing single DEVELOPERS entry in
    alphabetical order.
  - Fixed the commit subject to package/proot: new package, changed
    "# Locally computed" to "# Locally calculated" in proot.hash,
    and added utils/test-pkg results.
---
 DEVELOPERS                                    |  1 +
 package/Config.in                             |  1 +
 ...execinfo.h-on-uClibc-ng-without-back.patch | 52 +++++++++++++++++++
 ...ace-get_current_dir_name-with-getcwd.patch | 36 +++++++++++++
 package/proot/Config.in                       | 18 +++++++
 package/proot/proot.hash                      |  3 ++
 package/proot/proot.mk                        | 30 +++++++++++
 7 files changed, 141 insertions(+)
 create mode 100644 package/proot/0001-cli-cli.c-guard-execinfo.h-on-uClibc-ng-without-back.patch
 create mode 100644 package/proot/0002-path-temp.c-replace-get_current_dir_name-with-getcwd.patch
 create mode 100644 package/proot/Config.in
 create mode 100644 package/proot/proot.hash
 create mode 100644 package/proot/proot.mk

diff --git a/DEVELOPERS b/DEVELOPERS
index 8455abc38a..6455913c99 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -3147,6 +3147,7 @@ F:	package/htop/
 F:	package/hyperfine/
 F:	package/libenca/
 F:	package/lsof/
+F:	package/proot/
 F:	package/pv/
 F:	package/screenfetch/
 F:	package/unrar/
diff --git a/package/Config.in b/package/Config.in
index 2b3afb2d8f..313f8c4c38 100644
--- a/package/Config.in
+++ b/package/Config.in
@@ -2897,6 +2897,7 @@ menu "System tools"
 	source "package/powerpc-utils/Config.in"
 	source "package/procps-ng/Config.in"
 	source "package/procs/Config.in"
+	source "package/proot/Config.in"
 	source "package/psmisc/Config.in"
 	source "package/pwgen/Config.in"
 	source "package/qbee-agent/Config.in"
diff --git a/package/proot/0001-cli-cli.c-guard-execinfo.h-on-uClibc-ng-without-back.patch b/package/proot/0001-cli-cli.c-guard-execinfo.h-on-uClibc-ng-without-back.patch
new file mode 100644
index 0000000000..d1747c021a
--- /dev/null
+++ b/package/proot/0001-cli-cli.c-guard-execinfo.h-on-uClibc-ng-without-back.patch
@@ -0,0 +1,52 @@
+From 4de126efddb444d4e3a5844da283bcf0b178794c Mon Sep 17 00:00:00 2001
+From: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
+Date: Wed, 23 Dec 2026 11:02:51 +0530
+Subject: [PATCH] cli/cli.c: guard execinfo.h on uClibc-ng without backtrace
+
+uClibc-ng defines __GLIBC__ for compatibility even when
+UCLIBC_HAS_BACKTRACE is disabled and <execinfo.h> is not installed.
+On such toolchains (e.g. Buildroot bootlin-armv5-uclibc), compiling
+src/cli/cli.c fails with:
+
+  cli/cli.c:38:10: fatal error: execinfo.h: No such file or directory
+
+Checked for (!defined(__UCLIBC__) || defined(__UCLIBC_HAS_BACKTRACE__))
+in both guards and updated the comments above them, so glibc and
+uClibc-ng builds with backtrace keep instrumentation support while
+uClibc-ng builds without backtrace compile cleanly.
+
+Upstream: https://github.com/proot-me/proot/pull/456
+Signed-off-by: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
+---
+ src/cli/cli.c | 8 ++++----
+ 1 file changed, 4 insertions(+), 4 deletions(-)
+
+diff --git a/src/cli/cli.c b/src/cli/cli.c
+index f98a6ff..29e96a1 100644
+--- a/src/cli/cli.c
++++ b/src/cli/cli.c
+@@ -33,8 +33,8 @@
+ #include <errno.h>		/* errno(3), */
+ #include <limits.h>		/* INT_MAX, */
+ 
+-/* execinfo.h is GNU extension, disable it not using glibc */
+-#if defined(__GLIBC__)
++/* execinfo.h is a GNU extension; also absent on uClibc-ng without backtrace */
++#if defined(__GLIBC__) && (!defined(__UCLIBC__) || defined(__UCLIBC_HAS_BACKTRACE__))
+ #include <execinfo.h>		/* backtrace_symbols(3), */
+ #endif
+ 
+@@ -567,8 +567,8 @@ const char *expand_front_variable(TALLOC_CTX *context, const char *string)
+  * to enable this mechanism.  */
+ 
+ /* since we rely on GLIBC extensions, disable all of this code if
+- * __GLIBC__ is not defined */
+-#if defined(__GLIBC__)
++ * __GLIBC__ is not defined or uClibc-ng lacks backtrace support */
++#if defined(__GLIBC__) && (!defined(__UCLIBC__) || defined(__UCLIBC_HAS_BACKTRACE__))
+ static int indent_level = 0;
+ 
+ void __cyg_profile_func_enter(void *this_function,
+-- 
+2.56.1
+
diff --git a/package/proot/0002-path-temp.c-replace-get_current_dir_name-with-getcwd.patch b/package/proot/0002-path-temp.c-replace-get_current_dir_name-with-getcwd.patch
new file mode 100644
index 0000000000..e51c0da34a
--- /dev/null
+++ b/package/proot/0002-path-temp.c-replace-get_current_dir_name-with-getcwd.patch
@@ -0,0 +1,36 @@
+From 42aa0aac83017a7c186eda9fc2b9fcfe302244ff Mon Sep 17 00:00:00 2001
+From: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
+Date: Wed, 23 Dec 2026 11:03:11 +0530
+Subject: [PATCH] path/temp.c: replace get_current_dir_name() with getcwd(NULL,
+ 0)
+
+get_current_dir_name() is a GNU extension that is not available on
+musl libc. remove_temp_directory2() already checks cwd != NULL and
+frees it with free(cwd).
+
+Replaced get_current_dir_name() with getcwd(NULL, 0) in the
+non-Android branch so it builds on glibc, musl, and uClibc-ng on
+Linux (POSIX.1-2024).
+
+Upstream: https://github.com/proot-me/proot/pull/457
+Signed-off-by: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
+---
+ src/path/temp.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/src/path/temp.c b/src/path/temp.c
+index 4252db9..ab28cae 100644
+--- a/src/path/temp.c
++++ b/src/path/temp.c
+@@ -203,7 +203,7 @@ static int remove_temp_directory2(const char *path)
+     cwd = malloc(PATH_MAX);
+     getcwd(cwd, PATH_MAX);
+ #else
+-    cwd = get_current_dir_name();
++    cwd = getcwd(NULL, 0);
+ #endif
+ 
+     status = chmod(path, 0700);
+-- 
+2.56.1
+
diff --git a/package/proot/Config.in b/package/proot/Config.in
new file mode 100644
index 0000000000..11c20796b6
--- /dev/null
+++ b/package/proot/Config.in
@@ -0,0 +1,18 @@
+config BR2_PACKAGE_PROOT
+	bool "proot"
+	depends on BR2_USE_MMU # libtalloc
+	depends on !BR2_STATIC_LIBS # libtalloc
+	depends on BR2_aarch64 || BR2_arm || BR2_i386 || BR2_sh4 || BR2_x86_64
+	select BR2_PACKAGE_LIBTALLOC
+	help
+	  PRoot is a user-space implementation of chroot, mount --bind,
+	  and binfmt_misc. This means that users don't need any
+	  privileges or setup to do things like using an arbitrary
+	  directory as the new root filesystem.
+
+	  https://proot-me.github.io/
+
+comment "proot needs a toolchain w/ dynamic library"
+	depends on BR2_USE_MMU
+	depends on BR2_aarch64 || BR2_arm || BR2_i386 || BR2_sh4 || BR2_x86_64
+	depends on BR2_STATIC_LIBS
diff --git a/package/proot/proot.hash b/package/proot/proot.hash
new file mode 100644
index 0000000000..a4bbc93e23
--- /dev/null
+++ b/package/proot/proot.hash
@@ -0,0 +1,3 @@
+# Locally calculated
+sha256  287cfb27f58e100b0153006cb352268225bb9ad9d41d9b52ed56d01a22c13e6f  proot-5.5.0.tar.gz
+sha256  8177f97513213526df2cf6184d8ff986c675afb514d4e68a404010521b880643  COPYING
diff --git a/package/proot/proot.mk b/package/proot/proot.mk
new file mode 100644
index 0000000000..d8c8a5fbf4
--- /dev/null
+++ b/package/proot/proot.mk
@@ -0,0 +1,30 @@
+################################################################################
+#
+# proot
+#
+################################################################################
+
+PROOT_VERSION = 5.5.0
+PROOT_SITE = $(call github,proot-me,proot,v$(PROOT_VERSION))
+PROOT_LICENSE = GPL-2.0+
+PROOT_LICENSE_FILES = COPYING
+PROOT_DEPENDENCIES = host-pkgconf libtalloc
+
+PROOT_MAKE_OPTS = \
+	CROSS_COMPILE="$(TARGET_CROSS)" \
+	PKG_CONFIG="$(PKG_CONFIG_HOST_BINARY)" \
+	WITHOUT_PYTHON=1 \
+	V=1
+
+define PROOT_BUILD_CMDS
+	$(TARGET_MAKE_ENV) $(TARGET_CONFIGURE_OPTS) \
+		$(MAKE) -C $(@D)/src $(PROOT_MAKE_OPTS)
+endef
+
+define PROOT_INSTALL_TARGET_CMDS
+	$(TARGET_MAKE_ENV) $(TARGET_CONFIGURE_OPTS) \
+		$(MAKE) -C $(@D)/src $(PROOT_MAKE_OPTS) \
+		DESTDIR="$(TARGET_DIR)" PREFIX=/usr install
+endef
+
+$(eval $(generic-package))
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
