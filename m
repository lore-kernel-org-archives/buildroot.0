Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC49F606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 16:42:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Ws0mueOu
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B0548406C9;
	Fri,  1 Jan 2027 16:42:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Wmba8VxJZ8ga; Fri,  1 Jan 2027 16:42:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 9E0AE406D6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798821758;
	b=Mr3E+22z8nIeour6sxg+AY4uURgpxIHs2M+N2UZrU8xudXutDZkH09PMo7bbmHAGwYXC
	 MsDQ2FP1WU4jwZzaMF5D9tZNhsVmDRqqoPQDOpsjVZ4pkpvn0wkjPitkjsMTFLaupT25q
	 zsi6dB+gyhSd6PpbpfNTBp3vEK94xy5lBRRVmDNmf8VfzLYbzgv5pMo3GW5yjRrWKeYY/
	 HMFVV+OoyPUKU1kCyvW6cCyHrETdj/Q7I8a+4y9xVGQPdMDSS9GJxVLeIEZJ6iGyE2YRM
	 YYElP+n2GB+0MMzTCAQYN7beyzQBlnvyGr2DtIHrmdeol4Qh0ZVzUkT19K/7G+JO90w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798821758;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=VU5PRx79FQVsG59Pe7f+t7THdex8EAaSXvmYukB8w1Q=;
	b=W9fMomn2JHsSXR/k7Fu3lY/ok6Papq7kxp2ooQ6IInKuSWK0L0evK4M7EjRSCtQk9jMx
	 agVl3AWHd3U/uJ0bMn8XnDhoKsx2bRvvQPlCWF3V0QKY2cwyPTH+/YKfNxuurwlOeNjAB
	 0eT/Bm0ozbmlFpsQmNdpqN8sxJiVXnHPtHfuSlJZKwa9bS5glCnQQMpx1+HWsuHBlAhY7
	 yvv5wHURz/cRU9OTExBzm5g5EJVB2E66C/ZcFriq20DMeC9yCiAfs5fBfPOvEkhJKvKB9
	 LVA4cKSSAyj1ftHQX+a+S45GrXWNm9+/iBHvplr6MfbG69IKiccHNxG6mbsrHZti5Bw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798821758;
	bh=VU5PRx79FQVsG59Pe7f+t7THdex8EAaSXvmYukB8w1Q=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Ws0mueOu3eY2pKTMeaGqSlyGsJEN8Ofk5zKt4MlG3tGyedDfBMUFbgFlAfe0JmKt2
	 W/XzLXssKkpSjwWGSCXtnfkhs1qn3ck63fOHWLVzdXgK77P4pg2SRqIPxjTj01n9fM
	 j37/P3iIf3gYM8nXml0pbZYzrBVPLxvSYvxIoDIwt9SApl83FuFwXQSWxsaV3CX5g3
	 KoWPasTlbgOYkR0+JNv1kML7uGx6OX7IQ72n+b6Q3kmd3nokZ3rgnJFqOh70dazR5x
	 GEl22iClagnr2iaZhMZVVfoNydxDHwUpvC0wdtL6lwnIXQlyW6IpW4l9KN5ZQ0IUr1
	 E52CzncHEoI5g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9E0AE406D6;
	Fri,  1 Jan 2027 16:42:38 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9A8E2106
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 16:42:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8091C402A9
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 16:42:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WRqFp5IYQkp3 for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 16:42:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 018FD40076
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 018FD40076
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 16:42:35 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 667F9C63443
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 16:42:32 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 544A3608D0;
 Fri,  1 Jan 2027 16:42:33 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 82C091155006C; Fri, 01 Jan 2027 17:42:32 +0100 (CET)
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Bernd Kuhls <bernd@kuhls.net>
Date: Fri,  1 Jan 2027 17:42:26 +0100
Message-ID: <20270101164229.1297905-2-thomas.petazzoni@bootlin.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270101164229.1297905-1-thomas.petazzoni@bootlin.com>
References: <20270101164229.1297905-1-thomas.petazzoni@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
Subject: [Buildroot] [PATCH v2 1/2] package/libcap: detect when -latomic is
 needed
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Petazzoni via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

