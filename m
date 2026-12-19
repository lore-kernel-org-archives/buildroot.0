Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EE38606A32F
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 15:33:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=YyIWlCif;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=NOWI+vZi
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C58B740D01;
	Sat, 19 Dec 2026 15:33:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gNwveoxu0u34; Sat, 19 Dec 2026 15:33:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org ADE0D40D0E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797694380;
	b=ERuwjwRfyuHJCOCiOrhgFfdeFGlQi3r3GvXAU38fzTNXsWlc6nzCuu73uJPVplvF5Y5I
	 G6dl5D6C+3fFMzkCJGS0KGpAxVFES9yzVBXuMgo2KBEB6SXU6cFbNGtt+F3JGMzuaVs70
	 lvQuNwzs9znfbSEAlxtkkFfJuQfuX6fmBtKGOXUGmWAe1P9jOIlT5mIsO2iWY/9+g5VtF
	 W2J0fEKwYGJQSfo58oALxNSN19SFNJaqOd7iQW6YnBgPtP9qEugVEFbvncvNDt3JgdVqh
	 kqO48wHG30yS00LVoLgtwveqV1yh3QR7owSKLruET5+n0we6XXIF0qDcsoXiJguyCVw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797694380;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Y7684FJAJD4Ld3/Ir1fvHKuB3YLuOW6FFghS9ox8c/c=;
	b=TEC/fJyxDyyS1fs+21mgp/2KnxMviyIRIPRoO8X92JcBuK3AL7qsrfwVR7FSMs7AmpHp
	 ajNMB7+OH0gaQKO4SkxWXSg0vZcLYvpH1n6MIaWGm8UwQcGyIc8Oj7SLmBPjasPxZ8Wfq
	 +KVxfm24lH5g3g+eYyhDY6E53AKT0hwrDd/mR4b+aZ5rKcD0h78rgVi8wkiP3jYRrTEGa
	 wTWnpCdkjm5YzcU12r2+Ii3c8n25owwe3vSCfjVi96/h6ljGRcbInssBSWHhaKUUPaBj1
	 QhYgx843F6Vpf5evOty2vh165+V/OxiMIDq7zmiwLLDEjsOqz7SJtRhdXwJrcQdY2Fg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797694380;
	bh=Y7684FJAJD4Ld3/Ir1fvHKuB3YLuOW6FFghS9ox8c/c=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YyIWlCifMtlGZPy6gejbr+5R3VtZZD7Y7w6R87oPgbWdjfCNBd6VkpnD2XcoMNXo3
	 yuk2XygK1XAq7G+vb4zbQCIPSi2yHtqFi2bi9AVbBEvaagbtiXoy1Wpxofk5o+SlkG
	 3VfwYhR6oFMFl67XImz9brd7/XwcVBVUqxOyTrVyfhQUijX4YncKKBjzyOI4awWk8i
	 AMW6XKuQeMLDBpFfr8Huhlulj8cQ7d0yA/XWc9xo4QmP6T9Dbh2viqxy/09D/Rbx3N
	 qPJKTFDaGx6OU3Ykrbvro75KB3mBx+AphBYrp4G1ldVuyrR7GL6qoMr29rin6XYUNZ
	 6u2Jue3cqorMw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id ADE0D40D0E;
	Sat, 19 Dec 2026 15:33:00 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 207186C
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 15:32:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 11C0E400CC
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 15:32:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mT01FfoMkbjd for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 15:32:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org B7D0340063
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.116;
 helo=smtpcmd03116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=NOWI+vZi
Received: from smtpcmd03116.aruba.it (smtpcmd03116.aruba.it [62.149.158.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B7D0340063
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 15:32:55 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id ewQXxvTI0W4WdewQXxOEeu; Sat, 19 Dec 2026 16:32:53 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797694373; bh=X+NgkznyYGDD/f3NLdGjHB3od8brhU+UNreRzVoxeNM=;
 h=From:To:Subject:Date:MIME-Version;
 b=NOWI+vZihY+BiarLHMac/RkUJarmJeXnpo7ZZKdyvr1wMjLDMDswN8iLt8gyJp9mO
 2UPWhFCqLttC4MfGf2KgYXL4Dt+3GDxJi9JEGRCR1MbQ4ubc36dogMn+NzVTs2BMox
 SG/d7jvApQBHSzICuUD1yya/e7NNyX4reToBwp6MnyQUK9uZhnd0qipAQ02twJpoGN
 jpm5e9ihonDSXfmmHSMEmvnxFhVXcKlxi+qV4TSDajfPpE1f+K0qW611RcViCwy4e/
 S0DUeT3JmOCEuf/pt1qdP0hhsBtVQ1FCtCc4IVZU0s65fZ1koYmmr/ZpxDBNGqgQeZ
 eTUhnzp8Tp9aQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sat, 19 Dec 2026 16:32:32 +0100
Message-ID: <151b07749f28c873b269136803b7e3933fe9b2f1.1797694348.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797694348.git.giulio.benetti@benettiengineering.com>
References: <cover.1797694348.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfMNwhfrVCJ8rYq9G2j8GnA6PAwlIWWSvWNCIZ0Wce/iL9Sew60jx2nZ73NSG21ZsVZgSosTI14BlZxCVZqZiVi96pUukrP4VDu3OM0rY+dQki+0OAdb2
 sGp90EJ5ORm6yKnoee/kVfWAIDd6OzrHTyu0g8y27P6MSvjkJwTT3S036g6CnIbC7tJinUqWCKOFprFpkXO1GdtgsfhQnbBHcnqzBu7Zjnyz7dqJhX+fmFcs
Subject: [Buildroot] [PATCH v3 01/15] package/tcl: fix build when libxcrypt
 is installed first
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
Changes v1 -> v3:
- add the upstream link to the package patch

 ...undled-minizip-crypt.h-in-tclZipfs.c.patch | 42 +++++++++++++++++++
 1 file changed, 42 insertions(+)
 create mode 100644 package/tcl/0001-unix-use-the-bundled-minizip-crypt.h-in-tclZipfs.c.patch

diff --git a/package/tcl/0001-unix-use-the-bundled-minizip-crypt.h-in-tclZipfs.c.patch b/package/tcl/0001-unix-use-the-bundled-minizip-crypt.h-in-tclZipfs.c.patch
new file mode 100644
index 0000000000..d3a2bf4dfa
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
+Upstream: https://core.tcl-lang.org/tcl/tktview/2f987ac44e9f94fc2ea3b8ce156994909d57c73d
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
