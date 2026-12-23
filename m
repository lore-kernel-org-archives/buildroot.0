Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04F7B606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 06:44:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Jy/cQBAr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JHr8LSA+
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C7FB2409E2;
	Wed, 23 Dec 2026 06:44:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9sCha7dr5ZWK; Wed, 23 Dec 2026 06:44:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AE81340528
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798008293;
	b=PM5hT4m6YX+r+om7/Z0VQol8gKKpcu57LpjT7SP2waq0F+XZmzafbjGgfo3LYH1dm/DG
	 sF6ktDu8EvS32MLM5zsmq7hZ+Wp9O41YTBVLJYA1VGVSU7MU+RDvW14hgnnYbQ5a3rtQP
	 plXCrDrZh3xONgDUMBXyWOaH8uLoAliisplA0t3IamVOQ6jY5OIAtCB2ReIK3cIjFT+vT
	 MsMSyppuCnT1Zk2LF7QVZGpD+RD133cl/Kcun9u8xzDR+v6iM1zrYwlAVUNjimGUuVi1B
	 1+UaM9qmjfVK8Jeaim8B6fr5tmDy/Rk82OeWbObuuIvolQos8VvokLg8tLz5N+KpmbQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798008293;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=kZjPdhd18P97U2wyG0n7O68AxJgR78RAfbgNfD0VokY=;
	b=jouuqwUFfSII2AanvGJ7TAAsbAqA2fhCYkuSF7dC4eoXRab3BOuIt7Kicox9/JRPqdbe
	 GdOs+EKjNvbjnR0W+RPW8/vz+hPaczJNvQ27Je0OEsc0+9cfBJ1TCgFfLvEMP1mbbaZl7
	 Yt5p3VdAkRYGDRgDI8STTaqLbIIn8JXy3mq/dVIiJk3Fz0fpVwhWVadEGFtmXOH8moA/4
	 3EpLGEYH0lBsfpN+LXqV5CCOHijcabBlpiGqO2OdICwz9jsKaDRhLoYfErVZMLUjHQMud
	 zt8HsMnKEghjxLcs74+lBJQzwuqrkfEIYYlEcKqXGYwCk/4CpnAUWww3QFp0iR1Eq3g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JHr8LSA+;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798008293;
	bh=kZjPdhd18P97U2wyG0n7O68AxJgR78RAfbgNfD0VokY=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Jy/cQBArwGN6EfdogJI8jTlYzHnOVF5Ub0XhwnpfUyBsgkXL7U7w4p+T4lQ6jiH/Z
	 sDlevm97qh/grm6P5omjYIdLyGtXf2PVs38IvU0kmUvPPWCErTDGgJKdZIxuyU/Gb5
	 WPiQjPiCjdsk4Mr9FrGvSsuB4ld2wIZItjWMbDfC/Mm/8Ag0eECh/0VyTkF/9EQfPJ
	 K8ddpNpSTvnv2FewHZ8EV1YjsWbNdZ46/5AiyjbiqF1cYFkQ5E/CGWSKYpKx++Ay17
	 VCdrB8Vp5AV0EQrZUIjckXSbY6Qv4ABeRO/wtPQQhjcR+6+levK7JQxQOdGpXLoFcR
	 y/wduf3KQ9EOA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AE81340528;
	Wed, 23 Dec 2026 06:44:53 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 534956C
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 06:44:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 44ABC409E2
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 06:44:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fGxKp676cGba for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 06:44:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 00C0440A89
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::122c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::122c; helo=mail-dl1-x122c.google.com;
 envelope-from=chakrabortyshubham66@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=JHr8LSA+
