Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEABC606A31C
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 17:52:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jTfZuaYe;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=WsDz3tau
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8230980A82;
	Mon, 30 Nov 2026 17:52:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NWz9JVxuq-Vz; Mon, 30 Nov 2026 17:52:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3454F80A9F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796061172;
	b=GBgh9A8jqyKXQsSHeqekyN9TnGyqOYzw0MuOpljAQv0Ag4i1cTQQNYxLW2jskKP462GU
	 xj6PwO0aiWJL/cFvNE0ntwOuCpeqxjxkQ4eReBLlW0OKDoL9Zwahm/nFon5DB7pwkQZH7
	 TsTmoIl7icB68qa5q4tLIpX20an/00QG4mQ/u1L+a5yxxFY9KVDbZTjDn41NexlbuoPYr
	 Cy5cUmAI6nt08ZOEaFbByDtDgmlGjkkTEWRG+NP9AEBwFjOaJaeJfW5537rXC8ORnsOQC
	 w0iR1W8aKpcbHd/iOHsFeUD6W7Vrms0eVyAqyPb9yEShodMOkT3/GHPTVsP3PqJOi8g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796061172;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Cc:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=J1I/AU3eOzbsdVrjw6Z1+v7PlqPYdxOhNjgNeKOaHN4=;
	b=oJE/zIxAWTKL26RHuhfVP4//Yg4yVzHuXjHvSie/NY1pk9w/uuXjFyYK1VT64Lu9v7p8
	 46zOAAoQtHQeD5073bLKkbjrsn3lau69urMkX+MY3BDaqUwS9vOLzTqCqVwBL1iUUu9MW
	 +wCthWF+9/GrMZmNTaZwYrCnNR/TXqXEMsoG2mol0/j89i9tJhGAd1btmuSYFqNKJvfZR
	 JOfpamjomNdW5FaJiYCa0zx8B5++iZ/jZ/hed04pWeX3pJGllixQLvVwFZXixDeEjmSLr
	 RdswrEZyrEW9jJamOamjz2ljVfgwPXXqzX3GRjBZOp9tsG8XSJm6ft0/opJLnz9N/2w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=kuhls.net;
	dkim=pass header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=WsDz3tau;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796061172;
	bh=J1I/AU3eOzbsdVrjw6Z1+v7PlqPYdxOhNjgNeKOaHN4=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=jTfZuaYeiRx/QU396iEq3hTV+3PmB1/2cg7VzTvYxtDfTAXgKHrBi/b0Dwi1EmBMy
	 I5nFrHrHrDuXppebs6MMDlHG3HsGhqe6dNlp9CY0j8ObeLVwjKAcbJkJP5/PtQv7d2
	 v4MYtDrOj5IuD1NfgOJCvT7dNZBdOWODvwZCqqZA4KKVHXgs9g0t62aiFSgU279plh
	 c1uIGi0/vEnQNmcSiAtnG9w4qnwJ95xPUFNVPMt83WVKe+Y8UJGX4l44FPKpNxdZaT
	 BTqwFSeBE53JPw+fZmZM1l1D+yiTg2o0pVqPzfZg3vWR0d3GI4k4fS5A/oT+chRZDV
	 b3599JJISmEnQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3454F80A9F;
	Mon, 30 Nov 2026 17:52:52 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 6181A712
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 17:52:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5368E80A9F
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 17:52:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rOyE8LWI9iau for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 17:52:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C96A280A82
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256
 header.s=kas202611250045 header.b=WsDz3tau
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C96A280A82
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 17:52:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1796061164;
 bh=oezCnUIabPSy67gxkHHh9TRP6fjtUnQdMRwMGJNawe0=;
 h=From:To:Cc:Subject:Date:From;
 b=WsDz3tauWuZHuUEEA0yRROuwhGcF98nGDSWMOJJwvVtHkA7SePEwr0tX7XU5j7on1
 UHU0S1G1HKAEWTxMaOcvsLclQkRiO4mJYK5F1XpdoOdDqefyteB1A3hJaWa9zLUGHs
 tLwvatG2/YQPXJCATFMciZiTPR216llor2mSRkOpsOSnhgOaA48+k99AbXTHRYv/Nb
 4FObub+HLSM2KxZP+rrs7ntDoFI94EwTJnIPn4+61qyOVzEeNxmSOoKoGRdmpxRu5h
 /k1apxs+R0w1FvOo5hmRTnscpUMftu7uviJMQ/buPg8Ug3TNuomwvuJylWVCtl7KnK
 taIBFig0kbm+w==
