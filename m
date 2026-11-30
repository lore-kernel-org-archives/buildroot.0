Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ACF0606A31A
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 21:44:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=G8/IqF73;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=k9Yx8cI3
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 454C940728;
	Mon, 30 Nov 2026 21:44:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BnKNrx2HnWqE; Mon, 30 Nov 2026 21:44:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BDB254063E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796075076;
	b=QHsMH6cERI8QU3kQe9zlyadlbtmzclNNYH3y9DQnSIbczlia3iNr8tlshZE/UHGfbqHf
	 WjY0z3rWJdje0KKzqvJ8d4FQ4FDIy+6BXv3/rMV/8R4+Wyn5TYS9GxMr13sYp+VAISf4O
	 nUz/tRgw1+pDxuwvXjKdPAw7mKRSmU+sBmFy8YifVHHT4D2z4eGnQxM6Ch4VqRaL4BpiG
	 TVDwz8AiZhBbKCZ4t0PgG96iQ5V7JHCAGcm74NQFQPakZWLkGC2e0kZ7RWdCdLGAwezX3
	 f/tavZB4lG0cxuoIR3A6hZ0qSIdG6VAuA92ChKI//WKATd+ka/RabzJgpgm52BXOHfA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796075076;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=LsqaiO8RqTcHTHggF1yj0jvL6JLFc7zhq7f7sUKYwH4=;
	b=LSNnGaTJ7Ov7Tlq2JEkUs/l7Zfb/6nvPGsdt3zmBwysgfR0+MvVpdd40Cp49Q+1icaLe
	 zpXnrzazUPsCV5zH9Ab+1Kx8QZQJg67BkkyscUiOUw6sC3BRUfyHMlfZdjF9L7qh3P6LN
	 8QTbMuEJvi5fmBNWCOL9g/xgMT9zzXMZV1uR3rpw3PXpHG1zekkIsA8JBIxueA00tIdwW
	 Sz3YdOkQytxMovloWPpBp9lAjRiC6dZQT8AWhz6DIfH/WwLyaDEzpVCM/Hxnfw4VM96ZR
	 toaCZ3KR470QgELZmpZxxR9JVTxIpzSmpGnZp5MWpOxG/Y9mQGXQhi7HG0L1gCnhi7g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796075076;
	bh=LsqaiO8RqTcHTHggF1yj0jvL6JLFc7zhq7f7sUKYwH4=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=G8/IqF739zNrU40b1OfLPOy8vYYoNZrCbNXqs65XMiy6s5NvfQxFZzmqEXAKM/9N3
	 CHRBJmc0SZpkicMT0Zmc1FbPPfalkHCtGZyUvnLSOeldx7cVBilVwTnC4NKuhKD6Kc
	 HFdc2VRmGmBMcqtVz0EyexNqRIeMjSN+HNZBwq58egXvfmzDwI8Bz4+t31IeiWWGLq
	 dtEEpPdpKc3G3N/UH/HTEe8chUMDLTFY032iaSQdcOWL1irR14HyMQngVDPE30vi4A
	 OPUBQgLj3tgFk8PWhth14Db+BzCQacUNovKoMvROyYOK1debTWnqm5rC6xqCvPqI7m
	 yGjBeT4RhyGOw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id BDB254063E;
	Mon, 30 Nov 2026 21:44:36 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id F0AAA325
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 21:44:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D69CD80CDC
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 21:44:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wtYBdzGoBFtK for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 21:44:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8B25980CCE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256
 header.s=kas202611250045 header.b=k9Yx8cI3
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8B25980CCE
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 21:44:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1796075069;
 bh=eMW+GBz+i8sO3uVbB+xjHu2Y28zHYu22uytHdGK29kY=;
 h=From:To:Subject:Date:From;
 b=k9Yx8cI3gDdkT3sQKs4SuVrYZ82VIvYO4EJYDYVKdT6hgOXbNuHOtRChOVo8vIvTj
 iKpK4xUACc3IEJQRTfBMY2qg1JIE67LOc9YOXnl8vxG6qDugBrac/buBRWNPOgOQ5i
 YDDppfbEQtEjytJ3y2Y+n7/4U5HXKPIiM5RDMnMEV/PVwPDVy8NZs0CKOpuS4yXiCP
 ggEyCv0EAVzu4LOLGi8dthTrP2uNQO9dhyQ48W1R0Vzuul3xBDfgBhAL9ujbtChp/n
 VZ4+WP2edI+DxguYc9GDEeUi/o1BU/uSrV0uMMU4GVeR9ilUgZMG6puuyTHP008csm
 yU96t6IBzkY1Q==
