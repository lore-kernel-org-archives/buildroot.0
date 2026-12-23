Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAF75606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 21:51:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=EAZ4oUUA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Y60EMkzX
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A7F07808C1;
	Wed, 23 Dec 2026 21:51:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0d2oY9VTysSh; Wed, 23 Dec 2026 21:51:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org BCFC8808C4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798062714;
	b=IjzLpc1FvuDwd1HYPPGXxokR+caPO34E/X/pwv8sNVnYqTjyKGCJJcJXkyULXfRWB2OM
	 7TEdAJdGmBdEieep5dk0xN9+GlaAVJ/gNCKVZxlwkGtzykFLBNkbnJWFJwPVj8aSQHkmE
	 6mlpbOKTaHF7nlHAXbtVETni4f0hBq6wL5NC7Kodmc/H/dslS18XORv89fDBHVQ1VDX9z
	 8Um3ZcS2iHNbHebpFJDz8HdnSogof9qPjDdqXx6IpmhatAmUlkwkIdCTf6wk+Is0CSB2z
	 l5mqjxk6TQoLLhgklQIUrcqH5KWIjSXePr2UHvEzM7yyKQWFuO0sxUlAt41pF/tBk4A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798062714;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=AgvZpE2zHQ/pMlgFdjB20Z+dIOYuf3unwBqoYQYejoA=;
	b=lmLli/3L1C/+OSoFHbv+1GMmxESvqMODUvzXTS8hsciEELFtbOP7Bqt4S4+Jss19Ln/8
	 ulUluA3hz6C7K83LxZLXo5pOMIkuHi91hElVS5EdYtKFEu71fIqEyLNFPOaED0rXHP4LI
	 4VklIgOhnsi7PjO/8MEGtbsGatJQzf4V3jupcSTdXBuY/WwSeOEapWd/24kscwYZDqCDh
	 nt8neq0NaCLDAtKElNjjRmE9O+4TCfJABpAsBn2CciDD6G55yay1Iypse6c1Ue116PcBw
	 0y0lvFnHAvXCqPa1zfNfyjXr3w/NApVzJ0uS3Rf/5llzFnYMG2M7StdSPUhsFmLGpnA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798062714;
	bh=AgvZpE2zHQ/pMlgFdjB20Z+dIOYuf3unwBqoYQYejoA=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=EAZ4oUUAG82D2JVJRnG+9lLkmKW2XGehb0n61lT++3ApbSwF61e8umD+VhRdeMOWY
	 IyvfXPi2ufyAK7KM40FgKCi6xjCd6Ftupvdt7Ob9XwYkN1wsb0Dy5SsHgcoc0cWLq8
	 JBQui3elkoKRhzUWBzB2k6LquLfeRPT5mvk9hpTXxGoXSknRQiV5hjGbcOK26nY6Tt
	 Kdm7UTWrbNwM28bMgegEwSG/Dqlr2pHYFuVEjB+8Cc8kuebqYm7MgCfwfJr+7sdQYZ
	 BWY4L7txVpYihoy/f8nSGVR8zYl7LT2wbFcCjEWVpt5RfNJ9fuppmzhOUkybP09WdR
	 LVftzbU7h6Pig==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BCFC8808C4;
	Wed, 23 Dec 2026 21:51:54 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 2DA7B2F5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:51:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 1F57A60AE1
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:51:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8oH_keaz-9sr for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 21:51:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org CBE1D608B9
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=Y60EMkzX
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp3.osuosl.org (Postfix) with ESMTPS id CBE1D608B9
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:51:51 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gUFTxpew9kTaPgUFTxQkcv; Wed, 23 Dec 2026 22:51:51 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798062711; bh=+otsjL3hLIqTzbw0ZFW5ApstixnXLpLYuAAsg0JAgi0=;
 h=From:To:Subject:Date:MIME-Version;
 b=Y60EMkzXfzBAMRP/KLGE9A/ftgNfmH1wgm+ZE8m5A6F0Y0ZB6sEFy5QPjbdj6ga95
 zSAzcEVVuzGnu+DwdbHih6i4MA7LkzYUj8Uu+YPAVc1uCsyBzJLxore+Y2n3mWI+to
 q/ph1I5UGZ5xuZDtdO3kIih98QoA7G2/rDV7n8KLV+4np9KMLsQD1awAUkN+PQwYOh
 KItt1V2X0fiKaFxEoJMzWLuDkAdSv1TL47SVcRegnpxwJrxw9gCm70oupP/wAHiOvX
 p6EVTmBkhKsKrVTTS0jHz+2bIuj0MNxzHjtx1eh2llg1PNgR+MXMd4Ut4bT/r/JYWI
 2tMF34pZgbfzg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Luca Ceresoli <luca.ceresoli@bootlin.com>
Date: Wed, 23 Dec 2026 22:51:44 +0100
Message-ID: <daa0356ad75d7b1ebf69bcd27573653f3412794c.1798062664.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <e788c9bb66cb5473ec05b0db0c500996a3f77f57.1798062664.git.giulio.benetti@benettiengineering.com>
References: <e788c9bb66cb5473ec05b0db0c500996a3f77f57.1798062664.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfBKYpi5x5AcVNx4TzZTiLpHp6+578ESOsTIxuTlx6haulgTgNAwNl7kCmQEAtw6jJVRJUJV4X8oKpFx2Ux5jw0iYpoGjjab6rllgDs54j1KBp0t4SJ1E
 su2122sIV1ToR+Fndfrka02DUfHduoaQAFAgbjQCdieL142V9Nwo3eluFbpSUarN7LAgvKcdvsevGx34VvgCgIN+K0p62JjWpWr28EbD6w+w18yn/IDlWJhM
 FIe+u9506L7eiy78sc2Cg5jC6tRLq3yjtfe7ZVrdQBg=
Subject: [Buildroot] [PATCH 06/10] package/libpjsip: fix build with uClibc
 LinuxThreads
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

uClibc-ng defines _POSIX_BARRIERS for LinuxThreads but does not
implement pthread_barrier_init(), pthread_barrier_wait() or
pthread_barrier_destroy().

Use PJLIB's existing condition variable fallback for LinuxThreads.
Continue to use native barriers with NPTL.

Fixes:
https://autobuild.buildroot.org/results/602b7680012b547a3456021762f355f2307c5624

Fixes: a266be923f5a ("package/libpjsip: security bump version to 2.16")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...er-fallback-with-uClibc-LinuxThreads.patch | 65 +++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 package/libpjsip/0002-pjlib-use-barrier-fallback-with-uClibc-LinuxThreads.patch

diff --git a/package/libpjsip/0002-pjlib-use-barrier-fallback-with-uClibc-LinuxThreads.patch b/package/libpjsip/0002-pjlib-use-barrier-fallback-with-uClibc-LinuxThreads.patch
new file mode 100644
index 0000000000..c4725484ff
--- /dev/null
+++ b/package/libpjsip/0002-pjlib-use-barrier-fallback-with-uClibc-LinuxThreads.patch
@@ -0,0 +1,65 @@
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
+Upstream: https://github.com/pjsip/pjproject/pull/5600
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
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
