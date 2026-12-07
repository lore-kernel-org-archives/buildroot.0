Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73D65606A335
	for <buildroot@archiver.kernel.org>; Mon,  7 Dec 2026 19:40:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=W6jB5KKt;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=bZVdn7MP
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 76C51405A9;
	Mon,  7 Dec 2026 19:40:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vnCWykKepiYn; Mon,  7 Dec 2026 19:40:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8A15040525
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796672431;
	b=eE9QbEff5in5toFNY0Lrl95ZygxC/3pwIi/0vCiV/GnMr0VpNCp0rp0hgqnz8Jjkodbg
	 CrzB2DDknu3TJQRzlUx1Vrp3J8Uy2bsUB8pTMIXGdLBCnU0I2+8IwtuCZefq+7RwgGpVZ
	 mYDyADCQS++LXJokszIl6s/9Iw3mGjmNNIarXp2k1xPmd0kE9YxuWjLv1jfgAGu2cCPLe
	 FzPihGCWFz6ti2fYoR9c9d7ehxSP1p0kU8SSZ46EVURNjOS9ExtKxyZzhcq+jD0rcSHIm
	 UDSMjy019dqegXUnvHUmckGtGJlM0M8VuneEzt8MrpFwn1Tl6XrxFTUGqg/C/yEe8Zw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796672431;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=vUhRSwxsRaINcVtI55ZpGwz8xQ2yZ3lUYEKs6cuQEOA=;
	b=PabZplaGRXUzJx2iTRUa8Be7ID4fkYsAp6EvaY1JPiZsrdCEqPr2Mds908t3zBGF2psq
	 iDMawzMYAO+bm+kTXKPHUbBsxMPZ6N2yFLz56jeBVxfhzruS+n8Up3VnOH8SPgn3NcRO7
	 4CVHlDR2gJ06EXF2fcTLsJM1PWZeRaBCdvYFny6g/HV0L5yG8evZvHRUv/Y+4Al8RQNMN
	 gRl+WgArmNbZTPbkjFSoB5DzXn6CWx+FNgvpa1g8f2RWi6GM78S2pSe6c93j633CjT+mM
	 On6J/hWKlmkB6mosLyhFLzrpmIPpwtt/LFdCzm0gfvkeY9n1sCV4mdjWQ4zWJJkHywA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796672431;
	bh=vUhRSwxsRaINcVtI55ZpGwz8xQ2yZ3lUYEKs6cuQEOA=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=W6jB5KKt8qjcVx89P1ejszkYX6BmkLIsag43Hj4RRDX/bT+G8cJ8hBIuMNfquGD15
	 tjqp4HJZLIFl+ucjWnsgctyOjkHYEkHZgyvTTEau/0Qw0l6Kz9h1p20u3PkAREmwgv
	 wYDmDJivXNNTQeRyFjdzBWnjozK67ttsJsbuy50gK9VeZYPxwHtofh4QbU2JoFJIna
	 hP7EawC/+zWUURd83nC5hzq1UJRGYFhLLzkzzHqSrXOwB6dLs+rbWe39fjl/wzWXLU
	 r7YHg+uGQM7ib+jDIzIBYL54IlTFEHmdPWDkzzyMtYfDjM4LCDNmHCEWPzh1wQgwBR
	 6sD8GHG+suGyA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8A15040525;
	Mon,  7 Dec 2026 19:40:31 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id D8236372
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 19:40:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id BD81480DCC
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 19:40:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id E7MMKzZOqnR6 for <buildroot@buildroot.org>;
 Mon,  7 Dec 2026 19:40:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 30A9280DCA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256
 header.s=kas202611250045 header.b=bZVdn7MP
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 30A9280DCA
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 19:40:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1796672423;
 bh=0yGaLBQ/bVqUmuFCXINoIs+AsOjiLNNhOhuackEwpFE=;
 h=From:To:Subject:Date:From;
 b=bZVdn7MPT9KVFOg45qTNzoWff25z3Sbxxd7KQq1V0u+eR9o81kaSpgccAUqubxCB5
 82O/bQD7bFrXylDO82f1hQdzfod6BF6rd4o9+dmaKWf3r6VYooHNGcc+ZQq1XVxh+e
 nhXwrtyCQPel2Wi9U1Vb0q4NsHVF1u/M6XkcHCEcxB9cOn44WA1KHscIVR/sC0JV3+
 2IG3gR3M/fJnhWzXiSz31AXonG3hzjs0HD509m3gSlb/YV7/M+xdyCR9bQKjIaSxC6
 18hzXdThA8aEOWEd5Je+1vkqidVCnNLRajSGg58Jz1rxvnD23cjJZclNh7IoQkEz6y
 PF0zvf5SJAJog==
