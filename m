Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 416BB606A320
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 11:46:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=hkHtyBiG;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ttk0ttxj
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1170280F6A;
	Thu, 24 Dec 2026 11:46:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QWu4zZYYzg61; Thu, 24 Dec 2026 11:46:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org E7E6081127
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798112789;
	b=fiLi74/wbT5lJJAbQVAzZ8u5wBEOlMB/Ou/3SmvqjhI6l/1t4fFth6Qm7WiQlGH372Va
	 7G7iWAun+CRDEKxBDvpYBLb7cbrIObQZL0rOrZV8aFkCOer5cbaEYkJ0qsJ1CqJJqbplJ
	 Dlv1MHod5QWFm61kv0zY4GyOlylRpU8NX++l0jIJfNxU4M09Ah+EPXo7QdbTLXt3rYn9n
	 mKfsUF5nFGrefKz8eh7lPRuzf8ViM2sWd3L4JSjKfMXyUy8hRBL2Mdne9FkqUzjLDo1im
	 TDbuVw9JVzriT1Sz/+3xnJhutduiZ36h1kmHTgDt/uKWW2DbdbD5fzPp1xKbIhxLO+g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798112789;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=jk8G5IZfdWLRxtaJvuZowiLIg7ju/FFdXZjOOQ0bIM8=;
	b=NbtowlhHtdchYEskWltwgk+rc4NCN0ZTCBwfXajAJa6teMWpBZXZe56yjS1Po6Z8XWlB
	 bWHLXOPISgib/FT7YzDHOQXx8alnLEvg2X5WUIf9YY7/2MJEn2VYa2e9A7+GC6qQPI8lN
	 5sbTwl4VWCEWiN3lcKdh204XUxVMFNkxqDJ8xccWFbGJhXUI1zTqvxal5rzx7elehnfZc
	 oOYo0T7vqh6KoXSO31Fj6MdoxaV+OCQ1PEDLHxuO/Wars7Hinh33/AKkvD6kGAQ3x7POv
	 WLUbW8sZwmGilxTWe9Pw4zEja+fedUCMKRA9G8JSbVK4+nqg2XLCSa8IRhnhvxmzY3Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ttk0ttxj;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798112789;
	bh=jk8G5IZfdWLRxtaJvuZowiLIg7ju/FFdXZjOOQ0bIM8=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=hkHtyBiGALHOZtDK0ydAr0M+ddpqZmQrTs3Xy688qsLcv+LC/3HiwYUnjLY92oC+J
	 MpfJbvRL+ZG/kig3ugeyUDyd26kMX1Nt3tzTsFzQ/Bjz+Ssvpd28wFL5GqDVT8Kx5b
	 QNIAfDqLaU/Var11sm0b/OERaXNsIhCSVPYT/cSXY8tlcDMJqm2T3uNyt8a8SqqS24
	 JtiN9SyFkU/uRS52/T6/sqCgDYT/FcdeAkEQ+HcIc0TbBVtWg5WRBbcb2j37pSL/7X
	 JJLZBojpfNkgXIBqmLrPHJhadoCRGiavquY11VrWQb/ijuq1qZXZ8ZR3nuBvXOWatI
	 gdi/62W5tejKQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E7E6081127;
	Thu, 24 Dec 2026 11:46:28 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0FC37330
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 11:46:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 01C3381127
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 11:46:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IjQIoj3u3E3k for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 11:46:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 8699D80F6A
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::129"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::129; helo=mail-lf1-x129.google.com;
 envelope-from=pavelboshko@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=ttk0ttxj
