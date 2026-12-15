Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1C66606A31F
	for <buildroot@archiver.kernel.org>; Tue, 15 Dec 2026 15:58:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=loz0U+iY
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6D7CE40576;
	Tue, 15 Dec 2026 15:58:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AmZZHZQfmqq4; Tue, 15 Dec 2026 15:58:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C90204043E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797350293;
	b=gloSvQJ5qEqlzmncsRv4/M5ooHcuNigqtpSW1UXjjGO8x8WNya/+ZbUHaM2a4AY92lWY
	 Hzu+h4/IWkMssMpbtOTJAZKwhjut/rmLyXnzjtukq5GHQJS+qVVcyYDxrdZYrpi91Dl4b
	 KKYF1s53QlPXGFCm42EOuM/Tl60YvZslfdheQjxCDUaCIKXu9EVAWFt8Xl5vjynG05jDJ
	 4sa+vpf/7bXqfryxe9H+PKcWatI/+9AKpHYv5WX9w8SvMiu0Qj1uRi/05aiQ5TQWJIasm
	 PGGiiiboRQNMDOCbnUILfJj1H79vOTzJiI14OvsrnYZQ5qriJh2dePjqWJuSuVIKJFA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797350293;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Last-TLS-Session-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Type:Content-Transfer-Encoding:
	 Errors-To:Sender;
	bh=xYHZgdAmMCwTD+LEaqSUddzRVtZC3A3PaXQOXd2XfKM=;
	b=LOsGZ3JZDqyg8x4nzmNsr5XK2l4ttXGxAD2MV/9KU8CNrTY33Y+YFiNwyXzNGWkB3rly
	 yPQ4n65xpf5ydYDpejfgf2I2GdiXOtaOU+hJ6cg9pyLxSoIy+7jSN61NrSQuQz1SgLzRF
	 ngh3G1MjdTF1ruH6tAkk6q4QMISGrokUcOH+4Rk8WhNcYFxoScs67O9/LgyuH/IxSA/EQ
	 ui1WJnz7sbzHJ45BD6uoCVYeWnWGLahoWS2gNflEdTAaO2+Xb98lh+vpWIuQpdCeS/Pc8
	 rebyiPF++qrmL18JkyTkld7cv9+2bPzuMD1V6JxwL/GYTWHylnTaUHgUfV88MLw9z5w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797350293;
	bh=xYHZgdAmMCwTD+LEaqSUddzRVtZC3A3PaXQOXd2XfKM=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 From;
	b=loz0U+iYF87L5l1BiLr+zW8aZFKV/wuVjkCeavfZQGwwyADnuh3I6v4ffBup3rI34
	 heFKA2IqwMX9PDJ50efe+caXzyDtwIrHfY/eCPrDFAMT1o4H3FBfCG3r1sz3R6+fiD
	 XYWn87qAgjeqYzbaz5/CJu26a3mFkQVXg6jzTtzVq4FqlPzH6Wh+Quq4mmTVBf+s+I
	 KeKF2F2rCepflPNUQXQy31sWhqOCFsfPJfn5+00NX4WZ11RtuTNUXan7/0J1Q9DFTu
	 5UGF35PRYtsmsIrwCBXHfUmSiwdZbvc0KC9B2bmit/+K1ZYmbCpJbrVijFIEiLdFZK
	 myJrDu6IOtFhw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C90204043E;
	Tue, 15 Dec 2026 15:58:13 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 3BA39364
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 15:58:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 35981404EC
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 15:58:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1UCQ-LJgbOXF for <buildroot@buildroot.org>;
 Tue, 15 Dec 2026 15:58:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DFBAB4043E
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:4f8:1c0c:5073::1; helo=mail.heine.tech;
 envelope-from=buildroot@heine.tech; receiver=<UNKNOWN> 
Received: from mail.heine.tech (mail.heine.tech [IPv6:2a01:4f8:1c0c:5073::1])
 by smtp4.osuosl.org (Postfix) with ESMTPS id DFBAB4043E
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 15:58:10 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 96CCE1814C0; Tue, 15 Dec 2026 16:58:08 +0100 (CET)
To: buildroot@buildroot.org
Date: Tue, 15 Dec 2026 16:57:52 +0100
Message-ID: <20261215155757.737658-5-buildroot@heine.tech>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215155757.737658-1-buildroot@heine.tech>
References: <20261215155757.737658-1-buildroot@heine.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
Subject: [Buildroot] [PATCH 5/6] support/testing: add tests for new Boost
 libraries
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

Exercise Charconv, Cobalt and Process using upstream tests to verify
that the libraries added in Boost 1.93 build and run on the target.
Build the Cobalt test as C++20 and enable Boost.Test for the Process
test.

Signed-off-by: Michael Nosthoff <buildroot@heine.tech>
Assisted-by: Github Copilot
---
 .../package/boost-runtime-test/CMakeLists.txt  | 12 ++++++++++++
 .../boost-runtime-test/boost-runtime-test.mk   |  8 ++++----
 support/testing/tests/package/test_boost.py    | 18 ++++++++++++++++++
 3 files changed, 34 insertions(+), 4 deletions(-)

