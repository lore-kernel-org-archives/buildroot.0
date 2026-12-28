Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76E1D606A68A
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 12:33:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=SWKK1y1n;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=JARWApOn
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4C33380B22;
	Mon, 28 Dec 2026 12:33:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2YD6YHnU1z65; Mon, 28 Dec 2026 12:33:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 8356B80BB3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798461180;
	b=QFadIKyMu9enty5UKNL6syNGq/x5nqMuhf3l2ObwmysDg/W8WxBXHfV/SiISfVFXniAn
	 YXL9le92Kmj+M+J6ld0mn4rVCmzxGtinfxYpJJUcrzE3moSpvHettSp5QesK/TPUv7bcr
	 vh/hhHFBl5dvtmJtftsz97sn60nKCgXTMcsVPvHYFDbxyPKTu3Tpsby6N+rlrqvs/YYtb
	 E4hCDIpj1jZRdR2y+Z6kr+2stwZ6R+/mqVUG0MFAJpxRVpYphWEwPFZVX7XH+dxyfomib
	 4eR2pVfR2H6k31939xoybOI7Ide45j3cP66qHpC4qPqugpvD/K7zU3qsFe6GGClSV9A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798461180;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=25opUBoXhGDb7Jc9ouP8KZUDeZkA19qLz5ebQu/cfZA=;
	b=Mjo6dZeXc4mfzr4XrXFWoDKocCdrk1m+UkBykn8GJdLBANxhtLZWTiVwolG5m1wUFA9n
	 wwtzo0j9gLUCg1xexqtrF9v27mciF5cN9/zcM69A+CLf6w1MhCqaguxmSljKHQHmvK5eT
	 HnI8FFWNL86QwRyzuxyuDdBYFHbARBxXbtFaHTxN0qU0ynkURPiHV6zWV1HUn5pbapPZR
	 zKmEDIgJwds4k4VnmF/4F73d5lRDBw9KVz/SlOWrcDZ8MXaQNID9yDoFNKKRgx6ybKuCY
	 gLPkE08H5R8Ug3E0X9mQFH7QvZX16vvm40Wl4bNZ05LhyoDethohUfvivwzHrh7ggRw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798461180;
	bh=25opUBoXhGDb7Jc9ouP8KZUDeZkA19qLz5ebQu/cfZA=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=SWKK1y1nOH2nLpMs2eB7QUuEQyrAc1gCwJYDRuyfOoRaTY5VQeJ7RNgqtMR8ctzCV
	 cpbzmgBm9fM2bWmzWaU42RUEXVsxl1vjPMwmBA+mvxIb7/khQuMudu3u8wwr5BrBuN
	 Cqar3m3kZoCqaOsBAzxf+WplRdyvOfFEVx7GPlhesUzi1JVuFg7+8/inzpf8Fg5oBI
	 27e4xl1cvUXc5qIaw4g2h00vTsNs5iUXq1tTSwJ57tDF890JJMZVb5SUd26F+8Gg4G
	 gLve5F2xC+ShH7hwxA7XajDsANU6Nd4AD/xP1c/2lQymUFfbpCH23ncpuBvRRSnLvK
	 y0jDTTNqhdt4g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8356B80BB3;
	Mon, 28 Dec 2026 12:33:00 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id ABF0043
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 12:32:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 920D8400D6
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 12:32:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GVGhdR3sVDx4 for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 12:32:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 3B5D940081
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32f; helo=mail-wm1-x32f.google.com;
 envelope-from=dario.binacchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=JARWApOn
Received: from mail-wm1-x32f.google.com (mail-wm1-x32f.google.com
 [IPv6:2a00:1450:4864:20::32f])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 3B5D940081
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 12:32:56 +0000 (UTC)
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4bf3a271d7aso3945715e9.3
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 04:32:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798461175; x=1799065975;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=oW9BV02Fz19vXZSCB4dxMWBsmezpwAJsNLqWyQf0oyQ=;
 b=JARWApOnZ7Bp8WH8md6lHgl33CFwanAgAMHHy78IUK/uUCuJt7e1KbRFsje/0aoze9
 lF1U3Dd8D7ncW9dLBrVIVbLgX5d67iXF8yXCSqEZBoipv/75fYUqlqT/gKFdQh2Q7wJn
 V/RBxSvbz25vmzszRztYzvdN9PL68hfC11zJo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798461175; x=1799065975;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=oW9BV02Fz19vXZSCB4dxMWBsmezpwAJsNLqWyQf0oyQ=;
 b=xmKBvc88J88PBQduBzHNKUsXxs1uwzJCiXScybeEwsghAcgyASKyUSxDMBvOiH9WTx
 8YrgdX+QmYSQkOeNt4BciYjCpm6yJll+feih0prrnYaZkJsf7efal8msBMAKNgHGtaka
 ltfWY90pQQwtSePCVFYmFhBCh7aHKBLhLm3sWrvqOeb1BauZ8OpnCKzVWxthT9vLW8KA
 ANpT5XaCNxB6VTlNWEyYLan0L+PSiGhX3VjP/9Aekeo1dORxk4DMpy4Vw2m78xYaFEjX
 ieVap5uOeHMRtYF9L7bf/4lFYO0QACxUFRBuRZDuNdh4OmKp8bWUsXK6f80i+3joRc0t
 oy3A==
