Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D828F606A31F
	for <buildroot@archiver.kernel.org>; Mon, 14 Dec 2026 18:16:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=GA6zSLNO;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=jiRdQmol
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id AD1F84069A;
	Mon, 14 Dec 2026 18:16:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KJ4M8MRj8Smp; Mon, 14 Dec 2026 18:16:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org ABC9940682
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797272190;
	b=kZcuA8VgqJphM152u3PnNi8aSuofi/d3FRrDq9ACD9aLU+TKXef90gkCV5FCSyCdgY+j
	 1MfRUKnqHGPPTMKZ7kROUPaes7/pzUMIAjWxhOWOlQkAjgv0IvfbMZzLXGsFezVangCWC
	 eV7/AL97eSl89Jvg3lqUVpY/tFQa4pkrS4zw/jksP+kQqBqldYyML8xy+K1uR+kQhkMsQ
	 rYDBSjb9HdoPsGsno2ttxJCnv/1mPOS9KKDk8C2BK4I17yUgneHd4fhhaLyKD+2BM/Yus
	 YLGKirDIZTsHRXeoJgvUZriYyEZEZzu7drc574qtHsOnahPcJRLmD0hwKzBmUrOp+Og==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797272190;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=bpdCVTPad5seTZnC9YLGzjMCgArclARUZgDvKMBgjjE=;
	b=ss/O4WSgR6zfIDJKiC0Jajpy1hkclzEzSMGBB4qzUGmnHfhNuk/bcRfBEm4pfLKbQ+NO
	 HuVC3SKBC8Yi4cNQBJ+2mH9hKgmTpf/VdDINNRyeKPM6Ph+c8jszJHR0FQM4SWABtJcfV
	 B7oGZThLnbItCaTtn+SJRsLBkxPw2T7WxIJvrZS98nSAqwHMcVL/ddyuVxvj7PZ5nXW2H
	 CmcUfW8csprJVBu3XYlKAcNEzZHPMsze81EzFkqHYoiyq4VzZMl5qx52h/JJrmHRQe5wZ
	 e5wcaEcfwnKpZ1+Pmf4XE3ap+s1jsg2gJSsUA1oObKbqoAH6lIkXIZdswgZoMKux1Zw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797272190;
	bh=bpdCVTPad5seTZnC9YLGzjMCgArclARUZgDvKMBgjjE=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=GA6zSLNORwYog+rYEKq89eb4j9DbQmWhQPEZLiLwyysQ+3CE5LbNvc1omDiESfhw/
	 T5c/6JLOz64Inp4NIC8QvxSNNLVk+YnoC8kwPpEScFo6PafxrC/wg2XidxI76+qq2/
	 O3/jFYnusVnRpTje8e14+8LY2yEZjUoaLvhDtSCdhRH22VBiRL6Rt2nprpjyQC1ADO
	 LG+q4FJ/cTS6Hyn8p3DyZ6AxdoQlF/Z2dKGrj/NO6fXiiMP8V3JUKhhyrv63eXMBgt
	 C1Cz2FBr9+/vEcXOYoAZWs5I/zn9nmX89yWFbTQqzLGL1B0aP23w+I6VukfNS5mY2r
	 NhigQlzvJNSvA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id ABC9940682;
	Mon, 14 Dec 2026 18:16:30 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 89378D7
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 18:16:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6FDF680E01
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 18:16:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id C-23OjegLLMG for <buildroot@buildroot.org>;
 Mon, 14 Dec 2026 18:16:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1A8D280D2D
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::433"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::433; helo=mail-wr1-x433.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=jiRdQmol
Received: from mail-wr1-x433.google.com (mail-wr1-x433.google.com
 [IPv6:2a00:1450:4864:20::433])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1A8D280D2D
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 18:16:27 +0000 (UTC)
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-4c84abcb549so2724841f8f.1
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 10:16:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1797272186; x=1797876986;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=9IsGhDk9HbxKsTK1vpVYXRUh0l9tnMGYpPoJtmbUBW4=;
 b=jiRdQmol5ekBcB7sqfmbZuJO9ub9f+cODN13ILj/+OkdrW+orjkS7M6KmXbfmc6MVh
 aM8Ze/wI7/R57e/wns9OMp9VZVF5Ig3m9huQsw9JWdi3zAuNjK63vxPqQo3xjvfqJO2R
 qMgtktOdIwqZadCjsB9LkNk5ndQBtKAE4FC9Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797272186; x=1797876986;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9IsGhDk9HbxKsTK1vpVYXRUh0l9tnMGYpPoJtmbUBW4=;
 b=ONCGoayRqEAgow9V0AiCQlaiJrqA0Erlq6z/piv1Y6N30pBUo6DZa98WfWwgQJoIXn
 7OAhv+zagdIqj5sSP8uF6TlOMwADQPUAf5asHTvJyiP15iruJoTQQHg8xQ8jbqOc6V5N
 kBRTDJKam7ZwNpXLMN98WfB77tbcfdK21foOPKGdhNMCG3zu7RgZFEwqAy5nz4Mi0tjF
 EfnPCXAk0UvnuABLL1su2snL3C3Kmh7rnKdzuXOvNnuK9dO/KaK2dpyVPpux/kckHEsG
 yGQZzmJLf8yWdA1q3ajsOHcqaR4s3qgLp0enbOs9JqgmsGvBSMDVshzl+AOhR2C7eAeE
 cWsw==
