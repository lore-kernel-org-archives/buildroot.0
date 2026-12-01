Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06E19606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 00:54:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Leq3JLx0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m3bpGWLZ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DBCF660805;
	Tue,  1 Dec 2026 00:54:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x7j6Hq5Xx0am; Tue,  1 Dec 2026 00:54:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DBFB6607EA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796086476;
	b=k8OGqR6rS09A03oYkuLrhxzJI/knogBNZeo9FI5Wbo42sjegldOaXq/gNCogz7/xBpvn
	 lw4tIH8jh4UGOYpDL0MBPxOpcrBFM7v9uPaPlcD3DBM7gHvRv1swRSJHYVbP+gOkRvnWO
	 c6aWUYe+eS0oX0Ag/yE5gOvXwT+zENd/q92BdXJcomjVzAKeVJe9w05mQ/uijaZXzTLVU
	 RiLLjupLWbTDY5aK4SPBljmumEq3A3hQuVTN1NQgAHiTMDn782moCru+1HW6lOQx4xrsi
	 3mEjstfFy06Rbux9fsr7nik4AJjvwViEexdXAmMCJQpC42sDzd6Jn5y/4eO7gWs3W8Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796086476;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=0TwhPzrogvU0Vib4q5qOvel/LAr2TNV+HlxghXvLSwc=;
	b=PcCgYPWFJ1VpjS7UHKCrHL8K4HRN0kaqOIvx7/cDOC/uk1TL+WthXJfj4QkB+9s//LaB
	 harlaubn/RYFAqKMlb913bbBTzngQzBBEQOLpJroC1QZOKgwUQdpevHO/iZD9HFHJnSaU
	 XWYjr9BTE5wxovHCe8vDCUvcBAcjIdSciO/hkGy/gzt5xymeL8coqf1F65IijH0P+bNwn
	 V0lJrU2jpQ45DGKltFaw/zepTW7EoCkt37x61/m49R18GpltsyA2ug5Es4QtIpnAoMTQJ
	 H908u1PPQYx66GCWTbeM8NA4DmrG/p0CcF7/SNaEnf+/thug7nfkLPjxarvQlmXHMBQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m3bpGWLZ;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796086476;
	bh=0TwhPzrogvU0Vib4q5qOvel/LAr2TNV+HlxghXvLSwc=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=Leq3JLx0yRKedqasHplx8HwWosFbAcrNP9GiysPLnJraccNEuwTRPfTsfgdAuWHeQ
	 ZkhVfiQ8j6Ap7gck5gAMNSOWQzqPIMMe5kIktKX23ssspFlMynZFrnD0Gxzt9pmMq2
	 oR97H1NTPjNiLqCUjtPjQMJdLT6LBHvLIRdskOjgzrhLJasA0ToiH/O935OrIRtlzL
	 a4xbixA3JKvxrO+uYHuxQJBMBioPppgRPSBR5xARy3xrnAuc+LwQo3PmZF5peVl7k7
	 leBNDkQPwE0Z0yRJJcO6NPMLzh3rXLK6NcZOT91nm21ITA2mSEGHoPwGoXV0Zvx40n
	 g6FdpcG3+iUPA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DBFB6607EA;
	Tue,  1 Dec 2026 00:54:35 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id CE0D1158
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 00:54:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id BCC1C607EC
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 00:54:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id w1ZdjuL8Su63 for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 00:54:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D9489607EA
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32e; helo=mail-ot1-x32e.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=m3bpGWLZ
Received: from mail-ot1-x32e.google.com (mail-ot1-x32e.google.com
 [IPv6:2607:f8b0:4864:20::32e])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D9489607EA
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 00:54:32 +0000 (UTC)
Received: by mail-ot1-x32e.google.com with SMTP id
 46e09a7af769-8451a619da7so6649119a34.1
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 16:54:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796086471; x=1796691271; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=mrmSHfwjosERiShAwxQ/fvX6cyHRlWrNdfnX3L0+d5Y=;
 b=m3bpGWLZCbTUYLU2Kr9DZoIA5KyZ43Gj1afaB6+YuBeWe4fsssz7Z4msdPSUSJfEdV
 EF7qPxMBDuzD3yz5AatsireORQ5lVeeeYXFHJ0w+vq0ae2+99R006P82DXev2LMXd4OD
 lWop1lgt/OC27ceFDu7TzSkUpwiBhcFV8wmkLCdlfdOl/0aLjuAnU5y2INmOr8emNW69
 7Tc0MrHn5g9ug7wYpciGk8Oo0Uku1J0dZuZv+me/WsDhtJswjGt58+NUSZBh6dXLWp6D
 RQRi6mDX3dMC3sCFVgEMBADAKqbLtacRjF349zWf0Hzsi1Pzp+zDnp2/sxItbPD6C18B
 RuOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796086471; x=1796691271;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=mrmSHfwjosERiShAwxQ/fvX6cyHRlWrNdfnX3L0+d5Y=;
 b=u6nCx1b6h7XCLXtYGgficR69GRSbdrtrf+2RWNQhrx2wlTDHMmsRczdalgODQ9aQwh
 RT7oEQlSDCUsjDhKx49UmW405PboFQBxECrybf9SgdQqTG8lcz1gNhoe5TWS7ipUZvYf
 TaOECNuQaskBYIPY99AHnuflgyQR+K+5u1B8nUrP2YPVqGdYCuJOAvrqoiTukbhVgNSo
 S8S/96Ax3pitba+xwCwJdkR5eEn6WHQmBNvBHLam3P/bwhYnu26/ae0asc7KSCahNi1t
 +M9XJM08SMTb8OGlYLdL2cpePNQ7v6LYxN6Re26NBOsM29wP3uUHRcHwZ0+d9+8LfM+N
 CQWw==
