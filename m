Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3680F606A32F
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 10:28:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Fgc/2L2w;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=M2iQCWjD
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0FA3C40BD6;
	Sat, 19 Dec 2026 10:28:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bXPJIOsMxH8R; Sat, 19 Dec 2026 10:28:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0AF3340B3C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797676097;
	b=VEftCvU8YWyPZ/cB9XXuxp3BFv7qDfTEdiAYMWXNQ7XegrqBPLuTjoR0NQxfBl2Ve1Ah
	 QLHB8F8G0CKWsrcjOQFEGWd2R5nreaYZDxnVQCeygk0vjejKXyKKzc7YRTLblSuziBbpZ
	 MvipJcMUDqQQ7G+4dRyDo54v8CYtmc70oYXd2oQWj//ATsiuscH1cnsuIS9hWRZSX815p
	 b1HDqN21uN9M/ajjO06HPp5tc3ImmtwQa0WBOi5Bor1dbuLfmHAGhmiLPb8kl47juo1Lj
	 prcNEA3HEHV1IZHkhD1x5R2Gxh4PaqRzQO+o9L2c3fBX9bv/4UrPdobszns6j6g7xPA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797676097;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=v18jgWFRinPP109pOCxK9uyd31M3LcgEqUjdGgOFZJI=;
	b=ioW/6FDiVMIMeBKP0Lgn87nDaE1J/BTIl5IPvaj4IYhfomdvuid0bJMagLCXATrkvX3P
	 PtJOHVov7NJr7uVTrfCuD1Wu5ih9Kbfoh546op1c117K2/Hxqz9cY9yrgCiK+x15OQkRj
	 KyvJhOHXH95bskxDiGU8O3FMrftit3S+GoRZGRHR+DQe9lFkNF8RYQh6R+I46qZVZYxX5
	 QIx2tgkgk3+LpXrLE8Ily1HPfkvmO/LAofE85wH3Hen/JX1SXh+VlMnb3dA7tk27CLCwv
	 aVZTgICSBURcd1gOwSlageME3n/InCreC80+ynzKMGMK9WlN322qe3XQWsWRwnub4Sg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797676097;
	bh=v18jgWFRinPP109pOCxK9uyd31M3LcgEqUjdGgOFZJI=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Fgc/2L2wZKthnXbp52RjyVrc0KuPu967i0X4yBT0ERbfUyQHqr2g0NQm2ThTrjBB2
	 RKe3g40uzks4oIGwaFTrqhb/db5hPJH1P4ePtttKK3dlbyWlvCKS6jC8wJSjggczdA
	 ilmS5dYVrnc8E8ndcpWRQnRUqqElTek85lC96PecBVqMHCEjZUIsn2eglE8Zu+YPQU
	 Bso0rJakQ5JCkqoFkmvlWSJUZn7QESHZ7CWeVDVWblDSYKhyTJmXY5T/Y+A88UqzmK
	 CwPX93uwgDHbl/lAkLYdxFOHzN+my/bHZFDdA7x1F9Vk9Dek/BvbpmdUagoCZRglIW
	 9Gxgpb6AXmTSw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0AF3340B3C;
	Sat, 19 Dec 2026 10:28:17 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 696AD1A6
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:28:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 4F5FF4007C
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:28:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Bkrd_x_0X1U5 for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 10:28:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 189D840063
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.117;
 helo=smtpcmd03117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=M2iQCWjD
Received: from smtpcmd03117.aruba.it (smtpcmd03117.aruba.it [62.149.158.117])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 189D840063
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:28:13 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id erffxsgFAW4WderffxMsbg; Sat, 19 Dec 2026 11:28:11 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797676091; bh=JKUo7ah8PRdOoHBcLAYZJCu61E98Z4wanmPrerMszUg=;
 h=From:To:Subject:Date:MIME-Version;
 b=M2iQCWjDrmNxJnUEPnerY1RwKu5gfYRy9v3YqYimc6RDNLEU4h2Kgk+n6HvIZTkOD
 ueqpeey4b9h9Odr7q2T8GoGYtTDN11uaQVDj8eufTto2UYNzJilotqyFN36OnNU+qC
 buuX0jMwWJTCnapWBqBrp9OZdWMlXeGgjkd4lr0fP7CFMLVKbT69rDe3y/WVKAtUkl
 tt8TZZjN5nenO6Y5yc4FNBWSH/54yiPbiW4nrKSKGXmVVEI2R6Ys0c9uSi6oJcm4QE
 VRIJzISNpcIfbZ/uS7NyAxXm0rcP06goSwRHxossoT1eH/vOQ+yRgQZBZwHjzTqBXY
 lUj7vj0lrlUwQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sat, 19 Dec 2026 11:27:51 +0100
