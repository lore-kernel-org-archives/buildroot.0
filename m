Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B3F3606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 22:49:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=qpSLu9ea;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=D8nG2Shc
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 486FD405C5;
	Fri,  1 Jan 2027 22:49:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nUFbmemJcxKF; Fri,  1 Jan 2027 22:49:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 2C941405D7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798843779;
	b=SDFNOljyQ503OyqNizHvvs1+jZ7LdukaCCqCupwMgXjmaIj8jogntCvVBkk9Qr1Y3OHt
	 WzwTmm0iaCSXY/9iAsFz14tDB4YuqdiNdaggQi17Cl272ebhChIB66yy8oM/YPYkQ2HpA
	 DoEgCsFn/4QAjvku8Bh23D2K+ly7nJJuY9pqhsZhYb/tddj18qGp2rhP9OE1xUsvXvHl6
	 GrvtMLRiWkH2RtXfACNk6gaK0B+yjUYnQGAJqQ45CO82lVRVJCXxcSIP3HhMgjUT7R/6u
	 Zu03Bq254+O4PwvHIn9oslI1tYCtet0v9IujgmOkgolzjTzOr9/T+wKCT4y4fZJ3JOQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798843779;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-Id:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=JHY3R5p1lSeicIULNwswVHluUlrCHVF81BIzKBStnU0=;
	b=JYx5FScc6/kUtGWWoyQDeG9R2nFScdnUWsYcScv88tZWF2S7P+ki8wdbPm6ZyOZW0iuH
	 78MIDKA2u7ISAdS0qrzJscoeyyzDNFtRIQ5HdptXz+R2BRMxja+uN8Lk3urdcsDHjJ1Gr
	 5UwviYu8mpF+pED7ol7o1VvNvtCjkXa5hsMww1/lKUtYHhhT0C5+x+mcaujvQ0ZwdivOg
	 NAfoxNJXwb3vPkX9j2ieY/Ys1mWKc3Ke4DOQWyDNVTNko3IQFV2iSKKmUN6C4DWq3/nLA
	 9zFM9QFIjxBlY2BM4401fVp7Y/87G7QqGjfDBKUTog/0LyNBkWjKZPUWcMD0E1wdq+g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=D8nG2Shc;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798843779;
	bh=JHY3R5p1lSeicIULNwswVHluUlrCHVF81BIzKBStnU0=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=qpSLu9eawQbwC7nHmOaKjZzzel/S6Jwqicc61iicpGmNm4QAHvtaha+cgjKTLC86f
	 r5mbRwT/rrIrp1EJobzYJKcUfW+e7Cv0gj5+ST8H7pJ2H668Tgee35bsfPqXIaYX4x
	 gufihAeuu+838/qzWK8yQWMJBGpntYLupu8UyOwID08S4GOxVBvW9eB2XjUbq7IY/J
	 8QdTVkHxRLNvmTylD7Ey73IKeYOG4wwLZMlfpP/zJfcJbs2jy1su0G6P1ZDc9I8HLy
	 HKqrvWq727BAiNZxS+to1Fr4HdCK/ayR2t746mDppbrGM/Ir+qBadd2VD4LzWOdaML
	 Rz/qZM+GxFLoQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2C941405D7;
	Fri,  1 Jan 2027 22:49:39 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 212CC106
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 22:49:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 06BD6405D7
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 22:49:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nXF0nyfitOOr for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 22:49:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org AA549405C5
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::635"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::635; helo=mail-ej1-x635.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=googlemail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com
 header.a=rsa-sha256 header.s=20260707 header.b=D8nG2Shc
