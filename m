Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7022E606A31C
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 06:25:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=SZb/3p+Q;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=CuVt6obY
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 82C0D80AA6;
	Mon, 30 Nov 2026 06:25:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wUY8AnQ2mB01; Mon, 30 Nov 2026 06:25:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CD553809BB
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796019938;
	b=c4eri+T7tZefGz1FOWY/Q4Pro+LO4A92dhCUQ2NMPKKg9M7DP6h0iZykU57BYqAh5xWb
	 vrS6TK3lGHHlhx2YJFr2hKlSAi5gH+fQpClyNVlxERYuR5WYOD0mutN0hBz9xTC6pW5bZ
	 UB2Gt9fuyJcujJZd/nCSagvKi5MvSgp3PnDO4fDeaL7ZmHk7bOcV0ejuq6xfndNW2udLd
	 DbnDXCZF1yuWHzU/1s4IjuxT9f190GAX73O3X0BPbbpQB24rxue6QBHj9jgXagDi/SeZi
	 VUhcUxlMqcQoMCMjq5jRLyNGxBqg8F/GBljEO8zTfBXnYxtmrp5AXUVMWg+KF6RR8jg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796019938;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Cc:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=EqcCTGoPE0+nOof/vXz8XH09fdqLxEdaI+TQiUVpDjw=;
	b=SUSnDzPPgMvRqAZiTXh+50f2sqO7ZyNPTz0fE+57c1nRN0PZba7g7O7KpLa2npUJowp1
	 UYV1ONtRRIvupC/ulTh6A2GRXLAXHjhiv7gDcbahd7LHQPDaDynbMw7ErhaM1yV4ak5rq
	 yGTTlk1uLPxW/OKzvnyJfRAe2+6Fvwkv1qD+GsMMbZrXwVTYb+N+sQflAKngzm4acZzsI
	 TPjjj3u8EGObtDe+1mh5wM3ME2jBdK+Tv3U/wot+qjkJfIFu7lQhtvhka0Upl+GbM2bxU
	 YvZRNgQWuuTNUIpdo/mi2P+2mRj2pdlc3yRgO2HH1a1etRbIMhUmBkyfbmehracRZ1Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796019938;
	bh=EqcCTGoPE0+nOof/vXz8XH09fdqLxEdaI+TQiUVpDjw=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=SZb/3p+Q0iVw4NCOJ3TyqkQmCzb3tPZeD5wcIR4aCjQV9XzbvAz8U7826eQ85lrB5
	 /BSTvHW8F01E0c4QEPM91prx/3vuvgyC32+/9KVKhvBIOzrWDe3svpHYXdGRg53K6C
	 Jcg/0FPd1qTL/2nTK5Vdj2EAkUtK8ie5bVb4UDbR1r+m/yAeCBkCP/cjmuvZaHlqUd
	 hA8MJfo+MLdwzX37OX0k9e8XWd/y2/onc8bh3l9CU+5yaOD7cAIrcwH97FiKZJP8Mq
	 BvDTb+xd/Xwb82OtCP9G2lJKWk//L+6vY45fQ9K4SrBihUnMPy7Km79dbbmZ6lBuJH
	 aifEY7trwXqMw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CD553809BB;
	Mon, 30 Nov 2026 06:25:38 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 33DC3373
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 06:25:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 18CA240554
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 06:25:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0YfXSYLUVT5N for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 06:25:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7166C4053C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256
 header.s=kas202611250045 header.b=CuVt6obY
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7166C4053C
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 06:25:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1796019931;
 bh=hDbQrnaxib+biqqWRu1Z5Jdhyf+vsj5e573lQTVS0pc=;
 h=From:To:Cc:Subject:Date:From;
 b=CuVt6obYf2wqoTgzTLFJaF0/AW2RldXHrNPRQUY3QstjiJAf9fy3m6W4SQvimB3UV
 kUGECwvpcsCMcR6gxaVaiIGGFrRwtbKnPXYrte+XWOT+7ra4LAuMTMgpoAwdiyrlSq
 ZiYGYniM4KlRDlSyjTfka29zaboAmpK0UhkvFU35ifk2BpbBvEEhc50LGtDT3ArNHj
 SDLE4O/CDpJRjSq9ursz7LonKaK8xnh/Hw1/GfoA5uFwA/JfIRaqV05L8BIvT5pYfP
 1mw7P8RDGqHRdxC1+M6jXvfZv3t32XZWA+VNu6u4UsbqP1Hfzv+ZhG7UTRaJwHHUpf
 amIZkdnhOfTaQ==
