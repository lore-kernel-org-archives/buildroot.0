Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28FC7606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 11:17:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=qksm42Ub;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=bAyM8UFJ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 04B5B60B1A;
	Wed, 23 Dec 2026 11:17:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5K4Y4TUTrEBV; Wed, 23 Dec 2026 11:17:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C46C460B36
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798024666;
	b=LcPEXMVeZNBOPhAdE0j/VHSIv4QrfhTsWYppdyPg7oH2estxPKF3s6yfAD5JIepjCrhK
	 kCdf8nuib8fNu6e//qE9Ie2hdKsKhoIZo4j1/yh1w9r0PhEIoX0g2HxpfglxTDCMb4Rpv
	 aTxE6SbG5nqll/zNj+YvBQDFZyWLl+KxpXkr/cTW5Gm8tg5nzRqdJ1vcXWtAdTzAuVX5K
	 UkV4iJKjjb6s41yGb8pPcwxUJHwVDJ5xh1d87wc5kTeac6xGXBthgptpNiV7znULqqgdN
	 kSYrlGqeFpArIqdhPnGjzJHdvo7PLeHoVxtF1ycdxrT+QC5i5UHRmAP2VHuuRQwBb3w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798024666;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=IMXaNAN3HZ4bhjVFlKJDzRA7G4PA830zsjVo/j+Cm2s=;
	b=Q/+8573GpUsBFCloVUt/X+B3C9QzHpCtWmeQJw33WMz5rC4Z0oaHPktRQpaY8yRFjQgj
	 ncIHK8Mx8FsegaU5rlmC7YTBzW++Ponk3D+ioZYbMw4VDrhssZRAwLsOOn4AB5LOYgStz
	 t7A0yj5+vvU5q2x3r9C1Df4euX6rEfqyLjdK1HeN+6KqkLoraxj81Sart0HTqtV4xVgBs
	 vAF9OM2A+HOn/Gj/lnEsfY6YOQ5i02kEyL83+fHTlbWw9xML+q4hrpeMLKfTvD4XJn6Dn
	 HdJq/GNdcu9RibOdyuyIlIB2P4+eE0Tb2uuEWNq1X/zRgZ8J2GtQHlZ5sWxDW4cw9PQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=bAyM8UFJ;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798024666;
	bh=IMXaNAN3HZ4bhjVFlKJDzRA7G4PA830zsjVo/j+Cm2s=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qksm42UbMcwxmkuyPy4jm/d28FN+UVOvLVGDpe73d1ZRA/ScNkgyVcI8zvYGthhc8
	 sFezHWUpQ1NU612sf9hk2ng5OKdkju9SFR6Gfn7Xfk1u3/dppBJ3sP7/XFNBHEkjyn
	 1C6I71oDdL5WhDhPBCVQpZA/ToRnk2TVosu0KseF7nU332LTbUYTvXM3XK62UG7neZ
	 6ZA7yVrRVF7IZ8vUFur/bJjjEqITf+bT3+LFPRGPwFIgH+ZU4Y07MJw1xXOfR7J1CD
	 DsHlbWGHzst7nWioZGcrl1fipCRzkBaTUUenaDUak5rRQvcFEY4/HtpLEJw8CzbCLP
	 dc0uvd9BBFEsg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C46C460B36;
	Wed, 23 Dec 2026 11:17:46 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 4926775
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:17:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2D8B560B43
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:17:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bocu2qpNLzn1 for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 11:17:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 438B160B1C
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.131;
 helo=smtpcmd12131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=bAyM8UFJ
