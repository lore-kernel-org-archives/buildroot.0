Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03530606A31C
	for <buildroot@archiver.kernel.org>; Sat, 28 Nov 2026 14:49:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=dcp/YFto;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=EG/IXwvG
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CA58640433;
	Sat, 28 Nov 2026 14:49:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RW6KDJnUihLa; Sat, 28 Nov 2026 14:49:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AA36B404EE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795877385;
	b=TtX0olDQFEkGvXiW7cYlgc8BFp0P3dm8eR8XksyxImnQeGMARQY3ROqELI3tvT/pxiSI
	 eeCXlCzyU1mv4GLgV5NkTElab/yL+FPd2lgyuWT/we5dYlxVpc5Na9cT8Nz+vjIvc+5HM
	 s5Kw3DUH+lPBd1+INXGANh9kJLBP9yG9Hr6MDrlgZ7DMwWLL8uocmg+0kOz0fOjGo+/0y
	 STOYCS6ekwmlAQSDzwkenB/pJa1lvga+z7R6SikMRnFNaC+oELVMYRVPlgs0oPGI2VN6Z
	 h2TOxsItJg+7XXGryvcsefRSKVyTqVUXXfjEtOstVs+e5FZeghEa77Q9T/dKgvJNJDA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795877385;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Cc:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=40PmhuJhCwJyrYxStXPSGouK0Lz3xziliqVbvwsRBsY=;
	b=aWCaTWp1T9jMNNvnNleA/QNdkiNOtdMuQHZdH+SKMHMCRpQPmI+vrNhUTLPxlO6AzkBs
	 71iN4Y3Ky3vkeAQLLDljZvQIxrADoPyM7ICTx/4vy0HzfVaGqiU0DYXGp8wxZEfJST+tC
	 zC4Vooqr370iYD7WiuIVl7VQp6eQhUgGVohL1OuLysyfcnL3Y60IMGH6DcsLnQr7ygVFh
	 qfSlqWjRObofAhyHrVGbceowC/X8eOtV4I98N6/R+HNzSuD+p9HpU3oE2LYi6Qph9psSi
	 M+DoErsSfapl8efTIIOV749cD5j1zEw3XXND+QDRb8AUrgko22se8JdSvFk9FW1aFsw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1795877385;
	bh=40PmhuJhCwJyrYxStXPSGouK0Lz3xziliqVbvwsRBsY=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=dcp/YFtor+NAgFFMpqdHocZ7+uHHmuxTr7oWC3LlqSaEHTqSOaKN42QMxPzLqL5qk
	 SNNB+DWng3IFTiAkA4JyKwl2bFX5OxBN2aMO2lxEvGmGCjAkl7VihsG9RYE/672CQ+
	 tc6Bw+3QG7GDHjxE3iNrrsUVt++eiyhqEKCAsbnW9Iu0rqOFBWz476epOMgL+qbXNq
	 O7tLBBuQkD79T83TNjKQYIWoc8NUAA8Xjxs9aYb7AYuuBVkCR9fZg0EviPJeEE2qXr
	 i5fBDTa5qgxvA4TFSbGUlbDAgcKXrz2JYpeAsKI4fyRdC1t+ZDLLqfgr98R6KIWzAj
	 OOwMSn5p/bitA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AA36B404EE;
	Sat, 28 Nov 2026 14:49:45 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 3E68526D
 for <buildroot@buildroot.org>; Sat, 28 Nov 2026 14:49:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 305F4400A7
 for <buildroot@buildroot.org>; Sat, 28 Nov 2026 14:49:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id i_g_5DALn9FI for <buildroot@buildroot.org>;
 Sat, 28 Nov 2026 14:49:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 1C2644005D
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kuhls.net header.i=@kuhls.net
 header.a=rsa-sha256 header.s=kas202611250045 header.b=EG/IXwvG
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1C2644005D
 for <buildroot@buildroot.org>; Sat, 28 Nov 2026 14:49:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1795877381;
 bh=onkfNrYnAtsrP2tTwSLSIctfjaJwFVVcOCKLF/H4oWc=;
 h=From:To:Cc:Subject:Date:From;
 b=EG/IXwvGO1jtvEcpM7UP6L1MO0T+K+ZI/WTMLjiYriRou1TZvOgLiap+WI5v44Zxa
 XMAhXE40fo8a7oInftokuZa1Db3E3xczkyEl0bFYJ2suy5s5VKnK8pJVplUOartmLP
 jtWpzdirFV27SjULEAArRl31oLHV3uvj9rxNGV5+Iq85uPWoVhHej271bsqzDnf/YX
 fsmuVNcKTl4wiG1g/tlcQOGXILdArKMONlv21ndIG5a4jAUStTtgkM33xfOzU2EM6n
 GsDJfa7KjlznZ0MousQS89sX9yLItb3R2VBB8rsMdp346ndPCxsqbecuF7UOUuztSm
 ljoFu9xAmSr8Q==
