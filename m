Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ACC4606A31A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 14:08:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=TKHzTlah;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=LtX8v5ct
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id AB74481FDB;
	Thu, 10 Dec 2026 14:08:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cC93GYzFFIeW; Thu, 10 Dec 2026 14:08:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 60D9381EDE
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796911736;
	b=cT67DKK8AbM32KJVDlOtIB7NgXf48Fkzh2sK/XOSUA7MkA+5/6QBVVxZER9Ef7IfmTz/
	 PgggV6Emf2nVf23WvT5pay4t9dlCzNdClbhmNvnqaQNqUDnpNW+LWDTI2HRAVrfQ6a/Mz
	 JAEAfeUA14UFurktVhu2K4VtS3V+yF22vO32IpVKShZIMt3m1pnjJKHOa3rnSCmp81U8p
	 4h3uhW3rU6IZrlAH+YcykmCXw7M/Yg5D4QB++se1EVa3nMsuUHw9C9RWV3GCvJ/wiNvKR
	 x2Wp2lijZxfFNv9r9Sr/RrLnLABrVF1nfbhiwlHPdBdcZ3p7H4nlLDtKrxKHvCq8urg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796911736;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=OvJUWnEJOMVfkHmmDxzDcdhAb0UuzaFC+VMJlDK3rK0=;
	b=e1FtTL0Yo8m9qG7EIt2ZNU++VgVIn7NRcdBrX6VR2FMq9zL3tNRYZA5/B5wHK9Kua0Cz
	 rPeSg/SFZLmh75i/LA9moC3qBvHnCuKMmcLgRRVHBvxTMEE18mTVjW/2Z92buusLurTBi
	 US4FC1fcsqZPDd25nRiNXlLHRpmaOeGB+8CmVwC17zLUW9XSrwp0cJ5aMh3YvDQSOMGlC
	 DuTy4xbTLNngpDCRb8aMJSW/LvMbxWBKmHoX49vLuBNxb7SnPleEN+gyn438gC7xlQnw/
	 57+/QCQtT4qqvs2Yo66HhDdfqedao9fk/6L9pTtF1LrlRo+8D83VAvbmEdQ2iFy11VQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796911736;
	bh=OvJUWnEJOMVfkHmmDxzDcdhAb0UuzaFC+VMJlDK3rK0=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=TKHzTlahupfwygq8Yk1ig2UVeoTX8oHGNEpaRjQmNco1L0wnxI4P36rzOVuG1Hu3G
	 wewZNGtBqyGboX2W4Xv9Sd4Gh/yRwzKs+j905jlFZH2x17Fy4X1rASKdJp6GgZ0SVa
	 I0V2aPkxWHkpYHlIOdwZxt3L1bILLVfYTx60SoLNhzKofUBDxf1DBB9X9v8BStSJFC
	 zuOvHhICm2o+YSaDOn0Ik5/SVhaNf0RjTQMCpjjNhghtyKa6pePi6sDCwUkVA5xsaZ
	 HpGD88sQpgjzS53sN5hYCQX2G2lH6xfZpwMIosajVyaAR821eH3lZYLjePtzYM4XbH
	 8aLEZtBSy2Tbw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 60D9381EDE;
	Thu, 10 Dec 2026 14:08:56 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9E6DF2FF
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:08:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 84F9E605D3
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:08:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GzObtoXkt2ym for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 14:08:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EC0AE608D1
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.117;
 helo=smtpcmd11117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=LtX8v5ct
Received: from smtpcmd11117.aruba.it (smtpcmd11117.aruba.it [62.149.156.117])
 by smtp3.osuosl.org (Postfix) with ESMTPS id EC0AE608D1
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:08:46 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id bepAxcoVT6VShbepAxX6g9; Thu, 10 Dec 2026 15:08:44 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796911724; bh=K16Ka3nLBs4Cb7MQPksm+NLJnl47ioOxJBX+aLSf+74=;
 h=From:To:Subject:Date:MIME-Version;
 b=LtX8v5ctsvmEMLkzwuhU3BZaiUpmJUXxKnIZ4LeG4TPXDrGLQEctAlyKZKKADzgOD
 L4MOTBNrCMGEamTfFgfjBGDQQMpjfzPnsoihXU+m3xiBDwyLlH3NHE43uFQZ2/o1Hy
 CUUZAjuwl7puEMv9f03ofRaKIC7ld01QpK7BLSbmguK+GKI7GH/XKvU43xFDy4Ksug
 k0+9dNEsQyCpUuOwmrQmaf3ylwTkj1WLGyCosB7B28AIopF5vtIcPjjlMa7xKBfIuJ
 v5l8k/OUUD63yKIaIZ+DMfiLZ00i68xLS7DjYvJS3KZpA7gFiXq1Lv86akVhV4f/4N
 pIgc814DgH5kw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: fontaine.fabrice@gmail.com,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Thu, 10 Dec 2026 15:08:44 +0100