Received: from mail-lf1-x129.google.com (mail-lf1-x129.google.com
 [IPv6:2a00:1450:4864:20::129])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8699D80F6A
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 11:46:26 +0000 (UTC)
Received: by mail-lf1-x129.google.com with SMTP id
 2adb3069b0e04-5c5a4012fd2so2021633e87.1
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 03:46:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798112784; x=1798717584; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kvOo3of5B4lfefdLvSeowKASJUqlHOY0+WgRTpf5yBI=;
 b=ttk0ttxjr/qo9l6E7hmpVUnFfRk4+Z4G1vhyK4xCVh59lVVZf0gh2u0PXnMr7mIOGt
 PIrzb6CJfaCyhPaVdrkOYWlaSTUZoSMt9Cbj+qY9vaO/5gMchEE1qQKiQT1ZkAGPBHWM
 ms0/gefVzHDvwaEk6JoSjzlhxurvD/RuV7GlhScL3vQ1aCgJfreBtPRYmvXEzP94HL9o
 N7e3gFihv07zJMeAgM8TFIidj8iZ4CaCaJKeRS4Ej2iZlqCSvVaRjBezLGDHS22PIX7R
 jM26/M6aDksxWJnI1h3cOEMZZlw2RPUMpDlGEkIQXhaIeqRg53h4VwlyUuJIkLMxcLmV
 qBNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798112784; x=1798717584;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=kvOo3of5B4lfefdLvSeowKASJUqlHOY0+WgRTpf5yBI=;
 b=17NrDs007VAZPq6nrXP19RxCaUf1PtUDBT2MZkuQyJA4p0AZao+PYZYp4gllTsAAZn
 gr1dNj8yBXpFTaqe5FRpI0SQ3XKEwTBam4pSjaGhrtZrf7ZeCo2tx7xpcvqbckZ7fI4l
 8T2ucOXFwdfbXW07hhyzZClAlDsrUdw9i+UNnGtJd+AWUXZjvVVja9XA2YzcUG0iV/ky
 vzqpDVVSU0V18xztJZfSU8XqcQEfOkePJan0aDUR7ztNkTF00TrSaOorBIpB04n19JLN
 ISuNseK6FO24+jffbZlx6w4uAZTww2g0xyE578fSojM8sS5LAwrSD6kxq71ubdJwz0oC
 rAXg==
X-Gm-Message-State: AB4q+uGo7E3b1fPVr0JZkosWIB/nzrldb60pQTPIEcViV8l+Ass8XE+U
 3B0PukfmwVGfH8sUTTFb4cTsmxuu8v0jX3GFtSD2WlJGUM7Vx2t9P6Qrapxbrg6n
X-Gm-Gg: AZFdTZdHdY4yWD9dZMtL2c6l1j9aLhu9Hb0i0oHQ7AOEaZsBMC9dNWn8wNpAc8eoGqu
 rIZegX9aaIwe9KWdbFmmcu/E5ILDnjiym1paDq0txvK6PntRWErbAJLBcZViDAuDgm8fO6pik+V
 /2XiP1sGZQ2jWFcto92zB/VmbeCApyOzSNF/kjNnFHqHmfSYmFkATIPcfmoDEXFqCOR7Zd4d34e
 BVWaL/ycQ4vgkeadN0XWM260jP+4alwcNjZ800lVepBW1zexP8RofOg4HeKblQjE8cS3VK8OygI
 3Go69rhSsexk4+zjA8F+dJL0J+CiKJwktKSCXzwUMgoRWdkO40IgP3xFCMOkbRuO5BXH3vK0eb4
 6soHLSS6tfnA6aahDZ34Hc1mdDqWYejzyhyfA+zlTC7WYvzY8rr7F/NaeeZIcPkOn0lwu7ZvbkW
 7LjOS85tD2LwGg67+qn1a+fFX7Mf6wFviIX5f8drnjx+APAkO2dHocStK6SftnWuKL2tCibLjHj
 mND0vcV9z96yXayg8yRr7oo9f2Bz0bQgAgIOGx2oTMPiACH+6nnqjQcvkwCQJRkvi0a2X8Qjuq2
 UJyaE6ztul/ETl9dkaq3fuXGxOgfxAt85q/PYQAmNUvZzNEen1uPpCNxVcROT51k8LscgBpUGZa
 0NPNLLZgabrjGiUs9J4cZK0sMD3G9CA==
X-Received: by 2002:a05:6512:3c9b:b0:5c5:d7e8:b1a3 with SMTP id
 2adb3069b0e04-5c5d7e8b36bmr183442e87.23.1798112783550; 
 Thu, 24 Dec 2026 03:46:23 -0800 (PST)
Received: from sdnb-mac-00314.sberdevices.ru ([208.69.79.127])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c594dcde99sm2062812e87.34.2026.12.24.03.46.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 03:46:22 -0800 (PST)
From: Pavel Bozhko <pavelboshko@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 24 Dec 2026 14:45:56 +0300
Message-ID: <20261224114556.89243-1-pavelboshko@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261223101445.87611-1-pavelboshko@gmail.com>
References: <20261223101445.87611-1-pavelboshko@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v3] package/cpcd: new package
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Pavel Bozhko <pavelboshko@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CPCd is the Silicon Labs co-processor communication daemon. It lets
several protocol stacks share one UART, SPI or SDIO link to a
secondary processor, and installs the cpcd daemon together with
libcpc.

