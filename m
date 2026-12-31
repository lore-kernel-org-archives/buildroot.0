Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 837DE606A31F
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 15:16:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=MRiMjJLL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=kvhD0Dxw
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 10ADF405AB;
	Thu, 31 Dec 2026 15:16:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jnTvTpuCh7i5; Thu, 31 Dec 2026 15:16:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 1AEF240612
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798730198;
	b=SVByoaCpObMXUUXIfSmbRq7fbTXncWzR5uYUM8lQgcDhQ/M6inEskR3POiTMQKMoAXlr
	 qaUQJt0YztkfTtMz7GxA7lxutIkqeebzldv3MoYqtBxKTOlh8AdtPHuz3FUJvLC2Yx1+f
	 1GXxxHu74WGzSyZBJd8jgNIxx9DmcxI2FSP7YN51M5r65vLEu/9+3bWfavmvb7RWehcZL
	 7lqB/nD96a04TX+kcmP76+YA3q9t9UNhFT6sRJn6WkeOzA4ZbBtCLQZJTRZkw2Z0BGK1F
	 jOhU4+dLFN/3zqe5/mI0Oeje00jLOr6DPzUtkFLdbMaw8UBCTFWkCJoLLsoica3uzXQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798730198;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=9/mr8QWTFYJ8Q2zVH7Jl6PEIO5pwAMaWinNPVqZLOwA=;
	b=gcpgrCz21P+Qpwwdqq0fh5NG1fCkc7iBXwuGNY3QaPvHEGYrvz4rX2b+1+om0A9xaldv
	 9CMmuioh4+rc4lkU59uxPQUlHt2GSkBRmx9mnyFlkXTpRM5NHiZCiuyiah2kqrKLVGvI1
	 tG3nPuOA9o7HHp9kA4j9l2BTZTqAUJVBp1fzG53nqH3KYmXYUPXuZQYyNQEwJinYGJTwC
	 MpLRMlTI91Fi28Bm544B8D20RYWG/ip8DJRjkHFNrUsSCtXzObilymukcfwiQ4T0ZNmd0
	 UCeltpxnue44pse3aq4l9TqEcl6xKr5iOMk6UXhNXDrplzo6WwD0J4eeDD8RewhITRA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798730198;
	bh=9/mr8QWTFYJ8Q2zVH7Jl6PEIO5pwAMaWinNPVqZLOwA=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=MRiMjJLL1D/uxFB+BiDpnX656DQWUxvrYc4tiytnwOPK7iZDiOEgOVHdA8Tu0wCjz
	 KvoNnRrG9oxvzYBiFpYQQ5aHDSFjZk3+WyHP42ka09J1fUBHrluuUppDYI1VnYHEfx
	 jBgrjdcFV1Z9SNBd1XafidVD3+jkzSCCxlWlxhxJvpep7AUQcXL1E00cl0tsU9pMEy
	 6EQbJy7b0BSMPcq1ce47MHrj8gOMb7bmjA8lchMaj5RFNVC8IedT6najN5jhq7Jhc1
	 BlJ1b8AUpiCGe/daVSTyN6Wt8goeB4w08iSzFVhgzVu3K7wdy5JUtFZ/ebbqo7LGQR
	 NCkNvRxjZcUyQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1AEF240612;
	Thu, 31 Dec 2026 15:16:38 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id A00BC2F5
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 15:16:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 91E4880BA6
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 15:16:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id o4dEdU8yAns8 for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 15:16:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 4540780B9C
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.217
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.217;
 helo=smtpcmd01-g.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=kvhD0Dxw
Received: from smtpcmd01-g.aruba.it (smtpcmd01-g.aruba.it [62.149.158.217])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 4540780B9C
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 15:16:28 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id jHtCxzhw8LOpzjHtDxPa8K; Thu, 31 Dec 2026 16:16:27 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798730187; bh=PaH++jqdja5+bxzJlQH4aKlvjjI8W5zSvjLCl0B89p4=;
 h=From:To:Subject:Date:MIME-Version;
 b=kvhD0DxwVpz+JJQouZO2/+spfP+ldtUbFCqqRbGZTwNwcfeMUvH4WwRigu8bwv6yc
 ZPJvlQN1ql4DJdrJ6BYkJJmVO5cySSGBR7rDmXc3bpjG0+idY7q6hb+CibtBQ4LtGG
 LCzOP/YjPVJiGfmV4AX4yRVCedaE7BLofn+MrzOh9KiyxDPilNWBZtGKqzdCkRmeN1
 dCKxWVGFb8Bgb1779301AGY20jfeTT5bEz9ZDrgx5MadwzAbwlMEmTEwZXaqz1K9W9
 rWBwuEORsOqJSC0RMHIrPW1cdogSlRdkEPaMEd6OThZY7j51eA3/ZQE3awxZrcxsEx
 jTeF+ZKmlmGLQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Thu, 31 Dec 2026 16:16:23 +0100