Message-ID: <9ad454584a9dda96fdca5ed0c0417c3a0e93244c.1797676041.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHlPeEYGnfWmPLlq5AwLuzwUpMQB4qr3njH/Rz4dMdoRjXZzy/ItN/mjZx4/yo2W7m2AsvHRAIzy/MYIAOLfTNhkJl/5DEB9ZOP6GPEhsK1p3dSkB6y0
 Hj/xswUPceFX5BhfdN9F6N4XHQW8CJjEar3ZLLUbCR3eAgOulYk7xj2EkCIJcZpbllHQFBLU5wp4uk0dQxqTmSrX9p0CnkOqZv16fWGUzTgqAnCHS1e9tbm7
Subject: [Buildroot] [PATCH 01/15] package/tcl: fix build when libxcrypt is
 installed first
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

tclZipfs.c includes the crypt.h of the bundled minizip, but the host
include directory comes first in the include path. If host-libxcrypt has
already been built, its crypt.h is used instead and the build fails:

tclZipfs.c:3120:50: error: implicit declaration of function 'zencode' [-Wimplicit-function-declaration]

or, with GCC < 14, where this is only a warning:

ld: libtcl9.0.so: undefined reference to `zdecode'

Add a patch to search the minizip directory first.

This happens since the bump to version 9.0.3 in commit b89464211f.

Fixes:
https://autobuild.buildroot.org/results/d86/d86bbadfd7d2f1db81f73c02223ea31f504e22ab/

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...undled-minizip-crypt.h-in-tclZipfs.c.patch | 42 +++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 package/tcl/0001-unix-use-the-bundled-minizip-crypt.h-in-tclZipfs.c.patch

diff --git a/package/tcl/0001-unix-use-the-bundled-minizip-crypt.h-in-tclZipfs.c.patch b/package/tcl/0001-unix-use-the-bundled-minizip-crypt.h-in-tclZipfs.c.patch
new file mode 100644
index 0000000000..1c10d8e132
--- /dev/null
+++ b/package/tcl/0001-unix-use-the-bundled-minizip-crypt.h-in-tclZipfs.c.patch
@@ -0,0 +1,42 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Fri, 18 Dec 2026 23:57:51 +0100
+Subject: [PATCH] unix: use the bundled minizip crypt.h in tclZipfs.c
+
+tclZipfs.c includes "crypt.h" and expects to get the one of the bundled
+minizip, but the directory of minizip comes after CFLAGS in the include
+path. If CFLAGS points to a directory that holds the crypt.h of the
+system crypt library, for example the one of libxcrypt, that one is used
+instead and the build fails:
+
+  tclZipfs.c:3120:50: error: implicit declaration of function 'zencode' [-Wimplicit-function-declaration]
+  tclZipfs.c:4714:22: error: implicit declaration of function 'zdecode' [-Wimplicit-function-declaration]
+
+Search the minizip directory first.
+
+Upstream: not submitted yet
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ unix/Makefile.in | 4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/unix/Makefile.in b/unix/Makefile.in
+index 53f7c28..3f9dcb8 100644
+--- a/unix/Makefile.in
++++ b/unix/Makefile.in
+@@ -1578,10 +1578,10 @@ tclZlib.o: $(GENERIC_DIR)/tclZlib.c
+ 	$(CC) -c $(CC_SWITCHES) $(ZLIB_INCLUDE) $(GENERIC_DIR)/tclZlib.c
+ 
+ tclZipfs.o: $(GENERIC_DIR)/tclZipfs.c
+-	$(CC) -c $(CC_SWITCHES) -D_GNU_SOURCE \
++	$(CC) -c -I$(ZLIB_DIR)/contrib/minizip $(CC_SWITCHES) -D_GNU_SOURCE \
+ 		-DCFG_RUNTIME_DLLFILE="\"$(TCL_LIB_FILE)\"" \
+ 		-DCFG_RUNTIME_LIBDIR="\"$(libdir)\"" \
+-		-I$(ZLIB_DIR) -I$(ZLIB_DIR)/contrib/minizip \
++		-I$(ZLIB_DIR) \
+ 		$(GENERIC_DIR)/tclZipfs.c
+ 
+ tclTest.o: $(GENERIC_DIR)/tclTest.c $(IOHDR) $(TCLREHDRS) tclUuid.h
+-- 
+2.47.3
+
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