Received: from mail-ej1-x635.google.com (mail-ej1-x635.google.com
 [IPv6:2a00:1450:4864:20::635])
 by smtp4.osuosl.org (Postfix) with ESMTPS id AA549405C5
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 22:49:36 +0000 (UTC)
Received: by mail-ej1-x635.google.com with SMTP id
 a640c23a62f3a-c5678b92ac1so1035684866b.0
 for <buildroot@buildroot.org>; Fri, 01 Jan 2027 14:49:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20260707; t=1798843774; x=1799448574; darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=uDOY1UuaQtt9shf6vqfNQV/SQvw92xy8z/CFT+/B75I=;
 b=D8nG2ShcFYY91tcrsGLRpEz5M09mSWb95EQ5m1HEtSkHqO7hX0pu+VoBo9JCsYpmgP
 H0Q+Wr4vJuKaozaKILuLBoGi6w7Ll/tasvuD8MZlU84MKdyIjvn0jaliqZC3MkcckDT2
 FOLpScbG1YNuObtLxoP6Vp3F+zTZDo4+A0vNIopOm5zsG1mtGyOWdE3oO9u/fMpXkBjh
 K4L20Ry2dJyYl9wjUIhvVWoDo9NzMKi/8yCjvL1qQuFwZVfMlEGV69bxKUhsyAydUvWm
 cVVwbPGTxlV7CKC9d3GbLa0TaVBVhpkIXLXkdGNC5S39VgyqN9zCL4Jnl15j5AKXhjEL
 8TCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798843774; x=1799448574;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=uDOY1UuaQtt9shf6vqfNQV/SQvw92xy8z/CFT+/B75I=;
 b=ymF5gOBJENC0AFDc1L/HzCiv/QDiWQTdzEk5HstDtCpCfwgQdJc+pjCx9gziiW17aQ
 xCX155grtKzfDX4Ep8nrTKnkq/XLFbzmDNAA8oNEWMPR6akosNjL7L1xykq1jDLakHjZ
 JemjFXVO9Ll+yupmB1hHnJPVzgnE5JrxCXaLlGALKAwXXc1DyXAYjd4YVr7IkKkEdqEm
 al1ly7Nv0Nyl5+UQqspa6gAyt7OaSN4pWKtXl4TTTslHR5CAHX/1hoKjeb1bkwiBuaWK
 xXBBoul4vCFZRLBs60uBwk4JcSew1BoeElwdAPzwpK/TtL3qOqfDoLTGuePpQU+1ytIm
 y88Q==
X-Gm-Message-State: AB4q+uEvM8hRBAnu61aINg5xqNt89hDGHKkDlu0WUtR5dEXH+uaxGauX
 +ihw5Pv7xCm5BP/q7zJZocrdqu14y7EfXJ5JZjGiqYPn4HIyd44BxC3AXxWfUw==
X-Gm-Gg: AZFdTZeMYZUbTfQRbzC2bVPx6rSPCz7nrWSoRdiyQRDZEBCCzplj0AgR/w0x+SRD/Og
 tzSf08P3v84lhczpmKIyMaqiRJEW4VEmLUltEFxFf2QuNWeVVhhrsftik8DEAD0OK1uG4JZpaxU
 dvd8infzGXYfbHAgFXVqCioJ8L1JiXXAvpXpmFmPp2HcW5OCb7W3Zrtc5sAnMFEm8t9SzMepCRw
 xh9yr5+IEXoO3YRf4cYOfqm6xDgeQF5R0R32Gj7U6x29Q/KKbQHM4ePF9ZS3lx406EI7JI6Itk7
 7VWag6KL577wk7Yr6mwe1lO0oEG0vccpx6YYL+ZOo2T3lt9iKdgNv+td2GTJHXndkAV5m+M6Tas
 skRpt+o0MAYaEfm+CJ7qrI8GpMqob1aCTq/+rAxj2H8YIRzbG+LW+xoTA8C21VF37rUigpdB5vt
 GZ1wR0c11pgbcu92M1zyz2E6dJx+ioIV9E5BAdyq8nhtYSq9zkRfXDNji2HpYF3dQGp1eN2S+Pf
 ZcOXpTJcbJm8Sx8axs33F7fFxyBV/s/dIhm6i5s4fB+HD/H/K7iv/Hakk3ePTy9L37wzlUYCd7b
 9Koim3nGGjJ7r1OWKYbL/XMa9CLrnxnxKxY/d8gjCVCYaqEH927xKQgbI5756p1juMNHVCFnUN6
 WsGvhBg2l7oxtVWwDpguHmVX6xmtT3+EREwSGUl1KJBT9BamLYw0=
X-Received: by 2002:a17:907:3cc3:b0:c5a:ac79:55e2 with SMTP id
 a640c23a62f3a-c5aac795c15mr278620566b.42.1798843774518; 
 Fri, 01 Jan 2027 14:49:34 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a6376f3sm1214191366b.64.2027.01.01.14.49.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 14:49:32 -0800 (PST)
