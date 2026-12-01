Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10C27606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:02:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=K1o7Y457;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CO1zGmtq
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E1A0581086;
	Tue,  1 Dec 2026 02:02:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bRp96h1y6y-C; Tue,  1 Dec 2026 02:02:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A2D92810B1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796090577;
	b=Hc8v5XLlZ+gY+ruHE/iBIusNtV30qKK2ZYS5ZkFI2iG+e/p/fDgIIqnIECdwZD2PcGY+
	 lFvSi5L7BopF99Mk21ivL1/6xSanltyckRXBFkXKOzsrfqXe9XyQSB54b5/Qcr8aF1zND
	 HYzV/a/lHylFPPMUjv0qVYuvJM38TQOjDfgDcVYOoClA0QGnQp1BLOBgTzpiDf29wu/nZ
	 xukOMe8gwXcVDm8anMz+IBWSPyCrVClY1BWPbsd8MKYtcC7Yji5+eCmaN1wHOsD9Ct4r4
	 AM5q9Msujw6l4DUGZl59ZzivcbCQuwjKF8IXKrER2IM+3ug85n+dDL9d/dDa0pRcMYw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796090577;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=iVVWqFLMTqGkBvTALLqga1MRXkMUKKTWDw8Arp59q+s=;
	b=r0drS2U4fXIdPDY0ikyrzg0FPBunNtQHQ30RnnCXap0ed5Do2VUHo2RcEFpEoRGg+BMJ
	 Xxvpabera3AorPsD9hitvtJPMWotbpbmOXGkbKSLmzkM/2MxlqM6fh54FQz2wfO4sfUiZ
	 gdcIN/Zq3yAB8f8UMB5qP7eNBgQi0i47PrB28CZrcVnuKgxEJqcDgWiEA9g0XFrrQRuPu
	 mRO5C9GOfZmYwqeOj5gXBAUlJj5VxyawDDHsP4CKDiAEAbej0NcaLKiUOq3yhU9Idcr+9
	 4BhSAE5CKvW4GZFObng9WzM+tWqMYWjJ6Z8yGs046gaNTBr8lRIdXsPGraSR8pupjIA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796090577;
	bh=iVVWqFLMTqGkBvTALLqga1MRXkMUKKTWDw8Arp59q+s=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=K1o7Y457o2Jw058oaF2PYZSgHSBV20B0NDxizcIcT9MsD9vgfJzmg4B8FijTJ9zpU
	 ajTPCkE3kCKcE48dcHzWBcz55KGn+mfiZyXlSM1LgMBvsh5KsSmlgtfQXZWATcroWB
	 X3X1jFc0rlhtsaNr5LgVgB3jhYs7McuZk9pC1qihTjZFifN/CQGusOdJuLCQcwGkJN
	 s7tT4Br1du7BUd2CNZ2UW7qr8ckFbqN1DdZM2fxh593wzGj9jfCSoox2DjAiXyn/q/
	 jtsaVODAZTfq91Y/wmebKJxjuojeP3FeE+K8cp/HmXWVQEMMQ7cBq4Fh15105GxDeE
	 M6KUoGes+ABww==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A2D92810B1;
	Tue,  1 Dec 2026 02:02:57 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id A1399325
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 85DC960DEF
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id N6SK8wyy68UI for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:02:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0CE0660DC3
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::32"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::32; helo=mail-oa1-x32.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=CO1zGmtq
Received: from mail-oa1-x32.google.com (mail-oa1-x32.google.com
 [IPv6:2001:4860:4864:20::32])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0CE0660DC3
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:46 +0000 (UTC)
Received: by mail-oa1-x32.google.com with SMTP id
 586e51a60fabf-4d02cee5554so1419239fac.3
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:02:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796090566; x=1796695366; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=YTBu4c/vMcKAaJ6ffqn2RW6RjvbRHEJ2oMxqQHEkAG0=;
 b=CO1zGmtqATnB8JtzCaXWCg+kM+GQgDWlU2pNBxLx869T5pRFHwbAz9TGgiHuG/Cqsp
 HlzKvvJb7CmHiuSHNSH/kcmA+96ivfPIuD+QKBDdqd9Pfis2JSqYMHLbS4/G/Lo8zAzH
 pUlzOa3Igs+YyXeJhFf5hrqQpofdlNuE36bTEH4V5DyHvXvuqQsBd8UzS499QkKF95AQ
 HSZFT7DozhxZSWmTBphEvEjNL825wA/CYfxKfVN+RlXHkyu6PzRpDq041Boypn/v/B8a
 5+xtolEHgWe9dxPJQVEamf1YtiD3TmklEaLwarkLL1wyeUc2CgBShTZsHSS77tFqrZ4C
 3M4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090566; x=1796695366;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YTBu4c/vMcKAaJ6ffqn2RW6RjvbRHEJ2oMxqQHEkAG0=;
 b=RL/+rW5g3EtZ/btoleUGlXCqFYB3boKFNoC66/STjStrrV9nsPp11ycWSbjHqcCtSh
 b/XQ8Ai/4qp4UVuF4d7Ybt5QC2kMfCcySdfeh4+70GGqq/moZXlP24PUPB1kD/XQO7QX
 nszDkJWwGn6XqiAB44VWvQBRxrk/mQK5Ciw/dm7YrellYjAkhOEKlxMCsXGrUZ+ytNi9
 0e4foZuogU46YveNfTOxaEK9G3ebkpKC/gktTbbZ4YvVzlTc7lkb31ny5x4YsFgUKnNG
 B1NJC8+65sP1wuI3DqmEq/tbBuJDptfC/RgkCYLgeg/uFyJqCrUu4SwX3DpJjD1BeqVY
 XMaw==