X-KAS-Sym: v3:f51bdf72230551df:bA+W9IxWJzK7CECPq2JmjZTtl6eOiARtv46f76X5/0adm
 sqgZ7GNSyVOQ3EpFiYkcFp+pCEUiG7Q7xGdJw03oFxx3K54Z7O+S4hyREiInJY7n6KKf1l5cjjo
 diropouiKM1UUpp+M3w/hLLo1+5n/+qZOonWxvl23wqeeSG3Wcm1CHSMKWX5sFCSLiLjSej4Rwf
 Wq/Igb7ZSvOz+jhxNi2y9v0GwIiuE+h5UaXbr7L1YpRGhP0O5/RPfaMomTfxVwSz+l4ZVeiJnWu
 8O4XwXVHNYoNqqpbDkqWAcSYAJAv0k9znAON3QOWzjRacBpPrUD3wVMiHGsWfbjQpSphABLw==:
 lJrLt1K94hhAI01xHfCVnnvcTMM9YOtb5zM19RTwYB/hpkDuJEomScv7YsmrFBc8DRR6t0/vrgP
 aN2Z8X/2c8+iAs1UHY5vFxZANCJpzRcVCb3t4oaneDikqvNukhyHNIKJTOnnJe4wkc/ao47PSwa
 YD6OV+uafzrXVkPHjfQ/49nqIqBdMJGvqr37T3cI7JZ6A++/oqqqMPbjtvsX/35HB5M5oLDCqi0
 QWkLic2GlHDpc4k1IEG47UCqZrS3WBhpdczNCPATn1aa3ocZYnvEUrK8V1mhLpb/pHibgC2UKxR
 flrG/387Rj3XxuYVHP9d2mNt/I1wtbJhxrDQv1kacWxX+A1dNdUSU6QxZHVOudOaTQRZmVr0WfJ
 MCSLFTzqObAYliDa59jGr2WzyxrDAPKtMtqI+/mJAUgQeqCNHOz9fSeg2dhs2QtL+RjOw6g0PmK
 30M9O9fyPqnxVLRy8CsbewJsDyZwZNP+jqofTyXynWfL4WqtkLi0Jdp5mCtVQH6UKycm8GKWned
 DyM9SLVDIiC8XbcqsWB3bChd47v+KEKeux81GjdGwKOaUl0DoSdiyt2a+TqgPTiJnS1TZcZf8Ea
 uLg=
Received: from fli4l.lan.fli4l (p54a1b1f7.dip0.t-ipconnect.de [84.161.177.247])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 9213AA4C5CC2
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 20:40:23 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:47240)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xaeZS-000000007Vp-3sSu
 for buildroot@buildroot.org; Mon, 07 Dec 2026 20:40:22 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Mon,  7 Dec 2026 20:40:22 +0100
Message-ID: <20261207194022.67633-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: --
Subject: [Buildroot] [PATCH 1/1] {linux, linux-headers}: bump 7.3.x, 6.18.x,
 6.12.x, 6.6.x, 6.1.x series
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Update the latest kernel releases to:
 - 7.3.7 -> 7.3.8
 - 6.18.66 -> 6.18.67
 - 6.12.120 -> 6.12.121
 - 6.6.163 -> 6.6.164
 - 6.1.193 -> 6.1.194

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
 linux/{6.1.193 => 6.1.194}                   |  0
 linux/{6.12.120 => 6.12.121}                 |  0
 linux/{6.18.66 => 6.18.67}                   |  0
 linux/{6.6.163 => 6.6.164}                   |  0
 linux/{7.3.7 => 7.3.8}                       |  0
 linux/Config.in                              | 10 +++++-----
 linux/before-6.17/linux.hash                 |  6 +++---
 linux/from-6.17/linux.hash                   |  4 ++--
 package/linux-headers/{6.1.193 => 6.1.194}   |  0
 package/linux-headers/{6.12.120 => 6.12.121} |  0
 package/linux-headers/{6.18.66 => 6.18.67}   |  0
 package/linux-headers/{6.6.163 => 6.6.164}   |  0
 package/linux-headers/{7.3.7 => 7.3.8}       |  0
 package/linux-headers/Config.in.host         | 10 +++++-----
 14 files changed, 15 insertions(+), 15 deletions(-)
 rename linux/{6.1.193 => 6.1.194} (100%)
 rename linux/{6.12.120 => 6.12.121} (100%)
 rename linux/{6.18.66 => 6.18.67} (100%)
 rename linux/{6.6.163 => 6.6.164} (100%)
 rename linux/{7.3.7 => 7.3.8} (100%)
 rename package/linux-headers/{6.1.193 => 6.1.194} (100%)
 rename package/linux-headers/{6.12.120 => 6.12.121} (100%)
 rename package/linux-headers/{6.18.66 => 6.18.67} (100%)
 rename package/linux-headers/{6.6.163 => 6.6.164} (100%)
 rename package/linux-headers/{7.3.7 => 7.3.8} (100%)

