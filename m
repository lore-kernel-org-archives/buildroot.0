Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E67A5606A31F
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 08:25:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=rOeCza/h;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=AS3G+PlO
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C3C0B60663;
	Thu, 31 Dec 2026 08:25:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id R0fRRXVogc4C; Thu, 31 Dec 2026 08:25:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org B95B260668
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798705500;
	b=kOga9tCLC4UAuaorWT5JcIPN28aPUfC+xI9yMJbeZI9gTYpNVTViT8ku6FbMFasRRFwq
	 UHVOVVXfVXHdEOsr8l8ahSBn2beP+VxZr2PfjemgYg2+TujVLwkHH32KtRmEvgv/XPbUE
	 yW7W7AGSVW637BWpZC4avh7fUrkfEReSbff+j+GlxhH+mgCXyNemxTfhr3CQMueIlyNaV
	 hgAba3x+V6HurZkArEIqMqIozGYhSmnMWMPks1vZEVX9O9FmPYGheUq2xTfl4FmdrDOoF
	 4GFRYvHVaDiIRlPes5eChMhXzGdflRUhzKCaMhTqEYrTJw7tFXwXkyfnfx8oIUsh60Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798705500;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=CWBLGPLjak4EESk6GzsAj1JorUBxIHmnBobye3dYpXU=;
	b=XlSBgJbyJ3wXHz2oCVhgMCDuqhKY4hTfLAwbXnJTkHIH8Xr6J0/kJOSv9iH5vWVlqodm
	 flEHF6XPaoQDuu0IodhUXmNq9yUu4yydeXZQHvHGboP8yK/uu2ScEzGYGhUYq7a16KHLH
	 fqhSrkM0FQiBgbVXrv1A2DhBYAaEWEzMDx+IT7ROnRwv8mamDXVqzKooMcXN5iLR0e3dl
	 Hk/XGJjqTXYtf36z7mIP6KPlntUEdjMYJuMUFRKj29q+M2tX/aMGEb0SnRQUdPzhHw+eg
	 BnHpq+5aOa3n0Z9VnCJjtQOWCTGho8Pg7Vvdz6hwuQBeS8g0OvfJIrGiquxastsq5Rw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798705500;
	bh=CWBLGPLjak4EESk6GzsAj1JorUBxIHmnBobye3dYpXU=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=rOeCza/hotz555CHFPhG7aom7QNE2y+APoMA28r8APGWpvCqnRkQBmvYXtWh13eKN
	 qybtmBu4s6hOJeT8cdFby42n88Od37KChU5E7ib2IZRJPam88kUVaHw4MbPZYpQdM+
	 D0seBBYXXXJNIlmQipuLop/OVnUtMj+ivt4qjAKlr+1h4/dPBKFrVjF1K1Mi7ZooK8
	 vwB5s6VLxumDUKK50/2/I1OkRtKkHV4I7Qfzb1MRsVy4BGe1Hksi8kuqhRr0UufA9p
	 lxkSWcg5zUHXEtGbd/pZH5w9sm8qEvDBiBUcpWhUqIPx4zDD/mNZTZyWYOIdyVWK7y
	 bP/AZi67jO2iQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B95B260668;
	Thu, 31 Dec 2026 08:25:00 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 87A7A3D9
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 08:24:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 785AD80AF9
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 08:24:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JJ0GH5aDDzcI for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 08:24:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 7ADB780AC2
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256
 header.s=kas202611250045 header.b=AS3G+PlO
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7ADB780AC2
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 08:24:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1798705458;
 bh=nBv+EGBe/zV0jghXR5fS98mxkR6LkdHyoS5l9XXJ4II=;
 h=From:To:Subject:Date:From;
 b=AS3G+PlOfNbx8sMz8vG7oNRT+zVn+EN1FFln2v5bV/S/++1JgezXSKT7CoQDMPkcu
 DuD+yb3WMtRSiXVvGHKsQimbtfVxnvOPUVTjnB16EYf6/dnCXryalfKdq+DP2i9itP
 v3OS6Z5QtFiiRkOa6s1wcBStLHAw3HtlwgyRu1b4MgKcEwMzLUbbtjSiZYZgpiweaw
 0ACwZ5Xn7XzN2z4RQE2oZd99VzRW+oI3igJ/MRQ6GvsoZ4DyLhprcf0styx+6xzy9y
 ZVolY6Rnxcag3OjSHmLl6WhCPhJtElMr135+CRWin/7fl3piS1cDVihaArlwc5Emdr
 YoC/OosrYrzWQ==
