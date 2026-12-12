Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40D87606A31A
	for <buildroot@archiver.kernel.org>; Sat, 12 Dec 2026 18:49:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=P53BnDk8;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=nTGFsNYu
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1430D40B06;
	Sat, 12 Dec 2026 18:49:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9YSkcZpGXhPs; Sat, 12 Dec 2026 18:49:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0A6F4406B7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797101353;
	b=ZWkrIlHZ+BiSmTQ8nB7sgAzM3dW4aDMHJsg6xKjCq9t1ZzHxVtAMDdbfAQcTCrBZ2vd0
	 vY6MnuJW8s9K7KlqgxL/epTxb8l00GPdg+ymI56f6M5V7S3QoNL4jODZMKJ/QMt0JZLEc
	 HLi2PMKqu4teRrDg/NZil/xkkaBxoEfLsogR7xaiPjLXas0RzSAny9lUREiHyBtKNC2PR
	 Uq2YQAzM+A6Rtb0Lz1LjZGJhconn1F0jDHiIJp0d+lKuacQ6XNaOXuU8j76sbLK20Z2EP
	 S6J0vmJ/OY47z2SnpahQgKZk9yCPcy8C8oVhLP+1UsRmKjBJX47EmeacvF9UFpYILiQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797101353;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=6j5X1chAMFSw761hRwQRN9GGMbdHOnHoPgs583C6ElM=;
	b=e+2RL9UT0vOHEHtIQmlJHzFX+xa/O16J+ll+sXCaSkcdB3U+pZUo/trvsK02p7oHTKgm
	 G2Nu0KX6vQsJCymqjfCV44mALGKd8mGWBIGNsMaocKBjU4dbMtpeaMGf2eWf8Kz4h/zgf
	 wjfjrOYMa+i9k7p1Fr7QWRmvq9KxqOdVn64+YpQDmlv/G5lDcdubJd1XKcTb6xVrTjTTx
	 aMa8cSf/PY1j4wOQXGlrgZrT3mDkFIKFs6txOZ2/n28BIbj3/pVXym3yy04r82nR99bdW
	 4A/Xed1kZFFPoWsH7i5QtvdNp1qmA4OPhN5RgUTjtz6DcM2VIpjx3yv4hOFRNS6sGMQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=nTGFsNYu;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797101353;
	bh=6j5X1chAMFSw761hRwQRN9GGMbdHOnHoPgs583C6ElM=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=P53BnDk8xfyNt4il4J3ohZ+2ZXdIEqvRA2ieGkqMbz13uGMIzNdECj5+PDSsV32ia
	 Ny7VxfasunpxTS7K2/9d4+aJhnnoiygzzsVT8KzM/6z1AQb4TUOoCC+DkDcmUEHmiX
	 rF0Jn+RUN26lkQOe1FtCM56C8C/AXLQLo3YWIZb4Jgxx8w+67hZ2FdFWg68IWdxgin
	 r/RRjHp/TRIsckE1m3iD8196lczxrctz/j/8Yuew6o7ssipM7sZI/V7EjA11LZown3
	 uTcRHJ1NR07mMdtKP+Uf657Rlkc3FK3ykQfdDl9tJKbN/N9JSXho70/cMvhChVUb9R
	 xhV4aVTRNruYQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0A6F4406B7;
	Sat, 12 Dec 2026 18:49:13 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id CE31A25E
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 18:49:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B497F406E1
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 18:49:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rPgnVdYv0h4h for <buildroot@buildroot.org>;
 Sat, 12 Dec 2026 18:49:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A6CDC406A5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=62.149.156.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.57;
 helo=smtpcmd0757.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=nTGFsNYu
