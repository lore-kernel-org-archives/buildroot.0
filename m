Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64230606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 15:36:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=n7rFaC1R;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=IzPQega2
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3AFD46064E;
	Fri, 25 Dec 2026 15:36:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id roHEi_h-NcNJ; Fri, 25 Dec 2026 15:36:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 5470E6062A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798213006;
	b=k61kDUvyueXVpa3vU3839stQ/2yEeXQMk6PVgseiwbMJPwWhyRngS0KHN21Q/f2FXrt8
	 Dlk9WUl0kXr4uCdWlraDl0gOyai06LgWsx6uBhXft0Sce3U2NsbH6RX6Eedv1nOAgldhS
	 Jj3rxGd9A56FFRNR6hv6u7xeQyg0MTXMIBGc4zVbHykldrs6K2b/+ug9iBncCvH0txG8p
	 BiwqEjBBhSqRiKAwGVS4L1g3EADZIxBqwElvV24KL+sdWZNvlxoqekWHOIowPDW0l/xvM
	 GroFo2O6Vknsgq25fs8yuQwL+d1vwPdyTIvsna/Th37tsC27mn2Pqb2SoZT7rNZbwcQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798213006;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=xlShyC0kQxNTRaKlXdKc0xVNvIxqGoG806GVhghnvIg=;
	b=f3WqO85KJFrD9TPBdDOQUOvD+Dirwc+fGyl3iyGIekIBUqWPw1aL4yhwEoD77osFsQd/
	 Lk6NrZg3zoEHuUF0RiZQ6rVVZXZcv2Fxi5CYUHa5NzsH79CFV692TSxjtPLCOdRjFuN9I
	 fe0ACjB6vb43FWvA8noUXDa833h9N1KTxqQXwZM0LbgXDKM9nFvXY6pKo+nqHiOBfQH2P
	 +Lur1Iua8PP7pNMxxizpf1Tm8FU+KJQ0rV+mClxuP+cnoRXK6tcwHZc+1wrkukjI+988q
	 so08PNttLEEGac7c2VnIxKd8YTVdtj/LOEbK0a5kXkAL1Wf+0aOGXBHvYsuGLb8RbbQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=IzPQega2;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798213006;
	bh=xlShyC0kQxNTRaKlXdKc0xVNvIxqGoG806GVhghnvIg=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=n7rFaC1RVK8phEFkOf8vRSPMHmPc+vT+/tpttJQNnGmVoWjLDKXOQHwaIlIt+QVAk
	 OoIDWt3HZTGSS90Fbe1Eq1IZ+9lUf6RXaoItQWDahDsQ4PODDGKSIjGNBCrBiBTOAu
	 +yETmSsNw5mC9ZCELBza1ISDL+xPJl2jIWq8P4XOev7Zv4rJahKyDQCuGOxdLes7af
	 n8PMW5Yx+L2esOQhnPSt8/EH+kyUKaDe+EB+YHf7SxuF8ge6o6x7YSu3BLItbbwh/4
	 8fppAtbGqP8iCuluIyAus7eTl1jPoNxEgOUhZX7/skftlMCO42s9MutJP8I4b72ghE
	 3MuoJE5BBMAKg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5470E6062A;
	Fri, 25 Dec 2026 15:36:46 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 052866C
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:36:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id DE6AA6062A
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:36:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id woSjVEX0r91G for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 15:36:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 91F5C605DF
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.146
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.146;
 helo=smtpcmd13146.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=IzPQega2
