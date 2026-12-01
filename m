Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A46A9606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:01:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=hrp9ODRX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yU0gXNyQ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8151780FA4;
	Tue,  1 Dec 2026 02:01:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F77vqXYNqTIV; Tue,  1 Dec 2026 02:01:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B0A8E80FA8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796090515;
	b=C2MOdU+vl+Z6SkL+GEI31Rl8D7flGWD5KTa153II3RWC4KGSt3pRRBX749lmnlFYZ97Z
	 DrUuUJ63xRBv32yrJLTC7YleuBnCyy+VCUNLTE3ayVizgTtFyNKtYbaTEzlojYUn4L553
	 eOELgLsNneINjMzL9Gvoo+hJf+hqqZ+QVCxux5AsIb3EWgcScgxlPJXsULRClASc8Ztae
	 qeIf980K/I/C/12JunCaV/bOqLwu8jRPzNI7ugDU6WzgDbLOEcYmWkU3v3G2DNfoQj8t+
	 BynmJNGRjyxwmcRHm/pYt13u/IZUi8SdSi8iv1HFrbMa97jEh5adexb6Z7L+SxY38DA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796090515;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=AJt379t2wGLMShAnY/fHaMVkkl3qAZxsLAzZt28pueI=;
	b=qf1hVAV/qCKLJTxz6eKANtbo3TGdRarJRiyxIQqKH30R8glPCfVJ16yaLHkqrQcPidBA
	 18ZSzaRebSkw/xrkRvEuR0VfPdM3WsR678chYxvB+GoSL4ily9jdQJXla+HmwPwzeTT/H
	 AA5s7E+KKw6d/EZCSjzKKaH0pwMxFXKSfKtmC7yPcIDToBCfRWWpYJLpOW9dtFIBPAqNF
	 h0+OZCfZpVNzu/u2jRmMzELEm+IdMxaCIXMw4GaLliQqVxS1kbjaMg9xGb8vf7AEy6IsJ
	 A/KRvKKguSZi4Ov+fdqMMPYPhzu7hYHpwMUFJQPwJ1Op094/QkVW750yKTYEh2FHgJg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yU0gXNyQ;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796090515;
	bh=AJt379t2wGLMShAnY/fHaMVkkl3qAZxsLAzZt28pueI=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=hrp9ODRXi9AiFf6vZEWfekIxNvov/OHPsX1t1NpNP4l6dEugUlMT5utVv3qd4lcXy
	 I9nyWqM7tHiX7hfRz9zsaWRih5XNnVb5L0QNePeIz+l7RqQpXZcyL4ne6dNxW5IUWC
	 gmdLt3iQ9AJ7Exk5SClXhxaBVOW2DfgXbKWtwz3awjzmI1AGjiCAwAoVzEn0Tz/+4y
	 enfEtDjzljQXPvRu4HqfxZGvthaBv2rup8DIk/uZvIrU5HgbFMnYlwOL2uWHYjhovq
	 k7BmP1nWo2KajwG9c4czmj7zPT4WIcWU+jFC00Lsd/pquwFvFAyxEZH67Z80hkwAJF
	 roZtnxQ+aw9AA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B0A8E80FA8;
	Tue,  1 Dec 2026 02:01:55 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 79EE3D1
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 52BF98100B
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bTNYvDvLOatl for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:01:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5837A80FF8
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::22f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::22f; helo=mail-oi1-x22f.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=yU0gXNyQ
Received: from mail-oi1-x22f.google.com (mail-oi1-x22f.google.com
 [IPv6:2607:f8b0:4864:20::22f])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5837A80FF8
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:50 +0000 (UTC)
Received: by mail-oi1-x22f.google.com with SMTP id
 5614622812f47-53c156ba662so6441799b6e.1
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:01:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796090510; x=1796695310; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=R8O9pjiyKL7otWNrzEIpFDlyWm/EPCgDNZHFFmAfoyE=;
 b=yU0gXNyQP+SjwZWDCKCQx0YA6QeSVBlXISRR+88tWepdWAnerbd+b+ga0CfoS99uxU
 53qXFuhx4stXU7gVIYVDNoKHNysAGsLSmvGdggVazd5ftbd0QxGgSXwBLcK1TelBv6f3
 Fkf+pCBT/JQROLAaWCN4tzhTRKnSmiSLcvvxF44UwrwsemfX2kECNvvT6qOaL4V4LP0x
 yyo+WiQslpOdwGrfaF4cSDUrB6Xl3d3Foo/fz2Yo9dV+eCfB4+FrLqXRsXGGrEXF0RnX
 1yOnf5uio0QhzPpdHj+n14O8uk+J3fhxfKAV/VkfNKMFZiBi/YvvrTceWlRdBY+Xo2P0
 hpFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090510; x=1796695310;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=R8O9pjiyKL7otWNrzEIpFDlyWm/EPCgDNZHFFmAfoyE=;
 b=DeJGowmH28y5xBDTYGcNR3njBIyQReN1XMZqeCwmLx+1itHQhMl0jpTUB7aiVns1Tv
 CfIN4rCZjugpgQQhM8OKD1VNXfRjes6EF/CiwkpFOUOv0YGhHRALS8gLB3KWRHIyYHEP
 +Yk2QgCfdt9FIyHCEAmwigK96Xz2m69HPJhT6//bjubaFUhA+/mBWVW8IwfmXu5B04mx
 nrZGofOMxL5i06KUuhCTo8rGcMMiYM2p3+18UDbE3GG5/CmKd2DMT/XhSyqxYeha/8mI
 s15modf0oaLIRrk5eGj2+wy8qJeb9vvKt0RLkVYZ43M98yGSUgyGDqUnMMvNDbZskEZ5
 Wdrg==