Message-ID: <20261231151626.2497602-2-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261222083950.198742-10-giulio.benetti@benettiengineering.com>
References: <20261222083950.198742-10-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfD704xjObVv7CUvhABJRHaHrFyGfVbQwvYsSoyD6d9By7Wm35GfN0+wQ73QZAGKVgv0mmNHXpbNa6AMpI627bcaJGABWk1gcoTu9oG1pQO/s2DsAHVyt
 WNEWACGbPJtGKxzh1D/UcXLlqrojuplEgqkWR90wBGZIqaBHsrttRLK/MZR+PTpwu2Evi3pYmJnG6oNUMh9Y9jC1zPOlOJOlNs3m7pWHTGHSsHUXRvMdc4n1
 dLV+moj13vOIkG48jJ3S37jYTLkDVed2fOkxZT6c6rk=
Subject: [Buildroot] [PATCH v2] package/pkcs11-helper: fix build with
 LibreSSL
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
X-Spam-Status: No, score=-22.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With LibreSSL, pkcs11-helper uses the OpenSSL >= 1.1 prototype for its
ex_data duplication callback, but LibreSSL still declares CRYPTO_EX_dup
like OpenSSL < 1.1 did, with a non-const 'from'. GCC >= 14 rejects this:

  pkcs11h-openssl.c:1112:17: error: passing argument 4 of 'RSA_get_ex_new_index' from incompatible pointer type [-Wincompatible-pointer-types]

Backport the upstream commit that uses the old prototype for LibreSSL.

The wrong prototype is there since the package was added, but it was
only a warning before GCC 14. 2025.02.x supports GCC 14, so it is
affected as well.

Fixes:
https://autobuild.buildroot.org/results/4927901ba61cf219fb0004ee3e4735ba15d0dbaf

Fixes: dee4fbdf5a77 ("package/pkcs11-helper: new package")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Changes v1 -> v2:
  - add the Fixes tag and explain since when it fails, 2025.02.x is
    affected (Thomas)

 ...fix-build-with-LibreSSL-and-clang-16.patch | 49 +++++++++++++++++++
 1 file changed, 49 insertions(+)
 create mode 100644 package/pkcs11-helper/0002-openssl-fix-build-with-LibreSSL-and-clang-16.patch

diff --git a/package/pkcs11-helper/0002-openssl-fix-build-with-LibreSSL-and-clang-16.patch b/package/pkcs11-helper/0002-openssl-fix-build-with-LibreSSL-and-clang-16.patch
new file mode 100644
index 0000000000..1b9ec64f2b
--- /dev/null
+++ b/package/pkcs11-helper/0002-openssl-fix-build-with-LibreSSL-and-clang-16.patch
@@ -0,0 +1,49 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Steffan Karger <steffan@karger.me>
+Date: Tue, 10 Nov 2026 12:40:16 +0000
+Subject: [PATCH] openssl: fix build with LibreSSL and clang >= 16
+
+LibreSSL reports OPENSSL_VERSION_NUMBER 0x20000000L, so we use the
+OpenSSL 1.1+ prototype for __pkcs11h_openssl_ex_data_dup(). LibreSSL
+however still declares CRYPTO_EX_dup like OpenSSL < 1.1 did, with a
+non-const 'from' and 'void *from_d'. Since clang 16 treats incompatible
+function pointer types as an error, the build fails.
+
+Use the old prototype for LibreSSL too. While at it, change from_d in
+that prototype back to 'void *', which is what both OpenSSL < 1.1 and
+LibreSSL declare. Commit 6b7674a changed it to 'void **' for both
+variants, but only OpenSSL 1.1+ uses that.
+
+Upstream: https://github.com/OpenSC/pkcs11-helper/commit/360ab252eedc06b915038e105b067acaba74bd04
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ lib/pkcs11h-openssl.c | 8 ++++++--
+ 1 file changed, 6 insertions(+), 2 deletions(-)
+
+diff --git a/lib/pkcs11h-openssl.c b/lib/pkcs11h-openssl.c
+index 611740f..8614911 100644
+--- a/lib/pkcs11h-openssl.c
++++ b/lib/pkcs11h-openssl.c
+@@ -334,13 +334,17 @@ static struct {
+ #endif
+ } __openssl_methods;
+ 
+-#if OPENSSL_VERSION_NUMBER < 0x10100001L
++/*
++ * OpenSSL < 1.1 and LibreSSL (which reports 0x20000000L) declare from_d as
++ * void *, although it actually points to the ex_data pointer.
++ */
++#if OPENSSL_VERSION_NUMBER < 0x10100001L || defined(LIBRESSL_VERSION_NUMBER)
+ static
+ int
+ __pkcs11h_openssl_ex_data_dup (
+ 	CRYPTO_EX_DATA *to,
+ 	CRYPTO_EX_DATA *from,
+-	void **from_d,
++	void *from_d,
+ 	int idx,
+ 	long argl,
+ 	void *argp
+-- 
+2.47.3
+
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
