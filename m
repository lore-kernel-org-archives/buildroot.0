Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D307606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:02:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=kV2WGZeJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TR8Pevrg
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4875F810AF;
	Tue,  1 Dec 2026 02:02:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VfmjzXhd5_LM; Tue,  1 Dec 2026 02:02:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 65FDA80FAA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796090569;
	b=rrUii5CoPbZ+zYjp6sZagn0nr4T3q8aJHYU5Ko5AalKW2gIKZgF0ddt/z1jdJsPaDk1X
	 N63M9ueSbMWDFUHkC3ubUsI9Ec9oHkE44OQq7PV7L3mdYkS07GPQ/Lcp00Qj3wTPJAv4A
	 mPr975pPHj6n5FQPWFoWe4WqVf8O0KfYoRyZo++X7mj44HQCBno/ZJ+Ho95QIqA/cOC4C
	 SqY0jKLFkEEwjr24WEnsb26qxBNb2DdlviXz0wPGjlmWRhz4yObLPtBoFkCPnB2mAe6DJ
	 ATfRluAJ1f8V4NVevPuxwxOqk315tTHB1SYsFSAiuE8vp12pQiC/CPu2XGtAJLJKJQQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796090569;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=yMtc/k9Vf+8mZvoeuXMl+MF6xKM6Y+3OHaN0FTzSwAI=;
	b=tB2gBXU64e1ayqYeHumvsWybGYq7QuOgphKDRfbqWXScZfQ8qSDj3j+b/mOJTzU0WILD
	 t+2ajYKDsiPyh2kAqPu8NU2IXjfoHe5qSZWLuQHc+EbObvn+sP8qUECjaGcy1rJmqppXN
	 /1LRmomN5zuwwBISkarVlRN8pZQPFv5kznJ1HAqptLrABqlgwbWdlTbzmrOUh4C1xSF3v
	 Yv4FsbVvRi7ShP/sVyeePtZ8RxR9doh2WsVO6ATh5O5i6xOZIZU4MgjAQplmcj5+mwHKT
	 vuyZRzWyY38aHkwujeYAvyGk6Ayv4CMJ/qy91Cx5r3zv9besb7w6srr9mYCV4hj82Bw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796090569;
	bh=yMtc/k9Vf+8mZvoeuXMl+MF6xKM6Y+3OHaN0FTzSwAI=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=kV2WGZeJnIBF8J2/YZk0JQWZGu6KQR5/tgVu1DXQC0BQkR4u6ja2RDI4NM61wCJLd
	 TlQCm7UgIq2tDIkAoKQeOb8J9/aLfeQDWA3i6bA1zdlyUmnUCavx1Cel28G14peeYE
	 54+sLCrHdHv8CGVPzH9+IKn68KhVIqCENZwvqpZmYyfzexX6BEtNMTe2nHDj28UWvl
	 qZsFefstXl9B4A2IYwQ4UAbuDwjJllTd9q6Xxc56xv7lu0dcWJepNjRTQwxJZP+fCC
	 xTFUPv8z2B08eKDNYM0QVnizdlUAg7JtTY3i9wsdj6c9N+LMFC8SNgfpVSB6wlCrAc
	 tyFXwxB4h70WA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 65FDA80FAA;
	Tue,  1 Dec 2026 02:02:49 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6F32DD1
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 532834074F
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5echj2tB5xqa for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:02:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7A1724074C
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::31"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::31; helo=mail-oa1-x31.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=TR8Pevrg
Received: from mail-oa1-x31.google.com (mail-oa1-x31.google.com
 [IPv6:2001:4860:4864:20::31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7A1724074C
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:40 +0000 (UTC)
Received: by mail-oa1-x31.google.com with SMTP id
 586e51a60fabf-483c607ccb4so5685043fac.0
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:02:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796090559; x=1796695359; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=76bAYhMjihvOjqbLm5dU/e+QY9WzqUp6V0qJbRD7X0A=;
 b=TR8PevrghCf/JwSNFL2T4Whzk9Ncj1EUO2u8rnYP5eKNv40ENGMKQ8TEk8c4agDqan
 Wx0xlKLrljfJb/BHTJu7UBO9RdwFesKP9oCu7v/5+WpMd0UHrZXX24Cawndn+6calWIf
 gVK8k+B5qU1nJ26txEdW15QmkCm35XyS3jwoo8EMiC+wuUbCVJIOZV/+J9V4JWB5JhFC
 UPDUBRhPcrQDsm8OvtehjXwt7seatjmFJWumCS5FeXXD0BpCjSkxQeJmbATS43PcYpyK
 Axo7ZSYJ6pWzCOzkFeWfftthyU9Rl+pymm1wZghCU6x9mzhl/qlE4PdabC0Mo812djbk
 /xTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090559; x=1796695359;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=76bAYhMjihvOjqbLm5dU/e+QY9WzqUp6V0qJbRD7X0A=;
 b=FnEWWtMdCPtvja0M8kXYNFBFvX9JP0iP690lPto2EG3sVKY3L8EtYAqZjptOtZLI8i
 hnZdJn2MWVjy4xAzMkTWnEpRQMx0sycYQ+fp+M1BHEbfYL7GAFYKoasXNos877EdkWEx
 c1U3o5x6kr6kaLaa8aD28k/mb7Q3YLogrGZkBWj22JhbF9cWnYcMbNlJ7WWEV97QnENw
 Gh8FH5ajlnTtSk80w8zxEDwq3PVpeitNO8uAM4IN4hIwlUmf5wNnnJ0iEyBUAASviBH7
 +W5yV0EvFYEepfSNAFS0mi7FGCLQn2HS7SwCYMRv//17FtAlGqoG6ihAPMKfb4zn0XV1
 dSHg==
X-Gm-Message-State: APuU4Z94H2vY+dFI+NBZnB9l0ejz5+hk0kBOQ6JUKYaNW5EOFgwRErxd
 KeUNtIgPUCOPzN6sF1CRixbNFVOrQ2NhXEs9baQBxzQaxYWBPmJ8bNeC9wGTHb7vS/U=
X-Gm-Gg: AZFdTZdSioPv3Q1wZRHxC22M1obkvaFp9mPmaCXFyhbcRkG7Fo5JlF9Tj14oaDWLKhc
 dy+QEl2BCUjpM2s2lj9IvioglyoZn3q5Gdsa7cHlh32lT6RxTuWaN7CEYgXGyfYboPPH1vkCia9
 YefNy+txJGDsOAt0q9uWJNaKKTOFmSFST6m/rFUoKO7kb8MiX2pqwzT11qJ7IdAYHzfg/37hwis
 NGIEP7wRqGJ5mWQ6E0/5xE18I4jJUyIb9sk0L+UhAbanMIa2X8ReeCrtttGmmtDwYHsbsy12AH6
 dlpmNpXG95TATXRnP+dJDbTUMakF1g4kj0VPAYbY1dB8CEPqKQdzfodLSI1I1kU0t/m570skb+H
 8MAe52yvtZXO65MS4yF4CsOkv5iw1ab9LT4ycYioDWKhm9qzSKgCoZuTvVNm2KM1WdocY/WBNcm
 4Z95qTTk7Mk2pPEbx8ZQx5EThuueFoz2na0fSJhjDF0BeOZmOeeqn8rSFKsgmtCmTL6P5Ni2rh+
 CvxO9oEPk3mtIz054Df3MY0JpHv9bszKYxIbikB3hJqX+lTCv5bgs2oiB6x+gIfZuUuUMrhuPO3
 tF0N1nyInNyjOaALnQuzXczp7RdKT2u2wMfgEjstnvVm/7X8rbQxRl3Y+iuLs8loHot29OA28Kw
 BcyT6We/V7ah0De6hLR1v5SR0Nmm7+a/x7TJjC4L2uS6gAnFwYAtcJV7J0dLfX7X0jYA4frDwLr
 hduRquYJOLExV4NGJdxQ/XVN7GKbi51MBEQIa9wcJHLxO49clt7iF0eDzMHtSxQu1Zugazvk8OH
 Opd
X-Received: by 2002:a05:6870:4796:b0:48f:e137:d92f with SMTP id
 586e51a60fabf-4bc872d60b7mr31890424fac.58.1796090559138; 
 Mon, 30 Nov 2026 18:02:39 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5ebdc0bbsm29226316fac.6.2026.11.30.18.02.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:02:38 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 19:00:15 -0700
Message-ID: <20261201020116.1873731-50-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-sqlalchemy: bump to version 2.1.9
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: =?UTF-8?q?Fl=C3=A1vio=20Tapaj=C3=B3s?= <flavio.tapajos@newtesc.com.br>,
 James Hilliard <james.hilliard1@gmail.com>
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
 package/python-sqlalchemy/python-sqlalchemy.hash | 4 ++--
 package/python-sqlalchemy/python-sqlalchemy.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-sqlalchemy/python-sqlalchemy.hash b/package/python-sqlalchemy/python-sqlalchemy.hash
index f130886a24..0519ee7f74 100644
--- a/package/python-sqlalchemy/python-sqlalchemy.hash
+++ b/package/python-sqlalchemy/python-sqlalchemy.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/sqlalchemy/json
-md5  72556b6c195d1b5f796874a132f4f708  sqlalchemy-2.1.8.tar.gz
-sha256  8bc4081dd7c17c073f2384ad0f5ee968e63b43507b2e024a3523c000a06d70da  sqlalchemy-2.1.8.tar.gz
+md5  0118714263e183cb2e6ac09e95614881  sqlalchemy-2.1.9.tar.gz
+sha256  d700a8b2edfb26282a470333d6bc4a454c4acda4d201a3bea7b72fa76c217d28  sqlalchemy-2.1.9.tar.gz
 # Locally computed sha256 checksums
 sha256  e862bb5b904fb5513c3e14288d7a25a12eb0ecc7847a0a965d310e9a955e7cb9  LICENSE
diff --git a/package/python-sqlalchemy/python-sqlalchemy.mk b/package/python-sqlalchemy/python-sqlalchemy.mk
index 01037b2921..6903c93b8e 100644
--- a/package/python-sqlalchemy/python-sqlalchemy.mk
+++ b/package/python-sqlalchemy/python-sqlalchemy.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_SQLALCHEMY_VERSION = 2.1.8
+PYTHON_SQLALCHEMY_VERSION = 2.1.9
 PYTHON_SQLALCHEMY_SOURCE = sqlalchemy-$(PYTHON_SQLALCHEMY_VERSION).tar.gz
-PYTHON_SQLALCHEMY_SITE = https://files.pythonhosted.org/packages/9c/e7/2855174facf54a83b4fa3eddcece3631c6bdae43605dacd69cc3b6794319
+PYTHON_SQLALCHEMY_SITE = https://files.pythonhosted.org/packages/3f/69/b87a540f6888ebc1f63a6e6138e8dc0827331a9be7c5eb15e3bd40a76281
 PYTHON_SQLALCHEMY_SETUP_TYPE = setuptools
 PYTHON_SQLALCHEMY_LICENSE = MIT
 PYTHON_SQLALCHEMY_LICENSE_FILES = LICENSE
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