X-KAS-Sym: v3:f51bdf72230551df:j5g4TzT/oR4qgqChO+Ui9F1UlYgeYM3wvZihjUUV6lgKc
 ZjeEqohPXbNbyHSDK+2AHjFNtxtO8kVCwpNvnTPSHwu1zTeWvk6/WXDYxuw2yYe3DNWjxskJm8m
 SfY+y3m9+5IXmGUkCydzU/rEIsCZkHzWBhSZ0MoS5MZvLv4JmMnWJTQ33jF5scL08ZyAP8sbzG4
 iLaEB61pwhgFfisCNAgL//PCZ8KxwC22Dr+Zb6GxNTfOsn33MXgrXDg1h138QoH1qpqdgMHAGfd
 wcqba5gBse1C6L+VgI0zeBlohqvRAd2mnr+HSZRRY3XHIBtxpa/HmptQThomMWGjFohZOKag==:
 5zYcq9Yg8zzSoRmL0Su3gz+KCJNk8/9h+3m3dM+KEg9C4UVcC3bs9frIvs2xRJJfYimTqXIbj4I
 7VvbrLSP5gk8cRBiKCs0JUaysYiqnn0lTLeUECyUL8SIeoQ7F9Ib+rPaNw3tvlFCrw7xhUoWAKo
 +WgPXpLdOS+TalXXctRPalQJUOy5vnokRdCw39YHDZCWk7GPZ4AuS2MAEo1LvdMh18U+XqAs3uU
 bijv4pgSjjlcIo/wTa0GStTlFRZTTJ3kkw9R4Mn3ezVibTyQbxQBYnSvfXf8+Y0UwPRRvuhWmr5
 eNoIsK7teMRfqAWe1edTAJ4wxv48OD7zKyS1zjx3zlUV+UGFVmqhsplLhyHcGA7BF25WW5J6/Ui
 ov8RfRqVBnUKWk4FT6dBHjQdWJ+u0gtoqK0+tT2aOKQig9KCV1lxrHBgfGLQZzcIGTtB+Jwd/gn
 AsybrwniXxqhJEFwPoDYMg1zXY4K2B2cILYl5/ySsNHWb1FCkhnc7/ihJYvSxi8W0BQR5qvr3vz
 c592rcwKEXIEMY6ncADOKJNsSQ0LFGAf13G/QM13XxN0Us9jbz1DwUQYoPVYGGKpr36aS92kW4C
 hPJbXA==
Received: from fli4l.lan.fli4l (p54a1be41.dip0.t-ipconnect.de [84.161.190.65])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id C6273A4C50EC
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 22:44:28 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:39886)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.2)
 (envelope-from <bernd@kuhls.net>) id 1xY9Ai-000000003nV-1yCv
 for buildroot@buildroot.org; Mon, 30 Nov 2026 21:44:28 +0000
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Mon, 30 Nov 2026 22:44:28 +0100
Message-ID: <20261130214428.3604668-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: --
Subject: [Buildroot] [PATCH 1/1] {linux, linux-headers}: bump 6.12.x, 6.18.x,
 7.3.x series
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
 - 6.12.119 -> 6.12.120
 - 6.18.65 -> 6.18.66
 - 7.3.6 -> 7.3.7

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
 linux/{6.12.119 => 6.12.120}                 | 0
 linux/{6.18.65 => 6.18.66}                   | 0
 linux/{7.3.6 => 7.3.7}                       | 0
 linux/Config.in                              | 6 +++---
 linux/before-6.17/linux.hash                 | 2 +-
 linux/from-6.17/linux.hash                   | 4 ++--
 package/linux-headers/{6.12.119 => 6.12.120} | 0
 package/linux-headers/{6.18.65 => 6.18.66}   | 0
 package/linux-headers/{7.3.6 => 7.3.7}       | 0
 package/linux-headers/Config.in.host         | 6 +++---
 10 files changed, 9 insertions(+), 9 deletions(-)
 rename linux/{6.12.119 => 6.12.120} (100%)
 rename linux/{6.18.65 => 6.18.66} (100%)
 rename linux/{7.3.6 => 7.3.7} (100%)
 rename package/linux-headers/{6.12.119 => 6.12.120} (100%)
 rename package/linux-headers/{6.18.65 => 6.18.66} (100%)
 rename package/linux-headers/{7.3.6 => 7.3.7} (100%)

diff --git a/linux/6.12.119 b/linux/6.12.120
similarity index 100%
rename from linux/6.12.119
rename to linux/6.12.120
diff --git a/linux/6.18.65 b/linux/6.18.66
similarity index 100%
rename from linux/6.18.65
rename to linux/6.18.66
diff --git a/linux/7.3.6 b/linux/7.3.7
similarity index 100%
rename from linux/7.3.6
rename to linux/7.3.7
diff --git a/linux/Config.in b/linux/Config.in
index 98606091b5..d2aebfb466 100644
--- a/linux/Config.in
+++ b/linux/Config.in
@@ -169,9 +169,9 @@ config BR2_LINUX_KERNEL_CUSTOM_REPO_GIT_SUBMODULES
 
 config BR2_LINUX_KERNEL_VERSION
 	string
