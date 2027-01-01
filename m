Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AD8D606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 16:42:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=GF6920YT
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0FF06608D2;
	Fri,  1 Jan 2027 16:42:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id my4ZcPGxpPhs; Fri,  1 Jan 2027 16:42:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 0214B608BB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798821761;
	b=SjKTHDAaxyZGZcRO45s9XBbVdU9eEKoNWoA5SudoD0NqiX91DKBTtZxBIDjOWbBSkUJs
	 JXXJ450qxxf9kON0PlYuslSMMbMad7336o/xZOBFpdxd1fDzHbeK+MBgXyBL8SIlEMiZw
	 Z9E8ZVx+Xn/MbjO+2jBcVrFFIzekL4bkVPq6lKEnbxIfuf8/k5+XVFHXzbpiOO8NYyTh8
	 axKO/umDO6JfoqNQhHspIflWSfXyEUG6jc95qqF52gm5nz5d7OXjMih5aMvaWCHaQY5At
	 +twQbQw1plR3OdHHTMfoXcQXfae14L9ngMYTlnhDy7L2gjC8ckEr7zf6lCuyK3SRJmQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798821761;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=j3pw5fpZOZzZ7EVkh4eTitIvEtHkklYit7Iag3ZyaMk=;
	b=Gs84DxOFanHmo1VOpY05oQS/xYf0EIekKmxxWPbI+0q73sI/JcmLIfV7ZqhnYgriWfXG
	 hNYM/J/vAvjrcOiVU6KGAT1X3k++GMHdhaAyRGfrsjTkN1wEIwYaUjw/Yb9rEBIZSVeOW
	 KOhHfmqJo49Z1sPjtXm5JPdkD7sMadPzMXXpblaFirHfjrxdJXIw3S8kGxIse0cXw4jJ4
	 Kflf4tP8IOiS1I6HCWKChcYxBvVtEeLyR1h0D3CicIgDxMC//iiFt19thd/TA5KoOtqa5
	 Yj+CkJJvYiprckquJAkDIz8AkYBmpMBnQX/QyUzVXvteJ4HUCbyx95LlNE5OAArj1gg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798821761;
	bh=j3pw5fpZOZzZ7EVkh4eTitIvEtHkklYit7Iag3ZyaMk=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=GF6920YT6EryLXYeoORwTxcag1YfypWTWHz+3wDZm3zEnxM4k9bg+ULZX7/td46ep
	 i8G9Jqfbpe1q5rmP5FM4PU+keL1PHc3K5fpIkgCwY60BDnQ3nydNTm48XFWjVDC+/0
	 ILc4WvKYKFcy0RCYm5ANAiEgUEeG57H5RwBHPawvDzyqlqKVwEQgReIymNg4rlOosX
	 HBVLDIxAGU3GbmALQpDw3whFQeNlb+JdBUhqAS9c4Jqr2yomnO2dMSb4iLpHVzxP/h
	 JzC7QCyVcRo+diN10mIQFLrBXHILpN/BBPU0Va8OYTovt/qk4uRzXE6yzmv8EpFc/x
	 olUrGqbYu/EJQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0214B608BB;
	Fri,  1 Jan 2027 16:42:41 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 42451106
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 16:42:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 33CB7406C9
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 16:42:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id I8VlIKI8TY2R for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 16:42:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org D3F1F406D6
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D3F1F406D6
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 16:42:36 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 5EEBFC63444
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 16:42:33 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 5B2C2608D0
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 16:42:34 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id AC75D1155006D; Fri, 01 Jan 2027 17:42:33 +0100 (CET)
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Fri,  1 Jan 2027 17:42:27 +0100
Message-ID: <20270101164229.1297905-3-thomas.petazzoni@bootlin.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270101164229.1297905-1-thomas.petazzoni@bootlin.com>
References: <20270101164229.1297905-1-thomas.petazzoni@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
Subject: [Buildroot] [PATCH v2 2/2] package/cdrkit: use pkg-config to detect
 libcap
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Petazzoni via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When building cdrkit in a static configuration on ARC750D (which has no
atomic extensions), linking wodim fails because libcap.a uses
__atomic_test_and_set() and __atomic_clear(), which require libatomic:

  libcap.a(cap_alloc.o): in function `cap_iab_dup':
  cap_alloc.c:(.text+0x188): undefined reference to `__atomic_test_and_set'

With the libcap fix, libcap.pc now advertises -latomic in Libs.private,
so consumers using pkg-config with static flags can get the correct
link flags. However, cdrkit currently only checks for sys/capability.h
and links directly against libcap, so it does not pick up the private
pkg-config dependencies.

Add a patch to wodim's CMakeLists.txt to detect libcap through
pkg-config, using the appropriate static link flags for static builds,
and fall back to the original sys/capability.h check when pkg-config or
the libcap pkg-config module is not available.