diff --git a/linux/6.1.193 b/linux/6.1.194
similarity index 100%
rename from linux/6.1.193
rename to linux/6.1.194
diff --git a/linux/6.12.120 b/linux/6.12.121
similarity index 100%
rename from linux/6.12.120
rename to linux/6.12.121
diff --git a/linux/6.18.66 b/linux/6.18.67
similarity index 100%
rename from linux/6.18.66
rename to linux/6.18.67
diff --git a/linux/6.6.163 b/linux/6.6.164
similarity index 100%
rename from linux/6.6.163
rename to linux/6.6.164
diff --git a/linux/7.3.7 b/linux/7.3.8
similarity index 100%
rename from linux/7.3.7
rename to linux/7.3.8
diff --git a/linux/Config.in b/linux/Config.in
index 8a51157adf..f97dd3c7ea 100644
--- a/linux/Config.in
+++ b/linux/Config.in
@@ -169,11 +169,11 @@ config BR2_LINUX_KERNEL_CUSTOM_REPO_GIT_SUBMODULES
 
 config BR2_LINUX_KERNEL_VERSION
 	string
-	default "7.3.7" if BR2_LINUX_KERNEL_LATEST_VERSION
-	default "6.18.66" if BR2_LINUX_KERNEL_LATEST_6_18
-	default "6.12.120" if BR2_LINUX_KERNEL_LATEST_6_12
-	default "6.6.163" if BR2_LINUX_KERNEL_LATEST_6_6
-	default "6.1.193" if BR2_LINUX_KERNEL_LATEST_6_1
+	default "7.3.8" if BR2_LINUX_KERNEL_LATEST_VERSION
+	default "6.18.67" if BR2_LINUX_KERNEL_LATEST_6_18
+	default "6.12.121" if BR2_LINUX_KERNEL_LATEST_6_12
+	default "6.6.164" if BR2_LINUX_KERNEL_LATEST_6_6
+	default "6.1.194" if BR2_LINUX_KERNEL_LATEST_6_1
 	default "5.15.227" if BR2_LINUX_KERNEL_LATEST_5_15
 	default "5.10.276" if BR2_LINUX_KERNEL_LATEST_5_10
 	default "6.12.114-cip34" if BR2_LINUX_KERNEL_LATEST_CIP_VERSION
diff --git a/linux/before-6.17/linux.hash b/linux/before-6.17/linux.hash
index 452493471c..9b98c36b59 100644
--- a/linux/before-6.17/linux.hash
+++ b/linux/before-6.17/linux.hash
@@ -1,7 +1,7 @@
 # From https://www.kernel.org/pub/linux/kernel/v6.x/sha256sums.asc
-sha256  00cef364529fbbb19aa0b69b28292af615d60d395caff411c76c753e3292ac24  linux-6.12.120.tar.xz
-sha256  08ca57ee614714958ffc6aa6451e34fb96fc398001e7e16ff7fc6dbfccb94688  linux-6.6.163.tar.xz
-sha256  e47276bbbc8aa191c5421ff2f6e0da87e25073042bc242e4afb1e53ab4ddcd80  linux-6.1.193.tar.xz
+sha256  7b2d2012e6ec4014dd5c4762100e110bc48ee03852ca687afde8a21e85d62608  linux-6.12.121.tar.xz
+sha256  ec336ffa3bea57563b6ef880f7b2c4fa34b1ecb3e99a0fa5c70e2f5091111aa9  linux-6.6.164.tar.xz
+sha256  d89a1bde5bb55bd15cb2a25403b71b16f34df137108280469c69323ba3ab155b  linux-6.1.194.tar.xz
 # Locally computed
 sha256  c4c21ee6722dd5d6a199099e5e68e2f0ef002c34e6e23ac0aa7ce92ba7710a8d  linux-cip-6.12.114-cip34.tar.gz
 
