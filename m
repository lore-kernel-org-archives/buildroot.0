Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF1B8606A31A
	for <buildroot@archiver.kernel.org>; Mon, 21 Dec 2026 19:59:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=S1szA204;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=m3Okj71l
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 659A66068C;
	Mon, 21 Dec 2026 19:59:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iv-ic7obQfNJ; Mon, 21 Dec 2026 19:59:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A3DDD605E8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797883175;
	b=SXiIJI5zNKTGWawZzlcPm05yE64CJrMUoVaFMJsCf+LOUq1WpulGOChY3WE3HeOXK9G/
	 hcLxtflg01iw+GaO/ypm8KW6MunCpeIbyK4vwxIGtt4rrBgW2BT5DP7eJ3G0Z+bBY6cGk
	 u7L6lp50ldr4af68qR2cKo8/weVZcXhGV6mncpbr87RS9OXbnkgel2LvoBY4WTYPsOV4u
	 X/JcchZrNJqWh1deLQskFRzRNNvtfPsLMr9d4tgLiOok5jUko0HOvW4pZ37dqR0PHn8WG
	 RqWTzAuiNSObmyAPYjBMDHvTb2Jhg/qr+BQXJx4gYOPbA6YjHHEW41+5jwqlwJ9LTeA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797883175;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:X-Spamd-Bar:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=yVMNdC6fNz/8RrAQHWKQA6ctgS7wYN8+j20GbEyXgnQ=;
	b=tLAyxLAi4zDQ/euPuDQYP+3FVxl4A/QlpZcsdHRoCrY1aosVpi1/j4xyzylUbzdzpw36
	 ZQam6WbwHD/Dg9nVW7a3pqqmJbzxI9EBPciaSx8Uh4ndba03PVWMR3GD8VQeAIhGfzPE+
	 N5dRA+wHQAaBngUcCEvTN8c19EoUu2t4U1WP1HKP34lzNhvnXwOTKAHJbQpFeGG8C04eC
	 QqscNdd5T/OIop2AA3WkCj4YS/lpkBnsXcVfzlTx4kD0m0KSyjyh6qNy7VhuRiCTwSRvg
	 S535DiSvfcByfb7zMgXP9brWqkHDeSZujhwHWoqbyZgwxtFgmSpNCma91bUf88jAxGA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797883175;
	bh=yVMNdC6fNz/8RrAQHWKQA6ctgS7wYN8+j20GbEyXgnQ=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=S1szA2042DNV76eLq0Y4+uBUVaChtN7N0it4hqMyRyvC5vkl0woJlFfWyt8h6OoiG
	 bgPTzDwlAJRvc0s/UGZBoyjKkHKTY0daI9gZHjsSYrJDT0ibk4yVGMg22Z2iyiRROj
	 Ghm0NlZqMT1dXGAekMKNOubPVGdVNbIqR1bfaLvdGFwKsdBCznM4g1yehBR+uICCdZ
	 FzSE4yhmE7M4FaoDwWEbgZuB1L//Xib6nwbHJIJ+y9VJCHvry/hyk3GuYi+oaJZQkV
	 nJO80nwSv1SRBooum7kXdX9beN4x2ehp2idufeioUv+3fCUQJVOyY3+dwzUOoIxp8a
	 CH+Z3JTWYJnMg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A3DDD605E8;
	Mon, 21 Dec 2026 19:59:35 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3ED8F105
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 19:59:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 30AE080C87
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 19:59:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id D6d5v97T6JOn for <buildroot@buildroot.org>;
 Mon, 21 Dec 2026 19:59:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A139780C84
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256
 header.s=kas202611250045 header.b=m3Okj71l
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A139780C84
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 19:59:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1797883142;
 bh=R5qf0WzEo8OZtQcpaHNoIoJSTjXweO0vJcEuAmKAScw=;
 h=From:To:Cc:Subject:Date:In-Reply-To:From;
 b=m3Okj71lU6RgNIAeFkdzNI5e8XW+1fCjnBvbpFvjNzbC8Ppjz9qhfxAnBtQGAfE9Z
 ADsRvtRFaoBnG9xSvKhLZYpw6y/mg3QW4c2g97KvjB8Xi5J99cWtxSBVZKTdXd5QGh
 Ym4pG5PD/9dhXUIpXCpVm0U7/0QWCTGU2dlADf/P1z9w9UuijEoZgEUG6knHDLcUps
 bWNRjaxfK70kUOS+F2mZ5kweeBJfAiOlLJR2RGgs/3pRZXQ7IT3LzZsd3FoI8BICQa
 ZTRNiJFiayaRDAbFMv//hbhuHE/hJO7PEYS/9eoDCYj15yERc0n+JsR/x0pJPnSN/Q
 Au9TlJZDFauyA==