X-KAS-Sym: v3:f51bdf72230551df:p0M2urwCzrjz26a047iYzcpSxqYcgvwPo3nNSCwafarlx
 EII8/lnsMclOUkW+2K11F22Z0XPwn8K2B2VRYyd+DxiYSr9VzhKN5UmVlAPk5RtIg6GcerymIRP
 iuSMB+/Rcbh9T0nlZ6KGwLClM4oXmnGiS0BTFtY7RdHcSC0tfe+mrS3KWZCcKBFEgYZZVrp5kGp
 VXIZct9seAI89CpbVBfrzB4GiKc1hdYBHXp5dV++lAC8PStrQfj37jpJIpRZ4EecAY0Aylb6Mom
 2/PtCZWrYehnXhcnl+0dJ2bAM88BlUpMGhIp/kketI9TVbaS165IpxUbC2ktu5muXcyk863w==:
 3gUE8IgRcOpuLFnphNNLDpDjc2rI+7IGsGDcCXAkgXi2oBRSTU0OtTQg2iCmphGLn40+UCMnXEu
 zyjxXux9/ftwDiPIO7minmP0FGferBGeYfEup+z7oCNShsqZEULFdieQnJ4dRMjUSpcxbp6Psgi
 x8bSLOJMQHT3VHuR7L5TxDM04VoCoEVHsFDBsF0tdCRkmINtk2exfnWcuDc+8/NfxgYK7By1Sl1
 OxpJfnYGkyuidrrb+Xy9uvBuWT1F9vyFQ0WvpIvdfAq2fmY8Q/lt0YlGfQjfIbpy7FRmM8QLlZR
 LluQqDtyheHjgcY3Jv32Ru6GSUSxOygHeXLJhMh81iWJifo3AKEFxnQPWaN8V1LbniacGTp+Wim
 brP7fj+YwTfOw0AqfvloiXqjp9TS4iDDh1aA0rhoHEML5ZpnhZlqzYdquo3bbngau4y5I5zVoC2
 TznzVUYRX+NbdAwz2AcSCAvVGw/F6te22ePFHu7tSIVlEtRnqjWL+ugtP9o8LcVDZqYTn6o5qHb
 yKaaPqw4LPvTqQgcFDg7Z1y1ZQ7RwZ6+ySvIrvTEaqEBDc2zGYg/s/rkIcdtdZ8jqSqbAYLdAMF
 FGXF1w==
Received: from fli4l.lan.fli4l (p5b3a0e37.dip0.t-ipconnect.de [91.58.14.55])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 7FA05A4C0199
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 09:24:18 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:36484)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.4)
 (envelope-from <bernd@kuhls.net>) id 1xjBSL-000000002U4-3Vds
 for buildroot@buildroot.org; Thu, 31 Dec 2026 09:24:18 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Thu, 31 Dec 2026 09:24:17 +0100
Message-ID: <20261231082417.1183099-1-bernd@kuhls.net>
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
 - 7.3.10 -> 7.3.11
 - 6.18.70 -> 6.18.71
 - 6.12.123 -> 6.12.124
 - 6.6.166 -> 6.6.167
 - 6.1.196 -> 6.1.197

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
 linux/{6.1.196 => 6.1.197}                   |  0
 linux/{6.12.123 => 6.12.124}                 |  0
 linux/{6.18.70 => 6.18.71}                   |  0
 linux/{6.6.166 => 6.6.167}                   |  0
 linux/{7.3.10 => 7.3.11}                     |  0
 linux/Config.in                              | 10 +++++-----
 linux/before-6.17/linux.hash                 |  6 +++---
 linux/from-6.17/linux.hash                   |  4 ++--
 package/linux-headers/{6.1.196 => 6.1.197}   |  0
 package/linux-headers/{6.12.123 => 6.12.124} |  0
 package/linux-headers/{6.18.70 => 6.18.71}   |  0
 package/linux-headers/{6.6.166 => 6.6.167}   |  0
 package/linux-headers/{7.3.10 => 7.3.11}     |  0
 package/linux-headers/Config.in.host         | 10 +++++-----
 14 files changed, 15 insertions(+), 15 deletions(-)
 rename linux/{6.1.196 => 6.1.197} (100%)
 rename linux/{6.12.123 => 6.12.124} (100%)
 rename linux/{6.18.70 => 6.18.71} (100%)
 rename linux/{6.6.166 => 6.6.167} (100%)
 rename linux/{7.3.10 => 7.3.11} (100%)
 rename package/linux-headers/{6.1.196 => 6.1.197} (100%)
 rename package/linux-headers/{6.12.123 => 6.12.124} (100%)
 rename package/linux-headers/{6.18.70 => 6.18.71} (100%)
 rename package/linux-headers/{6.6.166 => 6.6.167} (100%)
 rename package/linux-headers/{7.3.10 => 7.3.11} (100%)

