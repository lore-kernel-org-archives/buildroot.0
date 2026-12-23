Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C50F606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 16:21:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=JvRe1Vsz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yPSP8wiW
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 520D980E9B;
	Wed, 23 Dec 2026 16:21:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Aiodu19DO1lO; Wed, 23 Dec 2026 16:21:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C27B0809BB
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798042905;
	b=tSZ8o4zKkQkOJB7VxBuoCdCCdZbICUWFE2QMbp/SPnRZ2dO2APpABbAY5yJNz5mk2PFi
	 5x5dt/jwtl0aIkNKkHvK1h+YgXz0H6f1E3pQCfU1TbjFh9N4ncFP0K6+EL0GlOxTKUD4Y
	 Mu5kXJheKElnSp3Tq5RCrsUDsgwzaUywwlXtpZDgwXZsrUuE6V9CO1W2JjOtrgDwRLzjH
	 Lfg5s+BUAo/BPcP4omWzz+cNS9kc9AV7vG2IzmpggcIpk6vptIaDDfQQ5GJiY2Bh+KbM0
	 jTMc7H3UV5xJNjBIB2xc0IeEJin2foP0Vq8zgcw8V7od5B4zaVTTfUnwLXNayXWJ2Iw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798042905;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=lCZzZWcRoTSgjdhn1sDHJB3m/jjuezl0gIyeKrvV5yc=;
	b=PjTigMdoVjAr6lDONovGWnUPBmXXHAzeydvCjiOb+W3rm9uky+VHwZJ+adOO7FDJ/wBA
	 GCSaEyIk54Twqs3YW8zUR2yFrX7u/VVilPchT1TrjYqMg9/UMuFokCV/OidMXw9s55TO4
	 4ya+GQq4hq7O8TAFeFKnbAgYbyDpvGAfeE8eEvNpw9FhiTNpD5R3vAepUU23ZwxdHMAOx
	 AF5VW1QPtH+fwRskplDBakEemk5PggJ9Kzgr75U1Huo1Mn62Owa0X2nZA4F5Ir2KNs5S+
	 n9gqupOApVB+2sBbdcdF1y68eMZlaGkvNi7OwTvNKEOmHUwD7sMPiMlRv0AJLddjsZA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798042905;
	bh=lCZzZWcRoTSgjdhn1sDHJB3m/jjuezl0gIyeKrvV5yc=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JvRe1VszniAYgXnPGi3jeZ/vEuWOIm0N5SCbec6IfIUXdhB4nyqk0FMvYOUTRxfYJ
	 3BlhjIaIqc+rQa0PoIkIqDqPts/akOylDiz/SFd5Nus/ZCxWF/Vl1g6yU8wabKN5Jk
	 oZ3GSDtb36q8okmhoSmisDZVuIb/NLPE6dav+jV6B1Z4GSyOrriH31FTKn4p6UzM6l
	 1L8Sfg/+imBva6BYZUM6NWM01buhBjszI78vP/BHXkxrRHWvlhlCzR0tb2rlW3Dbok
	 CQcdDdTdTdw9IjjNpOF6UbRCj8RPkxpeaHKtVKt6gBxgAY4MPjXH3IrOFuWfpQaAsw
	 Z4OFbN/G/eb/A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C27B0809BB;
	Wed, 23 Dec 2026 16:21:45 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 42DFC105
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 16:21:44 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2899340B3C
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 16:21:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0r9qxn9NEmIw for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 16:21:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E591440B38
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1331"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1331; helo=mail-dy1-x1331.google.com;
 envelope-from=chakrabortyshubham66@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=yPSP8wiW