X-KAS-Sym: v3:f51bdf72230551df:CUOGEseNu/5z2pXLqwGDKkAg0ojLHjs+XuTyGemobgb0/
 Vb8S+Mesmrq9YQ2v7edkOyUdQOfyT4Gcf6VmYjRjMyA8CO90O8C2mnBP+XpbZA+uVdOhPpdxlK2
 MCjpH/UOaR/iBjfCyC7TkcUUJ7LvNAwMP1uRMiJ/Gg3Tuoxb9pUHNvFQWPJDdSVtizJdIL1G7SM
 UmvlAZxLgfPRJl2iZMUsad6MeCPnisihi+34G7++S3NAPROgianuVvfhyifcCX2Vu9BZw/lNt3u
 Fb/2+pdTYJ/BaaXuE7FBrSYAofjkpIyzatQMkVnxlG34TC14Bi1zXQONS0f1TUXddH2/fBDA==:
 UEgIWIvBPvljokOH12Aphdy6yNNV3ivF9RqhnBHgDaetXLlXy7Ll3ZWvVtE0vNH/CqBJVJAsoT/
 59th/Cpjm83pV6mVHU9e/g4Wp32SrE6dGxN1967hsvUIJRUMFnoLCFSNMGgLw8D7fO0DrNiqbQh
 IT5JH1rL5vTc/QbLPHEziyCfUqX2ZfM0FRw1/aHSws9CfDReSYAVl4CuEaE+1fKclcU+H7IGWEy
 oXcph2d7I86B4FqxvjPTNY2zX+pVOm8+sSJmymsY2ylMz9yErHQT39f9DZpQj41Ua5x2Hi96IZT
 Y/xBQlVe52WiAzKYq+YnDxg3Kv6dAC9eilzO5U1jjq9cCycSFdN3y2JvlD+4L2x8X01Epm/cEA3
 qxkG4F72QrnaAzGKInTYwjguCMg1fR/FO7qcemFA4oBgm+UDVnJYnrghMdPsf8D4TgnSPWiaqBA
 ys2INYctTQs6hN5B6aPeydyhO9nMKW0u+M02T/T20+2LwW0a6TznCgV2v5BkDqZzvJjtnKmKhqw
 5rvRcTOV8p7FxogmIr5BbifCEjSn1RR4w6NNyVLMp3S5N2Af9+hCQXyyAw/tOxdoCFyhHOvnduI
 SpBrEoSB265VrrT7/Ce6WnWbxdPSWflXql178sVQ596XsoQk4BJMGgdHNiTPllMZ15CPX8zUafc
 Mg8j/r0dDRdIQ+tNW
Received: from fli4l.lan.fli4l (p54a1b1f3.dip0.t-ipconnect.de [84.161.177.243])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 517A3A4C3197;
 Mon, 21 Dec 2026 20:59:02 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:55784)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xfjXC-000000008Ci-0sCX;
 Mon, 21 Dec 2026 20:59:02 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Mon, 21 Dec 2026 20:59:00 +0100
Message-ID: <20261221195901.2343960-3-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221195901.2343960-1-bernd@kuhls.net>
References: <20261221195901.2343960-1-bernd@kuhls.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: -
Subject: [Buildroot] [PATCH 3/4] {toolchain,
 linux-headers}: add support for 7.4 headers
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Romain Naour <romain.naour@gmail.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
 linux/7.4                                           |  1 +
 linux/from-6.17/linux.hash                          |  1 +
 package/linux-headers/7.4                           |  1 +
 package/linux-headers/Config.in.host                | 13 +++++++++++--
 toolchain/Config.in                                 |  5 +++++
 .../toolchain-external-custom/Config.in.options     |  6 +++++-
 6 files changed, 24 insertions(+), 3 deletions(-)
 create mode 120000 linux/7.4
 create mode 120000 package/linux-headers/7.4

diff --git a/linux/7.4 b/linux/7.4
new file mode 120000
index 0000000000..74e2b2d5b6
--- /dev/null
+++ b/linux/7.4
@@ -0,0 +1 @@
+from-6.17
\ No newline at end of file
diff --git a/linux/from-6.17/linux.hash b/linux/from-6.17/linux.hash
index d148164079..19e234575a 100644
--- a/linux/from-6.17/linux.hash
+++ b/linux/from-6.17/linux.hash
@@ -1,4 +1,5 @@
 # From https://www.kernel.org/pub/linux/kernel/v7.x/sha256sums.asc
+sha256  59e4a4492710120c2bbbb4308a230137d40e5c3addfda656ef443153f02c5db6  linux-7.4.tar.xz
 sha256  42d0e97a7573f377b98f372b69a71c4e7551c9694937917134f076d4961030a1  linux-7.3.10.tar.xz
 
 # From https://www.kernel.org/pub/linux/kernel/v6.x/sha256sums.asc
diff --git a/package/linux-headers/7.4 b/package/linux-headers/7.4
new file mode 120000
index 0000000000..a4e1d3ec9c
--- /dev/null
+++ b/package/linux-headers/7.4
@@ -0,0 +1 @@
+../../linux/from-6.17
\ No newline at end of file
diff --git a/package/linux-headers/Config.in.host b/package/linux-headers/Config.in.host
index 9b6715e951..1e60e06d68 100644
--- a/package/linux-headers/Config.in.host
+++ b/package/linux-headers/Config.in.host
@@ -3,7 +3,7 @@ comment "Kernel Header Options"
 choice
 	prompt "Kernel Headers"
 	default BR2_KERNEL_HEADERS_AS_KERNEL if BR2_LINUX_KERNEL
