Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 429EC606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 10:45:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=V/yRFm+6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=MMalAHk5
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 12BA880EF9;
	Sun, 13 Dec 2026 10:45:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tTW033OAsZEP; Sun, 13 Dec 2026 10:45:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1DF2580F27
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797158755;
	b=X/GlHgK0r0rkb0OiGnm+yez9f0g43uIYzEV36PqLN6ZVGsF1oPf1EQOwDSUtGJGnntSf
	 vMlj3YaETtn1RDY4bWay9Mib0SiM9y0+rMB+VL/CZX7TZg/0qWVvBUBcfSkQR4WilOHDY
	 LcAAVSuGsSfuK5hUtz8fG1tPpLE/f9HAusYJz5QMBDjse+ptPcMKflgpC2cgUrC3hbNVL
	 gWVdhcHaeR+V60zhdsX6ERdJv4/yUvfim+uBnAvvvjhioyr3rGjbXDn7/7Yvbr8ZkATsP
	 ewcQkTTnOrzGsrOygAnAMnSEeve98n7X0APLPKcL9N25EXnZuEM+w9rRv3rksX8L7Og==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797158755;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Cc:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=av4HJn+a/LTBQQD/a85q0GEo/qMqV1Wjlt/QIknpeQs=;
	b=YKKFLLrQThGZzg+ig3ooYlIbJ2yQW0CDaWr3LNaZXynCe3G4FJVsD4dp+OdjN7a03ax1
	 O9RlvVNarFLQE/c0ZiavG5Vi6nAdkiSvGT4t2i6CCyDNb4FZR+zEaRdyZ1r9qK/1JUJvr
	 Iume4QKdPHWFebwwipJi1uU6AcQW61WCEZiDscfGGJgIagW6e2CzHbmZIZvmJmup4+0/S
	 hTJWk+kpikJ6Z8AfgP3qzvA9khysoLaeEvZEt9CF2+Vy8qFt0QXMXEvRoz9aqMdeh1/PA
	 acV2Td0FyW/vlu0p6Mvw4sUzHLzOEwbIpWLOOoV9fFISvZKi4NkG8PDEhT6MsHLzMkw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797158755;
	bh=av4HJn+a/LTBQQD/a85q0GEo/qMqV1Wjlt/QIknpeQs=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=V/yRFm+6xPAYfKOQlxZSQgINvfiL12R3WVpvOMahITCyNytAR8iHtJuj+MKkYgJ+H
	 hwVMQFzjdAHbOJdSX1JYcBtvvAnFLKu+RHXRAlss/dN5VjRPOjQ3Y+MnInhEykVSXy
	 OpYXxGOktsHwVsQmyvyJT0V30T+3BgoKRUUfz6guyJzFKsszesVWEu2cuJ5jKPMgk8
	 krATPPaXwtakrgtciVV+GFXa+dPaqzUtu/WA4bB2r7KGlfFika3cxBSmo70OvQbyZf
	 ECX1HfgzkdSFUM8oAuexduIkis2b4QKSAwtzDRSm1V5ZeImygPofDQF/uvO9NEDIOO
	 0Gz8tFeXQgY4w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1DF2580F27;
	Sun, 13 Dec 2026 10:45:55 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id D45C9F3
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 10:45:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C5CD240733
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 10:45:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bCrGG5DjJsxQ for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 10:45:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4C15640707
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kuhls.net header.i=@kuhls.net
 header.a=rsa-sha256 header.s=kas202611250045 header.b=MMalAHk5
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4C15640707
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 10:45:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1797158749;
 bh=vmFh9fJ+OwBoHEYaOZ6jixd+Ql+rlGSuwI0Oyk3HV9M=;
 h=From:To:Cc:Subject:Date:From;
 b=MMalAHk5yYWOz78Udyf7A7C3in7gyPFiTkMSJ07WpOD1QeCV+iEtxeXM2jTay78gZ
 k/7HeenMqXtt26UwNC2jXrJNpuT899Ibv0gQnHhr5bCziBYsM0gbQR3OQzkuCGhOQe
 51T0WyYRwkJ1OLpusQen8Pa/FKTd7uYvcbzlUxhrJPqlItfdbjlb4Yf/XA6JfrB5Bj
 6A2RszzNdLckdA9NyR6Je7noYsV92WO7locbK7k5sYstF8gFEOxkvX+P0Ava5cYTtq
 QrgUjXXU8WE85i7H+vJNM7/BzfFpwnZI543qfqnfTSZMI8gMo+qSHRm1NdPdm/tUto
 0bW9cXeNr88KQ==
