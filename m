Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30341606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 01:18:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=lE8k2KiU;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=q0sbj/K4
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E0128607E7;
	Tue,  1 Dec 2026 01:18:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id O_vEzu7xRFEQ; Tue,  1 Dec 2026 01:18:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5C09F607EA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796087918;
	b=ouQgt+lFpHe/twMQcoOx34c2N/qmkEKKA95OLBYEjQGlbV9Htb81Ep3xBQ7f8DusRfbM
	 dDtaPHrD8uHBPKGadxHXVaQV0KLwBqOKwotBRxTFdcz3xvK/t6hrn3oZTM5DcS8LwKt3z
	 IKbH9ZaVMPVSCxrVPCaxxRkp3XhG69iSv7mFOvH1ATrQML+GE5n3y5+8wP1J8LgdWMaNJ
	 FjlMpMnUvd1NjqWzAaHMgUdQwCSfAgxyp35uc2O0Al8F3ux0TSxcyQAaivW2eTP4AW4nz
	 sBgqrNvj9fv9AqS2A2FRwoV7mMTCJMJvcp24TkGgaxK+w+pjbpqupzihkew1EveZ4ww==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796087918;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=mJk7GNZRMiPQI48kh5jx0ALbpS06oZDuK7D1VvaFTes=;
	b=YWftS+QEexUZeynPdcK88g5x2PMD66fRycgQINIGOzUd0fDixeaG6umKq409ZjSClp2e
	 jsG2v5ZR604S4bzOiA4DD9fDM5cVO5PMcJvTXX3QZRZRWheWWy9HaaoIxJRt67bvDDjUq
	 6hz6j3tW89rgs8WJljLJiSt72KotNzv2T/b2JSPmHzSEGy3MgnyZqMOk/OJxn3Op20LTU
	 YlOcGPPe34u79bVmq3bT13p887ROinJ5FNSO9OFZCuO1aCTFOBgBhY199IlAQXnMtEz44
	 0N2LiuzBt4PxelJ/0RuSnFE4c8pp7qrDx8y0m4H9R9qYR0TVuy4/4Bj44lGh1/jdJNQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796087918;
	bh=mJk7GNZRMiPQI48kh5jx0ALbpS06oZDuK7D1VvaFTes=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=lE8k2KiUOnxze1Xi9ec1l0XdpHgqAtNa7/owfB8UyWI/7Lhi2ulFcTqs8YQcCyc74
	 k/0V6QkpVB5FGj6O/8Im9vdUkff3CdNpicy7q9+w11e+Ml33Ik9vP4+xAkTdPU3J5+
	 /FwB5CXxtGaL8z+M0nU8JkXhTko/eGhBxu0pJMXrH+HRGeiPU/dxeHN+M9biMSQfXI
	 XZ2UNYH661CsIAf28pb7syr75G5HVEtUpfScpCatLBF65aso8KBQpcjT28JfkE3vXj
	 PpKzk30knkanmviBntkDppPRfE7Ge0EHKGdRqflCB8+a1K/w358mbKPWR1KY0qEZuQ
	 Ud0PpMyyxJPfw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5C09F607EA;
	Tue,  1 Dec 2026 01:18:38 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id F3B43D1
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 01:18:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id CDC0040752
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 01:18:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5FTiRkxUPXFL for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 01:18:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B68F84074E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=213.97.179.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=213.97.179.56;
 helo=fanzine2.igalia.com; envelope-from=aperez@igalia.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256
 header.s=20170329 header.b=q0sbj/K4
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B68F84074E
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 01:18:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
 Cc:To:From:From:Reply-To; bh=u/NjJxpgr2Cq7uV6ipVIlUbEMCjtuQHFE98B1RIwHrc=;
 t=1796087914; x=2111447914; b=q0sbj/K4AMupAqG7/ICEqVZ6Pz2AA6xoqgRXOdLyUo7CE3+
 /jZXfJMMTUu8FQ2yTv3V46BYpQVJzfRRPfi1O3OdgX6RjytHSLCQ1qez8yahxyGebIsoKL2AUiBDu
 h+WijCstPXJD2op4gKuXqL75C1JvjhLaZd2wF/OHEnF7rOOIQbW/aEVlXSjMgSd9Gysg+tZcFbW1g
 aUVoI4lFreKnxeWMhpBVyFjI1IHn8xgslKsqmBuqX5PBkYpqLDV6Zvix6kCp2VqMwEMXvUQ1oYB07
 gv4uvanA5Fe5jRUwtIJv9KR6SRPRu8TBqrnDoup97ZoxP3YJiAJj8EJ+Gs2dQEHQ==;
