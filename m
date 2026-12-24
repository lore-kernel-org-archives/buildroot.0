Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED6A6606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 08:55:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=F1UT9BrR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=kKKyALZZ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CA0C540D7C;
	Thu, 24 Dec 2026 08:55:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id causzv13eGLK; Thu, 24 Dec 2026 08:55:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 2CDB740D79
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798102510;
	b=ZtJDnd3IwA5u9IiVJooidNWoW8SEWFe7C/LnAZRfwXmBVSyTlzcTt9E2WnyxIPaoiR0d
	 h6MkjCIT2MmL/MvAq4SKmpqtPoCa8M61tc/IDcG9s/i1i9tqzolDGdTcg34s0iBgjH8oz
	 qWcMx9WEJdc8wt9VbCCVfyBEYKTaqiaiPWCH8o7xARRNa6axXAL5b5LSnJDaPPytDEP/Q
	 xsSYE/7Se7h9OojPdjLw9V4wRwhWsweANZxhbVPZZnUs913qGTD7++kb586s/y5GpejB5
	 0I/aZ1pZaJDxPEGw17UE5uGnWKUDISM08OAu4lvJ4dPeqR+JhmeSPlIddKi7Apn40kw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798102510;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=tRN6KBnhfnIHwEZ7Z/Jkg59/T47aW374LnlrdDyRV0k=;
	b=RWau51o6jbOIebe7ei+qb2iWyg+mxxpFQycCsUYqQ85kCf/7H+Oexd7frBUd8WHH5scx
	 pSTW6If3ocAX0nOQP0Bqz1Pc8pbQNUn7IcDLvp6O0etnpyTU3gzLA3vzAjw0caLto8LFs
	 y2mGnroxE4IJC1sjTxlR5a//hP98gbS2GpIGB86JJuklLe5I9AZV3c1m3WLKTuUY54Lfd
	 ClQcEt0wHEMTuec+lXyVhG21n941sgp2ilfFmdeoN1VcyOtXYKcjQGmkdHN8CKBe6yVjR
	 s/P8pWRRgxiJ4vZ8CjfCft+gz5/PwlN9w2nVpTI1r8ttfNSNxORc2w2ZOflC7r26rrw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798102510;
	bh=tRN6KBnhfnIHwEZ7Z/Jkg59/T47aW374LnlrdDyRV0k=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=F1UT9BrRWYmoNjI12AhnWle8jfuF2nDItm00s32iHB/8xnhEPb/5+lnJmbswTw2Gg
	 XDoiV1ryX/JsjTNyTR6LjtUBMq0l1MN8WsWrDJe4Gxi2w3L7vFShHXpe5S3aGK652x
	 XaMkG0WLAI7jV3huRZQw6M2fFJy6y2/WFGEI/zE1IwsEwnTJNkae03gbt2Zm9NZZoc
	 VZGPg3lGs1tAroDGNsqg2YsAXGo+fW4ufWCkhPSY0zkAj62L8yB9Ki4tZVMBBFJA+6
	 ukCSPP/UCnIa1mftzzq2aBn2Z3FMIOT7yP+iO/vxOewg9OxsLAT8sS/OSp7NbWwPKV
	 CXPorNTeTYPuQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2CDB740D79;
	Thu, 24 Dec 2026 08:55:10 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 3B0C2D35
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 08:55:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1EE5B400B3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 08:55:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id b93_KWpfFdiQ for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 08:55:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org EA3944008F
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.116;
 helo=smtpcmd11116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=kKKyALZZ
