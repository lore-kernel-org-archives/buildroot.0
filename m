Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A3B3606A31D
	for <buildroot@archiver.kernel.org>; Tue, 15 Dec 2026 01:17:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=dh0c+QNy
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 21C9840621;
	Tue, 15 Dec 2026 01:17:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dva91SlU0KiT; Tue, 15 Dec 2026 01:17:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C26C840623
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797297462;
	b=r8RrJmkVQXmAt/uvlfg5iNkvA9LihpD/RDShYT4Qpf0YwNE2fS1iqf5KuedeBUclRqhk
	 LmdmlSew/GS05OryT5ng3TcUbmixf2Jni++6SkVWqFCfulHotXLwGqleuvKA6ZIMb4hTD
	 xBhrP6vk+p2ocAIIxMTN02xmpSy5xM+Y1lWUqAj0yjEsqTFjXH1h1RYxuBf13IR6MfhDo
	 Y8KvF8+Fcyh7PTAWsoZOos1NaI26QDJ/yqw+QBJlp8Bm0uC48N2bwUn0SoztIrwyg3ypA
	 60ZPpDMJc09lpdBR0c6y49ndxvIxJFw3ttTzD1Sqb2479PLsrtkOGQfIdaus+FD9SRg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797297462;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Cc:Date:Message-ID:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=n8QgR97jcr9T1zTbWFAj7/hfbBB0nayjANPDDRiN33U=;
	b=r8c3LnyR06Y4LfsEVFGPr/kjpq8a7B3MESEcxG/dEjcRdYOCPJS9hVN5WDP6R1qdTS9q
	 kWdH2vdO9+8+X+sVgVBCbBoj+DAUp5zWQ1SObFEk6Y4CDoUMzyVwizdQP7L0+1LP0OwDp
	 LueyFt2GI2ekKTWd3XaFgDQycKqkHW42UDRkcJfpuYAMudaO+aRLxfWlQ7Xx2ofVj4uHF
	 gaWOHocgBXIcNOyB0IMLi/w1hTUJ71PdhvxHpXnj7+UOkk9ieDS3LnSZl8qOYZ8wWP+VF
	 BWzf4Hi8LoJM0TMEOetfWlHAoVbYVJlM/fZZwY51gay6Al8+mvOJd4V9lByV8y2tETA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797297462;
	bh=n8QgR97jcr9T1zTbWFAj7/hfbBB0nayjANPDDRiN33U=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=dh0c+QNy2UpHxPCUemEwjOEhVfIEfYZgUhaD9j9X+SIYZhVc2yhEB86aSIF5gByvN
	 dqd/hl8Q/+LExEIx94f6ZEVEDA64EtYPzbiarLnOqXrlwLO8cTYyw1f4vPsFXa1D7P
	 VV+qNN8vU8VOD+PdJSk7Pk3ltpCsg9AioezzaxIxIYW4F0Ji8+r0XKYCuJYTGXGrfP
	 2Kf+T9GgF9ndj/o24Q/h+NgoX728qzDWOf6xRVAPTnrYQpMTI8/ah6LDTD1czBgLL6
	 FyvNhlO3Js0YSmEn80fI826ZApq3g4VFM4Q93gvdRa2rcm4ED694e1b0ngtp1FCfuv
	 p8Nptw8rn1S5w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C26C840623;
	Tue, 15 Dec 2026 01:17:42 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 121E725C
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 01:17:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id F3673400E9
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 01:17:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yxatO8M-KK10 for <buildroot@buildroot.org>;
 Tue, 15 Dec 2026 01:17:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org B70A840068
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B70A840068
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 01:17:37 +0000 (UTC)
Received: from bubutux.fritz.box (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 9FA372C81E6C;
 Tue, 15 Dec 2026 02:17:34 +0100 (CET)
To: buildroot@buildroot.org
Cc: Francois Perrad <francois.perrad.86@gmail.com>
Date: Tue, 15 Dec 2026 02:17:24 +0100
Message-ID: <20261215011725.1103714-1-buildroot@bubu1.eu>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/libtomcrypt: backport fix for
 CVE-2026-146431
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Marcus Hoffmann via buildroot <buildroot@buildroot.org>
Reply-To: Marcus Hoffmann <buildroot@bubu1.eu>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Backport recent patch from libtomcrypt to fix CVE-2026-146431[1]
in dropbear when linked against external libtomcrypt.

The patch is adapted to the 1.18.2 API, where the functions/ macros are not
prefixed with ltc_.

Upstream commit:
https://github.com/libtom/libtomcrypt/commit/e019291702c064459ee8cbff57fab2098f7f518c

[1] https://github.com/advisories/GHSA-9q88-gf34-vpp5

Signed-off-by: Marcus Hoffmann <buildroot@bubu1.eu>
---
 ...0002-fix-CVE-2026-146431-timing-leak.patch | 72 +++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100644 package/libtomcrypt/0002-fix-CVE-2026-146431-timing-leak.patch

diff --git a/package/libtomcrypt/0002-fix-CVE-2026-146431-timing-leak.patch b/package/libtomcrypt/0002-fix-CVE-2026-146431-timing-leak.patch
new file mode 100644
index 0000000000..37a6eb2f5c
--- /dev/null
+++ b/package/libtomcrypt/0002-fix-CVE-2026-146431-timing-leak.patch
@@ -0,0 +1,72 @@
+From e019291702c064459ee8cbff57fab2098f7f518c Mon Sep 17 00:00:00 2001
+From: Matt Johnston <matt@ucc.asn.au>
+Date: Sun, 6 Dec 2026 22:04:06 +0800
+Subject: [PATCH] Avoid timing leakage in ltc_ecc_mulmod_timing
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+When upper digits in the scalar are all zero, the digit was skipped.
+That leads to a significant timing difference.
+
+Instead use the modulus size, which will apply fake operations for
+those upper bits.
+
+Reported by Lukas Gerlach
+
+Dropbear's exposure:
+Tracked as CVE-2026-146431
+
+The ecc generation function ecc_make_key_ex() is not constant time. The
+difference is around 200us on a modern desktop CPU, enough to be
+observable over the internet. This exposes some bits of the
+per-signature ephemeral key. With repeated signatures this difference
+can expose the long term ECDSA key [1].
+
+ecc_make_key_ex calling ltc_ecc_mulmod_timing.c ltc_ecc_mulmod() skips
+calculation for upper limbs that are all zero. That results in the
+timing difference. For different curves, the rough number of signatures
+expected to extract the private key under ideal timing measurement:
+
+Curve   Arch    Top bits (b)  Min (B/b)  Practical   Expected handshakes
+P-256   64-bit  16            16         ~20-30      ~1.3M-2.0M
+P-256   32-bit   4            64         ~80-100     ~1300-2000
+P-384   64-bit  24            16         ~20-25      ~335M-420M
+P-384   32-bit  20            20         ~25-30      ~26M-31M
+P-521   64-bit  41            13         ~15-20      ~3e13
+P-521   32-bit  17            31         ~38-45      ~5M-6M
+(values thanks to Lukas)
+
+Calculating those values:
+- On 64-bit systems (60-bit limbs), a P-256 nonce uses 5 limbs. When the
+top 16 (=256-60*4) bits are zero a limb is skipped. That happens in 1
+out of 65,536 signatures. A lattice attack needs roughly 20-30 short nonces.
+
+[1] https://www.nccgroup.com/media/ggzhaovd/_rohnp-return-of-the-hidden-number-problem.pdf
+
+CVE: CVE-2026-146431
+Upstream: https://github.com/libtom/libtomcrypt/commit/e019291702c064459ee8cbff57fab2098f7f518c
+Signed-off-by: Steffen Jaeckel <s@jaeckel.eu>
+
+[Marcus: backport to 1.18.2]
+Signed-off-by: Marcus Hoffmann <buildroot@bubu1.eu>
+---
+ src/pk/ecc/ltc_ecc_mulmod_timing.c | 3 ++-
+ 1 file changed, 2 insertions(+), 1 deletion(-)
+
+diff --git a/src/pk/ecc/ltc_ecc_mulmod_timing.c b/src/pk/ecc/ltc_ecc_mulmod_timing.c
+--- a/src/pk/ecc/ltc_ecc_mulmod_timing.c
++++ b/src/pk/ecc/ltc_ecc_mulmod_timing.c
+@@ -95,7 +95,8 @@
+    mode   = 0;
+    bitcnt = 1;
+    buf    = 0;
+-   digidx = mp_get_digit_count(k) - 1;
++   /* The order (size limit for k) is at most one bit larger than the modulus, by Hasse's theorem */
++   digidx = (mp_count_bits(modulus) + 1) / MP_DIGIT_BIT;
+ 
+    /* perform ops */
+    for (;;) {
+-- 
+2.43.0
+
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
