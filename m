Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 250D3606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 23:19:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=BtCeOgPq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=U11L4low
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id EB8D140BEF;
	Wed, 23 Dec 2026 23:19:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GiQif0zKuvLJ; Wed, 23 Dec 2026 23:19:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org A936240BFB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798067942;
	b=ieQ8M9lnEMXq6q0QP/36Gi8XcZxNW+zXokG8bTz4/aWbgclm6+SDV49fv6pg9BJDEQoN
	 4B32Xbs/ZVII49vFRwCNRo+Ups9paIp735CGUfkYQuDizd+/8y8JuyoPjaboBOkJaQ8Fi
	 82qADzJEgZwN4mx+zzdttB+WlEocCFxsZgbftHz8qHUfjGREzTmHuv2a2X3Pv5v2tv/hN
	 sqflgyJeolWbn0Vd8LqM2hSbPasSD87BWoIyM7C4GqF3hh2Z5dz3zcuUZe5p+UaMkdW4V
	 AUIZ5TnuYXwRwbm2bbONoHJDuByLu9Lh0hqJBlBi5cQhR7QyIyyCOOVrTmoY53gC7mQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798067942;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=hjTZ1+MXhX+FNaaD1IfypOrV49vQx6UeTuul1pHnwaQ=;
	b=nkfTCNBE8ZD7zstMpqfmR0SZmYcHL0uDBtZEsKbMrzbyACKuYo6sFDBjNPVWh8RfPnHU
	 a0QxlN2imsdrmY60BgA5LgmsA1rrxK03Ao7tXTfYCajJQscZyMPZdgMy8JFYnQXm1CinP
	 bkuoJ1U80Na9fGJ+1k+1NRdlDWWO4nDzajYjYC1bXtgMt43GnH9yQDYVH5tidkvND8iTN
	 dJlQhN8A+SE9cEgJllFxwKN8crAUY1jce76FW8sZgpwmL814AsdWyHaBC4FaPLZ5c9Vmu
	 WFpHI7IK1t8Gq+RYOAHNDVuVNdVdIXkmGU/R/RIfG5SLm/KKqnDeJFsFZO+aO2904OA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798067942;
	bh=hjTZ1+MXhX+FNaaD1IfypOrV49vQx6UeTuul1pHnwaQ=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BtCeOgPqi/hwCeUWvnwRMoTCiwLmrvimEo7vqlzR1GnxP+P8w/Wx8nIct2x4Mw2XN
	 N7qzmD6qlyw0GmeYLEmxdAlMbNboZ7QgRd75ZMK6DysULQFtDxgpQxYy1P87V9tUxs
	 Ex604HsARZTJVgDBNXykgJ968JlNY+EDSUYN1VxkZsd4lumkLm3gojCM/ACJa5Wj8f
	 NEeE2zzJY49n+yehTCcYJXCuEo3Lgnq2iDFj0IC5NU4bf3fklZGcdGQsL4/yS3p1MU
	 2d1Bg5IYBAr9Zkf+K+QEO/cX4L3XIyfFtUUOHQSR/2O7ji9ueYCubj89Sen0nEgNTH
	 8KwAWtBeCzLzA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A936240BFB;
	Wed, 23 Dec 2026 23:19:02 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 758853C4
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 23:19:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7326C60708
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 23:19:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id u0lm-lSzbTYG for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 23:18:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 852A3606FD
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=U11L4low
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 852A3606FD
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 23:18:57 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gVbjxpzvpkTaPgVbjxQrE8; Thu, 24 Dec 2026 00:18:55 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798067935; bh=X3s2pFBO86HKMUITPdf5B2aoT+2DQ2ic4PCbLMB5ku0=;
 h=From:To:Subject:Date:MIME-Version;
 b=U11L4lowD2nG1SiluqYhayGH/0e6qRO1dCCwVQ4UMhs7qSOvZ/i9KEDunzgh8grdT
 bfgfEw+UdHYj4yVYdg+q1Igbs8J0NOg3F9YGQSvqLTVuWsOFODHgL2l3bjKj5QEkKq
 pWJjVRzdyeXIUbLdYH4eDd2KN0zshcxWMjUbKq8wjaK81FCUBnWbsD0rb8phGTv+Ft
 ba0vI5Nspq62dqCHofjCYLBJvlJEDaOuOFzAz6ViiVfhbiLKPDV6A6Q/WP/A3dg4cy
 UJ/iDhGpcuTomcUKJgskSzwOH2yt9ytgXQnaq2S5NOqGONQulmjgRKMfXQ+9BtAWwv
 nogTnc37W4O1g==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Thu, 24 Dec 2026 00:18:54 +0100