X-Gm-Message-State: APuU4Z8Vs/0UoaROv5uOEmSmRRv/iVUw1wMfjO3eNUKdo3Y89QO1eABr
 uWqgoRri0MUHev+G9LWVPadhOoUuwqwFJzlHTGfdTrqc6lZe4/Jg5u5t9Wh/TS/U
X-Gm-Gg: AZFdTZeZ83/05e47HF8wfxzNVvOGZ+OanEspUPS1VSHyMlwvZa3+Mie8+jX0Mie60EU
 X9WXKxYACwlmHWG8/Bc9N9A1dbfKzd/+noGQnfSbcrW4kCkVxsxBFj3QuXOFCt3lBmlNh3XlHV5
 /naY7XVkDbOe518/+XUBWGRTUeb/tqE6q62sW9U3a8UibRWOqCt5b2KHNSPYTHGQTHqlJe/eQGo
 ZHPhDCmosS9XZA2G7xFMITL81dP4jsf8ZkA0+jRJv4Gh1awKPbg82ieM0o4GU2XIvrw4n8by3Sv
 WT/OMgKPNBWwSw9MGbjwJrlIFQ0BaYGrsCN2pDQjWl3z2Wl/ys/xu44J5rtauENQJO50/kTkduS
 u8P1z7tdc2+ZJd8THhFRQTcT1s7iAAi1P8SzsvApQJWr6+sRRl1Fck9Vfp25DRapvDaxN8TqAtp
 GvnXcubECVWYMSRG1O5WRkmRI9vIgZT4sayVX8VGU/KbkcloOsc1QGdaj0i5fqo0vWCGV61H3j+
 X5LfHP9H3MQIX2xBro4F4Ye6EenE3qrCRwdKZBAFWsovJrmF1VVvPWguyHEc9w4ALIUqIvLOnyZ
 eFrxqQZsnbeEhKgNDNRjzwgWqVPaifUOkUqoMSAwKSBLAyU32+sGNH7nCMOnPJDng431o3fNjVb
 A0I7Q31K9gkfIJ8oa2BgsXXnfGVq4ogWbSWRs891opKSpcSvv/vS94LQSt2IPv3Pzfs57KdX36Q
 XUThjVODICK3lxSntUeeg/0zAOhtRGeFw9BgtCEIRACWkZ34eYj88OTDgwncTtGCb7YF97JilyG
 f+f
