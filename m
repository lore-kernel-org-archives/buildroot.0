Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9710C606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 23:00:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=qZBXnwV/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nKE15QEx
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7326340BEF;
	Wed, 23 Dec 2026 23:00:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uBum8vAR22hy; Wed, 23 Dec 2026 23:00:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 69D4C40C38
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798066819;
	b=szvDcquNqSCpwrbnQMNaL3vvgjOpNHt6K5weijwxlm04n+Inlqby2gH8l6m1z5KV9tWA
	 +Beyc7HR1r0OrcCYX+t7afCc0t+7XQwvVLT+V5B0DZ2TJHEW5KNjKvHyij6z7gvvD5gfI
	 xSkUeCz+cH3KWaQiXWEAZEVxJpyzRIs+ScE2waLUzzA6GeDYxgDrit3FVo8XyBtswlEFS
	 QMO+NFpYkYP4C5UBmoFG0E4D5pBMp47rnbEK9K0w5qYOjDKUYTkis8DOecYVtgzlzgRrs
	 m8NiBL7PD/G/FOLk6f7f7utXO3bDfRg/YpWgCrhhw1PWEMlb4X1bosUkfgSMpH6LqiA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798066819;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:MIME-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=usSrCHmqBMpGkS1Z4rIrs4+b4VIeoC5BFj4ichLbWAs=;
	b=S2W6UDY2B1yUjup/f5xBykzCwwWZYyz+yOzIVTamx7gKjJF2Qsf3AQatlkKJXsnNd7QC
	 F8JOx4DHmJcNuOqEbEDilznepvGfGDEitx0ELtZpoqGrjG0ZCb33J0Q8I9ckyOPE5z6eO
	 A+CrxbpLVMcOcBgZp6Nk0SmlCdaRNmTlDTVMCoLc2hbItiiJuSSHwjTYpwibnPyLv6fJJ
	 BHR8aN+qIRhgslAx0QOerO+vDs2uDrU43Owyi9MVJHpkD2O5TLmYxSoEM0GFVMJEHIisG
	 1DG9U3ozVaJ7sW/zlbMFo/sjCOJZH+vLYhvLa8h4A1lOg8mQUBXG9qtXema+Bcj6WBg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nKE15QEx;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798066819;
	bh=usSrCHmqBMpGkS1Z4rIrs4+b4VIeoC5BFj4ichLbWAs=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=qZBXnwV/3x6dIWGRjiXNKlDkrnyfgUBj0gkjXjpE5KBd+OTiZD2vxjIN2gjN7/PpF
	 ZHqSr+X+fq6fd8W8z5NjVKBzZ9pmu9Npg43p7LinfRG0CPxBQOlO7NX3ZiGKGOncwl
	 83tx6J6QPAM74J91+I9+lvJADiJ4wEYilLlsIogGnjKM8CbRyEU0S2HKADyMmyM6wI
	 3WMvra5o8eb2cFFdzDPn7wiJDFNiJKOwfJKNl5z3jxNzPHjP5HJh7BeM1PI2Y6QT/P
	 PbKQ/jo8Ym0tovDV52grbLELMdi7TwCepPfnX0baVp3zaEMK31PkIfwgnuIOfrtBRZ
	 sCd3hHJ2+CQqQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 69D4C40C38;
	Wed, 23 Dec 2026 23:00:19 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id BD6862A8
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 23:00:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id AEC5C40C70
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 23:00:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nTo8q4DIQb8E for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 23:00:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 8F98140BEF
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::432"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::432; helo=mail-wr1-x432.google.com;
 envelope-from=pepe.schlehofer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=nKE15QEx