Received: from mail-dl1-x122c.google.com (mail-dl1-x122c.google.com
 [IPv6:2607:f8b0:4864:20::122c])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 00C0440A89
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 06:44:50 +0000 (UTC)
Received: by mail-dl1-x122c.google.com with SMTP id
 a92af1059eb24-1c00498b961so2552068c88.0
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:44:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798008289; x=1798613089; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9bsSqQdRlzeeRhuO4XYF17tV/QJmxDFA+qeBsJk59J8=;
 b=JHr8LSA+kJvRBZLhCgIqbN6TW2SOZ9Yu6bR5jqAoTQGTCNBYkikuoFZ6pGhOEjHI88
 PuBAs8QYnR6xhdHMIrhNfNxt+DYMK0ZhHQasuzbl7NKjmjKeaWMqEBVy+KvFfAWlIvKr
 4yH37ijij2qSxA8JVLMS7ykOdX0a06Rgujl5aA4VJ8T1Tyrmkcvm8zVlJS8+vVW+h5Oz
 DxYw84ZJaiqWyITxlDLlFkrqZIfq2WDP2T2mlz6zqR3IzP3y7GIOlulvhEV28MJVkMJG
 Y15wgcnRz5E1pTdxOAUKzq6mvQnhz9Cr74CUcn+rnMsgBuvyvyRwn3/KtBV01k+d0Die
 A5oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798008289; x=1798613089;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=9bsSqQdRlzeeRhuO4XYF17tV/QJmxDFA+qeBsJk59J8=;
 b=fjJe67PbM/q9KiLOsm9P+1TRr7hMqei2ueUbS75NWEeA+a7gZiIxxq7I0Ro8Emi2mS
 QpP0wL11/+mjJ8rEP5h7mxVkIqo0mb8WBGY7hNqNS6ojauCqNGgF+wI6ZcwABhEXGahi
 Yub8JW6r7l6A3W00aEwM027W92NpxJINuhS9sjbV1JU26TKivTEFP0FkWAGEYoidPEes
 q7JmH0orACKxx9kKjqZ1E00avH3jSd7814zBJPGfu8RVz1yQ1Roq/8u5FmjJwl5JGmjl
 EzDM2Io20PiGUeic3hwWCByI0HPKZyeCNgs5BSWtC5vkQ8AeOA6lQ87pYk7g1K0OAREn
 wQ0g==
X-Gm-Message-State: AB4q+uFD7zs+hiTBYQHjGEH/SgKj+h6MpXQvKgBSMYad36feLsH0n7HL
 MHBGSjtmUE3as3/uWadN0KQHEV0KOleXX1SXsri4cmyjVIQZwcAYaT1qPgNRQw==
X-Gm-Gg: AZFdTZcPmIxeeytlMorB0JjHIbpghzBApIbFkWHolSVWOKw4G/6kuCYWFAWb/ipc8Vt
 Z5KQQo5n8TzMODUWr5zqxdIQEYsIGFN+1edWYesphVnFbHgdrDDmgP3QoQfDTYvgJoCE1ZaCqsd
 KSFryf+7S6YdJMyD9uJyMaSQws2dio+rTZxZ2MOJVAcT7Rp6uO5XNjDDE+j5v2Euaaa7Vvf/jJR
 1aUimwDm8mDkmjDvWkPTDeDV8ZjiEK2h6bDrkwIaVeHAR0voZCFndt8RJ1Ez3d6d9L2OTlFy8FP
 hbuM8HgEpYx/af5aVcXofXHaDuew6pYTQYUHCm/v7BSDLhr82nxErkWZocg27iizEf3T74HWov+
 kwW1yfuWWvHwrj+Se5piuh7ehlRcK9dB5nPBupThji307NXBCuflKbWk0hcoKH1y/A4Lq7ycGso
 skznQYO5RtbKqv62sDPo1SskkkjLG3eTET8f0TVKvMrYUzLsv+TDAF+Nbi6fcYCDMZspE06b+c/
 r77d96UWfT7mIRneGleiZfgeuas+yXXUsFnTTbXP/WlEL8mTIEpf6lwAj70pxY0IUnLnMk1NXYS
 oQF4HWMwaKnjiJQm//JIBvBuRjlq8Vb4rkGT3mwcgLm8V5O4zs1ijNbQMWisZyauw0RWplyhSxC
 BHFsQ5kPwNluMvAylqdwjCDqX7kE20g==
X-Received: by 2002:a05:693c:37ca:b0:38a:91d3:194d with SMTP id
 5a478bee46e88-38b2785a78dmr6526345eec.9.1798008289378; 
 Tue, 22 Dec 2026 22:44:49 -0800 (PST)
Received: from fedora.taildae27b.ts.net
 ([2409:40e4:1a:75ce:6823:84c8:16d0:5938])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d047cd103sm8035901eec.0.2026.12.22.22.44.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 22:44:49 -0800 (PST)
From: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Shubham Chakraborty <chakrabortyshubham66@gmail.com>
Date: Wed, 23 Dec 2026 12:14:43 +0530
Message-ID: <20261223064444.1010813-1-chakrabortyshubham66@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260404114315.206532-1-chakrabortyshubham66@gmail.com>
References: <20260404114315.206532-1-chakrabortyshubham66@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2] package/whisper-cpp: new package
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
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Added whisper.cpp 1.7.4, a C/C++ port of OpenAI's Whisper automatic
speech recognition model built on ggml.

Followed the same layout and toolchain constraints as
package/llama-cpp (shared ggml codebase, libexecinfo on uClibc-ng,
optional tools and Vulkan support).

https://github.com/ggml-org/whisper.cpp

