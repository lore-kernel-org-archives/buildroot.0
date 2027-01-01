Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3ADF606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 15:53:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=G5Sgj8f0
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A0B04807E1;
	Fri,  1 Jan 2027 15:53:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kGVTHxDJIjGX; Fri,  1 Jan 2027 15:53:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org BA0F080B21
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798818792;
	b=QwGilVGvx9GUMsezhM7PQQTLq1ZVzF+2e2oW71Hh31rV6pGEymIpGKJMdnrdtkvGtZtw
	 popPay4DGBnyFskZr37Qh+iqFONYjqr5eOD7/5Al4oPt9NHjjP/w4uIko3ya57kG7uh5C
	 b9dmLBLmUSMO2VX0b4KdRHDzA+SBRBIRZeRvJmr3PYzt87XxLhiOV28/kGjN06h4IsL2u
	 WGYioovJOlrzDNg+BwPZ2VzgsN4VUN5SnT+2mLLeRUg7p2G13irzXn3nIK6K4DW/IT3k+
	 utoPwtEfo/ruWUA2+Ilz3Ln0NANcmxvxcjbCMXZ9ngLnbJGTISfNLoN/THEXANzOqsw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798818792;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-Last-TLS-Session-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Type:Content-Transfer-Encoding:
	 Errors-To:Sender;
	bh=3elJbI6lYtEchHcOBgz8iCw0kps4WD2K2yl5UaY4lII=;
	b=iudZ3y0xkRDUzdMoxBt5UT8ajG6UR98H3MT4wIFOnuyBAeHcvFFPQjAN5KSUEX/Z38VH
	 n0ZsWtz6HoVe5uuK0I2zFFSl5mBilOQtF8BV06seB/T3pknN2n4otGl7zMdrwuEVcbdoc
	 hR+Jm5Wkqbv8f0TsNBJq3fCyajV4KR/atK19+qFIfiQtQYVDa2iZlM9Zeehr5K9Mjj6RQ
	 Vxg8/AU3/tycBjRwVRVKqc4o0wO8NyvaO2Ju1F8eAwy2A8KuVoeEsD7pB4qN48TIZsO5Q
	 9g1fbzfJO8BP96VsrVTGZZhzCXFpmUxbmHEFl5LzC3AGKSychaw53tYWUn8q01abL1w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798818792;
	bh=3elJbI6lYtEchHcOBgz8iCw0kps4WD2K2yl5UaY4lII=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=G5Sgj8f0SCRPlf4BRsz8+vbX2XEz7gVSDsA+6f+M1T4Rtbislp7TLwuV6asOW52OD
	 WWk0Tz7AefGHBVzmPF89ByMdpo7k2VgxWCtnKJ4/D3iQRf5tHcOajhthtp7aUj4fwT
	 uVftOPjgjlhrBhxF3kPNmjWc7WAsDcxv3mL7hymvs+lH1IUy0s1dQCDAeN6Zi3iAXN
	 otIgvmTmKG/0waM/krvrPCP8omuqcEAy2QYDokCVm7fewo8m4WX2hTzRRmeW8+wguK
	 qtwjoUUVHOkyFvfImDdP2+EywiXKEVoobngiLiV1xl4AJfZF0b5li3iqBU4O9ExLM6
	 FAjUuDa589zCw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BA0F080B21;
	Fri,  1 Jan 2027 15:53:12 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id C1A67D5D
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 15:53:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A39D8402A9
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 15:53:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2OVI5oW7q0at for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 15:53:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 1F45D400C7
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1F45D400C7
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 15:53:09 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id DE12C1A03BB
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 15:53:07 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 9CC5A608D0
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 15:53:07 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id A714811550051; Fri, 01 Jan 2027 16:53:05 +0100 (CET)
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Fri,  1 Jan 2027 16:53:03 +0100
Message-ID: <20270101155304.1185781-1-thomas.petazzoni@bootlin.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
Subject: [Buildroot] [PATCH] package/tinifier: needs NPTL
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Petazzoni via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

tinifier is a Go package built with CGO_ENABLED=1, so runtime/cgo is
built. Its pthread_unix.c calls pthread_getattr_np(), which is only
available with NPTL on uClibc. glibc and musl provide it.

Fixes: https://autobuild.buildroot.org/results/502d145dcec61c3350ec7cf4a9191f9ae4072360/
Fixes: 43c580ac9f848449333ecbe4336c2c9f2ba12158 ("package/tinifier: new package")

Assisted-by: DeepSeek Flash Latest
Signed-off-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
---
 package/tinifier/Config.in | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/package/tinifier/Config.in b/package/tinifier/Config.in
index eae8b8f499..4f754a13e9 100644
--- a/package/tinifier/Config.in
+++ b/package/tinifier/Config.in
@@ -1,6 +1,7 @@
 config BR2_PACKAGE_TINIFIER
 	bool "tinifier"
 	depends on BR2_PACKAGE_HOST_GO_TARGET_ARCH_SUPPORTS
+	depends on BR2_TOOLCHAIN_HAS_THREADS_NPTL # pthread_getattr_np()
 	select BR2_PACKAGE_HOST_GO
 	help
 	  CLI tool for images compressing
@@ -9,3 +10,7 @@ config BR2_PACKAGE_TINIFIER
 	  local jpg/png images (it supports parallel jobs).
 
 	  https://github.com/tarampampam/tinifier
+
+comment "tinifier needs a toolchain w/ NPTL"
+	depends on BR2_PACKAGE_HOST_GO_TARGET_ARCH_SUPPORTS
+	depends on !BR2_TOOLCHAIN_HAS_THREADS_NPTL
-- 
2.98.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
