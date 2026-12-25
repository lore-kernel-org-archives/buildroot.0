Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68A3E606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 13:22:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=EufZrxjN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k0X9s+PL
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 25FBF406A7;
	Fri, 25 Dec 2026 13:22:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zrwZ0evtf-NC; Fri, 25 Dec 2026 13:22:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org C7870406AB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798204927;
	b=hHtObbQ5k20k9vtpsVkO4Mhh98DB/2wELZ8f3HtQjRJ6yC3+O3hM09H8k4MlAGpFvqfl
	 +9jgnwqF9wggDbn2MM8jkC2QpLrlpOVSTZohX2SSHP/dsVRGLiupQbFDogDqz/fjEOedR
	 Jx29Nf5xAjAUQ6EovpjDR7i4GCxws2r8nWvFNOdJw1Wz288Lf5Cgme1PjgwliBaJTVE61
	 vccwdLjUHoQtYrNzvmApTxk0j4+nixty7r4S0XDV6VS0aunaDLDvEZJwkEvY6O52fBFC4
	 jFk6m5yFSZFrZH1WWw3aCycPSOqWIM294yG1uflDF0MUxAXJp5b8ldSlPBmMQG0r9OQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798204927;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=DOiA1beRDfPzl4P2RpGCQZf2RVe2yNfSOM21aCRvKKM=;
	b=hOd3eOZyP6S4GyB3iQlZQGKOnKPizts0YbArOLrHlHz5crVDB1y0edfrwasOV+4xqj+a
	 sURV2teyvN1BSj3snQGqaQbTDDicoKyUGXfLGmBMDc2LNXD/3c2OfOalCJD7Sp9U7LERs
	 PPB5dwD0TSsdyU451623GxgRJ3lTD5o7FMDWXhpnxCqh6wvCimfoxRKHk8HxLt8311Hue
	 RtM+ZQRxDCEphucs/g/Z1DeHlonYdEjD14VtFikY/81bOikNv3h1TKNFK7V/Btk5SYCtL
	 9/fRBVzIzpUZ4zmr1GcbC5g1Ce7LmAdAAjwhk5jXomcgKnUxrHS6DLXyZQmT6w7GVMw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798204927;
	bh=DOiA1beRDfPzl4P2RpGCQZf2RVe2yNfSOM21aCRvKKM=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=EufZrxjN0ZWQ5uDXAxZiyYk3lwCphUccQqAHNb2NdBpVywUZAx1R/taMx50v1gOJS
	 bMaBcr5cuaQ4tNvbNM7CrM00rlC0LGDZBWatR6RwfeEfjS7ckuIQhYR0is3J4h802P
	 xzv9dISQ62pXV/+/gxwqzU7XlD6qmkjKmfTH7MF/Z9QhybNsuYAiEiuzX1XhF+a1+e
	 Z2ey3xpkNVM2Q/koDZ6ufOY8n0O21MI6fvZCFfy5g5BP6uIHBGynDDXXBzx1/zQqFy
	 RIsNEYNkEl91ZLEiFncWaY/iP/6W4EqK1YHqHcYlgY8wxrMR0rHaTWx3JcHkKq98+R
	 A81ObI1bzNJOQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C7870406AB;
	Fri, 25 Dec 2026 13:22:07 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 22C0322B
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 13:22:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 09078400E0
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 13:22:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AUvtZpCV_DLb for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 13:22:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org C7B7B40079
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::72a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::72a; helo=mail-qk1-x72a.google.com;
 envelope-from=pavelboshko@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=k0X9s+PL
Received: from mail-qk1-x72a.google.com (mail-qk1-x72a.google.com
 [IPv6:2607:f8b0:4864:20::72a])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C7B7B40079
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 13:22:05 +0000 (UTC)
Received: by mail-qk1-x72a.google.com with SMTP id
 af79cd13be357-952e8420bdbso351052085a.2
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 05:22:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798204924; x=1798809724; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kdN0ikBr+fiBwl0Qu9JLoqtQRSKg9qNEr6gcYcr0nx0=;
 b=k0X9s+PLzVm9hjRGW6sew0ejArUdQJm4Otm5Rk4n3czc9UinWT8OYTMu+sKnYDpDC6
 prpDWH4GP68M4xE+lUHpQGnvMxfmln+SiRvDwIav8ZNPsZxqGWYjlSwzI27+sr2sl2Si
 SAaYqZ8n35o57RpSmjnQYckAqbAvuNYoeg1B/6inyF7JfCcCJEI5IFz0KrfhqW1H2KMd
 vSFOzlyxUJMbZU+JMx22EejMGITrDf/1/GqQb3ZcFW/B7i3isNAe3HgPW79I5hN7yYId
 temdF1gLgF5S50aPLHPJbJeCZYzIghSjY3yw2g3DIG2t3tUz9GJvqZOz6ldqKwKUAhIS
 UV/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798204924; x=1798809724;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=kdN0ikBr+fiBwl0Qu9JLoqtQRSKg9qNEr6gcYcr0nx0=;
 b=LogEpJZeYU000B0zs8mAqPzEDVIa26fJWXOL4kTy8mtpPq4wpQEnwVEaQ6b4yC6NmY
 NUCeX1QIbAy2queZb3OgU0117y64Jeti8v3dSE2IXf8LauL93cJP1zYrGs4ZzmMi6tWZ
 WUXK/SRRiFqpP/rhd+VA6CqJA5QOmq0PNQHnBLyWwqVARIvo+FstdF73kwpPxt5pSszp
 uDGnqi6DQucLrNOe1QguFrQw6D1aDpw7JvnPt398TUzuoRTl1uPRMLqMgc2oBUO+9ZpG
 Kjdq1/XezDtL/3Ulyvhr60KChmm9zhNixnHaZpMHk6fURjgW4IEEdZ/SH89anAuu6O5p
 Ob4g==