X-KAS-Sym: v3:f51bdf72230551df:rc7m+ITKOpvc4Tc3Z8yKrAqSpowuCoqTcBUKw1KYLrVjx
 VlkKAPu5Ifuybuh5VtoD4V/xLK/K//tew0lU4hwLjzvEKBvvht8koHcSeFavARTi99o4sefv15t
 xRSyYmN/I/GK78KCvcIz9GTny31zzNQZdvZtW9tG8ByVif+oZAw5KLCTI62WgTM8lY4U19Kmx7j
 LSv/6gdkstHhN+csIt4FhzL8RKKSHNYev5dcIFy2rvlbU0yue5Zl6Z633gFJIdT9u2Au6tVNQDF
 twzOiQV5AVsTBo261LFUtCNEjkcnAdEv35j/BwZuSZOMz3TUyLDtlnrNVzUsAUeDx+s0WeBw==:
 eM1bIL87RiZgvFxIBfz15+yVJeEyKbt/O39CBbgUYoIEmekRZlzGKmCSC9Y9HRie4HfBV65wn0/
 6bMfRanGZx/874MBO1c7SPhj6IEXWMLrvTtVkR8LjH9C87qAE0fiwEJDqKf5sQtT7qiTRrENmZs
 OKMBFCRJAG26dOblz5+uBeXYxndagWUtqaeUlHdTvy/IHq8mYgisynMpModJ/sA0vYca+hNyKVt
 6II2uAZsjhCWoa89lJc/uNJrtn8sim66eS20RpB59jI+mnouJ/+GtcPtYbUNpu57TVi+HNlsOTy
 Ta9VjV39PZQyaXPJppjzhrrkZhj3qVgscJvZsTdeFR9llz4KuQKrer5rgicXpskMiXZcK/s5US0
 euN1ublT8W/LmDCV6s4Wg9GLdvBvgwEzGDxlf6urYM7Q4tgI2ohhsl4fqAbSYjGRL5CQV3REkXG
 vqFVOJDGsYGrfAJ1qWa4WihcvnoMPRzC3t1k7N9HiabINjCpwisOX0Vn9fB1aNWQXYo+aJtx3Go
 19A3Ae6kKg8RfzsZ9sNIL0hlzG5Y87n1QAwOM6TkbjuhK8zEc78HIiA95wpq8voCPnUOKgZTTQn
 c2YZC5EU9twpOf2AkMAp5IUxpncEra5tf1/7zD3FKuRVjD7yT8Tdv5sixi9g
Received: from fli4l.lan.fli4l (p54a1be41.dip0.t-ipconnect.de [84.161.190.65])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 81841A4C55C8;
 Mon, 30 Nov 2026 07:25:31 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:45574)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.2)
 (envelope-from <bernd@kuhls.net>) id 1xXupO-0000000014P-3iVJ;
 Mon, 30 Nov 2026 06:25:30 +0000
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Cc: Joseph Kogut <joseph.kogut@gmail.com>,
 Romain Naour <romain.naour@gmail.com>
Date: Mon, 30 Nov 2026 07:25:30 +0100
Message-ID: <20261130062530.16656-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: /
Subject: [Buildroot] [PATCH 1/1] package/{mesa3d,
 mesa3d-headers}: bump version to 26.2.8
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
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Release notes of this bugfix release:
https://lists.freedesktop.org/archives/mesa-announce/2026-November/000877.html

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
Gitlab pipelines passed:
https://gitlab.com/bkuhls/buildroot/-/commits/3be3dbae39b4b360f19f304ac32286042789c00c

 package/mesa3d-headers/mesa3d-headers.mk | 2 +-
 package/mesa3d/mesa3d.hash               | 6 +++---
 package/mesa3d/mesa3d.mk                 | 2 +-
 3 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/package/mesa3d-headers/mesa3d-headers.mk b/package/mesa3d-headers/mesa3d-headers.mk
index b87e890603..70bb40a99f 100644
--- a/package/mesa3d-headers/mesa3d-headers.mk
+++ b/package/mesa3d-headers/mesa3d-headers.mk
@@ -12,7 +12,7 @@ endif
 
 # Not possible to directly refer to mesa3d variables, because of
 # first/second expansion trickery...
-MESA3D_HEADERS_VERSION = 26.2.7
+MESA3D_HEADERS_VERSION = 26.2.8
 MESA3D_HEADERS_SOURCE = mesa-$(MESA3D_HEADERS_VERSION).tar.xz
 MESA3D_HEADERS_SITE = https://archive.mesa3d.org
 MESA3D_HEADERS_DL_SUBDIR = mesa3d
diff --git a/package/mesa3d/mesa3d.hash b/package/mesa3d/mesa3d.hash
index 62eb463629..dae0fbb9f3 100644
--- a/package/mesa3d/mesa3d.hash
+++ b/package/mesa3d/mesa3d.hash
@@ -1,6 +1,6 @@
-# From https://lists.freedesktop.org/archives/mesa-announce/2026-November/000873.html
-sha256  04294f75d22e9f61cd1e050206bc48b3d39366e788f1803a3368e3d5a872ce18  mesa-26.2.7.tar.xz
-sha512  1886bd11f1a2cf8aad5289636004f26536c8dbef47848c15f1ca307b8f8e98dc853c5901630f9be37bd0f1bc044990b924ab698bd493751ce48acb8eddf569d1  mesa-26.2.7.tar.xz
+# From https://lists.freedesktop.org/archives/mesa-announce/2026-November/000877.html
+sha256  58878dbad3a4bf7ec29639f5db8e2905631a52169729282a2f2614adf3cecbcf  mesa-26.2.8.tar.xz
+sha512  5161492b96fcc2085a50d8a62db4e0ff5c2aeb9d50fdf9ffb4950052078dbea3d1e1bd0e17dd692dc93ec9645e18d0949fec52b2d5c6a0d1fe4ed39f813b409b  mesa-26.2.8.tar.xz
 # License
 sha256  0d1a0472ecc81830e75c20d59b0ea02841e3db21255e0ebad97ab682c54d6615  docs/license.rst
 sha256  323c587d0ccf10e376f8bf9a7f31fb4ca6078105194b42e0b1e0ee2bc9bde71f  licenses/MIT
diff --git a/package/mesa3d/mesa3d.mk b/package/mesa3d/mesa3d.mk
index 7e7366b275..2796e9993a 100644
--- a/package/mesa3d/mesa3d.mk
+++ b/package/mesa3d/mesa3d.mk
@@ -5,7 +5,7 @@
 ################################################################################
 
 # When updating the version, please also update mesa3d-headers
-MESA3D_VERSION = 26.2.7
+MESA3D_VERSION = 26.2.8
 MESA3D_SOURCE = mesa-$(MESA3D_VERSION).tar.xz
 MESA3D_SITE = https://archive.mesa3d.org
 MESA3D_LICENSE = MIT, SGI, Khronos
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
