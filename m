Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97284606A31A
	for <buildroot@archiver.kernel.org>; Sun, 20 Dec 2026 19:58:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=U1nhcUAm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=cHohnHh5
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 708D460615;
	Sun, 20 Dec 2026 19:58:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bWZrfCdVDufS; Sun, 20 Dec 2026 19:58:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EA8E76061C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797796692;
	b=eHgghnC5tLKnDBNUq52wQOEsLsH5umB2jWyWwd1w+XcATo4QhqgW1uaQtpT4hO7amFtZ
	 kwwoWeThxRMIzftZbubHx8lchVCjGeEKmB0V7KemTcfhGJNlBl98v8MvBHb8WJKtdwv/r
	 1p7YZ8u+MOiDBAH756KLWhZJXwIC2lFg1wXOCGvKitxc5OxlEYZ8cs33hxr/zkNyZlpKC
	 NuJfh8yIXASWrJTwMeqano2GdhLKYuUgQFlfOuJ2N/3nblR5iAjYKhMvqrBXCNh/18Ncq
	 Z9bdYBPAXWvYdbIRLEuTnn+kt8XYlHBMTsHb7Z6iedpwXhaw4BQmLJGlRHwItAsmARA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797796692;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Gmem+ou+mjLeyCqpcXyTu9+cweTP58cUSG0jRTqmuk8=;
	b=QAZFwr9OaKGo3KXrEPD6rZAfGWeYouQ5LovKXrWTqy62f5DE0e2m6Amq55OZhz+gZt0L
	 wYTywe7eq9Vz60bMvjNHuI/I4P3YCcdMIwxRViTEh3ByyK98xLEee1Wbiycn/zhDaidkh
	 pemRZjdo7aHC49gBgSI2g2uf6PVn8zjraYfVfd4IvHBHDDtLU9ejYOg2KisWX5Vep6nst
	 0XTMS2d6y87NYrvPLyvRc6N0B/5k4Ozm2lHeXoF4YQCc+URpnc8ijtQtl21VwOjSnZ0k+
	 pgMCbMd/L0IMbakTAZzpeDeX9gzfayj+RVQZUX5FavxwLqsJGIkuBQ5UsXhjMtnNFsQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797796692;
	bh=Gmem+ou+mjLeyCqpcXyTu9+cweTP58cUSG0jRTqmuk8=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=U1nhcUAmkYiJZbFXsnZN0NRgMo3HY7cZWslEU2QEgYZgU6Zh/1W8mnD5Gh3JH+iPN
	 OM4pf1YM72qurjsPDZKbDGPQpkSCJzYx1hIGArz84Xr1hLMSzGxvUR8twjpJAULXL3
	 YbPVMp04z22GLK3F9O8nvjQ17LhTBCthuIIXAxyAt90mPVVWbpPViaBZRls7eXdJxz
	 UFMPpYSAOBWKJU6kcoT49Z6KKNkwG6CiW8PmuyIxSfNOzNxRTFcofLBd86ya2uNqeq
	 sqwWYWE7k8knHj1fisDYMDy2bJVuYnx4DTnx9c9T0Ko6GiPvPrRHYfqMolyY5F6OJE
	 gOP6AMbk5+OEg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id EA8E76061C;
	Sun, 20 Dec 2026 19:58:11 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 4A9BBD32
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 19:58:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 30F6E403B4
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 19:58:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id T3pxL4rBFuZ6 for <buildroot@buildroot.org>;
 Sun, 20 Dec 2026 19:58:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9927E40346
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256
 header.s=kas202611250045 header.b=cHohnHh5
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 9927E40346
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 19:58:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1797796686;
 bh=jimZTz8cBMmbGUvEe2bmNX6wWaq11Sbrv4HV6PmOYTc=;
 h=From:To:Subject:Date:From;
 b=cHohnHh5E+nIH5oTZSCb8dr1VSiEZc6GG8QgCx6dw0hlwEVYTiEwEaCXASp5+utqu
 iQQZknra9sbgPIByTsdXvNmwMjgIVGZ1B2D393zg8aGQ3/Z8tMVTKkdeLdA7DgvEQg
 OXX1WdyFzcPMTxnQzq152+U2CWBJ6WeYTEdLH5H8gSYCE1hdxgvwje/7+BiPUyIeaZ
 TJiKnDvmMmAub3T/htVkqMATyxke1hNDS+ePShWNmtjr6eRxZjUs9kNAGPjd5uwEFL
 8vplpNj++EpYm3MPiVIhE5mAWxuDd67FZrLNzbIsC/wug8tRJ3ff+ms0TdLbsz0M5y
 N0SQ8ZRShgHEQ==
