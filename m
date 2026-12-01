Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB39E606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:37:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=mrgaMMQu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gNJgfkXr
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 79AD28100A;
	Tue,  1 Dec 2026 02:37:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id to0_ZRhGH3oi; Tue,  1 Dec 2026 02:36:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 420BE80FA7
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796092619;
	b=pOuW8TdUTEMcBWtu9aqOuZfC6YGqZl4Rwa4C6RQbx6cEmTgt5wYL0VTj7zxXqHALSMwL
	 tjAzCSb43TmWOlejS4/x6gRNooVWyJ/mvmFNn39OtE4U6lDPyzpsLJfox2Xt+ZYmFxknQ
	 iuNOf2nTVGFroauBim33B8aYJ9JoMybU+yRw0E/rtGjcuFR78k38+zAAiuXconqTS5cjg
	 w1tZZ4rS8PdEmf7amyQeuQEIdckCiXRMQMZZl8EuSqhoiZGI0CzS2U0rbn//cy7TJK+LL
	 eo0IlL48Sm7vzo1UBar3mbaU07X8ViUGtYK5xyS1K1EfVE0pqNmUws131qq9AD2khRg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796092619;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=9Wp3+Z9RzBQkUsf+8yc4AaxHM+uo4LQGigjlB9ZLBoQ=;
	b=WdrouRdITNvXDlwAjTp9j5RFenfd7J86owYhTPMrPqdt5LcCWS0jGvOcrdI2GCfMzF/h
	 nOv7wc8PLYCKrR7xtw8qPzwd0xYrWuvT3bnV2P+vqLhI7KGJ4GUiT7I6I+V3xdVITr8+m
	 xYXZhuP/zj5iDEOMFuobVpWCyRQJz8cGILNTvsl6jbmZW9lojJUJE0ByYMo3DlItSx5fV
	 puj8zDvwN87y6UVb1qqML5ZoDSdriuEPGSbRmy1/Jhjo16hNq2ybnQaL4lDPrQIj0VoCd
	 uWjQifM1IVm+xYmGK+i6skljfWLact4FW+sSPW/pqhYwicpdgm2HUFeiWHO7x86uOJg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gNJgfkXr;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796092619;
	bh=9Wp3+Z9RzBQkUsf+8yc4AaxHM+uo4LQGigjlB9ZLBoQ=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=mrgaMMQulq1MiI5FTp6TNdLgb32FCDLq2fXvUoFZ/2L18uCoMPdlJ0SoBITPBiz4Z
	 6qgXPvC3D1N1cX53eR+I2TUchpuezY58lVF9MO7z74p5XR5UqkUyDWLkr1NTCrXtrp
	 OIp7lhK4X9Ela0dn6ZPalgvFveTRUJQsLej/jFabyfv9kjPM+cysw2AX+IrrgIGfSJ
	 RqsguwrqTGlPXlAYQRvxUN9ZDivN3zbiQm+QDjnN8N10S8ZtvymUfJoMG8kUw6ruTM
	 Oogev98H0Pe43AVPEAKM2XSbIm4cSrYZ23xA6TvZIxWEqOch6RraIYaNjj45p4gd8m
	 itZlc05cyYjKQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 420BE80FA7;
	Tue,  1 Dec 2026 02:36:59 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id EA1F7158
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:36:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D017C80F22
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:36:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6VEDHBnfXKf1 for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:36:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0072880EBE
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c35"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c35; helo=mail-oo1-xc35.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=gNJgfkXr
Received: from mail-oo1-xc35.google.com (mail-oo1-xc35.google.com
 [IPv6:2607:f8b0:4864:20::c35])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0072880EBE
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:36:56 +0000 (UTC)
Received: by mail-oo1-xc35.google.com with SMTP id
 006d021491bc7-71ac798b8bbso6728197eaf.1
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:36:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796092615; x=1796697415; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=T2+Jh9P9g+4P40SLWMx/9WkBOOtVsuyVt0v5+HwLar8=;
 b=gNJgfkXrX1yL6rwfnHNfNGrODEZVMtKv+T8SeJ1gmTe7Gus+k5Thydq1maUPt4oFHD
 sfT0Ma2+hkUQ98FfKLYIB0FhKKWZSzNNPTUm+P3Hz79Oted2/kCd9GaUBQ1ZWp4CbQgN
 kuA+IFXhktTcoUcokwMMG+mso0SG0V4mnV4skf6NdxjRTusdo+OhmxTYzPy3QsTohpXw
 fdjGm1nxtJlSi3sb/AnZqUl/31Fjzg5ct+OlZPDcMLDyqK3GFL3tkNnvRAhf5p8ir9Pq
 I8kSKzDnRS59Aw0g0f4UGTQ0ijagwdr47uTxpNUMXpyYWWes1l2yx5CvQt29G1BhGw+u
 JrbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796092615; x=1796697415;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=T2+Jh9P9g+4P40SLWMx/9WkBOOtVsuyVt0v5+HwLar8=;
 b=OdR7RTAEl3B1u0dFS4TBazuQMXKwmAUOah1x+RkcQjUHUD6R/mmjr5BTxnmeErAHLl
 I/EiPHkNSE6c3MReMUCXElfHYDNMsgrdn2jR3CgbYOONdPcqbynF9v6HH6fOAmPoxf0B
 vFDi4sHciWZwmnZvaDnhCsxu7+wfHWQYkXBfsfHiEKgqc8td6jfqSuXGja9mcMHhRmPm
 +5opu99kCxwwYVnOMUXXtVNTrt3sTy3yfLILaOQ33i2GfT0yyFv/AC2FC677P0MFn3oK
 /7UC0C7VZhzzSJu5pGAehhXNvjITc6zgZrdhM3n7GbJUPgIcdaSO+6fcGC8t13i3ILFz
 6Wiw==
