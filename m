Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C92B5606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 17:51:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=owqItEnS
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 91CAD40782;
	Fri,  1 Jan 2027 17:51:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id u7ipOMaAwkdy; Fri,  1 Jan 2027 17:51:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 34DB64074A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798825868;
	b=WiUbAruk6mUg/s7zOYNn0ZnOakS2S40YNgwQlvgpzUXKdyIs07SXS1cHSGjnN0EVYyr6
	 /twoeDB96SC8tNCr8485IgAdIR6aJLrKIGWEiKBSH7Ck1dc72XPkiDlhmvn0c3DlvKnO2
	 Zm5gdGBHsLKVAioe36FdwRXhX5aQnOTnNniuWb2pT6+94aMZedkEpG/MlY77mfYoeU6xa
	 Kl/12mphtiao9FyGun9ctumHj8J0nfxsDK42zWQABO/Fw5b68QEPP54zaGIqIm5sobNrk
	 rC4kPEMQZJgp6tvj6YM2NnLPLrSl2qJPJzfPvK0i/9I9H4KHDBinzmAnp4ZjO2CqZcw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798825868;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-Last-TLS-Session-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Type:Content-Transfer-Encoding:
	 Errors-To:Sender;
	bh=mWBBtB66vqYHqRocIrJRtAM2rC+daJKoP8tzf+DLPwI=;
	b=Cyr5ttmZo1RyRr+xpzPYTDgEog3Rj8ADmaBnXbkhx4rTNgh2/Rg3esJUGY6dd/vLhS0C
	 J+i7KGCBWpH3N3UCV6dwfPeiL1J1lDgQLORKu5fCZKS/OWTUAf+tW93z6bk7//tt0FbZv
	 i5J9UFQ09Vl+AEJexJF3p/tiqaaKYwQ5aYbR0vkrdJ6/AbTU2iaonBoMVzBKJIsPWwxJ0
	 MGV6A4LuDNznuWx6iVJC+HwW3NKZiPNQhs5QZDywE0uYflcJVvMLRjLR/fmQ2neQJBz9m
	 WZyQ/XvY/k9m9GSU4loP1L8hgK6twyF30kWl1qouUicse/wsPcc0skdLY0nVFfsi0AA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798825868;
	bh=mWBBtB66vqYHqRocIrJRtAM2rC+daJKoP8tzf+DLPwI=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=owqItEnS5T9gffCLoFPbnsqpQhr82z0zMN2l6eGxJBK59eA+ykOuTPwZ7e5GGTgz1
	 sn3ugmeHtHk7unmydLdJzulYFAHi6iAXDaSptsUtOTa2sxqqbKvhRJ7p5E/D3ATWpb
	 3k3x3MrK0Z0BBm8j8S7o/3BZntNiMC8bzMxdipOXEB8Cw5MERlyG77jM2COQtfd7DI
	 Gp1t6ebisJ7se/dAZLcVYJ/fF2BVjmRkeBhurg1/x8uEe1AeaXwavBV/nE3IAmxapW
	 mukKCdRHTItoHoP8mgOQttmxmwv0K3Co98/pGrNKxa5s8DAum6Pdqk8tsGVnmMlgl0
	 1Obnn74AxMDpQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 34DB64074A;
	Fri,  1 Jan 2027 17:51:08 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 16423106
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 17:51:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 1408B606A7
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 17:51:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nBSazme8WtsH for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 17:51:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 0F14460668
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 0F14460668
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 17:51:04 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id CB4BEC63445
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 17:51:00 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id A7A25608D0;
 Fri,  1 Jan 2027 17:51:01 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 0238211550051; Fri, 01 Jan 2027 18:50:59 +0100 (CET)
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Christian Stewart <christian@aperture.us>
Date: Fri,  1 Jan 2027 18:50:57 +0100
Message-ID: <20270101175058.1362906-1-thomas.petazzoni@bootlin.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
Subject: [Buildroot] [PATCH] package/crun: fix build with uClibc-ng 1.0.61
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