X-Gm-Message-State: APuU4Z/oF2yC9q0hrR879+keQUFQwOmEU1wxma24Wf0j4vKL9EYwS8ww
 BTZblPbQyRzqWR7DKJ6sXmVuEg2KhytOswuy++GTlQmhjHOR9GBFrPKdOobusAzh
X-Gm-Gg: AZFdTZd2Mt0yo2Dg3HPXXszyJlD4esDB8RNLFywXNIbcPlqJObOzeblp0kzCyU2ow5f
 8y5m4M9ENxzA0Y5Pa5l+Kev4UT1L1IajS0VNRHKaGKmv7RH4ce492K39AVBV/+p725k2L6dU1Or
 QFaJrgDfAyFPr0LjNV7U3kpKhgFqUOk90c+R6OnUVxUixDpZovB98m1qUoNZQvTLaYqVC2j2lyb
 F5ByEaeO+X36aMsR0Zhuu+O2pCjhPmZHhRR1tnZdahJFrH1DgOqMoGvqlqCg0f8eXbn3zFM3AbN
 t5q3qCWRS6xNKkBttFv0TwEo1b1lg63ti9FFctHSn++QPT1bAlsAmPZLo7Y0g94Jmpl3Y3da6HX
 IhPK8wGo9b22xmQmIhlmvc53EWeJV/OcKiXLRtxasMlGp0QiD+sp9YIMYLi44LUP7mNh9Z1rZ12
 jvqlYxfL/CQV9KaeF26P4fqAsJW8LoCktap9OyWbMqm9rP8PrWjJWKs6aOpVaD6QEFy+deN07DE
 DRSz2FxHm37UIZPUi0zEbblGolRhWbMKRqzAVpq8YwJJuLzUSjvnrRs44NVWLRscq87zp+TrAvc
 UrmwUUuRp7it0uvK01G+kkdzB00fuueF3bcg6u5+ctDOkQM1zcQI/FBgEAiqe7zT4E5ot+/neni
 NZG50u9BdEzA6oU3rxQ5prfhoPrsmTB6XNXPf51Mxv8K/P1AHKH7sZ+LbG/9eZj7rEnThiMRJkD
 mRV9KNHcZ4QOVN233sLpwAsk0UoM87rk0msWW3eZiaMIAM/pJJBr1tVAMmBkp6m2wbJXAK5qlmC
 ngB
X-Received: by 2002:a05:6808:4fe1:b0:4fb:bfc2:1a64 with SMTP id
 5614622812f47-57a0b44cd17mr40648992b6e.31.1796090509663; 
 Mon, 30 Nov 2026 18:01:49 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5ebdc0bbsm29226316fac.6.2026.11.30.18.01.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:01:49 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 18:59:45 -0700
Message-ID: <20261201020116.1873731-20-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-google-auth: bump to version
 2.63.1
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
 package/python-google-auth/python-google-auth.hash | 4 ++--
 package/python-google-auth/python-google-auth.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-google-auth/python-google-auth.hash b/package/python-google-auth/python-google-auth.hash
index 77e651c676..c67a26192b 100644
--- a/package/python-google-auth/python-google-auth.hash
+++ b/package/python-google-auth/python-google-auth.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/google-auth/json
-md5  a0c81651e7aacabb9df4637c2b4a1cc4  google_auth-2.62.1.tar.gz
-sha256  3c8e1ce2553784ae17fd220e6f88df3281d86ab98019278f436d06dffab17a9e  google_auth-2.62.1.tar.gz
+md5  54204276449cc19c66c02c6ccc1f9c87  google_auth-2.63.1.tar.gz
+sha256  f69f387dba9abe536fec87483a749485f2ef0c81bfa79f609d9873e57054a1a5  google_auth-2.63.1.tar.gz
 # Locally computed sha256 checksums
 sha256  c71d239df91726fc519c6eb72d318ec65820627232b2f796219e87dcf35d0ab4  LICENSE
diff --git a/package/python-google-auth/python-google-auth.mk b/package/python-google-auth/python-google-auth.mk
index c038af6f35..4a7aa7eb1c 100644
--- a/package/python-google-auth/python-google-auth.mk
+++ b/package/python-google-auth/python-google-auth.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_GOOGLE_AUTH_VERSION = 2.62.1
+PYTHON_GOOGLE_AUTH_VERSION = 2.63.1
 PYTHON_GOOGLE_AUTH_SOURCE = google_auth-$(PYTHON_GOOGLE_AUTH_VERSION).tar.gz
-PYTHON_GOOGLE_AUTH_SITE = https://files.pythonhosted.org/packages/c4/38/d79ab09dcfc1e1638d887c8f65657619d3ebc454165c558ef79355971ce3
+PYTHON_GOOGLE_AUTH_SITE = https://files.pythonhosted.org/packages/35/0e/e8125c650f126f8703feabca892277f258af7c761fd93f7d51a404e56d75
 PYTHON_GOOGLE_AUTH_SETUP_TYPE = setuptools
 PYTHON_GOOGLE_AUTH_LICENSE = Apache-2.0
 PYTHON_GOOGLE_AUTH_LICENSE_FILES = LICENSE
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