X-KAS-Sym: v3:f51bdf72230551df:IVRVEGNjUsOXRFauXlN5x7HTTDuu/xCUMzXaOG4iIKEAp
 0Tre4w9njR26K82LkyAFqu2qcImR4xA1EzNjFI/rrB1y3oOfxVogkyYIJq91QaI7Z5exg/VQQy9
 L2QB0Zgq+nQLbUIqt551ir2aJHA4iVZlxgt33GNA5zvCkDcy3tS/BQiCsjEXmglyaweuy8d5PXf
 pcpyzAuIsW7rSvTzTepSf+a//1MgSVHNXqttlpUI29vJXDsX2pfoL0T+IEUyoyXV+z5cng45COR
 JKi5keBvigCn9jYhlSxNjGrvcHl3Wf8QoUqufObhxDbH04EcNTkqN5bQCDnKUU6pNp9ZitoA==:
 A5UBld2ZqesYGQDaRPnKtssXQqjNpiwDzUJC24mj3wslUfZYfYd0eT6CIt+RBNy+rxv1r3CN6Uu
 qs6nNTmV1Idpk/bQ4uARuWVwgJh/UN6NLoeYIXwJJTWWgPq8wuey1NUdHCMRDsj0lYyADXOyHxB
 TqmTCHfBr7BeDadJAcps5CZ9pcqRarz80Jii6rtF/wRYts1yanOhdJLEfY63hDlS2zztuwO/Q7W
 o1ShhDqqEYuBcMvy1xKrKmVzbi8kHDzqCJuWPkVoYTsKEKymY9XfV/9UMaE8oSU5wXEFOZ2eQL2
 5k+gEhQIGfWvWoDodARse7y+PgyQvvlv51Yh09Zuj1JM1F4R/+0DYfKsjBidOe/77LjfbDrPpfv
 T3NnYvZnDpqSK6aXOipNNamDyWrdeAPT8fig/Lk0VPh7VJKxFJEdUghNYwleIeinjdxvhOe9+Gz
 fpqg1in/a6nYikI7iGtHnIPdeo/+jXuRrIKjWAR1E10IhOTJRRP3/JOpGoCTmx7BUT1UHSl+lhE
 R6jwnmCmUF25LXokN24gbLHZkH37vMejaJbLNNDI26C6nmgh7DqewjDdJjyWtWvOZGCLOrAc2eG
 MizNQr9S3bfk52Lo28LCSDxv7LTL+sM/X/k+RplXAJyvPk9rDpkMZdfTH2ALmYiX9n9gR3bFW9Z
 Y46NQ5gBXjw==
Received: from fli4l.lan.fli4l (p54a1bf23.dip0.t-ipconnect.de [84.161.191.35])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 04B62A4C4FBD;
 Sat, 28 Nov 2026 15:49:41 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:39106)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.2)
 (envelope-from <bernd@kuhls.net>) id 1xXJkA-0000000083a-3DNz;
 Sat, 28 Nov 2026 14:49:40 +0000
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Cc: Yair Ben Avraham <yairba@protonmail.com>
Date: Sat, 28 Nov 2026 15:49:37 +0100
Message-ID: <20261128144937.1453630-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: --
Subject: [Buildroot] [PATCH/next 1/1] package/gloox: remove package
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The last release dates back to 2023: https://camaya.net/gloox/changelog/

Upstream repos are offline: https://camaya.net/gloox/download/