Tested using:
 utils/test-pkg -p whisper-cpp
 (Result: 6 builds, 3 skipped, 0 build failed)

Signed-off-by: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
---
Changes v1 -> v2:
  - Switched WHISPER_CPP_SITE to
    $(call github,ggml-org,whisper.cpp,v$(WHISPER_CPP_VERSION)),
    changed WHISPER_CPP_VERSION to 1.7.4, and removed
    WHISPER_CPP_SOURCE to fix the HTTP 404 download URL.
  - Updated whisper-cpp.hash to whisper-cpp-1.7.4.tar.gz and dropped
    the redundant "# License" comment line.
  - Added depends on BR2_PACKAGE_WHISPER_CPP_ARCH_SUPPORTS to both
    comments in package/whisper-cpp/Config.in.
  - Updated the .mk banner comment from "# whisper.cpp" to
    "# whisper-cpp".
  - Folded package/whisper-cpp/ into my existing single DEVELOPERS
    entry in alphabetical order and added utils/test-pkg results.
---
 DEVELOPERS                           |  1 +
 package/Config.in                    |  1 +
 package/whisper-cpp/Config.in        | 50 +++++++++++++++++++++++
 package/whisper-cpp/whisper-cpp.hash |  3 ++
 package/whisper-cpp/whisper-cpp.mk   | 59 ++++++++++++++++++++++++++++
 5 files changed, 114 insertions(+)
 create mode 100644 package/whisper-cpp/Config.in
 create mode 100644 package/whisper-cpp/whisper-cpp.hash
 create mode 100644 package/whisper-cpp/whisper-cpp.mk

diff --git a/DEVELOPERS b/DEVELOPERS
index 8455abc38a..ea9ce52616 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -3150,6 +3150,7 @@ F:	package/lsof/
 F:	package/pv/
 F:	package/screenfetch/
 F:	package/unrar/
+F:	package/whisper-cpp/
 F:	package/xterm/
 F:	package/zstd/
 
diff --git a/package/Config.in b/package/Config.in
index 2b3afb2d8f..1350a77324 100644
--- a/package/Config.in
+++ b/package/Config.in
@@ -58,6 +58,7 @@ menu "Audio and video applications"
 	source "package/vlc/Config.in"
 	source "package/vorbis-tools/Config.in"
 	source "package/wavpack/Config.in"
+	source "package/whisper-cpp/Config.in"
 	source "package/wireplumber/Config.in"
 	source "package/yavta/Config.in"
 	source "package/ympd/Config.in"
