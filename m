Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21AFC606A32D
	for <buildroot@archiver.kernel.org>; Tue, 15 Dec 2026 15:58:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=g9cNL+Zd
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id ED0C2810A4;
	Tue, 15 Dec 2026 15:58:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wQgGQUtkPqI3; Tue, 15 Dec 2026 15:58:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 63EF481046
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797350292;
	b=NhKo1Ofrz7IUXWqkzHx4bysTHnUPVRfQmbPJ2eQ1oW2lLwTZzX9qm8kblLxGCajNYugg
	 DQH/+Qqj5ioTobqhP7vdejDxqb7qpiul+RTBfgujCaIw3TeeWjE8/hH9P0PmKE7tOOlTz
	 SCZjmUTeKOTXZHq+3IVEDhQhTCMw+PNkdvI150Fba4eoXz6PmGX0vnAPgUIpZzT7aGeRf
	 Pu5AL4HgSOi9YS7UvXU6EYWnphEBE+bjNu/sHWGZSXz3lJUIxPtww4GBbcNcQbm1IuHT6
	 GKVVjKDneeJlIChkFh0K13eGPMLXWp/IsroA1z8YBk81K2w2JfsSQcZo59Bz+mKl2NA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797350292;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Last-TLS-Session-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Type:Content-Transfer-Encoding:
	 Errors-To:Sender;
	bh=D+NBUgYh843y1UgSDvlarLEOY5K/B39Kqv40dWB2TB0=;
	b=mZltWCbn9LjrgIdxosRUMDq/EIwEdeJGxXg+UPpceOASuUpK04G2OD0r8zreNF77O4cV
	 CdJCf1ZU+6ZvtNRTvgB67KbSUgI25vY0Ck4BhY0FWVllYdV6uvfmkIbTTwiuuh68epU6m
	 0xAI2/noPM7x2K7qFsD+KInsB0nvOL7L61Plbi+CAL2hY0X63T/MVPruLyv4GVHc1n4Nh
	 Lf3criCP22CePUCD1q5R3NDtj9ySWaL9BUY/5jPPpenpDDfPXZkaP8mL3SyiNMondM4eu
	 L8t3rk4tgwCfei/sEAT1pDdEFADt/XNnlhbLAZKwOy54JMlP0y/D1mc2PIcXL4qUNLw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797350292;
	bh=D+NBUgYh843y1UgSDvlarLEOY5K/B39Kqv40dWB2TB0=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 From;
	b=g9cNL+ZdikW7tljJVv/VvsqhRFuIMT1SYJpNCyqlsqr0rmXN1f9MEwp9M1pgftAN0
	 /+lRc7xqABeKSZvvoICGIDmCqvxiWAsxkJg8D3rBbaejKSbfawmKDf+A65rzarfEot
	 lP5hzpWjTAQ8CzC8Lat6qkYhXFEDRMh54kg4DoQqTE60zc1j6p+gksC+NOFjVEJ1cE
	 jBm3rjkRHNuZa+6IwWqfEalF/J5/T3uMXdnm8KfYh4tR/TzmlYedJASltsXEZ+KTKQ
	 ycXN84/ZoiUEClBwhVhbceQaXgcKVD2IbJSy+EiAw05RkT1hWUBJHM1os5Ba5ZLujp
	 oSHVMxG7sJRlg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 63EF481046;
	Tue, 15 Dec 2026 15:58:12 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id EB942372
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 15:58:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id DB81781046
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 15:58:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0R8n769Y574u for <buildroot@buildroot.org>;
 Tue, 15 Dec 2026 15:58:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 109A58103B
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:4f8:1c0c:5073::1; helo=mail.heine.tech;
 envelope-from=buildroot@heine.tech; receiver=<UNKNOWN> 
Received: from mail.heine.tech (mail.heine.tech [IPv6:2a01:4f8:1c0c:5073::1])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 109A58103B
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 15:58:08 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 178391814C1; Tue, 15 Dec 2026 16:58:06 +0100 (CET)
To: buildroot@buildroot.org
Date: Tue, 15 Dec 2026 16:57:50 +0100
Message-ID: <20261215155757.737658-3-buildroot@heine.tech>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215155757.737658-1-buildroot@heine.tech>
References: <20261215155757.737658-1-buildroot@heine.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
Subject: [Buildroot] [PATCH 3/6] package/boost: enforce GCC requirements
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Michael Nosthoff via buildroot <buildroot@buildroot.org>
Reply-To: Michael Nosthoff <buildroot@heine.tech>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

in Config.in:
Add missing compiler version guards for packages using C++11/14
GCC 4.8 for JSON and URL
GCC 4.9 for Wave (needs <regex>)
GCC 5 for Locale and Nowide (needs libstdc++ features)

in boost.mk:
GCC before 6 defaults to C++03, so version guards alone do not enable
the required features. For these compilers, use GNU C++14 when Math is
selected, or GNU C++11 when a selected library requires it. Preserve
compiler defaults for C++03-only selections and GCC 6 or newer.

Signed-off-by: Michael Nosthoff <buildroot@heine.tech>
Assisted-by: Github Copilot
---
 package/boost/Config.in | 22 ++++++++++++++++++++++
 package/boost/boost.mk  | 18 ++++++++++++++++++
 2 files changed, 40 insertions(+)

diff --git a/package/boost/Config.in b/package/boost/Config.in
index 455fef4e5b..cc284fa857 100644
--- a/package/boost/Config.in
+++ b/package/boost/Config.in
@@ -183,6 +183,7 @@ config BR2_PACKAGE_BOOST_IOSTREAMS
 
 config BR2_PACKAGE_BOOST_JSON
 	bool "boost-json"
