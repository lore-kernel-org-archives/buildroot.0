Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E268C606A32F
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 14:54:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=hRVbYmU/
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id BDFD560679;
	Sat, 19 Dec 2026 14:54:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 20hXw18FVDab; Sat, 19 Dec 2026 14:54:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org F1BA460662
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797692058;
	b=rBVNlzAwDals9EZBZdWZn6+ACF97HNZ7Hab67x4eKuPCl2zJBrRrQo4dGEXncSuixK3i
	 nnziwHN9eB6BWDjkXut/VQR5FvbSmEVdX4l4gs7HwhwYyHH0IjsAyTlfT/ZeOje/ZaCNC
	 TNUPuHg82pnat8D53mfCT7AHI9/Xdn/1jBaTTBhaB8U0Gqp+/WGJCEGkbX5IohgSrit0O
	 5Ra6KRJpouf+pzcCMdfEyrgD9XJcgYwT3m7Auu7s1M3vrjF0WlgOF+Ac+KdnYOLzCNcPq
	 Mqv0MQV0yCxT7t/RINdpCZ9Ztg/uToq+OQHyLP8raKLlOBc+EnjaEAaKBjWU84jJpPg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797692058;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Last-TLS-Session-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Type:Content-Transfer-Encoding:
	 Errors-To:Sender;
	bh=q6J6DWXGnYXle+qtFq3WHUTXYW2L8S1pvOfr4KtjCeY=;
	b=ersINRPMHOEEd+psq3yIv8G26XxE154qIl2opL/JLHXKG7fpaP21+PcHa/1p9rXB1PNI
	 ZBRbW0pgw1TmSXGNwclx1+aT9kUAtJZKSap+9cbfIlmNQD98j/ZWj9D6FO36bTaHhsXQ9
	 SGWlfLY/uGWK++w9mbGUrAWVNXftE7ciWquVmbNgXXHxMdX5bUf7pCWWcaU3d0guwP1jz
	 dgwJ4gznL8E/LDNn/PUznmoi71FzB5RqrW1VbRaTdDVWZYG5rBYgKI1dTRf8FK+Y8bH+6
	 RMUM8tZOCDy+Rn4z7kmI58BU4EzQGUgKy01SMGjLrgDL4ivRvd4K2Y1dGVT0aN/F+Pg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797692058;
	bh=q6J6DWXGnYXle+qtFq3WHUTXYW2L8S1pvOfr4KtjCeY=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 From;
	b=hRVbYmU/lxJKhpjK5Gahe3MAQJ33mYApyTXHaHyWTwsPmwH1uHG5BimnSY/oqy15d
	 U7wchP/owUT+Q1mlD4TEDYI1RsKfWWQQ7xIk8iMQM5t2kVF2DX9W8Evqgfh+Tizb7U
	 dBbL8PVQzSu1wOTQq1wanZQpuwV9UX20wk9+Cm774AoZdkFEZr7G1it+OMx4DXc3CW
	 dF9dSU+G/vUBV758xskb7NcFcujD8GNxG9rndqF3rdvJ5r8jEr8QV9Ven+bqoOUwjy
	 liuesVMFbTNmgJeNux5MgYr2qFIUEy7TBwxS97ooc0/1G4bl1nmW7zxO4Ka3vNv5fE
	 kD196/eP6wW2g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id F1BA460662;
	Sat, 19 Dec 2026 14:54:17 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id AF48FD3
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 14:54:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9559B40BE9
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 14:54:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JzDP8nt-n-ZA for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 14:54:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 3C7C640BC2
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=195.201.24.99;
 helo=mail.heine.tech; envelope-from=buildroot@heine.tech; receiver=<UNKNOWN> 
Received: from mail.heine.tech (mail.heine.tech [195.201.24.99])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3C7C640BC2
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 14:54:13 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 80C611814BD; Sat, 19 Dec 2026 15:54:11 +0100 (CET)
To: buildroot@buildroot.org
Date: Sat, 19 Dec 2026 15:49:48 +0100
Message-ID: <20261219144947.36760-11-buildroot@heine.tech>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219144947.36760-2-buildroot@heine.tech>
References: <20261219144947.36760-2-buildroot@heine.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
Subject: [Buildroot] [PATCH v2 5/5] package/websocketpp: fix build with
 Boost >= 1.88.0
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