-	default BR2_KERNEL_HEADERS_7_3
+	default BR2_KERNEL_HEADERS_7_4
 	help
 	  Select the kernel version to get headers from.
 
@@ -43,6 +43,10 @@ config BR2_KERNEL_HEADERS_6_18
 config BR2_KERNEL_HEADERS_7_3
 	bool "Linux 7.3.x kernel headers"
 	select BR2_TOOLCHAIN_HEADERS_AT_LEAST_7_3
+
+config BR2_KERNEL_HEADERS_7_4
+	bool "Linux 7.4.x kernel headers"
+	select BR2_TOOLCHAIN_HEADERS_AT_LEAST_7_4
 	select BR2_KERNEL_HEADERS_LATEST
 
 config BR2_KERNEL_HEADERS_VERSION
@@ -119,8 +123,12 @@ choice
 	  If your kernel headers are more recent than the latest version
 	  in the choice, then select the latest version.
 
+config BR2_PACKAGE_HOST_LINUX_HEADERS_CUSTOM_7_4
+	bool "7.4.x or later"
+	select BR2_TOOLCHAIN_HEADERS_AT_LEAST_7_4
+
 config BR2_PACKAGE_HOST_LINUX_HEADERS_CUSTOM_7_3
-	bool "7.3.x or later"
+	bool "7.3.x"
 	select BR2_TOOLCHAIN_HEADERS_AT_LEAST_7_3
 
 config BR2_PACKAGE_HOST_LINUX_HEADERS_CUSTOM_7_2
@@ -471,6 +479,7 @@ config BR2_DEFAULT_KERNEL_HEADERS
 	default "6.12.123"	if BR2_KERNEL_HEADERS_6_12
 	default "6.18.70"	if BR2_KERNEL_HEADERS_6_18
 	default "7.3.10"	if BR2_KERNEL_HEADERS_7_3
+	default "7.4"		if BR2_KERNEL_HEADERS_7_4
 	default BR2_DEFAULT_KERNEL_VERSION if BR2_KERNEL_HEADERS_VERSION
 	default "custom"	if BR2_KERNEL_HEADERS_CUSTOM_TARBALL
 	default BR2_KERNEL_HEADERS_CUSTOM_REPO_VERSION \
diff --git a/toolchain/Config.in b/toolchain/Config.in
index 3f5d9760b9..9083d049f8 100644
--- a/toolchain/Config.in
+++ b/toolchain/Config.in
@@ -704,6 +704,10 @@ config BR2_TOOLCHAIN_HEADERS_AT_LEAST_7_2
 config BR2_TOOLCHAIN_HEADERS_AT_LEAST_7_3
 	bool
 	select BR2_TOOLCHAIN_HEADERS_AT_LEAST_7_2
+
+config BR2_TOOLCHAIN_HEADERS_AT_LEAST_7_4
+	bool
+	select BR2_TOOLCHAIN_HEADERS_AT_LEAST_7_3
 	select BR2_TOOLCHAIN_HEADERS_LATEST
 
 # This should be selected by the latest version, above, to indicate that
@@ -717,6 +721,7 @@ config BR2_TOOLCHAIN_HEADERS_LATEST
 # stops affecting a value on the first matching default.
 config BR2_TOOLCHAIN_HEADERS_AT_LEAST
 	string
+	default "7.4" if BR2_TOOLCHAIN_HEADERS_AT_LEAST_7_4
 	default "7.3" if BR2_TOOLCHAIN_HEADERS_AT_LEAST_7_3
 	default "7.2" if BR2_TOOLCHAIN_HEADERS_AT_LEAST_7_2
 	default "7.1" if BR2_TOOLCHAIN_HEADERS_AT_LEAST_7_1
diff --git a/toolchain/toolchain-external/toolchain-external-custom/Config.in.options b/toolchain/toolchain-external/toolchain-external-custom/Config.in.options
index 33171214ff..2c770ad9d5 100644
--- a/toolchain/toolchain-external/toolchain-external-custom/Config.in.options
+++ b/toolchain/toolchain-external/toolchain-external-custom/Config.in.options
@@ -178,8 +178,12 @@ choice
 	  If your toolchain uses headers newer than the latest version
 	  in the choice, then select the latest version.
 
+config BR2_TOOLCHAIN_EXTERNAL_HEADERS_7_4
+	bool "7.4.x or later"
+	select BR2_TOOLCHAIN_HEADERS_AT_LEAST_7_4
+
 config BR2_TOOLCHAIN_EXTERNAL_HEADERS_7_3
-	bool "7.3.x or later"
+	bool "7.3.x"
 	select BR2_TOOLCHAIN_HEADERS_AT_LEAST_7_3
 
 config BR2_TOOLCHAIN_EXTERNAL_HEADERS_7_2
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