X-KAS-Sym: v3:f51bdf72230551df:BHJaPRi1Hk8IicgBgwiCG6D6DtwjGFyaOZcdMz9u+NBJU
 B8F7Wg4a8bIwaVp0JZvbmj5FoCeh9Mn5JMoKjXv6ByGr8oAY5JpcVuk7w24AmmJux4fXoLYm5Du
 /x/itmGwv5pwH+/liFlaZ0WLpfN2bc3Wg5lve6aR+Cl2NqshV0aWuOiFzM6EH35UC5JxmxgWXO1
 VLUB/tIXjewJnCY8t4zmrUsLCqyiK9Galwu1A623L94ScTnhGcUt53R1Tzn9xtngaw0TFe27AeU
 NrGFSNqh0d+aeRGtLKvmEAzsj75yNkotWpOz1RmEclaiLYJUHvAAjq+zV8c5OuLhab4xIQJg==:
 ZofPpeIpB6fprCZdnHF5HSxYOp0XD8J5o4IKzqjGcJDwFyfp59FyPUqhFaM6FnAa/hyD7K7Sz09
 R//E1XxUp1LNcW2xU8EYAMNe8XS4uBNSMa4DTxTXxjpBJPs8uT3qFTJhyi3WAD0cAXcJUCvJFyW
 IYCl056VI3NW95O837MKIQe0XK1u6G+w1bo1vcGgXhTc1n7502gdpcz4zw9AnMybnRuhYliLrFX
 Nw9IChy2eeHnjuCU72TJ/fZZn0BPCAB2fyiq6g2iML/PcjVuS34lB/ZxMYFMCYwr1KiSXnc9OMY
 hUopCLlXIuAyo/BiIZoqtxZp68i8/OmexhoV6OqXRbGMcSV/S2PKWRB3Og7ItuQg+kuDQLAKOJq
 891hjy7vsaVelGpAP9t5LuTomN+CqrsfBWgNapTSutMn0Tf3X1l9rigl/Xyd99Upi/iXWzTXB+P
 DYqBaM1JeQ5JrqOEQlxhw2RMpjVnv6QSK6ombwE+X83h5Hi060eUJPohDN/vlvDs1zUc7y0Yqx5
 gb230kEzpxRfUV6Vy7p7TC+dEwzovHfTSXa+3VvGQ9lef6VWJMNuMrOaAOg+cdVq/SYe5ksZzor
 I9E=
Received: from fli4l.lan.fli4l (p5b3a086d.dip0.t-ipconnect.de [91.58.8.109])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id D94BFA4C3854;
 Sun, 13 Dec 2026 11:45:49 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:54000)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xch5R-000000007S1-1NGP;
 Sun, 13 Dec 2026 11:45:49 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Sun, 13 Dec 2026 11:45:46 +0100
Message-ID: <20261213104547.71141-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: --
Subject: [Buildroot] [PATCH 1/1] package/ne10: remove package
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

This unmaintained package is removed based on Fiona's analysis:

"Considering the last upstream commit was 2018, last upstream release
 2015, and it's a library no other packages depend on, I'm inclined to
 say: Just remove it instead of worrying about patches!"
https://lists.buildroot.org/pipermail/buildroot/2026-December/818517.html

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
---
 .checkpackageignore                           |  2 -
 Config.in.legacy                              |  6 ++
 DEVELOPERS                                    |  1 -
 package/Config.in                             |  1 -
 ...on-t-hard-code-thumb-code-generation.patch | 30 ----------
 package/ne10/0002-fix-build-without-C.patch   | 55 -------------------
 package/ne10/0003-Update-CMakeLists.txt.patch | 29 ----------
 package/ne10/Config.in                        | 17 ------
 package/ne10/ne10.hash                        |  3 -
 package/ne10/ne10.mk                          | 51 -----------------
 10 files changed, 6 insertions(+), 189 deletions(-)
 delete mode 100644 package/ne10/0001-CMakeLists-don-t-hard-code-thumb-code-generation.patch
 delete mode 100644 package/ne10/0002-fix-build-without-C.patch
 delete mode 100644 package/ne10/0003-Update-CMakeLists.txt.patch
 delete mode 100644 package/ne10/Config.in
 delete mode 100644 package/ne10/ne10.hash
 delete mode 100644 package/ne10/ne10.mk

