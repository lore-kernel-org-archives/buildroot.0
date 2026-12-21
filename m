Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75EE2606A31A
	for <buildroot@archiver.kernel.org>; Mon, 21 Dec 2026 09:17:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=iS+CM6uf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RabgKDJY
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 54572605EC;
	Mon, 21 Dec 2026 09:17:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9Ug7khalam9x; Mon, 21 Dec 2026 09:17:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3558A60674
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797844641;
	b=iK1LV7EuIxzzJP5x+U2H8VuCerUxBvoMBOyMJrk+ckDlZYSBq7LpOgZlaf5mvCIbmcKK
	 TaYeFLy7V0tsydHPHfat5PplCghaE54h0VPm05hVcQ+k/g1OM+krOlfuizv22aw7mzyrl
	 1s2LK3p8oeg8y9oIDGhstiR7enmStKLp6+RYBODEoaqMJzr6PmhKj0NF58d5LhXsL9mRC
	 tUwXIX+/cABbRI3l48x5zchyVuqLfT9Tn5TmNIXRU82WqK/hTbuCSM4rwRZhfXs3xsAn2
	 puEz++RL2yXRBenutbnYb7P/PaaKD4G2QqYd/Lae/01a8i1HF6Fj0RgDdOkqZRlgWHA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797844641;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=dTd/IyIYFueWMqzYHSL5Ff5XnEu4hT4vgj0u3J9xU3k=;
	b=lQx/a2yjYEbpRB3jpl4IJnDbmD9mHEIi5fr0yFk0K1/BtBojGtibFhAdFW4vU5ePwa4Z
	 4WtOl8QpBQXw+3wJ6lqbWXg4iWXN4iWWONw+y1mZw3C7WXYfnsTcjZfStwZiRRVjdSXEX
	 8l+455w6499sFYls6ngM+LYzTZUIp1M91eh7OtTbIdoBZeO0Cr6rk1sakJuNmelg+WbTD
	 pcIUSEsXP4cypbvuZd5QnuwgiGjapkctLawrnKwcw0pU+bgvK3lIf8j6SUc4UO1s8PPar
	 ForotjNkOKGbD1EeGF2BfN8+YtfLSA7+KtpVwwbVVOj/IFaBSY8jQ+ut/gH3h5LYeHw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797844641;
	bh=dTd/IyIYFueWMqzYHSL5Ff5XnEu4hT4vgj0u3J9xU3k=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=iS+CM6ufh0s8OEq3zNjFHYPHChMuGcM8cyNvB374QmEGIa9XF2aYUlf4IFEDbnjej
	 FWDrI8iR7Ds5MenxAqc/Axx2m8kPR9VHxkL+FgvPmw5mE61kWSXcl4ha5a8aIRoLe0
	 iQdLcj34isVtPk5H6gf2pF+XGYUjCtnkkeDS7+D1I1//RB7Uj5csnaFvWUq6nPQvLH
	 Z0FHS2XxurdCEEXUC3tpQtWPu0/Bve1Gs9fse8DCnE4o0UKZnEKMRcZ6Ski8fIQDkJ
	 xFki+yw2HSXgWarWDkS0FP0vd2ss57xSkJ1wSP8sIpj4ylYG1PAQXvcQh0gIU+QiHj
	 f/ta2kLB5S1Dw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3558A60674;
	Mon, 21 Dec 2026 09:17:21 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id BE45A1A6
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 09:17:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A3E8080C8B
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 09:17:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dQKv34GXXX5Q for <buildroot@buildroot.org>;
 Mon, 21 Dec 2026 09:17:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7AF5D80C9F
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32f; helo=mail-wm1-x32f.google.com;
 envelope-from=francois.perrad.86@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=RabgKDJY
Received: from mail-wm1-x32f.google.com (mail-wm1-x32f.google.com
 [IPv6:2a00:1450:4864:20::32f])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7AF5D80C9F
 for <buildroot@busybox.net>; Mon, 21 Dec 2026 09:17:11 +0000 (UTC)
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4bd84544573so29381775e9.0
 for <buildroot@busybox.net>; Mon, 21 Dec 2026 01:17:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797844629; x=1798449429; darn=busybox.net;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=iK7vNMoRUICrBCByHlUJz9BZVw3DAoWh/FHorJ/D07A=;
 b=RabgKDJY+X3XWlb0O5tq/So7w5/TuEdmjIDiQNQ68ukJDvyiJwrZdHkvPCN057GCNw
 6g9SPwuxKCtIqoSc1b5MiJaCeOWJxOY4euh7R1/HZ64j6ks1qiR/Jd2GsWIlDjJtyKp2
 QYAKGCdTyP0glnj3XahpFv/aRLZ3UXa2cWjExchgWnfV1oirW4PlZ3CzY8Mkcioyk5N8
 op665RYHk+RR6R2dW5GKiR0gs+43AZ8xD5/Yr2qxthppsBo3BtrDevEHVyIsHi1BSTFh
 zDlin63HXSyQYoIe6na8bsHkDWMKHAXBU94YEgcn46CxUovdRKuIdDC3jRi20i2FVNZA
 IFTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797844629; x=1798449429;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=iK7vNMoRUICrBCByHlUJz9BZVw3DAoWh/FHorJ/D07A=;
 b=sFovHX3mvmmD9tfwQIeG5fhBM8GlHJK1N4HA8OhjO3PtHni4ja2ueoo3xA4Bf4/w6e
 aJUpZR0gmLrDPcFXLTd6w6deh2y0DQnOyWwBCq9vUblbLUPjBNZiB2P3+QKpCkggp7h2
 uou8vVogVTIR0BWURuGN3US6gdk03wFrEpKzWtmHg1OHmzWVZSYT5WUaJ54nroFxnK1Y
 eOYowoaqZMZDsD7hZuGnAZjAPDBdQmWhQugDLTStCrIQgE8BYoKJXvxTSD5krO1xoVpu
 9QnDWqCkH8RZIopTRah9roDZvoh7ipxQMUerbpXELBwk5deMmqDy3+jYb8VDvvA5hWyC
 Ctuw==
