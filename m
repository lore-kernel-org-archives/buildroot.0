Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC44F606A339
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 07:44:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=bIXhwbex;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=WPyWiF8O
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 44327407C7;
	Tue,  1 Dec 2026 07:44:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MssDELo4qR84; Tue,  1 Dec 2026 07:44:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9007D407A1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796111043;
	b=DGbG3hPz/9n2hjdvWWBhwW/hLGX7RPUotcpKlRyme4e7RKRec2z8ra5JZ4XDiHGP0ue1
	 yz0ydD9elBIxJlY5CJsOOa86+QuEldm8VIqr+BHUtulWv1FV8kwEg5GI6n4FmnfqxKd3d
	 PKnAjsYiwBSOGIowIM3YcZrCmYfuotufypC/JwQ0txR2z5Kj/X5qKQj1MTAtn90O1rTAv
	 OktvJ67xQbtZI0pGZWuETwb6N+lVVCXE02gByD3h8Ne9AdFvwVG6FeQYZuLQ5B8+b4p1F
	 GtSXGavM3PcjHHY7VztL6fN66PwY1A0MTXa0n168cJyo3JOl0RVOEUqy3LDMNFB/J/g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796111043;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=436RM3p7cYPkKz2SnZ+KSqhhk6q9X5tjqvlcr+9rp4s=;
	b=IpVrwzUcXTcPe11PnCSWlFxv3xV2dXeQP6CazYpjFjaI1CKyQn+kNIf63PZDYOcjdBQh
	 UM6hGCIEqisum7ATWRKWK+4TjKUZS0ldls08TttdD1SeRLDY3mFiDOKnX9YmkPEzrXgtW
	 lTrebK1bVE+rs8gPW9d4XwBwXKf9NgiTv3z7V3u3574Q6TE+R+yjZwkq/y0wbxa+RjQ9a
	 bUCwhCTWP7ssWqMD1W8jpPhKjRvpKi/5EsnObIi0ZHx7Ao70g7aY/uoQh0l72tEfQ5W2i
	 bcytlklWUtTC9+aH5yIrt5cK+7Q6mXiSQYjxHOwRwI8dLuUUOES7f9pw1dbtTx27fbA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796111043;
	bh=436RM3p7cYPkKz2SnZ+KSqhhk6q9X5tjqvlcr+9rp4s=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=bIXhwbex9bPZtnkDNJNzcpbt/IR+wcDlP+IWNAUI8iTtjNu7icWsdptpXAVyUr+UG
	 jTwtWM3dWPpaYuS6LCMe536l1/+m7aUj+chEyrJeoRCEnMcLQKtSiEjmjczhjkYBMn
	 zJg0pKLqqCeWPaH0r7NdwepR4oNB0yY2Fz8+KKTrRzhjSjEo20NgsVytwxSwCmjI09
	 Yn6JaUAULa9Wu/9iSRw8Qse3g1VTQ2ESWdbe6Nz9GAn22M6ac4uaTk3WRCId26xFt9
	 cwVZoelFFx16ZtiYgMZk4/YITaWhXeTPeypvx+EzRy8Y4d2Nnx5VYAFOj1u734LItd
	 QVZpx1BgF4pPg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9007D407A1;
	Tue,  1 Dec 2026 07:44:03 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id B0E3E325
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 07:44:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A2E9E40024
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 07:44:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6GZ7bEgW4_pG for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 07:44:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 3278D40087
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256
 header.s=kas202611250045 header.b=WPyWiF8O
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 3278D40087
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 07:43:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1796111035;
 bh=WcHymyzU47/AWhr+u988g0nMM/TLVIt/aSOaVuAZMKk=;
 h=From:To:Subject:Date:From;
 b=WPyWiF8Oq/2f+tJ2iYWCB98owcph7NAU8RHbqZ5NhFm87zmW/DUiDK7oHWdPKulNu
 SQL3OqRe59+Lwpt/fpdz3qhLPhcuDMCT9E0vP8rkO6XZaX5cBJyY2fBT1EEyJUZ+lf
 ps3q5j6I0wL3No+hPkq8Gnngwr741SDFM9hJPZ3/tjcJRkk1JyfDWsEQTYJKRE9m19
 QywsE0oAg+0M9JdiWAivmSAwyuE5HGUGJzxmDnhfbcx6hhrNWqGW2g27n2m/sY6Cv/
 dFOQg2pQn/bov4eaLtCEJkzqTZXt7sa6jW1bAzS9jL967RfmSAxa4j/QXvCNPAH74r
 YcpWG4foLzlDQ==