X-Gm-Message-State: AB4q+uEye9YLRFxhwl6D+61WXSv/d80mh8IUHAsImHHqLuSEAQ2r4Yas
 Dl/BrVeqYfasbIBpfNkRgP0p14RXdGqxzZ2SITnV0NcYGG6GVBOwphBplbududGx
X-Gm-Gg: AZFdTZcLj+MSZvkdPKgpva0EninfN9lpotckQbgPbBBMRuGUg8dlKwBVfR2yJ6QnPTI
 89p3eHVZ+RPoiNuavUm7evgXrlrxY/VAuNai7sQ+JCFmONaVua8lKlN4Bbno2EHZuQhCN+3fhTb
 ESo39Lxilb/bh250n1nJ/7nr3Pt9i56oOMc7jMykVM4iRj+MzeIx5a8sC6lhFCGKa9vcccDa+QB
 tLHTUOaX01HKv1jh4ck15O8M8yu3Yzjim42u6sk7E2jG5EqwAHYYMsQZbxZg5q6WVmNa59U97Pb
 aRC5jztgsX8kF4KYiggwdEooDN4jkKEV9wvkMyk1oLOaJOR6P1HBK8vcL9A4N0wUaFqRUYgGkbj
 9ME+GKiVTjBUUIduomOUaXJNwQf0yZjaUJv4ZrzoB7akYlHA1xqYRVqpdu2W19+l5tyXUI7Lwpj
 fIBz02O4yb70j6mtviu4q3rkJIOVnZiZG6pHQVx3iNGZ/IRZ4KwZsmHEIQI+mJCo0vsg/AJPJHD
 hNa8mCbVa1NhwO6Ql5upmY+3c40rKJChZqtzQKKq4BIyaBqloJXcnBXTQHu4DH4Y64KVBkO8D4D
 pOHkk8Et6josPH7VKvk3TMQYkNX25e+9xQ/hz2iTfcZrKKCGu5LNn2sIDN+E8yfghogHhGTVZSC
 b9mKJ2eat7NU=
X-Received: by 2002:a05:620a:4142:b0:94a:7c04:631f with SMTP id
 af79cd13be357-9562c9bdd34mr2222792885a.58.1798204923992; 
 Fri, 25 Dec 2026 05:22:03 -0800 (PST)
Received: from sdnb-mac-00314 ([208.69.79.127])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-95323cac1a0sm1358693385a.37.2026.12.25.05.22.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 05:22:03 -0800 (PST)
From: Pavel Bozhko <pavelboshko@gmail.com>
To: buildroot@buildroot.org
Date: Fri, 25 Dec 2026 16:21:56 +0300
Message-ID: <20261225132156.14114-1-pavelboshko@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261224114556.89243-1-pavelboshko@gmail.com>
References: <20261224114556.89243-1-pavelboshko@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v4] package/cpcd: new package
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
Changes v3 -> v4 (suggested by Yegor Yefremov):
 - set Upstream: to https://github.com/SiliconLabsSoftware/cpc-daemon/pull/20
 - drop the blank line between Upstream: and Signed-off-by:

Changes v2 -> v3:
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
 ...fix-SSP-flag-and-git-revision-lookup.patch | 48 +++++++++++++++++++
 package/cpcd/Config.in                        | 17 +++++++
 package/cpcd/cpcd.hash                        |  3 ++
 package/cpcd/cpcd.mk                          | 25 ++++++++++
 6 files changed, 97 insertions(+)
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
index 0000000000..b0321bf37d
--- /dev/null
+++ b/package/cpcd/0001-cmake-fix-SSP-flag-and-git-revision-lookup.patch
@@ -0,0 +1,48 @@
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
+Upstream: https://github.com/SiliconLabsSoftware/cpc-daemon/pull/20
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
