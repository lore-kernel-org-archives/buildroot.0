Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F277D606A337
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 10:28:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=IZjqqWdU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=LMy4rRBy
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C7481411D8;
	Sat, 19 Dec 2026 10:28:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YHkYdSwqNrGl; Sat, 19 Dec 2026 10:28:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 45BCB4123D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797676122;
	b=k4FSIotlxjo57S+HVJhrWPtDlO4xCo7cqzDJbGXjkNsPPhgQlmXCHxcNcLF19Fn5Rrn1
	 deldI5xCdlDnPVxyzOGYsse4TP3r8YLnwJC0npuFn6Y/uITrswC085GJq745FKSkFkPdD
	 H3cl9q5EcMPiX4MEV4Lxpl2uLfug0GOukAWdpsKJub04Ms9XnPXw0SF8a5UzOYNdK0sbI
	 xiDGdXorqBLwtJnjTnVMEqo8lgAYens4ectToi7hU+edWOkdyRWLLmr3PV14nhdLjKU6f
	 Le0UX6CH7+d8Y7dC3N47B2u153pFbAQjiLHMFZIgLax0/MJyIZBPDQF4AZ7Wzh4w4wQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797676122;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=yInhYUwME11MNR+rRSS1lqhlLDgTX1Ee4xB5sJtNAnw=;
	b=NiiY86Rf6EWR3+XuFN7HsBQnKxKm63udUoG8PoORWxMSLMFW9AEQW1a38QsbIL7/vKr0
	 Z7is+fZ0eNMp1/QxhMmEEjVHNXthPp5Kh+tICyO/PMhTJxzlAv236qj+xjsiTkn7vVYJM
	 U7jYf0EOFlNhNFXjJ+f6+siKc7hJ3vTNXyiF8jlse6t3JxzD8CLjSOTEThEHei3JXDcT0
	 hlKmCRtvxIaAtPQsfq+l+IoZjnMkvCuRjp3bSZcj+gQAEbg+pGaFcbeOmmQF7Iio9JAgi
	 3ZSM45rOmtK49CqQxoPdA0TtKThkPLmvKKNS/ruRpw/s0VyJbzMDT8jjGfNnDUXT0Aw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797676122;
	bh=yInhYUwME11MNR+rRSS1lqhlLDgTX1Ee4xB5sJtNAnw=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=IZjqqWdUdyrJO9L7tqWAQ6KGCLQG3k7LPsi1PBxGbTnYAfur8B1Cxy7oBjSaoYCeA
	 KUL+I5oM/dLSTmm08nsutxOBYBou5dcYXLsRdw2Y0Lmt2IQsX+BoDWjz6IWJ2XnPg3
	 4GR3Ud1hrcxMeUOJtees5YFWrVm4FjFQpElcaFlr6+ANDLWR4p2hmys6UOn1eTS6hY
	 M+VI2fJeIxm6imJhtdKk216mtVixezgBNSAYczDukFfWpgvi8YpFRnZDnkGWqgBw6x
	 CMUfugHwzlxShZh+w+0ATryeaalqKbtYNRxbOS3W8vvZBJ7u6AoaKtj51ZUDMcVa+7
	 38nhrRuQZvxTA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 45BCB4123D;
	Sat, 19 Dec 2026 10:28:42 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 069F83499
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:28:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0485382144
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:28:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xsdUdrqUpm72 for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 10:28:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D6D138207D
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.117;
 helo=smtpcmd03117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=LMy4rRBy
Received: from smtpcmd03117.aruba.it (smtpcmd03117.aruba.it [62.149.158.117])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D6D138207D
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:28:18 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id erffxsgFAW4WderfmxMsep; Sat, 19 Dec 2026 11:28:18 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797676098; bh=qYd7DsLyynd8ZI5ssC8tY4aaw41qFQkZ8u32xTtTTZs=;
 h=From:To:Subject:Date:MIME-Version;
 b=LMy4rRBy7w6e6e4YBCD4Srdyr/uX/m+YNUUG8TPC5ER7v0S42rvMkrAqas9M14Ojq
 fzUuMagGvsPEbwgg5C5ajfGWeojRM1d2aLYBMkESVKqsrJI0mkHMvj/EnREBOzovz3
 nLTYfdBJ8pueL5Cy9q523eluEUuIvwoHoZW0mY7Il0UXA2mnQx0Xu4eph5CdcNqfjl
 UUJyqns1u/Mg83U6kIVOHQkD/2T8mEIRqVGY1/XKtSYPSqr8il1mJyyMjm2McjoMxs
 Nt9gGwnZIlPRuHIdKwU+h21d3ac7BcKfG0L/mGAGbzYJkkmUJP0WMjKudqKiQtMoXQ
 TPbZemH/4yuVw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Joseph Kogut <joseph.kogut@gmail.com>
Date: Sat, 19 Dec 2026 11:28:04 +0100
Message-ID: <0765eaf37f2d1d8858ff635ba6b4c5ecec1642b0.1797676041.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <9ad454584a9dda96fdca5ed0c0417c3a0e93244c.1797676041.git.giulio.benetti@benettiengineering.com>
References: <9ad454584a9dda96fdca5ed0c0417c3a0e93244c.1797676041.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfBL2DtrBVPs6su9CnI5sJR7Ay8DbmOV4Vo0fgFH4E3dZoh2CzxMtWX0TlfWJwGCwnrAs7EEd8MJuwVV4TwqifKgsz4/AJjhWOa6XUXk9+wJ3SMOTL+NY
 PjlUAUIbq5kXxuOkKbub0+dVW22yDQsKoqt9z2oCIO4HuHBDvSah+KTcaH+R//THcCcv9pX9esjJ+gqDzmaxZDM1TojnaYex10Ky1qZmz3FXumNNGdzOrV25
 Q9cN3SPLh40TWmW3Wi+CYjLeIv1UO7UhE/XtOehR5g0=
