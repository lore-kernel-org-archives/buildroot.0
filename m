Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DAFE606A327
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 14:08:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=NOsqAxVU;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=hETvq/uG
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6907181339;
	Thu, 10 Dec 2026 14:08:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Hgag6PrsStGb; Thu, 10 Dec 2026 14:08:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7553481E66
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796911731;
	b=eFEBetMzl7Ju9xnuOxU90jcAPwPGPFVPbZVrmG25Yu+BZ1nWrRUGBjL8E2nft1UgJWKa
	 tSPSYBt2elkQo+2BEVYUec7QUDYfrml+cfiphNSXjdTi6NPJaEUr10QRKOFyMIADi/D4M
	 yvN3EPRBphM3JGRTqfyVuQCRMH7PO8ohCmxBZN0uZVvNF0iccWL6rdjOVqUowb5bnEAq3
	 wN///73BSqoHCnd2z0+vMSK6/Rf9WikGI0uCPqfPBBLvwHhI0KzebBvEPsG/KxqI2tV1v
	 s8pbuaMMF7F8WNrJFzCxgSs3mQ6m1+Scz+zqSduCJjMOinC9KROt8YYVocuHHDL5nCA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796911731;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=1K2NyhSqiLQcbeKk2HUTrz7zcPoAtBlDhWIWp9Sd1cA=;
	b=CLtenLD9XXBN6+8831ihL1tT6e6q0QfXaXvIaavEajxBvbi4topy2lo6yQA152SfD+W2
	 HhYIEoXE3CN/Gt6I0MHWwrye8u94UOJPpomxypKnZzGGG6Ut/TseZWuVZ5CCQKKWXKXpw
	 RfbBbQ2GbjP4ec2Xw2H0fwlU3DAXo31HXb/ShU0ex08XoTgzMzWQ+byuAtRTqFPg4F6hA
	 ZK3UZ931uyraMCLVIUcdQywg5mZKC/ELoxOX48hY2/aqXO2AEg3//EcSLfXqfEeRqvLE6
	 t+ArhA0khTPwbFyyS5OLLOoNmq5M80BXdSvSCPxWNCmAt25+dLXIZrUuVbwHbZAYzZw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b="hETvq/uG";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796911731;
	bh=1K2NyhSqiLQcbeKk2HUTrz7zcPoAtBlDhWIWp9Sd1cA=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=NOsqAxVUtxZkVOwUKuVECmwxvBXEf9pkpujnVdRgtVJTZBc8O0KV0LzwCXlxCaujr
	 8qp3+07ebT2yP+xUTjpmDDvc6yk8GrSJ+7pKilbIxB8iA17ms/8c3j2Lp4t10+bNca
	 OTORhfbjNKKqpwlyalYz1xRBnTFPAvPgDgXatgsuYlKBjKCmjgUwgwkYflUf3+jTYX
	 pLtSsqQ+iUzQTFLXxwHz3TKJBIMDgxygUv62ZoWg5Gjo9U2HCNI9QUvkfQGrgAe63b
	 gwSlgSOjCxDlh4XjDU3uP7MyD6cUFKNBS4N+yU5dp1+5+kL6hies8oPj5tvIVVYQKn
	 Y/JOZd71xzL2g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7553481E66;
	Thu, 10 Dec 2026 14:08:51 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 46F6D325
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:08:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 37C18812BC
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:08:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kXf2Vbtfokk9 for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 14:08:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org EBD508149D
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.117;
 helo=smtpcmd11117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=hETvq/uG
