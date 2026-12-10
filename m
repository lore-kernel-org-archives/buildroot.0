Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F353606A325
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 22:39:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=eBINWKKJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wdxrQ+hq
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3F23F40E4D;
	Thu, 10 Dec 2026 22:39:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id h2hEa09RVn6V; Thu, 10 Dec 2026 22:39:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5F5F640DEB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796942388;
	b=L/L/bWYKSfOqXRBkNPe8r+tkq820yeY7VqEsCu7SO974Z0kJmt6jHEAQSWhdkCAfVuz3
	 36qd3wAoYNsvwsTp08l0dQ30kx3EmJvh70XC8Y2JzDn2YvhKwxuyU3H/9vsywRx14Mtq0
	 NAcW5+CtDfYPQeGPISxOUHdPp9NOi3gLLq4+6pE0zenWTMutTwzzijhNcmLvA1qDtg3sN
	 xC33cICdTL0QGIT0JT11T0vUjdEPM3tY+Z4aMRh9oELRiZvVjfhVBQnC0ZaGWvUNf5/ou
	 EOTg/EWzDqiSpSF+K20IDZPL8pCWgpJxRCLlkGQIHIgUy4wAoULVK+kja5JqR8U9xsg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796942388;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=QiDID375OB+cVxLtMtBkF+yo52KyGHlSjdSObVnnK7Y=;
	b=NnKixMxYQCv64Vh//BR4C99tODHYDTelUTT04nCUhBGXcnA3veX28mUSf0qD/uD6f3zE
	 77LFfT2xFtECoZl+0+v1rLyeS/xgdNSYCrw+oaXbrIDu3tPEgl/b6VLzse5n+QVEld4Sm
	 HsxCljGXWsWMn33ToP5C7m4oJ1+w+Rh+dojU3Z0UR9ZqUMAQG0RsHHgD18oy4fSH8ZfKL
	 /df+hxrgoZtB71WWNa/RU4bVs3FgbJc5tYO7LPsOrg7ae0ipKFT1wISqfqo69G6JHB4fn
	 tAhoTLX5H3Eommu+4UGrFcde1Z54FDFfR7M8BvYkVsmPL8HuyUpeuSUU6SKsU5A8DdQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796942388;
	bh=QiDID375OB+cVxLtMtBkF+yo52KyGHlSjdSObVnnK7Y=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=eBINWKKJ4/WCVaLXt02c4K1ogEMb5ZbUCUqJixfOUWRGSqtYYs8aTeNK5v/m3Gm8q
	 x5awv9Xx0O2L5G+YTH39nvhYmUuHsPzJdVh5fc1r9J+wRfA+hsz1yna9+PotuCLe3Z
	 exg8z4FB/CjNZ1W6N3hcjUbC2TPeg4n99kNAAKI6qcdPvweP1EKNKj1h5kXo745Sph
	 7/0daYIvz390SwQigX7ojaSRbuimWIkvP1HEmClm/FzFmwi7e8PLbweErGK3qZc/Qd
	 2yx52T9zZ3o9tbltP+FB4tQoRn/YEWEx1FpDl1R9shQV71QgXRw9DvNMeem483rQxm
	 IjESHDD2ez2pQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5F5F640DEB;
	Thu, 10 Dec 2026 22:39:48 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 30A74D3
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 16D6A81135
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YNZN-9D0zh3J for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 22:39:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2D56181FE4
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::336"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::336; helo=mail-ot1-x336.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=wdxrQ+hq
Received: from mail-ot1-x336.google.com (mail-ot1-x336.google.com
 [IPv6:2607:f8b0:4864:20::336])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2D56181FE4
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:36 +0000 (UTC)
Received: by mail-ot1-x336.google.com with SMTP id
 46e09a7af769-86156cf8a7eso43984a34.1
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:39:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796942376; x=1797547176; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=du4qW/0EWmcH90QVOkbb6Sq/WI2QG+0Bzd34LQLoG+0=;
 b=wdxrQ+hqhQ48StFtXNmotpJcebCetwBaLT0uYkFIj2PbYgdl4injk3k8ScQijtEiUm
 91YkryNljrKrqvo6zKmr2K2YcRompttrf9Uxm8rh0zwTEQDM+itdcC7hRaM0BQZ35XNz
 qnQAZ71ltAtVEMwRElfvY9B5HrzhtlSltdtW9vx4T4yeR6fvkvyVPDdnTdJi8B+9HbbM
 S0KyueaoI/F7ICjfLvAKQTq3fJ48xMsyB+2u93iFwirY6vdVzHFcPhW/grWZlXOe9RVI
 e0Q3HUwFa0iJO3AmRyiTa372boeY7Vb1yWAx5NTh14nHkyYEPqJ6X+fmX2rfcMs4pEMR
 P1Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796942376; x=1797547176;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=du4qW/0EWmcH90QVOkbb6Sq/WI2QG+0Bzd34LQLoG+0=;
 b=nZKW7837wpDZBqTJyymKbW8juqltRf8EzIl2xTu2D4cYAYoJZ15jOpVTZWVl62n5TA
 Nz36VID03ljckDTBbSXO09LwBxyv2NXygIzm43jQJ+MtukQbKvCnV3jRIYbHdK3ZLkEq
 y/qze55Af1WPIuaDc3OSQB97XZiUIDbses+afBU+5y3crnh3wWRR9lDfqqXOszzfZYrq
 75xaCpyO6GbTtrCk4hdaEYJQrjeossCVizIQ8Imt/AM5NAub2WBkFzBdNKVjMMLaeRjJ
 Yl60uM5xpgm0/CrzyUeycSoBcG8AP61OcUOXFJf+lOWY4XJhovnDF2LsyldVPxh1fAis
 hNmA==
