Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11947606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 15:22:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=aaT76YVs
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 89AD240A64;
	Fri,  1 Jan 2027 15:22:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2_4DO9A443AQ; Fri,  1 Jan 2027 15:22:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org D10AD40872
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798816920;
	b=lCJncSlyi7E7Qj0RyaDKKSnqEvlR1DacvSz3cYerPONJ0o0RPxuc0UxhnqUwH7w0lJNy
	 ys+HL7fv5Gn1BYRzZN7sSDDS0ZNQY7pAJV4ECNHPjJAH/SHRnLW4DzKJtrLJUdGOQIF1Q
	 vvXwIBEoYD4M7l0dVSxXo1dUQSm5rAbnsQO8B3Oet4wiZlDmEQD9ubzGfdH47AV0oJywz
	 gxeuDWobgTH4cm3o4oPdbZLUiT0ZuqR58CRXYc44vuw1BQQdXpgDA8i0Y0jHWwt/A91bD
	 IepFSwISCt2wDBUuf+/dxqmEtT4eM0kQr0ulCVhk/RsvG0EucSpX13ZzijrNi/zQ8dQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798816920;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:To:Date:Message-ID:X-Mailer:MIME-Version:
	 X-Last-TLS-Session-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Sby8cJUoxuZ18/DAiFlcgCCjXkPdyW28hYauUYA+bNk=;
	b=Xsj99iBbVCzJk60aJFogZHnqIeMzZf++TJPfEXZ6rM6NFA2sNicIGaYrRSXej1BtJF1T
	 5lJzohC1EdsjSy+1mEuOMPz87IKQYp6tAKLwX7ILMwckJ5YsKGdbyz4KmBsmp8+zqAb4o
	 Xntkneh7mEgVhZ16AEkIfVrvjpf76dkH3m1k7zAvxqG3XETa1Fvm1y+Fd5GXV4xHEyWlm
	 sx+68adG1jp6yoFy6iEOn3BHAIz8RnXohwTTR+IBksF1EYoDvU7Kh8OcWh0hlrTlElfZ4
	 v3Hs64ryH5JDVIKlwW6IhMWnRN+E1PybwAaZao6OQtTZFzfM1ZWsqnzQgwPYPpMPVBg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798816920;
	bh=Sby8cJUoxuZ18/DAiFlcgCCjXkPdyW28hYauUYA+bNk=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:Cc:From;
	b=aaT76YVsirBXwfj0dLSxPoChZ0PM8PKRcpLDUl8SjDDXgfLjHLw72CG2Zfy4XYru6
	 8cJRbrZkQ0b3xZ/pnLzJlwbvYF5RlmpOviHNkmpASnjqjkBqWK63XQ6+PjabmYGFO3
	 ajrgR+bCxhZbTFRMuYioH+VIoVTyF2aKKsy7YHOiyuNbVGYJQejm8EIEdSjfFymwLk
	 NxYGsl8dCaUfbTgzFX2sH/Zsdd7RWnkqEeBDOlKljY3hK+USBWzDZkPrlaMt389u3D
	 CZrBkkdsAWVK9K2B2sbtGm0u5nbhy4B/2n7jjylmADsFi9P8EZPebrLNcH6GScfHI+
	 H4qP6ZM24o+AQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D10AD40872;
	Fri,  1 Jan 2027 15:22:00 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 3AFC5D7
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 15:21:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 37D4260882
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 15:21:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FnKKz-ZBgbEG for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 15:21:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 4DDD160668
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4DDD160668
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 15:21:56 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id DD128C63440;
 Fri,  1 Jan 2027 15:21:52 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id CDBBC608D0;
 Fri,  1 Jan 2027 15:21:53 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 152FE11550051; Fri, 01 Jan 2027 16:21:51 +0100 (CET)
To: buildroot@buildroot.org
Date: Fri,  1 Jan 2027 16:21:48 +0100
Message-ID: <20270101152149.1161085-1-thomas.petazzoni@bootlin.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
Subject: [Buildroot] [PATCH] package/python3: fix mimalloc build without TLS
 support
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Petazzoni via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: James Hilliard <james.hilliard1@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The bundled mimalloc enables its use of __builtin_thread_pointer() based
solely on the compiler version and architecture (GCC >= 11 on x86_64, for
example).

When GCC is configured with --disable-tls, as Buildroot does for
uClibc/linuxthreads toolchains, the builtin is not provided. Building
Python then fails with:

  ./Include/internal/mimalloc/mimalloc/prim.h:312:21: error: implicit declaration of function '__builtin_thread_pointer'