Received: from smtpcmd12131.aruba.it (smtpcmd12131.aruba.it [62.149.156.131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 438B160B1C
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:17:41 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gKLfxTeVDV5J9gKLjxEgVY; Wed, 23 Dec 2026 12:17:39 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798024659; bh=nW8BHkKnK5CsEYUu7eX2OsC1nb+5pjkx4YpamD0x7/A=;
 h=From:To:Subject:Date:MIME-Version;
 b=bAyM8UFJklRHrU7s6mG26ZfmJWDagl6MZ95SzwTk/alK3TheJHthuAX5OIyJeJGYh
 2XU7tzi3NHwFKC4/YkyYOqd011ruFXxk0WjWm0xEzdEjTtoD0Be+qGctKDyu0Xjr84
 PCDVA+B+LpYlBGX7QlsupwnyJgJk/MkPMvznK2vbKcShbtV8JxGUzZ+x7IQNHoxres
 6E0+/dN4UEz8zpGdZ5Y9wgA32IUUFlrBRuJmgnxzDyydHs2z93SWvrpJvzsgbH/BvO
 O+GdzLjfBuHln5kfDZZgFwo1sYIkaIX3AiVL99JbcR7BEcIyiNgv5/ijfLOYaM16Cj
 WCAMMKM4XZS2A==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 12:17:29 +0100
Message-ID: <7cbab60842ea52db40b9f58c461e5410b483bd13.1798024579.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <e2512ae62fc83debfd579c0e4e2e7ffff18be23f.1798024579.git.giulio.benetti@benettiengineering.com>
References: <e2512ae62fc83debfd579c0e4e2e7ffff18be23f.1798024579.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfB9new02c1TJYx48iYxJb1QsI/60oDq6VWkVuyWJubut9e/RAWavWCo+BVtRqh0LQHMRX+A5mMVcKbJty1/gMLCqqp1El6ELJI1LYdYaOsPt2fPGMjbj
 kSTUAcPjOEILsmheHh+6zFi3eQNpdfqOOqVr+uDHVN2QgNpgUYcP/vWWPsHBBIAj62Y1L7a1pIhVBWH/iiOffwf5yTurXEasgKN8oad2R246dogc5s8qtN+I
Subject: [Buildroot] [PATCH 9/9] package/eigen: fix static build with
 Fortran enabled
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Eigen builds shared BLAS and LAPACK libraries even for static-only
toolchains because its CMake logic overwrites an explicit OFF value.
Backport the relevant part of the upstream fix and disable these shared
libraries for BR2_STATIC_LIBS.

Fixes:
https://autobuild.buildroot.org/results/ee7b93858f76f8573f664932c0c05db9fee7e93f

Fixes: 83142f3f7953 ("package/eigen: bump to version 5.0.1")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...-respect-EIGEN_BUILD_SHARED_LIBS-OFF.patch | 32 +++++++++++++++++++
 package/eigen/eigen.mk                        |  1 +
 2 files changed, 33 insertions(+)
 create mode 100644 package/eigen/0001-CMake-respect-EIGEN_BUILD_SHARED_LIBS-OFF.patch

diff --git a/package/eigen/0001-CMake-respect-EIGEN_BUILD_SHARED_LIBS-OFF.patch b/package/eigen/0001-CMake-respect-EIGEN_BUILD_SHARED_LIBS-OFF.patch
new file mode 100644
index 0000000000..9bae73b9cb
--- /dev/null
+++ b/package/eigen/0001-CMake-respect-EIGEN_BUILD_SHARED_LIBS-OFF.patch
@@ -0,0 +1,32 @@
+From 330def37bebf3e725e2debf008d1cef7bc5454d7 Mon Sep 17 00:00:00 2001
+From: Rasmus Munk Larsen <4643818-rmlarsen1@users.noreply.gitlab.com>
+Date: Sat, 14 Nov 2026 17:42:45 -0800
+Subject: [PATCH] CMake: respect EIGEN_BUILD_SHARED_LIBS=OFF
+
+Only use the platform default if the user did not explicitly specify
+whether shared libraries should be built.
+
+Upstream: https://gitlab.com/libeigen/eigen/-/commit/330def37bebf3e725e2debf008d1cef7bc5454d7
+[Giulio: keep only the shared library option fix]
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -93,9 +93,13 @@ option(EIGEN_LEAVE_TEST_IN_ALL_TARGET "Leaves tests in the all target, needed by
+ option(EIGEN_BUILD_BLAS "Toggles the building of the Eigen Blas library" ${PROJECT_IS_TOP_LEVEL})
+ option(EIGEN_BUILD_LAPACK "Toggles the building of the included Eigen LAPACK library" ${PROJECT_IS_TOP_LEVEL})
+ if (EIGEN_BUILD_BLAS OR EIGEN_BUILD_LAPACK)
+-  # Determine if we should build shared libraries for BLAS/LAPACK on this platform.
+-  if (NOT EIGEN_BUILD_SHARED_LIBS)
+-    get_cmake_property(EIGEN_BUILD_SHARED_LIBS TARGET_SUPPORTS_SHARED_LIBS)
++  # Build shared libraries for BLAS/LAPACK where the platform supports them, unless the user
++  # chose otherwise.  The static libraries are always built.
++  get_cmake_property(eigen_platform_supports_shared TARGET_SUPPORTS_SHARED_LIBS)
++  if (NOT DEFINED EIGEN_BUILD_SHARED_LIBS)
++    set(EIGEN_BUILD_SHARED_LIBS ${eigen_platform_supports_shared})
++  elseif (NOT eigen_platform_supports_shared)
++    set(EIGEN_BUILD_SHARED_LIBS OFF)
+   endif()
+ endif()
+ 
diff --git a/package/eigen/eigen.mk b/package/eigen/eigen.mk
index df83db70fa..29de795c67 100644
--- a/package/eigen/eigen.mk
+++ b/package/eigen/eigen.mk
@@ -20,6 +20,7 @@ EIGEN_CONF_OPTS = -DPKGCONFIG_INSTALL_DIR=/usr/lib/pkgconfig
 ifeq ($(BR2_TOOLCHAIN_HAS_FORTRAN),y)
 EIGEN_CONF_OPTS += \
 	-DCMAKE_Fortran_COMPILER=$(TARGET_FC) \
+	-DEIGEN_BUILD_SHARED_LIBS=$(if $(BR2_STATIC_LIBS),OFF,ON) \
 	-DEIGEN_BUILD_BLAS=ON \
 	-DEIGEN_BUILD_LAPACK=ON
 else
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
