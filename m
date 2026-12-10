Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 380F9606A32F
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 22:39:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=TDfP9N7S;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CNLWat4G
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 123AA81FBE;
	Thu, 10 Dec 2026 22:39:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EETaoytAeMyK; Thu, 10 Dec 2026 22:39:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 404AE820CF
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796942398;
	b=B53AhmG8/vr7+GHyxMLCP9e7eBW5f8wDMBYx5p3ZXDY/iMH7FHH+UpkchSiek03tict1
	 htMVP3ToP/H42qYG0V43blaRdoqkJOHdrWf1RBCyIR45nzOxrAAOfwm5oYcNt44wNGSuo
	 P7GKvyUIJGw/g4Ft5YF+kIw9J0M+80ffNG+i+uG/b3tdv2iD3zQj/odxVYv6hUH+dbTlx
	 O+BLi23rw7RUVzHJJkmlIp1sc/ozlXfA8XuMHdRODOn83a/Svniy1zyyKggkOPY6Aofyq
	 MbJOYV7AqXJRkUxIYw+nqlZTqRxfJBa+E5eFh0WzTqerCq00JpiQBY/Mina5IPKiSyg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796942398;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=z4e1POkhlj97UUt/j+LeI2GGI5NeJfFaokd+OYE0c9k=;
	b=hKaY2BhgucCNxCgxcLHtomD/bwrCTEmkT00TBo3jrHuMOVlrcwNIl3Nb9DzoiKB7EyaA
	 PBYnv/ZG1LRZc8Gve9VHzAFb3Shzh4wxe8A/fnEIssdXWbosU06omjQcerTXZPCoqgV0R
	 U8jX2HGh0ihxU8AMkidw3WmTpUAQtV505X0FkhOxtr0227GiL0sZgdzpL5LOfb6zVP19m
	 NKH3sBAjbc0mDcHq8ZG8FGAz2D0JB3QBMwkttVRplsiH6aY09pmAxfEBzD+AH+Cc9PpOB
	 1+NFishiGcrlItBdJNkpyYeRxv6VBSOnjb04pvEMSgD1g5Dxz3IcX87WKsuafrNHdqg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796942398;
	bh=z4e1POkhlj97UUt/j+LeI2GGI5NeJfFaokd+OYE0c9k=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=TDfP9N7S2JcvMMclXFE1CZJeahFniC7ovbdhlifIK5a6dc596FEK1ojyXN3BuD6We
	 VvxYgeOQ1YEo6zZ1pUZPPZAQ8Pu3I7f1O3UwL01QlG0BCpz1DDSaqZSHRzC0Oyw6KC
	 cR6eR8HBqk/534MNyV2Zu3vRf4syAsUNK3XEWlm9nPJnzFmW0aXVhTWqLhEJaAApUV
	 lVxa8dGblgmd1QJAUDly+F7KD5ZIikku4uxgngUuCa2wS5tx8XhvWCLDbISxsjGHV6
	 RStc90CNOqx7nIqZpzFm+NPIuCdz3/kUbo1yUM6m5UGdcvFE05whRImrNGjGaHiU3j
	 uBe5i9wGei+7A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 404AE820CF;
	Thu, 10 Dec 2026 22:39:58 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 8AC4B364
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7C95A40662
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HyAMtxuRXTPF for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 22:39:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 9A4BE40149
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c36"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c36; helo=mail-oo1-xc36.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=CNLWat4G
Received: from mail-oo1-xc36.google.com (mail-oo1-xc36.google.com
 [IPv6:2607:f8b0:4864:20::c36])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9A4BE40149
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:43 +0000 (UTC)
Received: by mail-oo1-xc36.google.com with SMTP id
 006d021491bc7-71ac798b8bbso210870eaf.1
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:39:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796942382; x=1797547182; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Do4CXcEUK9HJo1FmqLSmCyXThdIiahCx7or8RXeB0NA=;
 b=CNLWat4G4EA33hZGYdQlHbP/3KOi0sMVZIzEDOucQj6iQrIUqvhWHPsmklpmSLPVbH
 b6EOJptDRO8N20ypznpJDHfsxLYabjBmWiql6wSeWExyYcOc1ceAUEcOInJs6G9OPYwp
 rIOl76+cqfvBfxxSG99mE6e5nr1tflQ78RX3uUV9OhfebIY6ekiGjhtD5yUIwdIIEAwq
 RrK0VYAHpK0zzaSprcbmE4U6+e8OW3lI8eawPpYafUigTN8qkRF2QLKWEln7y9lBpOa1
 AEnL0w/A9qflaSpl1c47Cq6abmhaJaWzNax695XdGx+7L+Ib4PHTS9DH3EnMkOuAxmCh
 lMWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796942382; x=1797547182;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Do4CXcEUK9HJo1FmqLSmCyXThdIiahCx7or8RXeB0NA=;
 b=Cx8bdA7yqEP6CrHI863SVqC4oEDnpyBV3PN6IGdtAWyL20B8JMbZEaviIAJpI8ybPC
 DyZR+1Q5S/tQfGmG74YFDH54H3PlHQHkUCOuhKe1dasC0IlpiTN0pFSGIYjYN2mFG7iI
 zqCwq9P+UbPxDZ/mptW87xe5C2xdMMzWo9SEH6+wz3lN4eWVbxXLBTr2Y8IRIQCyx3IA
 qPWHtD/yIZxkh97yB/ApFcuXRqxGTXvT+/egLYqYnammHSx7Po0oGcyOw2IB+58r8uWt
 RKjzawv/QpWyhAjGtFsooWxwK7wb4hsLAxXMrS8HvGH5QRRwYVYbIs9qVmCKYTOYnuih
 +1pA==
