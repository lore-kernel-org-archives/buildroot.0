Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3E0B606A31F
	for <buildroot@archiver.kernel.org>; Sat,  2 Jan 2027 09:35:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=bUD6CjJE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=LGJxFp1P
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1A89680A98;
	Sat,  2 Jan 2027 09:35:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tdfaYCl5y_VK; Sat,  2 Jan 2027 09:35:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 1DCF280A7B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798882509;
	b=k0IP+Ub4Q5CmORfwev4pgxYerksrA52n96xH+mv7kXa8p9ZLt494E62zIo6ydfOD7lq7
	 XVx1JO7350Z+jyvlNWcaf52TlOYblElVXRbexQ+VwlPV+XgXV2MPygywf8lkcD2OCna4I
	 e8x84q4sWpLl1QNw2+Fyf2SxWqYLivhwosX1opL1to1eOLRY/W7Y+RAltcCQt0GDVt1A6
	 gdA0mVdBnBbz38AfuiJPJLlG9h9rTqu3bkhpz3pf7UuL0LbWZAw5TpjLFL/DR4mFGM0/q
	 GjG8NcESsscTuBcCoM9cAKJgtKbgNiT9lbffomLRdVCGHN88EbGmAE9Ca4BJcrYcmyw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798882509;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Cc:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=NEpYjeGo9SzbIsHnfbkWB3v3en5PoFTHFiFuzc5prYE=;
	b=kG0hy/T+1foq762L7LagtKsH+iLelP0KjhEFwQtLZkNTm5j8grx9xqIEkzr7MHnLTlHJ
	 D6igINBRvWFHBzfWAkJX2PeWuxRc4d9+Fn2JwAY2XVnrBq+cd/RE2lUQ2QJaVL8NOh0KU
	 +k8nb4ijluQn/Eg6PI8nB1lzpH7y8bgRVeH7M4tHPNOMEcEaY0yYHIbR2fu3lJLOudXfv
	 MNAOxfU48bMfNZrVT22dFU5Hi8v73l/T9F4OMw63iZrQvZTAUmPzDnyShPTkhf6eyDFi7
	 hTHdmytaSN3jU0KYENRkby6BZVTEcNIGXBQ+qGtTvjzZTxZVNFr/VMYu4g1WPKQB/HQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798882509;
	bh=NEpYjeGo9SzbIsHnfbkWB3v3en5PoFTHFiFuzc5prYE=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=bUD6CjJEGpvYXeqY+ElzaElRvxZZWGkj3cXl/ehgpAyGiz63kHVjVtJDg2zlZ664w
	 DL6vyLLQyUDNT+P7SZg4fHe/2gVB5RgH3Lr3hpP9Z2o8q3Sxcv3ytQv39CxRAH8Fou
	 jCmG+L/bM/5pAiwy4lZpvya6X7Gk8cVAuDbuqlMARYcIZbZWKrczHM86DQ7alZSCBo
	 PZkaPdr6ML6Sju91ay/0ZznC3fXA2ifaBzW40RIZfdXeM/d9kFVzo6c9RVX0AMkMQh
	 j6pCQvyjPkAIV0lrdsgs5Yy1jH0j4v1MmIL7tZRClLjp2PEX1FR7BxQNiK+gZAAByy
	 Dn9B7n1cVhf/Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1DCF280A7B;
	Sat,  2 Jan 2027 09:35:09 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id DAB2E106
 for <buildroot@buildroot.org>; Sat,  2 Jan 2027 09:35:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id CBF0740486
 for <buildroot@buildroot.org>; Sat,  2 Jan 2027 09:35:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DZ8bvSys1nZ3 for <buildroot@buildroot.org>;
 Sat,  2 Jan 2027 09:35:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org D5284403EB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256
 header.s=kas202611250045 header.b=LGJxFp1P
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D5284403EB
 for <buildroot@buildroot.org>; Sat,  2 Jan 2027 09:35:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1798882504;
 bh=xAgAqkBRnkUTweTP+2kzFVZcX1xXzKKoVNGYkIzUIuI=;
 h=From:To:Cc:Subject:Date:From;
 b=LGJxFp1P3pFLqafp222DxX8YpZLtW5EAr/gwsFqZVXYAY5F1SSVPPlW4JfMEKfkvl
 lt25c9cY2BgeOoTgMYTVVpniW9eo0vwOwMYp8b8fVHKTJG1NAN+PZJXgTcuReHQM48
 6dfzyxw0Wrwwp05RyAACn6EBhazRMScdtWP1f7qUXr3En6dKJkDZLta/ov4vkmOgXx
 IinADFYH3TMCjm6MlNrBity9g3jcear7AU+JL1mXCWlKFike0jJNPbrMBOINyQ5Pp8
 u+sD0f1YA3RjjwaZKzZ8NxUnbjAS7k6IR2EBem9sKbFrO0fWXIPD2s//D3AWDJllS1
 hHxIdxhEvgBYQ==
