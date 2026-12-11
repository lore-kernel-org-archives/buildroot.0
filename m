Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F0E8606A31D
	for <buildroot@archiver.kernel.org>; Fri, 11 Dec 2026 00:03:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=VvQ/C2sj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TgN+JJ2P
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 528BD810BD;
	Fri, 11 Dec 2026 00:03:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id L1Ng_0uPiNtM; Fri, 11 Dec 2026 00:03:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 71A8680E48
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796947411;
	b=AsjIfU4kh9EZ30I9YCStryRRcalczKFH3kKkmwcbzAjtkUxsKE67BmX0fxWjYOYeDczY
	 bJ+6YcBV67ff9YeMkkLbXDPA7J4FMzFY1T1rmn24i2UmI0oo4sIIzw//aAWCzFzf2onT1
	 au/qe8diZ6J4RQEPoMcujZuFuwajb1twa0UfNuFwP9SkiN7pkYSeA18s4BhZkSpEkK5l+
	 HqBLlvkx/JDermn4yw8bTA3y1Kwi2oOzMcdGYepLaZlvXS0EoMmnCi3YNO+MCBVOcKews
	 ejxzs01MTUOFjQr9Ls/E72J4Cyt+eBv2wPsHpcsF7Ag4E+kQPwQL8NLty0127qs6bDA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796947411;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=tqywGHWg2OqWoIAwcQfFy3i/bjMa7DUX6rBBxZo3hew=;
	b=hItDndc4+fCGvTpAlB0/SDeOstqF0dp3n4QhgUzmr7PUyrvMtySM7+ZV4DdtCCvA484/
	 Cc8JBNs83Dzw5rlVA/wg85vkKc0FyFcBvRtMV09ceR+4UkG4M2XYzapT/EBQowkWsWaZU
	 QKeOLZHSHWd/C82I0G2e0u9e0I+HTuwd67hHQ+GTTK6XM0Ld3IMN/g4KV4Fo3Ad20YW/x
	 iJd+TzUs6O9GtxMLbPEt24x7wfOL/fReWGMt4RNK28vuIE95qr1RPem3ws1TVHpVsqY68
	 a9hgVqyvQcH2anlwxWo9yA8TFE0V5qpssqs+yc5qY4wrzgxKM8j5+Vvzt3qkDQFi8fA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TgN+JJ2P;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796947411;
	bh=tqywGHWg2OqWoIAwcQfFy3i/bjMa7DUX6rBBxZo3hew=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=VvQ/C2sjZgSXiRYQJmpqc0dNQAf6dGpDmmCkYhP/BPB3UtRFjQgMNqsc+95JH/kME
	 Z4fsjejW94spSZouddzNILpCJmukC2WsMa8fdSLVZZTbCJ4P0cjWbT8yjQ1nS5ujSr
	 npXl7MUf4J6lK95IMwiyw5NDpFvdFNdKGUBWVRkHAqA6Pt3TJZa/hJXJLCRKPNbwFz
	 yorpH8JseIG8UfvBiTjNRURhHYWIQgTklQkpY11kA05o6wSuwC2K4NsKqnKESNOGp/
	 KRPEvHLeg3DwKm0s10WEiUYziPjmcCgnxrkb32dQY5D6K/UdVH3YSTK47l1yFy9v0S
	 u9A6D1UGqr0Eg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 71A8680E48;
	Fri, 11 Dec 2026 00:03:31 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id BB5E8426
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 00:03:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id AC2B880E48
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 00:03:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id swgjBF-BumQZ for <buildroot@buildroot.org>;
 Fri, 11 Dec 2026 00:03:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org AC4FC80E1A
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c33"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c33; helo=mail-oo1-xc33.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=TgN+JJ2P
Received: from mail-oo1-xc33.google.com (mail-oo1-xc33.google.com
 [IPv6:2607:f8b0:4864:20::c33])
 by smtp1.osuosl.org (Postfix) with ESMTPS id AC4FC80E1A
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 00:03:28 +0000 (UTC)
Received: by mail-oo1-xc33.google.com with SMTP id
 006d021491bc7-6d290b10a35so192579eaf.2
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 16:03:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796947407; x=1797552207; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=33WSaFGVZ2OxP5FWY5C6VS3pYk/ySPTlnVd4Xga+XQM=;
 b=TgN+JJ2Pg+vY2wCV555E8PsoBg2ODdZxmC79cSHv7ka5cB5XwCcgaf5cVv5ahY41Kc
 mqk6jl1XTG9ZrZ8QmK53czSUEWcCMiz8Zew9Tk3Zl99AMtjhq2vNTgHxUwYJk73Rn3mC
 +h1BKGAqov+Po3+JKTKTnJaj9knAd9DF7Xj7Xv45BIcDsOK2VUVMcH1cPDOwZ6Xj8QI3
 JSv4zAgshdoEXmfTJebuHlBqal/hAWylnqV4D9jFjC3/VTMNn4QBh6NnQaIikqjwyGBh
 s4lzN7rklS2EbvPh6iaLEOWlKjT9eeS4wCq8mQVxCAK1ODi9JDyyOprzUQustyDWtJ2z
 J56Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796947407; x=1797552207;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=33WSaFGVZ2OxP5FWY5C6VS3pYk/ySPTlnVd4Xga+XQM=;
 b=VJyMcXsjOv+MIP1/FoMqaxVbiFfQCCj/6ozJN9zIaLqF3AM0yjCxucstECMLcKY4Ax
 sPGKcTyL5fQxkH9NyV60nEWP5ul6rupQn72x143BD/0ukc4p5ehJSS9WhFkXBlr0VkWi
 +1jbSQfNoMG1k/BSWzsed9JbbHo6aOh/PbCaaGLeRvaVoPNakhifLhoA0zdI/1Lv+GlL
 +0rh/W4dLMG9QjJEazeID/I+o2HZxoeZLWawNgMQGe4AkRmf6Y5JFqyLLlIfD0DAgnwr
 PgUqRBS4zgRWltBokEZRwdeV8MESRjnrXrW4Tp53itrxfrxyX8XkJagVK8lCXyY/4LA6
 7DWg==