Signed-off-by: Pavel Bozhko <pavelboshko@gmail.com>
---
Changes v2 -> v3 (suggested by Yegor Yefremov):
 - regenerate the CMakeLists.txt patch with git format-patch from
   cpc-daemon v4.9.1 so it applies without offset
 - also stop looking for a git repository above the source directory,
   so cpcd --version does not report Buildroot's HEAD
 - point the Upstream: tag at the upstream submission
 - clarify that making mbedtls optional avoids the mbedtls 4.x build
   failure only when encryption is disabled

Changes v1 -> v2:
 - add a patch dropping the hard-coded -fstack-protector-strong in
   CMakeLists.txt, fixing link failures (__stack_chk_fail,
   __stack_chk_fail_local) and letting BR2_SSP_* apply
 - make mbedtls optional instead of select'ing it, driving the upstream
   ENABLE_ENCRYPTION option accordingly
 - move the shared-library / missing ARCHIVE comment next to the
   !BR2_STATIC_LIBS dependency in Config.in
---
 DEVELOPERS                                    |  3 ++
 package/Config.in                             |  1 +
 ...fix-SSP-flag-and-git-revision-lookup.patch | 49 +++++++++++++++++++
 package/cpcd/Config.in                        | 17 +++++++
 package/cpcd/cpcd.hash                        |  3 ++
 package/cpcd/cpcd.mk                          | 25 ++++++++++
 6 files changed, 98 insertions(+)
 create mode 100644 package/cpcd/0001-cmake-fix-SSP-flag-and-git-revision-lookup.patch
 create mode 100644 package/cpcd/Config.in
 create mode 100644 package/cpcd/cpcd.hash
 create mode 100644 package/cpcd/cpcd.mk

diff --git a/DEVELOPERS b/DEVELOPERS
index 4dad46012e..725eb4d88a 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -2723,6 +2723,9 @@ F:	package/umtprd/
 N:	Paul Elder <paul.elder@ideasonboard.com>
 F:	package/raw2rgbpnm/
 
+N:	Pavel Bozhko <pavelboshko@gmail.com>
+F:	package/cpcd/
+
 N:	Pedro Aguilar <paguilar@paguilar.org>
 F:	package/bdwgc/
 F:	package/guile/
diff --git a/package/Config.in b/package/Config.in
index 143b0f318f..1c4c4dcc59 100644
--- a/package/Config.in
+++ b/package/Config.in
@@ -480,6 +480,7 @@ endmenu
 	source "package/cbootimage/Config.in"
 	source "package/cc-tool/Config.in"
 	source "package/cdrkit/Config.in"
+	source "package/cpcd/Config.in"
 	source "package/cpuburn-arm/Config.in"
 	source "package/crucible/Config.in"
 	source "package/cryptsetup/Config.in"
