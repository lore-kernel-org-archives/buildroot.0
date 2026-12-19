Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32FDF606A32F
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 14:51:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Y8i5WSw7
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 129FD60699;
	Sat, 19 Dec 2026 14:51:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id c4bzYKCe42ie; Sat, 19 Dec 2026 14:51:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 000896066B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797691917;
	b=LBY29uEr70pCkvEmq8ph9uI4lbD1Y3PCUoRq4/IbXXzcHqdmXsn8jfD480rjbcvyA9Q1
	 382OFkzN+ESXi69QyO19gT0aHWPc9MZRtW5lZ1s2MrQ4uzlDB7tb2bUcrsgr9aSD0c5jy
	 I+33Z10oFmdq1+8Ce9/PYgud5NuK0LjK6haynFk/IXTSZgRWP0NN1v7NKk/BSR6SKx9VE
	 PmHxKAKbP5pczaFOJwi75EmT9eM563SDjl6P4SpwdCxX2ASJnrXBxUJV+3ktF3qel7dBW
	 eCFgednjmEYxEViKnPOgizHq57hekGl9Vonm/uCZpKxZmhxOsxHe66x+7HuL8z+R07g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797691917;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Last-TLS-Session-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Type:Content-Transfer-Encoding:
	 Errors-To:Sender;
	bh=R4ppJExAlMTR/KT25GUEebIj6i62OR2d+W+vUlfZwWs=;
	b=bwkDGLR0ZRky0d5nq11y8nPzgEPSO7Cb8UssnvjaDcrI11dydsWeCjBCtuYWrXeBxbXW
	 GYgDhnvtvDQXf3GtUe+e4lt/k7noJPHXg+vMICDCie1+UMpVrmE6TabS7vWraqBq2uLPL
	 Lmktf1W4kcI5kKKYl8CP//MVxhkyNd5wDMV+29EDF5ZuKSch6G0X30l4VLC+vD6KdgS+s
	 +govYgZYvJNpK34JNog8Rtg01mChLvi8dXMl8g7I/5NigOu0ffTaSND5sbO339g1m3nsd
	 /U0/yVp0pdB8vxsMdYG5eUZZ0AAGbKue04JBk5zWNyYdaILJxP3j/5zGiYdbSiNVd7w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797691917;
	bh=R4ppJExAlMTR/KT25GUEebIj6i62OR2d+W+vUlfZwWs=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 From;
	b=Y8i5WSw762h5Yvvtb986ysTs9PBxfHPpt7aoh3/SkmFUCrJL1sErxeTKQrVaufJ+s
	 0KF48SlF2d7tim1sYSG7UC6A6j7RdWwxlqB8fXAtIXIDdfoNDckBPhObqMGR9gQ3ys
	 pFECypm9pvsUmEpcBiXbuUHxR/KYZvT2RUasuijcNG8BV9R4f34L0p9uKG3I+mpBWb
	 SSuhM21z8Pm30YsqM0gx9kpJY3IlUAt3bBznMgIKSXG1o3ZYeytMbtS3J6tL3GTBTN
	 f5CyMx/GrNdg7x3PS4X4vLY/4aJOfdTYWszRbBSAG1rD5c04+aJ6hXQRXXLkiyIgdA
	 Gwm0x7WDp6+5w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 000896066B;
	Sat, 19 Dec 2026 14:51:56 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 38DCBD3
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 14:51:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1EEA082057
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 14:51:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id s8sicwitvkQ0 for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 14:51:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C1F0C81F55
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:4f8:1c0c:5073::1; helo=mail.heine.tech;
 envelope-from=buildroot@heine.tech; receiver=<UNKNOWN> 
Received: from mail.heine.tech (mail.heine.tech [IPv6:2a01:4f8:1c0c:5073::1])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C1F0C81F55
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 14:51:53 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 8A7641814BD; Sat, 19 Dec 2026 15:51:50 +0100 (CET)
To: buildroot@buildroot.org
Date: Sat, 19 Dec 2026 15:49:41 +0100
Message-ID: <20261219144947.36760-4-buildroot@heine.tech>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219144947.36760-2-buildroot@heine.tech>
References: <20261219144947.36760-2-buildroot@heine.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
Subject: [Buildroot] [PATCH v2 2/5] support/testing: Boost: build only
 selected test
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Boost runtime-test package builds tests for every enabled library,
even though run-test runs each test separately. Dependencies can
therefore pull in unrelated tests and their own build requirements.

Change the behaviour to select and validate one library per run and
build only its test. Check for unexpected test executables and drop
unnecessary Boost.Test selections.

Signed-off-by: Michael Nosthoff <buildroot@heine.tech>
Assisted-by: Github Copilot
---
V2: 
this commit was added to the series to adress the build issue when
depending libraries where requiring boost-unit-test.

Pipeline with this commit:
https://gitlab.com/heinemml/buildroot/-/pipelines/3222516970

