Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90B5A606A683
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 16:31:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=A6ccQY8f
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 63989608B8;
	Fri,  1 Jan 2027 16:31:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id z6FOZ22c1f5B; Fri,  1 Jan 2027 16:31:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org D521E60882
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798821079;
	b=p+KGHisc+GZje2CilKUlIzMbAxRU5HDE1XoNWDtXL2HEaQA4qdZ2Kk1A5rKcQWYuHZlF
	 jz9HO0JhDwl5XvPvDCME+9hbj/3708dJGHmrGzVUmvt4IAUmJA1HOzoDZfV5r0sAaSbYG
	 PIQ3ZDX6n2znuwIinYOhoz/N1sP2XRQ2/Zt3ZVKrFXICd93UUiCIx2b3W5Acv+uWUP0Pd
	 dXuxiBeW1bpOZAJR99hzw/Bc41JNMqhUjaW7P0Ty4L1PXk7zajE71a9ncp259H4NnQB6+
	 az5ATTbZgbKpnwZ7Ki01R5CDcE5xPqpX7L4V/dUy5Uea0PFPL0FznMHyS59z1m4FSfQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798821079;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=XgmWQO5G+PYvcic2AGtoXJYL0RbW8ywsSLfLlzKU0Fc=;
	b=seX1YVXA2D06WMCwxGQgMVmQ7P4q8TAGV1yH3oPiMYe3hOMHSibobMATXYB2WmzP+n+e
	 6A5ywWSDj03HOXksv06c2ecTibLgoriF69s56h7H9VbdbfvIFhO/AqE0nhi2YEQ6t6/Wf
	 ImkAbWf32RXtCUMdAs8eF2tYX4Z3jMpPkyTExC7kUaCdW3oSaGS/SNljFFtum2wK31inF
	 draUw/PxsRfUPi1jbL2wCa7ZL9EoWmXHRXOXhvVT3VbCrOsq143PdQilvKiE4nWTjBTpg
	 x9taSZn0f4wwSZVY954MSOjFcaUul0UlvlUXlxNBnP1Zr35lYCwDDw3uv6hCRoPvROw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798821078;
	bh=XgmWQO5G+PYvcic2AGtoXJYL0RbW8ywsSLfLlzKU0Fc=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=A6ccQY8fd34ftW5l4k83+J7kzEpZP2Fh1MpFq6mXv0XY1UYCRj2RoXWhTvXilDESk
	 g27KyeQjZUGTMlqs0mRvqZaskPPcFaF6dfAc99D5YHxswAWrDRQTrjY0W6jjilq+83
	 FnlrgMG3rMANwN3t7YniWVsvpaOZskqxp9RazJsbIe2SsrjFL3TAzFylv5G28nZi8h
	 XZhQbwm84hRsqbI4NiBKkLuRPZiQGV6nIilNIGlHJACUBGDAAyU6DIQKz6No8dNQFJ
	 kDkurpzhFll2A7myHtr7meedCnpT00p8Lmffx+Yo5N1WIaMHRR3TYELclF3C+oZeV5
	 hcBcN+tCQMnpw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D521E60882;
	Fri,  1 Jan 2027 16:31:18 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id F05E7106
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 16:31:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E28FC60882
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 16:31:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Li5yaFZffIP1 for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 16:31:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org D1FC56074F
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D1FC56074F
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 16:31:15 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 8338D4E40546
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 16:31:13 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 5363B608D0
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 16:31:13 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id BC31B1155006D; Fri, 01 Jan 2027 17:31:12 +0100 (CET)
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Fri,  1 Jan 2027 17:29:18 +0100
Message-ID: <20270101162920.1284748-3-thomas.petazzoni@bootlin.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270101162920.1284748-1-thomas.petazzoni@bootlin.com>
References: <20270101162920.1284748-1-thomas.petazzoni@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
Subject: [Buildroot] [PATCH 2/2] package/nodejs: security bump to v22.24.0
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
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is a security release. For more information about the release, see:
 - https://nodejs.org/en/blog/release/v22.24.0
 - https://github.com/nodejs/node/releases/tag/v22.24.0
 - https://nodejs.org/en/blog/vulnerability/december-2026-security-releases
 - https://github.com/nodejs/node/blob/main/doc/changelogs/CHANGELOG_V22.md#22.24.0

Notable non-security changes:
 - deps: update openssl to 3.5.10
 - deps: update undici to 6.29.2
 - deps: update llhttp to 9.5.0
 - deps: update corepack to 0.37.0
 - deps: update minimatch to 10.2.6
 - deps: update simdjson to 5.3.0
 - deps: update zstd to 1.6.0
 - deps: update nbytes to 0.1.5
 - http2: send deferred RST_STREAM on stream destroy
 - src: fix build with --shared-brotli

It fixes the following vulnerabilities:
 - CVE-2026-143941: http2: keep FileHandle alive during in-flight reads - High
 - CVE-2026-143942: tls: reset authorized when renegotiating - High
 - CVE-2026-143943: tls: handle bracketed IPv6 server identities - High
 - CVE-2026-143948: crypto: avoid prompts when parsing public PEM - High
 - CVE-2026-143884: http2: detect termination after GOAWAY is sent - Medium
 - CVE-2026-143936: http2: retain inbound DATA memory until consumed - Medium
 - CVE-2026-143937: tls: disable resumption for PSK servers with no session id context - Medium
 - CVE-2026-143938: tls: treat an explicit empty ca list as own trust store - Medium
 - CVE-2026-143940: tls: apply crl of a certificate-less context - Medium
 - CVE-2026-143947: tls: harden external sessions with SNI binding - Medium
 - CVE-2026-144275: http: redact credentials in unparsable proxy URLs - Medium
 - CVE-2026-144276: https: prevent per-request identity check reuse - Medium
 - CVE-2026-144277: tls: only resume authorized client sessions under verification - Medium
 - CVE-2026-144283: tls,http,http2: stop dispatching on destroyed sockets - Medium
 - CVE-2026-123873: permission: check heap snapshot destination - Low

Runtime tests were successfully executed:
 - ./support/testing/run-tests tests.package.test_nodejs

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
