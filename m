Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34F55606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 15:37:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Uq+gPS2d;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=AdfZBsL/
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 14B49606E9;
	Fri, 25 Dec 2026 15:37:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id i2o3XL-VPXhQ; Fri, 25 Dec 2026 15:36:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 3F9406063A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798213018;
	b=IaJd/wDdnNVyVj/dlgG36UVea0yULgWGcig3IJD/ISwLuO8ue2NuGHnyC+C8StoUDKsS
	 SCh4HST0VsLLx6TTM15/PkJGh3GZFwAoHjSxDYNuj5L4zkfZ4jGTmSL0qfN70MfSuwfWi
	 rQ3bF1Z8VJLnTgQvdDH01aBrD3iUzzZDVTlHD1+wsKgTz0TXhbIAnt09cVUQlewlVm2Sh
	 +k5CT6YTBKjnps5HLgKO/ufymZk/yOdI9jafet5wF/qII7iDgFUUe7MCunhC2sNRfJJNb
	 ov2p0i1KDK4ZxyRRST4TrpI+570QbBdARNXDVmyUttmk1kN4zfUedJn9FDXj6YjkuJQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798213018;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=9PK3BurVmfy9FaWwWDHFZx7kQwNe8qDbfrFwRwKDNwQ=;
	b=HukH6usGxP388gT1WDC9VcSXQ/2bq4Wb9TsxTw05vOQvr/ghG4n5hRjrCc/ZIROuj3BE
	 I8wGnf65jjLvXOksORsWpSVJ+XLW26WErxs2ZTHDVa4U5K5bwaT8f7jUeqN8/Pt537Sx3
	 OTYpDFeC/LkDwdGtdG5T5qW+hlOE+Mp/w50EdYKfsZ5g57PlPuk81Ia+tTXKUppvUKTEO
	 bEDdJIL6cvhxMCV/zj8+xX40xRRmBZctR2Muo8bbyxDQS7EnjeaxBntFWML+IsP3clSHz
	 tcfu859ZZcUhiSjp6ivH04nFn4VDsguXYMHZ/P/exNJByBoASpw4qla2DRN6asOdsWQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798213018;
	bh=9PK3BurVmfy9FaWwWDHFZx7kQwNe8qDbfrFwRwKDNwQ=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Uq+gPS2dAluNaTGTmAbrGjlyQi4yiKLbokAf7kTaNkghcZ9g951CcYqzFXuKQ2z2Q
	 T1Pw2hd8ICze89cXvS9I6m+EIWhVtF/qxJchkEOQGE9e1D+79eVlU6IFxttBP1xU9K
	 JkX6az9XV8oWCQe9gRgQODRAZvoyi99eIK13RhHvuhV/zctUdlAwWFWf31LwCfUY4L
	 5loUZhdKvJGP5X5MfIYQWsFFFaoNHUgXA81t0BWW+frF00bkhvneJorwpNT41GboZD
	 YFXLCWxB/ZjL5fQZ5260U62PhEWB/1HAYowIdbG7nR1ojvTVcLsnOydYwfC0mpYtUa
	 JJZ+TAspmorIw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3F9406063A;
	Fri, 25 Dec 2026 15:36:58 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 62B74266
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:36:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 48947400E0
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:36:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Xqq9ETPYVFpu for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 15:36:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 041D6400E2
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.217
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.217;
 helo=smtpcmd01-g.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=AdfZBsL/
Received: from smtpcmd01-g.aruba.it (smtpcmd01-g.aruba.it [62.149.158.217])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 041D6400E2
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:36:47 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id h7LYxrM4iLOpzh7LZxr5zN; Fri, 25 Dec 2026 16:36:45 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798213005; bh=7dU0eHmfXWbfJCg9/+xVaLN3Y+GFm70ErSpGl9y78zw=;
 h=From:To:Subject:Date:MIME-Version;
 b=AdfZBsL/JOps6nTmJK6B5Eyj/B2JKzQkEqk457sLjPDtlvprrsiNFixOwzTq92EFG
 CVfd0QtqVADeZz62OUlrvZmRrzikoD5uhwVSBvPRsGZ8wU+DhW1AjoeoQ0JGm674LH
 jy0xb0f7sMniMf68ZTyWz99Ua8ksedMlv3/ZIb+1hCSp8YNm3TAlbJZvi0AjHJ/CXq
 BjOUzLATQGfdhaRCZxjA0aDUE1SA2P8WWPUdcCxxqRazXW1V7Zlv443FKeKzuf44jg
 T0oSc2YYEhbKb6VkDQO/3RDDehG/2nLQ0yfs9gnrqqij96z4T6QyhFMDnLJV3zarkx
 1Z5/vdHT3JNZg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Norbert Lange <nolange79@gmail.com>
