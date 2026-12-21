Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECAF3606A31A
	for <buildroot@archiver.kernel.org>; Mon, 21 Dec 2026 19:59:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=VClbpn/q;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=dCOKXkF9
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C4A7040509;
	Mon, 21 Dec 2026 19:59:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qDUOKhhGfjiq; Mon, 21 Dec 2026 19:59:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E316040514
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797883189;
	b=n4ZaRM7Prq3vnGrWizqxXRurAo89Yfhim+Jl9LaSgnyTS2pZI2PKKZbTqBHflwdF+FVw
	 nvVxu3LaeQlPtf98iNz8Nxp/31abJpONZ8Rzm50xG/bH2yD+e1qirvVFCdOSPLEZve20G
	 mSvZYZP4HTTlRIMXbhRwE61huLsZ++IYUfHHRM7jdqB1D3vY5Jv/TPYBJp1uV5/VfRLJl
	 7HN1095r4Lu4ath9CcaYt+RfribKC/ApG9ZL30w1VeXEmwv5mNTVX4d6zseDd1AoPEI7A
	 TaFX9SjGaX2NcL//8zGBN9/CsGoCLzUiGznHfrmaSQazxvQtoOAvzfzKzXXjxswz0Pw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797883189;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:X-Spamd-Bar:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=t000NpK4/ZUExEI+rfC9AnzG0BDiQ+WGmKaAecgHMK4=;
	b=mRRELlwP6wjDj5M5jSW2coKH8kNKmqPBPsAzZXDZplE476FxzExEsm7RBylPSzVMx6c2
	 CtDz7RzClaKpY2v1bRfbsihpUzk08wee8JODxybIpFWrPetodgcFlisM0xwUaZNGClDY5
	 Jzw9ggF3cazIhsYc2mwQfpqu8XA7JUEdORuNVUzTDHXvlZaKRNXKaUBYDYIhK5NNMfVNC
	 rVULFUdK3yWCJeFuPv1ocrwPKmG9gigsISFH9UOZCcmyPZfxD8CHzZtegU9+nFV+Z6oji
	 0TqGnLGqVbeE6nP1jj8xVJMHQX6nj6rhvIrnf/oazmsZaBHedRZXGcU7BO5FOgQaSHA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797883189;
	bh=t000NpK4/ZUExEI+rfC9AnzG0BDiQ+WGmKaAecgHMK4=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=VClbpn/qUZ25MoNzvUBs6zVkBJHo1iZ3Y11VNsB8HjaJGA94tRw1Gm3LKiw09YjRD
	 4+Irz3SLhj1TEgtrOm0wqoWg0WbCl3B60F4HBk1Kb7NXJT8wex7qI+ObpLBWFs4m9D
	 9PkI9IdYqhm7SnXl0BnMOdVgIJs5t3ugioAj5j+xRx2W9fbM6e356X3ziC0DcbwlYx
	 DdVC27vmE226+sJBxq/hRCaL1VYM7ZCF1eIAlrcWx924DBgNfgwN1VcBgHYjwp38MW
	 Kd0rB/lF0cSfhV4W6R1Kr7vORP7fqmh2ptaqwWRzVIVG0/bbRY/0S+WPouhAA4JeF8
	 MpO3gdRplEcug==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E316040514;
	Mon, 21 Dec 2026 19:59:48 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 4AECC105
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 19:59:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 309E480C86
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 19:59:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id i9Btkr8E08LX for <buildroot@buildroot.org>;
 Mon, 21 Dec 2026 19:59:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 56C3A80C84
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kuhls.net header.i=@kuhls.net
 header.a=rsa-sha256 header.s=kas202611250045 header.b=dCOKXkF9
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 56C3A80C84
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 19:59:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1797883142;
 bh=ERBKgHaLuZD6fPFfONPZjcFix3U/PUA1KqdDUMbVNNo=;
 h=From:To:Cc:Subject:Date:In-Reply-To:From;
 b=dCOKXkF9k/sBsWl8RJ0CVn7y1NTILrlMivdIhk6ocYYXDuDBX64qxYBbJDGtYN/Hd
 g51ntn0tqMdxQTnTNu0KNtYNhDlq4KoFN+5uj7p3mPRuGsBIuJobs3TddS8HeFpgPt
 6D6J/o1rqxagULcdx1oEseYg2Mj0gvrPyMCbjpJE9VSxgidlCc7Q0fUUWO5NHIJ8hc
 gARQa3i6Gc5vdzGbBCj6SuphCG4Mcytjp952OYLy+ty1adgOM7tXZQwEG+90fYOCCr
 nCFoF8SrAZaJQgbwcbUe0VsPMEjxPcBTRiPjk9ovmL+U8oCP6n3OiZ8vdEI8yBWBBW
 vKmzzlIVk1Q9A==
