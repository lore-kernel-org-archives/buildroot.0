Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 140C2606A31F
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 18:01:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZeGPyhse;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=V7uBemxK
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E5C7E60907;
	Thu, 24 Dec 2026 18:01:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id f1ay4giMs5dr; Thu, 24 Dec 2026 18:01:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 6AB6B606CE
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798135316;
	b=nmQrdEqsIAEq4jNyaVkZRtTd9r8qxA3FtPtV10Vb2VxpKBJWb9bKy+zSJORt0lh+HVnI
	 L3bYkyj9Y6nRbeZMbrXlnng3xXZiuNErM5VuRhj6IthtN2XB0kqati6mj1W74gXucvNVI
	 UctA1pQ2XUlQ1H4ATQvoGEfL6ko6D7mw4xgAO3m8X0CQsKD+mCq0oInMyAXsjQbttVS9q
	 REknlWo1tie88GZWYyudV8brgj6gykGETROpC9N+bbnFiOovFLWZRWLa57SVtZf3uNrYd
	 t+ZLFDRCzTupxDzNQsE+UfbuGPeyCoJuNwWSzLvI3XBTtnuY4hvTjy6Kpo5xCIJstzg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798135316;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=0Q2SR59vGfQpHYqdv3t+sb4K0n7PvhTFxSafTAXf2gY=;
	b=h16eJ2Nh6BByVtOXI3Ze93orH5ssbBS+A+QGp2de8zHrW9ZAQ0ETz3gkmI/E+Vhg9dtP
	 ynbpp0aSWF02JY5OoBXbUP9Zd77yZQLnv2812nYi+0CWj5qb8AtWOHp2bFZ4zNy+CxcCR
	 bX1wFMdp8hlxTcQsj0RVY7TkQGb1fTETEqZDVgi0Oa1OiI7gGAdpW/XKpwfHG36bz2+Yi
	 5etQERv6qTv0wMn/UTaOhmqK2hRPNt52QBImoht1jybl392vZuSWwOOL48SNPaLuSuzi3
	 ePLPzs3e2ZbuhonG1EaU5CgqWj3ITOI/lkkxjapYSAZzpuMQC18EplWAbYd9hw1Ocsg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798135316;
	bh=0Q2SR59vGfQpHYqdv3t+sb4K0n7PvhTFxSafTAXf2gY=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZeGPyhse0b/Pu3pVQ9t2QB93LCsrYC+QPVbr2vsBcSXb0TATSKX0NvYuRx/APe2Ng
	 k0dGFY8wwdcBHutoAe1ogWTfKsK61eAOikMhkxmFg5DcFh2mdNjvXGmboHHgAWwgVR
	 +TuDTNfuVE7BN5S4Iz4vvZ2zTlP+YaHT6aaSoCu29d7ZOkq4/ZRacrWwVslqNE5Iuh
	 4Ubp5BjvfDxZk9JozXPaMuy6T/pnLlM6+3Ns2kGkrepdnImBB1uRb6pGQGMGe+X/kb
	 SEH6E4XIOlRfgzQXGVZFmq0VmWXHAWehNfQ4NfKJ9H2ZZwySThXvSBU/9pcsTDSvAy
	 RevlkJODMq28g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6AB6B606CE;
	Thu, 24 Dec 2026 18:01:56 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6624D2F5
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:01:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 4C2F2402CB
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:01:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6Yo430OrICrA for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 18:01:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 2EBB04019B
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.101;
 helo=smtpdh16-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=V7uBemxK
