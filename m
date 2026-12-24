Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04717606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 18:00:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=qgFoxsnF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=VBmefOqM
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 93DBA60703;
	Thu, 24 Dec 2026 18:00:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7FgPgpStL1Un; Thu, 24 Dec 2026 18:00:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 6D87D6085A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798135252;
	b=LTFIdGYkrw2Cp+YPGRR20cdMSyFyLNgx9dF+cOKOQtiMqod0qVbB5837x0Bc40pKk1bf
	 msbLCZxUpeeXajr6LVmOfTv912HiCwHfp9WxndrV/8rjLAeaeeIUsD4qi/KJEBwdArqsh
	 xqClJbHqX+pItAMQ/QDinYVZAb2cP3y3P/m3lmCbq4UctHGgesGJO/VdXAqvclnPzWCMC
	 7Q6EAHoc1KB2OvMDEc8Jf9FUA6oQrp1rMkJ8jmMlfxU6Kznuqdf0GIWmXl+WcW9g16+yU
	 6T9EyAXIVPDXZ+gK7m+puy/0X+O9AMfu/FccAg/bm55p9HVm00OlZABxegQYM1KT8rg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798135252;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=TPxYAGZI0rIalgpRmrDqP1VKFXCdronFGDDd/XqJOEA=;
	b=F8E0zjgbt4JVDE+Jlvd6F48krNKDnk90yQ8YdEjIvZF5//wDHNfp7TNAuyNcXNvPCYzi
	 krj850aobW6/DQ/La10LfaWp1mMnfX7dHgArmiWQ8jHTDW6jzUI4SqDVpBSAK0cg+MkWn
	 72GP9Q+uoIQ/EFF7IA8yN0MJqC6oYQdP/NMFs90UOMV2FulwYXf6I6iRyxP4ejT1S0oxu
	 X7KALaTI7K4NP4eWc1x/KQjv/mAEHj93yG3XG3+2bpzDrQ3hlpRaQ2G/8Nltd/7YD2kHl
	 vuENtgp37b6QSG2GqAZLMwNVz4GV9aUqphZQEYxQGBTmQEDvDSj1pRS6ICMB914WfSQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798135252;
	bh=TPxYAGZI0rIalgpRmrDqP1VKFXCdronFGDDd/XqJOEA=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=qgFoxsnFdeJ1ekNY5qhruxPMl5dSVt2ASY/8pc/c4ffYGIB+oOzUjelYFOjWpvWlQ
	 kC3fqqbse/h4EccLmek0qQRSZHzIthWcDPcDv0jCP7G3teDDndzMgqSGOj4LMovKj6
	 RkBArBAGReXaLjjH6vHljNFb5hBYZohAIrYbzLyG3Ug2XwZ2BHDxm2UNDCHY54NhHZ
	 l/ChYHILoneeROhTloYNy67H7yEibLqy5v0l4CaN4ekpJFO00G92oi7OpBSoTdWw/t
	 EhRz4n7PDqhLYrIgvmt/ns5TXBlDFHJn7v1KL0M2BpXdRZn7PPRguDodY9XEOfpRsM
	 4DFWaGiv0T1KQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6D87D6085A;
	Thu, 24 Dec 2026 18:00:52 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 92C7DBEC
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:00:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 848F34019B
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:00:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id R3mBvrkawV7Y for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 18:00:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 2E403405F2
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.101;
 helo=smtpdh16-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=VBmefOqM
Received: from smtpdh16-2.aruba.it (smtpdh16-2.aruba.it [62.149.155.101])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 2E403405F2
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:00:45 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gn7LxReaGFTWRgn7LxBSLi; Thu, 24 Dec 2026 19:00:43 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798135243; bh=Re+z5H3apznm11cIVXlS1f/qu94Yxbk9XNpX97/lZjk=;
 h=From:To:Subject:Date:MIME-Version:Content-Type;
 b=VBmefOqMSANyVrE6ES/w7R9tG2/YIprYcceVgGdEPdTHTTSyIcji5ZtmZpyMnflU0
 V2kZ0kdobohvSqsMJjw/Aou+V6K5qIPR2ZWe77wgSyjtooL4oPdShnhnMJO5MQVIr+
 h/ugeRjWSaO2aJ8mhk8ZK6MMOnPQTy6UHevw0+KdUDlzdGJ+Y6XXVbY7rO5gsnPa1t
 o/ngNbEw1xlJ2Q1X8Hqql/9LkxPJxrN/bkB1dmQkdf5dQPk19FBEzZNuc0yihburAA
 2udWAYX2OlWkAVpzEdBHmnBl1PF0KfQwwj5h3SEB8skTwkuHl/M6tOxAsRrfVr24xT
 epPY78/6E90zQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Fabrice Fontaine <fontaine.fabrice@gmail.com>,
 Waldemar Brodkorb <wbx@uclibc-ng.org>