diff --git a/linux/6.1.196 b/linux/6.1.197
similarity index 100%
rename from linux/6.1.196
rename to linux/6.1.197
diff --git a/linux/6.12.123 b/linux/6.12.124
similarity index 100%
rename from linux/6.12.123
rename to linux/6.12.124
diff --git a/linux/6.18.70 b/linux/6.18.71
similarity index 100%
rename from linux/6.18.70
rename to linux/6.18.71
diff --git a/linux/6.6.166 b/linux/6.6.167
similarity index 100%
rename from linux/6.6.166
rename to linux/6.6.167
diff --git a/linux/7.3.10 b/linux/7.3.11
similarity index 100%
rename from linux/7.3.10
rename to linux/7.3.11
diff --git a/linux/Config.in b/linux/Config.in
index 51ccf36b8c..02bf744666 100644
--- a/linux/Config.in
+++ b/linux/Config.in
@@ -175,11 +175,11 @@ config BR2_LINUX_KERNEL_CUSTOM_REPO_GIT_SUBMODULES
 config BR2_LINUX_KERNEL_VERSION
 	string
 	default "7.4" if BR2_LINUX_KERNEL_LATEST_VERSION
-	default "7.3.10" if BR2_LINUX_KERNEL_LATEST_7_3
-	default "6.18.70" if BR2_LINUX_KERNEL_LATEST_6_18
-	default "6.12.123" if BR2_LINUX_KERNEL_LATEST_6_12
-	default "6.6.166" if BR2_LINUX_KERNEL_LATEST_6_6
-	default "6.1.196" if BR2_LINUX_KERNEL_LATEST_6_1
+	default "7.3.11" if BR2_LINUX_KERNEL_LATEST_7_3
+	default "6.18.71" if BR2_LINUX_KERNEL_LATEST_6_18
+	default "6.12.124" if BR2_LINUX_KERNEL_LATEST_6_12
+	default "6.6.167" if BR2_LINUX_KERNEL_LATEST_6_6
+	default "6.1.197" if BR2_LINUX_KERNEL_LATEST_6_1
 	default "5.15.227" if BR2_LINUX_KERNEL_LATEST_5_15
 	default "5.10.276" if BR2_LINUX_KERNEL_LATEST_5_10
 	default "6.12.114-cip34" if BR2_LINUX_KERNEL_LATEST_CIP_VERSION
diff --git a/linux/before-6.17/linux.hash b/linux/before-6.17/linux.hash
index 80c772887a..00a010d653 100644
--- a/linux/before-6.17/linux.hash
+++ b/linux/before-6.17/linux.hash
@@ -1,7 +1,7 @@
 # From https://www.kernel.org/pub/linux/kernel/v6.x/sha256sums.asc
-sha256  392e4f76ff9c70efabf4dc6d35ed340934b8b8c58e1c02fe8e19c53d842d37d5  linux-6.12.123.tar.xz
-sha256  b8711627ab54b5bb81f62125a1d811b935640822151b6fa4e9e2598142e974e8  linux-6.6.166.tar.xz
-sha256  b344a808ebdd09b5fe3395c21f26b11db7579f3d424e2688e49b75d93d202e5c  linux-6.1.196.tar.xz
+sha256  9340ed5ac6412fe91d735c62b09b202cd74bc6e430b5eabbfd3fd931fc707174  linux-6.12.124.tar.xz
+sha256  94a2885bbe3b5d7aa70936b3682bca0bb8d0012426d88a93bc517ab9cb431c29  linux-6.6.167.tar.xz
+sha256  bd44769b914564ff33dce472b8fd265b93fa30b88d4ddbc39d4a7c9275cbab27  linux-6.1.197.tar.xz
 # Locally computed
 sha256  c4c21ee6722dd5d6a199099e5e68e2f0ef002c34e6e23ac0aa7ce92ba7710a8d  linux-cip-6.12.114-cip34.tar.gz
 