X-KAS-Sym: v3:f51bdf72230551df:CdazCtWQfQR2qUT/yq38gi9AZm8V/aC16CNkxhIgZwFuJ
 jAFFNd8l3oR7IByLZEu6htpGsS89ieEofL1WYTKwoAb3qjWiH5neB4qW3/1ylcKaQPYOX5mtiif
 WXQ1mufcH3t/Rw3sObkdz/QAnWVqJj6Gf6VXcnd8e4kriQtqLghGziFLuZHRGIVKixE9dy5jYFg
 HKO/XLwZb2K0HlMG3SyDY2jVSh0usS/eKS0d5q9L3P9i/bUYrhIQJWgyQoGMWAf/7sMwELzfO2J
 kKOI9vdGoOhJjvZXqP+WEA556So1/eGfdC9Jw3UgECi1vu8sxU1oA5NRsVlmDMU03faUE/jw==:
 vbF985PM3wmIMLD/jxFTebgSOmgavmNjZfIGV+sAViQ02wHAYiR/kQTHGqIxvixEq74ihLLmazh
 FEr98X5KEPVL6C0QR2/D5A09LLCY27D2x+viZtZ7V65pEHsgRK2PTbflUIWdsPdrWK3yFhLUTKj
 NZbnBSrHzJvDUL5CjcwrB/KAcvaWCwuGxpQR2X5PePK7CVkvex3R8FaaofyIbFOlUFNZ5hcSGDp
 CTbicTCKiVGDufaqSkb1h02qx0lPZL2HV1GP3Vh3E0yFm1nvZcnKKqhrpnH8N+jBXpqMmjdXpX6
 r5+4ZTmBVPCz00ZTR4k4EpgkEwivfa9yyzJ1szmMg24EFpEsHVOa+MDW6zz67DV5NblZrLUgxPt
 XdN9axNE4f8NMNjW3qyvQH41MafhSckAd9/v4Nzl5qIKGCgD+m7vokoE5BvKiwvBoT/oks3dutc
 +DLW56FSYyUwG7NollecqInVrQuXTAsUeXYC8hK4OUgY7mqLtpULjWGR7INADF+eqvbEkViR1U3
 EQbP2tLLFqoxzrEW5leLAQwuApyPsToA85N2wll/ejBA/H524T2zYCUR/LjIQYb8esHNLn067xQ
 sncxINBFs8TR/DdjuQtveWGFRTNEoMxUQNklbqm6Dsas7xiIkXPosXoQaQ==
Received: from fli4l.lan.fli4l (p54a1be41.dip0.t-ipconnect.de [84.161.190.65])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 86F93A4C51D8;
 Mon, 30 Nov 2026 18:52:44 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:60414)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.2)
 (envelope-from <bernd@kuhls.net>) id 1xY5YS-000000004g6-0rwT;
 Mon, 30 Nov 2026 17:52:44 +0000
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Cc: Mahyar Koshkouei <mahyar.koshkouei@gmail.com>
Date: Mon, 30 Nov 2026 18:52:44 +0100
Message-ID: <20261130175244.184155-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: /
Subject: [Buildroot] [PATCH 1/1] package/ffmpeg: bump version to 9.0.3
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
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://code.ffmpeg.org/FFmpeg/FFmpeg/src/tag/n9.0.3/Changelog

Rebased patch 0001.

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
Gitlab pipelines passed:
https://gitlab.com/bkuhls/buildroot/-/commits/f41897c7a67da89707da98cbeb88a0aee70eac2b

Building packages which need ffmpeg stopped after reaching the 3h limit:
https://gitlab.com/bkuhls/buildroot/-/pipelines/3131156521

 ...1-swscale-x86-yuv2rgb-Fix-build-without-SSSE3.patch | 10 +++++-----
 package/ffmpeg/ffmpeg.hash                             |  2 +-
 package/ffmpeg/ffmpeg.mk                               |  2 +-
 3 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/package/ffmpeg/0001-swscale-x86-yuv2rgb-Fix-build-without-SSSE3.patch b/package/ffmpeg/0001-swscale-x86-yuv2rgb-Fix-build-without-SSSE3.patch