-	default "7.3.6" if BR2_LINUX_KERNEL_LATEST_VERSION
-	default "6.18.65" if BR2_LINUX_KERNEL_LATEST_6_18
-	default "6.12.119" if BR2_LINUX_KERNEL_LATEST_6_12
+	default "7.3.7" if BR2_LINUX_KERNEL_LATEST_VERSION
+	default "6.18.66" if BR2_LINUX_KERNEL_LATEST_6_18
+	default "6.12.120" if BR2_LINUX_KERNEL_LATEST_6_12
 	default "6.6.163" if BR2_LINUX_KERNEL_LATEST_6_6
 	default "6.1.193" if BR2_LINUX_KERNEL_LATEST_6_1
 	default "5.15.226" if BR2_LINUX_KERNEL_LATEST_5_15
diff --git a/linux/before-6.17/linux.hash b/linux/before-6.17/linux.hash
index 91427d15be..6bea52dc62 100644
--- a/linux/before-6.17/linux.hash
+++ b/linux/before-6.17/linux.hash
@@ -1,5 +1,5 @@
 # From https://www.kernel.org/pub/linux/kernel/v6.x/sha256sums.asc
-sha256  143b287965acb9e270095b95894e59e2eba306d7e1f6b260d4ba74fca70c0333  linux-6.12.119.tar.xz
+sha256  00cef364529fbbb19aa0b69b28292af615d60d395caff411c76c753e3292ac24  linux-6.12.120.tar.xz
 sha256  08ca57ee614714958ffc6aa6451e34fb96fc398001e7e16ff7fc6dbfccb94688  linux-6.6.163.tar.xz
 sha256  e47276bbbc8aa191c5421ff2f6e0da87e25073042bc242e4afb1e53ab4ddcd80  linux-6.1.193.tar.xz
 # From https://www.kernel.org/pub/linux/kernel/v5.x/sha256sums.asc
diff --git a/linux/from-6.17/linux.hash b/linux/from-6.17/linux.hash
index a3ef5fe075..11357fea5c 100644
--- a/linux/from-6.17/linux.hash
+++ b/linux/from-6.17/linux.hash
@@ -1,8 +1,8 @@
 # From https://www.kernel.org/pub/linux/kernel/v7.x/sha256sums.asc
-sha256  8183d475a76a0faffa92d6cd500af421f589dfd0300a0f1060bb875e11d45723  linux-7.3.6.tar.xz
+sha256  c4cbb90c12f90d59e49320b9ab0b5e7b7de0c15dd56ede5bc0c81ba16b30e59d  linux-7.3.7.tar.xz
 
 # From https://www.kernel.org/pub/linux/kernel/v6.x/sha256sums.asc
-sha256  c92606f956f09dc50b5a0e2af9e86763fce27ada1647de97f8d1ac8cfc95801d  linux-6.18.65.tar.xz
+sha256  ec20b4abccab56c0656ae93aa869d650b3436edb6a88cf557b66fb44911811a9  linux-6.18.66.tar.xz
 
 # Licenses hashes
 sha256  fb5a425bd3b3cd6071a3a9aff9909a859e7c1158d54d32e07658398cd67eb6a0  COPYING
diff --git a/package/linux-headers/6.12.119 b/package/linux-headers/6.12.120
similarity index 100%
rename from package/linux-headers/6.12.119
rename to package/linux-headers/6.12.120
diff --git a/package/linux-headers/6.18.65 b/package/linux-headers/6.18.66
similarity index 100%
rename from package/linux-headers/6.18.65
rename to package/linux-headers/6.18.66
diff --git a/package/linux-headers/7.3.6 b/package/linux-headers/7.3.7
similarity index 100%
rename from package/linux-headers/7.3.6
rename to package/linux-headers/7.3.7
diff --git a/package/linux-headers/Config.in.host b/package/linux-headers/Config.in.host
index 001e889313..8a8331b59c 100644
--- a/package/linux-headers/Config.in.host
+++ b/package/linux-headers/Config.in.host
@@ -482,9 +482,9 @@ config BR2_DEFAULT_KERNEL_HEADERS
 	default "5.15.226"	if BR2_KERNEL_HEADERS_5_15
 	default "6.1.193"	if BR2_KERNEL_HEADERS_6_1
 	default "6.6.163"	if BR2_KERNEL_HEADERS_6_6
-	default "6.12.119"	if BR2_KERNEL_HEADERS_6_12
-	default "6.18.65"	if BR2_KERNEL_HEADERS_6_18
-	default "7.3.6"		if BR2_KERNEL_HEADERS_7_3
+	default "6.12.120"	if BR2_KERNEL_HEADERS_6_12
+	default "6.18.66"	if BR2_KERNEL_HEADERS_6_18
+	default "7.3.7"		if BR2_KERNEL_HEADERS_7_3
 	default BR2_DEFAULT_KERNEL_VERSION if BR2_KERNEL_HEADERS_VERSION
 	default "custom"	if BR2_KERNEL_HEADERS_CUSTOM_TARBALL
 	default BR2_KERNEL_HEADERS_CUSTOM_REPO_VERSION \
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