libcap uses the __atomic builtins for its locking primitives. On some
architectures, such as ARC750D without atomic extensions, GCC emits
calls to __atomic_test_and_set() and __atomic_clear() that must be
resolved by libatomic.

However, libcap does not declare that dependency: its libcap.pc has an
empty Libs.private, and when libcap is built as a static library, users
linking against libcap.a fail with undefined references to
__atomic_test_and_set. For example, building cdrkit in a static
configuration on ARC750D fails when linking wodim.

Add a patch, submitted upstream, that detects at build time whether
-latomic is needed, adds it to Libs.private in libcap.pc and libpsx.pc,
and links the shared libraries, test programs and static library
consumers against libatomic.

The patch has been submitted upstream:

  https://github.com/AndrewGMorgan/libcap_mirror/pull/44

Assisted-by: DeepSeek Flash Latest
Signed-off-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
---
 ....Rules-detect-when-latomic-is-needed.patch | 92 +++++++++++++++++++
 1 file changed, 92 insertions(+)
 create mode 100644 package/libcap/0001-Make.Rules-detect-when-latomic-is-needed.patch

diff --git a/package/libcap/0001-Make.Rules-detect-when-latomic-is-needed.patch b/package/libcap/0001-Make.Rules-detect-when-latomic-is-needed.patch
new file mode 100644
index 0000000000..5046b8011e
--- /dev/null
+++ b/package/libcap/0001-Make.Rules-detect-when-latomic-is-needed.patch
@@ -0,0 +1,92 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
+Date: Fri, 1 Jan 2027 12:30:00 +0100
+Subject: [PATCH] Make.Rules: detect when -latomic is needed
+
+libcap uses the __atomic builtins, which on some architectures are not
+available as compiler builtins and require linking against libatomic.
+
+Detect this at build time by test-linking a small program using
+__atomic_test_and_set(). When -latomic is needed:
+
+- add it to the Libs.private field of libcap.pc and libpsx.pc, so that
+  static users get it through pkg-config;
+- link the shared libraries, test programs and static library consumers
+  against libatomic.
+
+Upstream: https://github.com/AndrewGMorgan/libcap_mirror/pull/44
+Signed-off-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
+---
+ Make.Rules      | 13 +++++++++++--
+ libcap/Makefile |  7 ++++---
+ 2 files changed, 15 insertions(+), 5 deletions(-)
+
+diff --git a/Make.Rules b/Make.Rules
+--- a/Make.Rules
++++ b/Make.Rules
+@@ -85,6 +85,15 @@
+ CPPFLAGS += -Dlinux $(DEFINES) $(LIBCAP_INCLUDES)
+ LDFLAGS ?= # -g
+ 
++# Some architectures require -latomic for the __atomic builtins.
++ifeq ($(origin ATOMIC_LIBS),undefined)
++ATOMIC_LIBS := $(shell \
++	printf '%s\n' 'int main(void) { char x; return __atomic_test_and_set(&x, __ATOMIC_SEQ_CST); }' | \
++	$(CC) $(CFLAGS) $(CPPFLAGS) -x c - -o /dev/null 2>/dev/null || \
++	echo -latomic)
++endif
++export ATOMIC_LIBS
++
+ BUILD_CC ?= $(CC)
+ BUILD_LD ?= $(BUILD_CC) -Wl,-x -shared
+ BUILD_COPTS ?= $(COPTS)
+@@ -105,9 +114,9 @@
+ 
+ USE_GPERF ?= $(shell which gperf >/dev/null 2>/dev/null && echo yes)
+ 
+-LIBCAPLIB := -L$(topdir)/libcap -lcap
++LIBCAPLIB := -L$(topdir)/libcap -lcap $(ATOMIC_LIBS)
+ PSXLINKFLAGS := -lpthread
+-LIBPSXLIB := -L$(topdir)/libcap -Wl,--no-as-needed -Wl,--whole-archive -lpsx -Wl,--no-whole-archive -Wl,--as-needed $(PSXLINKFLAGS)
++LIBPSXLIB := -L$(topdir)/libcap -Wl,--no-as-needed -Wl,--whole-archive -lpsx -Wl,--no-whole-archive -Wl,--as-needed $(PSXLINKFLAGS) $(ATOMIC_LIBS)
+ 
+ INCS=$(topdir)/libcap/include/sys/capability.h
+ INDENT := $(shell if [ -n "$$(which indent 2>/dev/null)" ]; then echo "| indent -kr" ; fi)
+diff --git a/libcap/Makefile b/libcap/Makefile
+--- a/libcap/Makefile
++++ b/libcap/Makefile
+@@ -14,6 +14,7 @@
+ STAPSXLIBNAME=$(PSXTITLE).a
+ 
+ CAPFILES=cap_alloc cap_proc cap_extint cap_flag cap_text cap_file cap_syscalls
++DEPS := $(ATOMIC_LIBS)
+ CAPMAGICOBJ=cap_magic.o
+ PSXFILES=../psx/psx ../psx/psx_calls ../psx/wrap/psx_wrap
+ PSXMAGICOBJ=psx_magic.o
+@@ -122,7 +123,7 @@
+ 	$(CC) $(CFLAGS) $(CPPFLAGS) -DLIBRARY_VERSION=\"$(LIBTITLE)-$(VERSION).$(MINOR)\" -DSHARED_LOADER=\"$(shell cat loader.txt)\" -include ./libcap.h -c execable.c -o $@
+ 
+ $(CAPLIBNAME) $(MAJCAPLIBNAME) $(MINCAPLIBNAME): $(CAPOBJS) $(CAPMAGICOBJ)
+-	$(LD) $(CFLAGS) $(LDFLAGS) -Wl,-soname,$(MAJCAPLIBNAME) -o $(MINCAPLIBNAME) $^ $(MAGIC)
++	$(LD) $(CFLAGS) $(LDFLAGS) -Wl,-soname,$(MAJCAPLIBNAME) -o $(MINCAPLIBNAME) $^ $(ATOMIC_LIBS) $(MAGIC)
+ 	ln -sf $(MINCAPLIBNAME) $(MAJCAPLIBNAME)
+ 	ln -sf $(MAJCAPLIBNAME) $(CAPLIBNAME)
+ 
+@@ -130,7 +131,7 @@
+ 	$(CC) $(CFLAGS) $(CPPFLAGS) -DLIBRARY_VERSION=\"$(PSXTITLE)-$(VERSION).$(MINOR)\" -DSHARED_LOADER=\"$(shell cat loader.txt)\" -c psx_exec.c -o $@
+ 
+ $(PSXLIBNAME) $(MAJPSXLIBNAME) $(MINPSXLIBNAME): $(PSXOBJS) include/sys/psx_syscall.h $(PSXMAGICOBJ)
+-	$(LD) $(CFLAGS) $(LDFLAGS) -Wl,-soname,$(MAJPSXLIBNAME) -o $(MINPSXLIBNAME) $(PSXOBJS) $(PSXMAGICOBJ) $(MAGIC) $(PSXLINKFLAGS)
++	$(LD) $(CFLAGS) $(LDFLAGS) -Wl,-soname,$(MAJPSXLIBNAME) -o $(MINPSXLIBNAME) $(PSXOBJS) $(PSXMAGICOBJ) $(MAGIC) $(PSXLINKFLAGS) $(ATOMIC_LIBS)
+ 	ln -sf $(MINPSXLIBNAME) $(MAJPSXLIBNAME)
+ 	ln -sf $(MAJPSXLIBNAME) $(PSXLIBNAME)
+ endif
+@@ -142,7 +143,7 @@
+ 	$(CC) $(CFLAGS) $(CPPFLAGS) $(INCLUDE_GPERF_OUTPUT) -c $< -o $@
+ 
+ cap_test: cap_test.c $(INCLS) $(CAPOBJS)
+-	$(CC) $(CFLAGS) $(CPPFLAGS) $(LDFLAGS) $< $(CAPOBJS) -o $@
++	$(CC) $(CFLAGS) $(CPPFLAGS) $(LDFLAGS) $< $(CAPOBJS) $(ATOMIC_LIBS) -o $@
+ 
+ libcapsotest: $(CAPLIBNAME)
+ 	./$(CAPLIBNAME)
-- 
2.98.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
