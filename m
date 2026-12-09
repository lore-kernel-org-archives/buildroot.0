Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BAD1606A31A
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 21:43:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=niz9yrQq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=b2RvcPz/
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id EDAA860B00;
	Wed,  9 Dec 2026 21:43:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GlwAE1UAb_au; Wed,  9 Dec 2026 21:43:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DBDFF60B6B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796852591;
	b=B2YzTtPMM2qRUHledrVr9dsbv/MgkHjcAo21V4152cW5K/rWnmV7C3t9xlOI/YK1hnf7
	 Z6oQiE3OZqKqpq4rAFAGCrNX4HYmKkMeILvpfNf0F+IAuf4RKfp452LiowRT22CbLGRSu
	 0Eap4c+HgZUcyNPCRJRpXhMbDoSkciW2/udQ27h+pHfDuM0lsiNG9oGALGWDokkuRSVot
	 X66nrd+JE1TUU26A5SJcWEzwHhfkKW7Ecq+kPuJKaF80N9DmBszjvZVuLv65PsQbQ0Lhl
	 sxhlNvwomfLzbcH9xuBu6wJ4C6bdrw/oNXmC+bwM7DS+40ORtn8rSvwsUlFU580OWvw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796852591;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=MSrJIG0XuVKtnfwZ5DN5TC2K1V1s+F8lqWlfIfHwvs0=;
	b=FvHdNt0RJxGbZqNZz+OyX2JEDeSoxLTMxRjGUCZwofdK9m7BD5BwpZknYOTCCoYbmvAY
	 Z49snz8+lIeVpJxiuaNOCwDmUvxjTFOz/FPAsLBBZiC4jPWzJsHffLUr18q1hNUXgwPun
	 FWV/sTft7Y8SrmSbXfLJV7b9kx05BDhgfK7H9/wlT+9FL2KxVHhT3md7yUee3wPYHxn5W
	 ChxjQatgF5vzBXI9JCFhuB9hnU1qodI2/L5cIPE2G37bsvTngtNts+EbRkmLnNvMsJCqD
	 UXcoAiWActwrNyM6/hZ5OKnaFuRxD+iY+0j4oTdEP/oJzc0iA6TgEOg4RiVbNm35NfA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796852591;
	bh=MSrJIG0XuVKtnfwZ5DN5TC2K1V1s+F8lqWlfIfHwvs0=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=niz9yrQqmzPs1bNEWMwrtnEv3ESKrW3IQ9R8k86tAkstwLsOqlbQeZj+2J97gfXc7
	 Z2f8wcfM5U9E5XYwMW2WE7tOYvL1N3sDrH1enyFc+S+Md7vulIeNwBbx5W3WaC5XOJ
	 ULY7iSMTZpG4YnuJFXTqQ1CPH94GesS4sum8v4AhTeuzbGu6HSAMWF+MbucjbnFX3F
	 4H1hWA/uypsImQKp0926JdZTvkPH0CJupyKyM0P1SelH8O1yhLPGaq314Nb8Svha4r
	 ow+QTwX9g82UF9i7tbSlj0u4IMRGPmLrVcUcfMvl4BiQVr7BXXYSNTpMdlYrfIB2sw
	 OzAmQr5Qxcrpw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DBDFF60B6B;
	Wed,  9 Dec 2026 21:43:10 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 0EDED426
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 21:43:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id F322B400F9
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 21:43:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bvpKHyo3ifDf for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 21:43:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org A58B9400EA
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=62.149.156.87
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.87;
 helo=smtpcmd0987.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=b2RvcPz/