The Boost 1.93.0 bump breaks WebSocket++ users of Boost.Asio because the
library relies on removed Asio interfaces. Backport upstream support for
the newer interfaces while retaining the WebSocket++ io_service API.

WebSocket++ is header-only, so no breakage is detected in the
autobuilds.
The error appears when an application uses the Boost.Asio backend.
(buildroot doesn't ship standalone asio, so the boost case should be the
default for most users).

Signed-off-by: Michael Nosthoff <buildroot@heine.tech>
Assisted-by: Github Copilot

---
vcpkg already removed this package due to it not being maintained and
the broken compatibility.
Since I'm currently still a user of it I propose to fix it for now but
in the longruni, I guess, we should remove it when the next breakage
occurs (there are already PRs in the project for further deprecations
in asio).

V2: no change

---
 .../0003-support-boost-1.88-asio.patch        | 583 ++++++++++++++++++
 1 file changed, 583 insertions(+)
 create mode 100644 package/websocketpp/0003-support-boost-1.88-asio.patch

diff --git a/package/websocketpp/0003-support-boost-1.88-asio.patch b/package/websocketpp/0003-support-boost-1.88-asio.patch
new file mode 100644
index 0000000000..dd38f503cb
--- /dev/null
+++ b/package/websocketpp/0003-support-boost-1.88-asio.patch
@@ -0,0 +1,583 @@
+From 2b04f9ef207ab1811a35b6422b16e2fd349026ba Mon Sep 17 00:00:00 2001
+From: "Peter J. Stieber" <pstieber@cubs2026.stieber.lan>
+Date: Wed, 9 Dec 2026 07:47:36 -0700
+Subject: [PATCH] feat: Support Boost 1.88 Asio APIs
+
+- Preserve the public io_service interface using io_context
+- Adapt work guards, posting, timers, resolvers, and listen backlog
+- Update examples and add compatibility tests
+- Require Boost 1.88+ CMake packages for examples and tests
+- Remove explicit Boost.System linking and document build setup
+
+Validated all examples and 31 test executables with Boost 1.88.0.
+
+Upstream: https://github.com/zaphoyd/websocketpp/pull/1199
+Signed-off-by: Michael Nosthoff <buildroot@heine.tech>
+---
+ CMakeLists.txt                                | 13 ++---
+ changelog.md                                  |  4 ++
+ .../echo_server_both/echo_server_both.cpp     |  2 +-
+ readme.md                                     | 19 +++++++
+ test/endpoint/endpoint.cpp                    | 32 +++++++++--
+ test/transport/asio/base.cpp                  | 25 +++++++++
+ test/transport/asio/timers.cpp                |  4 +-
+ test/transport/integration.cpp                | 12 +++--
+ websocketpp/common/asio.hpp                   | 31 +++++++++++
+ websocketpp/transport/asio/connection.hpp     | 16 +++---
+ websocketpp/transport/asio/endpoint.hpp       | 53 ++++++++++++++++---
+ 11 files changed, 179 insertions(+), 32 deletions(-)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 92990c7dc..726dcf075 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -112,7 +112,7 @@ if (BUILD_TESTS OR BUILD_EXAMPLES)
+ 
+     # Visual studio
+     if (MSVC)
+-        set (WEBSOCKETPP_BOOST_LIBS system thread)
++        set (WEBSOCKETPP_BOOST_LIBS thread)
+         set (CMAKE_CXX_FLAGS_RELEASE "${CMAKE_CXX_FLAGS_RELEASE} /GL /Gy /GF /Ox /Ob2 /Ot /Oi /MP /arch:SSE2 /fp:fast")
+         set (CMAKE_SHARED_LINKER_FLAGS_RELEASE "${CMAKE_SHARED_LINKER_FLAGS_RELEASE} /LTCG /INCREMENTAL:NO /OPT:REF /OPT:ICF")
+         add_definitions (/W3 /wd4996 /wd4995 /wd4355)
+@@ -129,7 +129,7 @@ if (BUILD_TESTS OR BUILD_EXAMPLES)
+             set (WEBSOCKETPP_PLATFORM_LIBS pthread)
+         endif()
+         set (WEBSOCKETPP_PLATFORM_TLS_LIBS ssl crypto)
+-        set (WEBSOCKETPP_BOOST_LIBS system thread)
++        set (WEBSOCKETPP_BOOST_LIBS thread)
+         set (CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -std=c++0x")
+         if (NOT APPLE)
+             add_definitions (-DNDEBUG -Wall -Wcast-align) # todo: should we use CMAKE_C_FLAGS for these?
+@@ -139,7 +139,7 @@ if (BUILD_TESTS OR BUILD_EXAMPLES)
+         execute_process (COMMAND ${CMAKE_CXX_COMPILER} "-dumpversion" OUTPUT_VARIABLE GCC_VERSION)
+         if ("${GCC_VERSION}" STRGREATER "4.4.0")
+             message("* C++11 support partially enabled due to GCC version ${GCC_VERSION}")
+-            set (WEBSOCKETPP_BOOST_LIBS system thread)
++            set (WEBSOCKETPP_BOOST_LIBS thread)
+         endif ()
+     endif ()
+ 
+@@ -151,7 +151,7 @@ if (BUILD_TESTS OR BUILD_EXAMPLES)
+             set (WEBSOCKETPP_PLATFORM_LIBS pthread)
+         endif()
+         set (WEBSOCKETPP_PLATFORM_TLS_LIBS ssl crypto)
+-        set (WEBSOCKETPP_BOOST_LIBS system thread)
++        set (WEBSOCKETPP_BOOST_LIBS thread)
+         set (CMAKE_CXX_FLAGS ${CMAKE_CXX_FLAGS} "-std=c++0x -stdlib=libc++") # todo: is libc++ really needed here?
+         if (NOT APPLE)
+             add_definitions (-DNDEBUG -Wall -Wno-padded) # todo: should we use CMAKE_C_FLAGS for these?
+@@ -213,9 +213,7 @@ if (BUILD_TESTS OR BUILD_EXAMPLES)
+     set (Boost_FIND_QUIETLY TRUE)
+     set (Boost_DEBUG FALSE)
+     set (Boost_USE_MULTITHREADED TRUE)
+-    set (Boost_ADDITIONAL_VERSIONS "1.39.0" "1.40.0" "1.41.0" "1.42.0" "1.43.0" "1.44.0" "1.46.1") # todo: someone who knows better spesify these!
+-
+-    find_package (Boost 1.39.0 COMPONENTS "${WEBSOCKETPP_BOOST_LIBS}")
++    find_package (Boost 1.88.0 CONFIG REQUIRED COMPONENTS ${WEBSOCKETPP_BOOST_LIBS})
+ 
+     if (Boost_FOUND)
+         # Boost is a project wide global dependency.
+@@ -279,4 +277,3 @@ install (FILES
+   "${PROJECT_BINARY_DIR}${CMAKE_FILES_DIRECTORY}/websocketpp-config.cmake"
+   "${PROJECT_BINARY_DIR}${CMAKE_FILES_DIRECTORY}/websocketpp-configVersion.cmake"
+   DESTINATION "${INSTALL_CMAKE_DIR}" COMPONENT dev)
+-
+diff --git a/changelog.md b/changelog.md
+index 3488a1981..832091987 100644
+--- a/changelog.md
++++ b/changelog.md
+@@ -1,4 +1,8 @@
+ HEAD
++- Compatibility: Support Boost 1.88.0's Asio APIs while retaining the public
++  WebSocket++ io_service interface.
++- CMake: Require Boost 1.88.0 or newer for examples and tests, use Boost's CMake
++  package configuration, and stop linking the header-only Boost.System library.
+ 
+ 0.8.2 - 2020-04-19
+ - Examples: Update print_client_tls example to remove use of deprecated
+diff --git a/examples/echo_server_both/echo_server_both.cpp b/examples/echo_server_both/echo_server_both.cpp
+index 2c2c4eaf9..5962f2d87 100644
+--- a/examples/echo_server_both/echo_server_both.cpp
++++ b/examples/echo_server_both/echo_server_both.cpp
+@@ -60,7 +60,7 @@ context_ptr on_tls_init(websocketpp::connection_hdl hdl) {
+ int main() {
+     // set up an external io_service to run both endpoints on. This is not
+     // strictly necessary, but simplifies thread management a bit.
+-    boost::asio::io_service ios;
++    websocketpp::lib::asio::io_service ios;
+ 
+     // set up plain endpoint
+     server_plain endpoint_plain;
+diff --git a/readme.md b/readme.md
+index 6cc608516..49ac0616e 100644
+--- a/readme.md
++++ b/readme.md
+@@ -19,6 +19,25 @@ Major Features
+ * Portable/cross platform (Posix/Windows, 32/64bit, Intel/ARM/PPC)
+ * Thread-safe
+ 
++Building with Boost 1.88.0
++=========================
++
++The CMake examples and tests require Boost 1.88.0 or newer, with the `thread`,
++`random` (examples), and `unit_test_framework` (tests) components built. Boost.Asio
++requires C++11 or newer. Boost.System is header-only and does not need linking.
++
++```sh
++cmake -S . -B build -DBOOST_ROOT=/path/to/boost_1_88_0 \
++    -DBUILD_EXAMPLES=ON -DBUILD_TESTS=ON
++cmake --build build
++ctest --test-dir build --output-on-failure
++```
++
++For a staged Boost source build, set `Boost_DIR` to
++`/path/to/boost_1_88_0/stage/lib/cmake/Boost-1.88.0` if CMake cannot find it.
++WebSocket++'s `get_io_service()` and `init_asio()` APIs remain available; with
++modern Boost they use `boost::asio::io_context`.
++
+ Get Involved
+ ============
+ 
+diff --git a/test/endpoint/endpoint.cpp b/test/endpoint/endpoint.cpp
+index b4c429ebc..7451b4ae4 100644
+--- a/test/endpoint/endpoint.cpp
++++ b/test/endpoint/endpoint.cpp
+@@ -53,7 +53,7 @@ BOOST_AUTO_TEST_CASE( initialize_server_asio ) {
+ 
+ BOOST_AUTO_TEST_CASE( initialize_server_asio_external ) {
+     websocketpp::server<websocketpp::config::asio> s;
+-    boost::asio::io_service ios;
++    websocketpp::lib::asio::io_service ios;
+     s.init_asio(&ios);
+ }
+ 
+@@ -141,8 +141,8 @@ BOOST_AUTO_TEST_CASE( listen_after_listen_failure ) {
+     server1.init_asio();
+     server2.init_asio();
+ 
+-    boost::asio::ip::tcp::endpoint ep1(boost::asio::ip::address::from_string("127.0.0.1"), 12345);
+-    boost::asio::ip::tcp::endpoint ep2(boost::asio::ip::address::from_string("127.0.0.1"), 23456);
++    boost::asio::ip::tcp::endpoint ep1(boost::asio::ip::address_v4::loopback(), 12345);
++    boost::asio::ip::tcp::endpoint ep2(boost::asio::ip::address_v4::loopback(), 23456);
+ 
+     server1.listen(ep1, ec);
+     BOOST_CHECK(!ec);
+@@ -156,3 +156,29 @@ BOOST_AUTO_TEST_CASE( listen_after_listen_failure ) {
+     server2.listen(ep2, ec);
+     BOOST_CHECK(!ec);
+ }
++
++BOOST_AUTO_TEST_CASE( asio_work_and_restart ) {
++    websocketpp::server<websocketpp::config::asio> s;
++    s.init_asio();
++    s.start_perpetual();
++    s.poll();
++    BOOST_CHECK( !s.stopped() );
++    s.stop_perpetual();
++    s.run();
++    BOOST_CHECK( s.stopped() );
++    s.reset();
++    BOOST_CHECK( !s.stopped() );
++    s.run();
++    BOOST_CHECK( s.stopped() );
++}
++
++BOOST_AUTO_TEST_CASE( listen_host_service ) {
++    websocketpp::server<websocketpp::config::asio> s;
++    s.init_asio();
++    websocketpp::lib::error_code ec;
++    s.listen("127.0.0.1", "0", ec);
++    BOOST_REQUIRE( !ec );
++    BOOST_CHECK( s.is_listening() );
++    s.stop_listening(ec);
++    BOOST_CHECK( !ec );
++}
+diff --git a/test/transport/asio/base.cpp b/test/transport/asio/base.cpp
+index e9f96ae32..a13b8699a 100644
+--- a/test/transport/asio/base.cpp
++++ b/test/transport/asio/base.cpp
+@@ -31,6 +31,8 @@
+ #include <iostream>
+ 
+ #include <websocketpp/transport/asio/base.hpp>
++#include <websocketpp/common/asio.hpp>
++#include <websocketpp/common/functional.hpp>
+ 
+ BOOST_AUTO_TEST_CASE( blank_error ) {
+     websocketpp::lib::error_code ec;
+@@ -47,3 +49,26 @@ BOOST_AUTO_TEST_CASE( asio_error ) {
+     BOOST_CHECK( ec == general );
+     BOOST_CHECK( ec.value() == 1 );
+ }
++
++void mark_called(bool * called) {
++    *called = true;
++}
++
++BOOST_AUTO_TEST_CASE( asio_post ) {
++    websocketpp::lib::asio::io_service service;
++    bool called = false;
++    websocketpp::lib::asio::post(service,
++        websocketpp::lib::bind(&mark_called, &called));
++    BOOST_CHECK( !called );
++    service.run();
++    BOOST_CHECK( called );
++}
++
++BOOST_AUTO_TEST_CASE( steady_timer_expiry ) {
++    namespace asio = websocketpp::lib::asio;
++    asio::io_service service;
++    asio::steady_timer future(service, asio::milliseconds(60000));
++    asio::steady_timer past(service, asio::milliseconds(-1));
++    BOOST_CHECK( !asio::timer_expired(future) );
++    BOOST_CHECK( asio::timer_expired(past) );
++}
+diff --git a/test/transport/asio/timers.cpp b/test/transport/asio/timers.cpp
+index aa03d6189..46d696db7 100644
+--- a/test/transport/asio/timers.cpp
++++ b/test/transport/asio/timers.cpp
+@@ -54,7 +54,7 @@ void run_dummy_server(int port) {
+     using boost::asio::ip::tcp;
+ 
+     try {
+-        boost::asio::io_service io_service;
++        websocketpp::lib::asio::io_service io_service;
+         tcp::acceptor acceptor(io_service, tcp::endpoint(tcp::v6(), port));
+         tcp::socket socket(io_service);
+ 
+@@ -79,7 +79,7 @@ void run_dummy_server(int port) {
+ 
+ // Wait for the specified time period then fail the test
+ void run_test_timer(long value) {
+-    boost::asio::io_service ios;
++    websocketpp::lib::asio::io_service ios;
+     boost::asio::deadline_timer t(ios,boost::posix_time::milliseconds(value));
+     boost::system::error_code ec;
+     t.wait(ec);
+diff --git a/test/transport/integration.cpp b/test/transport/integration.cpp
+index c083cfd01..617e6e330 100644
+--- a/test/transport/integration.cpp
++++ b/test/transport/integration.cpp
+@@ -221,7 +221,7 @@ void run_dummy_server(int port) {
+     using boost::asio::ip::tcp;
+ 
+     try {
+-        boost::asio::io_service io_service;
++        websocketpp::lib::asio::io_service io_service;
+         tcp::acceptor acceptor(io_service, tcp::endpoint(tcp::v6(), port));
+         tcp::socket socket(io_service);
+ 
+@@ -248,10 +248,14 @@ void run_dummy_client(std::string port) {
+     using boost::asio::ip::tcp;
+ 
+     try {
+-        boost::asio::io_service io_service;
++        websocketpp::lib::asio::io_service io_service;
+         tcp::resolver resolver(io_service);
++        #ifdef WEBSOCKETPP_ASIO_MODERN
++        tcp::resolver::results_type iterator = resolver.resolve("localhost", port);
++        #else
+         tcp::resolver::query query("localhost", port);
+         tcp::resolver::iterator iterator = resolver.resolve(query);
++        #endif
+         tcp::socket socket(io_service);
+ 
+         boost::asio::connect(socket, iterator);
+@@ -361,7 +365,7 @@ class test_deadline_timer
+     : m_timer(m_io_service, boost::posix_time::seconds(seconds))
+     {
+         m_timer.async_wait(bind(&test_deadline_timer::expired, this, ::_1));
+-        std::size_t (boost::asio::io_service::*run)() = &boost::asio::io_service::run;
++        std::size_t (websocketpp::lib::asio::io_service::*run)() = &websocketpp::lib::asio::io_service::run;
+         m_timer_thread = websocketpp::lib::thread(websocketpp::lib::bind(run, &m_io_service));
+     }
+     ~test_deadline_timer()
+@@ -379,7 +383,7 @@ class test_deadline_timer
+         BOOST_FAIL("Test timed out");
+     }
+ 
+-    boost::asio::io_service m_io_service;
++    websocketpp::lib::asio::io_service m_io_service;
+     boost::asio::deadline_timer m_timer;
+     websocketpp::lib::thread m_timer_thread;
+ };
+diff --git a/websocketpp/common/asio.hpp b/websocketpp/common/asio.hpp
+index 3c8fa13e9..f301edc3d 100644
+--- a/websocketpp/common/asio.hpp
++++ b/websocketpp/common/asio.hpp
+@@ -64,6 +64,9 @@
+     
+     #include <boost/asio.hpp>
+     #include <boost/system/error_code.hpp>
++    #if BOOST_VERSION >= 108700
++        #define WEBSOCKETPP_ASIO_MODERN
++    #endif
+ #endif
+ 
+ namespace websocketpp {
+@@ -93,6 +96,10 @@ namespace lib {
+ #else
+     namespace asio {
+         using namespace boost::asio;
++        #ifdef WEBSOCKETPP_ASIO_MODERN
++            // Preserve WebSocket++'s public io_service naming with modern Asio.
++            typedef boost::asio::io_context io_service;
++        #endif
+         
+         // See note above about boost <1.49 compatibility
+         #if (BOOST_VERSION/100000) == 1 && ((BOOST_VERSION/100)%1000) > 48
+@@ -134,6 +141,30 @@ namespace lib {
+     } // namespace asio
+ #endif
+ 
++namespace asio {
++    #ifdef WEBSOCKETPP_ASIO_MODERN
++        static const int default_listen_backlog = socket_base::max_listen_connections;
++    #else
++        static const int default_listen_backlog = socket_base::max_connections;
++    #endif
++
++    inline bool timer_expired(steady_timer const & timer) {
++        #ifdef WEBSOCKETPP_ASIO_MODERN
++            return timer.expiry() < steady_timer::clock_type::now();
++        #else
++            return is_neg(timer.expires_from_now());
++        #endif
++    }
++
++    template <typename Handler>
++    void post(io_service & service, Handler handler) {
++        #ifdef WEBSOCKETPP_ASIO_MODERN
++            boost::asio::post(service, handler);
++        #else
++            service.post(handler);
++        #endif
++    }
++}
+ 
+ } // namespace lib
+ } // namespace websocketpp
+diff --git a/websocketpp/transport/asio/connection.hpp b/websocketpp/transport/asio/connection.hpp
+index 57dda74a2..ebc8fa5b5 100644
+--- a/websocketpp/transport/asio/connection.hpp
++++ b/websocketpp/transport/asio/connection.hpp
+@@ -573,7 +573,7 @@ class connection : public config::socket_type::socket_con_type {
+         lib::error_code const & ec)
+     {
+         if (ec == transport::error::operation_aborted ||
+-            (post_timer && lib::asio::is_neg(post_timer->expires_from_now())))
++            (post_timer && lib::asio::timer_expired(*post_timer)))
+         {
+             m_alog->write(log::alevel::devel,"post_init cancelled");
+             return;
+@@ -679,7 +679,7 @@ class connection : public config::socket_type::socket_con_type {
+         // Whatever aborted it will be issuing the callback so we are safe to
+         // return
+         if (ec == lib::asio::error::operation_aborted ||
+-            lib::asio::is_neg(m_proxy_data->timer->expires_from_now()))
++            lib::asio::timer_expired(*m_proxy_data->timer))
+         {
+             m_elog->write(log::elevel::devel,"write operation aborted");
+             return;
+@@ -751,7 +751,7 @@ class connection : public config::socket_type::socket_con_type {
+         // Whatever aborted it will be issuing the callback so we are safe to
+         // return
+         if (ec == lib::asio::error::operation_aborted ||
+-            lib::asio::is_neg(m_proxy_data->timer->expires_from_now()))
++            lib::asio::timer_expired(*m_proxy_data->timer))
+         {
+             m_elog->write(log::elevel::devel,"read operation aborted");
+             return;
+@@ -1012,18 +1012,18 @@ class connection : public config::socket_type::socket_con_type {
+      */
+     lib::error_code interrupt(interrupt_handler handler) {
+         if (config::enable_multithreading) {
+-            m_io_service->post(m_strand->wrap(handler));
++            lib::asio::post(*m_io_service, m_strand->wrap(handler));
+         } else {
+-            m_io_service->post(handler);
++            lib::asio::post(*m_io_service, handler);
+         }
+         return lib::error_code();
+     }
+ 
+     lib::error_code dispatch(dispatch_handler handler) {
+         if (config::enable_multithreading) {
+-            m_io_service->post(m_strand->wrap(handler));
++            lib::asio::post(*m_io_service, m_strand->wrap(handler));
+         } else {
+-            m_io_service->post(handler);
++            lib::asio::post(*m_io_service, handler);
+         }
+         return lib::error_code();
+     }
+@@ -1095,7 +1095,7 @@ class connection : public config::socket_type::socket_con_type {
+         callback, lib::asio::error_code const & ec)
+     {
+         if (ec == lib::asio::error::operation_aborted ||
+-            lib::asio::is_neg(shutdown_timer->expires_from_now()))
++            lib::asio::timer_expired(*shutdown_timer))
+         {
+             m_alog->write(log::alevel::devel,"async_shutdown cancelled");
+             return;
+diff --git a/websocketpp/transport/asio/endpoint.hpp b/websocketpp/transport/asio/endpoint.hpp
+index 94509adb3..9fb0fa4cb 100644
+--- a/websocketpp/transport/asio/endpoint.hpp
++++ b/websocketpp/transport/asio/endpoint.hpp
+@@ -86,7 +86,12 @@ class endpoint : public config::socket_type {
+     /// Type of timer handle
+     typedef lib::shared_ptr<lib::asio::steady_timer> timer_ptr;
+     /// Type of a shared pointer to an io_service work object
+-    typedef lib::shared_ptr<lib::asio::io_service::work> work_ptr;
++    #ifdef WEBSOCKETPP_ASIO_MODERN
++    typedef lib::asio::executor_work_guard<lib::asio::io_service::executor_type> work_type;
++    #else
++    typedef lib::asio::io_service::work work_type;
++    #endif
++    typedef lib::shared_ptr<work_type> work_ptr;
+ 
+     /// Type of socket pre-bind handler
+     typedef lib::function<lib::error_code(acceptor_ptr)> tcp_pre_bind_handler;
+@@ -95,7 +100,7 @@ class endpoint : public config::socket_type {
+     explicit endpoint()
+       : m_io_service(NULL)
+       , m_external_io_service(false)
+-      , m_listen_backlog(lib::asio::socket_base::max_connections)
++      , m_listen_backlog(lib::asio::default_listen_backlog)
+       , m_reuse_addr(false)
+       , m_state(UNINITIALIZED)
+     {
+@@ -135,7 +140,7 @@ class endpoint : public config::socket_type {
+       , m_io_service(src.m_io_service)
+       , m_external_io_service(src.m_external_io_service)
+       , m_acceptor(src.m_acceptor)
+-      , m_listen_backlog(lib::asio::socket_base::max_connections)
++      , m_listen_backlog(lib::asio::default_listen_backlog)
+       , m_reuse_addr(src.m_reuse_addr)
+       , m_elog(src.m_elog)
+       , m_alog(src.m_alog)
+@@ -558,16 +563,25 @@ class endpoint : public config::socket_type {
+     {
+         using lib::asio::ip::tcp;
+         tcp::resolver r(*m_io_service);
++        #ifdef WEBSOCKETPP_ASIO_MODERN
++        tcp::resolver::results_type endpoints = r.resolve(host, service);
++        if (endpoints.empty()) {
++        #else
+         tcp::resolver::query query(host, service);
+         tcp::resolver::iterator endpoint_iterator = r.resolve(query);
+         tcp::resolver::iterator end;
+         if (endpoint_iterator == end) {
++        #endif
+             m_elog->write(log::elevel::library,
+                 "asio::listen could not resolve the supplied host or service");
+             ec = make_error_code(error::invalid_host_service);
+             return;
+         }
++        #ifdef WEBSOCKETPP_ASIO_MODERN
++        listen(endpoints.begin()->endpoint(),ec);
++        #else
+         listen(*endpoint_iterator,ec);
++        #endif
+     }
+ 
+     /// Set up endpoint for listening on a host and service
+@@ -666,7 +680,11 @@ class endpoint : public config::socket_type {
+ 
+     /// wraps the reset method of the internal io_service object
+     void reset() {
++        #ifdef WEBSOCKETPP_ASIO_MODERN
++        m_io_service->restart();
++        #else
+         m_io_service->reset();
++        #endif
+     }
+ 
+     /// wraps the stopped method of the internal io_service object
+@@ -687,7 +705,11 @@ class endpoint : public config::socket_type {
+      * @since 0.3.0
+      */
+     void start_perpetual() {
+-        m_work.reset(new lib::asio::io_service::work(*m_io_service));
++        #ifdef WEBSOCKETPP_ASIO_MODERN
++        m_work.reset(new work_type(m_io_service->get_executor()));
++        #else
++        m_work.reset(new work_type(*m_io_service));
++        #endif
+     }
+ 
+     /// Clears the endpoint's perpetual flag, allowing it to exit when empty
+@@ -883,7 +905,9 @@ class endpoint : public config::socket_type {
+             port = pu->get_port_str();
+         }
+ 
++        #ifndef WEBSOCKETPP_ASIO_MODERN
+         tcp::resolver::query query(host,port);
++        #endif
+ 
+         if (m_alog->static_test(log::alevel::devel)) {
+             m_alog->write(log::alevel::devel,
+@@ -905,7 +929,11 @@ class endpoint : public config::socket_type {
+ 
+         if (config::enable_multithreading) {
+             m_resolver->async_resolve(
++                #ifdef WEBSOCKETPP_ASIO_MODERN
++                host, port,
++                #else
+                 query,
++                #endif
+                 tcon->get_strand()->wrap(lib::bind(
+                     &type::handle_resolve,
+                     this,
+@@ -918,7 +946,11 @@ class endpoint : public config::socket_type {
+             );
+         } else {
+             m_resolver->async_resolve(
++                #ifdef WEBSOCKETPP_ASIO_MODERN
++                host, port,
++                #else
+                 query,
++                #endif
+                 lib::bind(
+                     &type::handle_resolve,
+                     this,
+@@ -966,10 +998,14 @@ class endpoint : public config::socket_type {
+ 
+     void handle_resolve(transport_con_ptr tcon, timer_ptr dns_timer,
+         connect_handler callback, lib::asio::error_code const & ec,
++        #ifdef WEBSOCKETPP_ASIO_MODERN
++        lib::asio::ip::tcp::resolver::results_type iterator)
++        #else
+         lib::asio::ip::tcp::resolver::iterator iterator)
++        #endif
+     {
+         if (ec == lib::asio::error::operation_aborted ||
+-            lib::asio::is_neg(dns_timer->expires_from_now()))
++            lib::asio::timer_expired(*dns_timer))
+         {
+             m_alog->write(log::alevel::devel,"async_resolve cancelled");
+             return;
+@@ -987,8 +1023,13 @@ class endpoint : public config::socket_type {
+             std::stringstream s;
+             s << "Async DNS resolve successful. Results: ";
+ 
++            #ifdef WEBSOCKETPP_ASIO_MODERN
++            lib::asio::ip::tcp::resolver::results_type::const_iterator it;
++            for (it = iterator.begin(); it != iterator.end(); ++it) {
++            #else
+             lib::asio::ip::tcp::resolver::iterator it, end;
+             for (it = iterator; it != end; ++it) {
++            #endif
+                 s << (*it).endpoint() << " ";
+             }
+ 
+@@ -1077,7 +1118,7 @@ class endpoint : public config::socket_type {
+         connect_handler callback, lib::asio::error_code const & ec)
+     {
+         if (ec == lib::asio::error::operation_aborted ||
+-            lib::asio::is_neg(con_timer->expires_from_now()))
++            lib::asio::timer_expired(*con_timer))
+         {
+             m_alog->write(log::alevel::devel,"async_connect cancelled");
+             return;
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