Received: from smtpcmd13146.aruba.it (smtpcmd13146.aruba.it [62.149.156.146])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 91F5C605DF
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:36:36 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id h7LOxyCzpct6mh7LOxFZAS; Fri, 25 Dec 2026 16:36:34 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798212994; bh=EKA64a2yDkuzqXjrNfBv/pfm1A1VaYVKCCxdop5lWXY=;
 h=From:To:Subject:Date:MIME-Version;
 b=IzPQega27RNA6PNhIQcKBPXrMJK9GBUjNkrN+nG7DaXhBxbYtCKN347eVpAmW112d
 rInBUUfxvdDdP9EaA2FjqeUqXApFr2xu6l6bslxqwEzfwz5t54R5lMs8ORIgr9PJGS
 u5LeCEN+OwY3LGZ05FNPRs45skjGsWNVneVh/s0b+uHNZOwYFNRMLC6RmN1WM7YofU
 +p0DvBfvy3tR6/gGiimomg4FZeBFZXA9449JxtGvaZfuZLqlfXkXcWjI3g0wmSTYJ4
 ft+oRsgulk9I8u2EtybB/iHi9TU1IpDx6b4qNTuOGPik73mOQlD4J8JkcSCCqRjHad
 qnmVs3NPuIXoQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Philipp Richter <richterphilipp.pops@gmail.com>
Date: Fri, 25 Dec 2026 16:35:55 +0100
Message-ID: <20261225153608.1475408-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHilEMmoOdL4Z03m+9jC1sEVU9zmiryrZBDEHkWL6iq+uVb6qxIxVMODm5oBdzSGM/rovkxlzaoRd6+31dr9N6LtM8sWC14m68RAzGRhmgJ122JrvD2h
 BdvmF7HCY7fFwwuYKR9HMPh91DsQN48GLNJ945RRFzIzr3xREN9puD9SwqwlacVdDzKw7yp1JFze6n0JGoQdSaBCXHFmwPr5Zn5th78pLrtA9ZE3+e6bhzOm
 AXavH0Y122ua3rk2IKJ3SKxYp9mR60vYLA6rUenSnQJt1nPivQkZ5MyXclyl6lbs
Subject: [Buildroot] [PATCH 01/10] package/libtorrent-rasterbar: fix build
 with uClibc LinuxThreads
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
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since version 2.1.1 libtorrent names its threads on Linux. uClibc only
provides pthread_setname_np() with NPTL, so skip thread naming with
LinuxThreads.

Fixes:
https://autobuild.buildroot.org/results/3d3db69f75fb79681c5acc574753d6c0ccec0c41

Fixes: 823ca6bb0d73 ("package/libtorrent-rasterbar: bump version to 2.1.1")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...read-naming-with-uClibc-LinuxThreads.patch | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)
 create mode 100644 package/libtorrent-rasterbar/0001-config-disable-thread-naming-with-uClibc-LinuxThreads.patch

diff --git a/package/libtorrent-rasterbar/0001-config-disable-thread-naming-with-uClibc-LinuxThreads.patch b/package/libtorrent-rasterbar/0001-config-disable-thread-naming-with-uClibc-LinuxThreads.patch
new file mode 100644
index 0000000000..e1d72b8fc1
--- /dev/null
+++ b/package/libtorrent-rasterbar/0001-config-disable-thread-naming-with-uClibc-LinuxThreads.patch
@@ -0,0 +1,24 @@
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Subject: [PATCH] config: disable thread naming with uClibc LinuxThreads
+
+uClibc only provides pthread_setname_np() with NPTL. Leave thread
+naming disabled with LinuxThreads, so platform_util.cpp builds there.
+
+Fixes: 9fc7f9975dd0 ("set thread names on posix")
+
+Upstream: https://github.com/arvidn/libtorrent/pull/9473
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+diff --git a/include/libtorrent/config.hpp b/include/libtorrent/config.hpp
+--- a/include/libtorrent/config.hpp
++++ b/include/libtorrent/config.hpp
+@@ -181,7 +181,9 @@
+ #define TORRENT_HAS_COPY_FILE_RANGE 1
+ #endif
+ 
++#if !defined(__UCLIBC_HAS_LINUXTHREADS__)
+ #define TORRENT_HAS_PTHREAD_SET_NAME 1
++#endif
+ #define TORRENT_HAS_SYMLINK 1
+ #define TORRENT_USE_MADVISE 1
+ #define TORRENT_USE_NETLINK 1
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