Message-ID: <20261223231855.1816411-3-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223231855.1816411-1-giulio.benetti@benettiengineering.com>
References: <20261223231855.1816411-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfD6GoibOo2TYW5ycZXkJoK8wK6dFJ72XOc27WVGkkC/dZ6bNMjIbA4Ku23X7YsT7mbx287HKf0IWN9lu2cTWV5xNo19UCdoyUyvqXS2hGpgRR5w9b5Ba
 YqVI7ct9Og3K0qnekfl1oX26/D5SmtWz+2WyXd6ZVW+Ph/13Gg8/LfPBH8Yl9kg1TwdAu7F2LRuJOet6WJh0Gbk1HzqEwBpDcVOprps5fV84z9Fo0C1l6jPT
Subject: [Buildroot] [PATCH 2/3] package/libtraceevent: fix out-of-bounds
 write in kbuffer_read_buffer()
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

Backport an upstream fix: when the events fill up the buffer given to
kbuffer_read_buffer(), the missed events count is written up to 8 bytes
past its end. libtracefs calls it with such a buffer, in
tracefs_cpu_write() on the stack.

The bug came with version 1.8.5.

Fixes: a05d26887a45 ("package/libtraceevent: bump to version 1.8.5")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...of-bounds-write-of-missed-events-in-.patch | 108 ++++++++++++++++++
 1 file changed, 108 insertions(+)
 create mode 100644 package/libtraceevent/0002-kbuffer-Fix-out-of-bounds-write-of-missed-events-in-.patch

