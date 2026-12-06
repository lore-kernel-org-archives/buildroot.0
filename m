Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 791F1606A333
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 18:58:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Ebf6eIg1
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3E002406A2;
	Sun,  6 Dec 2026 18:58:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id e0_hp86IeaXn; Sun,  6 Dec 2026 18:58:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3122E406A4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796583508;
	b=G/E1DH+QAi7+4dglz+PjVsHlfJhlbcuT/Ow5JY0MNh2R6XYrXSzxSwh5GEciOUIEC+mq
	 kJ+1UaBb49dY4mWgdedc0aP0dGIKW+lA2ziOzPmjL4fIZ2gvZgn3xUF0FwAP5YVPTTFqU
	 bKAMZ2q1eK7eB3NTB7slIH2AQO7xhwFIDpT6NYsySKzfLHJzTIB/uLGTQ4NOKZxuaobP/
	 OUVQiF1o9LFtCTMi0Q57kJt6oON7RvsJOuK0PJzldiv1qatkorboBqZiiQe/ZDRogybnj
	 ygX9lWOM26wBJ436xVrAOSy548OSIuCAEkNJuaQFWfvnydIvMQ7wXaZeV9ujZfxSCFw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796583508;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:To:Cc:
	 Date:Message-ID:X-Mailer:MIME-Version:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=QjUli0x/EoNLGpOjZWmlJ6MRu0jt1kf/I6LQEvoHdaQ=;
	b=S4drl3uEPtzVWwG1xhEB7PDxnwtAsNpHoqIvXrx0BZwNBB+f7H0tvIhRnm/gL9q4M2OP
	 s7KwUS4fPnnbJf1VL9rA4El0iylDsEKcgqAtk7IhvMlCyVeXnu7s7eFn3LxfGAjkewDnf
	 WTLNN1u77P8cUD6k8bATNOuWvu7NDLiVDyuqAlPGcthOOjHU2gukmyBcfYnHDHOpVy5Gz
	 6AfbF73pDRpprpxbcZTDfoS1SzDuy06RqVurnWfAGy7n3MwiILkC+ofmgdOuyAWhZiM7G
	 fHeC8TXsRr1mfXgcPOwuq/qceA42XezNJNuRwUZ4knYzmrWPCsYPWgDMh3yKAVfnBrg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796583508;
	bh=QjUli0x/EoNLGpOjZWmlJ6MRu0jt1kf/I6LQEvoHdaQ=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=Ebf6eIg1CkreaCMGwfReNEYsIsmcJ7QZNx6c8hVMKZnPzyd1ptTJgH2j6rO7FaKgk
	 8/sr6Q4uUzifvhmof1EGmr86YadhMX0rXraZg2TbibpkcWlpSN/mnk+08/rTzON9Ct
	 N003/JTsRHnaDnWp8YmmLXy3tSMRQgfeU+W2Zno1slbSEkvyvXPcj/jb8pBD1K4E25
	 az1j531ph5S4TSFC7HZgSpJQdNxmSOHT5DE6EI+4JEhCC64iBFbVLmKEczlFvotUO6
	 Lz1ZmCmmy0B3HgZK+uqix1MyERYML4kJ69Gz/HKF1U0vwnYd+vuQqAb+mtDUMJwOv1
	 Xp3g3tYWfmCLg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3122E406A4;
	Sun,  6 Dec 2026 18:58:28 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id A415B76B
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 18:58:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 89C8E40079
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 18:58:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tUwUuWurG-tg for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 18:58:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org E900840116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.17.20;
 helo=mout.gmx.net; envelope-from=ps.report@gmx.net; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.17.20])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E900840116
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 18:58:24 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796583502; mf=PHBzLnJlcG9ydEBnbXgubmV0Pg==;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.net;
 s=s31663417:rsa-sha256:Z9DhdJe8ZC/vrdZ64aIdeS3z5jX2
 pnLbLf44PTup9xLthrDl3MCF8pJpFLy0dS2HfGUspRWX6gLf5D6GaNW2cC+oPeyVymu+lRD3rkx
 /nIrwqDf7CDdG4vXdwdzRX+RN30XTnmnBbvI02VoILRGmlFvnRQvsH1xVWbI+VSIycnMVj/GZPy
 it/bos1+otGvZxoS1AP7AerqTV9JRlhcm34JvGRwFtStQNiK3WXga6fJN8qx5g8SlOAbRWJf/yc
 N9sdV0uLt51IxhVtsDO4MBeJB9w14dBtu8304FkCfBtUi74SLqieHSubeSdrf05BjEhiJd0GqZZ
 jYSRXVzr00uVVA==;
Message-Instance: m=1; h=sha256: /PzKL7C7fA/dYGOX6ARgW7E6cT0/l27cMSkPdAffINs=:
 XKMEtqbJzordZW7V+lWg0Xqwx9K6TtjLuqoaRunKJ3Q=, sha512:
 g7ttdPy+LDLXdI3U0GoMYrCPXL2ibCO1TsFU0QQhBoOkIqCfrv//4+LNuSqteFORxM5n+2mdf8Z9A7n5H1YaAw==:
 No/07SXoc73fU5nNCRdXxu+zSd1U892vEQZj+gtSiINY7APlpan6dpWcU4cGpEpUI4PV+aiJIY/5ZVZNzu5h5A==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MvK0X-1yQjbL04NV-00xgHm; Sun, 06
 Dec 2026 19:58:22 +0100
