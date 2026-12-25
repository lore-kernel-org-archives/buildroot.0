Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2564A606A320
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 16:03:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=BHYz6bKL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=GuGdj9Iv
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DB18E60657;
	Fri, 25 Dec 2026 16:03:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WHJXpsFxgLUe; Fri, 25 Dec 2026 16:03:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org EA0F160614
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798214597;
	b=H+2oBalDsUT10PvtkHAbn4xynVDUvkxzTQW+rIm3ByYWVKAXeKJZjOaNtOmAdc/6X+Zq
	 wbtjZ7ypnE62hGI8cc402a6LGjwLSrviVg8McqcfmCTbME4pEmqJIZmV7TV4mUZ+zZdKH
	 mZDbSV4oVhVl4cg6xpQAICsS0LABYpwmMpG2bVcxfog23mwQ0gNGFDIMv9EB7JzOmw1Hh
	 3uEcqXMUchVZMYuss4S8VKKPFTzj3KG87ABAPREGgvBJ6408ARdn/XdSoJg7WaefSK39w
	 VWHZ0y+ddFhBtEmLKMoj2KxPcxbgX4bWZByR5DO4wvjAncLWO/xuQiJQMeTqmZrDM/w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798214597;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=sBiOSj94/SDVVjJli/j33iYO4WbtN2s8o86WdOeS1r0=;
	b=c+h5eca8UT5wv0xA88SeMh/ta+wO5D1vrgDy9a1P+8Onh8R15flz90bmJOfLH4dbaLwt
	 nje82oyvJjbvGZhAnREYs1f8TGbYdTl+v8qqkwnn2hD7yMW8MmtPMFHQO4HMaOMEr327L
	 09vuVxl2/m4AtT7L6jPrXl++Nhg7l7w3fw/IjWwvaZJ1baXGotaS7f/jJHysuEHWJh54L
	 Ilf5H7qDIeZzszxM8SsSCbTCeqr9QOcq8+XI5U+1Kl123Uvo39IRcPsFtnHSYcnsjZA3z
	 JfNqavqyROJEVhm83N/a1VFNmIN5N9OUB+WLcPiG5q8UGBxcN2nwk7n8ogJN1jTD2LQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798214597;
	bh=sBiOSj94/SDVVjJli/j33iYO4WbtN2s8o86WdOeS1r0=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=BHYz6bKLpTEvUZRAMQDQv9TBrSzOg/aw44PTCHE9hSVSdOUnciAnjUQXiZZmdAddt
	 Nhqgr+ibUOSxlsgVI39H9zf1q9Ly3fLlbykIrCa7g6/yAvoNKyf5zUiz7lAZZCrSIg
	 BwGd6tJ2QlCp65jCGXaUmx+ybwPoap0vSMOO6x13YpCczKUhkzX3U3s1Dl9vEO2dPv
	 mGdQ4jhAk90qO5xstuTb95dL2859aRz5OLEjOCrSQXD0Vcc+2YoMuP0LlLnv5VAnGY
	 rRSLz/xKZnWi/+6WpWQBcLyUivNpKEXImBo67rWON1uItBv+BJZaGw6kAyrl4eYXG3
	 xm6yn/fjfWsKQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id EA0F160614;
	Fri, 25 Dec 2026 16:03:16 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id C62BD6C
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:03:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id AC89E80C12
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:03:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tMi8Tsb4bjMY for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 16:03:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org C4A8980A9A
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.218
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.218;
 helo=smtpcmd01-sp1.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=GuGdj9Iv
Received: from smtpcmd01-sp1.aruba.it (smtpcmd01-sp1.aruba.it [62.149.158.218])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C4A8980A9A
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:03:12 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id h7l8xra3ZLOpzh7l8xrDtL; Fri, 25 Dec 2026 17:03:11 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798214591; bh=5QeOWrl4fIGB/sfK640TSJc3RHaiPHxKrKJVrMNF0uo=;
 h=From:Subject:To:Date:MIME-Version:Content-Type;
 b=GuGdj9IvlLpkbDbM4sXV3iOcl40RQwyhtr/4OHEDeGqAerSvQB6hIrOW2khhFZNV5
 E3ovXsSF9c0CmLiA9jSyxV1e4JjCwZMT0oTFrMUk87CdGNRvQwHtvaRaITTTeSJAWO
 an5aImj0VHyjKvzlX4nzdwrbKCkxAplusjjjkN7iq3RFt4N7/A41+3b9/DzKYyqC0P
 /quldjc+rgSGtyilMcmBI5j5dW/LidiyVQYP6uGOjSYV2MzP18ik0nbxPdEYjn1avu
 e+OSjpi3IIZxp5EXtnvJ9rdY7vXmAumhg83/zyif5iKRbOuY82WE4y2CM7yxOLNkkQ
 UWsEl5IohnbUw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Fri, 25 Dec 2026 17:03:10 +0100