X-Gm-Message-State: AB4q+uE34m4yd8zc28pSoaq8IGZk0tpdXFm/JYJjUYE3C7kOgzouWEun
 ORqHAKgBYxI33yVtLREpWpRNtZ/ecSz/mJQ1bdE0eOCoprKNmkagjQagqaAVGY458wgc1QHh4JK
 nIE8QqXQ=
X-Gm-Gg: AZFdTZfAjJ2KQrrYdwygwiPbjb3aUnCBwRSoKBsG0sybelBiZI5TzD4gW0gQPqDL5WZ
 18lIPjXPY6BZiaVe5I8378t0PcM84Od7DPZHggA2ZDBUOuCLxpXWHu8TU1a23Obh+jPEQiR2Gpt
 DFVTXABFtmB4fpny3uU1p1aP5PTGVfnE9omjOmVvqGyX6pIrqL2Nim2eGGULdg2XZoVc21Vme/E
 nCAEDeP2+9Vldo45rcIOD8PLsIJeBny9rnz47X3U4kb6wgoqGcXEeXld1rL3P9pyxGK7ZwwAbo9
 HB+xtqGFMrhxVwGDBotsAoYViYjBvWhvMJuLz7GCS4ULi7BfUK9yWOarLPqaeipFIqqc8fI8TRe
 TRv1FbicY/BYEFERBBrcKCRmMONzVxr2qEcX8KzTcMRdBLmFw77pwU1+Qtqbm+Xb5UdL2pMQftG
 ydHlI/4DKzzU5QwhZ48qC5GUoLW/DtcMojn+zjv7FKHZougzys2Qxeg9aJS/D784gc4oee7/5wM
 kUVqx4uB3ni40y0U+u7+E9gePfyrGjeM2Mw6dQzuvQwg6jtECyEUf3TARJjhwoHn2Gg3HgxWakJ
 3DPX0d1QVo/09FKWNgq71Ux8z/uHTOu+vjILNnssZXs+O9y8/TGRdSA3u2AkTGKZ/lHtnKvQHte
 kgJbnW7ccKgx7fKVSsEGHq3IC5Feh9BGYNrveorPclPTRC6QtPj6w+RAd37GVI/3fhB9PcIV/uc
 wWz9QN5HARZIm7H1fMAh9py5LahbTGjzK4wx2BSewNw5Jj
X-Received: by 2002:a05:600c:628f:b0:4a1:6992:f861 with SMTP id
 5b1f17b1804b1-4bdcf85c8e6mr339207905e9.1.1798461174704; 
 Mon, 28 Dec 2026 04:32:54 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it
 (host-79-20-99-72.retail.telecomitalia.it. [79.20.99.72])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdccbcc642sm421461265e9.0.2026.12.28.04.32.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 04:32:54 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 linux-amarula@amarulasolutions.com
Date: Mon, 28 Dec 2026 13:32:51 +0100
Message-ID: <20261228123251.3849344-1-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 1/1] package/drogon: needs dynamic library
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Drogon fails to build with BR2_STATIC_LIBS=y.

1) It loads the dynamic views with dlopen() [1]

  lib/src/SharedLibManager.cc:18:10: fatal error: dlfcn.h: No such file or directory

2) It links against the shared jsoncpp CMake target [2]

  ld: cannot find -ljsoncpp_lib: No such file or directory

Add a dependency on !BR2_STATIC_LIBS.

[1] https://autobuild.buildroot.org/results/171479bac9e9c1cbea9c1a0bcbbe85680a3635b6
[2] https://autobuild.buildroot.org/results/5571401ca76e76b7c5d59ab68e5f3903a0fececf

Fixes: d38b4915e943 ("package/drogon: new package")
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
---
 package/drogon/Config.in | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/package/drogon/Config.in b/package/drogon/Config.in
index c5e20c2017f6..dfd55137a4ef 100644
--- a/package/drogon/Config.in
+++ b/package/drogon/Config.in
@@ -1,6 +1,7 @@
 config BR2_PACKAGE_DROGON
 	bool "drogon"
 	depends on BR2_INSTALL_LIBSTDCPP
+	depends on !BR2_STATIC_LIBS # dlopen()
 	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_11 # C++17/20
 	depends on BR2_TOOLCHAIN_HAS_THREADS
 	depends on BR2_USE_MMU # fork()
@@ -46,8 +47,8 @@ config BR2_PACKAGE_DROGON_YAML_CONFIG
 
 endif
 
-comment "drogon needs a toolchain w/ C++, threads, wchar, gcc >= 11"
+comment "drogon needs a toolchain w/ C++, dynamic library, threads, wchar, gcc >= 11"
 	depends on BR2_USE_MMU
-	depends on !BR2_INSTALL_LIBSTDCPP || \
+	depends on !BR2_INSTALL_LIBSTDCPP || BR2_STATIC_LIBS || \
 		!BR2_TOOLCHAIN_GCC_AT_LEAST_11 || \
 		!BR2_TOOLCHAIN_HAS_THREADS || !BR2_USE_WCHAR
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