X-Gm-Message-State: APuU4Z8mYpo5lh3qZ0XlVpBc0iNU2FZGu2Ty5ELVkThjwesFIRih6bJT
 /00hCh3xnwDoUZKC7KKAkzcg6VWo+U2VThvGS7RAw6nBehyJUDiJct7ryiewXr+oEIQ=
X-Gm-Gg: AZFdTZdH7v9YPiU8MxQqi5tOss1WDV8mNjlpCnAuzCudrEZwhfCqHF3Qyv9igKgOLtr
 H2PtNQ361WsmSagPd5RbFbjFC8GCaZrJDAHUskO4hbkEiT/2V4kWKUPiDGVbbC6oy6WHjEKwHSL
 9HqRrQ2q0jf2SzgskXEInBbnDLgfuFzf+++HnuD6xd4KEW86kjdN/v3i1SP89lIFu/oSLHODw6A
 5LqehKWi7nACZuW9erYdD3K4zqxeoDqm6d/XV93g0HWrGDp7K6KXbrVjCX0KrHu6le0IikREOnF
 RpIki1Cj2keD6a/KZprNpEToAWJvc33gbAZ/5QWDKMk91JfAMrDw6WNeFx3n0vaeNGcGagYDCSB
 IeRYYL0RKracrCaYPTD6lcFFifVtCZ9jErBXWkPqDyip26/Ba4JY5iT/OvhtsbHpx5phvuFGaV1
 lQxXx3TCelDSF63r9WUc+FBOnTfrYamez2173cmdcCmkXsdQtT0KP9zwHsru6M/MUZwKCSwA6Bi
 UYaJV0B4yZwKY2ugDr6t/vYU4h+QIO5vx6vetNFuaiIp4/isuKbPZ4OZ21pBSVdsdOawLangdh0
 Mx0jhqLKZZTqQmscU2zA01eAevelwd9V95lg4LDTS4aaOFAgxxMJ15McxugXfaGqMBAd4Czqy4k
 u53j2JfLsTOPHrA3EcGIV44I2qEhiuqfwJX5jdCm6aEFbGYvXI31xg74tvwYzTfrL0TKqJYPcKR
 xJNukmPmtrHUfuEOqqT2MFtMlB0LRGnlx/zD33xPwjEkFxcfDVH8fhVHkHgGezgyWF3OBPPdpxc
 BYjVEZ5nOw66pqv1xGktuLcrQ==
