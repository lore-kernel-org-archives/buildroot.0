Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF675606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 02:01:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=cbXTXy/l;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u0Hz+p8N
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 96E3C60802;
	Tue,  1 Dec 2026 02:01:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9-jj5O7Qn3Qh; Tue,  1 Dec 2026 02:01:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B863C60846
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796090506;
	b=q4GIx6ZazVQebnlQ4CcPZUu9ZKsam8VMoXKz2tMFzykJ5KbVtE48OfJb6Q+hkoTHvyOq
	 ldRFfsboHbKLnuFs89E0RmVjbdqRPzuZ4CIr+KdT2O+/G6w7CsTM/2YVfcqvufjD/i7Nv
	 wu5lJ25v90YpjJ3kRHjYmXb+VQy0x/tmbbef6fod4BMsoNv9ix9fphYdc+vn8UqcyTbBB
	 KVSGzToXb6q+y68hftNWwEpm8oNU4j/gfuonBJ1NEXlaK4rmWzvUFMy77m8IYeGhBZDqy
	 0TTSWhyd45NZb68ETI6qbCiIJvXwfbtkYT3IiYqOYN12WXg3Lkz/7CAUwXqw/ailwbQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796090506;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=9InZPhHJLQCE0hQNVheuzxIMKrN0sb97ERnAC4Jwr/E=;
	b=CRXTtcJx/3AXYyV5i7C6FCotRDzo4LxrwUFOSuF5MeyGpv1OAy08j2q3fvE8CV2QpJmq
	 W2CUpwCRyBPQo6Naqk6+ekJUNPiAEbNNyTn0QKEEjD53OiyZyfQkA7DnBL6flwZvtwu05
	 rrqmphpWK72Qq6tBZDWs+R93fq0aDvv2ZibEn/tH6KFDAyIBn0stqnAXT2Jpxf8RMKeeC
	 eOh6UO6WBXERVNncgPm1fDuqTfMUAiIoh84pXibhRx2nboZx7S19G2DQyqnw8pOXJbYlx
	 UvM2RfwoS3rFDRLzXbMeh+tImqx3eFUVFjLwKe8xrVVoaOteuL/wOeBVcA/jf5m5YgQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796090506;
	bh=9InZPhHJLQCE0hQNVheuzxIMKrN0sb97ERnAC4Jwr/E=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=cbXTXy/leumlGJMcgXsCGXV234F6XijhKjbIcga7rPbd2+52zxG7UiVaaSV3+IX1n
	 nJ9k2YqesDmRd2Oo2owNSBq7ESFM8AvjghbTLK+a2nXXr4R4u5WArjFVEGQOZ1EBoj
	 k0000Lo4rA5n+GBqJY0tVjbwx/3n3w+MvN9clRFNIhbR8HrByCawagKKU8VcRVP3Qy
	 AcHwTOI3QJ8q1lYfacldNDNIipbAbTE+RR+prgPJAZSRkm+7ldMXt4yV/YFBv5M7rJ
	 YupYCojzNRLFXYSh8xf7gUSWg16OyYMo3YkoA1g+sP51O9yycIOLfT0BwEk30ICWQQ
	 copCz8seb2ejw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B863C60846;
	Tue,  1 Dec 2026 02:01:46 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 869A2D1
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 78B3A40024
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OU38W8kYiSva for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 02:01:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 94BCE40079
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c33"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c33; helo=mail-oo1-xc33.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=u0Hz+p8N
Received: from mail-oo1-xc33.google.com (mail-oo1-xc33.google.com
 [IPv6:2607:f8b0:4864:20::c33])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 94BCE40079
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 02:01:42 +0000 (UTC)
Received: by mail-oo1-xc33.google.com with SMTP id
 006d021491bc7-71ad047710aso7056695eaf.3
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 18:01:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796090501; x=1796695301; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=HINPineEhtUY/pG1IH/xGx92ZUytyZMpH/higBSrK1M=;
 b=u0Hz+p8N09JEnnJM4hYXSCnGDwwlLAByolRFUx7hBw27LHMJGdmPUq4C3ahZK52Jfr
 WhZwjQFioV1Fr+3Lo3H2V5mEYF5oySL1tA1tbDSenkH/FpNDU8DYYeoM/NNlp7J8CKt+
 9fbdUypfHhXgdXbUrZnkSXVFb1dktH7GEWuySYFQfYpOKArN6WVGPsNFYYG27LMlZ11Z
 5+Y/G7rlEVbR8j620DfjEl4njX6+i+PQSe6OrQLkhGwd0KmwX+iI8Ux1FzMvClgUGmZz
 /7Q6CE3PeuO/tiLGR3+VyA1VV4dV9I5y5R6Iy/5/5sPQHRJKq+krgftqrUeQo6Ot60jx
 BTPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796090501; x=1796695301;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HINPineEhtUY/pG1IH/xGx92ZUytyZMpH/higBSrK1M=;
 b=BUCaxzcqzryXH51TFYbutU/xYJuWHLWCknQwQNVnQ1nMnbMIIYoza9yzC1PAt/atOv
 KitFI94J5sAcOQDCT7MVWeutR6xHx/D3Fn2oyeJ/pKiHxBUOzPLiO5VMlD02jerKVG0O
 jtOrtjwo1wydgIihvfZXvcCs3r6L58Znm7ys1OwyMC03yf0iwClbRAidAR48imq8+TzX
 DCcHexcWN1c0bRg+ycpQEFky8lTf97rp3TMrFzzc2mcXMOd6JhjZ5R07bWyKrGycLGzI
 +SH7fPkkxQgtOLxbhleI09BXAzgjmd6XBBCAWxSn4ffin+7y9SpXuALUhB9Z/0l8iSgJ
 Wr7Q==