X-KAS-Sym: v3:f51bdf72230551df:aQtbLMutGkoL1aqo/IkHfZQ/Xo0Ds/5vtZIMSAKAMb7JJ
 5u975I9/ycXYuq8Jix+I4/AFN5qE0H5Tem7k4RFdjNhy0jJtMBbdxEWzfuY32bfv10uf9f5xlOk
 hzPKtPYbzkLJJ/TdBfXKIV1yM6Lf3XHNIMorE1ZBbcHViOpMOIYjTAuIzSs9ubRrdub0ceMF5E3
 wVk6crlENrwlfCyYZV2A+gilSVd8iP+HoXKd8v/VIXZnxj5KQsSy+qceUww77N3A5t5N2RMfd/l
 dfdaFlDH229ZBskizFFuEb/1nMoURTMHOVMY1rr+vf03XLWCRNNb1xX7Vui2UVkqWqaKdgkw==:
 DH+nnIavEPXgV4w7DtJ4pFnrQK9CvLofltMeHZxpmJ7q39OVZmivEYeDXBYw84f+G3QHxRpcDcg
 e+wEbP/lBeuHtwI8DyvMkUAp8cU9ZzPzfvi3PL/PPbWU0C3IhIDH/9kxTl5zopfLeS1Vq56gNuq
 e4Uddxytt5UBi5xVOtSpaRN7cNODQTskYVAwVOBl5kgMHjEXDax9fTGPMOjENvh4lYvsbC19aFa
 RU5e36gUxaGil3AlNy2WgFn4dMzUyEcSNc6A9Y8BKE/CRIO36zBk4T2z9eUya4ycHR3Huf3DRWe
 idfZvHol49lXsFmc3fCfr/T7FMt4zxHPis95F9aBu+40XYWtby+GiXM5NxMFywfZJvTTfuXxZD1
 LYpwbcR1uCXXwWJjwOuaUcElFg28hPlduFYhmBSfUqBhh/47SV2aj/vHqSz4wnrUYMQIhcCOCMf
 wp/c/dVsclbQlzn5o9wkrr5ia/Z41QX+mR+3ozFF/sBs5xiW81WdV+moeooQ3jdqV5/jla7mitG
 xYZ0JSR992q6brAVrMRxzhFY2MeWzJdkj4jf3Iacdlg4t+N4+gax18k2J33IhObGIoQxfV2EZzW
 AVuDks/DECnfJyyx2kN8+aPTG6O3nmdTv9ZWwJ4xD08P
Received: from fli4l.lan.fli4l (p5b3a0afa.dip0.t-ipconnect.de [91.58.10.250])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 9F6F2A4C19DF;
 Sat,  2 Jan 2027 10:35:04 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:44654)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.4)
 (envelope-from <bernd@kuhls.net>) id 1xjvVw-000000002Km-0h28;
 Sat, 02 Jan 2027 10:35:04 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Cc: Fabrice Fontaine <fabrice.fontaine@orange.com>
Date: Sat,  2 Jan 2027 10:35:04 +0100
Message-ID: <20270102093504.39527-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: /
Subject: [Buildroot] [PATCH 1/1] package/jwt-cpp: bump version to 0.7.3
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-22.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://github.com/Thalhammer/jwt-cpp/releases/tag/v0.7.3

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
Gitlab pipelines passed:
https://gitlab.com/bkuhls/buildroot/-/commits/d5ffc79ec3b40b4dd68c107e476293d16917bf57

 package/jwt-cpp/jwt-cpp.hash | 4 ++--
 package/jwt-cpp/jwt-cpp.mk   | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/package/jwt-cpp/jwt-cpp.hash b/package/jwt-cpp/jwt-cpp.hash
index 38df18ced7..8d6858ec2e 100644
--- a/package/jwt-cpp/jwt-cpp.hash
+++ b/package/jwt-cpp/jwt-cpp.hash
@@ -1,4 +1,4 @@
-# From https://github.com/Thalhammer/jwt-cpp/releases/tag/v0.7.2
-sha256  7c1b4f767bdd14f727f6114d9e35b761f10d00d6a27ef7650ee8c628f08df27c  jwt-cpp-v0.7.2.tar.gz
+# From https://github.com/Thalhammer/jwt-cpp/releases/tag/v0.7.3
+sha256  a1a42bdb432b5a8bb1e3a0bca4c67d3f5c2296effb9cae55df3c248d2674637a  jwt-cpp-v0.7.3.tar.gz
 # Locally calculated
 sha256  35c2d7d6824a1e1ed2b266ec334b7862726ae593855c3cfa68b952bb75f082c4  LICENSE
diff --git a/package/jwt-cpp/jwt-cpp.mk b/package/jwt-cpp/jwt-cpp.mk
index 27e7d23691..8f48fe4e62 100644
--- a/package/jwt-cpp/jwt-cpp.mk
+++ b/package/jwt-cpp/jwt-cpp.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-JWT_CPP_VERSION = 0.7.2
+JWT_CPP_VERSION = 0.7.3
 JWT_CPP_SITE = https://github.com/Thalhammer/jwt-cpp/releases/download/v$(JWT_CPP_VERSION)
 JWT_CPP_SOURCE = jwt-cpp-v$(JWT_CPP_VERSION).tar.gz
 JWT_CPP_LICENSE = MIT
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