Date: Thu, 24 Dec 2026 19:00:43 +0100
Message-ID: <179813524386.2708924.2761611456256709289.br-v2-4@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfEIB6NZQ3EXHCQI2sEwNq6Qy1ygkDk9BzqcO14upRyxnj+f60BqDqbj9WWncsq4jbn8256eNWaDKWN8wlPC6ALR8bTKsJomcmp1bbyPpGnr8zfA+Hbfq
 kC+vxKHoAw/7PpJ0lQ5cOcv8vK8pINN6EF7PnWkLkWkg8J5ZQoitwKJAw87k4+FiJ/qfcg5BtEbpq2nUZHCuSa7uGHdMsIYccDh4SHkYNp+Hfkb/DmMwgyU3
 VzjLOJ2bVpr/E6eMjGD1mD25vaqTtp/Xcuny2SQLw8znhGkGJvBRMftMHIvUlteExOp7BgW69b6VsjDklqP8hrf6gywnzb11lnICrvh+q0lQa5xWiMEz9IK1
 k+FC0310
Subject: [Buildroot] [PATCH v2] package/freeipmi: check that iopl is
 declared before testing the symbol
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

AC_CHECK_FUNCS declares iopl itself. MicroBlaze defines __NR_iopl
and uClibc-ng builds the wrapper, but neither sys/io.h nor asm/io.h
is available to declare it in the KCS driver.

Check the declaration first, as for inb and outb. Keep the link
check for systems with a declaration but no implementation.

Fixes: https://autobuild.buildroot.org/results/2deb96ca25eaf56b44c7020b09ec8b94fccf4a7a
Fixes: 663f39c88c01 ("package/freeipmi: new package")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Changes v1 -> v2:
- Check the declaration in configure before testing the symbol.
  HAVE_IOPL is unset on MicroBlaze and set on x86-64 glibc.

https://patchwork.buildroot.org/project/buildroot/patch/ef6e250ccb2c71ea2354d32cbbd7737d008d1e8e.1798062664.git.giulio.benetti@benettiengineering.com/

 ...figure-check-the-declaration-of-iopl.patch | 32 +++++++++++++++++++
 package/freeipmi/freeipmi.mk                  |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 package/freeipmi/0001-configure-check-the-declaration-of-iopl.patch

diff --git a/package/freeipmi/0001-configure-check-the-declaration-of-iopl.patch b/package/freeipmi/0001-configure-check-the-declaration-of-iopl.patch
new file mode 100644
index 0000000000..0f6b05c7d7
--- /dev/null
+++ b/package/freeipmi/0001-configure-check-the-declaration-of-iopl.patch
@@ -0,0 +1,32 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Thu, 24 Dec 2026 15:30:00 +0100
+Subject: [PATCH] configure: check the declaration of iopl
+
+AC_CHECK_FUNCS supplies its own declaration. On MicroBlaze with
+uClibc-ng the symbol links but neither I/O header declares it.
+Check for a declaration using the same headers as the KCS driver
+before checking whether the function links.
+
+Upstream: Sent to freeipmi-devel@gnu.org on 2026-12-24 (v2)
+    Message-ID: <179812561818.2374092.13159810302181671296.freeipmi@benettiengineering.com>
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+diff --git a/configure.ac b/configure.ac
+--- a/configure.ac
++++ b/configure.ac
+@@ -486,7 +486,13 @@
+ AC_CHECK_FUNCS([getline getprogname])
+ AC_CHECK_FUNCS([strerror strerror_r])
+ AC_CHECK_FUNCS([flockfile fputs_unlocked fwrite_unlocked])
+-AC_CHECK_FUNCS([iopl])
++AC_CHECK_DECL([iopl], [AC_CHECK_FUNCS([iopl])], [], [
++#ifdef HAVE_SYS_IO_H
++#include <sys/io.h>
++#elif HAVE_ASM_IO_H
++#include <asm/io.h>
++#endif
++])
+ AC_CHECK_DECL([inb], [AC_DEFINE(HAVE_INB, [1], [Define to 1 if you have `inb' function.])], [], [
+ #ifdef HAVE_SYS_IO_H
+ #include <sys/io.h>
diff --git a/package/freeipmi/freeipmi.mk b/package/freeipmi/freeipmi.mk
index 38a9adff37..a963eb9d1d 100644
--- a/package/freeipmi/freeipmi.mk
+++ b/package/freeipmi/freeipmi.mk
@@ -14,6 +14,8 @@ FREEIPMI_LICENSE_FILES = \
 	COPYING.sunbmc COPYING.ZRESEARCH
 FREEIPMI_DEPENDENCIES = host-pkgconf
 FREEIPMI_INSTALL_STAGING = YES
+# 0001-configure-check-the-declaration-of-iopl.patch
+FREEIPMI_AUTORECONF = YES
 # Disable checking for /dev/urandom and /dev/random through AC_CHECK_FILE
 FREEIPMI_CONF_OPTS = --without-random-device
 
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
