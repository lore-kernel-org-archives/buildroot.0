Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BC4E606A323
	for <buildroot@archiver.kernel.org>; Sun, 29 Nov 2026 03:28:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=YMjlfIiu
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 18FDD60616;
	Sun, 29 Nov 2026 03:28:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WCgTv3ztfQ86; Sun, 29 Nov 2026 03:28:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BF01460619
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795922926;
	b=lapP8krV2NLKU4ZLVk1Zk9iOL6RH6h/ystFi81Qul/DEY2PKRrPINbezxg3KQqPMDr3W
	 0MgbbR9iyFzIqim/c5pQIzepI3t7J4LvUbRKqWxu7JHzfPoxlr0kIVr8uiMvWXE7y1lAz
	 cSboSvqYwMd3F5InGW46AA13zAd08B2uFylXJY9RwdcjIgAItAS71aUMvHElRTWeY7NOu
	 jNUf/oTzTlRi5ELf+OWS7yUVJVVGF9fh0uw7eS3vZ9RiA1UtKHLEAcoYU6raOlPCpYifD
	 qjy19WuhWQcZAzhWyeGKVkXjfREChbkdieVG+mIfFpLe7ro5wrYEum/UgtPlZ6wo+rg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795922926;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Cc:Date:Message-ID:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=OyUGSL4yOlcRe2oQhAtkfiEnbXfxi64yp+J0w/b3cu4=;
	b=JoAA74q2KWEC5ZTdUHd2zvbnyHxwPm/pAoCdnffIbhO81cGkw/2EvTz53PZEzXncXuhl
	 FvuugT+5SmFOpSCS0cVtHq4u6oRzeVO4yTe1QX4wR/DOQkMx3eS4u08lJKu3RQSOa79ZH
	 m/J+cIBRZvEgLW8iRWfZuVlKlLIFubBuIZFB9+HMoVyksph85rki6NXCIhEac6y0FOhzb
	 NoPa9tehpbKZyc74iTDy8SFtrAhYFFmSKQPc+xp9ycApD5UCDd1CA9hnsKhpX04CvW8IJ
	 BdzrEHE3kLpEMray40MPHg/LMUFqtkZz8F6f209KLmMhCieUiXo/JOsB/k5fDk+owoA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1795922926;
	bh=OyUGSL4yOlcRe2oQhAtkfiEnbXfxi64yp+J0w/b3cu4=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=YMjlfIiuzdiA+6q/fPZLR6R67binCdQTCrMFgTn8L7tm4VKNLJZjlh4VFLQwXbNtu
	 dN04DpoLR8xPHeohU0PnzhA2h+9oh7Yo/2CFY/Y/q+4pz82qGUdNd9m6Ps4nagvjIv
	 fD9z97YU6YsARRRabdAy4i6htLrILmo1MUPM5hp8o3zhtRJe6cP5Q0DNcn84k1Np9p
	 q4EppB3+e9qTs8UvOfT0999XXn589FF5HmDLBYJ1UKFP/WbuuogO4b8sBFk3DY90oP
	 1ngSZZxZg63gtIBK2Ng5IUTDMJ6UTsDPohZlDot7AmSmHBLiq6zzsKJKNn5ylDcDpU
	 Od9ieJeDfCqzQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BF01460619;
	Sun, 29 Nov 2026 03:28:46 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id A66A0472
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 03:28:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9881840095
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 03:28:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uB7x7txtX8-J for <buildroot@buildroot.org>;
 Sun, 29 Nov 2026 03:28:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 28D4C4005B
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 28D4C4005B
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 03:28:42 +0000 (UTC)
Received: from bubutux.fritz.box (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 3E7582C84F75;
 Sun, 29 Nov 2026 04:28:40 +0100 (CET)
To: buildroot@buildroot.org
Cc: Thomas Perale <thomas.perale@mind.be>
Date: Sun, 29 Nov 2026 04:28:37 +0100
Message-ID: <20261129032838.3265767-1-buildroot@bubu1.eu>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/libopenssl: downgrade to  3.5.9 LTS
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Marcus Hoffmann via buildroot <buildroot@buildroot.org>
Reply-To: Marcus Hoffmann <buildroot@bubu1.eu>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

3.6 is a non-LTS release which reached its end of life on 2026-11-01.
3.6.5 (2026-09-29) is therefore the last release of that series: the
openssl-3.6 branch has received no commits since 2026-10-29, it has been
dropped from OpenSSL's CI, and the fixes published on 2026-12-01 for the
supported branches (3.5.10, 4.0.4, 4.1.1) will not be released for 3.6.

Switch to 3.5.9, the current 3.5 LTS release, supported until
2030-04-08.

Openssl 3.6 new features are listed here:
https://openssl-library.org/post/2025-10-01-3.6-release-announcement/
These do not seem to be widely used (or at least required) in the wild
yet. No in-tree package seems to depend on 3.6+.

The 3.5 series needs the "Serialize install process" patch back, and the
two other patches are rebased back onto 3.5.

Refs: https://gitlab.com/buildroot.org/buildroot/-/work_items/200
Refs: https://openssl-library.org/roadmap/index.html
Signed-off-by: Marcus Hoffmann <buildroot@bubu1.eu>
---
 ...ible-build-do-not-leak-compiler-path.patch |  4 +-
 .../0002-Revert-Fix-static-builds.patch       |  6 +--
 ...l-process-to-avoid-multiple-make-dep.patch | 44 +++++++++++++++++++
 package/libopenssl/libopenssl.hash            |  4 +-
 package/libopenssl/libopenssl.mk              |  2 +-
 5 files changed, 52 insertions(+), 8 deletions(-)
 create mode 100644 package/libopenssl/0003-Serialize-install-process-to-avoid-multiple-make-dep.patch

diff --git a/package/libopenssl/0001-Reproducible-build-do-not-leak-compiler-path.patch b/package/libopenssl/0001-Reproducible-build-do-not-leak-compiler-path.patch
index f4baf916e3..7474822709 100644
--- a/package/libopenssl/0001-Reproducible-build-do-not-leak-compiler-path.patch
+++ b/package/libopenssl/0001-Reproducible-build-do-not-leak-compiler-path.patch
@@ -14,10 +14,10 @@ Signed-off-by: Peter Seiderer <ps.report@gmx.net>
  1 file changed, 1 insertion(+), 1 deletion(-)
 
 diff --git a/crypto/build.info b/crypto/build.info
-index 2c619c6..49ca6ab 100644
+index aee5c46766..84d94aa623 100644
 --- a/crypto/build.info
 +++ b/crypto/build.info
-@@ -115,7 +115,7 @@ EXTRA=  ../ms/uplink-x86.pl ../ms/uplink.c ../ms/applink.c \
+@@ -115,7 +115,7 @@ DEFINE[../libcrypto]=$UPLINKDEF
  
  DEPEND[info.o]=buildinf.h
  DEPEND[cversion.o]=buildinf.h
diff --git a/package/libopenssl/0002-Revert-Fix-static-builds.patch b/package/libopenssl/0002-Revert-Fix-static-builds.patch
index daeece2a0f..18030d81fa 100644
--- a/package/libopenssl/0002-Revert-Fix-static-builds.patch
+++ b/package/libopenssl/0002-Revert-Fix-static-builds.patch
@@ -16,10 +16,10 @@ Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
  1 file changed, 4 insertions(+), 4 deletions(-)
 
 diff --git a/Configure b/Configure
-index ac3206e..764ef89 100755
+index 4614b5becf..cac670405e 100755
 --- a/Configure
 +++ b/Configure
-@@ -1510,10 +1510,6 @@ if ($config{prefix} && !$config{CROSS_COMPILE}) {
+@@ -1515,10 +1515,6 @@ if ($config{prefix} && !$config{CROSS_COMPILE}) {
          unless file_name_is_absolute($config{prefix});
  }
  
@@ -30,7 +30,7 @@ index ac3206e..764ef89 100755
  # Allow overriding the build file name
  $config{build_file} = env('BUILDFILE') || $target{build_file} || "Makefile";
  
-@@ -1808,6 +1804,10 @@ if ($strict_warnings)
+@@ -1813,6 +1809,10 @@ if ($strict_warnings)
                  }
          }
  
