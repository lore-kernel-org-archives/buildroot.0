Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5D02606A32F
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 15:33:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ll2Gu+QQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=l79fAH2w
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id AF24340D2E;
	Sat, 19 Dec 2026 15:33:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bdPLoxO34uBt; Sat, 19 Dec 2026 15:33:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B0F2B40D5B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797694404;
	b=QPz1k9+qgPlJ1UHrhMuaVPyVuQbhrSMb439LQOmayur5h2Dfra4rJ6Akzo6/0qRCr9FD
	 QwJIuPQeV4b+nCmKcmzWZsYXHf9Q/ZI+4y6vh8wvdRNtw2AO1FOlFYV1ARUggIjkiirM+
	 62+J3s50JYny/Y9HkmnQSdnI6OXuon+ag2tvHO/6keHiglLjPI1fIP/9DSfy8e5aXib+G
	 3d40lX7CQfPL1tL+t9cVU8BSTEVNqDAB2iA6xNqRGU6wguzNg58DlD3jNz/SknSyolHfT
	 uzgnGxAiPRCdDGRwovf9u5eeHe66nKI78Ia+GHBk8sXMauBdPGAm/UX+LDibUbGcKXA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797694404;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=5KQuP3O3j9v2wNPhjUAetpqu3bR0WAvm8WPLkylWBxk=;
	b=nTlDb+NosQmqhooNwPin9rC6YCSTvb5WgjNbnxh6SIzAfC72A3dg8FFe/NKyc0MtyRff
	 7Fr4njIZ0tgqT5nhljqMtlIrGdStiTDnZYql5vzxLj+VXzMP0WK/n28hhWZ8xDPFkAVMt
	 pK/G2+GHbOo/MOXMKh7j2z5TUONAVgNH9oT74YuDkYCbdaqBKAGrFhgXZTQ70X8RWZdpy
	 BDvia9WgZqF+38T472QT7FPG9MNlU9DyIIpKedpcTkS+sULmeEInZJZBXhkERVDMYUS3W
	 kWUqw3OrvFpHbNiK0pCkDtTyVM4hWmH1nOxNuS6LVPegZXSn/G7og/FxSFwPcr8z3bw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=l79fAH2w;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797694404;
	bh=5KQuP3O3j9v2wNPhjUAetpqu3bR0WAvm8WPLkylWBxk=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ll2Gu+QQxzhZ5xy2G7408zN1fUJ1HdLAVKds4UYyu3VxhTDdVn3xQLRzwUUZNOmZ6
	 GY84al+1vLPsIq5DSKLE/toMRmqZ69ACwJhLe8Ah5ycAXQSK1KM1OQ/Z+JvrGL6Jm/
	 VorROaPaE+0eomtf2lhTuF0elGd6GCq9dGnvEjJifdAgOU5uBvk3vNkB2Busyala0h
	 n1PDCxMeRAc7Sk3zUY4mRE2m0Fvn5/nWzwylkcbdR5S5KgXwEreeolQ7AvlDwJEmcz
	 HHEDrDLJ/Clw4pFavbQIRCDnCCDnuG0tP8NFlymMnOrFpzA3g8DHGdL5rQTX9l1hVb
	 /HHyNQt5nyI9w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B0F2B40D5B;
	Sat, 19 Dec 2026 15:33:24 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id EF11E3499
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 15:33:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E508040D0E
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 15:33:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yfH3-Qt711qI for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 15:33:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7C55840D08
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.116;
 helo=smtpcmd03116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=l79fAH2w
Received: from smtpcmd03116.aruba.it (smtpcmd03116.aruba.it [62.149.158.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7C55840D08
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 15:33:00 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id ewQXxvTI0W4WdewQexOEhi; Sat, 19 Dec 2026 16:33:00 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797694380; bh=voHXVVAw0TFIwGf376JeYMOkfQ+32+S6OCDQ//aUZRw=;
 h=From:To:Subject:Date:MIME-Version;
 b=l79fAH2wFW8PsQ3FInHVwBwwqEZr1FNeAOeH/wN9xSG7Y7inlUm0ORVbDA+Kltyje
 IM5+OWpfiMUxWgydRS1Myb4sjHSZLrB50GwEgqDffuoBM2xDMd2trv0mk9lGlB/nYd
 ZJk0bdZlvkUle2yKsczi4SLlkIaxI8yBcq0qJ8qCz6ToDO07Z+SO6I3VUiSCVl/Cuv
 3X+Mtudjj1if3ZmCFS9Bqso+o+0BKf15/74MRdopaoKXE/UTRLhhS02rY+HXGwjCBH
 nkqAv8FI7r2tL6yaPOqwbAIpF959zvxnmsfE1C6+oncV2eO8mjYmNSb4q3rww+4hFx
 FqYXDDsBMvMXA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Joseph Kogut <joseph.kogut@gmail.com>
Date: Sat, 19 Dec 2026 16:32:45 +0100
Message-ID: <61a8a8424d2746f7fba62dbc984176602b9768fe.1797694348.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797694348.git.giulio.benetti@benettiengineering.com>
References: <cover.1797694348.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfAhenqmI1FDCyu35phdq1IbME4v1TvLa+K0yf2bogPyDy/MEt8r1S7VLHvYxVl6JmLsudUi2zdg9bt+yig495gKx0xWAokqe2KP4yFlKGu3HLk+fFKtO
 vqzpIWtiQ3FiNsp/Cr5mLukoU2BNUNa1awlxRMX7pqYL5Ez0CHdPsYh1fsK48flBbijCHmGWIJLQsdigqSceOjWOdJkErxZpfkRsgI+8xcob086qbzZbbCBS
 xrVrOvHGbI5I4kslm4H8cMAGTKgwqGN3cFo3/5jpo6U=
Subject: [Buildroot] [PATCH v3 14/15] package/llama-cpp: fix build with
 tools enabled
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
Changes v1 -> v3:
- no changes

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