diff --git a/.checkpackageignore b/.checkpackageignore
index 9b89fee574..8882d00156 100644
--- a/.checkpackageignore
+++ b/.checkpackageignore
@@ -602,8 +602,6 @@ package/musl/0001-avoid-kernel-if_ether.h.patch lib_patch.Upstream
 package/musl/0002-package-musl-Make-scheduler-functions-Linux-compatib.patch lib_patch.Upstream
 package/nano/0001-lib-getrandom.c-fix-build-with-uclibc-1.0.35.patch lib_patch.Upstream
 package/nanocom/0001-fix-build-with-gcc-10.patch lib_patch.Upstream
-package/ne10/0001-CMakeLists-don-t-hard-code-thumb-code-generation.patch lib_patch.Upstream
-package/ne10/0002-fix-build-without-C.patch lib_patch.Upstream
 package/neard/S53neard Shellcheck lib_sysv.Indent lib_sysv.Variables
 package/neardal/0001-lib-neardal.h-fix-build-with-gcc-10.patch lib_patch.Upstream
 package/netatalk/S50netatalk lib_sysv.EmptyLastLine lib_sysv.Indent lib_sysv.Variables
diff --git a/Config.in.legacy b/Config.in.legacy
index 0dc1de953b..fc8a49bee8 100644
--- a/Config.in.legacy
+++ b/Config.in.legacy
@@ -146,6 +146,12 @@ endif
 
 comment "Legacy options removed in 2027.02"
 
+config BR2_PACKAGE_NE10
+	bool "ne10 has been removed"
+	select BR2_LEGACY
+	help
+	  ne10 is unmaintained and has been removed
+
 config BR2_KERNEL_HEADERS_5_15
 	bool "kernel headers version 5.15.x are no longer supported"
 	select BR2_LEGACY
diff --git a/DEVELOPERS b/DEVELOPERS
index 9f7ebb8496..ee7f2ed04a 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -3360,7 +3360,6 @@ F:	package/mpdecimal/
 F:	package/msmtp/
 F:	package/musl/
 F:	package/musl-fts/
-F:	package/ne10/
 F:	package/nodejs/
 F:	package/pkg-python.mk
 F:	package/pkg-autotools.mk
diff --git a/package/Config.in b/package/Config.in
index 31f7688123..2b3afb2d8f 100644
--- a/package/Config.in
+++ b/package/Config.in
@@ -1903,7 +1903,6 @@ menu "Hardware handling"
 	source "package/libxkbcommon/Config.in"
 	source "package/mraa/Config.in"
 	source "package/mtdev/Config.in"
-	source "package/ne10/Config.in"
 	source "package/neardal/Config.in"
 	source "package/opencsd/Config.in"
 	source "package/opensc/Config.in"
