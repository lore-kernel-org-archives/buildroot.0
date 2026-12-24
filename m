Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F143606A31F
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 18:01:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=pVGnholO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=fwtBs3D1
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0F0F9605D4;
	Thu, 24 Dec 2026 18:01:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id P8BdQbejTO5L; Thu, 24 Dec 2026 18:01:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 17011606EB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798135270;
	b=J/nY7jggWunRdeKtyu3IVKrrtAgOWYpvf+jv9d6dHR/KzMor63CC5ZVgu6QNaz3WqQ2O
	 je/vgDtUh49SI5/SapKRwXQkwjEbp6DDOGwQY1WOEMswvnDjpZkWcO8xRCnAkNNykUjJY
	 XM6KwCi1XAcuP7FXsJdwDVPmsOEWPhaTm6JYt/oyNUBL7j4XQqVqRjtMcoH65yfaqHt4z
	 ETfNDTJ8X7d3780KERU80zAmWl41m6L6GOVtF0wEztE6owOiY2wntP4Lco5OFARFe3ZaQ
	 KV+bYvABwjVaxngceAk/ZBPkjx49/JoDDEuI5MB1vOkMqkvF9n8y/5CmLfis3/rCqMg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798135270;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=0RN1+ClHggvL+h4fXEPJxn0zKXEgCPQMUZ5ZkMlU2CU=;
	b=YH1lFgKGFaoY2SioU1hccao3o7fx2F/VErmNTqCylr58IUZ7nsnqATYYRAz5H+SNX4PQ
	 9dUH8KDdpx+A/jszTjUi8kpU36ZiQRsQ8c0fmHcA8uzsLChHDnS1K9rNnNIlrv+1glsZ/
	 NOaLlG4rEsiKCD6YgnSUXaYphaI+Oj53HFfUOdY0cGik7acXQpNsr3RS0+kugxa6aGnIx
	 4EwjObkbf2N0pZhTKehJagQEMQt4A1ltqRdWs80rnWaL+2yNKalXaBIJ8c4wGyS+0Xt+J
	 sKTRur2BT22EOnSNxTnOrIY6ZLnN2+vHeIUERbHSn89SJZuzCAHWEtrjTLDIQqz4yTg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798135270;
	bh=0RN1+ClHggvL+h4fXEPJxn0zKXEgCPQMUZ5ZkMlU2CU=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=pVGnholOVuRO8LKpLaBpc1UHL6HLEF0wjq9FnvEC/t2RAF9SMCwyAIBFAdBKDHUff
	 w7j8YG7k7dPAV0QGK/FgOn1y0WminaGPWDa5iu1wNmVRGm24jAluA8MpW1msECMzU7
	 xUCZZ8TF4vhi7As8hUY6AMesI+lB8HvzOEgkBNxO0Cu7vefbxMeL7iOOLFKQsA4Bf4
	 MIfnMp/5FsfD9FqVAxqo9tndrAClKaoYTMtufS1xrgVq2YnT0kqGmTmZzKXwI9M8Wt
	 S03JeaarFniGnJkie6JIdlDSpmFUGx0M2ISV0SnnNq5tlZeGOxzetk6z1lUT+uqOF5
	 3fQcfKIeyjAew==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 17011606EB;
	Thu, 24 Dec 2026 18:01:10 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id A7FF575
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:01:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9A1AA405B7
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:01:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id c8Ezw508B0A2 for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 18:01:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 507954019B
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.101;
 helo=smtpdh16-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=fwtBs3D1
Received: from smtpdh16-2.aruba.it (smtpdh16-2.aruba.it [62.149.155.101])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 507954019B
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:01:07 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gn7ixRekJFTWRgn7ixBSPh; Thu, 24 Dec 2026 19:01:07 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798135267; bh=2lw/+pfD4bu8TBisq6k36sqLVuT8UwLzA22jCNMsnP8=;
 h=From:To:Subject:Date:MIME-Version:Content-Type;
 b=fwtBs3D1q+OZu+E+NWBATJPQ7/5532djRb1ucziPNiZ1do+btwny25fja2AZegrjM
 Za1eKlS9zeCQ8Y659/OOX/NEV+7YTvonnHoIb59xrxcm6+E2/gmnd/pvwJoRAvQcL4
 WKwUZim6plB6F/BRYMIL3qWO7kHgUo6WX3oz2a/31wyPokUsGGI3TRf/xZmI+ikW+W
 dWiCjqK0gDvi1box3hHVg2XHa8nTUA2xs0SLsuOQ2rmPV+xuRVNVV5n6+Hsh7BIw1j
 cxF/vAsrzIu/2cDIXzwgY7VyUC46HPJP+JaTSpEoUOj4Tr+kmEdH251HfplG5BKxXA
 yp0RbJBoersqA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Waldemar Brodkorb <wbx@uclibc-ng.org>
Date: Thu, 24 Dec 2026 19:01:06 +0100
Message-ID: <179813526693.2708924.5768226362976907467.br-v2-6@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfOuNVx1RvhYr4mu1qFbrsNJlNFStW6mmwpSBKk0yW6ey7R2avXoeNTBIIACPsM5Zu6DQIP+2W73B2Qh5B9lLVOA+WAV/AC2M1WYXAhrZKUXRcR4lsGTm
 YRC3qklZzXt+lhU8vQqekkT0zmJC8/GFSZHxavQtHmhhOW9QzwUNLcpNd1ycmOaiKgpDOJ+U+f8luAqQvVxJ6TJO7ukeFLAFvYmloUige7wx8TcQSRQZc3eP
 v4q3LYpqPo6VS4AAdHY0SlUahqnfPHyJyB2Ye5sU5duuTkL9B1nzxpAIGD49U6i8atQBCsbS9bseYH9CmGDIU/bX2VXCx/gJSAdrz3dnMb1CeuUe+mD7Aocp
 1cjgKvvB