X-Gm-Message-State: AB4q+uGhuEHx031D9RNAz6Bk8Y3KQCf3aAkiTd5d5vkSz42dZ+Y7RNoZ
 EjkpDhJnSo6RIZUb4wf8lwevim7wWuicePVZx2PG8U8/YNY8UkLgT40i79xvWQ==
X-Gm-Gg: AZFdTZfSQRUTia5meFZLMhNcpMm54UoCGaLEnRCMsHtSS2C9HQ8GZGgQ1Oa9CqBbDaz
 mUpZWQy9M7EKhDDwxi8JjfKvloqDK3lCpPkkGZp8gOXw0oxxHMca6FBCdnw8PNwtlFor3Pveb0k
 Wgg9SYsNZLNAtcnChnsr39Ra2aIHSUDLbJj7C3KPujiQeJ7E6VPNH0EcS5ng90amOUd7G+XqYMA
 aLEUoYsmJzqUJAO9L+Mc7UmfvOuqDRuUp3TD05i+08ImBeQyXE8Fkuij6jJEKOEw8xu4eMhCdxF
 PaE+fLTOXNBd++BnRDDJql4+DKw8mvheikDtR1h34SxKKTYcNqYc9bi7jHUPVqGMGF4eZNhNLAI
 f4W5TMj3NTeNNaSIUBeMFlf8NeuweKCGKKxT03XU/zKfyHNxA9aarInt+nigLO3ooRfyCRUjUpw
 1kqyo/9fbVHZqZjl2d4Gs49fUWY5YrKtNpVh8mJCcwsUekNhinK1qo4wJRrgg9uGi1A3e1AIyXk
 QbGV9ag6q4UNeFhFZ69lMtsHq4RWPaECkor8paeeVl3opyfKGcEVwXK94JolSgypN8cqk6Dddv3
 1g+xGL2fOxnd2e1cmSAGEYmUFNT68VbMtM9OLOTIbZgaq8Rofjsvf6ejkH4R8NrTmEu2KanSlFg
 Xxw8eCd+PY8CCwtEkmkq92u9jB0H+qQ==
X-Received: by 2002:a05:600c:3e1b:b0:4bd:b9c9:550 with SMTP id
 5b1f17b1804b1-4bdb9c9092dmr65450395e9.33.1797844629142; 
 Mon, 21 Dec 2026 01:17:09 -0800 (PST)
Received: from vm-2404.. (216.186.66.37.rev.sfr.net. [37.66.186.216])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda84c0980sm98629875e9.1.2026.12.21.01.17.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 01:17:08 -0800 (PST)
From: Francois Perrad <francois.perrad.86@gmail.com>
To: buildroot@busybox.net
Cc: Francois Perrad <francois.perrad.86@gmail.com>
Date: Mon, 21 Dec 2026 10:16:55 +0100
Message-ID: <20261221091657.179589-8-francois.perrad.86@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221091657.179589-1-francois.perrad.86@gmail.com>
References: <20261221091657.179589-1-francois.perrad.86@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 7/8] package/hare-dbus: bump to version
 c4bb7a9222be98ef8b31e24a3ac684a8e9e1582c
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: Francois Perrad <francois.perrad.86@gmail.com>
---
 package/hare-dbus/0001-fix-Makefile.patch     |  6 +--
 .../0002-fix-against-hare-0.26.3.patch        | 41 +++++++++++++++++++
 package/hare-dbus/hare-dbus.hash              |  2 +-
 package/hare-dbus/hare-dbus.mk                |  2 +-
 4 files changed, 46 insertions(+), 5 deletions(-)
 create mode 100644 package/hare-dbus/0002-fix-against-hare-0.26.3.patch

diff --git a/package/hare-dbus/0001-fix-Makefile.patch b/package/hare-dbus/0001-fix-Makefile.patch
index 0f106e27f..cdd30942b 100644
--- a/package/hare-dbus/0001-fix-Makefile.patch
+++ b/package/hare-dbus/0001-fix-Makefile.patch
@@ -19,9 +19,9 @@ index a738e6a..8c4fe78 100644
  
 -install: build
 +install:
