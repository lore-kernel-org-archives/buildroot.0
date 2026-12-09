Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF8F1606A31D
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 06:39:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZbD07yPQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=be9aB+96
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A3FAB605D6;
	Wed,  9 Dec 2026 06:39:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9vaQMpt5X22g; Wed,  9 Dec 2026 06:39:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7C3776088B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796798340;
	b=JPyff7jagCRHD4vh5l5/7+rnnRqhKfuLW4kIAWnfVkQ1J29S8sXxWF0/Rpm31M19nX7K
	 yTvcUXTfhj+WMg4kH3p+nrMbjCA531ge4UupSal7ytIe9wmc4kp6u8IQYXHOEkvKjjgEY
	 9k1jUcYdIj5+k0ePMgC/i7UT2hhQn5qLxIuY9KbGkW8P+P6GdXn26KDGjxvrALV2OiI0P
	 UVus1kY+RRA2gk+UWqkTux6VS4lVrlDBpDxXsYG85gx3cLJJRF2z25vT57tTt/fizyTeR
	 /ZpBZkreKjZBy7K46QMPjTOsGRZ3wmC+k2EDiOLvDN3wiZUQXCFTumK6O9HOzLqt/bg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796798340;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Cc:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:X-Spamd-Bar:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=pAdmt82xWOPuR/pkIXyIURfhY9vyfe0sRKCtVzwYEA4=;
	b=lLgcw1wj/vNkoXnN+5sJIZFd8KwVFto726Q1mDkJpn2L80ZRzrnRi+RCoBe1MiVItqCs
	 71MlCBR5tUYdwoplNxKTS+EGvCI3Fla74Al5e3u4/igHxrRxxRnOuPEEc73HmMweXYCXG
	 Z4DGJ7o7vgqyCboD6JLVykcLzLa/tKTC5VFbOelz1iWFK6mMZgnIWVobwsz1fYVHZltF1
	 QF6xIJDWIUbgybhcrScqDY8u5K6Zf7OSzi99DY81tMp6xbHy6IxER5/fM7wMpxZRO+yeG
	 ISACmMKH43a6LpoSNV3ApQWmyefZtngPNJFHz4KLSZBIVkuoveSdBmtrHwTs3b5tPcw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796798340;
	bh=pAdmt82xWOPuR/pkIXyIURfhY9vyfe0sRKCtVzwYEA4=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZbD07yPQv+kMzZp2S9c6AMK5WxfFlMo0aPn0VyH3j5b2gGZ+CVeOO2/ADoV6W/tcc
	 k49fzke9+y3c0EvjgdkI8aW12t/ZASuSBww4wQpr2fWjVmupGcInOSIkxg3MKcMBGG
	 33ijeKn7BWNkcm8cIvqGjMcaqUvMNRpULh67uHSY/Kk7kXRgIArT34Fk/G7O+EZ3On
	 mQJrdSwMtbM6r5Muxp41bgJEFS+VJvaW4nsA/uFGVfFfm/DF6X73OkJzA6On7qvu98
	 hlWM1cAIGDl8CZrJCLys/+/1K5TYEfFn5B0GfMf9egOk5WBGJqtMLT1i0RVcVetol9
	 vxidcRHB0nRTw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7C3776088B;
	Wed,  9 Dec 2026 06:39:00 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 119E2A14
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 06:38:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id EBD754054D
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 06:38:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FxLVMwDKOcVk for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 06:38:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6DFC640547
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256
 header.s=kas202611250045 header.b=be9aB+96
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6DFC640547
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 06:38:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1796798309;
 bh=4T/PK84mnChE0XefWcuOQfQyiKO7rra8oLfdRdp7APE=;
 h=From:To:Cc:Subject:Date:In-Reply-To:From;
 b=be9aB+96ruxE4/dSQV6vyK0EYJdwdsxVVgx6S9GDiwV+NxAHnuW1qYS8VbDurjStT
 KIG7UTrCSAvlLc/6tZS0vcFoN3Dj5vZpf7fApRPgAOq0yKSOYoRgVTh5qcdOsuMtIY
 9SQwtjX2usUkX/bNgcrjuLakEKJb1KIBtkCXp5CowSRYmxdbb8mMCiVBA6zXP7Pe/f
 xvfk5AcPbLq3htxcw9em317zymQ8/NwVz7VOg93cjUUiKeWQaVj06cK9QzQ2QoT5vO
 Hde5EONCLVZtOKDQfIMkXdvlueaqelD/BT8CJhS2LGiFU+as+MN+mJvvRM9grWtOWA
 yH98xAzRIW7VQ==