Message-ID: <20261210140844.1421786-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfBDZr7Q747gZQkr/XMMFmyvm/UiQKjVhkGCOJHaXyjyUjtCYj/kF66L9G+6vLvvJMRBmBjF3cVBNggWMoVaz0zgM4VjfncBAGvpzebpnaD8IohnNipsX
 ywQI3HB9+A1oaBg3qwgWP3wBb94toWZF9p0xL7dsTpJmGViCnxQAa9rYFxIVWrFsS1GhZLCE4NxRRGl0AAKhuv3Y9stJpJXN0+xg3bhu3xyPzifhoiOvPd04
 zCfYbXuXd65T6OogQJAAZM/7wZIqol9GR2rNGkC0U8diaTtrkivl9L9lxKecIPi7l9aEDyWP3+9cvQeMItFFqA==
Subject: [Buildroot] [PATCH v2] package/rtl_433: fix build with toolchains
 without libasan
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

rtl_433 25.12 adds -fsanitize=undefined -fsanitize=address to
CMAKE_C_FLAGS_DEBUG. CMake builds its try_compile() test programs with
the Debug flags, even though Buildroot builds rtl_433 in Release mode,
so all the checks fail to link when the toolchain has no libasan and
libubsan, which is the case for the Buildroot internal toolchains:

  ld: cannot find libasan_preinit.o: No such file or directory
  ld: cannot find -lasan: No such file or directory
  ld: cannot find -lubsan: No such file or directory

As a result, FindThreads fails and configure aborts:

  CMake Error at CMakeLists.txt:182 (message):
    Threads support not found.

Backport the upstream commit that moves the sanitizer options to
generator expressions, which are not applied to try_compile().

25.12 is the latest release.

Fixes: 7c1c82a04545 ("package/rtl_433: bump version to 25.12")
Fixes:
https://autobuild.buildroot.org/results/40d/40dcab2f8429095b61e10405414cbcec0683a421

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
V1->V2:
* add Fixes: tag pointing to the commit that introduced the issue
---
 ...-Fix-to-use-asan-ubsan-on-Linux-only.patch | 28 +++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 package/rtl_433/0001-build-Fix-to-use-asan-ubsan-on-Linux-only.patch

diff --git a/package/rtl_433/0001-build-Fix-to-use-asan-ubsan-on-Linux-only.patch b/package/rtl_433/0001-build-Fix-to-use-asan-ubsan-on-Linux-only.patch
new file mode 100644
index 0000000000..7068bd4740
--- /dev/null
+++ b/package/rtl_433/0001-build-Fix-to-use-asan-ubsan-on-Linux-only.patch
@@ -0,0 +1,28 @@
+From 879bb970005ac0ab3091548b092c62ef88bcf902 Mon Sep 17 00:00:00 2001
+From: "Christian W. Zuckschwerdt" <christian@zuckschwerdt.org>
+Date: Fri, 5 Jun 2026 16:06:45 +0200
+Subject: [PATCH] build: Fix to use asan/ubsan on Linux only
+
+Upstream: https://github.com/merbanan/rtl_433/commit/397d0f52c3bedea1dc41c448f74fe1170587e4e9
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ CMakeLists.txt | 6 ++++--
+ 1 file changed, 4 insertions(+), 2 deletions(-)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 6dc1f79..53cb45c 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -92,8 +92,10 @@ if(("${CMAKE_C_COMPILER_ID}" STREQUAL "GNU" OR "${CMAKE_C_COMPILER_ID}" MATCHES
+     # set(CMAKE_C_FLAGS_RELEASE -O2)
+     # CMake Debug default for GCC/Clang is "-g -DNDEBUG"
+     # set(CMAKE_C_FLAGS_DEBUG -g3 -O0)
+-    # make use of ASAN
+-    set(CMAKE_C_FLAGS_DEBUG "-ggdb -fsanitize=undefined -fsanitize=address -fno-omit-frame-pointer")
++    set(CMAKE_C_FLAGS_DEBUG "-ggdb -fno-omit-frame-pointer")
++    # make use of ASAN only on Linux
++    add_compile_options($<$<AND:$<CONFIG:Debug>,$<PLATFORM_ID:Linux>>:-fsanitize=undefined$<SEMICOLON>-fsanitize=address>)
++    link_libraries($<$<AND:$<CONFIG:Debug>,$<PLATFORM_ID:Linux>>:-fsanitize=undefined$<SEMICOLON>-fsanitize=address>)
+ endif()
+ if("${CMAKE_C_COMPILER_ID}" MATCHES "Clang")
+     # make sure we don't accidentally copy more than an int
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
