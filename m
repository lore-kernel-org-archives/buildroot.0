Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17BFD606A32F
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 14:53:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=a/cmVGvx
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id EBC3B60643;
	Sat, 19 Dec 2026 14:53:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Lx5KdLGeMNsV; Sat, 19 Dec 2026 14:53:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DFA6C6066B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797692034;
	b=oIj/fC7SbWMBPnTOOvKWW7cdycakDjtJNf+a+V8L2+OJ5PHawNxDnLSDlOWjXwPkhpv6
	 GpWQPtHMJNCmN/a9aoetyMP35kOZvx90QhRBcgCPdeonZBPKiB+oTKI4HGNqu51uRIDUN
	 +t0Fo6J3g4NEF+5NF9OlBS9duBqRUl1xLf4xNoQ8F3TbB/NiBIdcMkPZiTRhoy14S2tw2
	 cYqub61MmiEy/q3Aztj2Rr+OOE2nYAKp76mxHxcI/uykaK9D0P64VqspeNr+/MDXcH23d
	 OH2556GRgpHFrKIwYlJYWdb02yJ7FHG46EK2XQ3Oqwy5yrs7k772mTPYQwMn5is4YIg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797692034;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Last-TLS-Session-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Type:Content-Transfer-Encoding:
	 Errors-To:Sender;
	bh=339WXw7vkyl7lxNEdXU74fmTxOGcTuZGJhILASqFKrA=;
	b=LoqQahuK+Zpr3iD3hoXFeQMjbjHmdYyxFGVoTo35sdlo+QkY8zgVEQNMYin+h2yEntRN
	 o0UrD12nOQgkd9w2m9EC5WMVNjQluSbylfBfN9fNOFBsrEYqgHxGfNPPq/zyH91HaZTr5
	 DVe21gau3Vblj/b1E49ISJ9mL2cge7CfYUUtXci9OT3ddeyVqREfwhhZ+5LGKKPRrL8ok
	 21t9tBbNVEyG6W0dbPaR+TSkOCrUmcyAQqpsCWy8jQnpys3KnZj+5LiMvhLtx59m83M5y
	 m2DWtfDPmaGeP507FZEae6C6yMIi8swebjLWp/ReyikJqd/swXCZNDpiD42XvYbUrxg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797692033;
	bh=339WXw7vkyl7lxNEdXU74fmTxOGcTuZGJhILASqFKrA=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 From;
	b=a/cmVGvx4I9CR8Jpz8bN5mbSJlhcGcy1qNnCnXWwd7DDgOBOpLfcTsSOR+/iEzFrb
	 d9Z9LlX82unkIQkqNMnRnrv25FpOw5meKe9tHljZu/9AlpydqnpQ6ZekBuyC3AIVRg
	 kk/sOrJFmDBjVebEiLE+XGsypIa/2H2MlycztndoR6Cd55MRHy48Xsf/lc8RlVrmaB
	 Y8WFhjc7/R5FkjHq0Ep+TDyKGkZj3X16u0u6RDCtEZP4DpWgigOjG5IKyDQnrWk+3I
	 pIF60R3y7ZHRVaf9eEJc1jXHQbogODivokJcdUerc7keftgkAqbLRlyXPLGxOJ3eOI
	 cs4CRsZfSDQdQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DFA6C6066B;
	Sat, 19 Dec 2026 14:53:53 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id B68E3C6
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 14:53:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A7867400B5
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 14:53:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zkUUdjisxDo6 for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 14:53:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 3034240063
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=195.201.24.99;
 helo=mail.heine.tech; envelope-from=buildroot@heine.tech; receiver=<UNKNOWN> 
Received: from mail.heine.tech (mail.heine.tech [195.201.24.99])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 3034240063
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 14:53:50 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id B25EB1814BD; Sat, 19 Dec 2026 15:53:48 +0100 (CET)
To: buildroot@buildroot.org
Date: Sat, 19 Dec 2026 15:49:46 +0100
Message-ID: <20261219144947.36760-9-buildroot@heine.tech>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219144947.36760-2-buildroot@heine.tech>
References: <20261219144947.36760-2-buildroot@heine.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
Subject: [Buildroot] [PATCH v2 4/5] support/testing: add tests for new Boost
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
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Exercise Charconv, Cobalt and Process using upstream tests to verify
that the libraries added in Boost 1.93 build and run on the target.
Build the Cobalt test as C++20 and enable Boost.Test for the Process
test.

Signed-off-by: Michael Nosthoff <buildroot@heine.tech>
Assisted-by: Github Copilot
---
V2: 
- rebased on the changed testcode
- pipeline with this commit: https://gitlab.com/heinemml/buildroot/-/pipelines/3222514252

---
 .../package/boost-runtime-test/CMakeLists.txt  | 12 ++++++++++++
 .../boost-runtime-test/boost-runtime-test.mk   |  8 ++++----
 support/testing/tests/package/test_boost.py    | 18 ++++++++++++++++++
 3 files changed, 34 insertions(+), 4 deletions(-)

diff --git a/support/testing/tests/package/br2-external/boost/package/boost-runtime-test/CMakeLists.txt b/support/testing/tests/package/br2-external/boost/package/boost-runtime-test/CMakeLists.txt
index 54e66fcd13..986e4107e0 100644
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
@@ -131,6 +140,9 @@ else()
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
index 5883111152..12e3c40cda 100644
--- a/support/testing/tests/package/br2-external/boost/package/boost-runtime-test/boost-runtime-test.mk
+++ b/support/testing/tests/package/br2-external/boost/package/boost-runtime-test/boost-runtime-test.mk
@@ -9,10 +9,10 @@ BOOST_RUNTIME_TEST_SITE_METHOD = local
 BOOST_RUNTIME_TEST_DEPENDENCIES = boost
 
 BOOST_RUNTIME_TEST_ALL_LIBS = \
-	atomic chrono container context contract coroutine date_time \
-	exception fiber filesystem graph iostreams json locale log math \
-	nowide program_options python random regex serialization stacktrace \
-	system test thread timer type_erasure url wave
+	atomic charconv chrono cobalt container context contract coroutine \
+	date_time exception fiber filesystem graph iostreams json locale \
+	log math nowide process program_options python random regex serialization \
+	stacktrace system test thread timer type_erasure url wave
 
 BOOST_RUNTIME_TEST_LIB = $(call qstrip,$(BR2_PACKAGE_BOOST_RUNTIME_TEST_LIB))
 
diff --git a/support/testing/tests/package/test_boost.py b/support/testing/tests/package/test_boost.py
index 2547e28ce4..9915cf96cc 100644
--- a/support/testing/tests/package/test_boost.py
+++ b/support/testing/tests/package/test_boost.py
@@ -67,12 +67,24 @@ class TestBoostAtomic(TestBoostBase):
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
@@ -168,6 +180,12 @@ class TestBoostNowide(TestBoostBase):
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