X-KAS-Sym: v3:f51bdf72230551df:nTg/RQHOHwn6mdwggonx5lK8BXlRzbYEreE1Pu8bVT4u/
 Box3Ez5mN2vQC/ctTyFwJ21Gnzm2fRjAD3fdtxP3RoKWsZJ5mXEtsAh9XmAHlEFpN9c9500/rTj
 rVSfBeXONVGoDGvdXdx5Tg2w9C4ZQ/N5/+P6vVVUeOEnGBRZHMeoFY7dc5uOhWup60CQUgm35Tj
 SgebLhn8UwSMhgCrsnUUmzPv+BZfmEBINuVNnueebdd94bB3KvHGVp8xOfagpBBuuOhwHLkeL6x
 50FelJ6k4OfaGo1ThZ0NPeZnUK5X6e6iet3u56wQdJlztNxV/uoCv0US1BQQCtnzOV6exZrg==:
 AJowaV+xaQYd0HuZQ0fiiRyJPXYl0owobhV6otK8ylVmorIUjaRv03SsScR6FbcxMhebSsSKgGe
 t9Nqxxd/FMWsAgojW72ezeX6ZPfdEGWiqVhCNYnNPWjAmXdCQLGgHQoXsyNy6i+WKRPRAjEaMn9
 DgJUVth9N1ok013La3n4wqd4QnqROZOKWTEFsEY4U08zgP7vlqrNXgVR1GCW7ldyMgJec3YTd18
 RpSM40Q5v7vSeTp5KEDYG8j+NARtjT1LQDWtadS3K3oV75LEF02D4ro6SR92aKh394675+kNaav
 nHsIdSXP1PlQfqnBj1sBr01lSX0Twx/pVFeBMFIxlRuQ23WINskLdU3lZWwjZqYefCUQNUytS1Y
 Mds4qD53Hesid/nQUdh0pXz1obG3azWJXLWUODrbBbLle3zIpXXMR+K4DIG6zgZgKjnc/eL/CjA
 xXJhrlAugYN8AKCG37wvuZ3ttBtc6ENMiZyAPR340zs0pUcSis9EDnUu0HAItu2dLFKZUnh53yi
 X0KIns2juEcnOvVLZPqd7sGv3H8JNyjWUwNS9jMrdv9Bvt1vI6Wy+k16TixeJ6QWpFA77f9WiwC
 3+4N
Received: from fli4l.lan.fli4l (p54a1b1f3.dip0.t-ipconnect.de [84.161.177.243])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 3B09AA4C25B4
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 20:58:06 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:57530)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xfN2k-000000003fY-0WcG
 for buildroot@buildroot.org; Sun, 20 Dec 2026 20:58:05 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Sun, 20 Dec 2026 20:58:05 +0100
Message-ID: <20261220195805.338034-1-bernd@kuhls.net>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Update the latest kernel releases to:
 - 7.3.9 -> 7.3.10
 - 6.18.68 -> 6.18.69
 - 6.12.122 -> 6.12.123
 - 6.6.165 -> 6.6.166
 - 6.1.195 -> 6.1.196

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
 linux/{6.1.195 => 6.1.196}                   |  0
 linux/{6.12.122 => 6.12.123}                 |  0
 linux/{6.18.68 => 6.18.69}                   |  0
 linux/{6.6.165 => 6.6.166}                   |  0
 linux/{7.3.9 => 7.3.10}                      |  0
 linux/Config.in                              | 10 +++++-----
 linux/before-6.17/linux.hash                 |  6 +++---
 linux/from-6.17/linux.hash                   |  4 ++--
 package/linux-headers/{6.1.195 => 6.1.196}   |  0
 package/linux-headers/{6.12.122 => 6.12.123} |  0
 package/linux-headers/{6.18.68 => 6.18.69}   |  0
 package/linux-headers/{6.6.165 => 6.6.166}   |  0
 package/linux-headers/{7.3.9 => 7.3.10}      |  0
 package/linux-headers/Config.in.host         | 10 +++++-----
 14 files changed, 15 insertions(+), 15 deletions(-)
 rename linux/{6.1.195 => 6.1.196} (100%)
 rename linux/{6.12.122 => 6.12.123} (100%)
 rename linux/{6.18.68 => 6.18.69} (100%)
 rename linux/{6.6.165 => 6.6.166} (100%)
 rename linux/{7.3.9 => 7.3.10} (100%)
 rename package/linux-headers/{6.1.195 => 6.1.196} (100%)
 rename package/linux-headers/{6.12.122 => 6.12.123} (100%)
 rename package/linux-headers/{6.18.68 => 6.18.69} (100%)
 rename package/linux-headers/{6.6.165 => 6.6.166} (100%)
 rename package/linux-headers/{7.3.9 => 7.3.10} (100%)