No other package depends on gloox, as suggested by Thomas we remove the
package:
https://lists.buildroot.org/pipermail/buildroot/2026-September/810893.html

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
Cc: Yair Ben Avraham <yairba@protonmail.com>
---
 Config.in.legacy                              |  6 +++
 DEVELOPERS                                    |  1 -
 package/Config.in                             |  1 -
 .../0001-Fix-build-with-OpenSSL-4.x.patch     | 43 -----------------
 package/gloox/Config.in                       | 16 -------
 package/gloox/gloox.hash                      |  3 --
 package/gloox/gloox.mk                        | 47 -------------------
 7 files changed, 6 insertions(+), 111 deletions(-)
 delete mode 100644 package/gloox/0001-Fix-build-with-OpenSSL-4.x.patch
 delete mode 100644 package/gloox/Config.in
 delete mode 100644 package/gloox/gloox.hash
 delete mode 100644 package/gloox/gloox.mk

diff --git a/Config.in.legacy b/Config.in.legacy
index bfd03f92b6..b5e70bb994 100644
--- a/Config.in.legacy
+++ b/Config.in.legacy
@@ -146,6 +146,12 @@ endif
 
 comment "Legacy options removed in 2027.02"
 
+config BR2_PACKAGE_GLOOX
+	bool "gloox has been removed"
+	select BR2_LEGACY
+	help
+	  Gloox is unmaintained and has been removed
+
 config BR2_PACKAGE_RTL8812AU_AIRCRACK_NG
 	bool "rtl8812au-aircrack-ng has been renamed to rtl8812au"
 	select BR2_LEGACY
diff --git a/DEVELOPERS b/DEVELOPERS
index 398f09b9af..e9f92a9714 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -3602,7 +3602,6 @@ F:	support/testing/tests/package/test_python_gymnasium.py
 
 N:	Yair Ben Avraham <yairba@protonmail.com>
 F:	package/casync/
-F:	package/gloox/
 F:	package/tpm2-pkcs11/
 
 N:	Yann E. MORIN <yann.morin@orange.com>
diff --git a/package/Config.in b/package/Config.in
index 494beb7220..5819e472f1 100644
--- a/package/Config.in
+++ b/package/Config.in
@@ -2502,7 +2502,6 @@ endif
 	source "package/frr/Config.in"
 	source "package/gerbera/Config.in"
 	source "package/gesftpserver/Config.in"
-	source "package/gloox/Config.in"
 	source "package/glorytun/Config.in"
 	source "package/grout/Config.in"
 	source "package/gupnp-tools/Config.in"
