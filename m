Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C26B606A320
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 13:31:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=bBHEYVA5
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D792A80E7D;
	Tue,  1 Dec 2026 13:31:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3Q6jUJtI3V-n; Tue,  1 Dec 2026 13:31:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D86DF80F8D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796131914;
	b=ZGUL4pyOV33Pglp3DuVi3McvNBEuWAOXh3uYJ/wX9vD3JqMKiaDFV2ABHUDMNRMvmQdP
	 +va+ezknx6ObdY4O1ARhWGcpCNaX02qixGPpWD62n4OnwuYei9slJP4zYsUxRgtbRhWMq
	 QW6M65zkc8qvT0PhtXAMqAtgqeQhZK7LmWnCc1NfzP2OdwEabe8vJK3VXo3nwylPTRZut
	 F2opl+4JaoS5FRRo6kqGpCFZIyCxp7hZEO1gmJbYJZGrhyfGaWdBSsxyE2J+q6CCPO5wK
	 hvMmkdEjvFxkR9kMs90unNsCLwhKWzppG64NHc4h8VxcL/3Q1BGWyMHvjcP/i1M/mbw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796131914;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Date:Message-Id:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=VTEbBOd1gQ+feuods14nDces5KPn3nwy+uFt3DFVg0Q=;
	b=c83Wxsp5vPcsOmn5xUlE/i3ghP2n0AVtpsanyBjezBwgWaqi7kI8Uxau+DrocDsI45mJ
	 CgK3/bngkupFPeUNDd/Ozh9s5Jpn4pQBuxXGS12iuCXkLhCtocBR8fpQdZ2Xgwnm7/upT
	 lKX8NKoBQ9ldC3WmuDba3yYmBwD2zvObT6XMRMI7SBhilKfaZz2YWzBRvvX+IYro8kKoL
	 S6zYeemuYTdqvEG1Qv4ZF4/UQiP98v55rk9a2pNTJTGCRwZ3nlP/m9UN7M1i0zu8p/bSP
	 biRFDxr/kYuFZovzHpiSjVoBOeCQiKJVMNn8hdnJ/8yID7AtGRAWgApMFC0tFzZh0kg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796131913;
	bh=VTEbBOd1gQ+feuods14nDces5KPn3nwy+uFt3DFVg0Q=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:Cc:From;
	b=bBHEYVA5NHeBPPGD2vPZuvxduZ0kb1vcjEdtutmeQPrEnHT06+Q+/FHMELJV5dAyQ
	 eZ5e1S1Z3tj+3YzzQVAGoX2zTqnoq0zFPVWc2mmgBQ+rfOqI6UM21RQ4fNwABO+/bt
	 j162JFzGyuQq6BwsZyv5PI8ecDuzP1n+hC2WJxM+9rhlqLGkmfYqGv3azGKhO8WEfz
	 KImmNYfJA7zoM+b1Gc9u/I2WsxROwcTMRil/kJTkGKyj+8M1brfScbv22tC2iH2yyl
	 CRevnCgs/SMu83JpvA2WIxQpbqIHfnWkdgvdvO3z0qUMnddUnaWr9fd2yA/X/Wk/lP
	 tiBoeueEHSDyA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D86DF80F8D;
	Tue,  1 Dec 2026 13:31:53 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 3336149E
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 13:31:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 18FAC406C2
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 13:31:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9iYffQZvoa9f for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 13:31:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org F0F88406A3
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62f; helo=mail-ej1-x62f.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Received: from mail-ej1-x62f.google.com (mail-ej1-x62f.google.com
 [IPv6:2a00:1450:4864:20::62f])
 by smtp4.osuosl.org (Postfix) with ESMTPS id F0F88406A3
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 13:31:50 +0000 (UTC)
Received: by mail-ej1-x62f.google.com with SMTP id
 a640c23a62f3a-c505b2e1cb9so2081516266b.2
 for <buildroot@buildroot.org>; Tue, 01 Dec 2026 05:31:50 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796131908; x=1796736708;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=diTjrzf+ZnK8xdkHTUvP1Nv49Kte/5h+JjVRb/YgdT4=;
 b=qk0nSQYPkf5E7UBL/BloFzfK/O8pXs9DcS0A8hHdvQ41Dmug4lQWFAbSj7K+mXGNpq
 SqeU1zjKZ+LHTnmqRcNsmXEp0rj4RDTeFgKWNhSdbKlkmgkBOm5fGKiSod8QdvUVIhMt
 rwS+H4MZzrjXmXMAfuR7QldqDLk1+Nfwm4unzcPZWETinj2fUAi5/7s6BPCjKdoVQGgV
 J65Vlz8kBzd3hXcjvfy3OxfheMXwqiUZTUcoJXG1nNrRMVd570VJj0DtPnN9QOasoNs9
 0wWo8GRx30PBoyJWoMOmJJ7AP9CK4gfT7yVa/rJmJDk/36OmqYfg11HQJ9avZUrD6JTN
 mOIA==