Received: from smtpcmd11117.aruba.it (smtpcmd11117.aruba.it [62.149.156.117])
 by smtp1.osuosl.org (Postfix) with ESMTPS id EBD508149D
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:08:47 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id bepBxcoWR6VShbepBxX6gk; Thu, 10 Dec 2026 15:08:45 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796911725; bh=DDX9nu5HdJkaOw8nlKoG0FfcUzlXB5VYwYfqtDb5NYI=;
 h=From:To:Subject:Date:MIME-Version;
 b=hETvq/uGZAYihWsuZTN874GEocHaKgSL5XZ94b5oiiMDyjWj0olQNBzeQjRahgk2E
 mm1nZ6wvyaV6EVcVzNqlylfhOVtGjaxAP4jJqjKEido+/V70pUJ4cSvmtDJpNAN4fQ
 SyTVx+/lUJyH2ftL7XTHOUse/Z0116pim/EtBel4E9cxb0B8/RVO2TxbqCT5oBVenG
 LfDR91e03V/Q3UQPjFASkiYAU8Zjtlb4QOmrN5ZGs7eaw1nvRp4GZjtU7YBwKVIUfN
 J96chQDVFZCI4m5mLfKeDizoIcJqGpCeSNhq2fQwVb0zTVetdTYpNIbbJYR2mCwGbZ
 P1ri+ZNqehYvg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: paul.elder@ideasonboard.com, buildroot@bubu1.eu,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Thu, 10 Dec 2026 15:08:45 +0100
Message-ID: <20261210140845.1421817-2-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210140845.1421817-1-giulio.benetti@benettiengineering.com>
References: <20261210140845.1421817-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfN/lFeQDycdp35Oy9Ll0gnpvq3lJyTj6BE+H5Mz2ofSoA54+u1oLt4n0iG2XKfb69Jz320a2nTff6OhQT92HJiAhym5/B5q3VOgdsGUuRG/f3zN+5XUP
 lYNQS2khsgP6Xxrtf0nC9v9Oc9cNOFw16oZyxW1/7ryznvFQsnku1CQZxmJaRvDnqtzVPjGF4XTUyvvHHmUSwVR3+13kkge21fIX0HTRa/XfkObhxJm4E9B1
 kG6nExUt4FmmtV3gnLGAQiemPtvAfsim5fwnocHYh+q7EWZRswo5ZRRxvpDja661DKaFpgLdj0ZEhZUmguEsonIDCRNbFcmGliiENypqTT2xZT+4fGMz7eke
 uW2MwZ7d
Subject: [Buildroot] [PATCH v3 2/2] package/raw2rgbpnm: fix build with GCC <
 7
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

raw2rgbpnm uses __attribute__((fallthrough)), which is only supported
since GCC 7. Older versions warn about an empty declaration, which
breaks the build as the werror meson option is enabled by default:

../raw2rgbpnm.c:471:3: error: empty declaration [-Werror]
   __attribute__((fallthrough));
   ^~~~~~~~~~~~~

Add a patch, submitted upstream, that adds a fallthrough macro which
falls back to a no-op statement when the attribute is not supported.

Fixes: 218a6b7a7440 ("package/raw2rgbpnm: new package")

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
V2->V3:
* add Fixes: tag pointing to the commit that introduced the issue

V1->V2:
* new patch, fixes the build with GCC < 7 found while testing V2
---
 .../0002-Fix-build-with-GCC-7.patch           | 94 +++++++++++++++++++
 1 file changed, 94 insertions(+)
 create mode 100644 package/raw2rgbpnm/0002-Fix-build-with-GCC-7.patch