From: Yegor Yefremov <yegorslists@googlemail.com>
To: buildroot@buildroot.org
Date: Fri,  1 Jan 2027 23:49:31 +0100
Message-Id: <20270101224931.2925046-2-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20270101224931.2925046-1-yegorslists@googlemail.com>
References: <20270101224931.2925046-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 2/2] package/libunwind: bump to version 1.10.0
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Drop the Thumb-1 patch, which is included in this release. Add an
upstream submitted patch that defines _GNU_SOURCE again for uClibc and
ARM musl targets, which otherwise fail to build, and autoreconf.

1.10.0 breaks the ABI (soname major bump), so dependent packages need
a rebuild.

https://github.com/libunwind/libunwind/releases/tag/v1.10.0

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
Changes v1 -> v2:
- new patch

 ..._local_resume-in-ARM-mode-on-Thumb-1.patch | 43 -------------------
 ...-_GNU_SOURCE-for-all-glibc-musl-and-.patch | 43 +++++++++++++++++++
 package/libunwind/libunwind.hash              |  4 +-
 package/libunwind/libunwind.mk                |  4 +-
 4 files changed, 48 insertions(+), 46 deletions(-)
 delete mode 100644 package/libunwind/0001-arm-build-arm_local_resume-in-ARM-mode-on-Thumb-1.patch
 create mode 100644 package/libunwind/0001-configure-define-_GNU_SOURCE-for-all-glibc-musl-and-.patch