diff --git a/support/testing/tests/package/br2-external/boost/package/boost-runtime-test/CMakeLists.txt b/support/testing/tests/package/br2-external/boost/package/boost-runtime-test/CMakeLists.txt
index 69edd6e7b9..cbcef21e33 100644
--- a/support/testing/tests/package/br2-external/boost/package/boost-runtime-test/CMakeLists.txt
+++ b/support/testing/tests/package/br2-external/boost/package/boost-runtime-test/CMakeLists.txt
@@ -17,8 +17,13 @@ set(BOOST_RUNTIME_TEST_PYTHON_SITE_DIR "" CACHE STRING "Python module install di
 # Libraries without an entry are built from src/boost-<lib>-test.cpp.
 set(upstream_atomic libs/atomic/test/atomic_api.cpp)
 
+set(upstream_charconv libs/charconv/test/limits.cpp)
+
 set(upstream_chrono libs/chrono/test/test_11012.cpp)
 
+set(upstream_cobalt libs/cobalt/test/main.cpp)
+set(standard_cobalt 20)
+
 set(upstream_container libs/container/test/synchronized_pool_resource_test.cpp)
 
 set(upstream_context libs/context/test/test_fcontext.cpp)
@@ -50,6 +55,10 @@ set(definitions_math BOOST_TEST_DYN_LINK)
 
 set(upstream_nowide libs/nowide/test/test_convert.cpp)
 
+set(upstream_process libs/process/test/v2/environment.cpp libs/process/test/v2/test_impl.cpp)
+set(components_process unit_test_framework)
+set(definitions_process BOOST_TEST_DYN_LINK)
+
 set(upstream_program_options libs/program_options/test/variable_map_test.cpp)
 
 set(upstream_random libs/random/test/test_ranlux24.cpp)
@@ -122,6 +131,9 @@ foreach(lib IN LISTS BOOST_RUNTIME_TEST_LIBS)
   target_link_libraries(${target} Boost::headers ${boost_targets}
                         Threads::Threads ${CMAKE_DL_LIBS})
   target_compile_definitions(${target} PRIVATE ${definitions_${lib}})
+  if(DEFINED standard_${lib})
+    set_target_properties(${target} PROPERTIES CXX_STANDARD ${standard_${lib}})
+  endif()
   foreach(include IN LISTS includes_${lib})
     target_include_directories(${target} PRIVATE ${BOOST_SOURCE_DIR}/${include})
   endforeach()
diff --git a/support/testing/tests/package/br2-external/boost/package/boost-runtime-test/boost-runtime-test.mk b/support/testing/tests/package/br2-external/boost/package/boost-runtime-test/boost-runtime-test.mk
index f2489339c5..c493114682 100644
--- a/support/testing/tests/package/br2-external/boost/package/boost-runtime-test/boost-runtime-test.mk
+++ b/support/testing/tests/package/br2-external/boost/package/boost-runtime-test/boost-runtime-test.mk
@@ -9,10 +9,10 @@ BOOST_RUNTIME_TEST_SITE_METHOD = local
 BOOST_RUNTIME_TEST_DEPENDENCIES = boost
 
 BOOST_RUNTIME_TEST_ALL_LIBS = \
-	atomic chrono container context contract coroutine date_time \
-	exception fiber filesystem graph iostreams json locale log math \
-	nowide program_options random regex serialization stacktrace \
-	system test thread timer type_erasure url wave
+	atomic charconv chrono cobalt container context contract coroutine \
+	date_time exception fiber filesystem graph iostreams json locale \
+	log math nowide process program_options random regex serialization \
+	stacktrace system test thread timer type_erasure url wave
 
 BOOST_RUNTIME_TEST_LIBS = \
 	$(foreach lib,$(BOOST_RUNTIME_TEST_ALL_LIBS), \
diff --git a/support/testing/tests/package/test_boost.py b/support/testing/tests/package/test_boost.py
index 3954aa5dec..b739a20a05 100644
--- a/support/testing/tests/package/test_boost.py
+++ b/support/testing/tests/package/test_boost.py
@@ -63,12 +63,24 @@ class TestBoostAtomic(TestBoostBase):
     config = boost_config(lib)
 
 
+class TestBoostCharconv(TestBoostBase):
+    __test__ = True
+    lib = "charconv"
+    config = boost_config(lib)
+
+
 class TestBoostChrono(TestBoostBase):
     __test__ = True
     lib = "chrono"
     config = boost_config(lib)
 
 
+class TestBoostCobalt(TestBoostBase):
+    __test__ = True
+    lib = "cobalt"
+    config = boost_config(lib)
+
+
 class TestBoostContainer(TestBoostBase):
     __test__ = True
     lib = "container"
@@ -164,6 +176,12 @@ class TestBoostNowide(TestBoostBase):
     config = boost_config(lib)
 
 
+class TestBoostProcess(TestBoostBase):
+    __test__ = True
+    lib = "process"
+    config = boost_config(lib, "BR2_PACKAGE_BOOST_TEST=y\n")
+
+
 class TestBoostProgramOptions(TestBoostBase):
     __test__ = True
     lib = "program_options"
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