diff --git a/package/gloox/0001-Fix-build-with-OpenSSL-4.x.patch b/package/gloox/0001-Fix-build-with-OpenSSL-4.x.patch
deleted file mode 100644
index bae3319115..0000000000
--- a/package/gloox/0001-Fix-build-with-OpenSSL-4.x.patch
+++ /dev/null
@@ -1,43 +0,0 @@
-From 69c49c945aa3847eb12a995f949d97a2a99642f6 Mon Sep 17 00:00:00 2001
-From: Bernd Kuhls <bernd@kuhls.net>
-Date: Wed, 9 Sep 2026 23:27:07 +0200
-Subject: [PATCH] Fix build with OpenSSL 4.x
-
-Upstream: dead
-
-Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
----
- src/tlsopensslbase.cpp | 6 +++---
- 1 file changed, 3 insertions(+), 3 deletions(-)
-
-diff --git a/src/tlsopensslbase.cpp b/src/tlsopensslbase.cpp
-index bfa1fd9..a71ff11 100644
---- a/src/tlsopensslbase.cpp
-+++ b/src/tlsopensslbase.cpp
-@@ -224,12 +224,12 @@ namespace gloox
-   int OpenSSLBase::ASN1Time2UnixTime( ASN1_TIME* time )
-   {
-     struct tm t;
--    const char* str = reinterpret_cast<const char*>( time->data );
-+    const char* str = reinterpret_cast<const char*>( ASN1_STRING_get0_data(time) );
-     size_t i = 0;
- 
-     memset( &t, 0, sizeof(t) );
- 
--    if( time->type == V_ASN1_UTCTIME ) /* two digit year */
-+    if( ASN1_STRING_type(time) == V_ASN1_UTCTIME ) /* two digit year */
-     {
-       t.tm_year = ( str[i++] - '0' ) * 10;
-       t.tm_year += ( str[i++] - '0' );
-@@ -237,7 +237,7 @@ namespace gloox
-       if( t.tm_year < 70 )
-         t.tm_year += 100;
-     }
--    else if( time->type == V_ASN1_GENERALIZEDTIME ) /* four digit year */
-+    else if( ASN1_STRING_type(time) == V_ASN1_GENERALIZEDTIME ) /* four digit year */
-     {
-       t.tm_year = ( str[i++] - '0' ) * 1000;
-       t.tm_year += ( str[i++] - '0' ) * 100;
--- 
-2.47.3
-
diff --git a/package/gloox/Config.in b/package/gloox/Config.in
deleted file mode 100644
index 91e9f06e34..0000000000
--- a/package/gloox/Config.in
+++ /dev/null
@@ -1,16 +0,0 @@
-config BR2_PACKAGE_GLOOX
-	bool "gloox"
-	depends on BR2_INSTALL_LIBSTDCPP
-	select BR2_PACKAGE_MPC
-	help
-	  gloox is a portable high-level Jabber/XMPP library for C++. It
-	  is fully compliant with the XMPP RFCs, supports all of the
-	  XMPP features (including SRV lookups, TLS, SASL, roster
-	  management, and privacy lists), and implements several XEPs
-	  that make it ideal for writing any kind of Jabber/XMPP client
-	  or component.
-
-	  https://camaya.net/gloox/
-
-comment "gloox needs a toolchain w/ C++"
-	depends on !BR2_INSTALL_LIBSTDCPP
diff --git a/package/gloox/gloox.hash b/package/gloox/gloox.hash
deleted file mode 100644
index 963b798299..0000000000
--- a/package/gloox/gloox.hash
+++ /dev/null
@@ -1,3 +0,0 @@
-# Locally calculated
-sha256  591bd12c249ede0b50a1ef6b99ac0de8ef9c1ba4fd2e186f97a740215cc5966c  gloox-1.0.28.tar.bz2
-sha256  40a20c41c8dabb8ba61bea983fa8f2f6989e67fac56bb62c2249053807fd26af  LICENSE
diff --git a/package/gloox/gloox.mk b/package/gloox/gloox.mk
deleted file mode 100644
index 0d24f8008b..0000000000
--- a/package/gloox/gloox.mk
+++ /dev/null
@@ -1,47 +0,0 @@
-################################################################################
-#
-# gloox
-#
-################################################################################
-
-GLOOX_VERSION = 1.0.28
-GLOOX_SOURCE = gloox-$(GLOOX_VERSION).tar.bz2
-GLOOX_SITE = https://camaya.net/download
-GLOOX_LICENSE = GPL-3.0 with OpenSSL exception
-GLOOX_LICENSE_FILES = LICENSE
-GLOOX_INSTALL_STAGING = YES
-GLOOX_DEPENDENCIES = mpc
-GLOOX_CONF_OPTS = \
-	--without-libidn \
-	--enable-getaddrinfo \
-	--without-examples \
-	--without-tests
-
-GLOOX_CXXFLAGS = $(TARGET_CXXFLAGS)
-ifeq ($(BR2_TOOLCHAIN_HAS_GCC_BUG_85180),y)
-GLOOX_CXXFLAGS += -O0
-endif
-GLOOX_CONF_ENV += CXXFLAGS="$(GLOOX_CXXFLAGS)"
-
-ifeq ($(BR2_TOOLCHAIN_HAS_LIBATOMIC),y)
-GLOOX_CONF_ENV += LIBS=-latomic
-endif
-
-ifeq ($(BR2_PACKAGE_ZLIB),y)
-GLOOX_CONF_OPTS += --with-zlib
-GLOOX_DEPENDENCIES += zlib
-else
-GLOOX_CONF_OPTS += --without-zlib
-endif
-
-ifeq ($(BR2_PACKAGE_OPENSSL),y)
-GLOOX_CONF_OPTS += --with-openssl --without-gnutls
-GLOOX_DEPENDENCIES += openssl
-else ifeq ($(BR2_PACKAGE_GNUTLS),y)
-GLOOX_CONF_OPTS += --with-gnutls --without-openssl
-GLOOX_DEPENDENCIES += gnutls
-else
-GLOOX_CONF_OPTS += --without-gnutls --without-openssl
-endif
-
-$(eval $(autotools-package))
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
