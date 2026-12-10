Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 503A7606A329
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 22:38:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=At40X/AB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RfoBKHc1
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2AFB940C23;
	Thu, 10 Dec 2026 22:38:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id edmcbI7DACTH; Thu, 10 Dec 2026 22:38:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 96EF040BF9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796942330;
	b=tVFhafYjA6xVJSred6Y/Dh8r1EOR6mUcJ48qMuOVEeXd09QVko81QL6AzKJD33svSf8H
	 IcDm5/eH8ArYd1ObUahnrYmvo41JVaFjs9A9u00ojA1oFQHzKiPXj1X+apk95MuipsDPq
	 GbRp5GaAOz0E9Lpet/qQmwPrQeQyLYgYo+1x1MF0zRMaXTVPjOBn1pzNDlg/VQrgq8HgI
	 lOX19PsHF3BlHOOEZwMwmG2qEFIp6SEwLK4NXQejAJwK62baeI7wZX4ATPsA/Gmf1fH1C
	 2YUWgrTGfNnMSM3cVXIoasScYjCdapcjOC2MHGlIgIenDiKskTYX4j0tBavnlZlE3mA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796942330;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=0211NNS5kOYR7LxYnzeYxJMoP5boL+nEAwmVtclnZn8=;
	b=T0ytMzdsSO1GSbcpT9toJa8nJSZZZ1RYh9lkCGgnuogaHWZsMmShxO2zo2XZ5/e0Iccl
	 GgCD+FSITvEwNwuBy2otN1SyWc0ThJxL/ktygabtTc1HtvtS5c3l5klEdUGkSd6nqPwWY
	 8MZ9n5i/SGgTBvbNngQsnZQmAn+sBI1Aajd70LUd98zuTQiJUgnicEZLgzM9llvTmBVQD
	 LY+IwPNchbyS5UggRG+CBKZT7sQPW7OfPRHxkQSpiC7KLj5dxc1en9op27ybWtmN3PPgw
	 HlKh/jnU0Wig8Hp92U3Tte7lO4su8ej0BxqkfkOkW/2beSwu4vjmi/qMwzi+LP/Klug==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796942330;
	bh=0211NNS5kOYR7LxYnzeYxJMoP5boL+nEAwmVtclnZn8=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=At40X/ABQRK9ugDAI98WBI7p+4MWesAB3SayeRQe821Rn8WWmd+yHA/ggixuP6d4l
	 cRF3B84QWohzMiMFnnLZLs1W+LlIiwS2SjpyWvHXAT+AyZYG9Rlf8GSL/jg10tBECT
	 /5RrXM5qUHH3T1qIR2VXOxqSkrRsmqc59GBw62MGmABeeODBkUjJR9Z4vYrndKlq0G
	 N31j/pjY1wdwMKSHFlsBkFb1s/Y6qSFOKJ+/a0s/ti6xgs7OeGc4WDgEU9ZYliCY5Y
	 Ar0pKXAe/askKsx2gx0xKoe/KPXeoPvp3zFFBDFffQ71UcWYmFqTjq5XDUgE4r785K
	 Ns/Rojw0rWypA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 96EF040BF9;
	Thu, 10 Dec 2026 22:38:50 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 81420D3
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:38:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 731F481F9E
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:38:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id R8pys4f6uFYL for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 22:38:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 90EB181135
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c33"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c33; helo=mail-oo1-xc33.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=RfoBKHc1
Received: from mail-oo1-xc33.google.com (mail-oo1-xc33.google.com
 [IPv6:2607:f8b0:4864:20::c33])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 90EB181135
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:38:46 +0000 (UTC)
Received: by mail-oo1-xc33.google.com with SMTP id
 006d021491bc7-716c0217635so172450eaf.0
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:38:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796942325; x=1797547125; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=L089IFIKy2o3vYijPMDVmJ5HEHKSwlKHEeIZAnvcmGM=;
 b=RfoBKHc1gXZgffs3tt6WSPj5N7D1DVQy4YmhSmXgZ7MpYeXeUDgs4J/EK69DCcTUdA
 nr+3CmbcbtB/mKzRZpsjyzkZgi/2+ItlcInfqAy5ZW+RXKbN8vAMGjjT2ypYcrOCmAX0
 jgDQ4CfHDoaZ840cG1VQYwL8d1nHOYSzLwvyDhM3IglhDORPQS+xkiAHVBvkVvLxmaSJ
 UerAdCaxyslmTwKnbKUqGRGUoWtKHooJJWGJeOofe8vzokMLybujWaiGlPJ5sqI51PYA
 drKur78iCnURv/Fs5UgaUnSHx/dJh47VHeKkrmSqPOsK1X5rJAqqsH6e5uagnt5JVLdc
 1ECw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796942325; x=1797547125;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=L089IFIKy2o3vYijPMDVmJ5HEHKSwlKHEeIZAnvcmGM=;
 b=sBK7b0/K15Ug282zjI2ZqWz9PUlGxlmLcZa8tlzzRWOn/vSIeh9wqYaTvaeO/WsrEi
 FEfO18HafSZS7STgavn/MFmlz0qPYVXWu136N3X94OX/3YVla2HDomVSYyQJ97z2u/7h
 cmUUbe4gihxf68Ou95WyBuIpyo1bL0ICGBzRNQT+xrV1UBPig6w9q1fYtbDEvaJ69wlj
 qyIATm11nApJUyWMS+BHdOZjKicVF8Fo3EeDltTXuncvP2WPagNZYar6L3yj7owlY8Hh
 Eva85vK21QmRECx8uDp2W5x6uZsagzOYFx9XMtDGY2jS/0Lavq1wg71HGG84JajmhqI+
 0LvA==