Received: from smtpcmd0757.aruba.it (smtpcmd0757.aruba.it [62.149.156.57])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A6CDC406A5
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 18:49:08 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id cS9axeZroiOfWcS9axoV7s; Sat, 12 Dec 2026 19:49:06 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797101346; bh=kI5H3tOjtZYrYun4ccit8MbfzUbo3QiS1fAg5F9Oonc=;
 h=From:To:Subject:Date:MIME-Version;
 b=nTGFsNYuNKMv+gpYo+HVayiXzq5TAlFd9HYL1KtHthYev8KgludFgMSnt2w8ADTaB
 PPVbd6rQMMZEsErHob5v4SLk3cziR1nPE2uykkRy0P1cJDwJHX3ciQy62ccaCrWX47
 Pjo87qksufb6N+jF4ZUPLGeBxO8iAT5qnDMI2oN0poSS/4746Oly/ADlDzL01VeY/B
 TiDwawFPElwCxNt3gfgEUjbaizuGrPGEK2oB8DyEOmLELHoCyW2Dt2pjdZi/JMK0qO
 TQehYRMTWCTYKYmJbgCotsyvNwOhiy6/a0LJmPLVx2aj42cVOuSnhMyXk4X0EXzkyM
 LNGSWW9Fz+xvA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sat, 12 Dec 2026 19:49:03 +0100
Message-ID: <6f2e0bc88f36c80f7c70295f4d6ef846cab4a433.1797096534.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797096534.git.giulio.benetti@benettiengineering.com>
References: <cover.1797096534.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfLsmieYuQFtKhwiLwhfOIq5KL0wsEP16rkMA9dNlK7INEyZkVklHuZ7fySXFQE5K10TRYqY6UvS6CF4fvETn4fYReDUI7fHBpHNdeGeC1nVSLnVb59Qz
 m42lKQIENeX4lChKHQ/hNUQpxXROeF4e9/wlkgCjcLIn855x2RejhE37CzarFXugs6B31SIaumM6jpyBa9ipoqdzFljkwgH8ZT8jk1xTouM19vDro6Et/b5R
Subject: [Buildroot] [PATCH 01/12] package/zlib-ng: fix illegal instruction
 on ARM CPUs without FPU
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

When CMAKE_C_FLAGS has no -mfloat-abi option, zlib-ng auto-detects the
ARM floating point ABI: it first checks if the compiler accepts
-mfloat-abi=softfp and, if so, adds it to the compiler options of all
the files. Buildroot passes the floating point ABI through the
toolchain wrapper, not through CMAKE_C_FLAGS, so this always happens.

On a soft-float toolchain, -mfloat-abi=softfp lets gcc use the VFP
registers, for example to copy 64-bit values, in deflate.c, inflate.c,
trees.c and other files. On a CPU without FPU, like the ARM926EJ-S,
any program using zlib then crashes with an illegal instruction, for
example in zng_tr_init():

  vldr d7, [pc, #192]

Pass the floating point ABI of the configuration in CMAKE_C_FLAGS, so
that zlib-ng doesn't auto-detect it.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/zlib-ng/zlib-ng.mk | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/package/zlib-ng/zlib-ng.mk b/package/zlib-ng/zlib-ng.mk
index 448457799e..c2821a4a98 100644
--- a/package/zlib-ng/zlib-ng.mk
+++ b/package/zlib-ng/zlib-ng.mk
@@ -20,8 +20,13 @@ ZLIB_NG_CONF_OPTS += \
 	-DZLIB_ENABLE_TESTS=OFF
 
 # Enable ACLE on ARM
+# Also pass the floating point ABI, otherwise zlib-ng adds
+# -mfloat-abi=softfp, that makes gcc use VFP instructions also on
+# soft-float CPUs that don't have a FPU
 ifeq ($(BR2_arm),y)
-ZLIB_NG_CONF_OPTS += -DWITH_ACLE=1
+ZLIB_NG_CONF_OPTS += \
+	-DWITH_ACLE=1 \
+	-DCMAKE_C_FLAGS="$(TARGET_CFLAGS) -mfloat-abi=$(call qstrip,$(BR2_GCC_TARGET_FLOAT_ABI))"
 endif
 
 ifeq ($(BR2_ARM_CPU_HAS_NEON)$(BR2_aarch64),y)
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
