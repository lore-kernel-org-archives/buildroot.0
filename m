Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0EC7606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 11:24:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ouhykZkY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=UETCrlg3
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 85398406F6;
	Tue, 22 Dec 2026 11:24:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6Tr2tdqufU-d; Tue, 22 Dec 2026 11:24:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5507740661
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797938665;
	b=jWUNMArNmUgYI7TKILGLpijNyrEe4V2x9HmmfDVdg1Va1cBMlZhL5RekI4ODiDN2q4eK
	 4Ag5QtioHJy/uOhbU2OuIrfxdHSE+9pF4U+MXFRGLxw67PFvfXmtB/p81STcFYT0ncVg/
	 cQjpagwNsWIcsSP1yAsiNf/1XqbYJo2MCOYl/EenXtsit6bftGOrO/uVzCqG3uWaBrrPL
	 1T6pgMds7Gatu/DGFP+SNn1Rf1GWbSStyRve0hxlwlPOS8ti1S3cMvC2RKZacvuMPCOsE
	 NCuBA5X/qqFk33y2YGn7cxcE+PNU2GkBLTAS5+2WXKKKWvih/7R4NopIApYigtCSYLQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797938665;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-Id:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=G3fl0RkGmPCQqt6CIrx8Ytc22r1A05ee3lEupaayKvo=;
	b=hRkrSEalNFndmdsGo+IkRAqDghX/vZxFUf/uLLW1hEY4KONIMKI6UDM2gYuPrsXjjATx
	 7vvAEqcbOyMlevz8XePODhTJRmY2pGcpdlumFaUGtGuGDCErMFQkHXjt5cJNCw3YM+Joo
	 8sWjTAvpxyufyxdRx4+cV5rjGCwnKs4UfVNIzZsPXWddpX80jMSMDpPJhv2ZBTM7dgYc8
	 bSg6zTq5jrYieowSdeGWVhfSdIwmxjIXjS6BNFvHz1X9BCwBxO5rPMIkdeQHTY7NTvTav
	 wo44ylaBtzZn1oLVT65rrDPeVhU1+dFqHIV0UXb6SzBjCWs+UR2zyBRGX/XMJBX3U3Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=UETCrlg3;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797938665;
	bh=G3fl0RkGmPCQqt6CIrx8Ytc22r1A05ee3lEupaayKvo=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=ouhykZkYDjVZyeA6LNrPOr8TCkde/iZeT44iljjGOw91BjAxHktfvwxqz3Kt1Bxuk
	 CA2d/bmxvLGgwhLPvpejpNDcj9nfS2C0a5tgcjPwOr4RAJT/ZAtlxAR5qw/KBPdCS5
	 UJzaz/tlky3gUvm+r14OKPKVh1efM4G2/EnCl9d0/62CTM+RUWFdggZPFRaOvXKGMe
	 UPqQj8y3h8rQPRherQDxHc5IdH+tJnr4HnGulDVT6noOK9tIhxq0muZFlwon20TIHR
	 GSe4rsXSkxocbyryTwYe+hD8jNNIjoOUI8IiwdEfWaBZ2G1/bxN4RGO1kHV6M3NAG+
	 BVrkZ40tjx3xw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5507740661;
	Tue, 22 Dec 2026 11:24:25 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7C0D01A6
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 11:24:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7938940661
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 11:24:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jzIkDYEvANsc for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 11:24:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4D04A40660
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::631"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::631; helo=mail-ej1-x631.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=googlemail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com
 header.a=rsa-sha256 header.s=20260707 header.b=UETCrlg3
Received: from mail-ej1-x631.google.com (mail-ej1-x631.google.com
 [IPv6:2a00:1450:4864:20::631])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4D04A40660
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 11:24:21 +0000 (UTC)
Received: by mail-ej1-x631.google.com with SMTP id
 a640c23a62f3a-c521de65d01so106468966b.1
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 03:24:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20260707; t=1797938660; x=1798543460; darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=pttQCZz8kPDu3Wik1kn4J2Jl99+ct+MNepiXtm0+KmU=;
 b=UETCrlg3Ph6sIsgoRzoV1hDuGloIUeq45RUreAmjL0Smihw2LwMkYq/erYsbB0jmIV
 dHqestM03iNI2NBYPP4Iif6rIuZUYsXP+foskdpW8dsefEk6rRjxXS04i3olwy1geru0
 /wLZApUf3czv21L3m/Y0brUKd4U7YDBD5Wn0psCRwNzwyKuDiPuz0W51U1gyjmQ/NroF
 uAALcnp08yZUtlRirp50Ao6Vs0jZganFcb+m1K850fMBkT+cZtyYDw/qiQqjDEL2R7fo
 +F8bLWDq51ehZYsUGroloTpqF3mxGhC2j7tLhJGaWzVgngL9crWk3pRDdBvLxzPKdwMf
 djsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797938660; x=1798543460;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pttQCZz8kPDu3Wik1kn4J2Jl99+ct+MNepiXtm0+KmU=;
 b=aPeN4w8CnyAgRyu+aH9hdHBR+vUQR11kP8r6r0a+aMs6vwCBZDJCv4D90ZOTxIH0E0
 ShB6HN/d7mzW4vLuXexYHT1RBNvzY/SjvtXmeg7YTDU/WnRntAO4orJhdjhwp8N8ghGR
 pZ9HFLJPm64gdyZTAAXcB6wU8supSW/hx02LJ3d7VJB+04jVQm4Mn82kNah77CHpBRRE
 57kXdvhO31G0A/wWKQJ/nyvQ6/Q+q9dhIiXmF9t3rB7NLliySwIS4alx9GPN+rb/4SKV
 EPHaE0KDKMCWlhICAc2YteVjRes6ak1IPypWvkvPZrHCDTjO4l8D/6ADmdjdF/TZcLGk
 bVyw==