diff --git a/package/cpcd/0001-cmake-fix-SSP-flag-and-git-revision-lookup.patch b/package/cpcd/0001-cmake-fix-SSP-flag-and-git-revision-lookup.patch
new file mode 100644
index 0000000000..0cfb428cec
--- /dev/null
+++ b/package/cpcd/0001-cmake-fix-SSP-flag-and-git-revision-lookup.patch
@@ -0,0 +1,49 @@
+From ab9bcd30c286fc2e27bd7f253bfb7cd13740f718 Mon Sep 17 00:00:00 2001
+From: Pavel Bozhko <pavelboshko@gmail.com>
+Date: Wed, 23 Dec 2026 17:44:23 +0300
+Subject: [PATCH] cmake: fix SSP flag and git revision lookup
+
+CMakeLists.txt unconditionally adds -fstack-protector-strong. On
+toolchains whose C library does not provide the stack-smashing
+protection helpers, linking fails with undefined references to
+__stack_chk_fail and __stack_chk_fail_local. Drop the hard-coded
+flag so the stack-protector policy is left to the toolchain or
+build system.
+
+get_git_head_revision() is also called with
+ALLOW_LOOKING_ABOVE_CMAKE_SOURCE_DIR. When the release tarball is
+configured inside another git checkout, CMake walks up, finds that
+repository and records its HEAD as CPCd's Git commit. Drop the
+argument so a tarball build reports GITDIR-NOTFOUND instead, which
+is already the result when the build directory is outside any git
+repository.
+
+Upstream: https://github.com/SiliconLabsSoftware/cpc-daemon/pull/REPLACE_WITH_PR_NUMBER
+
+Signed-off-by: Pavel Bozhko <pavelboshko@gmail.com>
+---
+ CMakeLists.txt | 4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 26a7b2b..eab3dee 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -72,7 +72,7 @@ endif()
+
+ ###
+
+-add_compile_options(-fno-omit-frame-pointer -fstack-protector-strong)
++add_compile_options(-fno-omit-frame-pointer)
+ if(TARGET LTTng::UST)
+   link_libraries(LTTng::UST)
+ endif()
+@@ -90,7 +90,7 @@ else()
+   set(COVERAGE_ENABLED NO)
+ endif()
+
+-get_git_head_revision(GIT_REFSPEC GIT_SHA1 ALLOW_LOOKING_ABOVE_CMAKE_SOURCE_DIR)
++get_git_head_revision(GIT_REFSPEC GIT_SHA1)
+ configure_file("./misc/config.h.in" "config.h" @ONLY)
+ configure_file("./libcpc.pc.in" "libcpc.pc" @ONLY)
+ configure_file("./templates/cpcd.service.in" "cpcd.service" @ONLY)
diff --git a/package/cpcd/Config.in b/package/cpcd/Config.in
new file mode 100644
index 0000000000..49cc83052a
--- /dev/null
+++ b/package/cpcd/Config.in
@@ -0,0 +1,17 @@
+config BR2_PACKAGE_CPCD
+	bool "cpcd"
+	depends on BR2_TOOLCHAIN_HAS_THREADS
+	depends on BR2_TOOLCHAIN_HEADERS_AT_LEAST_4_8 # linux/gpio.h
+	# libcpc is installed as a shared library: the upstream install()
+	# rule has no ARCHIVE destination.
+	depends on !BR2_STATIC_LIBS
+	help
+	  Co-Processor Communication Daemon (CPCd) lets several
+	  protocol stacks share one physical link (UART, SPI or
+	  SDIO) to a Silicon Labs secondary processor.
+
+	  https://github.com/SiliconLabsSoftware/cpc-daemon
+
+comment "cpcd needs a toolchain w/ threads, headers >= 4.8, dynamic library"
+	depends on !BR2_TOOLCHAIN_HAS_THREADS || \
+		!BR2_TOOLCHAIN_HEADERS_AT_LEAST_4_8 || BR2_STATIC_LIBS
diff --git a/package/cpcd/cpcd.hash b/package/cpcd/cpcd.hash
new file mode 100644
index 0000000000..acf1d63e6b
--- /dev/null
+++ b/package/cpcd/cpcd.hash
@@ -0,0 +1,3 @@
+# Locally calculated
+sha256  70bb3be6a7e05a447d0827813b238905de3f639547a9a3b2f82be9dd01c29129  cpcd-4.9.1.tar.gz
+sha256  09e876c51563cc0a8c046ad468aeb7c2950a2e63c67466980c6fae3acbd131e8  LICENSE
diff --git a/package/cpcd/cpcd.mk b/package/cpcd/cpcd.mk
new file mode 100644
index 0000000000..abd9353e4c
--- /dev/null
+++ b/package/cpcd/cpcd.mk
@@ -0,0 +1,25 @@
+################################################################################
+#
+# cpcd
+#
+################################################################################
+
+CPCD_VERSION = 4.9.1
+CPCD_SITE = $(call github,SiliconLabsSoftware,cpc-daemon,v$(CPCD_VERSION))
+CPCD_LICENSE = Silicon Labs Master Software License Agreement (MSLA)
+CPCD_LICENSE_FILES = LICENSE
+CPCD_INSTALL_STAGING = YES
+
+ifeq ($(BR2_PACKAGE_MBEDTLS),y)
+CPCD_DEPENDENCIES += mbedtls
+CPCD_CONF_OPTS += -DENABLE_ENCRYPTION=ON
+else
+CPCD_CONF_OPTS += -DENABLE_ENCRYPTION=OFF
+endif
+
+define CPCD_INSTALL_INIT_SYSTEMD
+	$(INSTALL) -D -m 0644 $(@D)/cpcd.service \
+		$(TARGET_DIR)/usr/lib/systemd/system/cpcd.service
+endef
+
+$(eval $(cmake-package))
-- 
2.50.1 (Apple Git-155)

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