+	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_4_8 # C++11
 	select BR2_PACKAGE_BOOST_CONTAINER
 	help
 	  Boost.JSON is a portable C++ library which provides containers
@@ -191,8 +192,12 @@ config BR2_PACKAGE_BOOST_JSON
 
 	  To use the library "header-only" this option is not needed.
 
+comment "boost-json needs a toolchain w/ gcc >= 4.8"
+	depends on !BR2_TOOLCHAIN_GCC_AT_LEAST_4_8
+
 config BR2_PACKAGE_BOOST_LOCALE
 	bool "boost-locale"
+	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_5 # C++11 <type_traits>
 	# When boost-locale is enabled with icu support, Boost no
 	# longer supports building the libboost_* libraries as static
 	# libraries, causing build failures when other boost features
@@ -210,6 +215,9 @@ config BR2_PACKAGE_BOOST_LOCALE
 	help
 	  Provide localization and Unicode handling tools for C++.
 
+comment "boost-locale needs a toolchain w/ gcc >= 5"
+	depends on !BR2_TOOLCHAIN_GCC_AT_LEAST_5
+
 comment "boost-locale needs a toolchain w/ dynamic library"
 	depends on BR2_TOOLCHAIN_SUPPORTS_ALWAYS_LOCKFREE_ATOMIC_INTS
 	depends on BR2_PACKAGE_ICU
@@ -289,9 +297,13 @@ comment "boost-mpi needs a toolchain w/ dynamic library, NPTL"
 
 config BR2_PACKAGE_BOOST_NOWIDE
 	bool "boost-nowide"
+	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_5 # C++11, libstdc++
 	help
 	  Library for cross-platform, unicode aware programming.
 
+comment "boost-nowide needs a toolchain w/ gcc >= 5"
+	depends on !BR2_TOOLCHAIN_GCC_AT_LEAST_5
+
 config BR2_PACKAGE_BOOST_PROGRAM_OPTIONS
 	bool "boost-program_options"
 	help
@@ -380,6 +392,7 @@ comment "boost-type_erasure needs a toolchain not affected by GCC bug 64735"
 
 config BR2_PACKAGE_BOOST_URL
 	bool "boost-url"
+	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_4_8 # C++11
 	help
 	  Boost.URL is a portable C++ library which provides containers
 	  and algorithms which model a "URL," more formally described
@@ -391,11 +404,15 @@ config BR2_PACKAGE_BOOST_URL
 
 	  To use the library "header-only" this option is not needed.
 
+comment "boost-url needs a toolchain w/ gcc >= 4.8"
+	depends on !BR2_TOOLCHAIN_GCC_AT_LEAST_4_8
+
 config BR2_PACKAGE_BOOST_WAVE
 	bool "boost-wave"
 	# limitation of assembler for coldfire
 	# error: Tried to convert PC relative branch to absolute jump
 	depends on !BR2_m68k_cf
+	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_4_9 # C++11 <regex>
 	depends on BR2_TOOLCHAIN_SUPPORTS_ALWAYS_LOCKFREE_ATOMIC_INTS # boost-thread
 	depends on !BR2_TOOLCHAIN_HAS_GCC_BUG_64735 # boost-thread
 	select BR2_PACKAGE_BOOST_FILESYSTEM
@@ -406,6 +423,11 @@ config BR2_PACKAGE_BOOST_WAVE
 	  preprocessor functionality packed behind an easy to use
 	  iterator interface.
 
+comment "boost-wave needs a toolchain w/ gcc >= 4.9"
+	depends on !BR2_m68k_cf
+	depends on BR2_TOOLCHAIN_SUPPORTS_ALWAYS_LOCKFREE_ATOMIC_INTS
+	depends on !BR2_TOOLCHAIN_GCC_AT_LEAST_4_9
+
 comment "boost-wave needs a toolchain not affected by GCC bug 64735"
 	depends on !BR2_m68k_cf
 	depends on BR2_TOOLCHAIN_SUPPORTS_ALWAYS_LOCKFREE_ATOMIC_INTS
diff --git a/package/boost/boost.mk b/package/boost/boost.mk
index b0db2146ab..25c4cb63f6 100644
--- a/package/boost/boost.mk
+++ b/package/boost/boost.mk
@@ -105,6 +105,24 @@ BOOST_OPTS += toolset=gcc \
 	--layout=system \
 	--user-config=$(@D)/user-config.jam
 
+# GCC before 6 defaults to C++03. Only raise the language standard when
+# a selected library requires it.
+ifeq ($(BR2_TOOLCHAIN_GCC_AT_LEAST_6),)
+ifeq ($(BR2_PACKAGE_BOOST_MATH),y)
+BOOST_OPTS += cxxstd=14
+else ifneq ($(filter y,\
+	$(BR2_PACKAGE_BOOST_CONTEXT) \
+	$(BR2_PACKAGE_BOOST_COROUTINE) \
+	$(BR2_PACKAGE_BOOST_FIBER) \
+	$(BR2_PACKAGE_BOOST_JSON) \
+	$(BR2_PACKAGE_BOOST_LOCALE) \
+	$(BR2_PACKAGE_BOOST_NOWIDE) \
+	$(BR2_PACKAGE_BOOST_URL) \
+	$(BR2_PACKAGE_BOOST_WAVE)),)
+BOOST_OPTS += cxxstd=11
+endif
+endif
+
 ifeq ($(BR2_sparc64),y)
 BOOST_OPTS += architecture=sparc instruction-set=ultrasparc
 endif
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