diff --git a/package/libopenssl/0003-Serialize-install-process-to-avoid-multiple-make-dep.patch b/package/libopenssl/0003-Serialize-install-process-to-avoid-multiple-make-dep.patch
new file mode 100644
index 0000000000..176375c000
--- /dev/null
+++ b/package/libopenssl/0003-Serialize-install-process-to-avoid-multiple-make-dep.patch
@@ -0,0 +1,44 @@
+From 4562b002366535b3d387fae7fa1dbd8e315ae142 Mon Sep 17 00:00:00 2001
+From: Neil Horman <nhorman@openssl.org>
+Date: Mon, 14 Apr 2025 12:23:15 -0400
+Subject: [PATCH] Serialize install process to avoid multiple make depend
+ operations
+
+If make install is run with a large -j value (make install -j N , where
+N > 1)
+
+We can run into a situation in which the install fails because multiple
+make depend operations are running in parallel, which will fail due to
+makefile rewriting.
+
+Serialize the install process to guarantee that those operations don't
+step on one another
+
+Fixes # 27074
+
+Upstream: https://github.com/openssl/openssl/pull/27388
+Signed-off-by: Peter Korsgaard <peter@korsgaard.com>
+---
+ Configurations/unix-Makefile.tmpl | 6 +++++-
+ 1 file changed, 5 insertions(+), 1 deletion(-)
+
+diff --git a/Configurations/unix-Makefile.tmpl b/Configurations/unix-Makefile.tmpl
+index 5bf397eba0..806084ac0c 100644
+--- a/Configurations/unix-Makefile.tmpl
++++ b/Configurations/unix-Makefile.tmpl
+@@ -662,7 +662,11 @@ depend: Makefile
+ # Install helper targets #############################################
+ ##@ Installation
+ 
+-install: install_sw install_ssldirs {- "install_docs" if !$disabled{docs}; -} {- $disabled{fips} ? "" : "install_fips" -} ## Install software and documentation, create OpenSSL directories
++install: Makefile ## Install software and documentation, create OpenSSL directories
++	$(MAKE) install_sw
++	$(MAKE) install_ssldirs
++	{- "\$(MAKE) install_docs" if !$disabled{docs} -}
++	{- "\$(MAKE) install_fips" if !$disabled{fips} -}
+ 
+ uninstall: {- "uninstall_docs" if !$disabled{docs}; -} uninstall_sw {- $disabled{fips} ? "" : "uninstall_fips" -} ## Uninstall software and documentation
+ 
+-- 
+2.39.5
+
diff --git a/package/libopenssl/libopenssl.hash b/package/libopenssl/libopenssl.hash
index b7083cc3d7..3938a81e5e 100644
--- a/package/libopenssl/libopenssl.hash
+++ b/package/libopenssl/libopenssl.hash
@@ -1,5 +1,5 @@
-# From https://github.com/openssl/openssl/releases/download/openssl-3.6.5/openssl-3.6.5.tar.gz.sha256
-sha256  a2157c2830efdec3788939b00c9b0638306d3f0bbb76dc4832ee503bb397df98  openssl-3.6.5.tar.gz
+# From https://github.com/openssl/openssl/releases/download/openssl-3.5.9/openssl-3.5.9.tar.gz.sha256
+sha256  603f5602e2eef00d77fbd429d34dcd5822bb301757a1bc9cdb24c670f1eb859a  openssl-3.5.9.tar.gz
 
 # License files
 sha256  7d5450cb2d142651b8afa315b5f238efc805dad827d91ba367d8516bc9d49e7a  LICENSE.txt
diff --git a/package/libopenssl/libopenssl.mk b/package/libopenssl/libopenssl.mk
index 44734d176a..d6c9a463ea 100644
--- a/package/libopenssl/libopenssl.mk
+++ b/package/libopenssl/libopenssl.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-LIBOPENSSL_VERSION = 3.6.5
+LIBOPENSSL_VERSION = 3.5.9
 LIBOPENSSL_SITE = https://github.com/openssl/openssl/releases/download/openssl-$(LIBOPENSSL_VERSION)
 LIBOPENSSL_SOURCE = openssl-$(LIBOPENSSL_VERSION).tar.gz
 LIBOPENSSL_LICENSE = Apache-2.0
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