Received: from mail-wr1-x432.google.com (mail-wr1-x432.google.com
 [IPv6:2a00:1450:4864:20::432])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8F98140BEF
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 23:00:16 +0000 (UTC)
Received: by mail-wr1-x432.google.com with SMTP id
 ffacd0b85a97d-4efa6ffc0efso1623889f8f.0
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 15:00:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798066814; x=1798671614; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ffb90Ho55jllP01LSUgxE9cDeJiVrFDKdhuXnHallYs=;
 b=nKE15QExo7WXSKnu00CsfKanYKnYfg6gp5a21psz4mE2LCSbyupKPHJ7pSXNVHzS5x
 wzFVINXT0/HL+1Wl5x/HqtncmFNHpNAwWYtrNW/TsVo35Yv4FYuaPPkqQbrY4weciLNW
 +BgO4Q2okUOnUdR3qYLAR6HvzwdiIvazrGnSEpuavlrqBbaViUTP1e0TQoxiGZMQBaFJ
 7vw48gWuRuxwuVxJ4qHYHg3XuWCMRNHmaD9hu90gQ9NJv+Fza7V7eiQsYWgb4lTyPg87
 /5VOVe6AiB644KB2pgghXt5t7LptORALvo0/qT3Pc9OwJjnUdr+2B5R+Bp27X+7n5pSi
 eNcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798066814; x=1798671614;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ffb90Ho55jllP01LSUgxE9cDeJiVrFDKdhuXnHallYs=;
 b=lEzXNf6RmDRLjCNObdulp1cQpzJ4aiecP4/LdymbmPXXERH9aHecvXyF6SpIwryamC
 hi0wTWtU5XEereyeAxgUQPDyQJT+xnaeSW0cr8tvEuvcK42l00iMiq9td4o9tO9LAxTE
 P0aKgPC+4ggPeo0oy0p6QIB9jCoFoRoBHZOVPWBH1Be59/q7XKon+6L+X4M4K/HqvQ0E
 krv7Yg8xnxTHCw2rbGEcFb4flG8wdtlnRrjtFb5V7Edp6NhU79eAaLbd/ILf1MsttAx4
 2OtjW6At0Izj6PhfG+7c/smoAhZRCFKNc14Na6C3+ab2Kcv16P1vO6iAbDtASv56Y422
 /RIw==
X-Gm-Message-State: AB4q+uEDE2hy0hPdxSqZT7BHlUksdcPd7axrY8FCFh8MGkEZTZJW/T2M
 ZACWO/lxo4dGIqwAgsimbt142vZtV9JqEFYlzRLHndbO31+va77GYnGqccHmMmul
X-Gm-Gg: AZFdTZdUiIY8Oqs+zdTnRIXoq0yL3TBL29vDLs4QWwmzUm817muvbQ237KElvIsYYqi
 8scIkTfiVb1mH4bMR3YZM0ecVdGQhoCHbyjtgDBTZ+OnSJSUCJvaZcgIYA4EC4CBFLXnEn40WAU
 h77Y8FS8GTJB0gUj6+WEgrWjiUGc5GZVLdb8G8lSOotHKKo6ihQvHY+1sOuWhJSuAT94rPzEfcX
 2ECT7rquDpq4hIcybyFCqj85vUhPJyFKAyqcYn/eA2P0CxZWjmnPuBpzDnFNy/RRFLXsdanBc9m
 adUCoYxyFyI6adQndwWM7JteP1EGj4cqnsFnbd18JbANKu0w1D7ZhfNiHoZk8R7ggRWt+VWFS4K
 nhk5ZdYtvTiLspugYPlHxzN1UR3cSDO5nML33xC+SLj2hDzi6LFKDGJqoVNQLszNF4SU2FGtAhX
 Gr6HtnUayUmpeKcgo8ORndlvGFaZZR3qvbaD5aOHpmg5qDJW85pxV9xwcliXdmF0AgNaCPyBMzu
 FcKLkMTYNBvXm8doiImtsXp3dGy1hCtB8gur/XthrYxPHIrqKxjQmVLjNZOI8Dn91mGo9vNvhpM
 IPeBVs78O5r6QmUa3TpLVErAWFfNh95IrdOtUT4rUwxYI/Jvn1QM91pi4MDOE8zpfc8mjgayZdi
 ya+g+knJlNIutRSgJivv84cyj5Ki5OVswzcjYYkZDYwmQdWAa+XjDjw84WMqKOGmob2SMd7503s
 YlJwu2PihFrgAQoj+oQVmFheFqWrITgn3Uy2GcnzSyp7wM89Ynin0iWbXq3gYPjLpdadrrI+Jtp
 kNN21dp3GWHkuOsMZl07TVz
X-Received: by 2002:a05:6000:29d2:b0:4f1:4d43:28ee with SMTP id
 ffacd0b85a97d-4f14d432af5mr1968657f8f.0.1798066814325; 
 Wed, 23 Dec 2026 15:00:14 -0800 (PST)
Received: from localhost.localdomain
 (dynamic-2a00-1028-8388-a84e-ad37-8274-580e-ae55.ipv6.o2.cz.
 [2a00:1028:8388:a84e:ad37:8274:580e:ae55])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efef94c775sm20571049f8f.31.2026.12.23.15.00.13
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 23 Dec 2026 15:00:14 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: buildroot@buildroot.org
Cc: Bernd Kuhls <bernd@kuhls.net>
Date: Thu, 24 Dec 2026 00:00:12 +0100
Message-ID: <20261223230012.15784-1-pepe.schlehofer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/tvheadend: drop the
 BR2_TOOLCHAIN_HAS_SYNC_8 dependency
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