To: buildroot@buildroot.org
Cc: Murat Demirten <mdemirten@yh.com.tr>,
	Peter Seiderer <ps.report@gmx.net>
Date: Sun,  6 Dec 2026 19:58:20 +0100
Message-ID: <20261206185820.370764-1-ps.report@gmx.net>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Provags-ID: V03:K1:hgaTywD7pkKwUyig6o0xc1viGbKqckFqQNa3EG935IuRJv3KjFS
 0LBv7T9ljw3ldyYBSWa+hxs/CXiIq4nxaOnCAWYUxJLaLfYmLj2OkQhK5gfa7e5IwK67m3u
 DZoKEw4AQ3ktU+oukdj1hcvUxZwFC1V0l0rWhum7rh7BurIh74bITEtaTCGn8tIrue3M+Jj
 zDFIelXs2CU/XFqMS9npA==
UI-OutboundReport: notjunk:1;M01:P0:l5GqpbtSQbw=;GHgXVhhU5tylF25CP9QjH1Xm7G/
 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
 fCV2nlSFwfedqZ4uPPbaMTXHCajg==
Subject: [Buildroot] [PATCH v1] package/jpeg-turbo: security bump version to
 3.2.1
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Peter Seiderer via buildroot <buildroot@buildroot.org>
Reply-To: Peter Seiderer <ps.report@gmx.net>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

- bump version to 3.2.1 (for details see [1])
- remove 0001-libspng-Really-remove-gamma-correction-code.patch
  (from upstream [2])

[1] https://github.com/libjpeg-turbo/libjpeg-turbo/releases/tag/3.2.1
[2] https://github.com/libjpeg-turbo/libjpeg-turbo/commit/0da22762971551462cfad8f0b11cfb037472a4e8

Signed-off-by: Peter Seiderer <ps.report@gmx.net>
---
 ...-Really-remove-gamma-correction-code.patch | 113 ------------------
 package/jpeg-turbo/jpeg-turbo.hash            |   4 +-
 package/jpeg-turbo/jpeg-turbo.mk              |   2 +-
 3 files changed, 3 insertions(+), 116 deletions(-)
 delete mode 100644 package/jpeg-turbo/0001-libspng-Really-remove-gamma-correction-code.patch

