Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0484A606A686
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 13:04:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=cglR9jde
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id CE15D60726;
	Thu, 31 Dec 2026 13:03:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sboCyfWFlC09; Thu, 31 Dec 2026 13:03:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org E4C9E60744
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798722239;
	b=f38NeM9MQgBhRB71q3kyrJfVqRxHk5bpoL+8JTgC3Mzkf9lHi/8oimNEG3tr8xfbH2lZ
	 NDDa4l4IF/ivtRx5go5CK+VOhsr2aD2tH0dZVKpNsCMy4+FHlcyjE3uztM2b8idiP8V6Y
	 /aULP5Hdwp3yHXVmO/EBOoHslUt/AKeFX0x3rSdkR4yYwwBbX5tVej6yh/Gw2wkgSpmV7
	 vncD6v/FkJreybAXdzBvD+HsrY8xmDG3YFJHiuz/ZfcqrbPi61iKgB5+8LVzZOticuOEP
	 gaQgeq8BFCALcUajSYd6qNhvUB5kAOCi0naJlnzugIVhpHHRvPELRaq7PenpBnBurdA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798722239;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-Last-TLS-Session-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Type:Content-Transfer-Encoding:
	 Errors-To:Sender;
	bh=zTNJh1NuaLpAFUYW5091kdH1EEXsght0JRQaC/1zpmE=;
	b=QKGFprcIK3n1DC0ZcdugYB6KOjfanitMNqdJ4miob3/mCyHzPh9aFPGK+sYXRk5BTDJc
	 9rwhyw+vairhQN+xdpqpbVXDKnor3UyNByKzGPQ6lobS2BOnbp5m4Xn5pCQrI1wwLL4WU
	 QphyLHSxN3zGRVtwEXfuAkK5X0tGjpR+NfXy9ANpW3Mp9kYQk1akGFejzZvmm1fyjV+co
	 CJCuyk+nP7WnOPBH+ukamGzV+7o3ZKkE2/9oLM89idkuycfHDVPHT2uGujAjRQqx/ex+R
	 48uSV8SLGYsLyDjKNzmfmZ5IH5uGI+STh6ywoYDGrhAlzNlrfnEU4mI+y0Te6yWkHkA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798722239;
	bh=zTNJh1NuaLpAFUYW5091kdH1EEXsght0JRQaC/1zpmE=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=cglR9jdegmVRLEFqnbAPITiBpO0gneomYmUJsHzLz7PoshZqQBW8Bwd1IZwcQot04
	 1qM7Lj8YPf/IkyFDyo3PmUptirWMZ0SdW8RdOoGIuMcxLcQ58CfweLSnxxZJsWJ5gf
	 y5+QFXJMJBDhCPwL4Un7JOxCGXzarUZE6iiU4hU09qDt6T3a6dKZReQTbxX2ab+eBK
	 gTLnOGZLdEMahKUVjnvyMGXaGaLNCAa1r519ZldSY5JrPcPSge7aGkdTg8vvHYKakX
	 yUOmDHIWG6ZYn6FRNDw2j5yfaRXzr/HrojgMPJBV76j5f5cBflprCa3Jz0zOzyOcvi
	 4fBd7IUw6ifQA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E4C9E60744;
	Thu, 31 Dec 2026 13:03:58 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 84E7643
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 13:03:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7733E405DF
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 13:03:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hwXGFLjyb79V for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 13:03:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 82816405D9
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 82816405D9
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 13:03:55 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 3F9A0C653E5
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 13:03:53 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 1019560343
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 13:03:54 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 2E74111550051; Thu, 31 Dec 2026 14:03:52 +0100 (CET)
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Date: Thu, 31 Dec 2026 14:03:47 +0100
Message-ID: <20261231130348.50881-1-thomas.petazzoni@bootlin.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
Subject: [Buildroot] [PATCH] package/libmad: fix build without C++ toolchain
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

libmad 0.16.5 builds with CMake, and its CMakeLists.txt calls project()
without specifying the languages to enable. CMake therefore enables
both C and C++, which fails when no C++ toolchain is available and
Buildroot sets CXX=/bin/false:

  The C++ compiler "/bin/false" is not able to compile a simple test
  program.

libmad is a C-only library, so add a patch that restricts the CMake
project to the C language.

Fixes: https://autobuild.buildroot.org/results/b37b0791d175a334c714fc4544f3fc97ad3f1788/
Fixes: 3654c06975b5 ("package/libmad: bump to version 0.16.5")
Signed-off-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
---
Note: the upstream status is pending because I registered on
Codeberg... but I'm still waiting on receiving the verification
e-mail. Maybe someone who has a Codeberg account already active can
open the PR for me?

 ...003-CMake-only-enable-the-C-language.patch | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 package/libmad/0003-CMake-only-enable-the-C-language.patch

diff --git a/package/libmad/0003-CMake-only-enable-the-C-language.patch b/package/libmad/0003-CMake-only-enable-the-C-language.patch
new file mode 100644
index 0000000000..731d580fc4
--- /dev/null
+++ b/package/libmad/0003-CMake-only-enable-the-C-language.patch
@@ -0,0 +1,35 @@
+From f49be14801834f65ebe06c43a02c419c7439592c Mon Sep 17 00:00:00 2001
+From: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
+Date: Thu, 31 Dec 2026 13:29:25 +0100
+Subject: [PATCH] CMake: only enable the C language
+
+libmad is a C-only library, but project() enables both C and CXX when
+no LANGUAGES argument is given. This causes CMake configuration to fail
+in environments where no C++ compiler is available (for example when
+CXX is set to /bin/false):
+
+  The C++ compiler "/bin/false" is not able to compile a simple test
+  program.
+
+Explicitly restrict the project to the C language.
+
+Upstream: Pending
+Signed-off-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
+---
+ CMakeLists.txt | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 02df386..920faa0 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -1,5 +1,5 @@
+ cmake_minimum_required(VERSION 3.10)
+-project(mad VERSION 0.16.5)
++project(mad VERSION 0.16.5 LANGUAGES C)
+ 
+ # The library SOVERSION. This is set to 0 for backward compatibility.
+ # The general policy is that minor versions of the library (e.g., 0.16.1,
+-- 
+2.98.0
+
-- 
2.98.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
