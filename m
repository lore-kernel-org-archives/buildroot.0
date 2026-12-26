Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23027606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 22:16:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=VWNYqBu+
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id F245C80AC2;
	Sat, 26 Dec 2026 22:16:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xtmMoaUZbF8D; Sat, 26 Dec 2026 22:16:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org E558080BEC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798323389;
	b=M7dfLProzZPXzBW7Z2ndBFHZ67q8M+SHnoPUiOd8qky3SFTHDKUHOLrnF8H0OzrkgaH2
	 jUTLSODWdXKhALn7uU280Tw0L8Kzx3jtmTAw0LEJy24F1ZWPZq3hEiiooW1hdJsUXgqbj
	 MLnaJEdHsArCIMGVbsLsnFlo+7Y0dutcuDNhFyZsnMWV/6IrNOIT15fs8puZeDvAZ7sHd
	 whOMrfsefKMItiFdL+eCu/jp7CJFecniU/WiaUV0pWlkChjhp+IFOpfmof4g/PYFdJb4k
	 J0QBg1/U+FGzspHXArownga5TDDbCQH0oM91VDnpXJHs6z/F2V5x8KYpzIK5rVvKToA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798323389;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=ykKu/a6R1j95V4IEA6864QUNyijk6chLoYrc9JDr0q4=;
	b=CsJlRa7c9RX3ioU97V4eSNY/0galQyDPT0aXRjCfdyVofR/t5dzoIz8rkzPbsGOdmdiT
	 smwmvXJxOkQOjJXwMGrHz1e5yi6uWk+2ulK91L3UCSJQB+b/TtgSQvAU4WCtaEUbhbIaQ
	 aNnnh7dX+Je/3vDtohoxSeCWqb8i3yCu9Y358ZN5SXfCMLhQPL5b02VfIw0DiIjfccrpa
	 4jOYzeUSrBaouPQlhDH98uBHdlXdG6QsEcJkXtWKfxye3/KQmfiNTsumKTBiHYwSk615N
	 2m1cEsIzqqa6J4RZ+6r34tQAjkIZC58yEUrndM1k2fWc69P1yjvPqinSKgsMNblO7Ew==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798323389;
	bh=ykKu/a6R1j95V4IEA6864QUNyijk6chLoYrc9JDr0q4=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=VWNYqBu+pPuZ97GF5VAS9I/md67H9vf3ADEsi30QOMis7adYDJ9hUI43AtoARMGez
	 0srCBWDOkB37QYzLKQlN0SwY4qcmZWpswPdhvRMjMIIInoXAT/zr0V7VRIutdchQca
	 LKTtiZLYBgpVOeXIkGQWN8yTmGfpp16HQWu8e4rgAsnsXXAsCnGoLw5v8/+MmwA9j4
	 jLyheBTwwe6ALSo6Bl9jDiHUYEJC9Zm9BiDDFJpKJNrtgIyOkpUMG1LcJ/FbufHmJI
	 UHYssobGNyMYXMQYVDlEamrg8d2fPDCIrA2jgV/W3qIdnwmaaGvfooAAp3c1SL13x2
	 cgxao2eypriZw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E558080BEC;
	Sat, 26 Dec 2026 22:16:28 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id BF96F75
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 22:16:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A4FF0405FB
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 22:16:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ylqOC-AifGt8 for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 22:16:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 58012405B6
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::629; helo=mail-ej1-x629.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Received: from mail-ej1-x629.google.com (mail-ej1-x629.google.com
 [IPv6:2a00:1450:4864:20::629])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 58012405B6
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 22:16:25 +0000 (UTC)
Received: by mail-ej1-x629.google.com with SMTP id
 a640c23a62f3a-c59da68672dso661585066b.3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:16:25 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798323383; x=1798928183;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=LBB5uPuGKNb4tptdJCBD4e8gGOc6Ey/4Gok3EmZ0oro=;
 b=nXYML6nKB00chvH5mB2+XzzIw8f5u7Fz/H8N8Db+rDjQwSsgcQSNaby6i28CHgznLO
 53z4J32sfVCqM1sdOuhl4Rx1At+fOGx676huXy9BGbIMdLM+DyBzp95MqjqvHJv5LEeC
 jwUzDIitvFPXa/vVbhZc0/zs+PAcKfdR5AdjmVfOMZfnq6JH5or0wlSmme08M10xr4pm
 kUERCurng1KLt/MSSrxVMH6RkIlzj5dMeg41szHEFJJImHOlsXjgmZ+Dasc6+gLCL+4o
 5UUL9bT584A8GhU4f3TLD0qNd/sC7iNZ1PV6pqaEfo2kJvDV9mpmcbC/aGz1Jnl0LrWE
 F9wA==