X-Received: by 2002:a05:6830:4115:b0:862:cc8d:abc1 with SMTP id
 46e09a7af769-863157cd1d2mr40968464a34.5.1796086471581; 
 Mon, 30 Nov 2026 16:54:31 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-863168bdc75sm27044360a34.8.2026.11.30.16.54.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 16:54:31 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 17:54:16 -0700
Message-ID: <20261201005425.1554017-4-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-u-msgpack: bump to version 2.9.0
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

The source archive name now uses underscores.

Update the license hash for the copyright year change:
https://github.com/vsergeev/u-msgpack-python/commit/4757cc7473c906a3f8da9609785b2a817e178fac

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-u-msgpack/python-u-msgpack.hash | 6 +++---
 package/python-u-msgpack/python-u-msgpack.mk   | 6 +++---
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/package/python-u-msgpack/python-u-msgpack.hash b/package/python-u-msgpack/python-u-msgpack.hash
index 22005747b9..8e2ea551a7 100644
--- a/package/python-u-msgpack/python-u-msgpack.hash
+++ b/package/python-u-msgpack/python-u-msgpack.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/u-msgpack-python/json
-md5  062ac5812bcd32f967356c384a37297c  u-msgpack-python-2.8.0.tar.gz
-sha256  b801a83d6ed75e6df41e44518b4f2a9c221dc2da4bcd5380e3a0feda520bc61a  u-msgpack-python-2.8.0.tar.gz
+md5  ed164ae73b63483e1b14584e79e100b1  u_msgpack_python-2.9.0.tar.gz
+sha256  3f632940c2db108d71210795463e249b47e89a08eec0d54a5cdc1a202505ede9  u_msgpack_python-2.9.0.tar.gz
 # Locally computed sha256 checksums
-sha256  2466f2b37a97e92bfe1ab9910c9e112e7b0dfd5d261f39cadb92629db503d13c  LICENSE
+sha256  909ec71d69e24d99a2d1afe0e67f33ba074b93cadd66d30b056fda99683ce70e  LICENSE
diff --git a/package/python-u-msgpack/python-u-msgpack.mk b/package/python-u-msgpack/python-u-msgpack.mk
index f4a11eb0b9..f0a4eafab3 100644
--- a/package/python-u-msgpack/python-u-msgpack.mk
+++ b/package/python-u-msgpack/python-u-msgpack.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_U_MSGPACK_VERSION = 2.8.0
-PYTHON_U_MSGPACK_SOURCE = u-msgpack-python-$(PYTHON_U_MSGPACK_VERSION).tar.gz
-PYTHON_U_MSGPACK_SITE = https://files.pythonhosted.org/packages/36/9d/a40411a475e7d4838994b7f6bcc6bfca9acc5b119ce3a7503608c4428b49
+PYTHON_U_MSGPACK_VERSION = 2.9.0
+PYTHON_U_MSGPACK_SOURCE = u_msgpack_python-$(PYTHON_U_MSGPACK_VERSION).tar.gz
+PYTHON_U_MSGPACK_SITE = https://files.pythonhosted.org/packages/cc/c2/8a6d3a0427d5d46aca3b617fa2ca1672d4b490555bd4bfd1375b5f84fe0d
 PYTHON_U_MSGPACK_SETUP_TYPE = setuptools
 PYTHON_U_MSGPACK_LICENSE = MIT
 PYTHON_U_MSGPACK_LICENSE_FILES = LICENSE
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
