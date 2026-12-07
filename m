Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E74F606A326
	for <buildroot@archiver.kernel.org>; Mon,  7 Dec 2026 08:04:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=EOijDan+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yLPGJJrJ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3C4EC80F66;
	Mon,  7 Dec 2026 08:04:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SP0e8rjQiOpa; Mon,  7 Dec 2026 08:04:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4F90580C76
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796630646;
	b=WyGxF416wpgObM9X9JFkGmJaG1ltv9h+FhlFev39bbNm+Mu5XAZZ+dwfV3qe/p8HKg0h
	 ecICZpTSpWtgHeLnkymo0qbBrWL4eWmp2FWE4IxYuC9bclpPnqa6QqTLI9xiCIypY0QiF
	 V3J8+h2rVYMFoNZLCBb9YGWxxWS4puvuyLItsUGfGmpGeEk49T+U+tqM41yOV75ei4+jk
	 3YLgbivyWH07QuxZocZMOkrZNFByG/XSZ7SIEVMuA4z7YwDyQe+Pr9Dr83sW/XOdCbFaH
	 GJC/henN2FeO7cVPcccPCtkNQCR6wfticTGSJ82bWJtVKJEEilrOCzbPlDawnYsp99w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796630646;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=SdJ9f7OwlXYbKFOQOi9nNEE5x8v/l0rzH0g/0jXxce0=;
	b=Dd3jaHRekGR3Th86C/K63acgngVcmxPvcP0s2FyJtPes9pvbOiDMchbw5bkxXNryLX7x
	 fq3EnHkHhhqYFDHm+E9LgizCgsjuf+jqODCVzb4k2PY34vWUrCZwTH71iklFug4qBT3Wr
	 7EFRVD2LK2dy5wK7i30QQYbi7kuY0Wp8MxtllcBR64EE8y0thzgKFKMji+kSKhHdxf+uL
	 LHXxqkV/n5D3j/xEBmj0n1/0d+y3M90FJntl6QHHnoZ+SA3MreH3w2S8RaENEzuTpd2t7
	 con/PnRSoYXTDiMKX/p3TdI24fuPMBBiOAS4nXrgUlO75WYNnxPkGIkvvZ7ZcrqYjug==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yLPGJJrJ;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796630646;
	bh=SdJ9f7OwlXYbKFOQOi9nNEE5x8v/l0rzH0g/0jXxce0=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=EOijDan+6Tav4HtofdN/c+zylrNfJqGlIsVHYHexwvv1DwoNb+We6rImSus+y5PrI
	 wRKMmf/pxuqSaBD6nYhj94OR6CSGGKZYKlipsA5NgBQ6guwP2zOeWUjbJU00xS5SFW
	 V+66m0z3p1J/U93ujPCz0rcA8xhzt2nN8PFATnIt6RceeiBJNj1A02Rd50GL5tNxmw
	 4WAlDkLhoWnXdk129xDMRrCEq6EWqmK0n64+BzFRXRDTOZB7sWr/THXidp3tQBDZOq
	 8xqETB97pY7sSJCYtOS+9dKx0AEbZ+P4uFaW6HJjxZ1W9JroWIKQ7cEswbXPt8ECYs
	 UVutAB7i7qEnQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4F90580C76;
	Mon,  7 Dec 2026 08:04:06 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 935E525C
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 08:04:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 90DBE80C76
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 08:04:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id C1Y_FC_98WVs for <buildroot@buildroot.org>;
 Mon,  7 Dec 2026 08:04:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6F0C180C0D
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::334; helo=mail-wm1-x334.google.com;
 envelope-from=francois.perrad.86@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=yLPGJJrJ
Received: from mail-wm1-x334.google.com (mail-wm1-x334.google.com
 [IPv6:2a00:1450:4864:20::334])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6F0C180C0D
 for <buildroot@busybox.net>; Mon,  7 Dec 2026 08:04:03 +0000 (UTC)
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4bb61185057so16884725e9.1
 for <buildroot@busybox.net>; Mon, 07 Dec 2026 00:04:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796630641; x=1797235441; darn=busybox.net;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=zwzExZH1JQxh6PsTI8dq1dr4PeF1H1cU+9g57wxCeXQ=;
 b=yLPGJJrJ1iYinzig5iSejKVboO67DZjK05FVBDVe+4YnfEqVArMoPQ/rX6i9XX95Iv
 rydNVmD1kmRF1CVYcEOQKKFxRbGL789iSbzu39SkOimvXJMiDFg9w/NXuMwb1Vn6ZGtT
 zGJderzRPR82FswvD4uRj8XbA7WUoQgj05VWG60aR5QrPb2kWQAwTVg7KH3WcpJQ2fbR
 QD4zEdN4k8PJTdenNy0yB3dViImnOxRzH2Ys/AQO5YpXzyeovnr16SMzhFJL4oQHRTxU
 1wB3sBup4YNGMxKNOHLH58F7hinjNVf8ZPsixRIJN3yUC5s9NiCq0+HeibReGsADKLm4
 DaMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796630641; x=1797235441;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zwzExZH1JQxh6PsTI8dq1dr4PeF1H1cU+9g57wxCeXQ=;
 b=bINlMp8DknLRYDIU7eWmSoQ/y13HFhFIg3vAgO4zaiM6stynISSt4C2PJBSADGgWUb
 qoW3tzF5x+6MhO/KLOnJn2Cu3nBeGvn3+YApCO3QBlJJJBHMc0AZVjjosaSoWISFn5be
 KVRjMZL1fur8LzOK7E6Mtvq/Kau80jXXGkQo9fd7rFMeas11DjciinlTd1RyP+yw2cjL
 V5FJQSvraV9IVZakpk4cq33B8DIajUsBRIPG7XLRaRLEEH9bgWIBWL7WpZ9SknetW72f
 8FejMCV+oI4t2ZP1lFrgdTW4L73Wxc7w7MkjxqtJFMkDQLoOlkcmujwN8CKO1xEfn9ug
 kNuA==