X-Gm-Message-State: APuU4Z839TxaVtp+LaJlxaxeUsHs/uxounViGryCpulsrvmhksNFA8+c
 lFLh/3km4gRQu9e78kPL9+xQLozwQiiAKs2moxxgWytrSZKPLLa1ljnfYCGoAw==
X-Gm-Gg: AZFdTZduIWhxDELoHG0OAoxJoFfC7Uo9i4rXCwfEKlGtxtGA6Kg4B8m2obVGWQvjvEe
 1p7uuWSDN1DGxVkB2oHyAbkcAlBiEE5fZJlSV6iMnPUgC7Lm3mKTFR/0V7uztiiKcqif5QQX3sW
 6KEBuf4pBYhXrB3rT8aOl0S2plIfhXdmgZInOQ7eB1YE4ZpLU4jgRZbsKyEX3iSDyPSGBOdCvUx
 93p3qeOnjlhD7YDuPcx7eTHZRMLdvmlcKZP4KLCtFIVk9MLqVg8hknsfC/wRP05UCxaX4Sybaoq
 MP9yMtlPAnn71drX5e5URLHqSy9dWJcA9RRjL6whtBtYbWuOXdiopF2eSq1CZUj25QRaasIMPPI
 1BhfMC7jhe8Z1CwHpP6e0za+Sm6duMDBo2VOf8wpH7qNu3V+BZlj5/KhimoJkFxqzdNPTV4fKy5
 dG8Y4oXdmimkAP/JVEs7uoK3fLAY7ZsUJul93dQeII4r2yyfiAloDFKznO9xzvWYHo1XmLxx56Y
 7uOokHYCFbVk2aV/Mmq2Qd23ULFuSSeaLgr1TcUF23a4W2DCLWzhsAiI7PjdI9ZwKH/5V+YNVlx
 N4owkciGd4g3VlIErlUZkeMKT1b+CVqwalUPBUJVdPSRmrYCzfCLgHjoNxw9nERne+Rnm4hTV7s
 EhFs8SqH4
X-Received: by 2002:a17:906:c144:b0:c51:fc9f:7073 with SMTP id
 a640c23a62f3a-c51fc9f887bmr642636966b.11.1796131908088; 
 Tue, 01 Dec 2026 05:31:48 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c51beef93c3sm621357866b.18.2026.12.01.05.31.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 05:31:47 -0800 (PST)
To: buildroot@buildroot.org
Date: Tue,  1 Dec 2026 14:31:47 +0100
Message-Id: <20261201133147.1851009-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/i2pd: fix build with BR2_STATIC_LIBS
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
Cc: Fabrice Fontaine <fontaine.fabrice@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In static-only builds, Boost is built with link=static
runtime-link=static. The CMake config files installed by Boost then mark
the libraries as using a static runtime, and BoostConfig.cmake rejects
them unless Boost_USE_STATIC_RUNTIME is ON. i2pd forces it to OFF on
non-MSVC platforms when WITH_STATIC is set, so it fails to configure:

  CMake Error at .../lib/cmake/Boost-1.83.0/BoostConfig.cmake:141 (find_package):
    Found package configuration file:
      .../lib/cmake/boost_filesystem-1.83.0/boost_filesystem-config.cmake
    but it set boost_filesystem_FOUND to FALSE so package "boost_filesystem" is
    considered to be NOT FOUND.  Reason given by package:
    No suitable build variant has been found.
    The following variants have been tried and rejected:
    * libboost_filesystem.a (static runtime, Boost_USE_STATIC_RUNTIME not ON)

