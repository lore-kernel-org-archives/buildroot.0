Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B569606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:02:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=WEursmI/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R6/mWRQ6
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id DA72180F24;
	Tue,  1 Dec 2026 02:02:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DKmVsAZo0sqE; Tue,  1 Dec 2026 02:02:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E348481007
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796090559;
	b=KYXlA+NnrervGT/UA19zYG2vHbpJnfMfK7VGmQpjUbqL5gZUdiayRIsNrkW/uHIHosct
	 b0BqDiQ4JAoYmJ50ixcQ0iDKkViE+2r80Jk5CTUIJSGXo6OYR1/lifnU3oFyKn10aqYDl
	 NgDsOY3kaAkIlLQI2pHz/GsPzWDHoN25/yHgKX8sibkpLyqJe0HjQEAh/JjPG8LVxd0nb
	 p72Q0F3Yr7TYOI+jfpOj+lGdLREg2wdJTjh8UyhL8tFJj/3ZimEu9dRAsp++acrC5w1Kq
	 ZkJqfD0clN71DUGkTNoim29v6YMBOYcc+2O2v4Hd9IQkp7OdNPZi4taZ+QzqZD3rFLQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796090559;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=0fqKbZ685l7A8qz7Iq5r9GDWOzCgO+eB9a7v8VnDO28=;
	b=O88xj0ItRblY2Zs9wLmFFl/F8UmWsvk3AF0Tv5I7iGeTZLY2GkYoyE3/4DJHFKP2orc6
	 /puobs3+HuQ3VWW7A1bRX2epmwjTuO7l32W8eelU7bJKdDfnrso6jpPPJMK/KYVS1SDT8
	 oFPmmC3uAYXy8srVmdPUTb2t3ZBNnhQ2RD00u7Xvha4G+1RuUzF4Bd1peYTtL/oc/rC6k
	 rIGSABTqVMTMWT4I1I48vBBczVxoBx6RG57zw2EypFKelsWBO9A+6x91bRZnAaWQ7qVo3
	 lEj5idlgn7pD3m0zwhpdMXptwuWag7eQCAEjpiSwRq1YI22DHYw5B2+Je15EMgwgptQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796090559;
	bh=0fqKbZ685l7A8qz7Iq5r9GDWOzCgO+eB9a7v8VnDO28=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=WEursmI/TKaJ5OY6o3UG8xR86HwXNbd/f7DzxllslTQmFRRvxLA8BGFtVtTz9PV3D
	 lnNqQkFs43UXHPyyn3MlviechE62yTzXyEtmU/yap3huvfFcxV0Pe66q/3KePsl/W9
	 IX2Pvi4PRhDdeFAoCkV5zuXw+GTzNPb57H+sBghB+A2oyxDS7jT90rHW1bNPb5QvOm
	 OP08M9FTpucLfS1Z9GlfPtQgzFdK/MSKAcQNPuFjTvxFuY/E6pgSU7Y1R8sgUK6h4H
	 t7a/25HonZRtKQzEN+Jny0W4mU7yWc3k7RybdfL75UtPfYbOsIYF2h0WgIowBh+JC1
	 K8NGsIFDjH73w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E348481007;
	Tue,  1 Dec 2026 02:02:38 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 95D91325
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9393340755
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id K3G3b4KmFNuQ for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:02:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 96A544074C
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::2b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::2b; helo=mail-oa1-x2b.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=R6/mWRQ6
Received: from mail-oa1-x2b.google.com (mail-oa1-x2b.google.com
 [IPv6:2001:4860:4864:20::2b])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 96A544074C
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:02:30 +0000 (UTC)
Received: by mail-oa1-x2b.google.com with SMTP id
 586e51a60fabf-4a85c656c58so6821416fac.3
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:02:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796090549; x=1796695349; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=JV/GW0RQySqcZ0fksCtKmb5vu6UWIXfbddvEltEuBGU=;
 b=R6/mWRQ6SiJXD49wrOAWwbIFsxtg8RqkGS4ZjBICFl+KsjAnlm1zcYLfa5x4AbgOAV
 oIohCM3ahgPLv8To2aApD8UD3j577Y0YmCs7MjJvq42Ysdkn3afAnRV0OdLOs2fEmOZF
 aKpilmM+p/nwROQximswKKD9na2o/ToFscnwYjoGQ8yXSqIkZtZrve4ECPXvBv0NxUVg
 2UM/PeLEf50DLQww7zxMXb6lKzLzXZbh1e2oJ37MhilQjbpVx0MKDRY1fHYZPOCoxleM
 O1WNrlVKARLdZJ53/XcpP/wk+jpuYGWylnMDknOX2luaxk0XGJLDD7vpuzTp/RR6AX3r
 cVdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090549; x=1796695349;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JV/GW0RQySqcZ0fksCtKmb5vu6UWIXfbddvEltEuBGU=;
 b=IelJ5zleIfoKGTArRERnl36REQRaMi0MgC2q1mklIj2ttbYjMpbBLceGV44NTGhM3W
 u3Uuk862lnoPVtOi3W2eoufKEHYDnsgct3VLexeFwmAce7em7JrI/j/S2sCfjBP7x5kZ
 kyOSpWo8ZZ7HQK1EgEQocNBtNGRb7k2DRUOuKDf7HU0mOR6Q2qLDGBUqE03yza8VP8tq
 ZKmaBXXijEnJgBM96EOCqGnzr24UMC5vboq0/dTNztegaKRYQwhut7Qk+mBQy/W3xoCY
 ey7MV0rwAXFzA/bZrgqwlfu0EWBubNlP3t4gZaRHu0DHDLv9yHXDRgc3r+ZDo18RErnY
 THJg==