X-Gm-Message-State: APuU4Z+CL55XR2N9lScvF8b2oHugJuX0hzZilJ7Vz6Jd9PW5lZDkRwUL
 NrB0sq9ERCNZkF9nvPZQU3fDlR00ai3BZSZ4DjQjgtsmm90SBEqjc+BV2/Znw7ucK0Q=
X-Gm-Gg: AZFdTZfWM5SMBZ+SF+AGvonEJs454dSuXXFNw4FghfcoyAyGYwaAVI2trNnW21QQMhk
 FSysFYmknq+QQt1O3aZ+VqGFRD1sOj2LQv5LSTtAckOz2/EQVNKrotBWcNBBUSj8vfrHiVd530I
 V+1MVmij/wpIT3zu+tnUlR8tOYXdofnr/6t1r1MmfUvrcUHyPJ1K9mPs3RXG1DXbUAW7hKMQrEI
 aqqxKNbfxVF0DR/vhSnEtCaNT24dD0wdvNSA+mqyNRUm83Y+E4FW6T2UyWGQ7uSygVpMNvt92xr
 zBzNh+v/wc0SIV+VIPqJVtmL1e0ohsvzeYzmUhsQWH2DgeyQ2DYatVCzfdjK+7NYjbMbZFH/Lg/
 xUa6xnrLGsr5jSLc3aWLAr4/IUf4ofDv9fL1L6TWN3IEminDI51jQMEaQBNkBrfwGcD0TGSiX2B
 nsUOc+yRsLrFFTftQwvxEDkb6iqnnPS0qzsjWLJ/V5bt+Hn7sN1KwYokPW7CJc7fd/2nC2JQJbS
 wBlKjckOXgrXZptOyIF5W92aWi6Jgn04+iDQtTikbaTdNeXxSmwRuVS2GXJyANd18bRqI61JKES
 i4I2tUdUYXZRarwzNnaMoFGXFxO65EyeHsIskr8Egm6mEhh7z4S5JiS4cWy71XjpKRxKv9art1V
 yThSTQrAVGrKmlO0Uoo9XMCzkCusoCQkirAguUZeFROtT93H6pAvh/+O04r0qWPBfNYOskKlry4
 N1OKSfc743QuH9t3OQHIH2K+Ftb5SBy6QYQnRK05UZt269niY1/LhvfYdw/oZMt3BxV4S/ezFM4
 XjxBgpKJR+tHhuf9ShG7hVH
X-Received: by 2002:a05:6820:812:b0:715:24e6:9528 with SMTP id
 006d021491bc7-71c4cfe0e2emr436930eaf.89.1796942382458; 
 Thu, 10 Dec 2026 14:39:42 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8645db296basm216157a34.13.2026.12.10.14.39.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 14:39:42 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 15:37:54 -0700
Message-ID: <20261210223840.3536640-40-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-types-setuptools: bump to
 version 84.2.0.20261204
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
	TVD_SPACE_RATIO,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-types-setuptools/python-types-setuptools.hash | 4 ++--
 package/python-types-setuptools/python-types-setuptools.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-types-setuptools/python-types-setuptools.hash b/package/python-types-setuptools/python-types-setuptools.hash
index 24070036cb..f292c26efe 100644
--- a/package/python-types-setuptools/python-types-setuptools.hash
+++ b/package/python-types-setuptools/python-types-setuptools.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/types-setuptools/json
-md5  2dc5dfcb57e2c9581d779c5c84eb681f  types_setuptools-84.2.0.20261122.tar.gz
-sha256  5c513edc18ac4e5feb11204c379e15c26b849127f569e8d5284e380986cbdcc8  types_setuptools-84.2.0.20261122.tar.gz
+md5  d7560495dc7f2e6129d1d044abca1cd0  types_setuptools-84.2.0.20261204.tar.gz
+sha256  3965c19fe0184d73df7f3b1852e284491233b9b091ee036f0c26b80544c51762  types_setuptools-84.2.0.20261204.tar.gz
 # Locally computed sha256 checksums
 sha256  295f8538c94ae5c3043301cf7cff1c852dab6a786a8ddee471e061b40d5ecabe  LICENSE
diff --git a/package/python-types-setuptools/python-types-setuptools.mk b/package/python-types-setuptools/python-types-setuptools.mk
index 1fa47e1afb..6766e73018 100644
--- a/package/python-types-setuptools/python-types-setuptools.mk
+++ b/package/python-types-setuptools/python-types-setuptools.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_TYPES_SETUPTOOLS_VERSION = 84.2.0.20261122
+PYTHON_TYPES_SETUPTOOLS_VERSION = 84.2.0.20261204
 PYTHON_TYPES_SETUPTOOLS_SOURCE = types_setuptools-$(PYTHON_TYPES_SETUPTOOLS_VERSION).tar.gz
-PYTHON_TYPES_SETUPTOOLS_SITE = https://files.pythonhosted.org/packages/ae/54/f543f2aba50a2220c642f5e0d900c7ce5231e31a2dca18f855c4bf6278ca
+PYTHON_TYPES_SETUPTOOLS_SITE = https://files.pythonhosted.org/packages/84/eb/77223a15e6c15e1843725a52faf752c8db6bb494958491bb8486b1f87f3d
 PYTHON_TYPES_SETUPTOOLS_SETUP_TYPE = setuptools
 PYTHON_TYPES_SETUPTOOLS_LICENSE = Apache-2.0
 PYTHON_TYPES_SETUPTOOLS_LICENSE_FILES = LICENSE
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