X-Gm-Message-State: APuU4Z9VWBlN8z95rdu7A/bnzBdAH5iExzZRPNBsR3cOt4I/ztwGNlqK
 n8qgGxVqNj8F7ga6TmOD/1cuUU1pzvaqN4DNGRC4r+I8swCTTABbnUFbW0Ddl1nqPH4=
X-Gm-Gg: AZFdTZdsz5Uqcpp5RXxDazW04sM4STSiC1ejVRKspJ5s1ZwzKtakHBZLH6JixYcDpqr
 xlv/uA2u1eIV639ofBZBNiTImnSwy7vIkQX7NBK3BjtcdRoueN8fk6SYxDPEzzEc1Y6G4Y06C7S
 TGMDoxidLGB2++UgflYI0LhLueUNihPQ/E+3F5HzOtO+8N/0Uagvtpq64Kqcx2jtdDRwbKeQYk+
 bClQ3dBNgU5hJhi+/BaTOuexd6nBSf2+x68ziIim53uxFDrsJROSfBGy434xg2iu9IKSUHeF49T
 rGnIXxwchD84D58vA/SPT402j11iZPMKG9Q54BoeM4ZiKOj6VhncroseQexkCg94WgSevHeCWaA
 t/uVDPYi3lvlMiD1k3zNcfLxSRysDirKXmvBVPA99yNbPQqFUE2P6OWCp7G3hfa95GQdprEJs3A
 m/RQ0IInsV7aSGlWPm9yxNLN4ggnVGy3E/ljPPk7OiqkQVumRDggdDU7/8iIDJnCiofIPH+g6wk
 NT1CJ5aJlqo1gX9nL8NuLJOEQNKii5oOVGFea4qu/1GDeMo2LrsSYXKIe8gV9/duc2LjUR9hcpb
 KLTmdtuZrKhs0F/RPd05rswqg90WICFed0ePiHP4Impq83HaIHCKGTOH2Ugvn1piK+EZz9SJ1/Q
 DX+A5rLydQzFeyWLhh1Nj5X7QFzGExfIhmxt0+PMTzM3Hwm89VbyKnusi0H/y7mOiHdjIgDPRCK
 dIq3Z1zS9NgBJmnZ3qcU3WJN0FcTUsSvKLoax9gaHWG6fkpNeLtwd//hythd6Gu9XbJznREOcPk
 eFo
X-Received: by 2002:a05:6871:5226:b0:48f:e0f6:c46a with SMTP id
 586e51a60fabf-4bc85403decmr35061217fac.56.1796090565584; 
 Mon, 30 Nov 2026 18:02:45 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5ebdc0bbsm29226316fac.6.2026.11.30.18.02.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:02:45 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 19:00:19 -0700
Message-ID: <20261201020116.1873731-54-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-types-setuptools: bump to
 version 84.2.0.20261122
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,TVD_SPACE_RATIO,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-types-setuptools/python-types-setuptools.hash | 4 ++--
 package/python-types-setuptools/python-types-setuptools.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-types-setuptools/python-types-setuptools.hash b/package/python-types-setuptools/python-types-setuptools.hash
index 89f78b7554..24070036cb 100644
--- a/package/python-types-setuptools/python-types-setuptools.hash
+++ b/package/python-types-setuptools/python-types-setuptools.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/types-setuptools/json
-md5  ed3288615fb39d436b51f511ec87c64f  types_setuptools-84.2.0.20261104.tar.gz
-sha256  1ec758bbeddf88d52f963fe663beabc2117b6aae73cf3d2902d7dd0df81bd76e  types_setuptools-84.2.0.20261104.tar.gz
+md5  2dc5dfcb57e2c9581d779c5c84eb681f  types_setuptools-84.2.0.20261122.tar.gz
+sha256  5c513edc18ac4e5feb11204c379e15c26b849127f569e8d5284e380986cbdcc8  types_setuptools-84.2.0.20261122.tar.gz
 # Locally computed sha256 checksums
 sha256  295f8538c94ae5c3043301cf7cff1c852dab6a786a8ddee471e061b40d5ecabe  LICENSE
diff --git a/package/python-types-setuptools/python-types-setuptools.mk b/package/python-types-setuptools/python-types-setuptools.mk
index d342d927b0..1fa47e1afb 100644
--- a/package/python-types-setuptools/python-types-setuptools.mk
+++ b/package/python-types-setuptools/python-types-setuptools.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_TYPES_SETUPTOOLS_VERSION = 84.2.0.20261104
+PYTHON_TYPES_SETUPTOOLS_VERSION = 84.2.0.20261122
 PYTHON_TYPES_SETUPTOOLS_SOURCE = types_setuptools-$(PYTHON_TYPES_SETUPTOOLS_VERSION).tar.gz
-PYTHON_TYPES_SETUPTOOLS_SITE = https://files.pythonhosted.org/packages/d9/08/fe21d9b3e02c6a612ef01ee0212ef82619aec8d2373d74d69c4144ac2934
+PYTHON_TYPES_SETUPTOOLS_SITE = https://files.pythonhosted.org/packages/ae/54/f543f2aba50a2220c642f5e0d900c7ce5231e31a2dca18f855c4bf6278ca
 PYTHON_TYPES_SETUPTOOLS_SETUP_TYPE = setuptools
 PYTHON_TYPES_SETUPTOOLS_LICENSE = Apache-2.0
 PYTHON_TYPES_SETUPTOOLS_LICENSE_FILES = LICENSE
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