Received: from mail-dy1-x1331.google.com (mail-dy1-x1331.google.com
 [IPv6:2607:f8b0:4864:20::1331])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E591440B38
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 16:21:41 +0000 (UTC)
Received: by mail-dy1-x1331.google.com with SMTP id
 5a478bee46e88-38ab58f2d41so4600795eec.0
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 08:21:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798042901; x=1798647701; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=wis5sct5qYRsYNgto7p8+FPfbCNHJzqI1m5v7S3Bq9s=;
 b=yPSP8wiWbkttbZLDrwwYYAr04UCq00Dx9mIdVbjKUWkfoskAGbb4S+zrf49m0H3IOr
 /fTIk9ec/aMlp2VvgSJ/tM+LhPjnFx8LhAnM+9gDQ0AZx6Vb9HxPgAkaAGRmPmEVKASf
 3nOo00GH8h9ZMGpQghOFj23MTKLgUO6kj+00ehCZLuHihBZ/skmKzuUdCD4Qyl/cHpz1
 HI/7JEXWU51NaXQopM7ork8vu1g/UHkLeT7OxxAjk8L202Ivddk74FuCTocpa4UoEhzW
 JnzvuXy3YsE2MSdSuQvJGKmT8O/TJcpvVrkUC8WUIXY8TQ14eHhufYNovR/QmZHYb0KX
 Odiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798042901; x=1798647701;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=wis5sct5qYRsYNgto7p8+FPfbCNHJzqI1m5v7S3Bq9s=;
 b=tE5XO3AIDPJOobIMdHRFscIikpjcFPthjCZxlAlc5TMLn5Kh63rAMSnPBvZDXqsdqO
 a1TaWQ5thJAleiFO8py+NRHgipw1DiyhlQjFhB4sDgIdwdzWUvRIDMYSGqFUSdAYjwHH
 03e1q/lKDJdwKSG0LgYIRchw8WtCpl9gmtR6I+qL1NeFekwugcZ7y02QxaiCq/aDWCSm
 Vl4CElY6QAHmJQ0q2snDFIzi/vZPR64CU24WaogS7yCDZUvrmqIZIGEOxAUlFgZnDoAX
 89ZQhjll+gCoSvYIe+rvsITrRJ0AWzIZnUkpeB0TwBpj8nFdZ9HcZC7+dTDau7J/SLvv
 W6Bg==
X-Gm-Message-State: AB4q+uG9SkFsA9C9UnsixpuwOlJiIGhRnSbphMdmjje9WGUWtBsArAy3
 I1c0hA3OEsCe+0431NXIWMv2ORdVSX6ZwQBQx6phO9vbsy0kMGXFWLtUSqa+Ig==
X-Gm-Gg: AZFdTZcegP3HvC2KISKIlczyo0HGR3MsykfYgxqKic3M4vphs+UqMngKNNqWOi+PD+k
 Z1mcgSn8ylIn2NVPJItDvvqqbj4ZEx8JjtHQBiVxOj4zecH6cBhVpHnYrFKnviD6ocMWVhNIMJ3
 kW/wy70I7daPpk3MUr3o1SVKSHcmRwkIsx+j0qQnKJ3JzwOwK2H7QGf1l6jJg6OriA4baMzwfQU
 ub9XgSrf0vceEJHc3FA3SVu9aoood23KQ3enoyF5BmkJsyN7eWZ2nOL0yTnaTpNzP9OMHMNaP3V
 tXkVxPrGGhOBUbqGaSoNaMa972P3XfDlSgnryLl5+i5fb/1BIkXL1F3raAWD4feg5LtM1tWo4D8
 OCI90tANQTP1Oqm8XCJ1g1w/F5BnwcemB+5YkS1na6f5atRWEwuN2QCF8p4AOQTbPN+zVmziE3Z
 SNMPJrPojA7hPykOKMnJENwu4pGeztKAsgrAfnr9PRJxXXr/eOnBn4siHpaBbHpjUC8Fjf4ory1
 N5Q2Hf2Pml6MA+S2RnH1H8PDAKTb5M2lv4f3QD8HfRm23PlngzSTs0b3s8mXtIRIHGko6SQ9wQ7
 LlkjeWRpSnwGrthe+zLFSEQjtW5STlIf0PIUsJOTWA6gbLuseG8Mht7cZ1nkM6i2o8WUqdH+HHh
 WSv0F0fEI
X-Received: by 2002:a05:7300:434b:b0:38a:d694:e9b1 with SMTP id
 5a478bee46e88-38b27905224mr7794073eec.18.1798042900543; 
 Wed, 23 Dec 2026 08:21:40 -0800 (PST)
Received: from fedora.taildae27b.ts.net
 ([2409:40e4:1a:75ce:6823:84c8:16d0:5938])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d032063cdsm11655761eec.29.2026.12.23.08.21.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 08:21:40 -0800 (PST)
From: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Shubham Chakraborty <chakrabortyshubham66@gmail.com>
Date: Wed, 23 Dec 2026 21:51:35 +0530
Message-ID: <20261223162135.3257026-1-chakrabortyshubham66@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260428202308.2045378-1-chakrabortyshubham66@gmail.com>
References: <20260428202308.2045378-1-chakrabortyshubham66@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v3] package/inotify-tools: bump to version
 4.25.9.0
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

For release notes, see:
https://github.com/inotify-tools/inotify-tools/releases/tag/4.25.9.0

Switched INOTIFY_TOOLS_SITE to the github helper because upstream did
not upload a release asset tarball for 4.25.9.0, and enabled
INOTIFY_TOOLS_AUTORECONF = YES. Passed --disable-doxygen to avoid
picking up a host doxygen binary.