Add a patch that only sets the default when Boost_USE_STATIC_RUNTIME
isn't defined yet, and pass -DBoost_USE_STATIC_RUNTIME=ON in static
builds.

This issue has been present since commit 96f10934763e ("package/boost:
install cmake files"): before it, FindBoost searched for the libraries
itself and found them regardless of the runtime variant. It therefore
affects 2024.11 and later, and 2025.02.x since 2025.02.

Fixes: 96f10934763edd7ca781de44c6a7cc9e915e4cff ("package/boost: install cmake files")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
 ...ride-Boost_USE_STATIC_RUNTIME-if-alr.patch | 43 +++++++++++++++++++
 package/i2pd/i2pd.mk                          |  4 +-
 2 files changed, 46 insertions(+), 1 deletion(-)
 create mode 100644 package/i2pd/0001-build-don-t-override-Boost_USE_STATIC_RUNTIME-if-alr.patch

diff --git a/package/i2pd/0001-build-don-t-override-Boost_USE_STATIC_RUNTIME-if-alr.patch b/package/i2pd/0001-build-don-t-override-Boost_USE_STATIC_RUNTIME-if-alr.patch
new file mode 100644
index 0000000000..d36aa192f3
--- /dev/null
+++ b/package/i2pd/0001-build-don-t-override-Boost_USE_STATIC_RUNTIME-if-alr.patch
@@ -0,0 +1,43 @@
+From d32da986b2bd08564703fbdb4fa586edd6bd052c Mon Sep 17 00:00:00 2001
+From: Yegor Yefremov <yegorslists@googlemail.com>
+Date: Tue, 1 Dec 2026 13:56:54 +0100
+Subject: [PATCH] build: don't override Boost_USE_STATIC_RUNTIME if already set
+
+With WITH_STATIC, Boost_USE_STATIC_RUNTIME is forced to OFF on
+non-MSVC platforms. If Boost was built with runtime-link=static, its
+CMake config files then reject all the libraries:
+
+  * libboost_filesystem.a (static runtime, Boost_USE_STATIC_RUNTIME not ON)
+
+Only set the default if the user didn't pass Boost_USE_STATIC_RUNTIME.
+
+Upstream: N/A, upstream doesn't accept LLM/AI-generated code
+Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
+---
+ build/CMakeLists.txt | 10 ++++++----
+ 1 file changed, 6 insertions(+), 4 deletions(-)
+
+diff --git a/build/CMakeLists.txt b/build/CMakeLists.txt
+index bee7731..2fe7ef5 100644
+--- a/build/CMakeLists.txt
++++ b/build/CMakeLists.txt
+@@ -242,10 +242,12 @@ if(WITH_STATIC)
+   endif()
+ 
+   set(Boost_USE_STATIC_LIBS ON)
+-  if(MSVC)
+-    set(Boost_USE_STATIC_RUNTIME ON)
+-  else()
+-    set(Boost_USE_STATIC_RUNTIME OFF)
++  if(NOT DEFINED Boost_USE_STATIC_RUNTIME)
++    if(MSVC)
++      set(Boost_USE_STATIC_RUNTIME ON)
++    else()
++      set(Boost_USE_STATIC_RUNTIME OFF)
++    endif()
+   endif()
+ 
+   if(MSVC)
+-- 
+2.34.1
+
diff --git a/package/i2pd/i2pd.mk b/package/i2pd/i2pd.mk
index aa0b4fc394..51b43e8c81 100644
--- a/package/i2pd/i2pd.mk
+++ b/package/i2pd/i2pd.mk
@@ -22,7 +22,9 @@ I2PD_CONF_OPTS += \
 endif
 
 ifeq ($(BR2_STATIC_LIBS),y)
-I2PD_CONF_OPTS += -DWITH_STATIC=ON
+# Boost is built with runtime-link=static in static-only builds, and
+# its CMake config files then reject the libraries unless this is set.
+I2PD_CONF_OPTS += -DWITH_STATIC=ON -DBoost_USE_STATIC_RUNTIME=ON
 else
 I2PD_CONF_OPTS += -DWITH_STATIC=OFF
 endif
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