This issue was introduced by Buildroot commit 5260f3189b6479dac1aa07af41f55056352a3c40
("package/libcap: bump version to 2.62"), which was the first Buildroot
version to include upstream commit aca0764 ("Make cap_t operations
thread safe.") that made libcap use the __atomic builtins.

Fixes: https://autobuild.buildroot.org/results/9ed1172c4380544b081a7d601224fb46d875ddc4/
Fixes: 5260f3189b6479dac1aa07af41f55056352a3c40 ("package/libcap: bump version to 2.62")

Assisted-by: DeepSeek Flash Latest
Signed-off-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
---
 ...odim-use-pkg-config-to-detect-libcap.patch | 63 +++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 package/cdrkit/0006-wodim-use-pkg-config-to-detect-libcap.patch

diff --git a/package/cdrkit/0006-wodim-use-pkg-config-to-detect-libcap.patch b/package/cdrkit/0006-wodim-use-pkg-config-to-detect-libcap.patch
new file mode 100644
index 0000000000..ad3772f926
--- /dev/null
+++ b/package/cdrkit/0006-wodim-use-pkg-config-to-detect-libcap.patch
@@ -0,0 +1,63 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
+Date: Fri, 1 Jan 2027 12:00:00 +0100
+Subject: [PATCH] wodim: use pkg-config to detect libcap
+
+This ensures that the private dependencies of libcap, such as -latomic
+on architectures where atomic operations are not available as builtins,
+are taken into account when linking statically.
+
+Fall back to checking for sys/capability.h when pkg-config is not
+available or does not provide the libcap module.
+
+Upstream: N/A, no clear upstream
+Signed-off-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
+---
+ wodim/CMakeLists.txt | 32 ++++++++++++++++++++++++++-------
+ 1 file changed, 22 insertions(+), 10 deletions(-)
+
+diff --git a/wodim/CMakeLists.txt b/wodim/CMakeLists.txt
+--- a/wodim/CMakeLists.txt
++++ b/wodim/CMakeLists.txt
+@@ -7,17 +7,29 @@
+ SET(CDRECORD_SRCS wodim.c audiosize.c auinfo.c  cdr_drv.c cdtext.c clone.c crc16.c cue.c  diskid.c drv_7501.c drv_jvc.c drv_mmc.c drv_philips.c drv_simul.c drv_sony.c fifo.c  isosize.c scsi_cdr_mmc4.c scsi_mmc4.c sector.c subchan.c wm_packet.c wm_session.c wm_track.c xio.c)
+ SET(CDRECORD_COMMON_SRCS cd_misc.c defaults.c getnum.c misc.c modes.c movesect.c scsi_cdr.c scsi_mmc.c scsi_scan.c)
+ 
+-INCLUDE(CheckIncludeFiles)
+-
+ #force libcap usage on Linux
+-CHECK_INCLUDE_FILES("sys/capability.h" HAVE_SYS_CAPABILITY_H)
+-IF(HAVE_SYS_CAPABILITY_H)
+-	LIST(APPEND EXTRA_LIBS cap)
+-ELSE(HAVE_SYS_CAPABILITY_H)
+-   IF(CMAKE_SYSTEM_NAME MATCHES "Linux")
+-      MESSAGE(FATAL_ERROR "Error: found a Linux system but no libcap header. Install libcap-dev.")
+-   ENDIF(CMAKE_SYSTEM_NAME MATCHES "Linux")
+-ENDIF(HAVE_SYS_CAPABILITY_H)
++IF(CMAKE_SYSTEM_NAME MATCHES "Linux")
++    FIND_PACKAGE(PkgConfig QUIET)
++    IF(PkgConfig_FOUND)
++        PKG_CHECK_MODULES(LIBCAP QUIET libcap)
++    ENDIF()
++    IF(LIBCAP_FOUND)
++        INCLUDE_DIRECTORIES(${LIBCAP_INCLUDE_DIRS})
++        IF(BUILD_SHARED_LIBS)
++            LIST(APPEND EXTRA_LIBS ${LIBCAP_LDFLAGS})
++        ELSE()
++            LIST(APPEND EXTRA_LIBS ${LIBCAP_STATIC_LDFLAGS})
++        ENDIF()
++    ELSE()
++        INCLUDE(CheckIncludeFiles)
++        CHECK_INCLUDE_FILES("sys/capability.h" HAVE_SYS_CAPABILITY_H)
++        IF(HAVE_SYS_CAPABILITY_H)
++            LIST(APPEND EXTRA_LIBS cap)
++        ELSE()
++            MESSAGE(FATAL_ERROR "Error: found a Linux system but no libcap header. Install libcap-dev.")
++        ENDIF()
++    ENDIF()
++ENDIF(CMAKE_SYSTEM_NAME MATCHES "Linux")
+ 
+ LINK_DIRECTORIES(../librols ../libusal  ../libedc)
+ 
+-- 
+2.45.2
-- 
2.98.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