diff --git a/package/whisper-cpp/Config.in b/package/whisper-cpp/Config.in
new file mode 100644
index 0000000000..b0163a6a65
--- /dev/null
+++ b/package/whisper-cpp/Config.in
@@ -0,0 +1,50 @@
+config BR2_PACKAGE_WHISPER_CPP_ARCH_SUPPORTS
+	bool
+	default y
+	depends on !BR2_s390x_z13 # ggml requires z14 or higher
+
+config BR2_PACKAGE_WHISPER_CPP
+	bool "whisper.cpp"
+	depends on BR2_INSTALL_LIBSTDCPP
+	depends on BR2_PACKAGE_WHISPER_CPP_ARCH_SUPPORTS
+	depends on BR2_TOOLCHAIN_HAS_THREADS
+	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_9
+	# whisper.cpp needs libexecinfo when built with uclibc,
+	# and libexecinfo needs dynamic libraries.
+	depends on !BR2_TOOLCHAIN_USES_UCLIBC \
+		|| (BR2_TOOLCHAIN_USES_UCLIBC && !BR2_STATIC_LIBS)
+	depends on BR2_USE_WCHAR
+	select BR2_PACKAGE_LIBEXECINFO if BR2_TOOLCHAIN_USES_UCLIBC
+	help
+	  High-performance inference of OpenAI's Whisper automatic
+	  speech recognition model in C/C++.
+
+	  https://github.com/ggml-org/whisper.cpp
+
+if BR2_PACKAGE_WHISPER_CPP
+
+config BR2_PACKAGE_WHISPER_CPP_TOOLS
+	bool "Enable tools"
+	help
+	  Build and install CLI tools like whisper-cli, whisper-server
+	  and whisper-bench.
+
+config BR2_PACKAGE_WHISPER_CPP_VULKAN
+	bool "Vulkan support"
+	depends on !BR2_ARM_CPU_ARMV5
+	depends on !BR2_STATIC_LIBS # vulkan-loader
+	select BR2_PACKAGE_VULKAN_LOADER
+	help
+	  Enable Vulkan backend for GPU acceleration.
+
+endif
+
+comment "whisper-cpp needs a toolchain w/ C++, wchar, threads, and gcc >= 9"
+	depends on BR2_PACKAGE_WHISPER_CPP_ARCH_SUPPORTS
+	depends on !BR2_INSTALL_LIBSTDCPP || !BR2_USE_WCHAR \
+		|| !BR2_TOOLCHAIN_HAS_THREADS \
+		|| !BR2_TOOLCHAIN_GCC_AT_LEAST_9
+
+comment "whisper-cpp needs a uclibc toolchain w/ dynamic library"
+	depends on BR2_PACKAGE_WHISPER_CPP_ARCH_SUPPORTS
+	depends on BR2_TOOLCHAIN_USES_UCLIBC && BR2_STATIC_LIBS
diff --git a/package/whisper-cpp/whisper-cpp.hash b/package/whisper-cpp/whisper-cpp.hash
new file mode 100644
index 0000000000..206c5c3fd0
--- /dev/null
+++ b/package/whisper-cpp/whisper-cpp.hash
@@ -0,0 +1,3 @@
+# Locally calculated
+sha256  9ce7b33028793fcbf62f81f1fd087af7778dace8772eaba8c43c66bf0c8a3eed  whisper-cpp-1.7.4.tar.gz
+sha256  e562a2ddfaf8280537795ac5ecd34e3012b6582a147ef69ba6a6a5c08c84757d  LICENSE
diff --git a/package/whisper-cpp/whisper-cpp.mk b/package/whisper-cpp/whisper-cpp.mk
new file mode 100644
index 0000000000..51dca7b3f0
--- /dev/null
+++ b/package/whisper-cpp/whisper-cpp.mk
@@ -0,0 +1,59 @@
+################################################################################
+#
+# whisper-cpp
+#
+################################################################################
+
+WHISPER_CPP_VERSION = 1.7.4
+WHISPER_CPP_SITE = $(call github,ggml-org,whisper.cpp,v$(WHISPER_CPP_VERSION))
+WHISPER_CPP_LICENSE = MIT
+WHISPER_CPP_LICENSE_FILES = LICENSE
+WHISPER_CPP_CPE_ID_VENDOR = ggml
+WHISPER_CPP_CPE_ID_PRODUCT = whisper.cpp
+WHISPER_CPP_INSTALL_STAGING = YES
+WHISPER_CPP_CONF_OPTS = \
+	-DWHISPER_BUILD_TESTS=OFF \
+	-DWHISPER_FATAL_WARNINGS=OFF \
+	-DWHISPER_CURL=OFF \
+	-DWHISPER_SDL2=OFF \
+	-DGGML_OPENMP=OFF \
+	-DGGML_OPENCL=OFF \
+	-DGGML_BLAS=OFF
+
+ifeq ($(BR2_PACKAGE_LIBEXECINFO),y)
+WHISPER_CPP_DEPENDENCIES += libexecinfo
+WHISPER_CPP_LDFLAGS += -lexecinfo
+endif
+
+ifeq ($(BR2_TOOLCHAIN_HAS_LIBATOMIC),y)
+WHISPER_CPP_LDFLAGS += -latomic
+endif
+
+WHISPER_CPP_CONF_OPTS += \
+	-DCMAKE_EXE_LINKER_FLAGS="$(WHISPER_CPP_LDFLAGS)" \
+	-DCMAKE_SHARED_LINKER_FLAGS="$(WHISPER_CPP_LDFLAGS)"
+
+ifeq ($(BR2_STATIC_LIBS),y)
+WHISPER_CPP_CONF_OPTS += \
+	-DBUILD_SHARED_LIBS=OFF \
+	-DCMAKE_POSITION_INDEPENDENT_CODE=ON
+endif
+
+ifeq ($(BR2_PACKAGE_WHISPER_CPP_TOOLS),y)
+WHISPER_CPP_CONF_OPTS += \
+	-DWHISPER_BUILD_EXAMPLES=ON \
+	-DWHISPER_BUILD_SERVER=ON
+else
+WHISPER_CPP_CONF_OPTS += \
+	-DWHISPER_BUILD_EXAMPLES=OFF \
+	-DWHISPER_BUILD_SERVER=OFF
+endif
+
+ifeq ($(BR2_PACKAGE_WHISPER_CPP_VULKAN),y)
+WHISPER_CPP_DEPENDENCIES += vulkan-loader
+WHISPER_CPP_CONF_OPTS += -DGGML_VULKAN=ON
+else
+WHISPER_CPP_CONF_OPTS += -DGGML_VULKAN=OFF
+endif
+
+$(eval $(cmake-package))
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
