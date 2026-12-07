Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31816606A31F
	for <buildroot@archiver.kernel.org>; Mon,  7 Dec 2026 02:30:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=AsWMNIW6
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 09AA0404E8;
	Mon,  7 Dec 2026 02:30:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4WEuY0AomLvs; Mon,  7 Dec 2026 02:30:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9E255404EB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796610642;
	b=tXr3M17pWVnR6HlO9GnwGpD+sEQ92Roeby4VWtCnmOk5rCBcPeThdJbFs7vXC1y4sTBK
	 KHPvkGYj/O5DQMo7Z8VnM3+QlFXQF80/ccFOtvIdIXM5aXOIMv5MGVDzJzw7zaUThMJxj
	 INdSyh3NPuX22pHiJEY7X5d8LhHFGEH5bCQ+2IGwHQEbLFlG3Z79MJMhairN4RCyoW9GL
	 QSF2inMh1Joi8oqMKfKNbR0gAYwFwyOI29jsCTcZyRDW3aKDgwMg4js6urd8mASMWxd/J
	 9Ug2S5/uVQKCyYxTrbGhS765QPs4xrIXWGk86atZV11lSFyAIDSty86w/M9Ohe/wEuQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796610642;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Date:Message-ID:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=mfog+VpoMlpCfBi6bLYfodxWZpcHjSXUggdwtwl1FKU=;
	b=iqz/UK42ZjaX0uPvG5/gcdIaoIIUO6qWZQZQCmg9fRBvgWbbkon4+iqzfEVNXe3HJ962
	 R+0xXZERKTVUDAk2EyydkQ4H1QpCb9oh3Xvxml+jiINVNVHk4yJHW9DUsGiNFU6RMu0At
	 z2VGsaxw4hrS2WRyHtqNNYXnBAhupwOhMD2k4NpNDn+9cvqWL9ofU8SjjI7PybMiIsZ3b
	 INonFaKfXkauPDfsw/ZaPhMeBKsLVk0kw+OaRY3uyaUT7QtB8tJOsqgHUIsIDestwem/K
	 lXAi/ILYOtHyW0f+UrQRH91yYPb/9QcDdPUb546QWpOyhJwTssW2EWCoxfgIkaUOxIg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796610642;
	bh=mfog+VpoMlpCfBi6bLYfodxWZpcHjSXUggdwtwl1FKU=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:From;
	b=AsWMNIW6ub1rf2ooRJrqDETNdJR7P6Z2TMoDirfJj49z2FfuFV4t5CO5J5mm9HiRm
	 MupRFKsechPyJERAoc6Qm8dVrvuK1lLrSRMXF+rQBmyB882ic7dncxHWeze+akzf9b
	 KfDL51hqIA0yhF0TlSlsMwWU1t59EtNQZ7wYFzHpGyqTPBYwd91HYeGzxYcyJdhFpO
	 zt+D2CKzl0iZ1Y5edEWZJ5o6DzOR296Prm8n1PDAjxlcJV+KnSiuSdP1sEyIr66/rK
	 B8TQzyOpu/SCfKgQwKibhn4TANOuQ+273bdNFTNNR6KJQ8USq0bElHCZ8MvJiJuPzL
	 M7y8JyRi4ssTg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9E255404EB;
	Mon,  7 Dec 2026 02:30:42 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 184D625C
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 02:30:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id EAFA7404EB
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 02:30:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tOMjj915_H1d for <buildroot@buildroot.org>;
 Mon,  7 Dec 2026 02:30:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org ABCDE404E8
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp4.osuosl.org (Postfix) with ESMTPS id ABCDE404E8
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 02:30:39 +0000 (UTC)
Received: from bubutux.fritz.box (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 4C5812C81C1C
 for <buildroot@buildroot.org>; Mon, 07 Dec 2026 03:30:36 +0100 (CET)
To: buildroot@buildroot.org
Date: Mon,  7 Dec 2026 03:28:19 +0100
Message-ID: <20261207023024.356641-1-buildroot@bubu1.eu>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 1/2] package/pkg-cargo: fix building packages
 with OVERRIDE_SRCDIR
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Marcus Hoffmann via buildroot <buildroot@buildroot.org>
Reply-To: Marcus Hoffmann <buildroot@bubu1.eu>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Only add --offline and --locked if a cargo package isn't being built
with OVERRIDE_SRCDIR enabled as the vendoring stage doesn't take place
in this case.