uClibc-ng 1.0.61 added str2sig(), as specified by POSIX Issue 8
(IEEE Std 1003.1-2024), with the standard signature:

  int str2sig(const char *restrict str, int *restrict pnum);

crun has an internal helper named str2sig() with a different signature:

  int str2sig(const char *name);

Since uClibc-ng's <signal.h> now declares the standard str2sig(), building
crun fails due to the conflicting declaration:

  src/libcrun/utils.h:391:5: error: conflicting types for 'str2sig'; have 'int(const char *)'
  .../signal.h:379:12: note: previous declaration of 'str2sig' with type 'int(const char *, int *)'

Backport the upstream fix that renames crun's internal helper to
libcrun_str2sig, restoring the name it used historically before it became
private to libcrun. The patch has been submitted upstream:

  https://github.com/containers/crun/pull/2555

Fixes: https://autobuild.buildroot.org/results/3debd0beff8df4a8473729954b3a1b3852a33b94/
Fixes: fcca37b6c6cda9282f760acfeb2690d161994d1f ("package/uclibc: security bump to 1.0.61")

Assisted-by: DeepSeek Flash Latest
Signed-off-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
---
 ...un-rename-str2sig-to-libcrun_str2sig.patch | 139 ++++++++++++++++++
 1 file changed, 139 insertions(+)
 create mode 100644 package/crun/0001-libcrun-rename-str2sig-to-libcrun_str2sig.patch