Date: Fri, 25 Dec 2026 16:36:02 +0100
Message-ID: <20261225153608.1475408-8-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261225153608.1475408-1-giulio.benetti@benettiengineering.com>
References: <20261225153608.1475408-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfD4FXmXUIkSvTb6kj+TQrRGHOl5Fz9kyw3nZrRotFDCashP0sHfLwzQSFYqN8gGhTm5ha3E0isDrQM75CZJ5GzgqLaS+CG2G89KE4+dwydtojuw8t50a
 2cADcnt7OABXQAUemSzsIsyVA2q6eTiPk1+TKizygHfgQw0VZJsQPgguSx38qgiqJbmyCzjwYgMbaJ9R6HcyJaU2HQeFLg/NXnQdt22IFXXoHHiCZ9cEP9ux
 VA2F/kC1wvUgu0f0iTJ7Npas5TClt75uCY73fccwEH4=
Subject: [Buildroot] [PATCH 08/10] package/dbus-broker: fix build with musl
 and GCC >= 14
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

The socket tests added in version 34 pass struct sockaddr_un pointers to
functions expecting struct sockaddr pointers. With musl, GCC 14 and
later reject these calls.

Backport the upstream fix along with the preceding change to the same
test. Newer kernels can return a stale pidfd instead of an error when
the peer has already been reaped.

Fixes:
https://autobuild.buildroot.org/results/125d5a6a9fedd4222970f9dd0533a443d844373e

Fixes: 2297dfc0e79d ("package/dbus-broker: bump to version 36")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...-loosen-verification-of-stale-pidfds.patch | 54 ++++++++++++++++
 ...-socket-addresses-as-struct-sockaddr.patch | 64 +++++++++++++++++++
 2 files changed, 118 insertions(+)
 create mode 100644 package/dbus-broker/0001-test-sockopt-loosen-verification-of-stale-pidfds.patch
 create mode 100644 package/dbus-broker/0002-util-sockopt-pass-socket-addresses-as-struct-sockaddr.patch