X-Gm-Message-State: APuU4Z+fIHRsouYyxiibZgep4vQAxcXc1cr/N7l1kBhVf/WXcNhgm9z9
 z9wMzTO1otnYBXz68G8jpksZLAG3k3gnmE4BlE24SUf6eJ+BaKbE6ajyPD7EFX6XM44=
X-Gm-Gg: AZFdTZeolYA7SPv2fN0QgzXiMLRIXauOA7n53qDAh18ncYE0C+Y9jYVb1DfZ5+EzBI7
 PBPoKJSf6YNrE5Ne4+CN7wSvB/Avfbmju+4cNFgX3NyzXTV1WgNF5JSkwogl0Y1pk+/7G2AtpJG
 ioLPhjrJaqf9Jai+Nb5JQ5p/1+0sBSWntF8g1jhWpGkLHL2xHw85SzqOyNgg23QtTpHOncsiIwa
 dr1ZjXqMOdje3VR7v4SriyNpIm2WmmkCSwCdVGkpBSY4lvNkBt/WI93zdy2Vm1pOqAD7Meu/lcb
 dpqJb8yVTpV+kAgE3w3aLv+dMqToKj+9r/XG4VC7QqlbjnLNISqXddnrevTow6+WL5+hC1M90MO
 2EZP12rcha/f6NAJQ4gQLH61oh2IhbHQYWn/6ogrorFz3SS5XcpfHjFlR+geM/J3xS5RLFlQIbn
 hNKCtPGtaPpjGaRlswNhvT4uY4UwQ3XPgJZG5o89bWMzVth65XFHoABLt+2qjESpS02y9LEk0+A
 xgQL2Qlfnj0+eIEYbnIOYQJkyWMGm42NZ05ODBSjcFTU+7EfvFyuIvEcH32n/+Akp7aNMuvzkYw
 tlAF8xCIipt2fvomHpR4QbYXZP7FWY80kaMslDosLwzC13dftGkP91ZZLeRM8hGm6KapO4Z5BCI
 kzxWFNbS14jANbQ+a1HNdUZqmpHX0xp79isQTg4ebkgWRVEHALbyqJG2jUxxEdn7p+huYY/XGmk
 Xh36zWG9Z6VByPzrbGMj+RT9D1RR2eh//Qx9Lw77trnkjQthD95QBX6vaqG1Ypy0Xw43V48ZnqU
 DaYXVDHB+TogzlM1Dc+fzuC
X-Received: by 2002:a05:6820:619:b0:71b:89ce:bb6b with SMTP id
 006d021491bc7-71c4cf7734fmr548250eaf.63.1796947407335; 
 Thu, 10 Dec 2026 16:03:27 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71c4d5b5d60sm449127eaf.6.2026.12.10.16.03.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 16:03:27 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 17:03:07 -0700
Message-ID: <20261211000326.3590103-1-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-bcrypt: bump to version 5.1.0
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-bcrypt/python-bcrypt.hash | 2 +-
 package/python-bcrypt/python-bcrypt.mk   | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/python-bcrypt/python-bcrypt.hash b/package/python-bcrypt/python-bcrypt.hash
index 5e3ffb8a7f..18873b294d 100644
--- a/package/python-bcrypt/python-bcrypt.hash
+++ b/package/python-bcrypt/python-bcrypt.hash
@@ -1,4 +1,4 @@
 # Locally calculated after vendoring
-sha256  b8a767a0f37ecdacff1df6772aec8bd6d458a77a1a5b9ad6657c6c5d9657a9b0  python-bcrypt-5.0.0-cargo6.tar.gz
+sha256  7d89fefedd6658d24d836fa600e130959225321ccf4c6a39e4a5b5e9db093b76  python-bcrypt-5.1.0-cargo6.tar.gz
 # Locally computed sha256 checksums
 sha256  8173d5c29b4f956d532781d2b86e4e30f83e6b7878dce18c919451d6ba707c90  LICENSE
diff --git a/package/python-bcrypt/python-bcrypt.mk b/package/python-bcrypt/python-bcrypt.mk
index 436312d0ad..d7716d8fd4 100644
--- a/package/python-bcrypt/python-bcrypt.mk
+++ b/package/python-bcrypt/python-bcrypt.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_BCRYPT_VERSION = 5.0.0
+PYTHON_BCRYPT_VERSION = 5.1.0
 PYTHON_BCRYPT_SOURCE_PYPI = bcrypt-$(PYTHON_BCRYPT_VERSION).tar.gz
-PYTHON_BCRYPT_SITE_PYPI = https://files.pythonhosted.org/packages/d4/36/3329e2518d70ad8e2e5817d5a4cac6bba05a47767ec416c7d020a965f408
+PYTHON_BCRYPT_SITE_PYPI = https://files.pythonhosted.org/packages/56/71/ec2b7986aa3de83aa66d64a7e7d151efef639fba5d731b6cb2001d141b3b
 PYTHON_BCRYPT_SITE = $(PYTHON_BCRYPT_SITE_PYPI)/$(PYTHON_BCRYPT_SOURCE_PYPI)?buildroot-path=filename
 PYTHON_BCRYPT_SETUP_TYPE = setuptools-rust
 PYTHON_BCRYPT_LICENSE = Apache-2.0
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