X-Received: by 2002:a05:6820:c0c4:10b0:709:f34e:e46e with SMTP id
 006d021491bc7-71b39299164mr21846898eaf.1.1796092615532; 
 Mon, 30 Nov 2026 18:36:55 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc6108104esm29983958fac.14.2026.11.30.18.36.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:36:55 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 19:36:52 -0700
Message-ID: <20261201023652.1875454-2-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201023652.1875454-1-james.hilliard1@gmail.com>
References: <20261201023652.1875454-1-james.hilliard1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 2/2] package/python-grpcio-reflection: bump to
 version 1.86.0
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	TVD_SPACE_RATIO,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 .../python-grpcio-reflection/python-grpcio-reflection.hash    | 4 ++--
 package/python-grpcio-reflection/python-grpcio-reflection.mk  | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-grpcio-reflection/python-grpcio-reflection.hash b/package/python-grpcio-reflection/python-grpcio-reflection.hash
index 1f5b56f58b..b9a9f2a5ba 100644
--- a/package/python-grpcio-reflection/python-grpcio-reflection.hash
+++ b/package/python-grpcio-reflection/python-grpcio-reflection.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/grpcio-reflection/json
-md5  732c4dde3cbd777dc44d0fcdfa20acc7  grpcio_reflection-1.85.1.tar.gz
-sha256  a3257f35cc817e372cfe330ba3411fc0c61f23b09a94dd2d8f91185955c5533c  grpcio_reflection-1.85.1.tar.gz
+md5  1bd1eff2791f308694dc4609e4a74d7e  grpcio_reflection-1.86.0.tar.gz
+sha256  aa88def5a822544ce85bc2112a10e1629fe8a0b6d98b2acf9831501a013fac8d  grpcio_reflection-1.86.0.tar.gz
 # Locally computed sha256 checksums
 sha256  58c86a3f2b5cca0ebdf9ed3e7f4e6dc38e3b38796d8c3dc92064c62a4e39d0dd  LICENSE
diff --git a/package/python-grpcio-reflection/python-grpcio-reflection.mk b/package/python-grpcio-reflection/python-grpcio-reflection.mk
index f21b8d5e91..ea10674027 100644
--- a/package/python-grpcio-reflection/python-grpcio-reflection.mk
+++ b/package/python-grpcio-reflection/python-grpcio-reflection.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_GRPCIO_REFLECTION_VERSION = 1.85.1
+PYTHON_GRPCIO_REFLECTION_VERSION = 1.86.0
 PYTHON_GRPCIO_REFLECTION_SOURCE = grpcio_reflection-$(PYTHON_GRPCIO_REFLECTION_VERSION).tar.gz
-PYTHON_GRPCIO_REFLECTION_SITE = https://files.pythonhosted.org/packages/3d/57/6dd3f295af8c5b0516ae58b252fad8f07eb18c13b6e81db04b3537740574
+PYTHON_GRPCIO_REFLECTION_SITE = https://files.pythonhosted.org/packages/a9/d7/b4ce8774a3b44082be727a08bcbecf0895aef9eea97721d2a99e56fc19cf
 PYTHON_GRPCIO_REFLECTION_SETUP_TYPE = setuptools
 PYTHON_GRPCIO_REFLECTION_LICENSE = Apache-2.0
 PYTHON_GRPCIO_REFLECTION_LICENSE_FILES = LICENSE
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