Backport a patch to the vendored mimalloc that, when available (GCC 10
and later, Clang), also checks __has_builtin(__builtin_thread_pointer).
The existing compiler/architecture heuristic is kept, as __has_builtin
alone can report the builtin as available on targets where it is not
supported (see mimalloc issue #883), while the heuristic alone fails when
GCC is configured with --disable-tls.

Python 3.14.10 was the first version that bundled a mimalloc using
__builtin_thread_pointer, so this issue was introduced in Buildroot by
3736eda341 ("package/python3: security bump version to 3.14.10").

Fixes: https://autobuild.buildroot.org/results/43253d79e9fb95f39ccb06cd1e681e21dda80c14/
Fixes: 3736eda341337a2ddd824111a5f065c84d44c584 ("package/python3: security bump version to 3.14.10")
Assisted-by: DeepSeek Flash Latest
Signed-off-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
---
 ...o-check-for-__builtin_thread_pointer.patch | 66 +++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 package/python3/0010-mimalloc-use-__has_builtin-to-check-for-__builtin_thread_pointer.patch

diff --git a/package/python3/0010-mimalloc-use-__has_builtin-to-check-for-__builtin_thread_pointer.patch b/package/python3/0010-mimalloc-use-__has_builtin-to-check-for-__builtin_thread_pointer.patch
new file mode 100644
index 0000000000..cb93b4f554
--- /dev/null
+++ b/package/python3/0010-mimalloc-use-__has_builtin-to-check-for-__builtin_thread_pointer.patch
@@ -0,0 +1,66 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
+Date: Fri, 1 Jan 2027 12:19:09 +0100
+Subject: [PATCH] mimalloc: use __has_builtin to check for
+ __builtin_thread_pointer
+
+Backport the upstream mimalloc fix to the bundled mimalloc copy.
+
+The existing heuristic enables __builtin_thread_pointer() based solely on
+compiler version and architecture, which is not reliable: GCC may be
+configured with --disable-tls, in which case the builtin is not provided,
+even for GCC >= 11 on x86_64. This results in an implicit declaration
+error when building CPython with -Werror=implicit-function-declaration,
+for example on a uClibc/linuxthreads toolchain built with --disable-tls.
+
+__has_builtin(__builtin_thread_pointer) cannot be used on its own either,
+as it can report the builtin as available on targets where it is not
+supported (see issue #883). Therefore, keep the existing list of known-good
+platforms/compilers and, when available (GCC 10 and later, Clang), also
+check __has_builtin(__builtin_thread_pointer).
+
+Upstream: https://github.com/microsoft/mimalloc/pull/1579
+[Thomas: actual upstream is https://github.com/microsoft/mimalloc/, CPython
+vendors a copy of mimalloc that can be updated once the patch is in upstream
+mimalloc.]
+Signed-off-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
+---
+ Include/internal/mimalloc/mimalloc/prim.h | 15 +++++++++++----
+ 1 file changed, 11 insertions(+), 4 deletions(-)
+
+diff --git a/Include/internal/mimalloc/mimalloc/prim.h b/Include/internal/mimalloc/mimalloc/prim.h
+index a73d795c7d4..45943bdc5e4 100644
+--- a/Include/internal/mimalloc/mimalloc/prim.h
++++ b/Include/internal/mimalloc/mimalloc/prim.h
+@@ -264,9 +264,10 @@ static inline void mi_prim_tls_slot_set(size_t slot, void* value) mi_attr_noexce
+ 
+ 
+ // Do we have __builtin_thread_pointer? This would be the preferred way to get a unique thread id
+-// but unfortunately, it seems we cannot test for this reliably at this time (see issue #883)
+-// Nevertheless, it seems needed on older graviton platforms (see issue #851).
+-// For now, we only enable this for specific platforms.
++// but we cannot test for this reliably on all compilers (see issue #883).
++// Therefore we enable it only for known-good platforms/compilers. However, a known-good
++// platform/compiler might not have TLS support, so we also check whether
++// __builtin_thread_pointer is available.
+ #if !defined(MI_USE_BUILTIN_THREAD_POINTER)   /* allow user override */
+   #if !defined(__APPLE__)  /* on apple (M1) the wrong register is read (tpidr_el0 instead of tpidrro_el0) so fall back to TLS slot assembly (<https://github.com/microsoft/mimalloc/issues/343#issuecomment-763272369>)*/ \
+       && !defined(__CYGWIN__) \
+@@ -276,7 +277,13 @@ static inline void mi_prim_tls_slot_set(size_t slot, void* value) mi_attr_noexce
+         || (defined(__GNUC__) && (__GNUC__ >= 7)  && defined(__riscv)) \
+         || (defined(__GNUC__) && (__GNUC__ >= 11) && defined(__x86_64__)) \
+         || (defined(__clang_major__) && (__clang_major__ >= 14) && (defined(__aarch64__) || defined(__x86_64__) || defined(__riscv))) /* pr #1363 */
+-      #define MI_USE_BUILTIN_THREAD_POINTER  1
++      #if defined(__has_builtin)
++        #if __has_builtin(__builtin_thread_pointer)
++          #define MI_USE_BUILTIN_THREAD_POINTER  1
++        #endif
++      #else
++        #define MI_USE_BUILTIN_THREAD_POINTER  1
++      #endif
+     #endif
+   #endif
+ #endif
+-- 
+2.98.0
+
-- 
2.98.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