diff --git a/package/crun/0001-libcrun-rename-str2sig-to-libcrun_str2sig.patch b/package/crun/0001-libcrun-rename-str2sig-to-libcrun_str2sig.patch
new file mode 100644
index 0000000000..5f626e82e0
--- /dev/null
+++ b/package/crun/0001-libcrun-rename-str2sig-to-libcrun_str2sig.patch
@@ -0,0 +1,139 @@
+From cbcea222d9b565037f4af5654cc33774b3a1273c Mon Sep 17 00:00:00 2001
+From: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
+Date: Fri, 1 Jan 2027 18:30:37 +0100
+Subject: [PATCH] libcrun: rename str2sig to libcrun_str2sig
+
+str2sig() is now specified by POSIX Issue 8 (IEEE Std 1003.1-2024):
+
+  https://pubs.opengroup.org/onlinepubs/9799919799/functions/str2sig.html
+
+Recent uClibc-ng versions implement it with the standard signature:
+
+  int str2sig(const char *restrict str, int *restrict pnum);
+
+crun's internal str2sig() helper has a different signature:
+
+  int str2sig(const char *name);
+
+Including <signal.h> together with src/libcrun/utils.h therefore causes a
+build failure with uClibc-ng:
+
+  src/libcrun/utils.h:391:5: error: conflicting types for 'str2sig'; have 'int(const char *)'
+  .../signal.h:379:12: note: previous declaration of 'str2sig' with type 'int(const char *, int *)'
+
+Since str2sig() is now part of POSIX, other C libraries are likely to add
+it in the future as well, so this conflict is not specific to uClibc-ng.
+
+Rename the internal helper to libcrun_str2sig. This is the name it used
+from 0d49ac64 ("libcrun: do not export all symbols") until dfd5dae7
+("libcrun: unexport str2sig"), when it was renamed back to str2sig only
+because 21a8dafa ("libcrun: let libcrun_container_kill* accept a string")
+had moved its last external caller from the crun binary inside libcrun,
+making it private. Restoring the libcrun_ prefix keeps it private while
+avoiding the conflict with the standard function.
+
+Upstream: https://github.com/containers/crun/pull/2555
+Signed-off-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
+---
+ src/libcrun/container.c      | 4 ++--
+ src/libcrun/signals.c        | 2 +-
+ src/libcrun/signals.perf     | 2 +-
+ src/libcrun/utils.h          | 2 +-
+ tests/tests_libcrun_fuzzer.c | 6 +++---
+ 5 files changed, 8 insertions(+), 8 deletions(-)
+
+diff --git a/src/libcrun/container.c b/src/libcrun/container.c
+index 103f0c06..8e6d1a01 100644
+--- a/src/libcrun/container.c
++++ b/src/libcrun/container.c
+@@ -1905,7 +1905,7 @@ libcrun_container_kill (libcrun_context_t *context, const char *id, const char *
+   const char *state_root = context->state_root;
+   cleanup_container_status libcrun_container_status_t status = {};
+ 
+-  sig = str2sig (signal);
++  sig = libcrun_str2sig (signal);
+   if (UNLIKELY (sig < 0))
+     return crun_make_error (err, 0, "unknown signal `%s`", signal);
+ 
+@@ -1924,7 +1924,7 @@ libcrun_container_killall (libcrun_context_t *context, const char *id, const cha
+   cleanup_container_status libcrun_container_status_t status = {};
+   cleanup_cgroup_status struct libcrun_cgroup_status *cgroup_status = NULL;
+ 
+-  sig = str2sig (signal);
++  sig = libcrun_str2sig (signal);
+   if (UNLIKELY (sig < 0))
+     return crun_make_error (err, 0, "unknown signal `%s`", signal);
+ 
+diff --git a/src/libcrun/signals.c b/src/libcrun/signals.c
+index 75c42de8..7cc29149 100644
+--- a/src/libcrun/signals.c
++++ b/src/libcrun/signals.c
+@@ -583,7 +583,7 @@ libcrun_signal_in_word_set (register const char *str, register size_t len)
+ #line 95 "src/libcrun/signals.perf"
+ 
+ int
+-str2sig (const char *name)
++libcrun_str2sig (const char *name)
+ {
+   const struct signal_s *s;
+ 
+diff --git a/src/libcrun/signals.perf b/src/libcrun/signals.perf
+index a54d1a0a..bad9eb2c 100644
+--- a/src/libcrun/signals.perf
++++ b/src/libcrun/signals.perf
+@@ -94,7 +94,7 @@ RTMAX-1, 63
+ RTMAX, 64
+ %%
+ int
+-str2sig (const char *name)
++libcrun_str2sig (const char *name)
+ {
+   const struct signal_s *s;
+ 
+diff --git a/src/libcrun/utils.h b/src/libcrun/utils.h
+index d9b44030..a3b67d93 100644
+--- a/src/libcrun/utils.h
++++ b/src/libcrun/utils.h
+@@ -388,7 +388,7 @@ int safe_write (int fd, const char *fname, const void *buf, size_t count, libcru
+ 
+ int append_paths (char **out, libcrun_error_t *err, ...) __attribute__ ((sentinel));
+ 
+-int str2sig (const char *name);
++int libcrun_str2sig (const char *name);
+ 
+ int base64_decode (const char *iptr, size_t isize, char *optr, size_t osize, size_t *nbytes);
+ int has_suffix (const char *source, const char *suffix);
+diff --git a/tests/tests_libcrun_fuzzer.c b/tests/tests_libcrun_fuzzer.c
+index 313c25c7..1e559052 100644
+--- a/tests/tests_libcrun_fuzzer.c
++++ b/tests/tests_libcrun_fuzzer.c
+@@ -129,7 +129,7 @@ test_chroot_realpath (uint8_t *buf, size_t len)
+ }
+ 
+ static int
+-test_str2sig (uint8_t *buf, size_t len)
++test_libcrun_str2sig (uint8_t *buf, size_t len)
+ {
+   cleanup_free char *name = NULL;
+ 
+@@ -137,7 +137,7 @@ test_str2sig (uint8_t *buf, size_t len)
+   if (name == NULL)
+     return 0;
+ 
+-  str2sig (name);
++  libcrun_str2sig (name);
+   return 0;
+ }
+ 
+@@ -386,7 +386,7 @@ run_one_test (int mode, uint8_t *buf, size_t len)
+ 
+     case 3:
+       /* expects signals.  */
+-      test_str2sig (buf, len);
++      test_libcrun_str2sig (buf, len);
+       break;
+ 
+     case 4:
+-- 
+2.98.0
+
-- 
2.98.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