Received: from 68.171.94.90.dynamic.jazztel.es ([90.94.171.68] helo=kodama)
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
 id 1xYCVp-00000000QH4-3MTX; Tue, 01 Dec 2026 02:18:29 +0100
Received: from localhost (kodama [local])
 by kodama (OpenSMTPD) with ESMTPA id 9babcc7e;
 Tue, 1 Dec 2026 01:18:29 +0000 (UTC)
From: Adrian Perez de Castro <aperez@igalia.com>
To: buildroot@buildroot.org
Cc: Adrian Perez de Castro <aperez@igalia.com>
Date: Tue,  1 Dec 2026 02:18:27 +0100
Message-ID: <20261201011828.1666449-1-aperez@igalia.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/woff2: security bump to version 1.0.3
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
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Release 1.0.3 includes a few security fixes and includes the contents
of two of the patches, which can get dropped. Release notes:

  https://github.com/google/woff2/releases/tag/v1.0.3

Signed-off-by: Adrian Perez de Castro <aperez@igalia.com>
---
 .../0002-Fix-the-build-with-CMake-4.patch     | 37 -----------------
 ...utput.h-add-missing-stdint.h-include.patch | 41 -------------------
 package/woff2/woff2.hash                      |  2 +-
 package/woff2/woff2.mk                        |  2 +-
 4 files changed, 2 insertions(+), 80 deletions(-)
 delete mode 100644 package/woff2/0002-Fix-the-build-with-CMake-4.patch
 delete mode 100644 package/woff2/0002-include-woff2-output.h-add-missing-stdint.h-include.patch