Received: from smtpcmd0987.aruba.it (smtpcmd0987.aruba.it [62.149.156.87])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A58B9400EA
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 21:43:05 +0000 (UTC)
Received: from localhost.localdomain ([80.183.149.96])
 by Aruba SMTP with ESMTPSA
 id bPRHxaps72DgZbPRHx97Yy; Wed, 09 Dec 2026 22:43:03 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796852583; bh=uxwml6pCVxnI8urAyaTeX5Rv/JZEYzg/3bUqjQUH4SM=;
 h=From:To:Subject:Date:MIME-Version;
 b=b2RvcPz/LAaAI2r4D9iG6oqppiij78BK/9ZzPmuFEByVSC/sZm/opDiKVXaVbdobU
 qSFgJOmeNQ9Dmu64a1HhAvzGc70JiO3Nd/9e0kUb9JceLCl4MZpE2MnZ5tBWJ9EUTu
 Mhmu9k2StcM/A4FnM5uMFwb85/UQhLy3BSaXEpkgupvclXhZ1zZvBFO13L4sN1SbwU
 bNCIPM+8sQPV2jSawcsy7tIavP5CnYhvQ51JKCRFlA3fCWg/kGb///7jMgucKmPXKW
 CkCU0wfWAr8+UiMcW3+e7R9ylfdn/M7BHgf/ymD83F50G4sPeI3w5qVvIC0BZKeXws
 acjRIc7BantCw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Heiko Thiery <heiko.thiery@gmail.com>, Petr Kulhavy <brain@jikos.cz>
Date: Wed,  9 Dec 2026 22:43:02 +0100
Message-ID: <20261209214303.3306849-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfNSuyb8C8twRuuHyTeenu5bpBAa6ECf9OX7H1p9w63G4YI2/xsSkANUs5AqKN6vOCsIteb5iE/2gXTGscVKjgddgfghnN3IpWXYbaeWMsGMS1WvlFyh/
 6D7uJuvMVdHAzUzjFnAYrWOxLRXHroPvhlJmXRnrJWkAogLNERMr9YAScXVUoXgINCSr1Q/yZm7KjvT6tMK0n8aLp6u6rlJ68K79/vtlTcdLr6xeHbQjouQA
 +XUQTF0CFllCkaQH3s1W6Y9YF/9NmiXjvKKCWmEGm1Q66kEjwt/1Sc0x5tInV2e7U1b0QkOl+/+2LRGa9/v4+aEUYOtnrh6xBMdSKuxZU5k=
Subject: [Buildroot] [PATCH] package/linuxptp: fix static build with
 libgcrypt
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

linuxptp links its security backend with -lnettle, -lgnutls, -lgcrypt
or -lcrypto only, which is not enough for static linking. With
libgcrypt, the build fails with:

libgcrypt-1.12.3/src/gcrypt-int.h:344:(.text+0x4): undefined reference to `gpg_strerror'

Add a patch getting the library flags from pkg-config, and pass the
pkg-config wrapper to make.

The backend is chosen from the headers found in staging, so also add
the corresponding optional dependency to make the build reproducible.

4.4 is the latest release.

Fixes:
https://autobuild.buildroot.org/results/a2c/a2c257c015057b0c6877f8026d74647aeb2cc14a

Assisted-By: Claude Opus 5.5
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...-config-to-get-the-crypto-library-fl.patch | 52 +++++++++++++++++++
 package/linuxptp/linuxptp.mk                  | 12 +++++
 2 files changed, 64 insertions(+)
 create mode 100644 package/linuxptp/0001-makefile-use-pkg-config-to-get-the-crypto-library-fl.patch

diff --git a/package/linuxptp/0001-makefile-use-pkg-config-to-get-the-crypto-library-fl.patch b/package/linuxptp/0001-makefile-use-pkg-config-to-get-the-crypto-library-fl.patch
new file mode 100644
index 0000000000..f0e4edfd69
--- /dev/null
+++ b/package/linuxptp/0001-makefile-use-pkg-config-to-get-the-crypto-library-fl.patch
@@ -0,0 +1,52 @@
+From 2ef5b2235dc5ec3f74fa6223c192729b9ec37ae6 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Wed, 9 Dec 2026 21:31:06 +0100
+Subject: [PATCH] makefile: use pkg-config to get the crypto library flags
+
+The security backends are linked with -lnettle, -lgnutls, -lgcrypt or
+-lcrypto only. This is not enough for static linking, as the
+dependencies of these libraries must be linked too, e.g. with
+libgcrypt:
+
+libgcrypt-1.12.3/src/gcrypt-int.h:344:(.text+0x4): undefined reference to `gpg_strerror'
+
+Get the flags from pkg-config when it knows the library, and fall back
+to the previous flags otherwise.
+
+Upstream: submitted to linuxptp-devel@lists.nwtime.org on 2026-12-09
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ makefile | 13 +++++++++----
+ 1 file changed, 9 insertions(+), 4 deletions(-)
+
+diff --git a/makefile b/makefile
+index 3c2406b..cd04e1c 100644
+--- a/makefile
++++ b/makefile
+@@ -48,17 +48,22 @@ ifeq (,$(findstring -DUSE_OPENSSL, $(EXTRA_CFLAGS)))
+ incdefs := $(filter-out -DHAVE_OPENSSL, $(incdefs))
+ endif
+ 
++# Use pkg-config when available, so that the dependencies of the
++# library are also linked, which is required for static linking.
++PKG_CONFIG ?= pkg-config
++pkg_libs = $(shell $(PKG_CONFIG) --libs $(1) 2>/dev/null || echo $(2))
++
+ ifneq (,$(findstring -DHAVE_NETTLE, $(incdefs)))
+-LDLIBS += -lnettle
++LDLIBS += $(call pkg_libs,nettle,-lnettle)
+ SECURITY += sad_nettle.o
+ else ifneq (,$(findstring -DHAVE_GNUTLS, $(incdefs)))
+-LDLIBS += -lgnutls
++LDLIBS += $(call pkg_libs,gnutls,-lgnutls)
+ SECURITY += sad_gnutls.o
+ else ifneq (,$(findstring -DHAVE_GNUPG, $(incdefs)))
+-LDLIBS += -lgcrypt
++LDLIBS += $(call pkg_libs,libgcrypt,-lgcrypt)
+ SECURITY += sad_gnupg.o
+ else ifneq (,$(findstring -DHAVE_OPENSSL, $(incdefs)))
+-LDLIBS += -lcrypto
++LDLIBS += $(call pkg_libs,libcrypto,-lcrypto)
+ SECURITY += sad_openssl.o
+ endif
+ 
diff --git a/package/linuxptp/linuxptp.mk b/package/linuxptp/linuxptp.mk
index a537eac4cc..93c17351b4 100644
--- a/package/linuxptp/linuxptp.mk
+++ b/package/linuxptp/linuxptp.mk
@@ -10,9 +10,21 @@ LINUXPTP_SITE = https://downloads.nwtime.org/linuxptp
 LINUXPTP_LICENSE = GPL-2.0+
 LINUXPTP_LICENSE_FILES = COPYING
 LINUXPTP_CPE_ID_VALID = YES
+LINUXPTP_DEPENDENCIES = host-pkgconf
+
+# The security backend is chosen from the headers found in staging,
+# in this order of preference.
+ifeq ($(BR2_PACKAGE_NETTLE),y)
+LINUXPTP_DEPENDENCIES += nettle
+else ifeq ($(BR2_PACKAGE_GNUTLS),y)
+LINUXPTP_DEPENDENCIES += gnutls
+else ifeq ($(BR2_PACKAGE_LIBGCRYPT),y)
+LINUXPTP_DEPENDENCIES += libgcrypt
+endif
 
 LINUXPTP_MAKE_ENV = \
 	$(TARGET_MAKE_ENV) \
+	PKG_CONFIG="$(PKG_CONFIG_HOST_BINARY)" \
 	CROSS_COMPILE="$(TARGET_CROSS)" \
 	KBUILD_OUTPUT=$(STAGING_DIR)
 
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
