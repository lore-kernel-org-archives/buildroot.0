Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16654606A330
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 12:54:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=YoVrrX9F
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E55638200B;
	Thu, 10 Dec 2026 12:54:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tIxMbuVn4kcA; Thu, 10 Dec 2026 12:54:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C9CF682002
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796907276;
	b=GxJOymC0vdROY2AQt5ZVBMSgzOdaSkOJvf3dYKN7gZNgsuSKCqy6xCN5VyleqNuvli2n
	 VtjX4ZMvyejLMgxtZ5ga8Tt01cZInC8O/g4L83L13xfmhUuBobl7hYhS26FIlBMzHkO5I
	 K8GcaesrqYhrWsI2Hf0FL0wf9PxDu4kl7yA7SbU/PyF6dq8JI64moRUk6QetVpt8fDQYs
	 K4qRnAOejgUYGl0erl1SxSioSmrrdhbVVBRkR93/f7veWjaYpVHvOBEuuElGX3ut/ZfjC
	 2aGZlYcHJtdqtAUxlUXuNIVipYGRAjoREdpfoH64WhBvEbCkXReANmMZTZYSQ/IvKgg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796907276;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Date:Message-ID:X-Mailer:MIME-Version:X-Last-TLS-Session-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=RUYbrBms/jiok6/smykTit9o/n+Gzd70UyJy3X8pz14=;
	b=tM0Ye39+PRwHDhe3O2d3VO/jGc2DQARejMCqR5jgtMfKGHkYDa1ATQTCWZhL6GA0Zc7V
	 aoS1hNQ9+jH/ylbUUptzaElrZDVWsaY/BBBPLS0ycDPbvfcWil5ACc2Dys+obimB8v2IT
	 zLa3IwwD8ki4qW0aZchkT+NHqPf1PgZ08lI/IcFQFjBAQXR9QcP4ODAnTI3n3x5Aw5apN
	 pWoO+5yYJgo2p0/XQfFFUGMjXTpngYFEWOya2IYPHF9IPNqC66+ErSCH5Z2fg+Xfpobh0
	 M6ZldTP/7rQejybfOhY1XzN6nVkPmGtQP18AwhhO1BzR0ee/1qwqCcBj4swBG4bcufw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796907276;
	bh=RUYbrBms/jiok6/smykTit9o/n+Gzd70UyJy3X8pz14=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:From;
	b=YoVrrX9F1aD+x/Thc4u4Mlrp104l1Jt+EZZvijlp85lR/l/Tr4opqlMhT55yPwig+
	 kX1bdHqDRGAWEYnPYyn66ESOfN8RJT9VRBAYJDUIiSEdfN9yyU6Kfr9cKNGGpDwRu6
	 3T3RqVhRV3+h6egfacOOnfFdo6s9/4DnjSOiH/7WM+BZ3bLYtB95CP7fpbZ5Xpz/pb
	 DqCaY405ESWUyYcsDPHExm2kNSm1ML4lRfg8skiAtqTEwnytPesWHD44zWSXJ9Tbsb
	 N7W8n67fr8sjT4p6IhuakX5LmCb0EL3fLCVNNLVeEDAbNNtDKmzmqkykCDzFzwxIxN
	 qurIDsG82Gacw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C9CF682002;
	Thu, 10 Dec 2026 12:54:36 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id A9BD8325
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 12:54:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0B7D360697
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 12:54:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id INJhXxSCBQR7 for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 12:54:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5B85660684
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=195.201.24.99;
 helo=mail.heine.tech; envelope-from=buildroot@heine.tech; receiver=<UNKNOWN> 
Received: from mail.heine.tech (mail.heine.tech [195.201.24.99])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5B85660684
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 12:54:17 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id E1F541814BE; Thu, 10 Dec 2026 13:54:14 +0100 (CET)
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 13:53:02 +0100
Message-ID: <20261210125303.3277210-2-buildroot@heine.tech>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
Subject: [Buildroot] [PATCH] package/boost: fix building MPI and
 graph-parallel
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

Boost skips its MPI and parallel graph libraries when MPI support is not
configured, so enabling these options can succeed without installing the
requested libraries.

Select Open MPI and Boost.Serialization for Boost.MPI, propagate Open
MPI's requirements, and select Boost.MPI for parallel graph.
Configure MPIs target headers and library explicitly, since the
target compiler wrappers cannot run on the build host.

Extend the BOOST_CHECK_TARGET_LIBRARIES pattern to not match
graph_parallel for graph.

Fixes:
 warning: skipping optional Message Passing Interface (MPI) library.
 note: to enable MPI support, add "using mpi ;" to user-config.jam.
 note: to suppress this message, pass "--without-mpi" to bjam.
 note: otherwise, you can safely ignore this message.

Fixes: f64a740f3604 ("boost: New package added. Version 1.47")
Signed-off-by: Michael Nosthoff <buildroot@heine.tech>
---
 package/boost/Config.in | 25 +++++++++++++++++++++++++
 package/boost/boost.mk  | 18 ++++++++++++++++--
 2 files changed, 41 insertions(+), 2 deletions(-)

