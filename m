Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC7C7606A32F
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 14:50:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=i6dlL7IX
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A1DCA60743;
	Sat, 19 Dec 2026 14:50:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id St_RTtAmAdpp; Sat, 19 Dec 2026 14:50:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 997EC61038
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797691857;
	b=fhMZ9tPiu4tJUIsq9neyuyZxVyQdHOqfQH7vFF1iws+Ad1/8SjCknzbXE+O3WmxWz67h
	 SRaeyfw/lXJA4aVgyH8i0dpek7C5o3UGX0u6hrQIVfH4ii67wI+M2fQ4GYiOOENAr4VJJ
	 w4b4X3J/gYnFhGmlQm7TiuUS35hU6FhUwDEBd0/SSjUmwBDFMdFWyC9NhmYKJIhKWT/kq
	 /hOQKF+lGhPC4h4L3omOOWn5wHDj8ouHaLzgzsRXt2F5Ql9eQ2AFM9j9ElFxrmpkP9E4K
	 kfBFSpEZ+AsAHqJGpWILekbv5A4C2BzvbBkAUE8RozG61Renohz9z2Q3ONm19qGog3g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797691857;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Date:Message-ID:X-Mailer:MIME-Version:X-Last-TLS-Session-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=/m54kMNdzSsCT2Aaf/0hzdlaoaQFQY12WTTZT3OteGQ=;
	b=m8f2CbiqCtQvLxWZFkLtu1F2DQ27B1RsjkAqSJccxSIzIdjrQKAXQXLSdkJ7dKz85xdP
	 MTE165HbnviNZuRWOh0Jfq3ZMQgNs2ggs4UQYedbjhPeETDs8vQutBJi6Ubi0PNOOe1Kk
	 oqT6k/s1O8xgDrwDubbhVeUoW9E3k/PYEsvNJoGzOiAz156lcJrrdxEfkmRRKvxDv37Tv
	 yTNU2CvnLgPmJOO5OhaZ6pMNoaTjmoCa1hKrbIZH0Vdi1ZD4HfOh859LG0pJQ+KXsNRa/
	 T7IU/34qzwg6lNRifny80D/gn+l+V2EQRMbGftzqbLjTlJlcXw/19CxSmodak253Y6Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797691857;
	bh=/m54kMNdzSsCT2Aaf/0hzdlaoaQFQY12WTTZT3OteGQ=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:From;
	b=i6dlL7IXczXWYEUOEqdA242hXjn5wzVoYdgum+prjIUpmL85WTyFyfoqzqld6r6P6
	 AwZ39wm4FsAxsdCmXMDBe2FEYmT/gcNy4S2/0bezbrnKQHEwmQ1dY9/mEdWx46Q2eO
	 9gQji/INhKNjo1V0s6B+VpQusFEISZK21I4aE1HMEmpUcy7HRYCmhuTCkk/V232UGV
	 wlhFRXrfZRf+wcjm1QsDdaI9tegPyQWz+bsEbaJszsfnbJV0xBY6dlNV1KL6J6VAql
	 ObMnydYAinguGOhtHe2UUkcmvX7XqD9bhSF5QjyvKYXv5S77PTg7wSAQtJQbCAdbFv
	 cBEYsTxoSg4Ww==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 997EC61038;
	Sat, 19 Dec 2026 14:50:57 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 635071A6
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 14:50:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 492AB8222E
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 14:50:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HSLaSGL6tihS for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 14:50:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 076D78222D
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=195.201.24.99;
 helo=mail.heine.tech; envelope-from=buildroot@heine.tech; receiver=<UNKNOWN> 
Received: from mail.heine.tech (mail.heine.tech [195.201.24.99])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 076D78222D
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 14:50:40 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id C75411814BD; Sat, 19 Dec 2026 15:50:37 +0100 (CET)
To: buildroot@buildroot.org
Date: Sat, 19 Dec 2026 15:49:39 +0100
Message-ID: <20261219144947.36760-2-buildroot@heine.tech>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
Subject: [Buildroot] [PATCH v2 1/5] package/boost: enforce GCC requirements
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

in Config.in:
Add missing compiler version guards for packages using C++11/14
GCC 4.8 for JSON and URL
GCC 4.9 for Wave (needs <regex>)
GCC 5 for Locale and Nowide (needs libstdc++ features)

in boost.mk:
GCC before 6 defaults to C++03, so version guards alone do not enable
the required C++ Standard. This leads to silently not building a
selected package when the required C++ Version is not selected.
For these compilers, enforce C++14 when Math is selected, or C++11
when a selected library requires it. Preserve compiler defaults for
C++03-only selections and GCC 6 or newer.

Signed-off-by: Michael Nosthoff <buildroot@heine.tech>
Assisted-by: Github Copilot
---
V2: update description for boost.mk to be clearer

---
 package/boost/Config.in | 22 ++++++++++++++++++++++
 package/boost/boost.mk  | 18 ++++++++++++++++++
 2 files changed, 40 insertions(+)

diff --git a/package/boost/Config.in b/package/boost/Config.in
index 55de357beb..69e65b3c25 100644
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
@@ -382,6 +394,7 @@ comment "boost-type_erasure needs a toolchain not affected by GCC bug 64735"
 
 config BR2_PACKAGE_BOOST_URL
 	bool "boost-url"
+	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_4_8 # C++11
 	help
 	  Boost.URL is a portable C++ library which provides containers
 	  and algorithms which model a "URL," more formally described
@@ -393,11 +406,15 @@ config BR2_PACKAGE_BOOST_URL
 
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
@@ -408,6 +425,11 @@ config BR2_PACKAGE_BOOST_WAVE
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