Message-ID: <179821459089.2182616.11078385478627532297.br-v2-1@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfNWcqrDP7Qz0w10TE9GfYSqN27jUICuGFpum/1Kb5IQy/QgCuMxqpkH5LyaUW+g7EwN/U22JekBKQ1Xmy0hUJa+5ST7im5rp+U2wO08PhKAxg7cOFAa6
 AByWVgs5MsDho7GYchJKPZBfXoutInMX3wERlJPrGrDAid/RPL1Gk8jtdb39K2fTTgBPbVPOv/DjozIFovVsD3f6nMhN5VagsLec2O3Pc12pqluCEH0B0Cdx
 7ntOIYNyGHgx169GhIl7mPIHtqKLfW0rDjhoHxNZK2H7CBe3LlwJH8FGjamehQS4
Subject: [Buildroot] [PATCH v2] package/trinity: fix x86-64 build without
 optimization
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With BR2_OPTIMIZE_0, GCC uses %rbp as the frame pointer. The 32-bit
syscall wrapper needs the same register for its sixth argument, so
GCC rejects the inline assembly.

Allow GCC to omit the frame pointer only for syscall.o on x86-64.
Upstream has since moved the wrapper to dispatch/syscall-exec.c.

The same source is used on 2025.02.x and 2026.02.x.

Fixes:
https://autobuild.buildroot.org/results/fcaa2bec4d4d47d3fa730f6330759c2ac97f29c7

Fixes: 092a4955cea8 ("trinity: bump to version 1.8")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Changes in v2:
- Fix the upstream Makefile instead of changing CFLAGS in trinity.mk.
  The affected object is syscall.o in the version packaged here.
- Correct the Fixes tag. Version 1.7 still appended -O2 to CFLAGS.

Tested on x86-64 with BR2_OPTIMIZE_0 on master and 2025.02.x. Both
failed in syscall32 before the patch and now build and install.

 ...-frame-pointer-for-the-x86-64-compat.patch | 43 +++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 package/trinity/0001-build-omit-the-frame-pointer-for-the-x86-64-compat.patch

diff --git a/package/trinity/0001-build-omit-the-frame-pointer-for-the-x86-64-compat.patch b/package/trinity/0001-build-omit-the-frame-pointer-for-the-x86-64-compat.patch
new file mode 100644
index 0000000000..fc15c7c9b0
--- /dev/null
+++ b/package/trinity/0001-build-omit-the-frame-pointer-for-the-x86-64-compat.patch
@@ -0,0 +1,43 @@
+From dd70f9c718814b1390ac44d2ea9645229eb01fc3 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Fri, 25 Dec 2026 16:49:35 +0100
+Subject: [PATCH] build: omit the frame pointer for the x86-64 compat syscall
+ wrapper
+
+With CFLAGS=-O0, GCC reserves %rbp for the frame pointer and rejects
+the clobber in DO_32_SYSCALL:
+
+  error: bp cannot be used in 'asm' here
+
+Allow GCC to use %rbp for the sixth argument when compiling
+syscall.o. Leave the other objects and architectures alone.
+
+[Giulio: use syscall.o as this version predates the split into
+dispatch/syscall-exec.c.]
+
+Fixes: 85e96c85f3ab ("support user CFLAGS in Makefiles")
+Upstream: https://github.com/kernelslacker/trinity/pull/66
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ Makefile | 5 +++++
+ 1 file changed, 5 insertions(+)
+
+diff --git a/Makefile b/Makefile
+index 88520a9..507b517 100644
+--- a/Makefile
++++ b/Makefile
+@@ -109,6 +109,11 @@ trinity: test $(OBJS) $(HEADERS)
+ 
+ df = $(DEPDIR)/$(*D)/$(*F)
+ 
++# The x86-64 compat syscall wrapper needs %rbp for the sixth argument.
++ifneq ($(filter x86_64%,$(MACHINE)),)
++syscall.o: private CFLAGS += -fomit-frame-pointer
++endif
++
+ %.o : %.c | $(VERSION_H)
+ 	$(QUIET_CC)$(CC) $(CFLAGS) -o $@ -c $<
+ 	@mkdir -p $(DEPDIR)/$(*D)
+-- 
+2.47.3
+
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