Subject: [Buildroot] [PATCH v2] package/libpjsip: work around missing
 uClibc-ng LinuxThreads barriers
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

uClibc-ng advertises _POSIX_BARRIERS with LinuxThreads even though
the barrier functions are missing. Use PJLIB's condition variable
fallback until toolchains carry the uClibc-ng fix. NPTL continues
to use native barriers.

Fixes: https://autobuild.buildroot.org/results/602b7680012b547a3456021762f355f2307c5624
Fixes: a266be923f5a ("package/libpjsip: security bump version to 2.16")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Changes v1 -> v2:
- Document when to drop the PJLIB workaround and reference the
  separate fix sent to uClibc-ng. Tested LinuxThreads and NPTL.

https://patchwork.buildroot.org/project/buildroot/patch/daa0356ad75d7b1ebf69bcd27573653f3412794c.1798062664.git.giulio.benetti@benettiengineering.com/

 ...er-fallback-with-uClibc-LinuxThreads.patch | 70 +++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 package/libpjsip/0002-pjlib-use-barrier-fallback-with-uClibc-LinuxThreads.patch

diff --git a/package/libpjsip/0002-pjlib-use-barrier-fallback-with-uClibc-LinuxThreads.patch b/package/libpjsip/0002-pjlib-use-barrier-fallback-with-uClibc-LinuxThreads.patch
new file mode 100644
index 0000000000..829efe2f00
--- /dev/null
+++ b/package/libpjsip/0002-pjlib-use-barrier-fallback-with-uClibc-LinuxThreads.patch
@@ -0,0 +1,70 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Wed, 23 Dec 2026 22:14:56 +0100
+Subject: [PATCH] pjlib: use the barrier fallback with uClibc LinuxThreads
+
+uClibc-ng advertises _POSIX_BARRIERS even with LinuxThreads, where
+pthread_barrier_init and related functions are not implemented.
+Use the existing mutex and condition variable implementation in
+that case. Keep native barriers with NPTL.
+
+Upstream: Temporary workaround for uClibc-ng LinuxThreads.
+    Drop when supported toolchains no longer advertise _POSIX_BARRIERS
+    without barrier support. The libc fix was sent to wbx@uclibc-ng.org
+    on 2026-12-24, Message-ID:
+    <179812561820.2374092.8458175240848770446.uclibc-ng@benettiengineering.com>
+    https://github.com/pjsip/pjproject/pull/5600
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ pjlib/src/pj/os_core_unix.c | 13 +++++++++----
+ 1 file changed, 9 insertions(+), 4 deletions(-)
+
+diff --git a/pjlib/src/pj/os_core_unix.c b/pjlib/src/pj/os_core_unix.c
+index d3c0ee6..8c181ce 100644
+--- a/pjlib/src/pj/os_core_unix.c
++++ b/pjlib/src/pj/os_core_unix.c
+@@ -165,8 +165,13 @@ struct pj_event_t
+ };
+ #endif  /* PJ_HAS_EVENT_OBJ */
+ 
++#if defined(_POSIX_BARRIERS) && _POSIX_BARRIERS >= 200112L && \
++    !defined(__UCLIBC_HAS_LINUXTHREADS__)
++#  define PJ_USE_PTHREAD_BARRIER 1
++#endif
++
+ struct pj_barrier_t {
+-#if defined(_POSIX_BARRIERS) && _POSIX_BARRIERS >= 200112L
++#ifdef PJ_USE_PTHREAD_BARRIER
+     /* pthread_barrier is supported. */
+     pthread_barrier_t barrier;
+ #else
+@@ -2260,7 +2265,7 @@ PJ_DEF(pj_status_t) pj_event_destroy(pj_event_t *event)
+ #endif  /* PJ_HAS_EVENT_OBJ */
+ 
+ ///////////////////////////////////////////////////////////////////////////////
+-#if defined(_POSIX_BARRIERS) && _POSIX_BARRIERS >= 200112L
++#ifdef PJ_USE_PTHREAD_BARRIER
+     /* pthread_barrier is supported. */
+ 
+ /**
+@@ -2308,7 +2313,7 @@ PJ_DEF(pj_status_t) pj_barrier_destroy(pj_barrier_t *barrier)
+     return PJ_STATUS_FROM_OS(status);
+ }
+ 
+-#else   // _POSIX_BARRIERS
++#else   // PJ_USE_PTHREAD_BARRIER
+     /* pthread_barrier is not supported. */
+ 
+ /**
+@@ -2374,7 +2379,7 @@ PJ_DEF(pj_status_t) pj_barrier_destroy(pj_barrier_t *barrier)
+     return pj_mutex_destroy(&barrier->mutex);
+ }
+ 
+-#endif  // _POSIX_BARRIERS
++#endif  // PJ_USE_PTHREAD_BARRIER
+ 
+ 
+ ///////////////////////////////////////////////////////////////////////////////
+-- 
+2.47.3
+
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