diff --git a/linux/from-6.17/linux.hash b/linux/from-6.17/linux.hash
index 11357fea5c..739f512381 100644
--- a/linux/from-6.17/linux.hash
+++ b/linux/from-6.17/linux.hash
@@ -1,8 +1,8 @@
 # From https://www.kernel.org/pub/linux/kernel/v7.x/sha256sums.asc
-sha256  c4cbb90c12f90d59e49320b9ab0b5e7b7de0c15dd56ede5bc0c81ba16b30e59d  linux-7.3.7.tar.xz
+sha256  92e118f37ec9971bb20f91144cc5907fac4af7899f60109681ce2462e0e22eec  linux-7.3.8.tar.xz
 
 # From https://www.kernel.org/pub/linux/kernel/v6.x/sha256sums.asc
-sha256  ec20b4abccab56c0656ae93aa869d650b3436edb6a88cf557b66fb44911811a9  linux-6.18.66.tar.xz
+sha256  5101aecb9198c8153f6915b5f5186333b8e5f01b7f19ae465f39c14dc3a0a54c  linux-6.18.67.tar.xz
 
 # Licenses hashes
 sha256  fb5a425bd3b3cd6071a3a9aff9909a859e7c1158d54d32e07658398cd67eb6a0  COPYING
diff --git a/package/linux-headers/6.1.193 b/package/linux-headers/6.1.194
similarity index 100%
rename from package/linux-headers/6.1.193
rename to package/linux-headers/6.1.194
diff --git a/package/linux-headers/6.12.120 b/package/linux-headers/6.12.121
similarity index 100%
rename from package/linux-headers/6.12.120
rename to package/linux-headers/6.12.121
diff --git a/package/linux-headers/6.18.66 b/package/linux-headers/6.18.67
similarity index 100%
rename from package/linux-headers/6.18.66
rename to package/linux-headers/6.18.67
diff --git a/package/linux-headers/6.6.163 b/package/linux-headers/6.6.164
similarity index 100%
rename from package/linux-headers/6.6.163
rename to package/linux-headers/6.6.164
diff --git a/package/linux-headers/7.3.7 b/package/linux-headers/7.3.8
similarity index 100%
rename from package/linux-headers/7.3.7
rename to package/linux-headers/7.3.8
diff --git a/package/linux-headers/Config.in.host b/package/linux-headers/Config.in.host
index ee40c95208..25356d1a3b 100644
--- a/package/linux-headers/Config.in.host
+++ b/package/linux-headers/Config.in.host
@@ -466,11 +466,11 @@ endchoice
 
 config BR2_DEFAULT_KERNEL_HEADERS
 	string
-	default "6.1.193"	if BR2_KERNEL_HEADERS_6_1
-	default "6.6.163"	if BR2_KERNEL_HEADERS_6_6
-	default "6.12.120"	if BR2_KERNEL_HEADERS_6_12
-	default "6.18.66"	if BR2_KERNEL_HEADERS_6_18
-	default "7.3.7"		if BR2_KERNEL_HEADERS_7_3
+	default "6.1.194"	if BR2_KERNEL_HEADERS_6_1
+	default "6.6.164"	if BR2_KERNEL_HEADERS_6_6
+	default "6.12.121"	if BR2_KERNEL_HEADERS_6_12
+	default "6.18.67"	if BR2_KERNEL_HEADERS_6_18
+	default "7.3.8"		if BR2_KERNEL_HEADERS_7_3
 	default BR2_DEFAULT_KERNEL_VERSION if BR2_KERNEL_HEADERS_VERSION
 	default "custom"	if BR2_KERNEL_HEADERS_CUSTOM_TARBALL
 	default BR2_KERNEL_HEADERS_CUSTOM_REPO_VERSION \
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
