Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A00A9606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 16:59:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=hW4ufZBH;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=NoKIiqqy
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6B91F6069F;
	Sun,  6 Dec 2026 16:59:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jrV4CpxxJdjN; Sun,  6 Dec 2026 16:59:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E0BF360673
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796576347;
	b=jDmT04debmlwWW0TZvSoo0yyp7wGRTJzlxucVkJov4FVp3ToQQZEXzlf5G8CPxZ88pvs
	 MD1SSa+QmRgRRes04xbc2HHLpFsaEs+WmGEoGiNJeOEf5BrgnTSipHvhrRWeKMh/vEyjQ
	 KiWebtgGNejacgX5ojQaZnbn3HKn71mPus0nIIjZ9CgVg9HiThZcKZG9CKY8ofYgfoDqE
	 WpR9gffSWSv6LsTSt6k5gCbUu6bu4oOykmoLSjISAEpp6gTx3KALkCXdGBbrlPShEsRXG
	 5HoGDEPgjxyn4kIRNWS8ICeWmz8ktdWRpXeRE1Hwrp/nxAVa7yZ9tflsXnsF8hEgBXA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796576347;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Xm+UW5Uijdp7nOMsuDcVofK4HuOWE6R/kQffxIIMZ3A=;
	b=cp/CN9HmQlRrd/FijYW2Gl1wjaAVJ00ttmp9QKaZSKp8Y1qe/oiZLQuJEd94N0Yrkjgr
	 7whe9GtGqOH/LotbWU1XLks2GovhyG+FbFfzhdj55ZRVSMxvzt1inBmu+d6cC9c2G1qRU
	 xOh2HLxQhidlnPpAyfQbDfgpRQvnXx3uDbaSIduaBpWuqNeyKq8Ft/5dQeGqSA68rJAnc
	 dNd8cMQVE1dMjHKOPuyCwcFc/IDofq5V7HUcQDZv/6vAY/lJLe0OFsS16wJy9MkrUIVCQ
	 APVkPGNcFuZHN56e+xDIr2/lhJf4kTawb+ga1QozK42pH4PTkraynC1C+WMKtV6IlQQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796576347;
	bh=Xm+UW5Uijdp7nOMsuDcVofK4HuOWE6R/kQffxIIMZ3A=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hW4ufZBH1oTGaF8MbtTWFDIBRbf8NIVIz3kf5z7Mks8qaDZi2sOkO7b8lzzbvj7+3
	 9CQqXHkFYfsU4v1Se+hO+sjy4ltOERi86GCizIM/ziZ5upVUOej5pZncR0REOyG+X5
	 Rc53yX5UiGMg5dRStP2HP+ful+t9eY/Y0f5bjUWKY+IZU8OmQXXzRDpHp/1H2F+skR
	 fFZ05RBnwRps1XpMvM1WpHhDiTz8GGd1sy03WI390uAnRiOYCShnUJXnEK9LTVPl+c
	 9qfK7sFiVtOAfVh4FuOoUlcgv8HFxD52A8OqSBEjhfq0LaPbzQpOg12ydeqNUl60vb
	 uOzTwK78Abo9A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E0BF360673;
	Sun,  6 Dec 2026 16:59:06 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 19AAF2FF
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 16:59:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 1755F4069B
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 16:59:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9W5bYXExHg9s for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 16:59:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8DEAA40698
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.117;
 helo=smtpcmd03117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=NoKIiqqy
Received: from smtpcmd03117.aruba.it (smtpcmd03117.aruba.it [62.149.158.117])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8DEAA40698
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 16:59:02 +0000 (UTC)
Received: from localhost.localdomain ([87.20.76.210])
 by Aruba SMTP with ESMTPSA
 id aFZjx1WOGuR3TaFZjxG4fc; Sun, 06 Dec 2026 17:58:59 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796576339; bh=0S0mSScKcdR/ADZIERRVQmFr/MGEZHlgDh+HFwSWugA=;
 h=From:To:Subject:Date:MIME-Version;
 b=NoKIiqqycuy21XTxGnVanLlD2uS+fVMJ/0YqfJQrhYAY0tWzS0253J2a7Iu/fLTJw
 9ix/ewrQO4okR648tWRy2dn5dcDCi69H27mQ1+1QeYsK5h9mEn6FFHunh5RnBFSzrr
 KN9MTztyfjpeSwDWEhcRmW9VsAK9b5x8gpK+tZhpeQ9zG31/P22KBD3N+2qHBIfy4B
 GzMAMZ4KjtpWLiHASJL5Ei5IYRCgT4CwhI3WpAzxdLtwD8FO40nFzoOchuuNSribKd
 JzzLDR4bDjW3XS359IWQkslBxcLkPqJmzFzdLhPTqxvXbzGeLoZMLRPb3Dj0aZ1L9e
 a+sb5aMcbtBbw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Paul Elder <paul.elder@ideasonboard.com>,
 Marcus Hoffmann <buildroot@bubu1.eu>
Date: Sun,  6 Dec 2026 17:45:43 +0100
Message-ID: <20261206164548.1613416-2-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206164548.1613416-1-giulio.benetti@benettiengineering.com>
References: <20261206164548.1613416-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfJ70uytVQRscoPx7VNDeywyWuPi/y0HkMoYqktSF6QBudmAuXBi7byC1JZ7evtnCAeHCN8BzT7CGZLQ8SG86/3W2iSoJUJtgSNOAVtDZnIQZHxUpBsC2
 N3Pazw2WHWpS7mTfAXs+hiDTCmGFwNZiSqPjVU3JJu9ZnI5ReKfzO6zko4af+9UC+cNpU4m5M5nxeCarTCrlWjtUHMU34eVDOPaD50JA/ZZLkiKZBT6AeABc
 hXxLYwILQAW++xEIEJDfFsQD2KQLeBGMwCWIatlcRl569JoMLO30SCGGvVr8K1mv/0T3KrCg7cHhiZAURfQsK8XMZ333wbN6Smr2Rztu6Vh2W9FlfDQzVT4X
 tPYQ7FRf
Subject: [Buildroot] [PATCH v2 2/2] package/raw2rgbpnm: fix build with GCC <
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

Assisted-By: Claude Opus 5.5
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
V1->V2:
* new patch, fixes the build with GCC < 7 found while testing V2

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