X-KAS-Sym: v3:f51bdf72230551df:NJAJ69fCMWphq8xgYa4NqS3i7bOk4CzRVuFChJhf+zts9
 mPP7nGyXU7Ei4hpfsbl5RnQqBi4sdac322vpBZsDsweQ6sn3oTZuEVBHlwYLIulovlUX2FLBH3X
 lLtRkp4mjc1r4yzVsjw+YREUOeq89TvuKEKrG4tw/MLVBPNarHXCwHFKRH0SBXFvgWZAoixEZtu
 w62oXxZpASUGoTjgu4WJng3lz3hw5bMBxqFEQSDmUi2Qb357ud5nWZzeUET5QT3vF73gaTkHkco
 Dkm61iH+8qmKebHFNxLxm7t8EBqvZIAW3uaRNwQvCQoz1YZqO3+G+x1rpOFCY2oNLhGZ/uyA==:
 hMNLM5E+d84x3E2hEqDje1YWUNqgP+ZxnokK3Ta5AhT69RT/YJgxjoaN8N6Dw6z0Ypq5hnUcOBF
 98ySRBwVM4XVKlnNsRExlUbQEgi5iS9dis/uqPte0C89bUe4ZTlTM6sBDy//7GRSapt/in4vYG2
 fgjr5qopb/n9SciFyn6VXoxh4r1Ejtb64/MWcboCSd7pB+BHYK7awIUUN5PDMECR484gBIU85Xa
 QTohQ/MQn/Vi7dmMkbjRCNg/rjWEexRhHolc4WFzZYtWgX6q/w9ES4vp3HOI0EXzttMKH6f2Zw+
 22Zewn1EKXW8/eqSGYg8TJ6L9vdRGoJQ8hxsfX/J7w90Cuytg58ktOL0x/7aN1yjD2O9vyjwDix
 7kw76r1pMlMPn0wJw3yVD3cizOmgXcLWsW4cNS0x8//DGY2SwvJfMCoPlMciUgU44Qhb9gz5VH5
 TEQhQjmauVETvgSSwmGgUuqzt+wfrHFjv+cqcl5AFmMJh3jbS11pEZEJNiC/Jm6oFrx06Gxmixm
 mb4nema582zF2ewXtjgEYsJGucadkedGbsnUW0Um/RDewjzUuuHiXk+kREOFUzJkVVpxTJDNI9c
 UhU=
Received: from fli4l.lan.fli4l (p54a1be41.dip0.t-ipconnect.de [84.161.190.65])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 09325A4C4E44
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 08:43:55 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:47546)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.2)
 (envelope-from <bernd@kuhls.net>) id 1xYIWo-000000002WG-1qco
 for buildroot@buildroot.org; Tue, 01 Dec 2026 07:43:54 +0000
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Tue,  1 Dec 2026 08:43:54 +0100
Message-ID: <20261201074354.17845-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: --
Subject: [Buildroot] [PATCH 1/1] {linux, linux-headers}: bump 5.15.x,
 5.10.x series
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Update the latest kernel releases to:
 - 5.15.226 -> 5.15.227
 - 5.10.275 -> 5.10.276

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
 linux/{5.10.275 => 5.10.276}                 | 0
 linux/{5.15.226 => 5.15.227}                 | 0
 linux/Config.in                              | 4 ++--
 linux/before-6.17/linux.hash                 | 4 ++--
 package/linux-headers/{5.10.275 => 5.10.276} | 0
 package/linux-headers/{5.15.226 => 5.15.227} | 0
 package/linux-headers/Config.in.host         | 4 ++--
 7 files changed, 6 insertions(+), 6 deletions(-)
 rename linux/{5.10.275 => 5.10.276} (100%)
 rename linux/{5.15.226 => 5.15.227} (100%)
 rename package/linux-headers/{5.10.275 => 5.10.276} (100%)
 rename package/linux-headers/{5.15.226 => 5.15.227} (100%)