Received: from smtpdh16-2.aruba.it (smtpdh16-2.aruba.it [62.149.155.101])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 2EBB04019B
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:01:52 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gn8SxRf5bFTWRgn8SxBSXZ; Thu, 24 Dec 2026 19:01:52 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798135312; bh=rUpJYdygKmUJ9BXepI3wTQ68amPwHeQkKfpKP01W998=;
 h=From:To:Subject:Date:MIME-Version;
 b=V7uBemxKsEEAnwfVG87nAh5HTLyVoHQBy3CiUWjz3d/+rxl0VRNtl0uSX3jZn0/Jl
 y+Ax3BsYWtGzLrYfjAOeF2Cej71jCw9D6gHTBtSWApK60gmc0U2AP7RmO1oueaY7V0
 VWuApqQ9Sb9/6w125SS3/gHZxRhBvFwYvPY55tCpJP+dXusreP9D2HDqsjog5Uokbl
 IWpru1Y7+0xMY7DLcguVaQIXM2atmgAUPXgbQnwCeyduXZov/x1azDNgrePYd4XYOg
 s5ndWXjC72lLeEkFJlsBR3k4ZWLM2qXKiiRDgNcaSGsbN8xSVKIRiODW/GG4ouSVqJ
 K14h5nRs/Ip0A==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Thu, 24 Dec 2026 19:00:54 +0100
Message-ID: <6db0ffe3a347f7cdf62b05c5d9e00ca069fd4be1.1798135259.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <8fd26d8872ffd07e88b05943b4143f858dbf24ef.1798135259.git.giulio.benetti@benettiengineering.com>
References: <8fd26d8872ffd07e88b05943b4143f858dbf24ef.1798135259.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfG8u37KqBlJ44bKm9ykxsRZqSdnj5KwRywP+MXBDaNaqKdAtR4Zsa7ZAYRkiexesu4ex4wWv6HQ9KsZI4LnGG8EGuaka0OGh1VIFIBRswxvyR0ofNDHZ
 RvF8RLcbb459/D8zv/Hc1gwPQGJJrwTEUCnGJ/JGgeHu3Qixs973yHrVpv0snI5UH1FAD8Zmwrse56BKfRvW6fgqJB/Nq5iCeRTq00NNpZjaxrziVTKYU0oe
 /KR3m2pLzbnx1KAEvOlOCA==
Subject: [Buildroot] [PATCH 06/11] package/sunxi-cedarx: use git for a
 reproducible download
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

GitHub regenerated the tarball for b8f52d913f73. All 505 files match the
original archive but the tarball hash has changed. Fetch the same commit
using the git backend to avoid depending on the GitHub archive format.

Fixes:
https://autobuild.buildroot.org/results/f5abaf128e717a97967b28a51be16941e8eafa2f

Fixes: ec128cc9323a ("package/sunxi-cedarx: add hash file")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/sunxi-cedarx/sunxi-cedarx.hash | 2 +-
 package/sunxi-cedarx/sunxi-cedarx.mk   | 3 ++-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/package/sunxi-cedarx/sunxi-cedarx.hash b/package/sunxi-cedarx/sunxi-cedarx.hash
index 048b868982..d7b29239a8 100644
--- a/package/sunxi-cedarx/sunxi-cedarx.hash
+++ b/package/sunxi-cedarx/sunxi-cedarx.hash
@@ -1,2 +1,2 @@
 # locally computed
-sha256  ea7426f83325d247ba0d4734eaf1cb53bab178a81f935e2535ddb3069f70ba84  sunxi-cedarx-b8f52d913f73720e50d8f1b2f8610467b575dc45.tar.gz
+sha256  7eef118a7df260ce762feb63d0a6a980335b6b0ea352d59bdddb8d5ddf274638  sunxi-cedarx-b8f52d913f73720e50d8f1b2f8610467b575dc45-git4.tar.gz
diff --git a/package/sunxi-cedarx/sunxi-cedarx.mk b/package/sunxi-cedarx/sunxi-cedarx.mk
index 5b99f04181..b2721c06cd 100644
--- a/package/sunxi-cedarx/sunxi-cedarx.mk
+++ b/package/sunxi-cedarx/sunxi-cedarx.mk
@@ -5,7 +5,8 @@
 ################################################################################
 
 SUNXI_CEDARX_VERSION = b8f52d913f73720e50d8f1b2f8610467b575dc45
-SUNXI_CEDARX_SITE = $(call github,linux-sunxi,cedarx-libs,$(SUNXI_CEDARX_VERSION))
+SUNXI_CEDARX_SITE = https://github.com/linux-sunxi/cedarx-libs.git
+SUNXI_CEDARX_SITE_METHOD = git
 
 SUNXI_CEDARX_INSTALL_STAGING = YES
 
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
