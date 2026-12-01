Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18913606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:01:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=sbMGBklc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h8NswJP3
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E40256082B;
	Tue,  1 Dec 2026 02:01:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FaX8917KRO31; Tue,  1 Dec 2026 02:01:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 73A8D6081D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796090513;
	b=tdjzH01UKcdtdP/4+ZcUDHYw+AhASddGwIR0tM+HmEO2SVusuqP5lvgdtHA0zBK0NrNS
	 88YXifst1314eDJepTxYfKgVoaAnsdAXG/EjemQhzBMOyz68QQVLhrsrrqmc37oTQrzcm
	 F9Do2qwxkc/+RhbwghGlqzYgHNuejX5pywE8uB3qwdjAorWV8DC9/zlo657B2+zuW0Lui
	 12Ul8e8R9QQGsZLzk8+gOHlQhMPDcUGl9Ej3d28HKYRO1zTvcT+o67qWED6v5MojJAlEU
	 GcKOv/Rt70kyJL9d9pOkHx3NeIJE6vCVeVDtg2IJiACDbWtLEYW+lWBxrX/kr6mgXjg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796090513;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=6aBiQALJEFaPcFBNk+kZTdbzf9YMi5w4mJty/EPz508=;
	b=YQ3i0S10AM03gIGXbv4dafoC3jjHCZPdP1ETNjd18FN1iSGP7UaM4IOt5Vt35Jp4KiUd
	 vixnGZtsQSU89/tgZGz/ePPdt9j/WyZX+cT6AquJwcSWavXqSLrepG5geXxuY0g4EBQZV
	 sZybG4JLv7U9t4Mytx8EXc9Ei55hGNy3qaDCZ8X8vsFZAbNfrc+I/m3+oBsrd/O4Wxyq8
	 ezig1v/sKvocFPmOPPsw8nfNqYKBS1OfUPWqHZLTnbnQSJpB4IX275zXu4+VArM84zJlW
	 VWVVNVIKrclU37TrPwZhfWSyBQ/sxPQpv2tzI1gcliMHdUd3YpgdBNiHdWjzutEbr7g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796090513;
	bh=6aBiQALJEFaPcFBNk+kZTdbzf9YMi5w4mJty/EPz508=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=sbMGBklcudrlNRcc2+Ac5VWt+Ek61OOGZizNS6hkvm+y20uQIj1KKpSM3nxYybKsI
	 6tgMVHtavlkBVTeTqF1fG5o9GPWH0ti3oKkmAs4/qU4LCnqWTuOQQ8jb1q2yQBa5iY
	 iVfEU/zhBpMSe9ocKY4wx0BYHBVXmFBTywBrHvPrGLA7GYT2Ogl15rEhkVJmaguZ9h
	 dxlIC41njUZR6dun2j1vJHeZ/i3evFo5WPPyW+1mZIuJ/iaWdMYlJmf5gkmjjy+rQG
	 6EDRXTfleLFe9hiIC+UZQtUSdurr38G1aTcbr+sER+It8SVf9WrMQJqtFnrhCOZHOY
	 YsGshlB+VST0Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 73A8D6081D;
	Tue,  1 Dec 2026 02:01:53 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8A0D5D1
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7C26980FF8
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id B8y-bB7B1Tf5 for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:01:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9F68B80FF4
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::2f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::2f; helo=mail-oa1-x2f.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=h8NswJP3
Received: from mail-oa1-x2f.google.com (mail-oa1-x2f.google.com
 [IPv6:2001:4860:4864:20::2f])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9F68B80FF4
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:49 +0000 (UTC)
Received: by mail-oa1-x2f.google.com with SMTP id
 586e51a60fabf-490d838b425so4742016fac.3
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:01:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796090508; x=1796695308; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=GkM60xE0nYfM103vaEuyDg0f2/Svp9JhG4iaI5S69qc=;
 b=h8NswJP3R/OZL8dStQq2M6bl7TSR5OUbI1ghIF4N20rhCgvOgh+CKwLpZqd6XXiY6C
 yXuXTNYruPE6uHCwaSqYjJOrY0gW/+8IfoMPT77M8+pOuKpr7LsEKzHsXBHHu19ifR15
 HQXU4O3+AGYNWzv/R3FGuuxsJzQzmCNobLCYCMp5A3R4WGzlMHWkaCyrXCSDOkno1NpM
 VvcrP4OhzCxPiU67795u57sjeQaNmB+1wH4NLkvTn7M7BhVEigJk3HvB78DbhJjYgkiN
 sfeFbqg3r1w5ElHU7yXW6V7guLo64yDtc4y+2lX0BeHyU+avCUjZTHRpFbEjfZCoVRfR
 QpFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090508; x=1796695308;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GkM60xE0nYfM103vaEuyDg0f2/Svp9JhG4iaI5S69qc=;
 b=wNdSbNlv6lpno9vpxVGU1MyedYWZfXh2PY3Q4mLENo9nVWKKL6amhPGSmLT5fZVAEs
 8am+FZOpVzFw3FeMLaFYNdE4YUs8VMvQXtQFG0SHQzsvpG2cQQ1KZvHgCUcg1ZqAyElu
 sgPi9yetR55KlG4ydLeKTY0lOIwfQOtd3Ll7ynP/EfzKCrq+aA6NUhRyl/7HUfA4I7PD
 092u7WbYHGN9gqBewLIOS9I+6zLtgabqhTXELbc/Ws0Y9iNXMkEHA3+GM3XOklB7v0BN
 39rhlInPS1z3VZWpk7OaNLNdgvgmiv/opIXEwCPeAujT07L9u/s6iZMfF8Vb4dTNwmgt
 WfdA==