- 	install -Dm755 dbus-introspector	${DESTDIR}${BINDIR}/dbus-introspector
- 	install -Dm755 dbus-scanner		${DESTDIR}${BINDIR}/dbus-scanner
- 	install -Dm644 dbus/protocol/*.ha -t	$(DESTDIR)$(THIRDPARTYDIR)/dbus/protocol
+ 	install -Dm755 dbus-introspector	$(DESTDIR)$(BINDIR)/dbus-introspector
+ 	install -Dm755 dbus-scanner		$(DESTDIR)$(BINDIR)/dbus-scanner
+ 	install -Dm644 dbus/auth/*.ha		-t $(DESTDIR)$(THIRDPARTYDIR)/dbus/auth
 -- 
 2.43.0
 
diff --git a/package/hare-dbus/0002-fix-against-hare-0.26.3.patch b/package/hare-dbus/0002-fix-against-hare-0.26.3.patch
new file mode 100644
index 000000000..f96c938bf
--- /dev/null
+++ b/package/hare-dbus/0002-fix-against-hare-0.26.3.patch
@@ -0,0 +1,41 @@
+From 03af16e148779a67829759cb5583830a65efa75f Mon Sep 17 00:00:00 2001
+From: Francois Perrad <francois.perrad.86@gmail.com>
+Date: Fri, 11 Dec 2026 20:30:12 +0100
+Subject: [PATCH hare-dbus] fix against hare 0.26.3
+
+Upstream: https://lists.sr.ht/~whynothugo/public-inbox/patches/73057
+Signed-off-by: Francois Perrad <francois.perrad.86@gmail.com>
+---
+ dbus/blocking/connection.ha | 2 +-
+ ev/dbus/read.ha             | 2 +-
+ 2 files changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/dbus/blocking/connection.ha b/dbus/blocking/connection.ha
+index 1e354d6..7e0e618 100644
+--- a/dbus/blocking/connection.ha
++++ b/dbus/blocking/connection.ha
+@@ -284,7 +284,7 @@ fn recvall(
+ 		if (c.fd_passing) {
+ 			const nfds = received_fds(&c.rmsg);
+ 			if (nfds > 0) {
+-				append(c.fds, net::unix::recvfiles(&c.rmsg, nfds)...)?;
++				append(c.fds, net::unix::recvfiles(&c.rmsg, nfds)!...)?;
+ 			};
+ 			// Descriptors were dropped by the kernel: we're now out of sync.
+ 			if (net::getflags(&c.rmsg) & sys::MSG_CTRUNC != 0) {
+diff --git a/ev/dbus/read.ha b/ev/dbus/read.ha
+index bfa0ac5..2d2b7fe 100644
+--- a/ev/dbus/read.ha
++++ b/ev/dbus/read.ha
+@@ -75,7 +75,7 @@ fn on_recvmsg_ready(
+ 		if (conn.fd_passing) {
+ 			const nfds = received_fds(msg);
+ 			if (nfds > 0) {
+-				const files = net::unix::recvfiles(msg, nfds);
++				const files = net::unix::recvfiles(msg, nfds)!;
+ 				match (append(conn.fds, files...)) {
+ 				case nomem =>
+ 					for (let fd .. files) {
+-- 
+2.53.0
+
diff --git a/package/hare-dbus/hare-dbus.hash b/package/hare-dbus/hare-dbus.hash
index e8abc40e4..712b5b766 100644
--- a/package/hare-dbus/hare-dbus.hash
+++ b/package/hare-dbus/hare-dbus.hash
@@ -1,3 +1,3 @@
 # Locally computed
-sha256  67a3041126f7745e667d570904504a58475ca398acdd679b548d9e0e513092f8  hare-dbus-e9a89f8bc5ce783fa25f0eb67d7d8932db90bcc2-git4.tar.gz
+sha256  ec84440261cba4ec939d0f5244d73221742420cc2a9fc7165d620d1e7404a42c  hare-dbus-c4bb7a9222be98ef8b31e24a3ac684a8e9e1582c-git4.tar.gz
 sha256  7c77ea8fa77851b9ee52d715ec6a3c5f15604bdab5148dd13dbd1dd345752017  LICENCE
diff --git a/package/hare-dbus/hare-dbus.mk b/package/hare-dbus/hare-dbus.mk
index 93d2a688f..f744bff3f 100644
--- a/package/hare-dbus/hare-dbus.mk
+++ b/package/hare-dbus/hare-dbus.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-HARE_DBUS_VERSION = e9a89f8bc5ce783fa25f0eb67d7d8932db90bcc2
+HARE_DBUS_VERSION = c4bb7a9222be98ef8b31e24a3ac684a8e9e1582c
 HARE_DBUS_SITE_METHOD = git
 HARE_DBUS_SITE = https://git.sr.ht/~whynothugo/hare-dbus
 HARE_DBUS_LICENSE = MIT
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