X-Gm-Message-State: AB4q+uHZdFHGQrl2Fr4TVWkuRCoCdk2bmSMGdWqqNlJy8eDhiVus+do9
 NZwg1Qe8UXFQMfueBso9u7MYhX16rTsWAuso1WMTT+ZAIirNj3nL9AkaUjDCRdlg8Xc8Cfz30Xk
 MlGnT
X-Gm-Gg: AZFdTZf2jbM6gPFx6qz+ZQm66hJv8rqNBPi4epOvcAISS+y//g36RpMCjt952JzTE/8
 y1B1l4C6IQWzsc6WkEb5DLwLC2J0Nm3NfmTItPxAGq+j0k7/CLlcd6N4REgXRatoH3VihHpSp2f
 fpoDOm9Wxx/V1344pldXkCaPtRRu/OOVNyQe2y0JU2UpSfMJ+TNbVKsgXYYfTz52gL46dr/GwrS
 4JojUYHto5v1RAGn1Mx5ioMVu4nbiHpt9T256zzddBlb+SJ2ToQGu3QJjfIQznvtMNmoFobfsjV
 sl831dLEun7R188gFiyyf/r5Jmq7064OQt7wYcOiRhInqaK/uTtwmdDPb1/bUI2OWlmi0WZM8BI
 eYUMp8C7gDssGT3N3ryR8U5867uU75olB/6qWfQtIskzaq6Khe7U4bXdt7ipywZXzEGTcKIGNMo
 5UUHIo+LbfvCkDE91HQUpmQzYF+Yko3xspUkfbyk1xbPKRhJLnqpixwJydnCy5d8CsdE/2CAWqH
 LZb+8yvy2+8/UEXNgsD0twnE5DlUnJSLKTMipd+BE5zW8GW0J6Sug10ZNr/PMjITWPleXc3uvkt
 6E1gTZxzj0ioG9XYGB2wupG4WxKH+gLEh590n0/hCYLcBIyTQ0hklQ5e1goAyRuqkm8RX6Igb+t
 DkkRY2FstA4spyUHDu6gri7WWVtacYKfyXRQC+QfmUo0GUVPpwIU5luYYnwfU1AU/mLNxiC1OAW
 tfo5XIQf+e4vqYuiY0oNL3D5X5z0X2OzDdPRWWDcHqTBT6+vX1Hg==
X-Received: by 2002:a5d:5e90:0:b0:4a5:ba8b:e00e with SMTP id
 ffacd0b85a97d-4e4e6d753a7mr12926955f8f.45.1797272185812; 
 Mon, 14 Dec 2026 10:16:25 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-82-88-50-146.business.telecomitalia.it. [82.88.50.146])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64c209450sm11569969f8f.17.2026.12.14.10.16.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 10:16:25 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 linux-amarula@amarulasolutions.com
Date: Mon, 14 Dec 2026 19:16:19 +0100
Message-ID: <20261214181619.949942-1-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 1/1] package/pocketpy: bump to version 2.2.1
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
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Packaging changes:

- pocketpy now requires CMake 3.20 [1], so select
  BR2_HOST_CMAKE_AT_LEAST_3_20.
- The math functions are now built from sources derived from
  OpenLibm [2], whose notices are collected in
  3rd/openlibm/LICENSE.txt. Add this file to the license files and
  BSD-2-Clause and SunPro to the licenses.
- The math code needs binary64 evaluation, so on 32-bit x86 the
  build system passes -msse2 -mfpmath=sse to the compiler [3]. Add
  a dependency on SSE2 on i386 and propagate it to canopenterm,
  which selects pocketpy.

Release notes:
https://github.com/pocketpy/pocketpy/releases/tag/v2.2.1