---
 .../package/boost-runtime-test/CMakeLists.txt | 33 ++++++++++---------
 .../package/boost-runtime-test/Config.in      | 10 ++++--
 .../boost-runtime-test/boost-runtime-test.mk  | 20 +++++++----
 support/testing/tests/package/test_boost.py   |  6 +++-
 4 files changed, 44 insertions(+), 25 deletions(-)

diff --git a/support/testing/tests/package/br2-external/boost/package/boost-runtime-test/CMakeLists.txt b/support/testing/tests/package/br2-external/boost/package/boost-runtime-test/CMakeLists.txt
index 69edd6e7b9..54e66fcd13 100644
--- a/support/testing/tests/package/br2-external/boost/package/boost-runtime-test/CMakeLists.txt
+++ b/support/testing/tests/package/br2-external/boost/package/boost-runtime-test/CMakeLists.txt
@@ -5,8 +5,8 @@ set(CMAKE_CXX_STANDARD 14)
 set(THREADS_PREFER_PTHREAD_FLAG ON)
 find_package(Threads REQUIRED)
 
-# Names of the boost libraries to test
-set(BOOST_RUNTIME_TEST_LIBS "" CACHE STRING "Boost libraries to test")
+# Name of the boost library to test
+set(BOOST_RUNTIME_TEST_LIB "" CACHE STRING "Boost library to test")
 # Boost source tree, the upstream tests are built straight from it
 set(BOOST_SOURCE_DIR "" CACHE PATH "Boost source tree")
 # Set to build a boost-python extension module
@@ -92,18 +92,27 @@ function(boost_components out)
   set(${out} ${components} PARENT_SCOPE)
 endfunction()
 
-boost_components(all_components ${BOOST_RUNTIME_TEST_LIBS})
-if(BOOST_RUNTIME_TEST_PYTHON_INCLUDE_DIR)
-  list(APPEND all_components python)
+if(NOT BOOST_RUNTIME_TEST_LIB OR BOOST_RUNTIME_TEST_LIB MATCHES ";")
+  message(FATAL_ERROR "Select exactly one Boost library to test")
 endif()
 
-find_package(Boost REQUIRED CONFIG COMPONENTS ${all_components})
+set(lib ${BOOST_RUNTIME_TEST_LIB})
+boost_components(components ${lib})
+find_package(Boost REQUIRED CONFIG COMPONENTS ${components})
 
-foreach(lib IN LISTS BOOST_RUNTIME_TEST_LIBS)
+if(lib STREQUAL "python")
+  if(NOT BOOST_RUNTIME_TEST_PYTHON_INCLUDE_DIR OR NOT BOOST_RUNTIME_TEST_PYTHON_SITE_DIR)
+    message(FATAL_ERROR "The Python include and site directories are required")
+  endif()
+  add_library(boost_python_test MODULE src/boost-python-test.cpp)
+  set_target_properties(boost_python_test PROPERTIES PREFIX "")
+  target_include_directories(boost_python_test PRIVATE ${BOOST_RUNTIME_TEST_PYTHON_INCLUDE_DIR})
+  target_link_libraries(boost_python_test Boost::headers Boost::python)
+  install(TARGETS boost_python_test LIBRARY DESTINATION ${BOOST_RUNTIME_TEST_PYTHON_SITE_DIR})
+else()
   string(REPLACE "_" "-" name ${lib})
   set(target boost-${name}-test)
 
-  boost_components(components ${lib})
   set(boost_targets)
   foreach(component IN LISTS components)
     list(APPEND boost_targets Boost::${component})
@@ -126,12 +135,4 @@ foreach(lib IN LISTS BOOST_RUNTIME_TEST_LIBS)
     target_include_directories(${target} PRIVATE ${BOOST_SOURCE_DIR}/${include})
   endforeach()
   install(TARGETS ${target} RUNTIME DESTINATION bin)
-endforeach()
-
-if(BOOST_RUNTIME_TEST_PYTHON_INCLUDE_DIR)
-  add_library(boost_python_test MODULE src/boost-python-test.cpp)
-  set_target_properties(boost_python_test PROPERTIES PREFIX "")
-  target_include_directories(boost_python_test PRIVATE ${BOOST_RUNTIME_TEST_PYTHON_INCLUDE_DIR})
-  target_link_libraries(boost_python_test Boost::headers Boost::python)
-  install(TARGETS boost_python_test LIBRARY DESTINATION ${BOOST_RUNTIME_TEST_PYTHON_SITE_DIR})
 endif()
diff --git a/support/testing/tests/package/br2-external/boost/package/boost-runtime-test/Config.in b/support/testing/tests/package/br2-external/boost/package/boost-runtime-test/Config.in
index a7bdafd7ee..64787fe85e 100644
--- a/support/testing/tests/package/br2-external/boost/package/boost-runtime-test/Config.in
+++ b/support/testing/tests/package/br2-external/boost/package/boost-runtime-test/Config.in
@@ -2,5 +2,11 @@ config BR2_PACKAGE_BOOST_RUNTIME_TEST
 	bool "boost-runtime-test"
 	depends on BR2_PACKAGE_BOOST
 	help