diff --git a/package/woff2/0002-Fix-the-build-with-CMake-4.patch b/package/woff2/0002-Fix-the-build-with-CMake-4.patch
deleted file mode 100644
index c516c67ef4..0000000000
--- a/package/woff2/0002-Fix-the-build-with-CMake-4.patch
+++ /dev/null
@@ -1,37 +0,0 @@
-From ee31ca0647decc493e992eaa3dc5be9d9e1bc871 Mon Sep 17 00:00:00 2001
-From: Adrian Perez de Castro <aperez@igalia.com>
-Date: Sat, 25 Oct 2025 22:19:21 +0300
-Subject: [PATCH] Fix the build with CMake 4
-
-Require CMake 3.5, which is the latest version that CMake 4 is
-backwards-compatible with. The CMake build system does not need
-any change otherwise.
-
-Fixes #183
-
-Upstream: https://github.com/google/woff2/pull/187
-Signed-off-by: Adrian Perez de Castro <aperez@igalia.com>
----
- CMakeLists.txt | 6 +-----
- 1 file changed, 1 insertion(+), 5 deletions(-)
-
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index ecfbb83..6525747 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -3,11 +3,7 @@
- # Distributed under MIT license.
- # See file LICENSE for detail or copy at https://opensource.org/licenses/MIT
- 
--# Ubuntu 12.04 LTS has CMake 2.8.7, and is an important target since
--# several CI services, such as Travis and Drone, use it.  Solaris 11
--# has 2.8.6, and it's not difficult to support if you already have to
--# support 2.8.7.
--cmake_minimum_required(VERSION 2.8.6)
-+cmake_minimum_required(VERSION 3.5.0)
- 
- project(woff2)
- 
--- 
-2.51.1
-
diff --git a/package/woff2/0002-include-woff2-output.h-add-missing-stdint.h-include.patch b/package/woff2/0002-include-woff2-output.h-add-missing-stdint.h-include.patch
deleted file mode 100644
index a79b414a4c..0000000000
--- a/package/woff2/0002-include-woff2-output.h-add-missing-stdint.h-include.patch
+++ /dev/null
@@ -1,41 +0,0 @@
-From 08ece7871775c0d7bf4fdff64b961cdc256adf6c Mon Sep 17 00:00:00 2001
-From: Sergei Trofimovich <slyich@gmail.com>
-Date: Fri, 2 Aug 2024 22:12:03 +0100
-Subject: [PATCH] include/woff2/output.h: add missing <stdint.h> include
-
-Without the change `woff2` build fails on upcoming `gcc-15` as:
-
-    In file included from src/woff2_out.cc:9:
-    include/woff2/output.h:73:25: error: expected ')' before '*' token
-       73 |   WOFF2MemoryOut(uint8_t* buf, size_t buf_size);
-          |                 ~       ^
-          |                         )
-    include/woff2/output.h:79:3: error: 'uint8_t' does not name a type
-       79 |   uint8_t* buf_;
-          |   ^~~~~~~
-    include/woff2/output.h:16:1: note: 'uint8_t' is defined in header '<cstdint>';
-      this is probably fixable by adding '#include <cstdint>'
-       15 | #include <string>
-      +++ |+#include <cstdint>
-       16 |
-
-Upstream: https://github.com/google/woff2/pull/176
-
-Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
----
- include/woff2/output.h | 2 ++
- 1 file changed, 2 insertions(+)
-
-diff --git a/include/woff2/output.h b/include/woff2/output.h
-index dc78ccf..b12d538 100644
---- a/include/woff2/output.h
-+++ b/include/woff2/output.h
-@@ -9,6 +9,8 @@
- #ifndef WOFF2_WOFF2_OUT_H_
- #define WOFF2_WOFF2_OUT_H_
- 
-+#include <stdint.h>
-+
- #include <algorithm>
- #include <cstring>
- #include <memory>
diff --git a/package/woff2/woff2.hash b/package/woff2/woff2.hash
index 0812dabcf1..6ddd0b56d7 100644
--- a/package/woff2/woff2.hash
+++ b/package/woff2/woff2.hash
@@ -1,5 +1,5 @@
 # Locally generated:
-sha512  c788bba1530aec463e755e901f9342f4b599e3a07f54645fef1dc388ab5d5c30625535e5dd38e9e792e04a640574baa50eeefb6b7338ab403755f4a4e0c3044d  woff2-1.0.2.tar.gz
+sha512  c61447f633e521535b97a19826537ed23927c7709d74143c6fb39eb86c93635010883935f047da128389cb0b90e8e41780bacb695fc821cc67576b92c003e00f  woff2-1.0.3.tar.gz
 
 # Hash for license files:
 sha512  8ee924da3fb5d16135adcf6a8fbe9e2e8f3d2d80468617e72ca4fa059a60f8455c9a5f68a8dc381b1297c8bf39c887a912d0f69246d2604ada74d3da9e8e490b  LICENSE
diff --git a/package/woff2/woff2.mk b/package/woff2/woff2.mk
index 937e8cf736..e90df1ab4b 100644
--- a/package/woff2/woff2.mk
+++ b/package/woff2/woff2.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-WOFF2_VERSION = 1.0.2
+WOFF2_VERSION = 1.0.3
 WOFF2_SITE = $(call github,google,woff2,v$(WOFF2_VERSION))
 WOFF2_LICENSE = MIT
 WOFF2_LICENSE_FILES = LICENSE
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
