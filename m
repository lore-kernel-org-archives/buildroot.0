Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03291606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 00:21:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=a55j/E3U
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C6068605E4;
	Tue, 29 Dec 2026 00:21:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KtB6hNyl16zf; Tue, 29 Dec 2026 00:21:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org D34CF6061E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798503662;
	b=ZLoitlo5oB1Sg/td04V3sgdyw5nQw8vF5rEMu6jkiTtRVxbYqtG/lnYxvzUNFJg4XiPh
	 SydvZUzxyftah3XXSmCeAVg2Fa9CD7B9LDfg8MbhwyysBxzK/Jr7C+GuOIxcSjpRpa+Hb
	 ZvDg0ly97zhn6NqIxtKhSsfPLWHlGuTEs8Q6Ys0ddnmfGIblExY8WbZDetooSzoRXzURv
	 mcGBcRYJ3kGaWn6SeNg3G+ZD8n85PHSRhDyvT6Jfif3WwzM1WSXqUsBj73TPysUJQsP9K
	 0t9ZWS0QiVCp4fdknrQhA9QOOPGl/SqleqHR2wa6bVw2VPz2BwNPUi5cNbmGrEAD7gA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798503662;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Date:Message-Id:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=KOHgzMLxaD2VyHAYoCQhHUx/7W9RNgM45AAP8fxE5r4=;
	b=Ie3L1WV9K1nerDhX3NwNpJPeK4z0djvWuFtRMY2cu56/70edFJgKBbQUXwxmVVJzvBqt
	 kLwHC9JdEpuw091JnkGq45ru+bqbigL1v9R2dmT0HVKYI4ssMyLmfnhWl0U1Ye+vhNCTR
	 qOTpgiJLbwWEVo87zBACbGrtKY+z5wq/fySkGGMCT0A0haZqDE2a7qplXYzHUhZDdNCfK
	 V/FX6dEkuMBz7b5uUsyDGv5/wrnUTNx/WvIRNcHcTtIUohMfBQCAfhJzrngsrnlnTEDWh
	 XAFmhYrrgNQyzn5gAQY8xTEL9ns4xSQJp8B103FOY6FpkYToaIOaNu5PEE9c3c8to2w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798503662;
	bh=KOHgzMLxaD2VyHAYoCQhHUx/7W9RNgM45AAP8fxE5r4=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:From;
	b=a55j/E3UfsmRs8mxLN8yzfOkJR+XLfbM+HIqiwjoT0Hx2y4ztKAp69qkythZCq5Mw
	 7WWiPzzZOvYJ7s++5mngU+9vuF9MGeIU0ZmKz233YROfZLgRB9wKTPBLOdol2aPZne
	 Gof/bW1JO8C++VQ1JuESHP+/3DFHKTl7s/ZHt5SelUqabCTsse+u0WGzlx1VNY5KAR
	 iQUG+TTGScSwMB9Tv+YjSFpmjYKO54U7D1RIyVMdqBnqO1SqFzKKgrXtiClBtQJXls
	 n8NatHrGFcTOzLJtiuoS1kdDN94HI7G332h/wivSaDFu3R45n8uVgEzcULVfP6IJSW
	 SDDSSvJ+FtYmQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D34CF6061E;
	Tue, 29 Dec 2026 00:21:02 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id CC6C8A0F
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 00:21:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B213D808D8
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 00:21:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QuXIV2_CO3TI for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 00:21:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 797C080962
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::530; helo=mail-ed1-x530.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Received: from mail-ed1-x530.google.com (mail-ed1-x530.google.com
 [IPv6:2a00:1450:4864:20::530])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 797C080962
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 00:20:59 +0000 (UTC)
Received: by mail-ed1-x530.google.com with SMTP id
 4fb4d7f45d1cf-6d1cbe8fcb0so6542040a12.1
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:20:59 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798503657; x=1799108457;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=TZjqdMTjqGBMQY08bjXXa76VSDTsvMLK0zu11aAtHFk=;
 b=B7rRDBstQNsxqLiqj6WlD5xrZhzCIzTLiY4TZHW8kFaPATf4ar/kUbT7I/iDsa+DL+
 lJTmRdRKSeoI8kOyki9rgAsdKfq7x8AUrwWaUm3ERMDN8MH0H/Rm3SiyBCFOG3a2gdFO
 eSNnTyw9a1ixlcL9Hd8d56vQt0aXXWWGEskB55cs+eJ6eQytZUiLdOcLyTsbtGoNllZH
 lD1bCUXLuJFE3lh+CElpa1KG0tKWGOZ2lUKVrdFK4b4neRmc73czm93y0knRCszzA3oX
 aJHb9HYcjE8Ztqa5TF0QqoNAsM8Hmtkk/An/MQCdRk73MhDwQGjA8ixBbcsAAjcGPK7T
 +hfw==