[1] https://github.com/pocketpy/pocketpy/commit/4a64b56f12cd2ac8bc884a48d6c3ec50971e9113
[2] https://github.com/pocketpy/pocketpy/commit/c036e638cdee5f837c5b4b8a4beb76f726ae59b4
[3] https://github.com/pocketpy/pocketpy/commit/ad177b0f5532f95352968f90319acb3ceca7cce2

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---
 package/canopenterm/Config.in  | 2 ++
 package/pocketpy/Config.in     | 2 ++
 package/pocketpy/pocketpy.hash | 3 ++-
 package/pocketpy/pocketpy.mk   | 6 +++---
 4 files changed, 9 insertions(+), 4 deletions(-)

diff --git a/package/canopenterm/Config.in b/package/canopenterm/Config.in
index 9eedf9a6e585..78962252186b 100644
--- a/package/canopenterm/Config.in
+++ b/package/canopenterm/Config.in
@@ -1,6 +1,7 @@
 config BR2_PACKAGE_CANOPENTERM
 	bool "canopenterm"
 	depends on BR2_PACKAGE_SDL3_ARCH_SUPPORTS # sdl3
+	depends on !(BR2_i386 && !BR2_X86_CPU_HAS_SSE2) # pocketpy
 	depends on BR2_INSTALL_LIBSTDCPP # pocketpy
 	depends on BR2_PACKAGE_LUA
 	depends on BR2_TOOLCHAIN_HAS_THREADS # sdl3
@@ -22,6 +23,7 @@ config BR2_PACKAGE_CANOPENTERM
 
 comment "canopenterm needs a toolchain w/ C++, threads, wchar, dynamic library"
 	depends on BR2_PACKAGE_SDL3_ARCH_SUPPORTS
+	depends on !(BR2_i386 && !BR2_X86_CPU_HAS_SSE2)
 	depends on BR2_PACKAGE_LUA
 	depends on !BR2_INSTALL_LIBSTDCPP || !BR2_TOOLCHAIN_HAS_THREADS \
 		|| !BR2_USE_WCHAR || BR2_STATIC_LIBS
diff --git a/package/pocketpy/Config.in b/package/pocketpy/Config.in
index b0bd0cafe008..b972348dbbae 100644
--- a/package/pocketpy/Config.in
+++ b/package/pocketpy/Config.in
@@ -1,7 +1,9 @@
 config BR2_PACKAGE_POCKETPY
 	bool "pocketpy"
 	depends on BR2_INSTALL_LIBSTDCPP
+	depends on !(BR2_i386 && !BR2_X86_CPU_HAS_SSE2)
 	depends on !BR2_STATIC_LIBS # dlfcn.h
+	select BR2_HOST_CMAKE_AT_LEAST_3_20
 	help
 	  pocketpy is a portable Python 3.x interpreter,
 	  written in C11.
diff --git a/package/pocketpy/pocketpy.hash b/package/pocketpy/pocketpy.hash
index 0c36fc770021..ad07aa66608f 100644
--- a/package/pocketpy/pocketpy.hash
+++ b/package/pocketpy/pocketpy.hash
@@ -1,3 +1,4 @@
 # locally computed
-sha256  c67cb6a1422abe26114219d2e58441cbb3625bae6b25901d5b7f6f46b23ae8b3  pocketpy-2.2.0.tar.gz
+sha256  077a6df5d9adc5bdcb1f1f59f9e5910ee2d1b16ab62816f58b1d152baaa20287  pocketpy-2.2.1.tar.gz
 sha256  5ad14c41f26ed1b8c9a0039ae566bc7ce00277aec1634220eae5db2bb8fc54ef  LICENSE
+sha256  5cc919caf66a4eaf08856ab24d71b82e3519e9130b0c2bc11daa77abd7ae631d  3rd/openlibm/LICENSE.txt
diff --git a/package/pocketpy/pocketpy.mk b/package/pocketpy/pocketpy.mk
index 4d096686e9f5..8b4d9da1306d 100644
--- a/package/pocketpy/pocketpy.mk
+++ b/package/pocketpy/pocketpy.mk
@@ -4,10 +4,10 @@
 #
 ################################################################################
 
-POCKETPY_VERSION = 2.2.0
+POCKETPY_VERSION = 2.2.1
 POCKETPY_SITE = $(call github,pocketpy,pocketpy,v$(POCKETPY_VERSION))
-POCKETPY_LICENSE = MIT
-POCKETPY_LICENSE_FILES = LICENSE
+POCKETPY_LICENSE = MIT, BSD-2-Clause, SunPro
+POCKETPY_LICENSE_FILES = LICENSE 3rd/openlibm/LICENSE.txt
 POCKETPY_INSTALL_STAGING = YES
 
 POCKETPY_CONF_OPTS = -DPK_BUILD_SHARED_LIB=ON
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