X-Gm-Message-State: APuU4Z8uEWoFYue5EyMVFU2g3RgQSFltHKeJEUXvpSlQEmhUTkHSjJ01
 MWKb4xtc8FTdxwAZMWt1RMd1s9gktmfvU0lKLHgVhsR+MbMVcFtN6XtLNBk5mf0F
X-Gm-Gg: AZFdTZfDxaNByHg0YLq1HIpL6p3TX9KbXt7/JoscnAuQ/iV5m2ysxEomefDUTkagEl+
 n11dlqEEHfdhdfgeMsKKyRVd4WKIfvOT2ZTDo4Q4ASlguWqOSJXmUPGrz07OcC4RKpdxopwaoq3
 NAMoa2Y/e//WV4H8YU5muH0AbVqF90EY6asiTMOXh+d3I6P6ua/tAich/+KAAZ/Igbk/yWWl8QA
 xaYiO28jPE+v7mL0orM/y0md5SqPxD+Mg8s0Jlt+1pCZlEvnXJlYOKMkwTlyx2QqC4Ie2Oez+YG
 MoBCDT/tKB937oulO0aroYsxtVs8CMno/tGx8peoRmxOZt8Xkw01LTxTxJNBwYqbB5jiSVJfZUl
 PTDLcdtUdyILOGMOx6sr4CIAbPRTAuCl1vwbLjtm99J4qpaItZsCMPskrYMFBWVoenxdmqxni3Q
 rrnkRpkvI7oFUSOhmH6Fv2CTphuXpigxPxHlASkX2cJJeyHLq/Y5i8z8K082PSBROzey+yiKbu0
 GcMjhZHMHoPET/Dsv+lYKrWJs3pCSpmtBrIITINRudRC0bFdpNnxeu12bbxyBNNIZrmSzE9PHHu
 VpWtXDB/8mJx6UImBhsM1Fa86CtGHCHUqLfQR8ctvkbyYHWg0DtrvYsb8CxEBrhe8KjitSRwNKt
 dvVTYzmLvMx4SlXXRYreh/oWirppBRXIkpRDvmSDR2ycHmRwQNEnOZ+8MmFrpn6f+vHJWSo9iON
 E3zYx2MrpfS+yKoX0Or3ysCqRwlt6r11qoaDLucJK7edWYmQ2xDOE16TMSkplLRp/USj5ZmfnVx
 Rt4
X-Received: by 2002:a05:6870:b28c:b0:4ad:64fa:2c2c with SMTP id
 586e51a60fabf-4bc7bea8180mr31038241fac.7.1796090506357; 
 Mon, 30 Nov 2026 18:01:46 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5ebdc0bbsm29226316fac.6.2026.11.30.18.01.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:01:45 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 18:59:43 -0700
Message-ID: <20261201020116.1873731-18-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-fonttools: security bump to
 version 4.69.1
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Bound decompression of WOFF and WOFF2 font data and metadata to
prevent memory exhaustion.

https://github.com/fonttools/fonttools/releases/tag/4.69.0

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-fonttools/python-fonttools.hash | 4 ++--
 package/python-fonttools/python-fonttools.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-fonttools/python-fonttools.hash b/package/python-fonttools/python-fonttools.hash
index 5a3d92735a..68728b9ea9 100644
--- a/package/python-fonttools/python-fonttools.hash
+++ b/package/python-fonttools/python-fonttools.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/fonttools/json
-md5  e8b5caba01e81bc70a28f3a64c5943f7  fonttools-4.68.0.tar.gz
-sha256  73294e233070f71e2b3653b6bd8564af676d57f26d075761fb06d1ab2e4a7a5d  fonttools-4.68.0.tar.gz
+md5  48c7fc8b2eeb58741e35aa7de7cf6e3b  fonttools-4.69.1.tar.gz
+sha256  d09a2ea8ed4c71ac52e789ba9313da3e26cee3f812400d7e8a8b3a38d0f98dfe  fonttools-4.69.1.tar.gz
 # Locally computed sha256 checksums
 sha256  6787208f83f659ccbc2223b2fde952ffa6f7e8aca62f1a8a2bf5bc51bb1b2383  LICENSE
diff --git a/package/python-fonttools/python-fonttools.mk b/package/python-fonttools/python-fonttools.mk
index 902b166206..9d74a33b51 100644
--- a/package/python-fonttools/python-fonttools.mk
+++ b/package/python-fonttools/python-fonttools.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_FONTTOOLS_VERSION = 4.68.0
+PYTHON_FONTTOOLS_VERSION = 4.69.1
 PYTHON_FONTTOOLS_SOURCE = fonttools-$(PYTHON_FONTTOOLS_VERSION).tar.gz
-PYTHON_FONTTOOLS_SITE = https://files.pythonhosted.org/packages/0c/b5/672312ae80ce8b8eb9779c56052a24c8f36652aa7293a1a420553bcf03e5
+PYTHON_FONTTOOLS_SITE = https://files.pythonhosted.org/packages/06/7a/83dd380d74b56a57c3eafce90265035d8727469d05ca4d2942d14367a6c7
 PYTHON_FONTTOOLS_SETUP_TYPE = setuptools
 PYTHON_FONTTOOLS_LICENSE = MIT
 PYTHON_FONTTOOLS_LICENSE_FILES = LICENSE
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