X-Gm-Message-State: AB4q+uEDN6dWFAtQhcd+5ZO7AdgMMG2vIK35VDY4K0zPBReEy0l7IJLg
 3WTquj7J19wvBjfKqMlGchVqydQaACGMEYWbcthmmXJnNqtTvdXDMiPYPs4/fw==
X-Gm-Gg: AZFdTZfTTMteiAcbBmD+n2aCdPK0sZkak3g8rkrUxS6B9uvRkl09yikVN5QkbZIRxjp
 WwoFm57oicvbSUlf5jGng8nDgr6vgPt69m9pRRS6qGl6WLcoUF0jgYDejX9lPtAVPJFTttKLnVY
 17Z7iyh+B2y9rpoZG+3m7FIRIxt5FZ1efgGHouUKSIhyIoUPGSCOT2cb7DwPfL0Oh6E9mujsEcD
 QrcU245pIkLKnEh7OjS0NbsvrpzrTDgaUI7rZYWvdVQNz1qaMSMUHAuaz3bjipln6/D50NcaSiw
 04dKAqC6sfo907TSGRgbxyl2t8zoWR0hJKgamviR21WEmG6mFmL2OB4hrA2wHnM1UDIkqv++m1v
 EGespjxppxh2ebRCtDJo1tGsoWwnI3ckSrmisrBfLHjnh8C2nTt5J95yMn1Ri24wjDYA8wPZaUO
 bAikwDvdj8Iusy1hnCiC28iuXG71iLLGwg0bAmKTTqMnmsWC/ouqxDsI48X8h1nA1YUbZNoZ5Rj
 QSZ02xBbIfy8g0hL/R855u19fnK/qMRMZA4vJF39P/c3qVb76T4IUCp8cK7Xgnmo54Zawlzz8Vj
 1A79Yck4tydkDWZu8my1WWqLbstVGU1fNAl1Rds5k0Kxbz4wQBVvkHfJv8zt6bIHXylKgR4ZBra
 I/hrPo8L6zR2NxgkE8Oh6dgSbn6+3wA==
X-Received: by 2002:a05:6402:1cc7:b0:6c9:dae:6e58 with SMTP id
 4fb4d7f45d1cf-6d2ff8cab30mr10735894a12.23.1798503657305; 
 Mon, 28 Dec 2026 16:20:57 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6ce4453c4acsm8179086a12.19.2026.12.28.16.20.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 16:20:56 -0800 (PST)
To: buildroot@buildroot.org
Date: Tue, 29 Dec 2026 01:20:55 +0100
Message-Id: <20261229002055.3551082-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/can-utils: bump to version 2026.12
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Yegor Yefremov via buildroot <buildroot@buildroot.org>
Reply-To: Yegor Yefremov <yegorslists@googlemail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://github.com/linux-can/can-utils/releases/tag/v2026.12

- Drop both patches, they are included in this release.
- CMake now always looks for pkg-config, so add host-pkgconf.
- Enable the new optional GPS support (j1939-vehicle-position-srv)
  when gpsd is available.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
 ...ime.h-for-timespec-struct-definition.patch | 28 --------------
 ...dd-an-option-to-control-shared-libra.patch | 37 -------------------
 package/can-utils/can-utils.hash              |  2 +-
 package/can-utils/can-utils.mk                | 10 ++++-
 4 files changed, 10 insertions(+), 67 deletions(-)
 delete mode 100644 package/can-utils/0001-Include-time.h-for-timespec-struct-definition.patch
 delete mode 100644 package/can-utils/0002-CMakeLists.txt-add-an-option-to-control-shared-libra.patch