X-Gm-Message-State: APuU4Z+iwnHUhoj/4yRAwz/n1/wngG3qps8uIucizaozqEUvXrjT3AfD
 M1x5iHv3wLxO+E3keSvV/Et2Yzc/keYbBG+iP8BtzIAqX28jiQJTGh/KOmKlEGXyn4g=
X-Gm-Gg: AZFdTZenAnzcOU2iQ4lAkiEsiUr+Bl/+cpQtOUcUxNSAdmnnV5Dwd7wmVy1rMj5Ctrz
 CpWHKjjxvp/zoPHnvq3hKhseEujAsCiI3jMBDix2vBOqkUkv7m2X7mq1tObwGvuHmNmXpj2Gq4f
 T2mtJ/Wh+euDW7qRORsDc7fOMASYjqQwK6LR0UrcQ1PGaYsmKmVyLyMGdSf+eUz161Bo5o2dE9l
 REpS5+OkDHv0ZwrLYIsn4RDIr6uzxdzgY3BdAtt6pkZqELxNR11KKqn1g96z5W9JUxupcTpYNWJ
 5L4i6uG6dOeKo8H4NFpFxd1z2Q7RI6L/kFNFbBX/iZI0wShUW0WY5nJCF3NR5m0xI7Pz81ZUSiu
 pPFLchWshfy5qphW3E4RYSIxX9amh3EDY+6Zo780LbPQEnwBYFCxTpXdNaysWsEVdx9VQgrRVwX
 FPjmh94vK+yn6Z8oimOVH8Mkc9ZOl+xNS3MVIkFoXJ9wcKW8vBNTkGIQf52N9VjCw9FNuoAT5BY
 Ldxu5VTV/IIzya/OE3rA01cu0cVn1M0xjjik/IDykwlQDOQG1eYVWkceocDxSQDQd6wmofMO8K5
 +U8lHUBz6vuweEL3gWKCzOws84OAU7HdybH09DF/PwjcpTyoMZe33I0NjvsHNpDq3FwqOPeStmz
 Vvtc1i9H67ilH11YSC6q+fA0f3vUMo4nl6Cpo6i+fOUV1oqpiQ1l0UvWYw82a9t+OfNMFtW2l1k
 6nbJSaS/ACdrG5g9QuhqSxZRYJsiIt2hzVL65/jIlnREKATe9EFDWaApm13HQe8iM3W+SUGnWi7
 aUO
X-Received: by 2002:a05:6870:c6a8:b0:4bc:4c30:5833 with SMTP id
 586e51a60fabf-4bc84d1d427mr34320828fac.47.1796090549088; 
 Mon, 30 Nov 2026 18:02:29 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5ebdc0bbsm29226316fac.6.2026.11.30.18.02.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:02:28 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 19:00:09 -0700
Message-ID: <20261201020116.1873731-44-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-semver: security bump to version
 3.2.0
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fix CVE-2026-140095: limit work when parsing untrusted version
strings. Select the unicodedata module used to compare numeric
identifiers.

https://github.com/python-semver/python-semver/security/advisories/GHSA-3qgw-g8j9-rcg4

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-semver/Config.in          | 1 +
 package/python-semver/python-semver.hash | 4 ++--
 package/python-semver/python-semver.mk   | 4 ++--
 3 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/package/python-semver/Config.in b/package/python-semver/Config.in
index db83d8edc4..36632cc603 100644
--- a/package/python-semver/Config.in
+++ b/package/python-semver/Config.in
@@ -1,5 +1,6 @@
 config BR2_PACKAGE_PYTHON_SEMVER
 	bool "python-semver"
+	select BR2_PACKAGE_PYTHON3_UNICODEDATA
 	help
 	  Python helper for Semantic Versioning (https://semver.org).
 
diff --git a/package/python-semver/python-semver.hash b/package/python-semver/python-semver.hash
index 1cdd520bf5..2f52d57f83 100644
--- a/package/python-semver/python-semver.hash
+++ b/package/python-semver/python-semver.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/semver/json
-md5  ff4f4706f69eb233be39e08454bdf9b5  semver-3.1.0.tar.gz
-sha256  14bc073439513d7773662a338f4db9829cf16c12b74b9568e2d2689975fbd7fc  semver-3.1.0.tar.gz
+md5  8171b7776361a6d7ee092c54a33b7298  semver-3.2.0.tar.gz
+sha256  adf2c822d2d8908a1dce0121da7da6511851fbd33080e61da8d2ba1e0677e8f3  semver-3.2.0.tar.gz
 # Locally computed sha256 checksums
 sha256  cc10179de9ced8655d7765bd3a8ac46438a61e663de7cf1c48d502d2baf9f3d5  LICENSE.txt
diff --git a/package/python-semver/python-semver.mk b/package/python-semver/python-semver.mk
index 35e97178b7..883c2a3828 100644
--- a/package/python-semver/python-semver.mk
+++ b/package/python-semver/python-semver.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_SEMVER_VERSION = 3.1.0
+PYTHON_SEMVER_VERSION = 3.2.0
 PYTHON_SEMVER_SOURCE = semver-$(PYTHON_SEMVER_VERSION).tar.gz
-PYTHON_SEMVER_SITE = https://files.pythonhosted.org/packages/92/f5/e1dfe8e1d91c54ce212fd93916eb01fd1c590f413be0a0978c39a97aa1bb
+PYTHON_SEMVER_SITE = https://files.pythonhosted.org/packages/00/72/8b815ec1af19017aa9eacebb242715017d9950490a43319087af7758b19d
 PYTHON_SEMVER_SETUP_TYPE = setuptools
 PYTHON_SEMVER_LICENSE = BSD-3-Clause
 PYTHON_SEMVER_LICENSE_FILES = LICENSE.txt
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
