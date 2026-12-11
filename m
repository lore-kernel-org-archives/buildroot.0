Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 611EC606A680
	for <buildroot@archiver.kernel.org>; Fri, 11 Dec 2026 09:59:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=kLnx6jMS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ECSp0YUp
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id AA80040AA0;
	Fri, 11 Dec 2026 09:59:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0PDo_L3ao2KU; Fri, 11 Dec 2026 09:59:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A57D440A8A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796983190;
	b=NyJX6hwmysc6cD4bxRp3z8YDsm+dV5IyKeGHGNkq71HC67sz7y9BrNbsQN8HZOeWpOSm
	 tLmldq/G9ndG3zWHhbjnty6fMNRKPxZxAsm37XXsN3Q4Y834Zi5r11Rg5dt1DapdtKhvE
	 fKt19KxT+5v0wgMO7LUAJnHFBdGFAT6iRAmpNPzEjFufAB6AGKu827zxnIMejTqZTV+tO
	 sGZZ51vWuClQZvZCspojZv7MOjosl7+5MwZ8s8cWUdxCXDIyzWt8kVPeBWR0oiK5RhhjP
	 Nas/ht6RgXUf8zOTxdjQWybjAlaIYCfq9gqfR84wRd6tvYwAbfjgrvyiAd/O1/Kk7XA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796983190;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=fhyLnslzT4iLekbc68aQgGYup5Bp0ywsJzvTIZxg134=;
	b=ZQHgNG5PS1xYyL1JP3C193Wt8gRKAdjSHSfUfCIGMBJs0f11T7eiHF4riZwAv0c/oZwE
	 i2ipTgMTEqdV57X2ssQD6Cp4Fs4MZXCtxk2Q/R4QFEmdSmVPTuAU3ecK5LwNlWeOdBpeb
	 b8HVX+NIWqxAz3cvsF5A+gSFbHf5c12tZQg/SCiXY189OK/m7haSitXhgdcBT/23ULkgt
	 grv2qpKoL7lGMxNNNcX2DBU9WXmf44Hll4Ac6VYwMmbINEeeG987qV/xQladZpAYfH8HY
	 igLE8ty3DabT+6ymlpuT3iWXgbiPEYq+dT46o7O2OZtqwc68vhUsO8i3NtG5BpeP9Uw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796983190;
	bh=fhyLnslzT4iLekbc68aQgGYup5Bp0ywsJzvTIZxg134=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=kLnx6jMSJyOKpOO4gPNkV9fY08kuQ3xMxhsvMAi6wUk6BUzUPkHFZeGz7GQac88Gk
	 ebx3sU4APkfx9K2ctMxskoAeY1mgWAVvNsZjTUZkQYt6Y5FhZLW58lfDF06Ma2Yeed
	 3I3akRkzSGTxo9BIx3BeTXSVWGY9qJzkvMVoHgLpP6qoiIaz1zUO4+RnGYiY11ev5r
	 vCHRO7Bt92wcNkjXeTtsj/6zbUer13btYzJTR5z4rEU5X5mXHdExtx7zlusXvy7OWp
	 IVVnfyjl5DpEKl7VLlXRcLoQv0tlkoFW7KIemTSdYlqWB9foDcqEGSUCgr8YMl+fob
	 DfMyD/UZlmeSg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A57D440A8A;
	Fri, 11 Dec 2026 09:59:50 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 986D32FF
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 09:59:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 89AF560612
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 09:59:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Y5Ql-FSrJLrU for <buildroot@buildroot.org>;
 Fri, 11 Dec 2026 09:59:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BB7F4605F3
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.131;
 helo=smtpcmd12131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=ECSp0YUp