X-Gm-Message-State: APuU4Z+whM8GiBrUobWFWnU9vNhWpyQf1AarghpCAbXeWyBeoGd6dgjB
 wKpQv6PTG9zeAIllr+H5DkOwBuMYVZhJJU5GcoYSHq2Gc2xTdAbzwlZinJOdS0WGIMs=
X-Gm-Gg: AZFdTZcCgLQLH9YGaHi6hmmMY/EMPhoX5lfy4OU0JF+U/whRqZZr3JeF9SVq4pI08Kj
 qdwCikPMAq6vfK7ZsUaA8LtbVEnPkh6BF6Wb3PS6LKu4ScXhKaa4kskVw0u6Ot4g6ak7ozsLWDL
 Mn9Um9e3EmGwaZNLZrMUYNJNLr56vIB3ZD8WofxCPwzctNQiYbIkDLfT1Y5lXzzTuPV32lEVtTf
 1bm2hSDnqM9qFxgyuy94o22UDQ/xuvAybCCYCIHHV8JALSy1VqCe/1BC9m4GV491kyLqa/GRj9c
 N3k3/7fZtezTruHZqm6pcOlxKpuyi11NGt3e9sGEPWZr5ymBODcYjr/N3P5A0ds9sYzsL44AyBy
 xqWSuu+4urk3ZP0VId0Pi6MhgX91XOGjjqcjEtk5Flyoo70JqE4qAeYnq4jHXNKefV+ptu8JybS
 j9hw7oEbax2msKivqrSzfbRV1uZOGHspZ204hP0Jz88HvbVrpI6LCbHR2wyw9AnTJnrBS62aLnT
 CwRTQWFD8w5jOX90n0uEg/Dr0V5I8688fRdogne/nH/Jlxaw3bbkw7j3oHRRIG9GcBb77uGD/Dv
 ZyHA84EHD5/nHRQmOE8rOyFYl+nsZajk8I/jasPdw/D3bk74pVBMworfyAIhkQORB7qYf6KP7vs
 s8D4Ru/Js1wx+sEGRONR2aaMPz4LUDwW9NH0uSF7XwG4hzvLEffI1TvJTim7GnUkyuca1wllhsl
 +6UI5uV2SVahZQ/5LPFH/c+296rQUV2r5HG9QGP1z5DOlX32GY9/suSRPrOq4Fn2S2UUVrRTMOg
 CnuuvDDEQ8fPCnikiDbkVhylvS1kYiVmvnjJgaWBJPn5A==
X-Received: by 2002:a05:6820:81d5:b0:71b:cf2c:76a5 with SMTP id
 006d021491bc7-71c4cf47b38mr296179eaf.30.1796942325213; 
 Thu, 10 Dec 2026 14:38:45 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8645db296basm216157a34.13.2026.12.10.14.38.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 14:38:44 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 15:37:17 -0700
Message-ID: <20261210223840.3536640-3-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-async-lru: bump to version 2.5.0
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,TVD_SPACE_RATIO,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-async-lru/python-async-lru.hash | 4 ++--
 package/python-async-lru/python-async-lru.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-async-lru/python-async-lru.hash b/package/python-async-lru/python-async-lru.hash
index e6a2894605..8cf8253500 100644
--- a/package/python-async-lru/python-async-lru.hash
+++ b/package/python-async-lru/python-async-lru.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/async-lru/json
-md5  6cdb23de8d478e63e613176eab38bfe4  async_lru-2.4.0.tar.gz
-sha256  b0b0077d9b7596615b3c12d0aad4f6aeccaaa0ac75ceae472608ede89e764c08  async_lru-2.4.0.tar.gz
+md5  ace913fb524e3a18374cc26b841e74f7  async_lru-2.5.0.tar.gz
+sha256  5b56919feb734a54b9d7bd1b574628030e0ff3115b168d77b5a53580e486f45a  async_lru-2.5.0.tar.gz
 # Locally computed sha256 checksums
 sha256  ea65975679bc2093be925d520358e41096bd96fddedee3e929160a5faadcf573  LICENSE
diff --git a/package/python-async-lru/python-async-lru.mk b/package/python-async-lru/python-async-lru.mk
index ff33383524..3cd2545454 100644
--- a/package/python-async-lru/python-async-lru.mk
+++ b/package/python-async-lru/python-async-lru.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_ASYNC_LRU_VERSION = 2.4.0
+PYTHON_ASYNC_LRU_VERSION = 2.5.0
 PYTHON_ASYNC_LRU_SOURCE = async_lru-$(PYTHON_ASYNC_LRU_VERSION).tar.gz
-PYTHON_ASYNC_LRU_SITE = https://files.pythonhosted.org/packages/8f/43/9d22679e8dd0ed965182cca990d32c68b150730cce8046ad61b3179b5b7a
+PYTHON_ASYNC_LRU_SITE = https://files.pythonhosted.org/packages/b1/bb/f6f3612f57dc7e1410b110549bcea1c6a2c20bd0e1eb52348ee0cc40e0b0
 PYTHON_ASYNC_LRU_SETUP_TYPE = setuptools
 PYTHON_ASYNC_LRU_LICENSE = MIT
 PYTHON_ASYNC_LRU_LICENSE_FILES = LICENSE
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
