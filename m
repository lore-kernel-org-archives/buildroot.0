Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C445F606A327
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 18:55:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=IMPiF3L6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=fGefavvg
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 47CF66100C;
	Wed,  9 Dec 2026 18:55:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ytsArXLNCjMR; Wed,  9 Dec 2026 18:55:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org AC1786FC66
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796842493;
	b=Ad1o25qnfY6x7rI26IK0I4YXUXrq6OOKMaoYKx5U38Z4VqAXoCt3f0fG7NN7NDiqLx4Y
	 YLJH0t+RsnbfpVFHr+u/tW9RZyJjilpYGfrPM0MgMqjIekSy8fwv8Z0Xw4ovP0FF2EOwu
	 MBzvmjBUK8pOlHwrR9b7Nji+0nNum5FPaECkw1NQSbXDhGaftcsdd/6yInvUw+zxnu+Ey
	 FPfK4EK25FQPSHJs6x1N2bngnGJ0pSvup5p1/5IfJoYFqlrAW3onL3zJAyHFS+CiSOk0c
	 4JuXIQzEpTpAUlK9fnPgRDqNZEY50wUiR012A5PdHbgZcTHJcnpNzrXmgFRCXZ2EOeA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796842493;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=a5darbNq1e9CQNu63rX5FtKHtlbhzj2Odzdk3aQhhaY=;
	b=oDlNx9wRABJUQlqTLi7bkIz1bWfUDbI5LeTlmoPp9bbB8GPqWpDHSOXbZPkRWR2lTeUp
	 dobkv+Z9iyLA9fnykno6ebVCwSwmI1TQaNey2DnT8O98I1dEOGYXt4PLAY53iVIPkmAPf
	 tibzpWyRcPxaQvcFeDIh+IZ8bO85bNZ6RJA6s+WRUQS6eF4Qax6wwXQCou6zjtu/2cd1K
	 1M3Wd9DR3Xwo/KxIxPgwuekklxFpve7BQboKuFgUinm7OVpliL6F+U7rHjqkWhzg64H1/
	 mBogdQA5GwArJvSpvz8H+qlMWBIxodvFCAIDiIfpacbgYOb3V6cAa6kJmFGD98t+T4A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=fGefavvg;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796842493;
	bh=a5darbNq1e9CQNu63rX5FtKHtlbhzj2Odzdk3aQhhaY=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=IMPiF3L68OW+EdU2DFZCZVE+5ocs40gJJX2DWGpZf7y66gbNEhf2laa6lSUUeiGCY
	 kB2YJjNp5Hf3dSAIFNC3Kwh1c8Sx6Pr2yrpSxtBu9+ZiPIagw2upylVwgyF+FvNmHv
	 0FPGI4agJlvWmKNyPsyu+uHt+8VQn23jIVZ65sCaqYxOfI3A0mllagT8+GQNvA+vI6
	 Djxf0OzX12556oA3ZZAT8BGivTDRVB5oCvh8oc4w5Jft5lY5TYDlM0TwmtkkjR67wI
	 i0sgqs96lhlQfApZyBe/CBdRtuCw3cd/2GGlNbxhE3fbCEuQOrNjvw9sohe4OYBrfJ
	 VCV+FAnPV6lVQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id AC1786FC66;
	Wed,  9 Dec 2026 18:54:53 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 4FB8E1BF
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 18:54:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 351866FC54
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 18:54:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1tJBz33bMhnH for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 18:54:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 957406FC55
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.131;
 helo=smtpcmd04131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=fGefavvg
Received: from smtpcmd04131.aruba.it (smtpcmd04131.aruba.it [62.149.158.131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 957406FC55
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 18:54:32 +0000 (UTC)
Received: from localhost.localdomain ([80.183.149.96])
 by Aruba SMTP with ESMTPSA
 id bMoAxKC8CtleFbMoAx0YeI; Wed, 09 Dec 2026 19:54:30 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796842470; bh=jdTLslSdyW7y/35m9ZHL76hBQ03Uk2VcVqrVra7Kn/Q=;
 h=From:To:Subject:Date:MIME-Version;
 b=fGefavvgALY4cti872Ee/maNkDbeMZx/afDtFsWmYtMItbawBrLDSA8kSLvh/P10O
 b2jggmUz3mo2cGMv1T+8ZLRU5DE/YjwLcou8lybZk8v4eaM8Gc5slBhel+kKadXC0e
 bKaWLcj+f/yzZohgzez94SzK6sZ9qI+kB7tOa22I8B8hVEJX5Z05JPSl8wIjqdzI9t
 8miw6gZR03fA3qHANJcHMHcIwuQ5m2mkfkVdCvDtDVFcWDKzCjBlbXsaUfaTeR2sMR
 CcmqXFtiIziK3Vn9JFvFD3YjA1pJ8ceP9yRXqbKOQjZUzqGhfdFakpL+qWhx+HYa6i
 Y7AWB2jwJfy5w==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Fabrice Fontaine <fontaine.fabrice@gmail.com>
Date: Wed,  9 Dec 2026 19:54:29 +0100
Message-ID: <20261209185430.22360-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfKZFL2+TTy8wzP0il06yXkbJA+Hd+4Uxba4PWLCuW24StJV1tPEXZKh8JlZHnhykJByV3bV4Z22/wYTfVLP3pIJwPU89ez8jXPxvjPgibq2hmWlo2SiI
 +WqOTal/8MS8LovWnA48Oj9LX7To8Dbr34tpzW8zylKIeEXaeY1FPawePgJ8ULjYPjz7FsI+VauFLFz9zD8BxmRHb9xPLtwuH5hy5v0vgDdX0oCBMwVFNCxJ
 CRBpBGwbUZyftYx8jWcjMPqym+V84CHlh1r/Fv4rlMWC98gExMe3yd/eHDgfnFw6ltlyX2ayE/8f6hQXpNBTcw==
Subject: [Buildroot] [PATCH] package/rtl_433: fix build with toolchains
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
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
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

Fixes:
https://autobuild.buildroot.org/results/40d/40dcab2f8429095b61e10405414cbcec0683a421

Assisted-By: Claude Opus 5.5
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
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