X-Gm-Message-State: APuU4Z9mM+mbbbkeS7g6edLA8dw5oWBXQg4ja8IFaQ8b6QyUX12E4sjU
 yFqAifKLxwxLlMrH/ueXS+QCNIhLJ3SZyxo8QXJDxaFSoQVEMuhnHjVHSUY8dmEqnLM=
X-Gm-Gg: AZFdTZeXfco5Imt4/e8OGtW2xXQFQbslH72VFkKASIsq9ilVj2LZlXfAZdK079F9jfJ
 g4S38NNOrUki6LFD3TXrQUb+kd7f0XondnjuWAQL53nTogkfMnYsUcHcm1LXPA+HGPiAp3viqo1
 vrbSd6FL6U/388PPoIImnqOQYMbG1/KmQyZE0xwImR+4VTPbG8EKueactR65JxBqeLCUuA9LYeL
 JxYD2vbqIUh6wjeqD+B7oEVsRY10Om1yZUbxKNKtG2N5a1jmqMRD55M1NcuWKSM6o+gT8JeJocd
 3K/3VS/tjuiuCkZvLkWyDurml3+KpbuwJZEuYEOHFyjgCz7Po8inyFiKVg2A5tpV2E9f8qa+k5h
 p73GBCCmAGxonSpRWJWrpg1pwp9NSl30Skln6a4jznAa64j6WgxRdqi3UidMGBdGFSl5CnwE4f9
 wTcjEjpHVSfaQ7VYD0m9jdH991lBjFnpAvzUm/njOW5mpLoTf9C6rPcP1d0TbdyjrdIi9P3Sppm
 okeZ7v1NTxnlpPxCULkcKBr5ABd1q8gAiX7+M2A98iWP/iBcZ1zTTyWHF2LsZ1xgB3ljKS3n96h
 jH06eH0Srfr4y8OuOfcRrGzvMx1a03qKN63e8aVvrreQ5IAJGOtjheWtDfmv1xVppkCieyDjJbm
 sI72J2W0zIz7vJbNY98Aq4UfRpV1/FLBthVGudocHZp5tv6sBseZKunpStJjYoW7ITSmN0u6BzO
 2kQJKs2Z64JcSXni52zJ0V8+xPbd04BBbtj5rJYIOa0v32aaEXwunxa/C64iN9ykA9O8mvfX2HG
 sNxjU29PSEOR+7bTUW3GJoc
X-Received: by 2002:a05:6830:929:b0:85e:e777:5f7a with SMTP id
 46e09a7af769-8645cb51504mr439701a34.28.1796942375981; 
 Thu, 10 Dec 2026 14:39:35 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8645db296basm216157a34.13.2026.12.10.14.39.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 14:39:35 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 15:37:50 -0700
Message-ID: <20261210223840.3536640-36-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-texttable: bump to version 1.7.5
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
 package/python-texttable/python-texttable.hash | 4 ++--
 package/python-texttable/python-texttable.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-texttable/python-texttable.hash b/package/python-texttable/python-texttable.hash
index 82f6abeceb..eab3e57d9b 100644
--- a/package/python-texttable/python-texttable.hash
+++ b/package/python-texttable/python-texttable.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/texttable/json
-md5  039906b0bcd142ded0fba145941e8e10  texttable-1.7.4.tar.gz
-sha256  b5191c88819aa3a6ef1ffdc22cf80cec773692aee9368a8f44f3471902cab9a0  texttable-1.7.4.tar.gz
+md5  9fc8ad9d785dc785d4d9921b0a92a998  texttable-1.7.5.tar.gz
+sha256  e6f02c0b32912b8537f64a7e12cf49cd6c32b98751e952f49f842260d0792ed9  texttable-1.7.5.tar.gz
 # Locally computed sha256 checksums
 sha256  4ba7bdab54504a3bc44eb33ecca873a26a63ab902822101a87bb46235da63594  LICENSE
diff --git a/package/python-texttable/python-texttable.mk b/package/python-texttable/python-texttable.mk
index a16c2590cd..35b037559f 100644
--- a/package/python-texttable/python-texttable.mk
+++ b/package/python-texttable/python-texttable.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_TEXTTABLE_VERSION = 1.7.4
+PYTHON_TEXTTABLE_VERSION = 1.7.5
 PYTHON_TEXTTABLE_SOURCE = texttable-$(PYTHON_TEXTTABLE_VERSION).tar.gz
-PYTHON_TEXTTABLE_SITE = https://files.pythonhosted.org/packages/2b/5d/63c69882e131661495d393de1f004cbc84859eeed22b8c4bf4c9461429f5
+PYTHON_TEXTTABLE_SITE = https://files.pythonhosted.org/packages/ba/5a/14653a5a28c66a984bce5bdceae61543b92c8d656e85b073ce3d38f6ee5f
 PYTHON_TEXTTABLE_SETUP_TYPE = setuptools
 PYTHON_TEXTTABLE_LICENSE = MIT
 PYTHON_TEXTTABLE_LICENSE_FILES = LICENSE
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