Received: from smtpcmd12131.aruba.it (smtpcmd12131.aruba.it [62.149.156.131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id BB7F4605F3
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 09:59:46 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id bxPkx5qJ7V5J9bxPkxeYTC; Fri, 11 Dec 2026 10:59:44 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796983185; bh=yFzo1bkvQnQgXcHPHqlOsgDenJez6b0T3beUh0U1jwc=;
 h=From:To:Subject:Date:MIME-Version;
 b=ECSp0YUpajgaWhKuFy11Ymz7bBuw1mpvRqh8yE/b0Z1tKVPF8nF9tYlCb4T8341k0
 WVb1shISFYyjb3ng8RTsNuJE4Kk7VVteeoof3wps7j0NSuqEu6wHz4YOqpQOTpst7f
 NeThJGsHn8LDK6QdwxoB3nG0caVoIFBTOtLxH6+VuFaThLm9PG610jIo9BgFl1RjpP
 EY6nE9eKHdDLP4u3xeB5EmLDbtvfi1Yawt5ZXP5bx4klxtGGy59MZ2Czwk0PXKIA9b
 ywq2gdlL754URlteO8WAqjjTbxrO3qAcdsfiG1k0iY6pE1EpUVKJeh/SgCZDAgSRO7
 fFkRr5OO4S1Nw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Fri, 11 Dec 2026 10:59:44 +0100
Message-ID: <20261211095944.1369336-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfBq2iNlwyDoVakNlFt6/2t9L+Bwa+6YO+qKIHOauvrQ/8+Va7IfXGmtOi2lcwYquaKJBq4MJbWeQ5wXFKbuCSymuUqO46Xp12KbQGj7P7M5zR9TOgs8T
 /5kc3LF3ICGESLNHeel3XiP0o/H3qAGhbA46sycAj0jF1a7eSAyUW02YGPm8KXPMQhqmDasnYEtxn+unGtwHlW6LGViR3wSM0GfleKKJECQxMNrckcpeyZ79
Subject: [Buildroot] [PATCH] package/libgcrypt: bump version to 1.12.5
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

Release notes:
https://dev.gnupg.org/T8417 (1.12.4)
https://dev.gnupg.org/T8451 (1.12.5)

Both releases contain bugfixes, including input validation fixes for
RSA PSS/OAEP, ElGamal and ECC public keys, and a NULL pointer
dereference fix in mpi_invm(). None of them is marked as a security
fix upstream.

Remove patch 0002, included upstream since version 1.12.4.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...-configure-check-for-AVX512-SM4-inst.patch | 108 ------------------
 package/libgcrypt/libgcrypt.hash              |   4 +-
 package/libgcrypt/libgcrypt.mk                |   2 +-
 3 files changed, 3 insertions(+), 111 deletions(-)
 delete mode 100644 package/libgcrypt/0002-sm4-add-separate-configure-check-for-AVX512-SM4-inst.patch

diff --git a/package/libgcrypt/0002-sm4-add-separate-configure-check-for-AVX512-SM4-inst.patch b/package/libgcrypt/0002-sm4-add-separate-configure-check-for-AVX512-SM4-inst.patch
deleted file mode 100644
index 67bcf667f5..0000000000
--- a/package/libgcrypt/0002-sm4-add-separate-configure-check-for-AVX512-SM4-inst.patch
+++ /dev/null
@@ -1,108 +0,0 @@
-From f0bc379e0f3585908707095db5d3c505e664726f Mon Sep 17 00:00:00 2001
-From: Jussi Kivilinna <jussi.kivilinna@iki.fi>
-Date: Sun, 30 Aug 2026 11:16:11 +0300
-Subject: [PATCH] sm4: add separate configure check for AVX512 SM4 instructions
-
-* cipher/sm4-intel-avx512-amd64.S: Check for
-HAVE_GCC_INLINE_ASM_SM4_AVX512 instead of HAVE_GCC_INLINE_ASM_SM4.
-* cipher/sm4.c (USE_INTEL_SM4_AVX512): Require USE_INTEL_SM4_AVX2 and
-HAVE_GCC_INLINE_ASM_SM4_AVX512.
-* configure.ac (gcry_cv_gcc_inline_asm_sm4_avx512)
-(HAVE_GCC_INLINE_ASM_SM4_AVX512): New.
---
-
-Toolchain may support VEX encoded SM4 instructions but not EVEX encoded
-ones. Commit adds separate check for EVEX coding and gates SM4-AVX512
-implementation behind the new check.
-
-Reported in FreeBSD bugtracker:
- https://bugs.freebsd.org/bugzilla/show_bug.cgi?id=297987
-
-Signed-off-by: Jussi Kivilinna <jussi.kivilinna@iki.fi>
-
-Upstream: https://github.com/gpg/libgcrypt/commit/f0bc379e0f3585908707095db5d3c505e664726f
-
-Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
----
- cipher/sm4-intel-avx512-amd64.S |  4 ++--
- cipher/sm4.c                    |  8 +++-----
- configure.ac                    | 24 ++++++++++++++++++++++++
- 3 files changed, 29 insertions(+), 7 deletions(-)
-
-diff --git a/cipher/sm4-intel-avx512-amd64.S b/cipher/sm4-intel-avx512-amd64.S
-index c5eaa723..ac8076ec 100644
---- a/cipher/sm4-intel-avx512-amd64.S
-+++ b/cipher/sm4-intel-avx512-amd64.S
-@@ -23,7 +23,7 @@
- #ifdef __x86_64
- #if (defined(HAVE_COMPATIBLE_GCC_AMD64_PLATFORM_AS) || \
-      defined(HAVE_COMPATIBLE_GCC_WIN64_PLATFORM_AS)) && \
--    defined(ENABLE_AVX512_SUPPORT) && defined(HAVE_GCC_INLINE_ASM_SM4)
-+    defined(ENABLE_AVX512_SUPPORT) && defined(HAVE_GCC_INLINE_ASM_SM4_AVX512)
- 
- #include "asm-common-amd64.h"
- 
-@@ -164,5 +164,5 @@ ELF(.size __sm4_intel_crypt_blk32,.-__sm4_intel_crypt_blk32;)
- #define SM4_CRYPT_BLK32 __sm4_intel_crypt_blk32
- #include "sm4-avx512-amd64.h"
- 
--#endif /*defined(ENABLE_AVX512_SUPPORT) && defined(HAVE_GCC_INLINE_ASM_SM4)*/
-+#endif /*ENABLE_AVX512_SUPPORT && HAVE_GCC_INLINE_ASM_SM4_AVX512*/
- #endif /*__x86_64*/
-diff --git a/cipher/sm4.c b/cipher/sm4.c
-index 482a7983..58aaea10 100644
---- a/cipher/sm4.c
-+++ b/cipher/sm4.c
-@@ -87,11 +87,9 @@
- /* USE_INTEL_SM4_AVX512 indicates whether to compile with Intel SM4
-  * instructions (VSM4RNDS4) based AVX512 code. */
- #undef USE_INTEL_SM4_AVX512
--#if defined(ENABLE_AVX512_SUPPORT) && defined(HAVE_GCC_INLINE_ASM_SM4)
--# if defined(__x86_64__) && (defined(HAVE_COMPATIBLE_GCC_AMD64_PLATFORM_AS) || \
--     defined(HAVE_COMPATIBLE_GCC_WIN64_PLATFORM_AS))
--#  define USE_INTEL_SM4_AVX512 1
--# endif
-+#if defined(USE_INTEL_SM4_AVX2) && defined(ENABLE_AVX512_SUPPORT) && \
-+    defined(HAVE_GCC_INLINE_ASM_SM4_AVX512)
-+# define USE_INTEL_SM4_AVX512 1
- #endif
- 
- /* Assembly implementations use SystemV ABI, ABI conversion and additional
-diff --git a/configure.ac b/configure.ac
-index a5e8d683..ea7ea7ae 100644
---- a/configure.ac
-+++ b/configure.ac
-@@ -1659,6 +1659,30 @@ if test "$gcry_cv_gcc_inline_asm_sm4" = "yes" ; then
- fi
- 
- 
-+#
-+# Check whether GCC inline assembler supports EVEX encoded Intel SM4
-+# instructions.
-+#
-+AC_CACHE_CHECK([whether GCC inline assembler supports AVX512 Intel SM4 instructions],
-+       [gcry_cv_gcc_inline_asm_sm4_avx512],
-+       [if test "$mpi_cpu_arch" != "x86" ||
-+           test "$try_asm_modules" != "yes" ; then
-+          gcry_cv_gcc_inline_asm_sm4_avx512="n/a"
-+        else
-+          gcry_cv_gcc_inline_asm_sm4_avx512=no
-+          AC_LINK_IFELSE([AC_LANG_PROGRAM(
-+          [[void a(void) {
-+              __asm__("vsm4key4 %%zmm2, %%zmm1, %%zmm3\n\t":::"cc");
-+              __asm__("vsm4rnds4 %%zmm2, %%zmm1, %%zmm3\n\t":::"cc");
-+            }]], [ a(); ] )],
-+          [gcry_cv_gcc_inline_asm_sm4_avx512=yes])
-+        fi])
-+if test "$gcry_cv_gcc_inline_asm_sm4_avx512" = "yes" ; then
-+   AC_DEFINE(HAVE_GCC_INLINE_ASM_SM4_AVX512,1,
-+     [Defined if inline assembler supports AVX512 Intel SM4 instructions])
-+fi
-+
-+
- #
- # Check whether GCC inline assembler supports SSE4.1 instructions.
- #
--- 
-2.47.3
-
diff --git a/package/libgcrypt/libgcrypt.hash b/package/libgcrypt/libgcrypt.hash
index e76496a7e4..c829b2c1be 100644
--- a/package/libgcrypt/libgcrypt.hash
+++ b/package/libgcrypt/libgcrypt.hash
@@ -1,5 +1,5 @@
 # From https://www.gnupg.org/download/integrity_check.html
-sha1  b4654d75f0e5d0850cc699f02c9b44a06367502f  libgcrypt-1.12.3.tar.bz2
-sha256  98d1b0b3202d2b03fa754a35aa3cbbfcf526a3260d8d2ee213748001b1043006  libgcrypt-1.12.3.tar.bz2
+sha1  5e9a5daccde04a5b10c844d04847efb25e5dcc16  libgcrypt-1.12.5.tar.bz2
+sha256  e44f3071bd66b6b06b7982af42bef28001984f7ea240f9fa74b575202686cbdd  libgcrypt-1.12.5.tar.bz2
 # Locally calculated
 sha256  20e50fe7aae3e56378ebf0417d9de904f55a0e61e4df315333e632a4d3555d95  COPYING.LIB
diff --git a/package/libgcrypt/libgcrypt.mk b/package/libgcrypt/libgcrypt.mk
index a49897fd4f..7064a02354 100644
--- a/package/libgcrypt/libgcrypt.mk
+++ b/package/libgcrypt/libgcrypt.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-LIBGCRYPT_VERSION = 1.12.3
+LIBGCRYPT_VERSION = 1.12.5
 LIBGCRYPT_SOURCE = libgcrypt-$(LIBGCRYPT_VERSION).tar.bz2
 LIBGCRYPT_LICENSE = LGPL-2.1+
 LIBGCRYPT_LICENSE_FILES = COPYING.LIB
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