This also fixes packages set to SITE_METHOD=local.

We don't particularly care about offline builds during development and
also not about the Cargo.lock file being outdated (which happens when
adding/updating/removing dependencies during development).

The cargo install call also has --offline and --locked parameters, these
don't interfere at the install step here. (--offline cache is warm after a
build. --locked on cargo install doesn't actually fail the installation, if the
lockfile isn't up to date[1])

[1] https://github.com/rust-lang/cargo/issues/9289

Signed-off-by: Marcus Hoffmann <buildroot@bubu1.eu>
---
v2:
  - add a note into the docs about this
  - adjust comment
  - improve commit message around what --locked and --offline do/don't
    do at install time
---
 docs/manual/adding-packages-cargo.adoc |  3 +++
 package/pkg-cargo.mk                   | 10 +++++-----
 2 files changed, 8 insertions(+), 5 deletions(-)

diff --git a/docs/manual/adding-packages-cargo.adoc b/docs/manual/adding-packages-cargo.adoc
index 4df758537b..9eb46b48b7 100644
--- a/docs/manual/adding-packages-cargo.adoc
+++ b/docs/manual/adding-packages-cargo.adoc
@@ -99,3 +99,6 @@ injected into one of the dependencies will also be discovered by the
 hash check. In addition,  this mechanism allows the build to be
 performed completely offline since cargo will not do any downloads
 during the build. This mechanism is called vendoring the dependencies.
+
+Vendoring and offline builds are skipped for packages using the +local+ site
+method or +<pkg>_OVERRIDE_SRCDIR+.
diff --git a/package/pkg-cargo.mk b/package/pkg-cargo.mk
index af8d925e17..c5cb3888b0 100644
--- a/package/pkg-cargo.mk
+++ b/package/pkg-cargo.mk
@@ -211,7 +211,7 @@ endif
 # directory. This means that if cargo is started outside of a package
 # directory, its configuration file will not be taken into account.
 #
-# Also, we pass:
+# Also, we pass (unless _OVERRIDE_SRCDIR is set):
 #  * --offline to prevent cargo from downloading anything: all
 #    dependencies should have been built by the download post
 #    process logic
@@ -231,10 +231,10 @@ define $(2)_BUILD_CMDS
 		$$(PKG_CARGO_ENV) \
 		$$($(2)_CARGO_ENV) \
 		cargo build \
-			--offline \
+			$$(if $$($$(PKG)_OVERRIDE_SRCDIR),,--offline) \
 			$$(if $$(BR2_ENABLE_DEBUG),,--release) \
 			--manifest-path Cargo.toml \
-			--locked \
+			$$(if $$($$(PKG)_OVERRIDE_SRCDIR),,--locked) \
 			$$($(2)_CARGO_BUILD_OPTS)
 endef
 else # ifeq ($(4),target)
@@ -245,10 +245,10 @@ define $(2)_BUILD_CMDS
 		$$(HOST_PKG_CARGO_ENV) \
 		$$($(2)_CARGO_ENV) \
 		cargo build \
-			--offline \
+			$$(if $$($$(PKG)_OVERRIDE_SRCDIR),,--offline) \
 			--release \
 			--manifest-path Cargo.toml \
-			--locked \
+			$$(if $$($$(PKG)_OVERRIDE_SRCDIR),,--locked) \
 			$$($(2)_CARGO_BUILD_OPTS)
 endef
 endif # ifeq ($(4),target)
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