Subject: [Buildroot] [PATCH 14/15] package/llama-cpp: fix build with tools
 enabled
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

With BR2_PACKAGE_LLAMA_CPP_TOOLS enabled, the build system downloads a
prebuilt web UI for llama-server from Hugging Face. Buildroot doesn't
build from a git checkout, so the version is unknown and the latest UI is
used. This one no longer matches b10702, so the build fails:

-- UI: downloading from latest: https://huggingface.co/buckets/ggml-org/llama-ui/resolve/latest/dist.tar.gz
[...]
missing required asset(s):
    bundle[hash].js
    bundle[hash].css
    workbox[hash].js

Packages must not download anything during the build anyway, so disable
it.

Upstream also publishes the prebuilt web UI of each release as a separate
archive. Download it as an extra download, so it always matches the
version of the package, its hash is checked and offline builds work. Then
extract it to tools/ui/dist, where the build system looks for it first.

Building it from source is not possible at the moment, because it needs
npm to download about 1200 packages, and Buildroot has no support for it.

The web UI bundles many libraries, so add their licenses too. The archive
doesn't contain any license file.

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/llama-cpp/Config.in      |  4 ++--
 package/llama-cpp/llama-cpp.hash |  1 +
 package/llama-cpp/llama-cpp.mk   | 18 +++++++++++++++++-
 3 files changed, 20 insertions(+), 3 deletions(-)

diff --git a/package/llama-cpp/Config.in b/package/llama-cpp/Config.in
index fa7da609de..3d0a45d8f8 100644
--- a/package/llama-cpp/Config.in
+++ b/package/llama-cpp/Config.in
@@ -25,8 +25,8 @@ if BR2_PACKAGE_LLAMA_CPP
 config BR2_PACKAGE_LLAMA_CPP_TOOLS
 	bool "Enable tools"
 	help
-	  Build CLI tools like llama-cli, llama-server, llama-bench,
-	  etc.
+	  Build CLI tools like llama-cli, llama-server (with its web
+	  UI), llama-bench, etc.
 
 config BR2_PACKAGE_LLAMA_CPP_VULKAN
 	bool "Vulkan support"
diff --git a/package/llama-cpp/llama-cpp.hash b/package/llama-cpp/llama-cpp.hash
index 87e2ec3a80..844be71154 100644
--- a/package/llama-cpp/llama-cpp.hash
+++ b/package/llama-cpp/llama-cpp.hash
@@ -1,4 +1,5 @@
 # Locally calculated
 sha256  ff9ba2d1d7435f44c259361fbde6ea7bcb74e2d2581ad89e9fa4d7625f703cd7  b10702.tar.gz
+sha256  59d6bbde078296bad72c6d223c02c5809a6ff2474fe0199ee1073e87108c3d4c  llama-b10702-ui.tar.gz
 # License
 sha256  94f29bbed6a22c35b992c5c6ebf0e7c92f13b836b90f36f461c9cf2f0f1d010d  LICENSE
diff --git a/package/llama-cpp/llama-cpp.mk b/package/llama-cpp/llama-cpp.mk
index 3dfc82813d..4d0968f2fe 100644
--- a/package/llama-cpp/llama-cpp.mk
+++ b/package/llama-cpp/llama-cpp.mk
@@ -15,7 +15,8 @@ LLAMA_CPP_INSTALL_STAGING = YES
 LLAMA_CPP_CONF_OPTS = \
 	-DLLAMA_BUILD_TESTS=OFF \
 	-DLLAMA_BUILD_EXAMPLES=OFF \
-	-DLLAMA_FATAL_WARNINGS=OFF
+	-DLLAMA_FATAL_WARNINGS=OFF \
+	-DLLAMA_USE_PREBUILT_UI=OFF
 
 ifeq ($(BR2_PACKAGE_LIBEXECINFO),y)
 LLAMA_CPP_DEPENDENCIES += libexecinfo
@@ -46,6 +47,21 @@ LLAMA_CPP_CONF_OPTS += \
 	-DLLAMA_BUILD_APP=ON \
 	-DLLAMA_BUILD_SERVER=ON \
 	-DLLAMA_BUILD_TOOLS=ON
+
+# Web UI of llama-server, prebuilt by upstream for each release. When it's
+# in tools/ui/dist, the build system embeds it in llama-server.
+LLAMA_CPP_LICENSE += , Apache-2.0, BSD-3-Clause, ISC, MIT, Unlicense (web UI)
+LLAMA_CPP_UI_SOURCE = llama-$(LLAMA_CPP_VERSION)-ui.tar.gz
+LLAMA_CPP_EXTRA_DOWNLOADS = \
+	https://github.com/ggml-org/llama.cpp/releases/download/$(LLAMA_CPP_VERSION)/$(LLAMA_CPP_UI_SOURCE)
+
+define LLAMA_CPP_EXTRACT_UI
+	mkdir -p $(@D)/tools/ui/dist
+	$(call suitable-extractor,$(LLAMA_CPP_UI_SOURCE)) \
+		$(LLAMA_CPP_DL_DIR)/$(LLAMA_CPP_UI_SOURCE) | \
+		$(TAR) --strip-components=1 -C $(@D)/tools/ui/dist $(TAR_OPTIONS) -
+endef
+LLAMA_CPP_POST_EXTRACT_HOOKS += LLAMA_CPP_EXTRACT_UI
 else
 LLAMA_CPP_CONF_OPTS += \
 	-DLLAMA_BUILD_APP=OFF \
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
