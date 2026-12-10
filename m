Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EC53606A31A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 14:08:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=gvBe4kLK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=GkYiTwpK
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D5F9760A69;
	Thu, 10 Dec 2026 14:08:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Y0vnS2gFeMyn; Thu, 10 Dec 2026 14:08:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4A243608C7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796911733;
	b=setIQ1RhCTDlW0//RB481w5oxt/FcTbXIaF3g6GoHmNKNGCnqt8wo+J/aOn7w3Fk9eZ5
	 NU70qW71KReUk7qDuWfd0xe7GCY3b5/igWViutEBmrkBFksmj3Ub/LkchN8E3/0xLtPNM
	 TuXWSYtwd2qIE5UlER3rlk/nEcmJazUWif3yb5/s9Z751CUb5X2YBeF2A+Ny6Ldytucep
	 zd3yuDeBJSxXsHCRySXY7XhwCjCCiMynpdNN1WtRXfc1Z7wgW3RUxBGpf2pIoA81jAySw
	 AIAda0t1Hgfay6QmxF8I2c91iI7nAPIAIEtPuw03lnJIz0pzi5hBp1uR25EAGgVkvdg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796911733;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=OaKpylf/XUSR1qXQX00iaLC3K5wXvvQh0YsZ3ta9U+g=;
	b=ac4n7/L++Gpxl81Q1+ppYQVW3bWe61VMfYGs1OP3EpdsiC8M0zfAnVArRZC1P6VSbqM+
	 qFxe416v8eeuMT2a3nhuy8osYwwNlNP4mA8la9YGdH4gTM82gv46W2XGlZ28yr9K20BFd
	 Ha2kKYAprPZWf97yRdfDae2kjTx/LgFRzuH2bYartGM2WZ/CMeXspGdDxLTIEhtLfQERZ
	 cCsNTISLhF1AfVzEu8r9K9W1Gl1IGi78ZZQJf74Kcqa10B/kFRJyyAyCzU5uM0a0WgukR
	 swjvwUVeIREB+UUvUc+6dV/F8ZHgGRkrUWEhh8yiXgw9cblR1DkVB7Mudbke30XJTVw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=GkYiTwpK;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796911733;
	bh=OaKpylf/XUSR1qXQX00iaLC3K5wXvvQh0YsZ3ta9U+g=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=gvBe4kLK1VScAAFVjJkEFu8OoKfHJWNLQL/4rM63hwHNV3CFrujVQr2Xoh9ZpXYN6
	 kmB2yiUJVPj40u5YPH24sGjCRmJhOgpFhhodtAw3oMmyKNeP7bnwFUyfhZ3m29FYXI
	 DTqlhazgg6PYLuVJMBoRdLknPE9eAgoMRvFiR49YAcA6KMFp1CL0LHsFe6pithk0m1
	 0juogQzVYuennrFoMn5TYNvxZWgmijA6Y1WPheg6f0cNdVUaBVujROJgMlJxU0j3qL
	 xx7o3wAzljdbzHazOSzLbdAFdilrf9xdDcv81cSsIf/4sQgUA5oP5YZ+eegcj7U42M
	 CRnxCez5QRW7A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4A243608C7;
	Thu, 10 Dec 2026 14:08:53 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 5E358778
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:08:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 50791605D3
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:08:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 50S27FEcijoS for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 14:08:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EBF82608CB
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.117;
 helo=smtpcmd11117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=GkYiTwpK
Received: from smtpcmd11117.aruba.it (smtpcmd11117.aruba.it [62.149.156.117])
 by smtp3.osuosl.org (Postfix) with ESMTPS id EBF82608CB
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:08:46 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id bepBxcoW76VShbepBxX6gP; Thu, 10 Dec 2026 15:08:45 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796911725; bh=rbg7X46xiZ3A5BFuqFuwA6gp3hpuAKwbXKE9ykspeV0=;
 h=From:To:Subject:Date:MIME-Version;
 b=GkYiTwpKgWV1qPx2ys6Oljxv4JhIqkkqwc9DtBORdyYOURuraEIBlcMAgYRqkKESH
 4A71rVjVIzKb3OjUfETrEPbLv7IcUfUgrsZkYd5R83FHvdcC9CzKr5OwqBq4JkuAxr
 yMaVew/qCCGa8HfY5oexELMLx/tmEeiP3T5l3sRelGS5eivoPeas1F0B+As8/Ifwe9
 dzfj98nyk0LvmTAC+BM28EP/oO/LsKCtcSj6vW/GTNZe94bz+m8HAjg8FQvnynGRyH
 parwr1VL8An9Zx7LjXqXJaQgE6rpRtWRiMofSVV+vZioZyjnqf/Js6zxbaWUVIrdxj
 DWl2uJG4pIBAQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 15:08:45 +0100
Message-ID: <20261210140845.1421802-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfN/lFeQDycdp35Oy9Ll0gnpvq3lJyTj6BE+H5Mz2ofSoA54+u1oLt4n0iG2XKfb69Jz320a2nTff6OhQT92HJiAhym5/B5q3VOgdsGUuRG/f3zN+5XUP
 lYNQS2khsgP6Xxrtf0nC9v9Oc9cNOFw16oYNoqSOHh8BjJC2c5MdaKoxF5LnhJKyngOB+96cz9ek4WgH0zmdGyrP1A+Rkmr/GwDG0VGl2NDUjtttskXpb1Ft
 UYnUTiU4UvYROFtcYqqCRHXoC6EsudNHbeCUSUk2dkeZQfdrWglL00ksi4mbv1FywQB16A0qrYwCpHLa+qcDTg==
Subject: [Buildroot] [PATCH v2] package/harfbuzz: fix build failure with GCC
 15
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

HarfBuzz 15.0.0 enables _GLIBCXX_ASSERTIONS, which introduces references to
std::__glibcxx_assert_fail(). By default, HarfBuzz uses the C linker,
which does not link against libstdc++. This results in undefined references
to std::__glibcxx_assert_fail() when building with GCC 15.

So let's enable the with_libstdcxx Meson option to use the C++ linker and
fix the build.

The failure only shows up with BR2_OPTIMIZE_0=y.

Fixes: b82efddfa963 ("package/harfbuzz: bump version to 15.0.0")
Fixes:
https://autobuild.buildroot.org/results/f88449ca8a3846ed2bdbcabc00a701ba73ebd5ac/

Tested-by: Michael Nosthoff <buildroot@heine.tech>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
V1->V2:
* add Fixes: tag pointing to the commit that introduced the issue, as
  also suggested by Michael Nosthoff
* mention that the failure only shows up with BR2_OPTIMIZE_0=y, as
  reported by Michael Nosthoff
* add Michael Nosthoff's Tested-by
---
 package/harfbuzz/harfbuzz.mk | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/package/harfbuzz/harfbuzz.mk b/package/harfbuzz/harfbuzz.mk
index 443896ca94..50e442de74 100644
--- a/package/harfbuzz/harfbuzz.mk
+++ b/package/harfbuzz/harfbuzz.mk
@@ -94,5 +94,8 @@ ifeq ($(BR2_TOOLCHAIN_HAS_THREADS),)
 HARFBUZZ_CXXFLAGS += $(TARGET_CXXFLAGS) -DHB_NO_MT
 endif
 
+# Harfbuzz uses C linker by default, force C++ linker
+HARFBUZZ_CONF_OPTS += -Dwith_libstdcxx=true
+
 $(eval $(meson-package))
 $(eval $(host-meson-package))
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
