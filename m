Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B19C606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 04:54:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=BKdr/yzP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sozbm3cD
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 694F080D1A;
	Wed, 23 Dec 2026 04:54:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 65SOvJSbia9r; Wed, 23 Dec 2026 04:54:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 666CD80D16
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798001660;
	b=k7FaTEEeMQXepuBsi0O71o4jNYXKB0T9BCFBgTG90qrHJu0a7ZbX4KhyQYDzZKhne4WF
	 /eQ2OXn3DPIW6WI4rQMkiqnUcEn9bnYBemiqBKo3C/02m+IULtR0Xxhryy5dm67ncZ1+m
	 RZWmNJmnSghcZID7GKrGyuU5+nuXR0lb7PP/pv8HqcMXpBDx2fh5twVAuxJAx2tpaQVDO
	 n5OXtM9KcaDv2k9jThTJ9anWcnkvl4zr3n+WCJ69J2mwNMg+AYik0xitUkXA3nSEI8JX1
	 JVvgkrgsPAeJVkK0bU+HleS0el1gq9cMKvQ/zKtfLiSRAOwNlTJECYxnqaquiB2u3iA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798001660;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=o4IMq6GNYoCxHfOIfjU3WHZOGjr/dsykiB/6cN5h0Vw=;
	b=cs4N9X0aT5aTZut9F62QUzjpCb/xUIkeVHdh3ScuusoHG9Ogrgb1wAWN+U4lYLpV3SeM
	 dH1I7IGG2sQAh7Jim90ivFxYLk6VeC+f9BUofIDWfiMIFkz3czg/0amsypLEoHbIP7Jmf
	 EiNBYRkDIS9QtLbB6kWapxRMIL7f4xlEYOUQ9mHJ+BFK9cnb6Dnh0y9K1s4cy24oEJxTu
	 qP7m3IFXR6oA5YvR/DN3LCNOwdlLSslm+ENdHfvOZSqv3slxlguTltY92ZyhS28925DHx
	 JPX682PMfw+NlNc+Z0qDzY1/6YHVSTnWkk9rwvX9OMKZ9N2WC9fHEEoVzm4XIY2Bj1g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798001660;
	bh=o4IMq6GNYoCxHfOIfjU3WHZOGjr/dsykiB/6cN5h0Vw=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BKdr/yzPMrtKfLIlmbGU+n5Jz/SYYEcKfacqlomIPL9iwaMoONo4OyJ9NI/s80QsG
	 W1RdsH+04hu3QHxMCfSyNT4PGM4m7hRUD7cvzPECUxOj+TIggEyd8vR9otlcJvOCFS
	 MVY/U4sbfUn8QdMsuM8XdoTJhAZxVzv4kAi9OICdlUvmdg8staUbIug76vbmJtSk32
	 zs1lYVrO4kW1tvwk0df7BAScqWaGODNggBSUuH7zRWcsTY2GwAMz5awxK5z/zuNVeg
	 r5Mg0DH9HfA9IWLdnV4x9VIY2fc0+geJJf9GAOkUXjPV8dVKO4IjJB3fcVXGPJ7YwD
	 EyDFXJ4Tau2lw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 666CD80D16;
	Wed, 23 Dec 2026 04:54:20 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 12EDA352
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 04:54:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E1B7D606A8
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 04:54:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vtLk14fp_bD6 for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 04:54:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E61E06063E
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::52f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::52f; helo=mail-pg1-x52f.google.com;
 envelope-from=chakrabortyshubham66@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=sozbm3cD
Received: from mail-pg1-x52f.google.com (mail-pg1-x52f.google.com
 [IPv6:2607:f8b0:4864:20::52f])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E61E06063E
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 04:54:17 +0000 (UTC)
Received: by mail-pg1-x52f.google.com with SMTP id
 41be03b00d2f7-ce3cb325425so717001a12.1
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 20:54:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798001657; x=1798606457; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NVHtyQqEfAkR+r13hthrdkhvARHKihVaL/0Rb5bqCzg=;
 b=sozbm3cDZ+8WKNAQAn1p+FzZHU0jLOkbq1zWE8QNpcnobuqE4HuJuLqewffr8i1jBa
 z0M7vkALE3iBTeYCGKFJeRLkHo+IhJbOBDm5jmr0leUqDkCXffxFTRYAIZOBgnH3UGqo
 qckrbJbQQYnXF6W24FtUyOSqQhEvem8Vkl37mzrxEfXmYtTyQ3EvdVTQfz4/rOSMHBVQ
 OersmVkMroOcipga5ed7lT6uEpJuw2EsQZM3UVA9fWzxl+HAcSB7G5Vqwjlhno1kquZW
 9EcuBzZ6uDzJZXAf1vqdmOULHrXf/+NkqpmlGAjITvM9EscKhElWbu8cqcnV27bK+Z1S
 Dtlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798001657; x=1798606457;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=NVHtyQqEfAkR+r13hthrdkhvARHKihVaL/0Rb5bqCzg=;
 b=MeBepgDmH+DkqAGpVrSC0Y5Toh8DxetakPV74uXu5KV+XjQOYgvTZE7supO18jFu8I
 5lqACCbGYm5AI/4wg4jKhvvO443vRD8YyuQFIA7R982OYGiCaCMbiykcjr81J2DtXfg0
 wuJ8bdEFD+PpCrJYj8vSd0VYALMnn2Uq2Flevz3Lm+duPOkkAz5NpRukdWoiUlTaAJKK
 fQDxWn6x+91H1gwz/Rl2miTP2P7Y1vLC2s9br7wwHfghTbHMoUmUHFHHntwJVdG30LGj
 zIzxOBvSDrcisTLzCaV3Dfqz6SfxL9D1t2v9uV7CJlAizbkmMYZlPq3QRInSe2xuYRJ0
 7JQg==