diff --git a/package/can-utils/0001-Include-time.h-for-timespec-struct-definition.patch b/package/can-utils/0001-Include-time.h-for-timespec-struct-definition.patch
deleted file mode 100644
index ca7f658553..0000000000
--- a/package/can-utils/0001-Include-time.h-for-timespec-struct-definition.patch
+++ /dev/null
@@ -1,28 +0,0 @@
-From 2b8c7c5f4b71726806de0d718c4c56eeba2c7332 Mon Sep 17 00:00:00 2001
-From: Khem Raj <raj.khem@gmail.com>
-Date: Thu, 13 Feb 2025 22:14:47 -0800
-Subject: [PATCH] Include time.h for timespec struct definition
-
-Fixes
-git/isobusfs/../libj1939.h:33:18: error: field has incomplete type 'struct timespec'
-   33 |         struct timespec next_send_time;
-      |                         ^
-Signed-off-by: Khem Raj <raj.khem@gmail.com>
-Signed-off-by: Marcus Hoffmann <buildroot@bubu1.eu>
-Upstream: https://github.com/linux-can/can-utils/commit/2b8c7c5f4b71726806de0d718c4c56eeba2c7332
----
- libj1939.h | 1 +
- 1 file changed, 1 insertion(+)
-
-diff --git a/libj1939.h b/libj1939.h
-index 44393a2a..7c19f43e 100644
---- a/libj1939.h
-+++ b/libj1939.h
-@@ -17,6 +17,7 @@
- #include <linux/can/j1939.h>
- #include <stdbool.h>
- #include <stdint.h>
-+#include <time.h>
- #include <sys/socket.h>
- 
- #ifndef J1939_LIB_H
diff --git a/package/can-utils/0002-CMakeLists.txt-add-an-option-to-control-shared-libra.patch b/package/can-utils/0002-CMakeLists.txt-add-an-option-to-control-shared-libra.patch
deleted file mode 100644
index 390ffa50e6..0000000000
--- a/package/can-utils/0002-CMakeLists.txt-add-an-option-to-control-shared-libra.patch
+++ /dev/null
@@ -1,37 +0,0 @@
-From 59716ea66203b4d5f70dd0e41fe6f9661f8ad686 Mon Sep 17 00:00:00 2001
-From: Yegor Yefremov <yegorslists@googlemail.com>
-Date: Wed, 12 Mar 2025 10:27:48 +0100
-Subject: [PATCH] CMakeLists.txt: add an option to control shared library
- creation
-
-Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
-Signed-off-by: Marcus Hoffmann <marcus.hoffmann@othermo.de>
-Upstream: Backported from https://github.com/linux-can/can-utils/commit/a904183b4e65a6d982db3d12ad9d0a9a883edc1d
----
- CMakeLists.txt | 3 ++-
- 1 file changed, 2 insertions(+), 1 deletion(-)
-
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 01f90f9..318a236 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -14,6 +14,7 @@ endif()
- 
- # Add an option to enable treating warnings as errors
- option(ENABLE_WERROR "Treat all compiler warnings as errors" OFF)
-+option(BUILD_SHARED_LIBS "Build shared libraries" ON)
- 
- if(ENABLE_WERROR)
-   add_compile_options(-Werror)
-@@ -114,7 +115,7 @@ if(NOT ANDROID)
-     PRIVATE can
-   )
- 
--  add_library(isobusfs SHARED
-+  add_library(isobusfs
-     isobusfs/isobusfs_cmn.c
-     isobusfs/isobusfs_cmn_dh.c
-   )
--- 
-2.43.0
-
diff --git a/package/can-utils/can-utils.hash b/package/can-utils/can-utils.hash
index 1112e47448..25eca0f38d 100644
--- a/package/can-utils/can-utils.hash
+++ b/package/can-utils/can-utils.hash
@@ -1,4 +1,4 @@
 # Locally computed
-sha256  88b30feace372c4a61e6adb2534791c0cfba6123ebcca7f59bbb76580d4a6915  can-utils-2025.01.tar.gz
+sha256  cc43b12d38aeecf1523a81072194bad756cba1fe916a6f388c13bca7f0d1c65e  can-utils-2026.12.tar.gz
 sha256  c3dc748f5e725cf5ed89784fe78e4ff1b05d309bf1e7ade4c572e8fde1b8406c  LICENSES/BSD-3-Clause
 sha256  995a31f60a9ddb4c609214cc7d17ca94cc3cbc7f37e1e64dba81e7f8ea9d4f91  LICENSES/GPL-2.0-only.txt
diff --git a/package/can-utils/can-utils.mk b/package/can-utils/can-utils.mk
index fc5170ed9d..cd0b7f867c 100644
--- a/package/can-utils/can-utils.mk
+++ b/package/can-utils/can-utils.mk
@@ -4,9 +4,17 @@
 #
 ################################################################################
 
-CAN_UTILS_VERSION = 2025.01
+CAN_UTILS_VERSION = 2026.12
 CAN_UTILS_SITE = $(call github,linux-can,can-utils,v$(CAN_UTILS_VERSION))
 CAN_UTILS_LICENSE = BSD-3-Clause or GPL-2.0
 CAN_UTILS_LICENSE_FILES = LICENSES/BSD-3-Clause LICENSES/GPL-2.0-only.txt
+CAN_UTILS_DEPENDENCIES = host-pkgconf
+
+ifeq ($(BR2_PACKAGE_GPSD),y)
+CAN_UTILS_DEPENDENCIES += gpsd
+CAN_UTILS_CONF_OPTS += -DENABLE_GPS=ON
+else
+CAN_UTILS_CONF_OPTS += -DENABLE_GPS=OFF
+endif
 
 $(eval $(cmake-package))
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