diff --git a/linux/from-6.17/linux.hash b/linux/from-6.17/linux.hash
index 19e234575a..b82ab62301 100644
--- a/linux/from-6.17/linux.hash
+++ b/linux/from-6.17/linux.hash
@@ -1,9 +1,9 @@
 # From https://www.kernel.org/pub/linux/kernel/v7.x/sha256sums.asc
 sha256  59e4a4492710120c2bbbb4308a230137d40e5c3addfda656ef443153f02c5db6  linux-7.4.tar.xz
-sha256  42d0e97a7573f377b98f372b69a71c4e7551c9694937917134f076d4961030a1  linux-7.3.10.tar.xz
+sha256  8113b22d40f3b971283e134e5c666b3ad7f3874d9c1e9bbc0356ca3ff6cfc65e  linux-7.3.11.tar.xz
 
 # From https://www.kernel.org/pub/linux/kernel/v6.x/sha256sums.asc
-sha256  92226180b2aebb92a50e71842f84d94d032ac5bbca38adbb9fd975ddeba4c31c  linux-6.18.70.tar.xz
+sha256  d11c81147c62c5e79497a5b21c53e157cc76ffca768b677f52d8433664896536  linux-6.18.71.tar.xz
 
 # Licenses hashes
 sha256  fb5a425bd3b3cd6071a3a9aff9909a859e7c1158d54d32e07658398cd67eb6a0  COPYING
diff --git a/package/linux-headers/6.1.196 b/package/linux-headers/6.1.197
similarity index 100%
rename from package/linux-headers/6.1.196
rename to package/linux-headers/6.1.197
diff --git a/package/linux-headers/6.12.123 b/package/linux-headers/6.12.124
similarity index 100%
rename from package/linux-headers/6.12.123
rename to package/linux-headers/6.12.124
diff --git a/package/linux-headers/6.18.70 b/package/linux-headers/6.18.71
similarity index 100%
rename from package/linux-headers/6.18.70
rename to package/linux-headers/6.18.71
diff --git a/package/linux-headers/6.6.166 b/package/linux-headers/6.6.167
similarity index 100%
rename from package/linux-headers/6.6.166
rename to package/linux-headers/6.6.167
diff --git a/package/linux-headers/7.3.10 b/package/linux-headers/7.3.11
similarity index 100%
rename from package/linux-headers/7.3.10
rename to package/linux-headers/7.3.11
diff --git a/package/linux-headers/Config.in.host b/package/linux-headers/Config.in.host
index 1e60e06d68..9a9401dedd 100644
--- a/package/linux-headers/Config.in.host
+++ b/package/linux-headers/Config.in.host
@@ -474,11 +474,11 @@ endchoice
 
 config BR2_DEFAULT_KERNEL_HEADERS
 	string
-	default "6.1.196"	if BR2_KERNEL_HEADERS_6_1
-	default "6.6.166"	if BR2_KERNEL_HEADERS_6_6
-	default "6.12.123"	if BR2_KERNEL_HEADERS_6_12
-	default "6.18.70"	if BR2_KERNEL_HEADERS_6_18
-	default "7.3.10"	if BR2_KERNEL_HEADERS_7_3
+	default "6.1.197"	if BR2_KERNEL_HEADERS_6_1
+	default "6.6.167"	if BR2_KERNEL_HEADERS_6_6
+	default "6.12.124"	if BR2_KERNEL_HEADERS_6_12
+	default "6.18.71"	if BR2_KERNEL_HEADERS_6_18
+	default "7.3.11"	if BR2_KERNEL_HEADERS_7_3
 	default "7.4"		if BR2_KERNEL_HEADERS_7_4
 	default BR2_DEFAULT_KERNEL_VERSION if BR2_KERNEL_HEADERS_VERSION
 	default "custom"	if BR2_KERNEL_HEADERS_CUSTOM_TARBALL
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