X-Gm-Message-State: AB4q+uG8+x/t+N5kXY+Xp26+QfCb247Mq0Si5kM+q1C0DY78AwJo8fdI
 ioCneSfgG+V64NFwlJAP7XBi1wwuOysKV8YsPf/1/XfxMilwQNRkFCeoa12rjw==
X-Gm-Gg: AZFdTZfmitK0+QlPSvjI+ODX9wVXJIbPc1QQl36xriYU0y+SYHzxiNc30WAXnaRoxLU
 qcZt+CqUYZvfcvck21MpGS5Xb7x/9ElSCwrvt+grnEa7gp0GplnMkcykIWWdrA7YjLhXElVfiYd
 QoBPj5y/2Ay871PGHQPVPSq/O/TijXm8FZPLeUJv6OWUcAGczoqF9W2svUmTJNyFNYRPKmVy5DJ
 K2o2ViyFsYcngi9AhMKaj2leIUq39z4v4TDgbAaFhlS6/38WPf4EWTCBFp9H2sL+UpGv9VfkNP9
 CR5DjvcqgSfvgYeG6iOn347aJaSUT/CpJKv+YGpEYYW47dSHrQ8w2H2ukQbiPXIJj5XGZyK0KYf
 Sv1GYGKr/UfI+Y2O6Fz6PEPtvMMn7f4EKXjeiKkZOHj8LKvqX5tUXF8Z8RJ+j23EzRsACbnULo1
 2oJBQpM+32oAWEpQd4ZvBBxJ7gOOem/yQrY5kxL/9SAQbnpYBTo9fQ4vX5tQIc1PuKRzYvh1L52
 tH/MEZ2IdTteu2eod7rFYqEvj6z3oADsY7wB7+h2fV46EE0D+7GvE34EBOD4zuyPvUdKwBRQNoC
 UyEqoq9JAjhom9PVB2Hx9erbIzjbEOpRaGcxkDdWPaMKaApOdgogGr/MslRL5YEGx5DVFW/uTjZ
 26FmY/b2X
X-Received: by 2002:a05:6a20:7f81:b0:41d:ec38:6c57 with SMTP id
 adf61e73a8af0-430ddd08239mr4171565637.40.1798001656477; 
 Tue, 22 Dec 2026 20:54:16 -0800 (PST)
Received: from fedora.taildae27b.ts.net
 ([2409:40e4:1a:75ce:6823:84c8:16d0:5938])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce44d36f221sm2050426a12.15.2026.12.22.20.54.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 20:54:16 -0800 (PST)
From: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Shubham Chakraborty <chakrabortyshubham66@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Wed, 23 Dec 2026 10:24:10 +0530
Message-ID: <20261223045411.132432-1-chakrabortyshubham66@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260219165039.546136-1-chakrabortyshubham66@gmail.com>
References: <20260219165039.546136-1-chakrabortyshubham66@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v3] package/obstack-standalone: new package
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

Added obstack-standalone 1.2.3 (void-linux/musl-obstack), which
provides the GNU obstack memory allocation interface for C libraries
that do not have it (such as musl and uClibc-ng). glibc already
provides obstack natively.

obstack.c and obstack.h carry GNU C Library LGPL-2.1+ headers, while
the top-level COPYING file specifies GPL-2.0+ (obstack_printf.c has
no license header of its own). Included COPYING, obstack.c, and
obstack.h in OBSTACK_STANDALONE_LICENSE_FILES and their hashes in
obstack-standalone.hash.

https://github.com/void-linux/musl-obstack

Tested using:
 utils/test-pkg -p obstack-standalone
 (Result: 6 builds, 2 skipped, 0 build failed)