diff --git a/package/boost/Config.in b/package/boost/Config.in
index a76e00682d..55de357beb 100644
--- a/package/boost/Config.in
+++ b/package/boost/Config.in
@@ -157,10 +157,22 @@ config BR2_PACKAGE_BOOST_GRAPH
 
 config BR2_PACKAGE_BOOST_GRAPH_PARALLEL
 	bool "boost-graph_parallel"
+	depends on BR2_USE_MMU # boost-mpi -> openmpi
+	depends on BR2_TOOLCHAIN_HAS_ATOMIC # boost-mpi -> openmpi
+	depends on BR2_TOOLCHAIN_HAS_THREADS_NPTL # boost-mpi -> openmpi
+	depends on !BR2_STATIC_LIBS # boost-mpi -> openmpi
+	depends on !BR2_sparc # boost-mpi -> openmpi
+	select BR2_PACKAGE_BOOST_MPI
 	help
 	  The PBGL graph interface and graph components are generic, in
 	  the same sense as the the Standard Template Library (STL).
 
+comment "boost-graph_parallel needs a toolchain w/ dynamic library, NPTL"
+	depends on BR2_USE_MMU
+	depends on BR2_TOOLCHAIN_HAS_ATOMIC
+	depends on !BR2_sparc
+	depends on BR2_STATIC_LIBS || !BR2_TOOLCHAIN_HAS_THREADS_NPTL
+
 config BR2_PACKAGE_BOOST_IOSTREAMS
 	bool "boost-iostreams"
 	select BR2_PACKAGE_BZIP2
@@ -258,10 +270,23 @@ comment "boost-math needs a toolchain w/ gcc >= 5.0"
 
 config BR2_PACKAGE_BOOST_MPI
 	bool "boost-mpi"
+	depends on BR2_USE_MMU # openmpi
+	depends on BR2_TOOLCHAIN_HAS_ATOMIC # openmpi
+	depends on BR2_TOOLCHAIN_HAS_THREADS_NPTL # openmpi
+	depends on !BR2_STATIC_LIBS # openmpi
+	depends on !BR2_sparc # openmpi
+	select BR2_PACKAGE_BOOST_SERIALIZATION
+	select BR2_PACKAGE_OPENMPI
 	help
 	  Message Passing Interface library, for use in
 	  distributed-memory parallel application programming.
 
+comment "boost-mpi needs a toolchain w/ dynamic library, NPTL"
+	depends on BR2_USE_MMU
+	depends on BR2_TOOLCHAIN_HAS_ATOMIC
+	depends on !BR2_sparc
+	depends on BR2_STATIC_LIBS || !BR2_TOOLCHAIN_HAS_THREADS_NPTL
+
 config BR2_PACKAGE_BOOST_NOWIDE
 	bool "boost-nowide"
 	help
diff --git a/package/boost/boost.mk b/package/boost/boost.mk
index 1dcc4a4b3a..14f64703ad 100644
--- a/package/boost/boost.mk
+++ b/package/boost/boost.mk
@@ -27,6 +27,17 @@ ifeq ($(BR2_PACKAGE_BOOST_IOSTREAMS),y)
 BOOST_DEPENDENCIES += bzip2 zlib
 endif
 
+ifeq ($(BR2_PACKAGE_BOOST_MPI),y)
+BOOST_DEPENDENCIES += openmpi
+
+# The target MPI compiler wrappers cannot run on the build host.
+define BOOST_CONFIGURE_MPI
+	echo "using mpi : : <include>$(STAGING_DIR)/usr/include <library-path>$(STAGING_DIR)/usr/lib <find-shared-library>mpi <define>OMPI_SKIP_MPICXX=1 ;" >> $(@D)/user-config.jam
+endef
+
+BOOST_POST_CONFIGURE_HOOKS += BOOST_CONFIGURE_MPI
+endif
+
 ifeq ($(BR2_PACKAGE_BOOST_PYTHON),y)
 BOOST_FLAGS += \
 	--with-python-root=$(HOST_DIR) \
@@ -181,7 +192,10 @@ endef
 
 # These hooks will help us to detect missing select in Config.in
 # Indeed boost buildsystem can select a library even if the user has
-# disable it
+# disabled it
+# Pattern checked is libboost_<library_name>* to also match libraries that
+# install files with suffixes like "libboost_math_c99.so". 
+# Special handling is done for graph to avoid matching graph_parallel.
 define BOOST_REMOVE_TARGET_LIBRARIES
 	rm -rf $(TARGET_DIR)/usr/lib/libboost_*
 endef
@@ -190,7 +204,7 @@ BOOST_PRE_INSTALL_TARGET_HOOKS += BOOST_REMOVE_TARGET_LIBRARIES
 
 define BOOST_CHECK_TARGET_LIBRARIES
 	@$(foreach disabled,$(BOOST_WITHOUT_FLAGS),\
-		! ls $(TARGET_DIR)/usr/lib/libboost_$(disabled)* 1>/dev/null 2>&1 || \
+		! ls $(TARGET_DIR)/usr/lib/libboost_$(disabled)$(if $(filter graph,$(disabled)),.,)* 1>/dev/null 2>&1 || \
 			! echo "libboost_$(disabled) shouldn't have been installed: missing select in boost/Config.in" || \
 			exit 1;)
 endef
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