tvheadend does not need the __sync functions. Where configure does not
find them, it uses a mutex, since 2017 also for the 32-bit operations.

Commit bcfa3d6d1b45 ("package/tvheadend: needs __sync_*_8 intrisics")
raised the dependency from SYNC_4 to SYNC_8, because the link failed on
missing __sync_fetch_and_add_8. The reason was the configure check of
time_t. It used a 32-bit time_t, while the Makefile builds with a 64-bit
one.

Add a patch submitted upstream that fixes the check, and drop the
dependency. This makes tvheadend available on 32-bit targets like
PowerPC, MIPS, RISC-V and SPARC.

Tested with test-pkg on 15 toolchains. Eleven of them do not have the
64-bit functions.

Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 ...atomic-operations-on-a-64-bit-time_t.patch | 40 +++++++++++++++++++
 package/tvheadend/Config.in                   |  2 -
 2 files changed, 40 insertions(+), 2 deletions(-)
 create mode 100644 package/tvheadend/0002-configure-check-atomic-operations-on-a-64-bit-time_t.patch

diff --git a/package/tvheadend/0002-configure-check-atomic-operations-on-a-64-bit-time_t.patch b/package/tvheadend/0002-configure-check-atomic-operations-on-a-64-bit-time_t.patch
new file mode 100644
index 0000000000..a9bdb9f510
--- /dev/null
+++ b/package/tvheadend/0002-configure-check-atomic-operations-on-a-64-bit-time_t.patch
@@ -0,0 +1,40 @@
+From 60e97bb0459b7a85a6866d10d235950e94e59080 Mon Sep 17 00:00:00 2001
+From: Josef Schlehofer <pepe.schlehofer@gmail.com>
+Date: Wed, 23 Dec 2026 11:58:00 +0100
+Subject: [PATCH] configure: check atomic operations on a 64-bit time_t
+
+Since commit fe47ecb5504a ("Fix time for 32bit systems again") the
+Makefile builds with _TIME_BITS=64, but the check for atomic operations
+on time_t does not. Where time_t is 32-bit by default and 64-bit atomic
+operations are missing, as on 32-bit MIPS with glibc, the check passes
+and the link fails:
+
+  undefined reference to `__sync_fetch_and_add_8'
+
+Set the same macros as the time_t format checks, so the build uses the
+mutex there.
+
+Upstream: https://github.com/tvheadend/tvheadend/pull/2553
+Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
+---
+ configure | 4 +++-
+ 1 file changed, 3 insertions(+), 1 deletion(-)
+
+diff --git a/configure b/configure
+index 38cc76c9b..7b0fe78e4 100755
+--- a/configure
++++ b/configure
+@@ -243,7 +243,9 @@ uint64_t test(uint64_t *ptr){
+ return __sync_fetch_and_add(ptr, 1);
+ }'
+ 
+-check_cc_snippet atomic_time_t '#include <stdint.h>
++check_cc_snippet atomic_time_t '#define _FILE_OFFSET_BITS 64
++#define _TIME_BITS 64
++#include <stdint.h>
+ #include <time.h>
+ uint64_t test(time_t *ptr){
+ return __sync_fetch_and_add(ptr, 1);
+-- 
+2.54.0 (Apple Git-157)
+
diff --git a/package/tvheadend/Config.in b/package/tvheadend/Config.in
index fa06f345e9..50b141e60d 100644
--- a/package/tvheadend/Config.in
+++ b/package/tvheadend/Config.in
@@ -1,14 +1,12 @@
 comment "tvheadend needs a toolchain w/ NPTL, headers >= 3.2, dynamic library"
 	depends on !BR2_TOOLCHAIN_HAS_THREADS_NPTL || \
 		!BR2_TOOLCHAIN_HEADERS_AT_LEAST_3_2 || BR2_STATIC_LIBS
-	depends on BR2_TOOLCHAIN_HAS_SYNC_8
 
 menuconfig BR2_PACKAGE_TVHEADEND
 	bool "tvheadend"
 	depends on !BR2_STATIC_LIBS # dladdr()
 	depends on BR2_TOOLCHAIN_HAS_THREADS_NPTL
 	depends on BR2_TOOLCHAIN_HEADERS_AT_LEAST_3_2
-	depends on BR2_TOOLCHAIN_HAS_SYNC_8
 	select BR2_PACKAGE_DTV_SCAN_TABLES
 	select BR2_PACKAGE_LIBICONV if !BR2_ENABLE_LOCALE
 	select BR2_PACKAGE_OPENSSL
-- 
2.50.1 (Apple Git-155)

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