diff --git a/package/ne10/0001-CMakeLists-don-t-hard-code-thumb-code-generation.patch b/package/ne10/0001-CMakeLists-don-t-hard-code-thumb-code-generation.patch
deleted file mode 100644
index 0aa6fd2ba1..0000000000
--- a/package/ne10/0001-CMakeLists-don-t-hard-code-thumb-code-generation.patch
+++ /dev/null
@@ -1,30 +0,0 @@
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
-From: Cody Guldner <cody.guldner@rockwellcollins.com>
-Date: Tue, 14 Apr 2020 09:12:01 -0500
-Subject: [PATCH] CMakeLists: don't hard code thumb code generation
-
-Migrating to version 1.2.1
-
-Signed-off-by: Baruch Siach <baruch@tkos.co.il>
-Signed-off-by: Clayton Shotwell <clayton.shotwell@rockwellcollins.com>
-Signed-off-by: Cody Guldner <cody.guldner@rockwellcollins.com>
----
- CMakeLists.txt | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index fc2a5e3..25da215 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -135,7 +135,7 @@ if(ANDROID_PLATFORM)
-     ${CMAKE_C_FLAGS}")
- elseif(GNULINUX_PLATFORM)
-     if(${NE10_TARGET_ARCH} STREQUAL "armv7")
--      set(CMAKE_C_FLAGS "${CMAKE_C_FLAGS} -mthumb-interwork -mthumb -march=armv7-a -mfpu=vfp3 -funsafe-math-optimizations")
-+      set(CMAKE_C_FLAGS "${CMAKE_C_FLAGS} -mthumb-interwork -march=armv7-a -mfpu=vfp3 -funsafe-math-optimizations")
-       set(CMAKE_ASM_FLAGS "${CMAKE_C_FLAGS} -mthumb-interwork -mthumb -march=armv7-a -mfpu=neon")
-       # Turn on asm optimization for Linux on ARM v7.
-       set(NE10_ASM_OPTIMIZATION on)
--- 
-2.23.0
-
diff --git a/package/ne10/0002-fix-build-without-C.patch b/package/ne10/0002-fix-build-without-C.patch
deleted file mode 100644
index 9dafffd5b0..0000000000
--- a/package/ne10/0002-fix-build-without-C.patch
+++ /dev/null
@@ -1,55 +0,0 @@
-From f19b109f2a879af7b0753d94a2a312e4039adbed Mon Sep 17 00:00:00 2001
-From: Fabrice Fontaine <fontaine.fabrice@gmail.com>
-Date: Sun, 8 May 2022 23:52:36 +0200
-Subject: [PATCH] fix build without C++
-
-Fix the following build failure without C++ raised since version 1.2.0
-and
-https://github.com/projectNe10/Ne10/commit/20b1896fd6532336e6a46608778bd6e0396dc4dc:
-
-CMake Error at /nvmedata/autobuild/instance-11/output-1/host/share/cmake-3.18/Modules/CMakeTestCXXCompiler.cmake:59 (message):
-  The C++ compiler
-
-    "/usr/bin/clang++"
-
-  is not able to compile a simple test program.
-
-Fixes:
- - http://autobuild.buildroot.org/results/a86d09d569babe6b88cb8e5fbb47483772f42aed
-
-Signed-off-by: Fabrice Fontaine <fontaine.fabrice@gmail.com>
-[Upstream status: https://github.com/projectNe10/Ne10/pull/280]
----
- CMakeLists.txt         | 2 +-
- modules/CMakeLists.txt | 2 ++
- 2 files changed, 3 insertions(+), 1 deletion(-)
-
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 40e1b72..10081f8 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -26,7 +26,7 @@
- #
- cmake_minimum_required(VERSION 2.6)
- 
--project(NE10 C CXX ASM)
-+project(NE10 C ASM)
- 
- option(NE10_BUILD_SHARED "Build NE10 shared libraries" OFF)
- option(NE10_BUILD_STATIC "Build NE10 static libraries" ON)
-diff --git a/modules/CMakeLists.txt b/modules/CMakeLists.txt
-index 4f158e9..951527a 100644
---- a/modules/CMakeLists.txt
-+++ b/modules/CMakeLists.txt
-@@ -173,6 +173,8 @@ endif(IOS_PLATFORM)
- endif()
- 
- if(NE10_ENABLE_DSP)
-+    enable_language(CXX)
-+
-     #enable NE10_init_dsp
-     add_definitions(-DNE10_ENABLE_DSP)
- 
--- 
-2.35.1
-
diff --git a/package/ne10/0003-Update-CMakeLists.txt.patch b/package/ne10/0003-Update-CMakeLists.txt.patch
deleted file mode 100644
index 455f09e460..0000000000
--- a/package/ne10/0003-Update-CMakeLists.txt.patch
+++ /dev/null
@@ -1,29 +0,0 @@
-From 519ceb06707bc71206e3d4a78a5cf5830122eb93 Mon Sep 17 00:00:00 2001
-From: Peter Toft <48215001+peter-toft-greve@users.noreply.github.com>
-Date: Mon, 25 Nov 2024 11:41:19 +0100
-Subject: [PATCH] Update CMakeLists.txt
-
-Upstream: https://github.com/projectNe10/Ne10/pull/296
-
-[Bernd: partially backported to 1.2.1]
-Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
----
- CMakeLists.txt | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index e5c140d..285627a 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -24,7 +24,7 @@
- #  (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE OF THIS
- #  SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
- #
--cmake_minimum_required(VERSION 2.6)
-+cmake_minimum_required(VERSION 3.20)
- 
- project(NE10 C ASM)
- 
--- 
-2.47.3
-
diff --git a/package/ne10/Config.in b/package/ne10/Config.in
deleted file mode 100644
index a84ac18c92..0000000000
--- a/package/ne10/Config.in
+++ /dev/null
@@ -1,17 +0,0 @@
-config BR2_PACKAGE_NE10_ARCH_SUPPORTS
-	bool
-	default y if BR2_aarch64
-	default y if BR2_arm && (BR2_ARM_FPU_NEON || BR2_ARM_FPU_NEON_VFPV4)
-
-config BR2_PACKAGE_NE10
-	bool "ne10"
-	depends on BR2_PACKAGE_NE10_ARCH_SUPPORTS
-	help
-	  The Ne10 project has been set up to provide a set of common,
-	  useful functions which have been heavily optimized for the
-	  ARM and AArch64 Architecture and provide consistent well
-	  tested behavior that can be easily incorporated into
-	  applications. C interfaces to the functions are provided for
-	  both assembler and NEON implementations.
-
-	  http://projectne10.github.io/Ne10/
diff --git a/package/ne10/ne10.hash b/package/ne10/ne10.hash
deleted file mode 100644
index cdb6e013a1..0000000000
--- a/package/ne10/ne10.hash
+++ /dev/null
@@ -1,3 +0,0 @@
-# Locally calculated
-sha256  dd1a96610c0692cc80154ae123edd5d25e6e0a3f81d0c16a96425f3ef57b9929  ne10-1.2.1.tar.gz
-sha256  eb48041c8e0ad556cf72f2a6eff89c893aa5702bba4e163ca7798cce07e6c55e  doc/LICENSE
diff --git a/package/ne10/ne10.mk b/package/ne10/ne10.mk
deleted file mode 100644
index ce0f7e7b77..0000000000
--- a/package/ne10/ne10.mk
+++ /dev/null
@@ -1,51 +0,0 @@
-################################################################################
-#
-# ne10
-#
-################################################################################
-
-NE10_VERSION = 1.2.1
-NE10_SITE = $(call github,projectNe10,Ne10,v$(NE10_VERSION))
-NE10_LICENSE = BSD-3-Clause or Apache-2.0
-NE10_LICENSE_FILES = doc/LICENSE
-NE10_INSTALL_STAGING = YES
-
-NE10_CONF_OPTS = \
-	-DGNULINUX_PLATFORM=ON \
-	-DNE10_BUILD_EXAMPLES=OFF \
-	-DNE10_BUILD_UNIT_TEST=OFF \
-	-DNE10_LINUX_TARGET_ARCH=$(if $(BR2_aarch64),aarch64,armv7)
-
-ifeq ($(BR2_INSTALL_LIBSTDCPP),y)
-NE10_CONF_OPTS += -DNE10_ENABLE_DSP=ON
-else
-NE10_CONF_OPTS += -DNE10_ENABLE_DSP=OFF
-endif
-
-ifeq ($(BR2_STATIC_LIBS),)
-NE10_CONF_OPTS += \
-	-DNE10_BUILD_SHARED=ON
-endif
-
-# The package does not have any install target, so have to provide
-# INSTALL_STAGING_CMDS and INSTALL_TARGET_CMDS.
-
-ifeq ($(BR2_STATIC_LIBS),)
-define NE10_INSTALL_STAGING_SHARED_LIB
-	cp -dpf $(@D)/modules/libNE10*.so* $(STAGING_DIR)/usr/lib/
-endef
-endif
-
-define NE10_INSTALL_STAGING_CMDS
-	cp -dpf $(@D)/inc/NE10*h $(STAGING_DIR)/usr/include/
-	cp -dpf $(@D)/modules/libNE10.a $(STAGING_DIR)/usr/lib/
-	$(NE10_INSTALL_STAGING_SHARED_LIB)
-endef
-
-ifeq ($(BR2_STATIC_LIBS),)
-define NE10_INSTALL_TARGET_CMDS
-	cp -dpf $(@D)/modules/libNE10*.so* $(TARGET_DIR)/usr/lib/
-endef
-endif
-
-$(eval $(cmake-package))
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