diff --git a/package/libunwind/0001-arm-build-arm_local_resume-in-ARM-mode-on-Thumb-1.patch b/package/libunwind/0001-arm-build-arm_local_resume-in-ARM-mode-on-Thumb-1.patch
deleted file mode 100644
index cb55f54e89..0000000000
--- a/package/libunwind/0001-arm-build-arm_local_resume-in-ARM-mode-on-Thumb-1.patch
+++ /dev/null
@@ -1,43 +0,0 @@
-From 26790089be81b7845b14f4fec861b45ff4f2af89 Mon Sep 17 00:00:00 2001
-From: Yegor Yefremov <yegorslists@googlemail.com>
-Date: Sat, 31 Oct 2026 08:55:20 +0100
-Subject: [PATCH] arm: build arm_local_resume() in ARM mode on Thumb-1
-
-When libunwind is built for Thumb-1 (e.g. -march=armv5te -mthumb),
-assembling arm_local_resume() fails:
-
-  Error: lo register required -- `ldmia r3,{r4-r12,lr}'
-
-Thumb-1 ldmia can only load r0-r7, so the register restore sequence
-cannot be encoded. Every Thumb-1 capable core also supports the ARM
-instruction set, so compile this function in ARM mode with
-__attribute__((target("arm"))). It is only reached through the
-resume function pointer, so interworking is handled by the
-indirect call. Thumb-2 builds are not affected.
-
-Assisted-by: Claude:claude-opus-5-5
-Upstream: https://github.com/libunwind/libunwind/commit/85f77b47d4c95b3bf53396753828ac4de2100cf1
-Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
----
- src/arm/Gresume.c | 5 +++++
- 1 file changed, 5 insertions(+)
-
-diff --git a/src/arm/Gresume.c b/src/arm/Gresume.c
-index ed284e72..d3b38757 100644
---- a/src/arm/Gresume.c
-+++ b/src/arm/Gresume.c
-@@ -29,6 +29,11 @@ WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.  */
- 
- #ifndef UNW_REMOTE_ONLY
- 
-+/* Thumb-1 ldmia can only load the low registers, so build the resume
-+   code in ARM mode.  */
-+#if defined(__thumb__) && !defined(__thumb2__)
-+__attribute__((target("arm")))
-+#endif
- HIDDEN inline int
- arm_local_resume (unw_addr_space_t as, unw_cursor_t *cursor, void *arg)
- {
--- 
-2.34.1
-
diff --git a/package/libunwind/0001-configure-define-_GNU_SOURCE-for-all-glibc-musl-and-.patch b/package/libunwind/0001-configure-define-_GNU_SOURCE-for-all-glibc-musl-and-.patch
new file mode 100644
index 0000000000..688bdf6310
--- /dev/null
+++ b/package/libunwind/0001-configure-define-_GNU_SOURCE-for-all-glibc-musl-and-.patch
@@ -0,0 +1,43 @@
+From 83597905847f4fe9a83f138d8b81f9976cea08f4 Mon Sep 17 00:00:00 2001
+From: Yegor Yefremov <yegorslists@googlemail.com>
+Date: Fri, 1 Jan 2027 15:33:49 +0100
+Subject: [PATCH] configure: define _GNU_SOURCE for all glibc, musl and uClibc
+ targets
+
+Since commit be0b15d6 ("Replace defining CPPFLAGS in configure.ac"),
+_GNU_SOURCE is only defined when $target_os matches *-gnu, *-gnueabi*,
+*-gnuabi* or *-musl. This misses musl on ARM (linux-musleabi,
+linux-musleabihf) and all uClibc targets (linux-uclibc,
+linux-uclibcgnueabi, ...), so pipe2(), dl_iterate_phdr() and
+process_vm_readv() are not declared and the build fails:
+
+  mi/Gaddress_validator.c:46:10: error: implicit declaration of function 'pipe2'
+  mi/Gset_iterate_phdr_function.c:18:33: error: 'dl_iterate_phdr' undeclared
+  ptrace/_UPT_access_mem.c:57:11: error: implicit declaration of function 'process_vm_readv'
+
+Match any *-gnu*, *-musl* or *-uclibc* suffix, as meson already defines
+_GNU_SOURCE for all Linux targets.
+
+Assisted-by: Claude:claude-opus-5-5
+Upstream: https://github.com/libunwind/libunwind/pull/1181
+Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
+---
+ configure.ac | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/configure.ac b/configure.ac
+index 647d5add..cf3a1a40 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -70,7 +70,7 @@ AC_CHECK_HEADERS(asm/ptrace_offsets.h asm/ptrace.h asm/vsyscall.h endian.h sys/e
+ 
+ dnl Set target-specific compile flags
+ AS_CASE([$target_os],
+-        [*-gnu|*-gnueabi*|*-gnuabi*|*-musl], [UNW_TARGET_CPPFLAGS="-D_GNU_SOURCE"],
++        [*-gnu*|*-musl*|*-uclibc*], [UNW_TARGET_CPPFLAGS="-D_GNU_SOURCE"],
+         [solaris*],         [UNW_TARGET_CPPFLAGS="-D__EXTENSIONS__"]
+ )
+ AC_SUBST([UNW_TARGET_CPPFLAGS])
+-- 
+2.34.1
+
diff --git a/package/libunwind/libunwind.hash b/package/libunwind/libunwind.hash
index 02aa2bcbd7..9883958a93 100644
--- a/package/libunwind/libunwind.hash
+++ b/package/libunwind/libunwind.hash
@@ -1,5 +1,5 @@
-# From https://github.com/libunwind/libunwind/releases/tag/v1.8.3
-sha256  be30d910e67f58d82e753231f1357f326a1a088acf126b21ff77e60aab19b90b  libunwind-1.8.3.tar.gz
+# From https://github.com/libunwind/libunwind/releases/download/v1.10.0/libunwind-1.10.0.tar.gz.sha256
+sha256  ba20d855c85615a61be2a9372cac3ffd271900804ad372c38b7b34e0c2a07ee4  libunwind-1.10.0.tar.gz
 
 # Hash for license file
 sha256  6a0dbbdaec2b3136b7bf045586f4212bdf74e7af688bf9dfe9154607cf5ec156  COPYING
diff --git a/package/libunwind/libunwind.mk b/package/libunwind/libunwind.mk
index 689902c787..3f370d2c2c 100644
--- a/package/libunwind/libunwind.mk
+++ b/package/libunwind/libunwind.mk
@@ -4,12 +4,14 @@
 #
 ################################################################################
 
-LIBUNWIND_VERSION = 1.8.3
+LIBUNWIND_VERSION = 1.10.0
 LIBUNWIND_SITE = https://github.com/libunwind/libunwind/releases/download/v$(LIBUNWIND_VERSION)
 LIBUNWIND_INSTALL_STAGING = YES
 LIBUNWIND_LICENSE_FILES = COPYING
 LIBUNWIND_LICENSE = MIT
 LIBUNWIND_CPE_ID_VALID = YES
+# 0001-configure-define-_GNU_SOURCE-for-all-glibc-musl-and-.patch
+LIBUNWIND_AUTORECONF = YES
 
 LIBUNWIND_CONF_OPTS = \
 	--disable-tests \
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