diff --git a/package/raw2rgbpnm/0002-Fix-build-with-GCC-7.patch b/package/raw2rgbpnm/0002-Fix-build-with-GCC-7.patch
new file mode 100644
index 0000000000..e8463f9951
--- /dev/null
+++ b/package/raw2rgbpnm/0002-Fix-build-with-GCC-7.patch
@@ -0,0 +1,94 @@
+From 6f0e6f460b63fcec17ec45eed34c3690f90f654a Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Sun, 6 Dec 2026 17:03:58 +0100
+Subject: [PATCH] Fix build with GCC < 7
+
+The fallthrough attribute is only supported since GCC 7, so older
+versions warn about an empty declaration, which breaks the build as
+werror is enabled by default:
+
+raw2rgbpnm.c:471:3: error: empty declaration [-Werror]
+   __attribute__((fallthrough));
+   ^~~~~~~~~~~~~
+
+Add a fallthrough macro, as done in the Linux kernel, that expands to
+the attribute when the compiler supports it and to a no-op statement
+otherwise. Compilers without the attribute don't warn about implicit
+fallthrough anyway.
+
+Assisted-By: Claude Opus 5.5
+Upstream: https://lore.kernel.org/linux-media/20261206160819.479904-1-giulio.benetti@benettiengineering.com/
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ raw2rgbpnm.c |  8 ++++----
+ utils.h      | 16 ++++++++++++++++
+ 2 files changed, 20 insertions(+), 4 deletions(-)
+
+diff --git a/raw2rgbpnm.c b/raw2rgbpnm.c
+index fcff6a0..c0cede1 100644
+--- a/raw2rgbpnm.c
++++ b/raw2rgbpnm.c
+@@ -469,7 +469,7 @@ static void raw_to_rgb(const struct format_info *info,
+ 
+ 	case V4L2_PIX_FMT_NV21:
+ 		color_pos = 0;
+-		__attribute__((fallthrough));
++		fallthrough;
+ 	case V4L2_PIX_FMT_NV12:
+ 		src_luma = src;
+ 		src_chroma = &src[src_width * src_height];
+@@ -683,7 +683,7 @@ static void raw_to_rgb(const struct format_info *info,
+ 	case V4L2_PIX_FMT_SRGGB10:
+ 		if (raw_layout_to_grbg(info, src, src_width, src_height, src_stride))
+ 			error("Can't convert RAW layout to GRBG");
+-		__attribute__((fallthrough));
++		fallthrough;
+ 	case V4L2_PIX_FMT_SGRBG16:
+ 	case V4L2_PIX_FMT_SGRBG14:
+ 	case V4L2_PIX_FMT_SGRBG12:
+@@ -727,7 +727,7 @@ static void raw_to_rgb(const struct format_info *info,
+ 	case V4L2_PIX_FMT_SRGGB8:
+ 		if (raw_layout_to_grbg(info, src, src_width, src_height, src_stride))
+ 			error("Can't convert RAW layout to GRBG");
+-		__attribute__((fallthrough));
++		fallthrough;
+ 	case V4L2_PIX_FMT_SGRBG8:
+ 		buf = malloc(src_width * src_height * 3);
+ 		if (buf==NULL) error("out of memory");
+@@ -795,7 +795,7 @@ static void raw_to_rgb(const struct format_info *info,
+ 
+ 	case V4L2_PIX_FMT_BGR24:
+ 		swaprb = !swaprb;
+-		__attribute__((fallthrough));
++		fallthrough;
+ 	case V4L2_PIX_FMT_RGB24:
+ 		for (src_y = 0, dst_y = 0; dst_y < src_height; src_y++, dst_y++) {
+ 			for (src_x = 0, dst_x = 0; dst_x < src_width; ) {
+diff --git a/utils.h b/utils.h
+index 281b520..b32fc44 100644
+--- a/utils.h
++++ b/utils.h
+@@ -28,4 +28,20 @@
+ 
+ void error(const char *format, ...);
+ 
++/*
++ * Mark an explicit switch case fallthrough. The fallthrough attribute is
++ * only supported by GCC >= 7 and Clang >= 10, so fall back to a no-op
++ * statement with older compilers, which don't warn about implicit
++ * fallthrough anyway.
++ */
++#if defined(__has_attribute)
++#if __has_attribute(__fallthrough__)
++#define fallthrough	__attribute__((__fallthrough__))
++#endif
++#endif
++
++#ifndef fallthrough
++#define fallthrough	do {} while (0)
++#endif
++
+ #endif /* __UTILS_H__*/
+-- 
+2.47.3
+
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