X-KAS-Sym: v3:f51bdf72230551df:CKdKPk+MRhofm102B9PBN/o6GFG/B8/mRZuXBYP+vtxsx
 tXwM2153I3SqRspQ/WerfwIh9pPwQ9k1xt9oULiLHU0f+P350HZcJCzpYk2s8ZDd4DV44S2Ukd3
 mE1OyMR4SRyg8EBye0Nxuai7dglCWPgZs8aoRHtRt4PkHPyYwYBW0xt3PlDlJF9Py+uyE5j6rc2
 m6lxYF+1MQe2GFsM/Ni5mnsfqus4voPmKiR93+RuSDHY1d9+3waYNuDu4hotZMjw0uVd/B7DdXw
 wP/lPZPBhV5yBuvPRnkf47nxZq/Ph47vECpzsHH2xEKtgm3l74ZYdVip0UmjwvhvZoaE+STA==:
 UuXFt0Xz3fRq3vbsilTFzgIONc3kJU3Rq1g5Mw75IUkb9iS6oMLa5IuPr3QKlZoKqovgbw55fgA
 hDuGfUfRqKm4XQV9KgUs6U8p+iu2gGZbd1Q73kuaC5CU3ERX+H0XBeTkygZDyFHU2VD2YI4FVeG
 p1C7NfylsyPd12hrZYhfzTzDOO+aDnnqWZb4QlQ8rIyGckf3K7vISHNb2zeOq/ftavfqXeFpXnb
 ZhJHdsupf2BDjRGoFnXo9AfIooEmU/Vtw7VCar7QQ4Y7gM30Fki1hER6OC87WjPjwTRI7eeO+Hr
 JGhDodhp63/AIFExNs+SoIuG8eezul5F634D+fml2VHJft8Hu4ZfCvAQwuZjCcqGzQM5p5AytAJ
 tkGGgwEnwDs8tgx7eCYKVvaDrTjQea1tWRtLEfreR4+Cds5OQBpaWd2Z1h/6v0kQisdePVu0n//
 gbxg4gVo8HFwxxSYtK9gpGE+eG9hLZJZNoB65c6PySgxWcul4MWlvhD4jJfxHjor8ywoAY//z8j
 GVl2fZQOgDA4D9liRFJyjJfl0y9sRcokaUKt8gKkzbf6j/H86P1xzPhPrcIHFKrRLLIdzCfddYe
 C5gGFEjU4mvkeuaFSh9CUElUxgD6s/4Yf2o4yIZUXCE=
Received: from fli4l.lan.fli4l (p54a1b917.dip0.t-ipconnect.de [84.161.185.23])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 90A8CA4C5C33;
 Wed,  9 Dec 2026 07:38:29 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:53256)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xbBJt-0000000044B-0em8;
 Wed, 09 Dec 2026 07:38:29 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Cc: Gregory Dymarek <gregd72002@gmail.com>
Date: Wed,  9 Dec 2026 07:38:28 +0100
Message-ID: <20261209063828.203173-3-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209063828.203173-1-bernd@kuhls.net>
References: <20261209063828.203173-1-bernd@kuhls.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: --
Subject: [Buildroot] [PATCH 3/3] package/freeswitch: security bump version
 to 1.11.5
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
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://github.com/signalwire/freeswitch/releases/tag/v1.11.5