Signed-off-by: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
---
Changes v2 -> v3:
  - Updated version from 1.2.2 to 1.2.3 (adds obstack_free alias to
    _obstack_free):
    https://github.com/void-linux/musl-obstack/releases/tag/v1.2.3
    https://github.com/void-linux/musl-obstack/compare/v1.2.2...v1.2.3
  - Moved the package/obstack-standalone/ entry into my existing
    DEVELOPERS block in alphabetical order instead of adding a
    duplicate entry.
  - Moved source "package/obstack-standalone/Config.in" between
    neon-2-sse and openblas in package/Config.in.
  - Corrected OBSTACK_STANDALONE_LICENSE to LGPL-2.1+ (obstack.c,
    obstack.h), GPL-2.0+ (COPYING) and added obstack.c and obstack.h
    to OBSTACK_STANDALONE_LICENSE_FILES and obstack-standalone.hash.
  - Changed the .hash comment to "# Locally calculated" and added
    utils/test-pkg results.
---
 DEVELOPERS                                    |  1 +
 package/Config.in                             |  1 +
 package/obstack-standalone/Config.in          |  9 +++++++++
 .../obstack-standalone.hash                   |  5 +++++
 .../obstack-standalone/obstack-standalone.mk  | 19 +++++++++++++++++++
 5 files changed, 35 insertions(+)
 create mode 100644 package/obstack-standalone/Config.in
 create mode 100644 package/obstack-standalone/obstack-standalone.hash
 create mode 100644 package/obstack-standalone/obstack-standalone.mk

diff --git a/DEVELOPERS b/DEVELOPERS
index 8455abc38a..2e78757995 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -3147,6 +3147,7 @@ F:	package/htop/
 F:	package/hyperfine/
 F:	package/libenca/
 F:	package/lsof/
+F:	package/obstack-standalone/
 F:	package/pv/
 F:	package/screenfetch/
 F:	package/unrar/
diff --git a/package/Config.in b/package/Config.in
index 2b3afb2d8f..a7c77e02b7 100644
--- a/package/Config.in
+++ b/package/Config.in
@@ -2300,6 +2300,7 @@ endif
 	source "package/musl-compat-headers/Config.in"
 	source "package/musl-fts/Config.in"
 	source "package/neon-2-sse/Config.in"
+	source "package/obstack-standalone/Config.in"
 	source "package/openblas/Config.in"
 	source "package/orc/Config.in"
 	source "package/p11-kit/Config.in"
diff --git a/package/obstack-standalone/Config.in b/package/obstack-standalone/Config.in
new file mode 100644
index 0000000000..b123e85a47
--- /dev/null
+++ b/package/obstack-standalone/Config.in
@@ -0,0 +1,9 @@
+config BR2_PACKAGE_OBSTACK_STANDALONE
+	bool "obstack-standalone"
+	depends on !BR2_TOOLCHAIN_USES_GLIBC
+	help
+	  A standalone library implementing the GNU obstack interface,
+	  intended for use with C libraries that do not provide it;
+	  glibc already provides obstack natively.
+
+	  https://github.com/void-linux/musl-obstack
diff --git a/package/obstack-standalone/obstack-standalone.hash b/package/obstack-standalone/obstack-standalone.hash
new file mode 100644
index 0000000000..6e061efcb7
--- /dev/null
+++ b/package/obstack-standalone/obstack-standalone.hash
@@ -0,0 +1,5 @@
+# Locally calculated
+sha256  9ffb3479b15df0170eba4480e51723c3961dbe0b461ec289744622db03a69395  obstack-standalone-1.2.3.tar.gz
+sha256  3b53c355562d068ee10e0eced026160e3c6e2042f01d973797c50add01b61fed  COPYING
+sha256  6aedb86e84568f34d7445eb0a2d5cad2555eacb045e2573cc5165e6cd872acea  obstack.c
+sha256  5d48542f3be8ff0933a7d1f3c5b6ecf1b0ac9025d10138a8d8a1ba55d750660d  obstack.h
diff --git a/package/obstack-standalone/obstack-standalone.mk b/package/obstack-standalone/obstack-standalone.mk
new file mode 100644
index 0000000000..c68753cc3a
--- /dev/null
+++ b/package/obstack-standalone/obstack-standalone.mk
@@ -0,0 +1,19 @@
+################################################################################
+#
+# obstack-standalone
+#
+################################################################################
+
+OBSTACK_STANDALONE_VERSION = 1.2.3
+OBSTACK_STANDALONE_SITE = $(call github,void-linux,musl-obstack,v$(OBSTACK_STANDALONE_VERSION))
+# obstack.c and obstack.h carry GNU C Library LGPL-2.1+ headers, while
+# the top-level COPYING file specifies GPL-2.0+. obstack_printf.c has
+# no license header of its own.
+OBSTACK_STANDALONE_LICENSE = LGPL-2.1+ (obstack.c, obstack.h), GPL-2.0+ (COPYING)
+OBSTACK_STANDALONE_LICENSE_FILES = COPYING obstack.c obstack.h
+OBSTACK_STANDALONE_INSTALL_STAGING = YES
+OBSTACK_STANDALONE_AUTORECONF = YES
+# pkg-config needed for autoreconf (PKG_INSTALLDIR)
+OBSTACK_STANDALONE_DEPENDENCIES = host-pkgconf
+
+$(eval $(autotools-package))
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