index 3c171c4ce7..5979b39035 100644
--- a/package/ffmpeg/0001-swscale-x86-yuv2rgb-Fix-build-without-SSSE3.patch
+++ b/package/ffmpeg/0001-swscale-x86-yuv2rgb-Fix-build-without-SSSE3.patch
@@ -10,7 +10,7 @@ Signed-off-by: Michael Niedermayer <michael@niedermayer.cc>
 
 Upstream: https://patchwork.ffmpeg.org/project/ffmpeg/patch/20200223122256.23402-1-michael@niedermayer.cc/
 
-[Bernd: rebased for 9.0]
+[Bernd: rebased for 9.0.3]
 Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
 [yann.morin.1998@free.fr: fix reference top patchwork and SoB order]
 Signed-off-by: Yann E. MORIN <yann.morin.1998@free.fr>
@@ -22,15 +22,15 @@ diff --git a/libswscale/x86/yuv2rgb.c b/libswscale/x86/yuv2rgb.c
 index 2291c84e53..d4e23dce45 100644
 --- a/libswscale/x86/yuv2rgb.c
 +++ b/libswscale/x86/yuv2rgb.c
-@@ -243,6 +243,7 @@ av_cold SwsFunc ff_yuv2rgb_init_x86(SwsInternal *c)
- #if HAVE_X86ASM
+@@ -265,6 +265,7 @@ av_cold SwsFunc ff_yuv2rgb_init_x86(SwsInternal *c)
      int cpu_flags = av_get_cpu_flags();
  
+     /* the converters need at least one block of 16 pixels */
 +#if HAVE_SSSE3
-     if (EXTERNAL_SSSE3(cpu_flags)) {
+     if (EXTERNAL_SSSE3(cpu_flags) && c->opts.dst_w >= 16) {
          switch (c->opts.dst_format) {
          case AV_PIX_FMT_RGB32:
-@@ -275,6 +276,7 @@ av_cold SwsFunc ff_yuv2rgb_init_x86(SwsInternal *c)
+@@ -297,6 +298,7 @@ av_cold SwsFunc ff_yuv2rgb_init_x86(SwsInternal *c)
  #endif
          }
      }
diff --git a/package/ffmpeg/ffmpeg.hash b/package/ffmpeg/ffmpeg.hash
index 41bb586831..ccbb2fe66a 100644
--- a/package/ffmpeg/ffmpeg.hash
+++ b/package/ffmpeg/ffmpeg.hash
@@ -1,5 +1,5 @@
 # Locally calculated
-sha256  8c3850283eb25fa026482078a04051e0be17347b09ef81a0849bec15a96e002e  ffmpeg-9.0.2.tar.xz
+sha256  ca9648b3add91f598ae8fecdddc18d8e58adc210efff22fd14a3ed39664aa7da  ffmpeg-9.0.3.tar.xz
 sha256  019ab331eac814e4995c65dcc8076cc433a64bb4a5d2aa6aef5516922dd691e6  001-ffmpeg-all-libpostproc-plugin.patch
 sha256  8177f97513213526df2cf6184d8ff986c675afb514d4e68a404010521b880643  COPYING.GPLv2
 sha256  246041b6ecf9bc32d718a62c57877c78b5eb397b6467e74ed7ae2626ab189c30  COPYING.LGPLv2.1
diff --git a/package/ffmpeg/ffmpeg.mk b/package/ffmpeg/ffmpeg.mk
index 953c733961..770aca0d95 100644
--- a/package/ffmpeg/ffmpeg.mk
+++ b/package/ffmpeg/ffmpeg.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-FFMPEG_VERSION = 9.0.2
+FFMPEG_VERSION = 9.0.3
 FFMPEG_SOURCE = ffmpeg-$(FFMPEG_VERSION).tar.xz
 FFMPEG_SITE = https://ffmpeg.org/releases
 FFMPEG_INSTALL_STAGING = YES
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