"This is an important release containing critical security fixes and
 stability improvements across the core and various modules, alongside
 the replacement of the in-tree libsrtp with the system libsrtp2 and a
 new sofia-sip v1.13.20 requirement that hardens SIP multipart parsing
 and forked transaction handling."

Added libsrtp as new dependency and removed patch 0001 which patched
the in-tree libsrtp code that was removed in this bump. Renumber
remaining patches.

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
Series passed Gitlab pipelines:
https://gitlab.com/bkuhls/buildroot/-/commits/d7f1a02be7475869ee02f02defb6a07ca2ad6596

with the exception of bootlin-aarch64-glibc-old:
https://gitlab.com/bkuhls/buildroot/-/jobs/18787807699

  ./.libs/libfreeswitch.so: undefined reference to `getentropy'

Freeswitch added the usage of getentropy in version 1.11.0:
https://github.com/signalwire/freeswitch/commit/7f9dd270b492907ddd063be18003e18719bdb80b

getentropy was added in glibc 2.25
https://sourceware.org/git/?p=glibc.git;a=blob;f=NEWS;h=ec15dde7613306cfa574149f61ea38ab3fbba76d;hb=db0242e3023436757bbc7c488a779e6e3343db04#l116

causing a build error with bootlin-aarch64-glibc-old which is based on
glibc 2.24. I found no way to disable freeswitch for this toolchain.

 ...ld.patch => 0001-apr-fix-musl-build.patch} |  0
 ...-hash-hmac_ossl.c-fix-build-with-lib.patch | 61 -------------------
 ...obe-TLS_method-to-detect-libssl-Ope.patch} |  0
 package/freeswitch/Config.in                  |  1 +
 package/freeswitch/freeswitch.hash            |  5 +-
 package/freeswitch/freeswitch.mk              |  9 ++-
 6 files changed, 7 insertions(+), 69 deletions(-)
 rename package/freeswitch/{0002-apr-fix-musl-build.patch => 0001-apr-fix-musl-build.patch} (100%)
 delete mode 100644 package/freeswitch/0001-libs-srtp-crypto-hash-hmac_ossl.c-fix-build-with-lib.patch
 rename package/freeswitch/{0003-sac-openssl.m4-probe-TLS_method-to-detect-libssl-Ope.patch => 0002-sac-openssl.m4-probe-TLS_method-to-detect-libssl-Ope.patch} (100%)

diff --git a/package/freeswitch/0002-apr-fix-musl-build.patch b/package/freeswitch/0001-apr-fix-musl-build.patch
similarity index 100%
rename from package/freeswitch/0002-apr-fix-musl-build.patch
rename to package/freeswitch/0001-apr-fix-musl-build.patch
diff --git a/package/freeswitch/0001-libs-srtp-crypto-hash-hmac_ossl.c-fix-build-with-lib.patch b/package/freeswitch/0001-libs-srtp-crypto-hash-hmac_ossl.c-fix-build-with-lib.patch
deleted file mode 100644
index 1a66e7c8d5..0000000000
--- a/package/freeswitch/0001-libs-srtp-crypto-hash-hmac_ossl.c-fix-build-with-lib.patch
+++ /dev/null
@@ -1,61 +0,0 @@
-From c8cc6f1773ff370bb14bb963e2f632eef6d6a3c2 Mon Sep 17 00:00:00 2001
-From: Fabrice Fontaine <fontaine.fabrice@gmail.com>
-Date: Thu, 12 May 2022 23:22:42 +0200
-Subject: [PATCH] libs/srtp/crypto/hash/hmac_ossl.c: fix build with libressl >=
- 3.5.0
-
-Fix the following build failure with libressl >= 3.5.0:
-
-crypto/hash/hmac_ossl.c: In function 'srtp_hmac_alloc':
-crypto/hash/hmac_ossl.c:88:55: error: invalid application of 'sizeof' to incomplete type 'HMAC_CTX' {aka 'struct hmac_ctx_st'}
-   88 |         pointer = (uint8_t *)srtp_crypto_alloc(sizeof(HMAC_CTX) +
-      |                                                       ^~~~~~~~
-crypto/hash/hmac_ossl.c:97:9: warning: implicit declaration of function 'HMAC_CTX_init'; did you mean 'HMAC_CTX_new'? [-Wimplicit-function-declaration]
-   97 |         HMAC_CTX_init(new_hmac_ctx);
-      |         ^~~~~~~~~~~~~
-      |         HMAC_CTX_new
-crypto/hash/hmac_ossl.c: In function 'srtp_hmac_dealloc':
-crypto/hash/hmac_ossl.c:130:5: warning: implicit declaration of function 'HMAC_CTX_cleanup' [-Wimplicit-function-declaration]
-  130 |     HMAC_CTX_cleanup(hmac_ctx);
-      |     ^~~~~~~~~~~~~~~~
-crypto/hash/hmac_ossl.c:133:40: error: invalid application of 'sizeof' to incomplete type 'HMAC_CTX' {aka 'struct hmac_ctx_st'}
-  133 |     octet_string_set_to_zero(a, sizeof(HMAC_CTX) + sizeof(srtp_auth_t));
-      |                                        ^~~~~~~~
-
-Fixes:
- - http://autobuild.buildroot.org/results/e696ead9ffffa5bb80928d75607bfbb9b263d3c6
-
-Upstream: https://github.com/signalwire/freeswitch/pull/1654
-
-Signed-off-by: Fabrice Fontaine <fontaine.fabrice@gmail.com>
----
- libs/srtp/crypto/hash/hmac_ossl.c | 6 ++++--
- 1 file changed, 4 insertions(+), 2 deletions(-)
-
-diff --git a/libs/srtp/crypto/hash/hmac_ossl.c b/libs/srtp/crypto/hash/hmac_ossl.c
-index 8146438b05..6730cbb35c 100644
---- a/libs/srtp/crypto/hash/hmac_ossl.c
-+++ b/libs/srtp/crypto/hash/hmac_ossl.c
-@@ -79,7 +79,8 @@ static srtp_err_status_t srtp_hmac_alloc(srtp_auth_t **a,
- 
- /* OpenSSL 1.1.0 made HMAC_CTX an opaque structure, which must be allocated
-    using HMAC_CTX_new.  But this function doesn't exist in OpenSSL 1.0.x. */
--#if OPENSSL_VERSION_NUMBER < 0x10100000L || LIBRESSL_VERSION_NUMBER
-+#if OPENSSL_VERSION_NUMBER < 0x10100000L || \
-+	(defined(LIBRESSL_VERSION_NUMBER) && LIBRESSL_VERSION_NUMBER < 0x30500000L)
-     {
-         /* allocate memory for auth and HMAC_CTX structures */
-         uint8_t *pointer;
-@@ -125,7 +126,8 @@ static srtp_err_status_t srtp_hmac_dealloc(srtp_auth_t *a)
- 
-     hmac_ctx = (HMAC_CTX *)a->state;
- 
--#if OPENSSL_VERSION_NUMBER < 0x10100000L || LIBRESSL_VERSION_NUMBER
-+#if OPENSSL_VERSION_NUMBER < 0x10100000L || \
-+	(defined(LIBRESSL_VERSION_NUMBER) && LIBRESSL_VERSION_NUMBER < 0x30500000L)
-     HMAC_CTX_cleanup(hmac_ctx);
- 
-     /* zeroize entire state*/
--- 
-2.35.1
-
diff --git a/package/freeswitch/0003-sac-openssl.m4-probe-TLS_method-to-detect-libssl-Ope.patch b/package/freeswitch/0002-sac-openssl.m4-probe-TLS_method-to-detect-libssl-Ope.patch
similarity index 100%
rename from package/freeswitch/0003-sac-openssl.m4-probe-TLS_method-to-detect-libssl-Ope.patch
rename to package/freeswitch/0002-sac-openssl.m4-probe-TLS_method-to-detect-libssl-Ope.patch
diff --git a/package/freeswitch/Config.in b/package/freeswitch/Config.in
index f31c0c310d..6193b94a6a 100644
--- a/package/freeswitch/Config.in
+++ b/package/freeswitch/Config.in
@@ -10,6 +10,7 @@ config BR2_PACKAGE_FREESWITCH
 	select BR2_PACKAGE_LIBCURL
 	select BR2_PACKAGE_LIBMINIUPNPC
 	select BR2_PACKAGE_LIBNATPMP
+	select BR2_PACKAGE_LIBSRTP
 	select BR2_PACKAGE_LIBXCRYPT if BR2_TOOLCHAIN_USES_GLIBC
 	select BR2_PACKAGE_JPEG
 	select BR2_PACKAGE_OPENSSL
diff --git a/package/freeswitch/freeswitch.hash b/package/freeswitch/freeswitch.hash
index 790b12d920..5f755550ac 100644
--- a/package/freeswitch/freeswitch.hash
+++ b/package/freeswitch/freeswitch.hash
@@ -1,9 +1,8 @@
-# From https://files.freeswitch.org/freeswitch-releases/freeswitch-1.11.4.-release.tar.xz.sha256
-sha256  3169209deedc4e5675c97a7c0334ccfdd4cf27fba7f73f8d17f1329b150da90b  freeswitch-1.11.4.-release.tar.xz
+# From https://files.freeswitch.org/freeswitch-releases/freeswitch-1.11.5.-release.tar.xz.sha256
+sha256  3554842f6137f22b86ec49cd749847f52a58388466742e387b86e9459e74a392  freeswitch-1.11.5.-release.tar.xz
 # Locally computed
 sha256  75c933202f40939cdc3827fce20a1efdaa38291e2b5a65d234eb16e2cffda66a  COPYING
 sha256  c3e3388768dae8bf4edcc4108f95be815b8a05c0b0aef6e4c3d8df81affdfa34  docs/OPENH264_BINARY_LICENSE.txt
 sha256  e8e26b16da14aa3e6ed5c22c705fdc1f45d6225fca461ea9f7314bcdfdc414c4  libs/apr/LICENSE
 sha256  8267348d5af1262c11d1a08de2f5afc77457755f1ac658627dd9acf71011d615  libs/libvpx/LICENSE
 sha256  2b2cc1180c7e6988328ad2033b04b80117419db9c4c584918bbb3cfec7e9364f  libs/libyuv/LICENSE
-sha256  8e19d42a1eec9561f3f347253ddf2e385c55f392f025bb0fd41b88dbf38db5ae  libs/srtp/LICENSE
diff --git a/package/freeswitch/freeswitch.mk b/package/freeswitch/freeswitch.mk
index 909d1208c6..c6c5ea564f 100644
--- a/package/freeswitch/freeswitch.mk
+++ b/package/freeswitch/freeswitch.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-FREESWITCH_VERSION = 1.11.4
+FREESWITCH_VERSION = 1.11.5
 FREESWITCH_SOURCE = freeswitch-$(FREESWITCH_VERSION).-release.tar.xz
 FREESWITCH_SITE = https://files.freeswitch.org/freeswitch-releases
 # 0004-sac-openssl.m4-probe-TLS_method-to-detect-libssl-Ope.patch
@@ -14,13 +14,11 @@ FREESWITCH_AUTORECONF = YES
 FREESWITCH_INSTALL_STAGING = YES
 FREESWITCH_LICENSE = MPL-1.1, \
 	GPL-3.0+ with font exception (fonts), \
-	Apache-2.0 (apr), \
-	BSD-3-Clause (libsrtp)
+	Apache-2.0 (apr)
 
 FREESWITCH_LICENSE_FILES = \
 	COPYING \
-	libs/apr/LICENSE \
-	libs/srtp/LICENSE
+	libs/apr/LICENSE
 
 FREESWITCH_CPE_ID_VENDOR = freeswitch
 
@@ -31,6 +29,7 @@ FREESWITCH_DEPENDENCIES = \
 	libcurl \
 	libminiupnpc \
 	libnatpmp \
+	libsrtp \
 	openssl \
 	pcre2 \
 	spandsp \
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