diff --git a/linux/6.1.195 b/linux/6.1.196
similarity index 100%
rename from linux/6.1.195
rename to linux/6.1.196
diff --git a/linux/6.12.122 b/linux/6.12.123
similarity index 100%
rename from linux/6.12.122
rename to linux/6.12.123
diff --git a/linux/6.18.68 b/linux/6.18.69
similarity index 100%
rename from linux/6.18.68
rename to linux/6.18.69
diff --git a/linux/6.6.165 b/linux/6.6.166
similarity index 100%
rename from linux/6.6.165
rename to linux/6.6.166
diff --git a/linux/7.3.9 b/linux/7.3.10
similarity index 100%
rename from linux/7.3.9
rename to linux/7.3.10
diff --git a/linux/Config.in b/linux/Config.in
index 8e3d5ea5e1..34007fcc95 100644
--- a/linux/Config.in
+++ b/linux/Config.in
@@ -169,11 +169,11 @@ config BR2_LINUX_KERNEL_CUSTOM_REPO_GIT_SUBMODULES
 
 config BR2_LINUX_KERNEL_VERSION
 	string
-	default "7.3.9" if BR2_LINUX_KERNEL_LATEST_VERSION
-	default "6.18.68" if BR2_LINUX_KERNEL_LATEST_6_18
-	default "6.12.122" if BR2_LINUX_KERNEL_LATEST_6_12
-	default "6.6.165" if BR2_LINUX_KERNEL_LATEST_6_6
-	default "6.1.195" if BR2_LINUX_KERNEL_LATEST_6_1
+	default "7.3.10" if BR2_LINUX_KERNEL_LATEST_VERSION
+	default "6.18.69" if BR2_LINUX_KERNEL_LATEST_6_18
+	default "6.12.123" if BR2_LINUX_KERNEL_LATEST_6_12
+	default "6.6.166" if BR2_LINUX_KERNEL_LATEST_6_6
+	default "6.1.196" if BR2_LINUX_KERNEL_LATEST_6_1
 	default "5.15.227" if BR2_LINUX_KERNEL_LATEST_5_15
 	default "5.10.276" if BR2_LINUX_KERNEL_LATEST_5_10
 	default "6.12.114-cip34" if BR2_LINUX_KERNEL_LATEST_CIP_VERSION
diff --git a/linux/before-6.17/linux.hash b/linux/before-6.17/linux.hash
index 429e083ab7..80c772887a 100644
--- a/linux/before-6.17/linux.hash
+++ b/linux/before-6.17/linux.hash
@@ -1,7 +1,7 @@
 # From https://www.kernel.org/pub/linux/kernel/v6.x/sha256sums.asc
-sha256  9996dbb27157f37ead16b49d64fef540a5a49e87165aeb129dd088d1dfc18f3a  linux-6.12.122.tar.xz
-sha256  d843e7bf83dda952fd3630f3eca90130898c96727af8801eaf12b5b27d6b4d08  linux-6.6.165.tar.xz
-sha256  b0199736e06457d8d255956ddf57a7585cc875ec4d44745c6665a2ab9ab61a86  linux-6.1.195.tar.xz
+sha256  392e4f76ff9c70efabf4dc6d35ed340934b8b8c58e1c02fe8e19c53d842d37d5  linux-6.12.123.tar.xz
+sha256  b8711627ab54b5bb81f62125a1d811b935640822151b6fa4e9e2598142e974e8  linux-6.6.166.tar.xz
+sha256  b344a808ebdd09b5fe3395c21f26b11db7579f3d424e2688e49b75d93d202e5c  linux-6.1.196.tar.xz
 # Locally computed
 sha256  c4c21ee6722dd5d6a199099e5e68e2f0ef002c34e6e23ac0aa7ce92ba7710a8d  linux-cip-6.12.114-cip34.tar.gz
 