X-Gm-Message-State: AB4q+uHgWwTaKJgA9yotpvp7wGQDICNPv37fvzwQK8h5nYAV/+Uzo74z
 vgd8WG9TUkeYyp1OqRC2r3/r7+aV2e1bYggavI3KgAIbzcqLf/73PE1JcjuAoA==
X-Gm-Gg: AZFdTZcghuUVaQlntVgx+cBE3NKLzcnD/1022+Re1XE2cFyXRffzMCCnRTjoo2KhtSz
 jqaFHnOJB4DAwNAcCkelMX1Ruv+MU48bK0MsygHBdtPCDwIP6c5lG2DbVxibNzAIsIJdBqSa0EV
 m1vMn3cT0LnjRqsKg848XicPv61sNVzg5yu4kj9NHs1X53JVYBYA9H+QoVC4AHEiXeT/ePnlLH4
 0NxUF5K/FlnZ0P6tSastv8iejMigS1g6NfyExliTJa4pK3NxBsoEzummjvdz8t/2goMySDlgQDy
 ictWNmUoTm7MVnJuctIaVQDgA9mA05JvaudheEXqrV/zG/VBFEEETxjVxq4a7P+Tv2rnAgAIYlY
 VQ4qBcPzLgQj8bLK2y6MiPN+BHJiwnROAuIr21oD1BcDpTAX25i7dDBOJjTQ2s+9KpqFcjHQwv5
 JLVZ5CNXLEqGMG766MkLiZSO8Rkcx4nkWhxRTRhkWbSbUz8XIN3Huc7ZbdY85RtIYmlYLq4xplC
 2ZJUB7r10nUtpq3ug4TbM7b6awVeVcPy0r4v56s2mRXbAJskony4O3+0ncEn/T4mkcTztOrYA0I
 Va6ttHEThfq6AekN8/e0YtyrLf1ivQPdSMxO4a0XczSJsU1iNkGXJw3/q0ocrsPxxr4xD1b45rT
 ayMVHRkk26e/6NaTXs9W89148Ujegog==
X-Received: by 2002:a17:907:1611:b0:c59:90be:189d with SMTP id
 a640c23a62f3a-c59ea80eeb1mr950501966b.27.1798323382995; 
 Sat, 26 Dec 2026 14:16:22 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a65ddd0sm624537866b.71.2026.12.26.14.16.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 14:16:22 -0800 (PST)
To: buildroot@buildroot.org
Date: Sat, 26 Dec 2026 23:16:21 +0100
Message-Id: <20261226221621.3957861-2-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261226221621.3957861-1-yegorslists@googlemail.com>
References: <20261226221621.3957861-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 2/2] package/openntpd: bump to version 7.9p1
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Yegor Yefremov via buildroot <buildroot@buildroot.org>
Reply-To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Release notes:
https://ftp.openbsd.org/pub/OpenBSD/OpenNTPD/ChangeLog

- Drop the __progname check backport, included in this release.
- Pass --disable-hardening, as Buildroot handles these flags itself.
- Pass --localstatedir=/var/db and --runstatedir=/var/run to keep the
  drift file and control socket at their previous locations.