X-Gm-Message-State: APuU4Z/leZGB0Q13j20UhPu6A1mqnP8v1L1Hd56mdRPol+H/ZUkyMs6a
 gq63YcfpKDjCfomrgRatBZJRjtybMyXa1y1BQknR5MU87oikKucm7ir+5W07ug==
X-Gm-Gg: AZFdTZcI+Z4PHX+y9TEbAmtOHphmmaiF3s4wNnpCQEko7NYo+tJXF6I3OFSmi4mEyId
 tsb4ZnIlC2OV3Mz2ONhMuVqDtQKavEPJQng8PZG/MOb8HZqK8AiRY0ARVukqFt64oM3wlVrlRkV
 XLy4PbPcDYPdTFsTgoiO/ej3lXq/8xUfAwj1/bjbBRYRt+a+YbAfn0PDCaGQYwpvwIbkGa07t3i
 rj2hcvetJMYfQxyD3xfGewsMmYh9FvsTpzIYuxljri+6JRSAGzBV2iIaS0N5Y6mc6L0GzIad11X
 GVguh1veezumGhQJ4RRR+s2PZ6kRuZFuVUGNXcPudK1TObjZ3FLtKjBwXFDYccRmIblnOy/U9qv
 kcUAEuRUseTIUWwS+8XThYokgCTmFS5EL1A62cz3mVrdDZ+dZgvZqoQVnUUcPDIxSQ+ylQpBf/W
 QyjzS2l4C15XDmV3kc6S2gD0f/fbFHO29h77JK3zpzskjP0dm6srK2ehoWoXk409KRCyhdHKjwP
 +5sAy200Nfki2VCSK4MwgM+d/MyJQ+X2onYCTDtlZGtYfJNZOxONwE1fkRoyIAzGdxnsLMAwJve
 msiL/B66c1H5kQ+ViCHhCAl2htlo0AD7ive1yX1LnQ6zE7Xk+3aIytMiy4n4Pk66BZq2lfI4Dzu
 gqUOVb/+P
X-Received: by 2002:a05:600c:5027:b0:4bb:6626:5a25 with SMTP id
 5b1f17b1804b1-4bbeb8be480mr201015185e9.20.1796630641410; 
 Mon, 07 Dec 2026 00:04:01 -0800 (PST)
Received: from vm-2404.. (143.184.66.37.rev.sfr.net. [37.66.184.143])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea2a0484sm276350615e9.11.2026.12.07.00.04.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 00:04:01 -0800 (PST)
From: Francois Perrad <francois.perrad.86@gmail.com>
To: buildroot@busybox.net
Cc: Francois Perrad <francois.perrad.86@gmail.com>
Date: Mon,  7 Dec 2026 09:03:58 +0100
Message-ID: <20261207080358.273006-1-francois.perrad.86@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/libglib2: bump to version 2.90.2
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

see https://download.gnome.org/sources/glib/2.90/glib-2.90.2.news

Signed-off-by: Francois Perrad <francois.perrad.86@gmail.com>
---
 package/libglib2/libglib2.hash | 4 ++--
 package/libglib2/libglib2.mk   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/libglib2/libglib2.hash b/package/libglib2/libglib2.hash
index b6203dd02..4898d5ce0 100644
--- a/package/libglib2/libglib2.hash
+++ b/package/libglib2/libglib2.hash
@@ -1,4 +1,4 @@
-# https://download.gnome.org/sources/glib/2.90/glib-2.90.1.sha256sum
-sha256  93c941aa17d5eb1d53fe838365f29a8b4e539c222a256d974ec8f30fc413e396  glib-2.90.1.tar.xz
+# https://download.gnome.org/sources/glib/2.90/glib-2.90.2.sha256sum
+sha256  edf473b4f5ee70a31d2410622ee605dc4a2c8c46dbc0ec53c9abbaf3960232fd  glib-2.90.2.tar.xz
 # License files, locally calculated
 sha256  fa6f36630bb1e0c571d34b2bbdf188d08495c9dbf58f28cac112f303fc1f58fb  LICENSES/LGPL-2.1-or-later.txt
diff --git a/package/libglib2/libglib2.mk b/package/libglib2/libglib2.mk
index 23f6643f1..ef70bf242 100644
--- a/package/libglib2/libglib2.mk
+++ b/package/libglib2/libglib2.mk
@@ -5,7 +5,7 @@
 ################################################################################
 
 LIBGLIB2_VERSION_MAJOR = 2.90
-LIBGLIB2_VERSION = $(LIBGLIB2_VERSION_MAJOR).1
+LIBGLIB2_VERSION = $(LIBGLIB2_VERSION_MAJOR).2
 LIBGLIB2_SOURCE = glib-$(LIBGLIB2_VERSION).tar.xz
 LIBGLIB2_SITE = https://download.gnome.org/sources/glib/$(LIBGLIB2_VERSION_MAJOR)
 LIBGLIB2_LICENSE = LGPL-2.1+
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