diff --git a/linux/from-6.17/linux.hash b/linux/from-6.17/linux.hash
index 93fa30facd..be274839f3 100644
--- a/linux/from-6.17/linux.hash
+++ b/linux/from-6.17/linux.hash
@@ -1,8 +1,8 @@
 # From https://www.kernel.org/pub/linux/kernel/v7.x/sha256sums.asc
-sha256  0b4e36affa68dcfe85fee4575e1760060fbf5d47b1794d63f9509c1a5dcc34ae  linux-7.3.9.tar.xz
+sha256  42d0e97a7573f377b98f372b69a71c4e7551c9694937917134f076d4961030a1  linux-7.3.10.tar.xz
 
 # From https://www.kernel.org/pub/linux/kernel/v6.x/sha256sums.asc
-sha256  9d7f704852de64d324b3583de3c639762895dfb4a00ef788a7109ac6591e340b  linux-6.18.68.tar.xz
+sha256  c69bc4aeda5eb41d8b150b2a019b9fdddffb6286c772ff6631a88c1f42c93a04  linux-6.18.69.tar.xz
 
 # Licenses hashes
 sha256  fb5a425bd3b3cd6071a3a9aff9909a859e7c1158d54d32e07658398cd67eb6a0  COPYING
diff --git a/package/linux-headers/6.1.195 b/package/linux-headers/6.1.196
similarity index 100%
rename from package/linux-headers/6.1.195
rename to package/linux-headers/6.1.196
diff --git a/package/linux-headers/6.12.122 b/package/linux-headers/6.12.123
similarity index 100%
rename from package/linux-headers/6.12.122
rename to package/linux-headers/6.12.123
diff --git a/package/linux-headers/6.18.68 b/package/linux-headers/6.18.69
similarity index 100%
rename from package/linux-headers/6.18.68
rename to package/linux-headers/6.18.69
diff --git a/package/linux-headers/6.6.165 b/package/linux-headers/6.6.166
similarity index 100%
rename from package/linux-headers/6.6.165
rename to package/linux-headers/6.6.166
diff --git a/package/linux-headers/7.3.9 b/package/linux-headers/7.3.10
similarity index 100%
rename from package/linux-headers/7.3.9
rename to package/linux-headers/7.3.10
diff --git a/package/linux-headers/Config.in.host b/package/linux-headers/Config.in.host
index 0b57ddda4a..89909eb06a 100644
--- a/package/linux-headers/Config.in.host
+++ b/package/linux-headers/Config.in.host
@@ -466,11 +466,11 @@ endchoice
 
 config BR2_DEFAULT_KERNEL_HEADERS
 	string
-	default "6.1.195"	if BR2_KERNEL_HEADERS_6_1
-	default "6.6.165"	if BR2_KERNEL_HEADERS_6_6
-	default "6.12.122"	if BR2_KERNEL_HEADERS_6_12
-	default "6.18.68"	if BR2_KERNEL_HEADERS_6_18
-	default "7.3.9"		if BR2_KERNEL_HEADERS_7_3
+	default "6.1.196"	if BR2_KERNEL_HEADERS_6_1
+	default "6.6.166"	if BR2_KERNEL_HEADERS_6_6
+	default "6.12.123"	if BR2_KERNEL_HEADERS_6_12
+	default "6.18.69"	if BR2_KERNEL_HEADERS_6_18
+	default "7.3.10"	if BR2_KERNEL_HEADERS_7_3
 	default BR2_DEFAULT_KERNEL_VERSION if BR2_KERNEL_HEADERS_VERSION
 	default "custom"	if BR2_KERNEL_HEADERS_CUSTOM_TARBALL
 	default BR2_KERNEL_HEADERS_CUSTOM_REPO_VERSION \
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