- Add a patch, submitted upstream, fixing the libtls detection with
  static libraries, otherwise HTTPS constraints are silently disabled.
- COPYING: authors were added, the license is unchanged.

Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
Changes v1 -> v2:
- split out the LTS build fix into 1/2 and drop it here, as it's
  included in 7.9p1 (suggested by Thomas Petazzoni)
- shorten the commit message, add Giulio's Tested-by

 ...btls-detection-with-static-libraries.patch | 38 +++++++++++++++++++
 ...x-incompatible-check-for-libc-compat.patch | 29 --------------
 package/openntpd/openntpd.hash                |  4 +-
 package/openntpd/openntpd.mk                  | 13 ++++++-
 4 files changed, 51 insertions(+), 33 deletions(-)
 create mode 100644 package/openntpd/0001-configure-fix-libtls-detection-with-static-libraries.patch
 delete mode 100644 package/openntpd/0001-fix-incompatible-check-for-libc-compat.patch

diff --git a/package/openntpd/0001-configure-fix-libtls-detection-with-static-libraries.patch b/package/openntpd/0001-configure-fix-libtls-detection-with-static-libraries.patch
new file mode 100644
index 0000000000..0c171e371b
--- /dev/null
+++ b/package/openntpd/0001-configure-fix-libtls-detection-with-static-libraries.patch
@@ -0,0 +1,38 @@
+From 18308d6b893d4d845ab65108aa19fd67a8793f63 Mon Sep 17 00:00:00 2001
+From: Yegor Yefremov <yegorslists@googlemail.com>
+Date: Tue, 17 Nov 2026 09:24:31 +0100
+Subject: [PATCH] configure: fix libtls detection with static libraries
+
+Commit 0d0290c ("we shouldn't need -lssl/crypto explicitly defined
+here") only links the libtls check against -ltls. This works with a
+shared libtls, but a static libtls also needs -lssl and -lcrypto, so
+the check fails and HTTPS constraints are silently disabled:
+
+  tls_config.c:(.text+0xa94): undefined reference to `SSLv23_method'
+
+If linking with -ltls alone fails, retry with -ltls -lssl -lcrypto.
+
+Assisted-by: Claude:claude-opus-5-5
+Upstream: https://github.com/openntpd-portable/openntpd-portable/pull/93
+Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
+---
+ configure.ac | 6 ++++++
+ 1 file changed, 6 insertions(+)
+
+diff --git a/configure.ac b/configure.ac
+index 2f38e74..115f784 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -68,6 +68,12 @@ AM_CONDITIONAL([HAVE_CLOCK_GETTIME], [test "x$ac_cv_func_clock_gettime" = xyes])
+ saved_LIBS="$LIBS"
+ LIBS="$LIBS -ltls"
+ AC_CHECK_FUNCS([tls_config_set_ca_mem])
++if test "x$ac_cv_func_tls_config_set_ca_mem" = xno; then
++	# a static libtls needs its dependencies to be listed explicitly
++	AS_UNSET([ac_cv_func_tls_config_set_ca_mem])
++	LIBS="$saved_LIBS -ltls -lssl -lcrypto"
++	AC_CHECK_FUNCS([tls_config_set_ca_mem])
++fi
+ if test "x$ac_cv_func_tls_config_set_ca_mem" = xno; then
+ 	LIBS="$saved_LIBS"
+ fi
diff --git a/package/openntpd/0001-fix-incompatible-check-for-libc-compat.patch b/package/openntpd/0001-fix-incompatible-check-for-libc-compat.patch
deleted file mode 100644
index 2a0bce7bec..0000000000
--- a/package/openntpd/0001-fix-incompatible-check-for-libc-compat.patch
+++ /dev/null
@@ -1,29 +0,0 @@
-From 8e4fdc1c2794e861cd026864607fa6b04c5237cb Mon Sep 17 00:00:00 2001
-From: Eli Schwartz <eschwartz93@gmail.com>
-Date: Tue, 21 May 2024 16:10:45 -0400
-Subject: [PATCH] fix incompatible check for libc compat
-
-It relied on implicit function declarations, which are banned starting
-in c99. Result: the check always failed.
-
-See: https://wiki.gentoo.org/wiki/Modern_C_porting#How_do_I_reproduce_these_bugs.3F
-Bug: https://bugs.gentoo.org/900296
-
-Upstream: https://github.com/openntpd-portable/openntpd-portable/commit/8e4fdc1c2794e861cd026864607fa6b04c5237cb
-Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
----
- m4/check-libc-compat.m4 | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/m4/check-libc-compat.m4 b/m4/check-libc-compat.m4
-index a806cbe..3bb859a 100644
---- a/m4/check-libc-compat.m4
-+++ b/m4/check-libc-compat.m4
-@@ -1,6 +1,6 @@
- AC_DEFUN([CHECK_PROGNAME], [
- AC_CACHE_CHECK([if libc defines __progname], ac_cv_libc_defines___progname, [
--       AC_LINK_IFELSE([AC_LANG_PROGRAM([[]],
-+       AC_LINK_IFELSE([AC_LANG_PROGRAM([[#include <stdio.h>]],
-                 [[ extern char *__progname; printf("%s", __progname); ]])],
-         [ ac_cv_libc_defines___progname="yes" ],
-         [ ac_cv_libc_defines___progname="no"
diff --git a/package/openntpd/openntpd.hash b/package/openntpd/openntpd.hash
index 2ef8a619eb..73e52b4f8b 100644
--- a/package/openntpd/openntpd.hash
+++ b/package/openntpd/openntpd.hash
@@ -1,5 +1,5 @@
 # from http://ftp.openbsd.org/pub/OpenBSD/OpenNTPD/SHA256
-sha256  8582db838a399153d4a17f2a76518b638cc3020f58028575bf54127518f55a46  openntpd-6.8p1.tar.gz
+sha256  091eeb3f4e358e28c3ab2ea58f93d7a0b5758a20d7c8a0418e162e9b2c27addc  openntpd-7.9p1.tar.gz
 
 # Locally computed
-sha256  6c1822ee950652c12bb3773849db18794f62c63452a70d018edf23e8cba71839  COPYING
+sha256  4117c5052e0b60267b7371281b8fb553eb25de0e92fa25118145cde4a3ce1cfe  COPYING
diff --git a/package/openntpd/openntpd.mk b/package/openntpd/openntpd.mk
index f9409cd90c..ce5a71806e 100644
--- a/package/openntpd/openntpd.mk
+++ b/package/openntpd/openntpd.mk
@@ -4,15 +4,24 @@
 #
 ################################################################################
 
-OPENNTPD_VERSION = 6.8p1
+OPENNTPD_VERSION = 7.9p1
 OPENNTPD_SITE = http://ftp.openbsd.org/pub/OpenBSD/OpenNTPD
 OPENNTPD_LICENSE = MIT-like, BSD-2-Clause, BSD-3-Clause
 OPENNTPD_LICENSE_FILES = COPYING
 OPENNTPD_CPE_ID_VENDOR = openntpd
 OPENNTPD_DEPENDENCIES = host-bison
-# Need to autoreconf for our libtool patch to apply properly
+# 0001 patches configure.ac, and we need to autoreconf for our
+# libtool patch to apply properly
 OPENNTPD_AUTORECONF = YES
 
+# Buildroot handles the hardening flags (SSP, RELRO, FORTIFY_SOURCE).
+# Keep the drift file in /var/db and the control socket in /var/run,
+# as with previous versions.
+OPENNTPD_CONF_OPTS = \
+	--disable-hardening \
+	--localstatedir=/var/db \
+	--runstatedir=/var/run
+
 # Openntpd searches for tls_config_set_ca_mem which is only available
 # in LibreSSL
 ifeq ($(BR2_PACKAGE_LIBRESSL),y)
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