X-KAS-Sym: v3:f51bdf72230551df:CUOGEseNu/5z2pXLqwGDKkAg0ojLHjs+XuTyGemobgb0/
 Vb8S+Mesmrq9YQ2v7edkOyUdQOfyT4Gcf6VmYjRjMyA8CO90O8C2mnBP+XpbZA+uVdOhPpdxlK2
 MCjpH/UOaR/iBjfCyC7TkcUUJ7LvNAwMP1uRMiJ/Gg3Tuoxb9pUHNvFQWPJDdSVtizJdIL1G7SM
 UmvlAZxLgfPRJl2iZMUsad6MeCPnisihi+34G7++S3NAPROgianuVvfhyifcCX2Vu9BZw/lNt3u
 Fb/2+pdTYJ/BaaXuE7FBrSYAofjkpIyzatQMkVnxlG34TC14Bi1zXQONS0f1TUXddH2/fBDA==:
 VoSCaoxA69FHy6/qdUdSB4dyy9sJGC8SJEd8xEDQITeldgzsXEFsccxljeU0EyZ97sOLpi+9518
 h2tnjgzkvQDJ+IaVJ3B7A/LN/Vak0pkJelKi9AYULYlEqKMIEN+ABo5aygcW67ZPAWqEpbRadNW
 Qrmbq0yPa/BU1vVvzhnM+14u/WEeBtxMxdRbSYbtWpv5Ntjbo1+/vVnB2kTk9I4/Y+DyqEeRw2v
 X/7g1gBqVXneJ304F9Rf4+LNMyQS731niiuJKVZPqiXTGTpnfepkOQUsjbVVby/fTee7qFIzyK1
 T5vP0DTHRVVB2skNNl2usfTThru7f9Ecn3DE1+ydUFjxiW8xgJebIBdhqeh0nTs69qD48Ef+WlV
 Xq+hC71g96IZhcw2gYvh9+cHBz/DjnoDeu1NLX7RgrjNImEjVp51RQy1mT/wyzyzvAtN7EXiR5u
 8Z9UXW+1EwDwsP+2YKFFothwq5p8VFjR5L6PGJeIGmZ4WQRc1YFBPJgkUGqMobCps+ocBkW7wsd
 4tzMjDVnue+xzzaB0Wxu4HitGEuxkR8/dp6WLYbFR2pmJdQt1WkMsT4wIBVKegy++Ny4Rz7Eg8k
 9C6hsmD2E5WaNog2WnrzFjWsxpyR8i+bnDaqqMK4OZ1AygiBSvI48l2EKCFL4w1NcezBK/Ea4rw
 XE3cqnxg2uW40NOw=
Received: from fli4l.lan.fli4l (p54a1b1f3.dip0.t-ipconnect.de [84.161.177.243])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 5AB09A4C31BB;
 Mon, 21 Dec 2026 20:59:02 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:55784)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xfjXC-000000008Ci-1Pqm;
 Mon, 21 Dec 2026 20:59:02 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Mon, 21 Dec 2026 20:59:01 +0100
Message-ID: <20261221195901.2343960-4-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221195901.2343960-1-bernd@kuhls.net>
References: <20261221195901.2343960-1-bernd@kuhls.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: /
Subject: [Buildroot] [PATCH 4/4] linux: bump latest version to 7.4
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

For an overview of changes in 7.4, see:
https://kernelnewbies.org/Linux_7.4

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
 linux/Config.in | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/linux/Config.in b/linux/Config.in
index 734b4d39c9..a3b07042aa 100644
--- a/linux/Config.in
+++ b/linux/Config.in
@@ -39,8 +39,8 @@ choice
 	prompt "Kernel version"
 
 config BR2_LINUX_KERNEL_LATEST_VERSION
-	bool "Latest version (7.3)"
-	select BR2_TOOLCHAIN_HEADERS_AT_LEAST_7_3 if BR2_KERNEL_HEADERS_AS_KERNEL
+	bool "Latest version (7.4)"
+	select BR2_TOOLCHAIN_HEADERS_AT_LEAST_7_4 if BR2_KERNEL_HEADERS_AS_KERNEL
 	select BR2_LINUX_KERNEL_LATEST_SERIES
 
 config BR2_LINUX_KERNEL_LATEST_6_18
@@ -169,7 +169,7 @@ config BR2_LINUX_KERNEL_CUSTOM_REPO_GIT_SUBMODULES
 
 config BR2_LINUX_KERNEL_VERSION
 	string
-	default "7.3.10" if BR2_LINUX_KERNEL_LATEST_VERSION
+	default "7.4" if BR2_LINUX_KERNEL_LATEST_VERSION
 	default "6.18.70" if BR2_LINUX_KERNEL_LATEST_6_18
 	default "6.12.123" if BR2_LINUX_KERNEL_LATEST_6_12
 	default "6.6.166" if BR2_LINUX_KERNEL_LATEST_6_6
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