X-Gm-Message-State: APuU4Z8qh7N2dcfB84KAMsP13RqohLrJn6DVPT0QHzFfxX8cVydkKIVU
 kO/dEeh+Z/0bnGNWrNtmPt92GHdTVxBtSUPl928LC3vWi7VhaRC+KmUGtN+box/s
X-Gm-Gg: AZFdTZeKZWWomljPVXXQvPlM7kJ/TgxpmhKAzM3s2RxRLlPiMWHeX5HFSQiMAoPz3/7
 GUXXQ5QSXVk75IHF/zgbbukhQ3AsIFir4ooq2EXWWvugWoO+a5RkAxie6wY5MzlH/9OqdbIAWTv
 WnLpEyvQHUAHyaBcMZQqFcMlpwii1aqXeXQ4LybedcGKJcCHMlfVBs3ZmUpC9a6PB++0YeYc7mo
 8OUKguMMF5jxvU3kIZmP0la2UOWSGa9kqvhS+5OsfeOYEzRGPKmngtLzeDMhuew+ZMDOZhrwqnW
 bDNCvJzQa439eFAN34Gqefz2Ywhyd87AgJ99UtN3CKFEV1ujDHyKrNqYVmp8/9rkOJIOMRZSEkm
 /OnRVmZij6wj1+wI+J3ly55eU51aCeY5ZDJdUf1imLY3kLG68o+OeeC1tdd6Z7Kkng9OsVFoll6
 NrpideAoD6CHcMMr4yWJhCq0Sr4rTQrPfx6hJgLbzJidZeOSQZg7phmGTD2+3ASrbAZxzICH3hO
 UXVyexE8pF2Bibw4d01fdx23svzjO/8J/LF4tT3g8i7lhSqlnx/N8J4i9MnJ6B61bBukrc1yfna
 d0DlmIKir+xYg+moyF31pr4jyYMDipabSdHiIqBkLPZXhO+qyHWvGbgNzK5NM61B69O3Mspv7EK
 JwwOsv1V5cZR6UECCrCZRqrsVZjbdlf148KVfFER0AxD5p1uIkP6y3VyBtz26LUHxmzU/3vAyp3
 8U4UnIPV9Uf6kmQ7erfUUlxt3nUfR+a3j9wDp5BHUb9G8IGorGkEAWeIi0vYf5plxVga7TzjCGk
 RNF
X-Received: by 2002:a05:6820:1383:b0:71b:c1a8:c8ba with SMTP id
 006d021491bc7-71bc1a9278emr2543985eaf.80.1796090501107; 
 Mon, 30 Nov 2026 18:01:41 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5ebdc0bbsm29226316fac.6.2026.11.30.18.01.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 18:01:40 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 18:59:40 -0700
Message-ID: <20261201020116.1873731-15-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-decorator: bump to version 5.3.2
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Andrey Smirnov <andrew.smirnov@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>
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
 package/python-decorator/python-decorator.hash | 4 ++--
 package/python-decorator/python-decorator.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-decorator/python-decorator.hash b/package/python-decorator/python-decorator.hash
index 381bb25461..80aa4a98d4 100644
--- a/package/python-decorator/python-decorator.hash
+++ b/package/python-decorator/python-decorator.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/decorator/json
-md5  4819314052ad95cfe8869f7d029200f0  decorator-5.3.1.tar.gz
-sha256  4cbcdd55a6efadb9dbea26b858f4fb3264567b52d69ca0d25b721b553f60ea82  decorator-5.3.1.tar.gz
+md5  f74c811566be24effb24ae42a1c98632  decorator-5.3.2.tar.gz
+sha256  d9883f1b8259e3bfc42565d0bc6fdc760012008552aa449f75efd2d48319b82b  decorator-5.3.2.tar.gz
 # Locally computed sha256 checksums
 sha256  bd12cc51405c10872497c10ca21601f1d4abc50496595cc89e89ab5dad24fb62  LICENSE.txt
diff --git a/package/python-decorator/python-decorator.mk b/package/python-decorator/python-decorator.mk
index ec6a1fef9c..f0cf434d58 100644
--- a/package/python-decorator/python-decorator.mk
+++ b/package/python-decorator/python-decorator.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_DECORATOR_VERSION = 5.3.1
+PYTHON_DECORATOR_VERSION = 5.3.2
 PYTHON_DECORATOR_SOURCE = decorator-$(PYTHON_DECORATOR_VERSION).tar.gz
-PYTHON_DECORATOR_SITE = https://files.pythonhosted.org/packages/60/8b/32f9823da46cde7df2087faa08cd98d01b908f8dcab982cdba9c84e85355
+PYTHON_DECORATOR_SITE = https://files.pythonhosted.org/packages/4e/a2/dc08c667e7e51cb035ffab38ae98d7d0f249092591130db4f67dc26b0021
 PYTHON_DECORATOR_LICENSE = BSD-2-Clause
 PYTHON_DECORATOR_LICENSE_FILES = LICENSE.txt
 PYTHON_DECORATOR_CPE_ID_VENDOR = python
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