X-Gm-Message-State: AB4q+uE2ybJxEbZyJ0p63zMfLabnftK7LO3/gWDzznHNYRQeyviuBRZ2
 6z53zP0l1swZAhKJcbtV4wCbljoRyJl2Hc5bEHhqd+TseyVCIq0cPYNenvxiRQ==
X-Gm-Gg: AZFdTZeFlMfx+c7DCmOoIecyUJDagHI6WNvYBB30/J8Kd6KieVJRCEVexGK/y/FWO62
 FCSVAob/sZGuzXP+hwzX6NnP/cYE7+9Kvl4iFTptZCv+7hOCPa/u8wIO3skvemdbWYgl9b8RHaV
 c/DULeKYFGP1WT87wX1qWmFYgmHzEIQiTlaTkgkmvNw1vgyR7+FKjU0o3VV8jq3PN75kwKoteSj
 euzlRFRTk/ENRwIncGWzxRtTjtc1SkkQmc8VXgc5sFQ3ncWP9GCPA1yN9OJaaUHx/gbZ21+xagW
 KXiM2bZaueFlSnRuCf3j82OcnBGkzdfht0Mdqgfn9ScO0GnMP2COeEPkvjGNn4XFUxZowCesECy
 gD4Z5EvvuUv4iDin4unL2fXVVuFMxZT12GyOFDytdvkvnDDVvDY1PCknJzzY0hU6kneSOOdXBZG
 iwdradgY+tk3QMXpHMnBA+bnUxJKSi5jHUcwQyhwysveO3vJjUWKjGOCq5Xx3c+ynGfqem6ZG/4
 /jITPaexu5Gw1iTTcx6yQ+i4UJma4hJsH6lIa7Gg8F3iGsMAOUjS0XvaKPBeQU0n8xpSxBHkDzQ
 givz2IiSLshPv4j4jkgmuIYa1B3aVt5QLoOqkiQdwAp9OXvarrzX6Qh0e6PqeKebC/ig8BNWtFd
 d94ovVI5XeljHTFmwrOtyU52gQC8OEQ==
X-Received: by 2002:a17:907:1c95:b0:c55:4376:f908 with SMTP id
 a640c23a62f3a-c59ea81998bmr120762966b.27.1797938659845; 
 Tue, 22 Dec 2026 03:24:19 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a632746sm236613466b.49.2026.12.22.03.24.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:24:19 -0800 (PST)
From: Yegor Yefremov <yegorslists@googlemail.com>
To: buildroot@buildroot.org
Date: Tue, 22 Dec 2026 12:24:17 +0100
Message-Id: <20261222112418.3665612-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 1/2] package/python-hpack: fix build without
 host-python-wheel
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Backport an upstream submitted patch that removes wheel from hpack's
build dependencies, as it is not needed with modern setuptools.

Fixes: 13b242fdaf777fb85fc3bf10ee77007816954705 ("package/python-setuptools: remove obsolete wheel dependency")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
 ...01-Do-not-require-wheel-for-building.patch | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 package/python-hpack/0001-Do-not-require-wheel-for-building.patch

diff --git a/package/python-hpack/0001-Do-not-require-wheel-for-building.patch b/package/python-hpack/0001-Do-not-require-wheel-for-building.patch
new file mode 100644
index 0000000000..e0c27e7117
--- /dev/null
+++ b/package/python-hpack/0001-Do-not-require-wheel-for-building.patch
@@ -0,0 +1,32 @@
+From 7b16611f8f0a039ab0a5d6e838e7fd638f263f0d Mon Sep 17 00:00:00 2001
+From: Yegor Yefremov <yegorslists@googlemail.com>
+Date: Tue, 22 Dec 2026 11:48:48 +0100
+Subject: [PATCH] Do not require wheel for building
+
+setuptools >= 70.1 builds wheels without the wheel package, and
+setuptools >= 82 is already required. Listing wheel only breaks builds
+without build isolation where it isn't installed, e.g. in Buildroot.
+
+Upstream: https://github.com/python-hyper/hpack/pull/310
+Assisted-by: Claude:claude-opus-5-5
+Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
+---
+ pyproject.toml | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/pyproject.toml b/pyproject.toml
+index 2bcca5f..e36f20b 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -2,7 +2,7 @@
+ # https://packaging.python.org/en/latest/specifications/pyproject-toml/
+ 
+ [build-system]
+-requires = ["setuptools>=82", "wheel>=0.46.3"]
++requires = ["setuptools>=82"]
+ build-backend = "setuptools.build_meta"
+ 
+ [project]
+-- 
+2.34.1
+
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