diff --git a/package/jpeg-turbo/0001-libspng-Really-remove-gamma-correction-code.patch b/package/jpeg-turbo/0001-libspng-Really-remove-gamma-correction-code.patch
deleted file mode 100644
index 594e28f65c..0000000000
--- a/package/jpeg-turbo/0001-libspng-Really-remove-gamma-correction-code.patch
+++ /dev/null
@@ -1,113 +0,0 @@
-From 0da22762971551462cfad8f0b11cfb037472a4e8 Mon Sep 17 00:00:00 2001
-From: DRC <information@libjpeg-turbo.org>
-Date: Thu, 16 Jul 2026 12:09:54 -0400
-Subject: [PATCH] libspng: Really remove gamma correction code
-
-We really don't use it, and fpclassify() apparently introduces yet
-another libm dependency in some cases (although I can't reproduce that.)
-
-Fixes #904
-
-Upstream: https://github.com/libjpeg-turbo/libjpeg-turbo/commit/0da22762971551462cfad8f0b11cfb037472a4e8
-
-Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
----
- src/spng/spng.c | 20 ++++++++++++++++++--
- 1 file changed, 18 insertions(+), 2 deletions(-)
-
-diff --git a/src/spng/spng.c b/src/spng/spng.c
-index 06249d68..aeadb67e 100644
---- a/src/spng/spng.c
-+++ b/src/spng/spng.c
-@@ -353,9 +353,12 @@ struct spng_ctx
-     int widest_pass;
-     int last_pass; /* last non-empty pass */
- 
-+#if 0 /* libjpeg-turbo: Eliminate unused gamma correction code, which
-+         introduces an unwanted libm dependency */
-     uint16_t *gamma_lut; /* points to either _lut8 or _lut16 */
-     uint16_t *gamma_lut16;
-     uint16_t gamma_lut8[256];
-+#endif
-     unsigned char trns_px[8];
-     union spng__decode_plte decode_plte;
-     struct spng_sbit decode_sb;
-@@ -1742,6 +1745,8 @@ static uint16_t sample_to_target(uint16_t sample, unsigned bit_depth, unsigned s
-     return sample;
- }
- 
-+#if 0 /* libjpeg-turbo: Eliminate unused gamma correction code, which
-+         introduces an unwanted libm dependency */
- static inline void gamma_correct_row(unsigned char *row, uint32_t pixels, int fmt, const uint16_t *gamma_lut)
- {
-     uint32_t i;
-@@ -1785,6 +1790,7 @@ static inline void gamma_correct_row(unsigned char *row, uint32_t pixels, int fm
-         }
-     }
- }
-+#endif
- 
- /* Apply transparency to output row */
- static inline void trns_row(unsigned char *row,
-@@ -3302,7 +3308,10 @@ int spng_decode_scanline(spng_ctx *ctx, void *out, size_t len)
-     const struct spng_subimage *sub = ctx->subimage;
- 
-     const struct spng_ihdr *ihdr = &ctx->ihdr;
-+#if 0 /* libjpeg-turbo: Eliminate unused gamma correction code, which
-+         introduces an unwanted libm dependency */
-     const uint16_t *gamma_lut = ctx->gamma_lut;
-+#endif
-     unsigned char *trns_px = ctx->trns_px;
-     const struct spng_sbit *sb = &ctx->decode_sb;
-     const struct spng_plte_entry *plte = ctx->decode_plte.rgba;
-@@ -3529,7 +3538,10 @@ int spng_decode_scanline(spng_ctx *ctx, void *out, size_t len)
- 
-     if(f.do_scaling) scale_row(out, width, fmt, processing_depth, sb);
- 
-+#if 0 /* libjpeg-turbo: Eliminate unused gamma correction code, which
-+         introduces an unwanted libm dependency */
-     if(f.apply_gamma) gamma_correct_row(out, width, fmt, gamma_lut);
-+#endif
- 
-     /* The previous scanline is always defiltered */
-     void *t = ctx->prev_scanline;
-@@ -3768,6 +3780,8 @@ int spng_decode_image(spng_ctx *ctx, void *out, size_t len, int fmt, int flags)
- 
-     /*if(f.same_layout && !flags && !f.interlaced) f.zerocopy = 1;*/
- 
-+#if 0 /* libjpeg-turbo: Eliminate unused gamma correction code, which
-+         introduces an unwanted libm dependency */
-     uint16_t *gamma_lut = NULL;
- 
-     if(f.apply_gamma)
-@@ -3807,15 +3821,14 @@ int spng_decode_image(spng_ctx *ctx, void *out, size_t len, int fmt, int flags)
-         unsigned i;
-         for(i=0; i < lut_entries; i++)
-         {
--#if 0 /* libjpeg-turbo: Eliminate libm dependency */
-             float c = pow((float)i / max, exponent) * max;
--#endif
-             float c = 0.0f;
-             if(c > max) c = max;
- 
-             gamma_lut[i] = (uint16_t)c;
-         }
-     }
-+#endif
- 
-     struct spng_sbit *sb = &ctx->decode_sb;
- 
-@@ -5000,7 +5013,10 @@ void spng_ctx_free(spng_ctx *ctx)
- 
-     if(!ctx->user_owns_out_png) spng__free(ctx, ctx->out_png);
- 
-+#if 0 /* libjpeg-turbo: Eliminate unused gamma correction code, which
-+         introduces an unwanted libm dependency */
-     spng__free(ctx, ctx->gamma_lut16);
-+#endif
- 
-     spng__free(ctx, ctx->row_buf);
-     spng__free(ctx, ctx->scanline_buf);
--- 
-2.47.3
-
diff --git a/package/jpeg-turbo/jpeg-turbo.hash b/package/jpeg-turbo/jpeg-turbo.hash
index 40314214f9..74d06c5cbc 100644
--- a/package/jpeg-turbo/jpeg-turbo.hash
+++ b/package/jpeg-turbo/jpeg-turbo.hash
@@ -1,5 +1,5 @@
-# From https://github.com/libjpeg-turbo/libjpeg-turbo/releases/tag/3.2.0
-sha256  6f30092cef9fb839779646608f4ee14ae3cbac989c47fa05e841b0841f09878e  libjpeg-turbo-3.2.0.tar.gz
+# From https://github.com/libjpeg-turbo/libjpeg-turbo/releases/tag/3.2.1
+sha256  c27ad72a68da151177929aa969ae773a2da5ac2af9ce946079314fdac8cece7f  libjpeg-turbo-3.2.1.tar.gz
 # Locally computed
 sha256  ba6bceebcba0fdd35488477c2cca8c4632ce82c74dbfbc87d886ce6fc4433579  LICENSE.md
 sha256  75815e3bf6484201a3c3d17a1bbf10f2e8e3237f84df10a2357ea896db2a81d6  README.ijg
diff --git a/package/jpeg-turbo/jpeg-turbo.mk b/package/jpeg-turbo/jpeg-turbo.mk
index 073a607188..a6b2cdd7af 100644
--- a/package/jpeg-turbo/jpeg-turbo.mk
+++ b/package/jpeg-turbo/jpeg-turbo.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-JPEG_TURBO_VERSION = 3.2.0
+JPEG_TURBO_VERSION = 3.2.1
 JPEG_TURBO_SOURCE = libjpeg-turbo-$(JPEG_TURBO_VERSION).tar.gz
 JPEG_TURBO_SITE = https://github.com/libjpeg-turbo/libjpeg-turbo/releases/download/$(JPEG_TURBO_VERSION)
 JPEG_TURBO_LICENSE = IJG (libjpeg), BSD-3-Clause (TurboJPEG), Zlib (SIMD)
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