Received: from smtpcmd11116.aruba.it (smtpcmd11116.aruba.it [62.149.156.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id EA3944008F
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 08:55:00 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gebBxFvaz6VShgebCxmkAU; Thu, 24 Dec 2026 09:54:58 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798102498; bh=uYgtpKdJzOW3WBgZLsxY1kZymLfBZMKRFiSuO3mf48o=;
 h=From:To:Subject:Date:MIME-Version;
 b=kKKyALZZNmuunohGSFwjPAPg9nvcFPTvnzFvaLN+q6qiigXUrTRO3bUabWCOTf3Ra
 5Ob6CPxbPL93pvoVtGmhD3BgASE4PcHkp/gKtpRiTpxP1LP+wYofctQxjjsjVp2PrA
 7X0mkTWRdr4aU+dzXUHkoLd/nDJmyrhTYsc8EhHRZxH4Ei/kCcIiGagrGD6eQa+oAM
 8Aio2eWozWvHYBqww6MgxLTt8wTGhaUTR93myS360OjO4iomc1/nU1LYAEIl+NnkIR
 CSd4DydBl77spbasDzTQDk4dD/68mzSbIGC+geedtjXwOI8HbNHBpeMc3mL2kd1D4X
 0Uwwh+KXeZh+w==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>,
 Olivier Schonken <olivier.schonken@gmail.com>
Date: Thu, 24 Dec 2026 09:54:53 +0100
Message-ID: <f4afbba2ee7bca78b0f774bc2837299494e5b17a.1798102464.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <150a6b627427b1d822dcb7084471ef5faa2216e5.1798102464.git.giulio.benetti@benettiengineering.com>
References: <150a6b627427b1d822dcb7084471ef5faa2216e5.1798102464.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfCarxMqrbftAYRcZ0VzUQxuXFNLRUcy+fkj76381q4s6IxcOJdPpgC4jmxthr5pX65nN5YyJ9+acvr1I8dqGh6iyGUIQp+fWFceXIDpL8g97igKTgZDU
 Bw4ClRoZnbZS9HDxoEpcwl1QwA5ozCjJ48TwyCYh1M//c6JXqIFqm6app/FmnZ30m79vZ0r6I5EmaA4L1vywFo7sYlq8XJ51U1or9qPLD/oSABX2LXstE4s0
 U0Ci0Zaawh5aIwMQwz6+Wcx5idVXqYVc7He53PacOiXlRVABWE/uD134SVqKkdUdT9Xk6m6LlZT32Dmby9uLaw==
Subject: [Buildroot] [PATCH 09/10] package/qpdf: needs wchar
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

Since version 9.1.1 QUtil.cc uses wcslen() to convert wide command line
arguments to UTF-8. This code is also compiled on Linux, so the build
fails on toolchains without wide character support.

The only reverse dependency, cups-filters, already requires wchar.

Fixes:
https://autobuild.buildroot.org/results/912770cffeeddf7ffd083ab0efb072825c11d123

Fixes: b7c1ab49cdbd ("package/qpdf: bump to version 9.1.1")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/qpdf/Config.in | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/package/qpdf/Config.in b/package/qpdf/Config.in
index ccb6715110..d44bf753b4 100644
--- a/package/qpdf/Config.in
+++ b/package/qpdf/Config.in
@@ -1,6 +1,7 @@
 config BR2_PACKAGE_QPDF
 	bool "qpdf"
 	depends on BR2_INSTALL_LIBSTDCPP
+	depends on BR2_USE_WCHAR
 	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_10 # C++20
 	depends on BR2_TOOLCHAIN_HAS_ATOMIC
 	select BR2_PACKAGE_ZLIB
@@ -16,7 +17,7 @@ config BR2_PACKAGE_QPDF
 
 	  http://qpdf.sourceforge.net/
 
-comment "qpdf needs a toolchain w/ C++, gcc >= 10"
+comment "qpdf needs a toolchain w/ wchar, C++, gcc >= 10"
 	depends on BR2_TOOLCHAIN_HAS_ATOMIC
-	depends on !BR2_INSTALL_LIBSTDCPP || \
+	depends on !BR2_INSTALL_LIBSTDCPP || !BR2_USE_WCHAR || \
 		!BR2_TOOLCHAIN_GCC_AT_LEAST_10
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