diff --git a/linux/5.10.275 b/linux/5.10.276
similarity index 100%
rename from linux/5.10.275
rename to linux/5.10.276
diff --git a/linux/5.15.226 b/linux/5.15.227
similarity index 100%
rename from linux/5.15.226
rename to linux/5.15.227
diff --git a/linux/Config.in b/linux/Config.in
index d2aebfb466..8a51157adf 100644
--- a/linux/Config.in
+++ b/linux/Config.in
@@ -174,8 +174,8 @@ config BR2_LINUX_KERNEL_VERSION
 	default "6.12.120" if BR2_LINUX_KERNEL_LATEST_6_12
 	default "6.6.163" if BR2_LINUX_KERNEL_LATEST_6_6
 	default "6.1.193" if BR2_LINUX_KERNEL_LATEST_6_1
-	default "5.15.226" if BR2_LINUX_KERNEL_LATEST_5_15
-	default "5.10.275" if BR2_LINUX_KERNEL_LATEST_5_10
+	default "5.15.227" if BR2_LINUX_KERNEL_LATEST_5_15
+	default "5.10.276" if BR2_LINUX_KERNEL_LATEST_5_10
 	default "6.12.114-cip34" if BR2_LINUX_KERNEL_LATEST_CIP_VERSION
 	default BR2_LINUX_KERNEL_CUSTOM_VERSION_VALUE \
 		if BR2_LINUX_KERNEL_CUSTOM_VERSION
diff --git a/linux/before-6.17/linux.hash b/linux/before-6.17/linux.hash
index 6bea52dc62..900904e916 100644
--- a/linux/before-6.17/linux.hash
+++ b/linux/before-6.17/linux.hash
@@ -3,8 +3,8 @@ sha256  00cef364529fbbb19aa0b69b28292af615d60d395caff411c76c753e3292ac24  linux-
 sha256  08ca57ee614714958ffc6aa6451e34fb96fc398001e7e16ff7fc6dbfccb94688  linux-6.6.163.tar.xz
 sha256  e47276bbbc8aa191c5421ff2f6e0da87e25073042bc242e4afb1e53ab4ddcd80  linux-6.1.193.tar.xz
 # From https://www.kernel.org/pub/linux/kernel/v5.x/sha256sums.asc
-sha256  18b909e36ec2949b5928a1dc4da101699a5db007529311de4a740b8e09299e1b  linux-5.15.226.tar.xz
-sha256  dd29544e7ada59b765983fca4d445248e8414e7af668466b1cd4ee48cbafd4ad  linux-5.10.275.tar.xz
+sha256  e866c524090e8d268eb49431f747ed561ef7fa27030073f40c4bf2e6bc9bd5fe  linux-5.15.227.tar.xz
+sha256  88e0af5eeeec234f53cb45f61fa61e2592f8224be8cdf919ec8cc6b53068e10a  linux-5.10.276.tar.xz
 # Locally computed
 sha256  c4c21ee6722dd5d6a199099e5e68e2f0ef002c34e6e23ac0aa7ce92ba7710a8d  linux-cip-6.12.114-cip34.tar.gz
 
diff --git a/package/linux-headers/5.10.275 b/package/linux-headers/5.10.276
similarity index 100%
rename from package/linux-headers/5.10.275
rename to package/linux-headers/5.10.276
diff --git a/package/linux-headers/5.15.226 b/package/linux-headers/5.15.227
similarity index 100%
rename from package/linux-headers/5.15.226
rename to package/linux-headers/5.15.227
diff --git a/package/linux-headers/Config.in.host b/package/linux-headers/Config.in.host
index 8a8331b59c..e8cfd7b188 100644
--- a/package/linux-headers/Config.in.host
+++ b/package/linux-headers/Config.in.host
@@ -478,8 +478,8 @@ endchoice
 
 config BR2_DEFAULT_KERNEL_HEADERS
 	string
-	default "5.10.275"	if BR2_KERNEL_HEADERS_5_10
-	default "5.15.226"	if BR2_KERNEL_HEADERS_5_15
+	default "5.10.276"	if BR2_KERNEL_HEADERS_5_10
+	default "5.15.227"	if BR2_KERNEL_HEADERS_5_15
 	default "6.1.193"	if BR2_KERNEL_HEADERS_6_1
 	default "6.6.163"	if BR2_KERNEL_HEADERS_6_6
 	default "6.12.120"	if BR2_KERNEL_HEADERS_6_12
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