diff --git a/package/libtraceevent/0002-kbuffer-Fix-out-of-bounds-write-of-missed-events-in-.patch b/package/libtraceevent/0002-kbuffer-Fix-out-of-bounds-write-of-missed-events-in-.patch
new file mode 100644
index 0000000000..241669388c
--- /dev/null
+++ b/package/libtraceevent/0002-kbuffer-Fix-out-of-bounds-write-of-missed-events-in-.patch
@@ -0,0 +1,108 @@
+From 80720eba6b83285defda0da5f4be2b556a33b952 Mon Sep 17 00:00:00 2001
+From: Frank Heimes <frank.heimes@canonical.com>
+Date: Wed, 18 Nov 2026 08:40:23 +0000
+Subject: [PATCH] kbuffer: Fix out-of-bounds write of missed events in
+ kbuffer_read_buffer()
+
+kbuffer_read_buffer() stores the number of missed events after the
+copied events, if the buffer has room for it. But the check for the
+room is wrong:
+
+	if (len + kbuf->start <= word_size + buf_len)
+
+It is true whenever the copied sub-buffer header and events fit into
+the buffer, which is always the case at this point. If the events fill
+up the buffer (which is common, as callers pass a buffer of the
+sub-buffer size), the missed events count is written up to 8 bytes
+beyond the end of the buffer, and the MISSING_STORED flag is set,
+which makes kbuffer_load_subbuffer() read the count beyond the end of
+the buffer as well.
+
+For example, libtracefs tracefs_cpu_read() and tracefs_cpu_write()
+use kbuffer_read_buffer() for memory mapped ring buffers with a buffer
+of the sub-buffer size (in tracefs_cpu_write() on the stack). Running
+the libtracefs unit tests under valgrind shows:
+
+  Test: trace cpu pipe ...missed events -1
+  ==6341== Invalid read of size 8
+  ==6341==    at 0x48A5F34: ??? (in /usr/lib/x86_64-linux-gnu/libtraceevent.so.1.9.0)
+  ==6341==    by 0x48A9177: kbuffer_load_subbuffer (in /usr/lib/x86_64-linux-gnu/libtraceevent.so.1.9.0)
+  ==6341==    by 0x400D82C: read_trace_cpu_file (tracefs-utest.c:2015)
+  [..]
+  ==6341==  Address 0x8676a90 is 0 bytes after a block of size 4,096 alloc'd
+  missed events 796093548
+
+Fix the check to only store the count when the header, the events and
+the count fit into the buffer.
+
+In addition, the flags were OR'ed into the int "len". As MISSING_EVENTS
+is bit 31, this makes len negative and sets the upper 32 bits of the
+8 byte commit field due to the sign extension. Use an unsigned long
+long for the commit value instead.
+
+Cc: Benjamin Drung <benjamin.drung@canonical.com>
+Cc: Jamie Dolan <jldolan@us.ibm.com>
+Link: https://lore.kernel.org/f9679ddfe2224258445c592e53d605b3a317d31f.1794988946.git.frank.heimes@canonical.com
+Fixes: b3f5849527ae ("libtraceevent: Save missed events in kbuffer_read_buffer()")
+Link: https://bugs.launchpad.net/bugs/2172071
+Signed-off-by: Frank Heimes <frank.heimes@canonical.com>
+Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
+
+Upstream: https://git.kernel.org/pub/scm/libs/libtrace/libtraceevent.git/commit/?id=72713edce03979072ad52d4ed969d761bcac6f05
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ src/kbuffer-parse.c | 14 +++++++++-----
+ 1 file changed, 9 insertions(+), 5 deletions(-)
+
+diff --git a/src/kbuffer-parse.c b/src/kbuffer-parse.c
+index 4a38408..f5d3c38 100644
+--- a/src/kbuffer-parse.c
++++ b/src/kbuffer-parse.c
+@@ -955,6 +955,7 @@ kbuffer_raw_get(struct kbuffer *kbuf, void *subbuf, struct kbuffer_raw_info *inf
+  */
+ int kbuffer_read_buffer(struct kbuffer *kbuf, void *buffer, int len)
+ {
++	unsigned long long commit;
+ 	unsigned long long ts;
+ 	unsigned int type_len_ts;
+ 	bool do_swap = false;
+@@ -1010,6 +1011,8 @@ int kbuffer_read_buffer(struct kbuffer *kbuf, void *buffer, int len)
+ 
+ 	write_4(do_swap, buffer + kbuf->start, type_len_ts);
+ 
++	commit = len;
++
+ 	/*
+ 	 * If reading the first event and there are lost events, add it
+ 	 * to the buffer.
+@@ -1024,7 +1027,8 @@ int kbuffer_read_buffer(struct kbuffer *kbuf, void *buffer, int len)
+ 		else
+ 			word_size = sizeof(cnt_4);
+ 
+-		if (len + kbuf->start <= word_size + buf_len) {
++		/* Only store the count if there's room for it */
++		if (kbuf->start + len + word_size <= buf_len) {
+ 			if (word_size == sizeof(cnt_8)) {
+ 				cnt_8 = kbuf->lost_events;
+ 				write_8(do_swap, buffer + len + kbuf->start, cnt_8);
+@@ -1032,16 +1036,16 @@ int kbuffer_read_buffer(struct kbuffer *kbuf, void *buffer, int len)
+ 				cnt_4 = kbuf->lost_events;
+ 				write_4(do_swap, buffer + len + kbuf->start, cnt_4);
+ 			}
+-			len |= MISSING_STORED;
++			commit |= MISSING_STORED;
+ 		}
+-		len |= MISSING_EVENTS;
++		commit |= MISSING_EVENTS;
+ 	}
+ 
+ 	/* Update the size */
+ 	if (kbuf->read_long == __read_long_8)
+-		write_8(do_swap, buffer + 8, len);
++		write_8(do_swap, buffer + 8, commit);
+ 	else
+-		write_4(do_swap, buffer + 8, len);
++		write_4(do_swap, buffer + 8, commit);
+ 
+ 	return last_next;
+ }
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