-	  Test programs for the Boost libraries. A test program is
-	  built for each enabled Boost library.
+	  Build a test program for one Boost library.
+
+config BR2_PACKAGE_BOOST_RUNTIME_TEST_LIB
+	string "Boost library to test"
+	depends on BR2_PACKAGE_BOOST_RUNTIME_TEST
+	help
+	  Name of an enabled Boost library whose runtime test should be
+	  built, for example "python" or "date_time".
diff --git a/support/testing/tests/package/br2-external/boost/package/boost-runtime-test/boost-runtime-test.mk b/support/testing/tests/package/br2-external/boost/package/boost-runtime-test/boost-runtime-test.mk
index f2489339c5..5883111152 100644
--- a/support/testing/tests/package/br2-external/boost/package/boost-runtime-test/boost-runtime-test.mk
+++ b/support/testing/tests/package/br2-external/boost/package/boost-runtime-test/boost-runtime-test.mk
@@ -11,20 +11,28 @@ BOOST_RUNTIME_TEST_DEPENDENCIES = boost
 BOOST_RUNTIME_TEST_ALL_LIBS = \
 	atomic chrono container context contract coroutine date_time \
 	exception fiber filesystem graph iostreams json locale log math \
-	nowide program_options random regex serialization stacktrace \
+	nowide program_options python random regex serialization stacktrace \
 	system test thread timer type_erasure url wave
 
-BOOST_RUNTIME_TEST_LIBS = \
-	$(foreach lib,$(BOOST_RUNTIME_TEST_ALL_LIBS), \
-		$(if $(BR2_PACKAGE_BOOST_$(call UPPERCASE,$(lib))),$(lib)))
+BOOST_RUNTIME_TEST_LIB = $(call qstrip,$(BR2_PACKAGE_BOOST_RUNTIME_TEST_LIB))
+
+define BOOST_RUNTIME_TEST_VALIDATE_LIB
+	$(if $(filter 1,$(words $(BOOST_RUNTIME_TEST_LIB))),,\
+		$(error boost-runtime-test: select exactly one Boost library))
+	$(if $(filter $(BOOST_RUNTIME_TEST_ALL_LIBS),$(BOOST_RUNTIME_TEST_LIB)),,\
+		$(error boost-runtime-test: unsupported library '$(BOOST_RUNTIME_TEST_LIB)'))
+	$(if $(filter y,$(BR2_PACKAGE_BOOST_$(call UPPERCASE,$(BOOST_RUNTIME_TEST_LIB)))),,\
+		$(error boost-runtime-test: Boost library '$(BOOST_RUNTIME_TEST_LIB)' is not enabled))
+endef
+BOOST_RUNTIME_TEST_PRE_CONFIGURE_HOOKS += BOOST_RUNTIME_TEST_VALIDATE_LIB
 
 # Link flags come from the cmake config files installed by boost, the
 # upstream tests are built from the boost source tree
 BOOST_RUNTIME_TEST_CONF_OPTS = \
 	-DBOOST_SOURCE_DIR=$(BOOST_DIR) \
-	-DBOOST_RUNTIME_TEST_LIBS="$(subst $(space),;,$(strip $(BOOST_RUNTIME_TEST_LIBS)))"
+	-DBOOST_RUNTIME_TEST_LIB=$(BOOST_RUNTIME_TEST_LIB)
 
-ifeq ($(BR2_PACKAGE_BOOST_PYTHON),y)
+ifeq ($(BOOST_RUNTIME_TEST_LIB),python)
 BOOST_RUNTIME_TEST_DEPENDENCIES += python3
 BOOST_RUNTIME_TEST_CONF_OPTS += \
 	-DBOOST_RUNTIME_TEST_PYTHON_INCLUDE_DIR=$(STAGING_DIR)/usr/include/python$(PYTHON3_VERSION_MAJOR) \
diff --git a/support/testing/tests/package/test_boost.py b/support/testing/tests/package/test_boost.py
index 3954aa5dec..2547e28ce4 100644
--- a/support/testing/tests/package/test_boost.py
+++ b/support/testing/tests/package/test_boost.py
@@ -20,7 +20,8 @@ BOOST_CONFIG = \
 
 
 def boost_config(lib, extra=""):
-    return BOOST_CONFIG + f"BR2_PACKAGE_BOOST_{lib.upper()}=y\n" + extra
+    return BOOST_CONFIG + f"BR2_PACKAGE_BOOST_{lib.upper()}=y\n" + \
+        f'BR2_PACKAGE_BOOST_RUNTIME_TEST_LIB="{lib}"\n' + extra
 
 
 # boost-mpi and boost-graph_parallel are not tested yet.
@@ -54,6 +55,9 @@ class TestBoostBase(infra.basetest.BRTest):
                            kernel="builtin",
                            options=["-initrd", cpio_file])
         self.emulator.login()
+        programs = [] if self.lib == "python" else [self.program()]
+        self.assertEqual(self.run_ok("find /usr/bin -maxdepth 1 -name 'boost-*-test'"),
+                         programs)
         self.check()
 
 
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
