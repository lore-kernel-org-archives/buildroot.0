Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA871606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 11:18:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=IADabmBh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=OqtXiOP/
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C7D9360B30;
	Wed, 23 Dec 2026 11:18:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3ANUj7DU1dz2; Wed, 23 Dec 2026 11:18:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B49C060B5B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798024705;
	b=aWTzkeeNi+618Qut8gc1PtkObRAQCL19iIN1r95ocL3nMfbnQ0DYV1IO8lnsToDa0vCm
	 JzBWzGrSrJrpOpep5jgILzh32LNu7by4Ci+a6ZPfnMXKxEAIjSt26EoddwV7220WaDCkI
	 ZdTSrIU+vcxhk+f2yMqh9IPfu2gv4nQc5Bmhy5JhxPdGFdlxnuXdUc5Jp8e4fKliSXVW3
	 j7Xl91jyBqDtB5fgMO2IfeqiX92JgIqx2X2BVjGrO0PxClXStx8Q4FuPVeiN7ZHInRX63
	 pEKm+3D/Xc03xwldNOAhW9OfVTn8Yhb3Ytx2x5tlUl1dGjskUZR5tGK83Np1E1jnOjw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798024705;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=HN0okzqeDjkl0jevINxdoMREt0SnNGMzaCXNCVT/jJI=;
	b=CeVocGhJos/ltQvJNdMXNGW83ZszOjPBUEuVSyGjOpV0Gd1sswtliB35aSjl2P3zNu4r
	 HAAz8gvhVEt5eZ0yxcMQkjs4XVTuw5ksrS2FRXvfSbg1XHeTXcwqzSVjSihTUFBbdegQA
	 HO/wbv3RpKHSt/8aDPx78JVe2JGFPYDbXbkb18roi9DfF4nzHkVX+2kQiCucTMWxtV04u
	 NBgt0VL/NPM3Vxheg0TIVY8XMb4aT0QeKwCNgz6RFyP5URywXLQbJhkZXfIylYf/wfpwR
	 GEgWiwk5NFuDZBeauK2pq9kWu0yF3PhYxrnQqVRZ2gBIbKT+8OMJ5MaIeFDvuQQOP+g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b="OqtXiOP/";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798024705;
	bh=HN0okzqeDjkl0jevINxdoMREt0SnNGMzaCXNCVT/jJI=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=IADabmBh2gRwe4Si1joQAvEAoBsDbhoxYqBo78IoQF9nv4E3L9fLa5a9wGfeeBFV/
	 LK0Bx1NmhC5yiJ+mKmnrI8WQIBJlZ7YJJbKAGQ+NHeIuMKqVy0+BhaZt2jYyeDl8wl
	 aWO+9qVj3X7b0KmoD3ktsveT0Nxg/Axft3/J7aD+dvH8Ioc53iTYQ952aclLYcydlq
	 7I7flb0CYiA2Pq+6Z4WVA/Jjyf+UuTVJ+/lZwMcQYoskSmbEPjSgj2ATc8SZDRYjTv
	 +YA6U7EiWKt98DZfPA5+cnUXJA9lXu8xO/9hQYm60yCVv1hvQgR1vOhHvQ+rnDflRe
	 7R8WhWaah9Dvg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B49C060B5B;
	Wed, 23 Dec 2026 11:18:25 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id C0C6375
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:18:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id BE7A960B34
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:18:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id b-iGlR0GDSev for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 11:18:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6F7E160B15
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.131;
 helo=smtpcmd12131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=OqtXiOP/
Received: from smtpcmd12131.aruba.it (smtpcmd12131.aruba.it [62.149.156.131])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6F7E160B15
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:18:21 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gKMMxTfGiV5J9gKMPxEh35; Wed, 23 Dec 2026 12:18:21 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798024701; bh=C4X8RI5gEwgsvthNuhLEeQtlAYoz81YTlY8v/prD0/Q=;
 h=From:To:Subject:Date:MIME-Version;
 b=OqtXiOP/psNy7S63nK5Ad3+FgJ+wWyaG19+x9IOLyG4lpl7B+JQhJpFsbC9MwHgRf
 esV6DVQ9uiebrK/4kEqPhdVs45jsL/xleWb5pvE/tFF4JcKViJ2r4cslN/xj6br5ah
 00o1dbFLauf+K4BE0NDrQ+7a8IjNbFzDxddXQD5NuR28FjW4e1TDqI0a7MniKYT6kD
 V5z18RhLP1bDQEu4XqIuCPf3IOxqV+laDfVNUUjYBIID4P0O3tXFnNgAHGO5up+QRH
 S6KB81nWQqOypXqZcTY0VfiH5MtH3OFnBojLLB1E1fH8ZI7YAXu9c/Q0cq9aBbyF5G
 2PUCT2be3+t3Q==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Joseph Kogut <joseph.kogut@gmail.com>
Date: Wed, 23 Dec 2026 12:18:11 +0100
Message-ID: <87543cebecf76dd98f13e09ba7f12a5036aab12e.1798024579.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <6a4cf38cedcfdcce654ac19581917a11a8a31ca2.1798024579.git.giulio.benetti@benettiengineering.com>
References: <6a4cf38cedcfdcce654ac19581917a11a8a31ca2.1798024579.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfKNFyVdPKGDIi+D5U1qvB5RkX2sy6HaxcVGdgYXfaJbLfsPNigexoIjCQQV6pI97CnNLMRLvsxrje8VWKvOAoRk0h2ffhYHDH8cDreoGoTTGPrfZLsC5
 fW0Wmrdg46aF52M4gwDYbVuLhJXfi/7okUuPELQKRBBqJCIILiL2pTDXcMJ1HzBoNnK7UHbeXRXxjqmzrsf8RsKkS1G9ogFeqos33UTuIcXomXScKtKUg/jq
 uqJgZtKCPkfSkU2Wrm8JFOOBWpQI6mr3r/eezOEMI9Y=
Subject: [Buildroot] [PATCH v2 8/9] package/llama-cpp: fix build with tools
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
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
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

Fixes: 98258e3064a5 ("package/llama-cpp: bump version to b10702")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---

Changes in v2 of this subset of series 2682 (originally v3)
- Identify the introducing commit as requested by Thomas Petazzoni.
- Keep the updated list of tools in the Config.in help text.

https://patchwork.buildroot.org/project/buildroot/list/?series=2682&state=*

 package/llama-cpp/Config.in      |  4 ++--
 package/llama-cpp/llama-cpp.hash |  1 +
 package/llama-cpp/llama-cpp.mk   | 18 +++++++++++++++++-
 3 files changed, 20 insertions(+), 3 deletions(-)

diff --git a/package/llama-cpp/Config.in b/package/llama-cpp/Config.in
index 373095f462..01ebeaf937 100644
--- a/package/llama-cpp/Config.in
+++ b/package/llama-cpp/Config.in
@@ -25,8 +25,8 @@ if BR2_PACKAGE_LLAMA_CPP
 config BR2_PACKAGE_LLAMA_CPP_TOOLS
 	bool "Enable tools"
 	help
-	  Build CLI tools like llama, llama-cli, llama-server,
-	  llama-bench, etc.
+	  Build CLI tools like llama, llama-cli, llama-server (with
+	  its web UI), llama-bench, etc.
 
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