Added a C++ toolchain dependency (BR2_INSTALL_LIBSTDCPP) because
configure.ac now requires AC_PROG_CXX and src/inotifywait.cpp.

Added a patch for libinotifytools/src/inotifytools/fanotify.h.in to
include <linux/types.h> (for __kernel_fsid_t on uClibc-ng, which
defines __GLIBC__) and build the older-uClibc fallback on top of
<sys/fanotify.h> instead of the bundled fanotify-dfid-name.h copy.

Tested using:
 utils/test-pkg -p inotify-tools
 (Result: 6 builds, 1 skipped, 0 build failed)

Signed-off-by: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
---
Changes v2 -> v3:
  - Included the missing inotify-tools.mk and inotify-tools.hash
    updates for 4.25.9.0 (switched to github helper, enabled
    AUTORECONF, passed --disable-doxygen).
  - Added Signed-off-by: and Upstream:
    (https://github.com/inotify-tools/inotify-tools/pull/273) to the
    bundled fanotify patch, and included <linux/types.h> in the
    SYS_FANOTIFY_H_EXISTS_AND_WORKS branch for uClibc-ng.
  - Replaced partial changelog bullets with the release notes link.
  - Verified with utils/test-pkg -p inotify-tools.

 ...ls-fix-fanotify-fallback-with-uClibc.patch | 89 +++++++++++++++++++
 package/inotify-tools/Config.in               |  5 ++
 package/inotify-tools/inotify-tools.hash      |  2 +-
 package/inotify-tools/inotify-tools.mk        |  6 +-
 4 files changed, 99 insertions(+), 3 deletions(-)
 create mode 100644 package/inotify-tools/0001-libinotifytools-fix-fanotify-fallback-with-uClibc.patch

diff --git a/package/inotify-tools/0001-libinotifytools-fix-fanotify-fallback-with-uClibc.patch b/package/inotify-tools/0001-libinotifytools-fix-fanotify-fallback-with-uClibc.patch
new file mode 100644
index 0000000000..3c0433132b
--- /dev/null
+++ b/package/inotify-tools/0001-libinotifytools-fix-fanotify-fallback-with-uClibc.patch
@@ -0,0 +1,89 @@
+From 8810b99ddaadef806faaf582da165d1d0282c196 Mon Sep 17 00:00:00 2001
+From: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
+Date: Wed, 23 Dec 2026 21:24:27 +0530
+Subject: [PATCH] libinotifytools: fix fanotify fallback with uClibc
+
+uClibc-ng defines __GLIBC__ and its <sys/fanotify.h> does not include
+<linux/types.h>, so __kernel_fsid_t is undefined even when
+SYS_FANOTIFY_H_EXISTS_AND_WORKS is set.
+
+Older uClibc versions also lack the newer FAN_REPORT_* declarations
+and event info types required by inotify-tools, selecting the fallback
+branch in fanotify.h.in, which previously included the bundled
+fanotify-dfid-name.h copy before <sys/fanotify.h> and caused duplicate
+struct definitions.
+
+Include <linux/types.h> in both branches, and build the fallback on
+top of <sys/fanotify.h> defining only the missing constants and
+structs used by inotify-tools.
+
+Upstream: https://github.com/inotify-tools/inotify-tools/pull/273
+Signed-off-by: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
+---
+ .../src/inotifytools/fanotify.h.in            | 45 +++++++++++++++++--
+ 1 file changed, 42 insertions(+), 3 deletions(-)
+
+diff --git a/libinotifytools/src/inotifytools/fanotify.h.in b/libinotifytools/src/inotifytools/fanotify.h.in
+index 9fcbe26..d539446 100644
+--- a/libinotifytools/src/inotifytools/fanotify.h.in
++++ b/libinotifytools/src/inotifytools/fanotify.h.in
+@@ -7,14 +7,53 @@
+ 
+ #ifdef SYS_FANOTIFY_H_EXISTS_AND_WORKS
+ #include <sys/fanotify.h>
++#include <linux/types.h>
+ #elif !defined __ANDROID__
+ /*
+  * Assuming sys/fanotify.h does exist, but linux/fanotify.h doesn't have
+- * FAN_REPORT_DFID_NAME, so include our own copy of linux/fanotify.h
+- * before including sys/fanotify.h.
++ * FAN_REPORT_DFID_NAME, so extend the libc header with the newer
++ * fanotify declarations required by inotify-tools.
+  */
+-#include "fanotify-dfid-name.h"
+ #include <sys/fanotify.h>
++#include <linux/types.h>
++
++#ifndef FAN_MARK_FILESYSTEM
++#define FAN_MARK_FILESYSTEM 0x00000100
++#endif
++#ifndef FAN_MARK_INODE
++#define FAN_MARK_INODE 0x00000000
++#endif
++#ifndef FAN_REPORT_FID
++#define FAN_REPORT_FID 0x00000200
++#endif
++#ifndef FAN_REPORT_DIR_FID
++#define FAN_REPORT_DIR_FID 0x00000400
++#endif
++#ifndef FAN_REPORT_NAME
++#define FAN_REPORT_NAME 0x00000800
++#endif
++#ifndef FAN_REPORT_DFID_NAME
++#define FAN_REPORT_DFID_NAME (FAN_REPORT_DIR_FID | FAN_REPORT_NAME)
++#endif
++#ifndef FAN_EVENT_INFO_TYPE_FID
++#define FAN_EVENT_INFO_TYPE_FID 1
++struct fanotify_event_info_header {
++	__u8 info_type;
++	__u8 pad;
++	__u16 len;
++};
++struct fanotify_event_info_fid {
++	struct fanotify_event_info_header hdr;
++	__kernel_fsid_t fsid;
++	unsigned char handle[];
++};
++#endif
++#ifndef FAN_EVENT_INFO_TYPE_DFID_NAME
++#define FAN_EVENT_INFO_TYPE_DFID_NAME 2
++#endif
++#ifndef FAN_EVENT_INFO_TYPE_DFID
++#define FAN_EVENT_INFO_TYPE_DFID 3
++#endif
+ #else
+ #include <linux/fanotify.h>
+ #endif // SYS_FANOTIFY_H_EXISTS_AND_WORKS
+-- 
+2.56.1
+
diff --git a/package/inotify-tools/Config.in b/package/inotify-tools/Config.in
index 6b113d9e42..45296bd170 100644
--- a/package/inotify-tools/Config.in
+++ b/package/inotify-tools/Config.in
@@ -1,5 +1,6 @@
 config BR2_PACKAGE_INOTIFY_TOOLS
 	bool "inotify-tools"
+	depends on BR2_INSTALL_LIBSTDCPP
 	depends on BR2_USE_MMU # fork()
 	help
 	  inotify-tools is a C library and a set of command-line
@@ -9,3 +10,7 @@ config BR2_PACKAGE_INOTIFY_TOOLS
 	  'inotifywatch' binaries.
 
 	  https://github.com/inotify-tools/inotify-tools
+
+comment "inotify-tools needs a toolchain w/ C++"
+	depends on BR2_USE_MMU
+	depends on !BR2_INSTALL_LIBSTDCPP
diff --git a/package/inotify-tools/inotify-tools.hash b/package/inotify-tools/inotify-tools.hash
index 5984827f8b..782db42e1d 100644
--- a/package/inotify-tools/inotify-tools.hash
+++ b/package/inotify-tools/inotify-tools.hash
@@ -1,3 +1,3 @@
 # Locally computed
-sha256  c5b018567814ea555d716f518b6e3ae243c733f7bd3e8585d81748a6da286f3c  inotify-tools-3.20.2.2.tar.gz
+sha256  d33a4fd24c72c2d08893f129d724adf725b93dae96c359e4f4e9f32573cc853b  inotify-tools-4.25.9.0.tar.gz
 sha256  e41fc126320a79ed53b5aa3386f059f7d10770856d6fd714ab80a96ce6bd09d6  COPYING
diff --git a/package/inotify-tools/inotify-tools.mk b/package/inotify-tools/inotify-tools.mk
index b410ade33d..947e572e6d 100644
--- a/package/inotify-tools/inotify-tools.mk
+++ b/package/inotify-tools/inotify-tools.mk
@@ -4,10 +4,12 @@
 #
 ################################################################################
 
-INOTIFY_TOOLS_VERSION = 3.20.2.2
-INOTIFY_TOOLS_SITE = https://github.com/inotify-tools/inotify-tools/releases/download/$(INOTIFY_TOOLS_VERSION)
+INOTIFY_TOOLS_VERSION = 4.25.9.0
+INOTIFY_TOOLS_SITE = $(call github,inotify-tools,inotify-tools,$(INOTIFY_TOOLS_VERSION))
 INOTIFY_TOOLS_LICENSE = GPL-2.0+
 INOTIFY_TOOLS_LICENSE_FILES = COPYING
 INOTIFY_TOOLS_INSTALL_STAGING = YES
+INOTIFY_TOOLS_AUTORECONF = YES
+INOTIFY_TOOLS_CONF_OPTS = --disable-doxygen
 
 $(eval $(autotools-package))
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