diff --git a/package/dbus-broker/0001-test-sockopt-loosen-verification-of-stale-pidfds.patch b/package/dbus-broker/0001-test-sockopt-loosen-verification-of-stale-pidfds.patch
new file mode 100644
index 0000000000..c82bc58279
--- /dev/null
+++ b/package/dbus-broker/0001-test-sockopt-loosen-verification-of-stale-pidfds.patch
@@ -0,0 +1,54 @@
+From fd5c6e191bffcf5b3e6c9abb8b0b03479accc04b Mon Sep 17 00:00:00 2001
+From: David Rheinsberg <david@readahead.eu>
+Date: Thu, 4 Sep 2025 10:23:36 +0200
+Subject: [PATCH] test/sockopt: loosen verification of stale pidfds
+
+Newer kernels now properly return stale pidfds from AF_UNIX sockets,
+rather than refusing the operation. Ensure that our tests adopt to this
+and properly verify staleness.
+
+Fixes: 3373911f167b ("util/sockopt: detect reaped pidfds")
+Signed-off-by: David Rheinsberg <david@readahead.eu>
+Upstream: https://github.com/bus1/dbus-broker/commit/fd5c6e191bffcf5b3e6c9abb8b0b03479accc04b
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ src/util/test-sockopt.c | 16 ++++++++++++----
+ 1 file changed, 12 insertions(+), 4 deletions(-)
+
+diff --git a/src/util/test-sockopt.c b/src/util/test-sockopt.c
+index 04148af..eaa8fba 100644
+--- a/src/util/test-sockopt.c
++++ b/src/util/test-sockopt.c
+@@ -81,17 +81,25 @@ static void test_peerpidfd_client(
+ 
+         r = sockopt_get_peerpidfd(fd, &pidfd);
+         if (r != SOCKOPT_E_UNSUPPORTED) {
+-                if (stale) {
+-                        c_assert(r == SOCKOPT_E_REAPED);
++                if (r == SOCKOPT_E_REAPED) {
++                        /*
++                         * Old kernels refused to return stale pidfds. Hence,
++                         * in that case verify that we expected a stale pidfd.
++                         */
++                        c_assert(stale);
+                 } else {
+                         c_assert(!r);
+                         c_assert(pidfd >= 0);
+ 
+                         r = proc_resolve_pidfd(pidfd, &pid_socket);
+                         c_assert(!r);
+-                        c_assert(pid_socket > 0);
+ 
+-                        c_assert(pid_socket == pid_server);
++                        if (stale) {
++                                c_assert(pid_socket == -1);
++                        } else {
++                                c_assert(pid_socket > 0);
++                                c_assert(pid_socket == pid_server);
++                        }
+                 }
+         }
+ }
+-- 
+2.47.3
+
diff --git a/package/dbus-broker/0002-util-sockopt-pass-socket-addresses-as-struct-sockaddr.patch b/package/dbus-broker/0002-util-sockopt-pass-socket-addresses-as-struct-sockaddr.patch
new file mode 100644
index 0000000000..1fd99df1f3
--- /dev/null
+++ b/package/dbus-broker/0002-util-sockopt-pass-socket-addresses-as-struct-sockaddr.patch
@@ -0,0 +1,64 @@
+From bde3440958114694a20dae6a2e95f1f99e917c2e Mon Sep 17 00:00:00 2001
+From: David Rheinsberg <david@readahead.eu>
+Date: Fri, 20 Feb 2026 10:18:38 +0100
+Subject: [PATCH] util/sockopt: pass socket addresses as `struct sockaddr`
+
+Ensure that the sockopt-test passes addresses as `struct sockaddr *`
+rather than the typed `struct sockaddr_un*`, to honor the prototypes of
+the respective socket syscalls.
+
+Fixes: 854fe4421596 ("util/sockopt: add tests for SO_PEERPIDFD")
+Reported-by: Kostadin Shishmanov <kostadinshishmanov@protonmail.com>
+Signed-off-by: David Rheinsberg <david@readahead.eu>
+Upstream: https://github.com/bus1/dbus-broker/commit/bde3440958114694a20dae6a2e95f1f99e917c2e
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ src/util/test-sockopt.c | 18 +++++++++++++++---
+ 1 file changed, 15 insertions(+), 3 deletions(-)
+
+diff --git a/src/util/test-sockopt.c b/src/util/test-sockopt.c
+index eaa8fba..d859e08 100644
+--- a/src/util/test-sockopt.c
++++ b/src/util/test-sockopt.c
+@@ -28,7 +28,11 @@ static void create_server(int fd) {
+         struct sockaddr_un address = { .sun_family = AF_UNIX };
+         int r;
+ 
+-        r = bind(fd, &address, offsetof(struct sockaddr_un, sun_path));
++        r = bind(
++                fd,
++                (const struct sockaddr *)&address,
++                offsetof(struct sockaddr_un, sun_path)
++        );
+         c_assert(r >= 0);
+ 
+         r = listen(fd, 256);
+@@ -46,7 +50,11 @@ static void create_client(
+         fd = socket(AF_UNIX, SOCK_STREAM | SOCK_NONBLOCK | SOCK_CLOEXEC, 0);
+         c_assert(fd >= 0);
+ 
+-        r = connect(fd, address, n_address);
++        r = connect(
++                fd,
++                (const struct sockaddr *)address,
++                n_address
++        );
+         c_assert(r >= 0);
+ 
+         *fdp = fd;
+@@ -169,7 +177,11 @@ static void test_peerpidfd(void) {
+         c_assert(l == 1 && c == '!');
+ 
+         n_address = sizeof(address);
+-        r = getsockname(fd_server, &address, &n_address);
++        r = getsockname(
++                fd_server,
++                (struct sockaddr *)&address,
++                &n_address
++        );
+         c_assert(r >= 0);
+ 
+         /*
+-- 
+2.47.3
+
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
