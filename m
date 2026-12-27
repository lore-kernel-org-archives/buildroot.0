Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ABE4606A31A
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 14:09:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=NroAovTt;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=BWZpFA00
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0B0AA40503;
	Sun, 27 Dec 2026 14:09:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id K6O5PZpmaoZy; Sun, 27 Dec 2026 14:09:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 2C981405F3
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798380568;
	b=ZVt9rjrdyeG3ywafgOzPmBl5swbeaaGBZerp+oxUg1/BC8eHhOwKLMJ+BgZJqU/Yx/pH
	 dGtfxUXFuTXyMndwImLxGmFid6cuEdtXS8ba1N2dGwL2bY32707Zb+MzHoBbR01hvss4C
	 2dwezR/Ar/LCrGImw4brKiwEri7h/mAYnr9BBYAYBJEQwIcq1n4N/l9mDMy8pmAxTTBNQ
	 4jyeCp34QpfLN2n/qZNu5oZ5Gf23KO+gXi8TmAnKYL46C3/JORqC8TOKibnzzrKKwbWnK
	 xUg0X9iYMTuXPp8dIfnpXZCtbfU3P9a6eTQZmjSNv14mgEybzU6xv0nInxjzGO/JfKg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798380568;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=sAKrl4At9qzAZJJ+BI+QQKGSrsHqdoL0TSdkZshZarY=;
	b=dqxggf36NULmVvnaQdj8+2AM3pb6dm2c3a0FoBztOlkYMal4R/j3ejUoCK2S1EOgE5o8
	 nZZMx+RfVI9Ox06NQ2pA+/IEsI3mKJw0TepKhIIgdWKBlxcFZAleJ13mbn1khUCVR+ySA
	 W1GB09mrkitrsnxNJ+302czDsgSVa8uBQOCdiPQbP83aWx686cJ1EwEDq37y6gwnmfUqL
	 Q2iKwzDabuQjun2bbkK6qLjAeDtXFEcZLWgianPVAHslNnaWcE9qCH8vIy4+u2PLakkqf
	 OXPeReTLffmrK9zpYqLCKh2F/zZHZGOx0CI4GkgCJdxZT6r6ZwDO0uMPElC5S2VHvmA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=BWZpFA00;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798380568;
	bh=sAKrl4At9qzAZJJ+BI+QQKGSrsHqdoL0TSdkZshZarY=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=NroAovTt1JzyYhrZQA5w2xGcdieXzAL5kf4c2TNbTaVnss5iaqLKKTEYiK5+XK3it
	 nPp/D/V3n6UifrJ6d+DVNEAqnDcJ3IbL+jA4tLm/o6lmVcrjx83bjLOBaeqBreax0t
	 z/zpYgHpOYm6Go9GfaLtdvn0ZCf3BSFfxYHrIeyimChod3axA4B5leGXZjfmKlaNf5
	 ZeKseWfFYJGdiT6wxD2axbL1Hdmy6wmQ/4RAFTKF8ttWXBCixHAZ+X/5AV8xnihAbd
	 qRZpAeISq582MrRGHMY+Km7kr4SyomWeolD3nxzwUF0dDBXQ2SECsJFYRDJmWt7JD2
	 wRwWyUMWLAYlg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2C981405F3;
	Sun, 27 Dec 2026 14:09:28 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 36FB9A66
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:09:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 193AB405A4
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:09:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ID6XFs4LYw5R for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 14:09:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 1521E40519
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32a; helo=mail-wm1-x32a.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=BWZpFA00
Received: from mail-wm1-x32a.google.com (mail-wm1-x32a.google.com
 [IPv6:2a00:1450:4864:20::32a])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1521E40519
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:08:42 +0000 (UTC)
Received: by mail-wm1-x32a.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a14so42464805e9.1
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 06:08:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798380521; x=1798985321;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=eX7cJ/SC19Iu1y4/o1Rr2KZ8zB6sbl9MiNsrdunnnT0=;
 b=BWZpFA00NCbk/8tQvNef/e8/o0e5AMg8JVM1ez3GRRzjRH+hstas4ySFpV4rgnlGtR
 3g7HnDNqo8B3ZxziVyTysRxc9qwsbjR2aOquIqMZRXYEZfbUKYhqhzT9L6YMnyE7T+DB
 si1egCZvwclxr0l4imCoQ6L98JsYI6LHhOH3w=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798380521; x=1798985321;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=eX7cJ/SC19Iu1y4/o1Rr2KZ8zB6sbl9MiNsrdunnnT0=;
 b=m4PH2sLLlBxra8fP0VIER8jDEWcGdEY+vHDSF1tFKstR+UYXnbFLC5p6dEtYuGIjxI
 1J68p/BV3us2ySJl1ca/AscS39g3bLMKM03eIOtoqV4VquO+zY6la9INEFBK8swUIFVK
 4hiWOj8akkfPmJlEjUFHpMwLXedZPnaaPQr8vlClJCyoYRmhAnFVvLrGw9jer7SASgOB
 thWLwMfk/b9XiEf4uuvOCSKUZCQrFHk5GQyiYXAJ0qan4Br/VsA3F9DxTtHXvLlC4Cfc
 CRuYnjBuPhrhsNrhCEvvb8PFdaoC5xY+I8UumPp8GnMYFuzYsI9gkcP+3Mz7dGv/pyKe
 SD2g==
X-Gm-Message-State: AB4q+uG/Mr2R8gNO0wfG7MrqqGQXLTOwIIRRCCcfEcYsgqpaqHK1kBJe
 spK8+kjiqIuc59co9jY1O4sA8xXFzCEXIxdP2iMV50n+BSVsGJDLwluzlpRpwadalsUvt3h54qN
 EA02U+DU=
X-Gm-Gg: AZFdTZffHVN6DWk5hzrkFM8vCW2e505IjQbd8grtfdFKeo0L+KyBy/1ebBIN2+bhdCN
 jDjfjF7GU0GUXqXGnAnGXjTAV2HAJ0pzDT3EwbUuAvxHe5IIdluOAUL21rf94m+ZxQQnnUIG+F0
 kESJI6r15u+IyWhtT63RluCNLfnnsF2Owde9S1jvSJZ+Jqmro99YoR6kJL08AKq4sZy1sD8/BaV
 +GGZgVbB7bxbT/JLRorCEr1/YghQX+ctCyZROlqbQorld/agPB1VvyCWw/2gpPuwdKMVmB6Tg0P
 GCqAFVd6Uek1HU492oDBln5Z5LecbfUSaD9KYiQccttiGieWhbhbgA3ZP20zFS/YOgpmOlVxHX5
 PmYNKPJ30jDjZxy9aL2clZIi3r1dyFX8VBhgKtdUjFbzf/tqnw70KG7tAzteJ7fytCVU7xCk2JQ
 wtItRx1/UYzwS/eaRtAPTX9HUUuuOVwaathGLPQDcBV49r9ngUDjYG7n1ICk5eIHeJtNAyXQPUn
 fuedV08s60vxDUSTRgx2mOPQGe/q4979Sc8UjJpx0lc/njJmkFKCLE9p2CuwmUdwZ8H5TaWz2pE
 5G0e6XIuGr8qvO/dkd9IFWh0OXQlgOZ771LqXeDju905xibwix3JP6Hnl5oN8PiIvugNPaUTJFn
 TKDKv6xBuprsI+64hKHTJW9uU3qOSvbsiteaQmnauCaO8e3xmRL6l/7znZq1Feyb7WYzQUnBN38
 A=
X-Received: by 2002:a05:600c:628f:b0:4a1:6992:f861 with SMTP id
 5b1f17b1804b1-4bdcf85c8e6mr296330445e9.1.1798380520692; 
 Sun, 27 Dec 2026 06:08:40 -0800 (PST)
Received: from panicking.amarulasolutions.com
 (mob-31-26-77-233.net.vodafone.it. [31.26.77.233])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb104a20esm539197095e9.11.2026.12.27.06.08.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 06:08:39 -0800 (PST)
From: Michael Trimarchi <michael@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: linux-amarula@amarulasolutions.com, thomas.petazzoni@bootlin.com,
 giulio.benetti@benettiengineering.com,
 Michael Trimarchi <michael@amarulasolutions.com>
Date: Sun, 27 Dec 2026 15:07:46 +0100
Message-ID: <20261227140751.651369-21-michael@amarulasolutions.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261227140751.651369-1-michael@amarulasolutions.com>
References: <20261227140751.651369-1-michael@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 20/24] sstate-cache: support parallel builds
 with per-package directories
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable sstate-cache together with BR2_PER_PACKAGE_DIRECTORIES, which is
required by Buildroot for top-level parallel builds (make -j).

Under PPD, package file tracking and cache artifacts remain per-package
deltas, but the package's private host, staging and target directories
must be prepared from dependency PPDs before taking the pkg_size_before
baseline or restoring cached files. Generate a PPD preparation script
that copies dependency PPDs and runs post-prepare fixups, execute it
before the baseline on misses (matching upstream PPD ordering) and
before restoring a cache hit, and remove the preparation commands from
the configure script. Order the PPD sstate-checked step after dependency
install targets and extract/patch so those inputs exist first. If a
restore fails after preparing the PPD, discard the package PPD so the
normal miss path rebuilds from a clean snapshot.

Auxiliary PPD safety:
- Restore host before staging under PPD because staging is nested in the
  host PPD; keep parallel phase restore for serial builds.
- Serialize BINARIES_DIR install, capture and restore with a per-output
  images lock, taking install-time file snapshots for image packages.
- Remove stale per-package directories on explicit package rebuilds.
- Write signature debug logs atomically for concurrent builds.

Update the smoke test harness with a PPD mode covering parallel cold,
warm and cross-output builds, including image-installing packages, and
add a capture unit test ensuring restore preserves hardlinked files.

Assisted-By: LLM
Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
---
 Config.in                            |   9 +-
 package/pkg-generic.mk               | 208 ++++++++++++++++++++++-----
 support/scripts/compute-hash.sh      |   3 +-
 support/scripts/sstate-cache-test.sh | 174 +++++++++++++++++++++-
 4 files changed, 342 insertions(+), 52 deletions(-)

diff --git a/Config.in b/Config.in
index 08b0973dc0..38a8722416 100644
--- a/Config.in
+++ b/Config.in
@@ -446,7 +446,6 @@ endif
 
 config BR2_SSTATE_CACHE
 	bool "Enable shared state cache (sstate)"
-	depends on !BR2_PER_PACKAGE_DIRECTORIES
 	help
 	  This option enables a Yocto-style shared state cache (sstate).
 	  When enabled, Buildroot will compute a state signature for each
@@ -455,10 +454,10 @@ config BR2_SSTATE_CACHE
 	  build and install steps are skipped, and the cached install files
 	  are restored directly.
 
-	  Note that this feature relies on Buildroot's existing per-package
-	  file-list tracking (pkg_size_before/pkg_size_after) to determine
-	  which files belong to each package. Per-package directories are
-	  not supported with sstate-cache.
+	  This feature relies on Buildroot's existing per-package file-list
+	  tracking (pkg_size_before/pkg_size_after) to determine which files
+	  belong to each package. It can be combined with per-package
+	  directories to support top-level parallel builds (make -j).
 
 	  Changing a package recipe, patches, relevant configuration,
 	  source or dependency state invalidates the cache for the affected
diff --git a/package/pkg-generic.mk b/package/pkg-generic.mk
index 11908e785e..8a5595157e 100644
--- a/package/pkg-generic.mk
+++ b/package/pkg-generic.mk
@@ -351,32 +351,68 @@ define sstate-check-cache
 endef
 
 # sstate-restore-all
-# Restore every phase listed in the cache manifest in parallel and check
-# the result of each restore. On failure, invalidate the manifest and mark
-# the lookup as a miss so that the package is rebuilt.
+# Restore every phase listed in the cache manifest and check the result of
+# each restore. Non-PPD builds restore phases in parallel; PPD builds restore
+# host before staging because staging is nested inside the host PPD. On
+# failure, invalidate the manifest and mark the lookup as a miss so that the
+# package is rebuilt.
 define sstate-restore-all
 		HASH=$$(cat "$(@D)/.sstate-hash" | tr -d '\012'); \
 		mkdir -p "$(HOST_DIR)" "$(TARGET_DIR)" "$(STAGING_DIR)" "$(BINARIES_DIR)" "$(@D)"; \
 		SSTATE_RESTORE_FAIL=0; \
-		SSTATE_PIDS=""; \
-		while read -r SSTATE_TAG SSTATE_PHASE SSTATE_SHA SSTATE_SIZE SSTATE_FILE; do \
-			[ "$$SSTATE_TAG" = "phase" ] || continue; \
-			case "$$SSTATE_PHASE" in \
-				host) SSTATE_DEST="$(HOST_DIR)";; \
-				target) SSTATE_DEST="$(TARGET_DIR)";; \
-				staging) SSTATE_DEST="$(STAGING_DIR)";; \
-				images) SSTATE_DEST="$(BINARIES_DIR)";; \
-				*) echo "WARNING: unknown sstate phase '$$SSTATE_PHASE'" >&2; \
-				   SSTATE_RESTORE_FAIL=1; continue;; \
-			esac; \
-			$(TOPDIR)/support/scripts/capture-overlay.sh restore \
-				--tarball "$(SSTATE_DIR)/$$SSTATE_FILE" \
-				--dest "$$SSTATE_DEST" & \
-			SSTATE_PIDS="$$SSTATE_PIDS $$!"; \
-		done < "$(SSTATE_DIR)/$($(PKG)_NAME)-$${HASH}.manifest"; \
-		for SSTATE_PID in $$SSTATE_PIDS; do \
-			wait $$SSTATE_PID || SSTATE_RESTORE_FAIL=1; \
-		done; \
+		if [ "$(BR2_PER_PACKAGE_DIRECTORIES)" = "y" ]; then \
+			for SSTATE_WANT in host staging target images; do \
+				while read -r SSTATE_TAG SSTATE_PHASE SSTATE_SHA SSTATE_SIZE SSTATE_FILE; do \
+					[ "$$SSTATE_TAG" = "phase" ] || continue; \
+					[ "$$SSTATE_PHASE" = "$$SSTATE_WANT" ] || continue; \
+					case "$$SSTATE_PHASE" in \
+						host) SSTATE_DEST="$(HOST_DIR)";; \
+						target) SSTATE_DEST="$(TARGET_DIR)";; \
+						staging) SSTATE_DEST="$(STAGING_DIR)";; \
+						images) SSTATE_DEST="$(BINARIES_DIR)";; \
+					esac; \
+					if [ "$$SSTATE_PHASE" = "images" ]; then \
+						( exec 7>"$(BUILD_DIR)/.sstate-images.lock"; \
+						  flock -x 7; \
+						  $(TOPDIR)/support/scripts/capture-overlay.sh restore \
+							--tarball "$(SSTATE_DIR)/$$SSTATE_FILE" \
+							--dest "$$SSTATE_DEST" ) || SSTATE_RESTORE_FAIL=1; \
+					else \
+						$(TOPDIR)/support/scripts/capture-overlay.sh restore \
+							--tarball "$(SSTATE_DIR)/$$SSTATE_FILE" \
+							--dest "$$SSTATE_DEST" || SSTATE_RESTORE_FAIL=1; \
+					fi; \
+				done < "$(SSTATE_DIR)/$($(PKG)_NAME)-$${HASH}.manifest"; \
+			done; \
+		else \
+			SSTATE_PIDS=""; \
+			while read -r SSTATE_TAG SSTATE_PHASE SSTATE_SHA SSTATE_SIZE SSTATE_FILE; do \
+				[ "$$SSTATE_TAG" = "phase" ] || continue; \
+				case "$$SSTATE_PHASE" in \
+					host) SSTATE_DEST="$(HOST_DIR)";; \
+					target) SSTATE_DEST="$(TARGET_DIR)";; \
+					staging) SSTATE_DEST="$(STAGING_DIR)";; \
+					images) SSTATE_DEST="$(BINARIES_DIR)";; \
+					*) echo "WARNING: unknown sstate phase '$$SSTATE_PHASE'" >&2; \
+					   SSTATE_RESTORE_FAIL=1; continue;; \
+				esac; \
+				if [ "$$SSTATE_PHASE" = "images" ]; then \
+					( exec 7>"$(BUILD_DIR)/.sstate-images.lock"; \
+					  flock -x 7; \
+					  $(TOPDIR)/support/scripts/capture-overlay.sh restore \
+						--tarball "$(SSTATE_DIR)/$$SSTATE_FILE" \
+						--dest "$$SSTATE_DEST" ) & \
+				else \
+					$(TOPDIR)/support/scripts/capture-overlay.sh restore \
+						--tarball "$(SSTATE_DIR)/$$SSTATE_FILE" \
+						--dest "$$SSTATE_DEST" & \
+				fi; \
+				SSTATE_PIDS="$$SSTATE_PIDS $$!"; \
+			done < "$(SSTATE_DIR)/$($(PKG)_NAME)-$${HASH}.manifest"; \
+			for SSTATE_PID in $$SSTATE_PIDS; do \
+				wait $$SSTATE_PID || SSTATE_RESTORE_FAIL=1; \
+			done; \
+		fi; \
 		if [ "$$SSTATE_RESTORE_FAIL" -ne 0 ]; then \
 			rm -f "$(SSTATE_DIR)/$($(PKG)_NAME)-$${HASH}.manifest"; \
 			SSTATE_CACHE_HIT="no"; \
@@ -485,14 +521,82 @@ define sstate-create-artifacts
 		: > "$$combined"; \
 		[ ! -f "$$file_list" ] || cat "$$file_list" >> "$$combined"; \
 		[ ! -f "$$dir_list" ] || cat "$$dir_list" >> "$$combined"; \
-		$(TOPDIR)/support/scripts/capture-overlay.sh capture \
-			--file-list "$$combined" \
-			--output "$(SSTATE_DIR)/$${PNAME}-$${HASH}-$${phase}.tar.gz" \
-			--dest "$$dest"; \
+		if [ "$$phase" = "images" ]; then \
+			( exec 7>"$(BUILD_DIR)/.sstate-images.lock"; \
+			  flock -x 7; \
+			  $(TOPDIR)/support/scripts/capture-overlay.sh capture \
+				--file-list "$$combined" \
+				--output "$(SSTATE_DIR)/$${PNAME}-$${HASH}-$${phase}.tar.gz" \
+				--dest "$$dest" ) \
+			|| { rm -f "$$combined"; exit 1; }; \
+		else \
+			$(TOPDIR)/support/scripts/capture-overlay.sh capture \
+				--file-list "$$combined" \
+				--output "$(SSTATE_DIR)/$${PNAME}-$${HASH}-$${phase}.tar.gz" \
+				--dest "$$dest"; \
+		fi; \
 		rm -f "$$combined"; \
 	done
 endef
 
+################################################################################
+# Per-package directory (PPD) helpers for parallel builds with sstate-cache
+################################################################################
+
+ifeq ($(BR2_PER_PACKAGE_DIRECTORIES),y)
+# Create a script that prepares the package's private per-package directories
+# from its dependencies' PPDs and runs the post-prepare hooks. It is executed
+# before restoring a cache hit and before taking the pkg_size_before baseline
+# on a cache miss. For non-PPD builds this is a no-op.
+define sstate-prepare-ppd-script
+	$(file >$(@D)/.sstate-prepare-ppd.sh,#!/bin/bash)
+	$(file >>$(@D)/.sstate-prepare-ppd.sh,mkdir -p "$(HOST_DIR)" "$(TARGET_DIR)" "$(STAGING_DIR)" "$(BINARIES_DIR)")
+	$(file >>$(@D)/.sstate-prepare-ppd.sh,$(call prepare-per-package-directory,$($(PKG)_FINAL_DOWNLOAD_DEPENDENCIES)))
+	$(file >>$(@D)/.sstate-prepare-ppd.sh,$(call prepare-per-package-directory,$($(PKG)_FINAL_EXTRACT_DEPENDENCIES)))
+	$(file >>$(@D)/.sstate-prepare-ppd.sh,$(call prepare-per-package-directory,$($(PKG)_FINAL_PATCH_DEPENDENCIES)))
+	$(file >>$(@D)/.sstate-prepare-ppd.sh,$(call prepare-per-package-directory,$($(PKG)_FINAL_DEPENDENCIES)))
+	$(foreach hook,$($(PKG)_POST_PREPARE_HOOKS),$(file >>$(@D)/.sstate-prepare-ppd.sh,cd "$(TOPDIR)")$(file >>$(@D)/.sstate-prepare-ppd.sh,$(call $(hook))))
+	@sed -i 's/^[[:space:]]*@//' "$(@D)/.sstate-prepare-ppd.sh"
+endef
+else
+define sstate-prepare-ppd-script
+	@:
+endef
+endif
+
+ifeq ($(BR2_PER_PACKAGE_DIRECTORIES):$(BR2_SSTATE_CACHE),y:y)
+# Under PPD, BINARIES_DIR is still shared between packages. Snapshot it
+# around the images install phase while holding a shared images lock and
+# skip the generic global images scans in configure/finalize.
+define sstate-pkg-size-before-images
+	rm -f "$(@D)"/.files-list-images.* "$(@D)"/.files-dirs-images.*
+endef
+define sstate-pkg-size-after-images
+	for f in .files-list-images.txt .files-dirs-images.txt .files-list-images.deleted; do \
+		[ -f "$(@D)/$$f" ] || : > "$(@D)/$$f"; \
+	done
+endef
+define sstate-images-lock-begin
+	mkdir -p "$(BINARIES_DIR)"; exec 7>"$(BUILD_DIR)/.sstate-images.lock"; flock -x 7; $(call pkg_size_before,$(BINARIES_DIR),-images) || { flock -u 7; exit 1; }
+endef
+define sstate-images-lock-end
+	$(call pkg_size_after,$(BINARIES_DIR),-images) || { flock -u 7; exit 1; }; flock -u 7
+endef
+else
+define sstate-pkg-size-before-images
+	$(call pkg_size_before,$(BINARIES_DIR),-images) || exit 1
+endef
+define sstate-pkg-size-after-images
+	$(call pkg_size_after,$(BINARIES_DIR),-images) || exit 1
+endef
+define sstate-images-lock-begin
+	:
+endef
+define sstate-images-lock-end
+	:
+endef
+endif
+
 ################################################################################
 # Implicit targets -- produce a stamp file for each step of a package build
 ################################################################################
@@ -526,6 +630,7 @@ $(BUILD_DIR)/%/.stamp_downloaded:
 # complete entry exists. This is a separate step ordered after all dependency
 # hash steps so that dependency signatures are deterministic.
 $(BUILD_DIR)/%/.stamp_sstate_checked:
+	$(sstate-prepare-ppd-script)
 	$(Q)if [ "$(BR2_SSTATE_CACHE)" = "y" ]; then \
 		rm -f "$(@D)/.sstate-hit" "$(@D)/.sstate-overlay" "$(@D)/.sstate-excluded"; \
 		mkdir -p "$(SSTATE_STATE_DIR)" "$(SSTATE_DIR)"; \
@@ -550,6 +655,9 @@ $(BUILD_DIR)/%/.stamp_sstate_checked:
 				flock -x 9; \
 				$(call sstate-check-cache); \
 				if [ "$${SSTATE_CACHE_HIT}" = "yes" ]; then \
+					if [ -f "$(@D)/.sstate-prepare-ppd.sh" ]; then \
+						$(SHELL) "$(@D)/.sstate-prepare-ppd.sh" || exit 1; \
+					fi; \
 					$(call MESSAGE,"sstate cache hit - restoring artifacts"); \
 					$(call sstate-restore-all); \
 					if [ "$${SSTATE_CACHE_HIT}" = "yes" ]; then \
@@ -560,6 +668,8 @@ $(BUILD_DIR)/%/.stamp_sstate_checked:
 					fi; \
 					if [ "$${SSTATE_CACHE_HIT}" = "yes" ]; then \
 						touch "$(@D)/.sstate-hit"; \
+					elif [ -f "$(@D)/.sstate-prepare-ppd.sh" ]; then \
+						rm -rf "$(PER_PACKAGE_DIR)/$($(PKG)_NAME)"; \
 					fi; \
 				fi; \
 				flock -u 9 || true; \
@@ -617,10 +727,8 @@ $(BUILD_DIR)/%/.stamp_patched:
 	$(Q)touch $@
 $(BUILD_DIR)/%/.stamp_configured:
 	@$(call step_start,configure)
+	$(sstate-prepare-ppd-script)
 	$(file >$(@D)/.sstate-configure.sh,#!/bin/bash)
-	$(file >>$(@D)/.sstate-configure.sh,mkdir -p $(HOST_DIR) $(TARGET_DIR) $(STAGING_DIR) $(BINARIES_DIR))
-	$(file >>$(@D)/.sstate-configure.sh,$(call prepare-per-package-directory,$($(PKG)_FINAL_DEPENDENCIES)))
-	$(foreach hook,$($(PKG)_POST_PREPARE_HOOKS),$(file >>$(@D)/.sstate-configure.sh,cd "$(TOPDIR)")$(file >>$(@D)/.sstate-configure.sh,$(call $(hook))))
 	$(foreach hook,$($(PKG)_PRE_CONFIGURE_HOOKS),$(file >>$(@D)/.sstate-configure.sh,cd "$(TOPDIR)")$(file >>$(@D)/.sstate-configure.sh,$(call $(hook))))
 	$(file >>$(@D)/.sstate-configure.sh,$($(PKG)_CONFIGURE_CMDS))
 	$(foreach hook,$($(PKG)_POST_CONFIGURE_HOOKS),$(file >>$(@D)/.sstate-configure.sh,cd "$(TOPDIR)")$(file >>$(@D)/.sstate-configure.sh,$(call $(hook))))
@@ -628,10 +736,13 @@ $(BUILD_DIR)/%/.stamp_configured:
 	$(Q)if [ "$(BR2_SSTATE_CACHE)" = "y" ] && [ -f "$(@D)/.sstate-hit" ]; then \
 		echo ">>> $($(PKG)_NAME)  Skipping configure (sstate cache hit)"; \
 	else \
+		if [ -f "$(@D)/.sstate-prepare-ppd.sh" ]; then \
+			$(SHELL) "$(@D)/.sstate-prepare-ppd.sh" || exit 1; \
+		fi; \
 		mkdir -p "$(HOST_DIR)" "$(TARGET_DIR)" "$(STAGING_DIR)" "$(BINARIES_DIR)"; \
 		$(call pkg_size_before,$(TARGET_DIR)) || exit 1; \
 		$(call pkg_size_before,$(STAGING_DIR),-staging) || exit 1; \
-		$(call pkg_size_before,$(BINARIES_DIR),-images) || exit 1; \
+		$(sstate-pkg-size-before-images); \
 		$(call pkg_size_before,$(HOST_DIR),-host) || exit 1; \
 		$(call MESSAGE,"Configuring"); \
 		$(SHELL) "$(@D)/.sstate-configure.sh"; \
@@ -687,15 +798,21 @@ $(BUILD_DIR)/%/.stamp_images_installed:
 	@sed -i 's/^[[:space:]]*@//' "$(@D)/.sstate-install-images.sh"
 	+$(Q)if [ "$(BR2_SSTATE_CACHE)" = "y" ] && [ -f "$(@D)/.sstate-hit" ]; then \
 		echo ">>> $($(PKG)_NAME)  Skipping install to images (sstate cache hit)"; \
-	elif [ "$(BR2_SSTATE_CACHE)" = "y" ] && \
-		OVL=$$($(TOPDIR)/support/scripts/capture-overlay.sh check) && \
-		[ "$${OVL}" = "supported" ]; then \
-		$(call MESSAGE,"Installing to images directory (capturing with OverlayFS)"); \
-		$(call sstate-overlay-capture,images,$(BINARIES_DIR),$(@D)/.sstate-install-images.sh) || exit 1; \
-		touch "$(@D)/.sstate-overlay"; \
 	else \
-		$(call MESSAGE,"Installing to images directory"); \
-		$(SHELL) "$(@D)/.sstate-install-images.sh"; \
+		$(sstate-images-lock-begin); \
+		if [ "$(BR2_SSTATE_CACHE)" = "y" ] && \
+			OVL=$$($(TOPDIR)/support/scripts/capture-overlay.sh check) && \
+			[ "$${OVL}" = "supported" ]; then \
+			$(call MESSAGE,"Installing to images directory (capturing with OverlayFS)"); \
+			$(call sstate-overlay-capture,images,$(BINARIES_DIR),$(@D)/.sstate-install-images.sh) \
+				|| { flock -u 7 2>/dev/null || true; exit 1; }; \
+			touch "$(@D)/.sstate-overlay"; \
+		else \
+			$(call MESSAGE,"Installing to images directory"); \
+			$(SHELL) "$(@D)/.sstate-install-images.sh" \
+				|| { flock -u 7 2>/dev/null || true; exit 1; }; \
+		fi; \
+		$(sstate-images-lock-end); \
 	fi
 	@$(call step_end,install-image)
 	$(Q)touch $@
@@ -738,7 +855,7 @@ $(BUILD_DIR)/%/.stamp_installed:
 	else \
 		$(call pkg_size_after,$(TARGET_DIR)) || exit 1; \
 		$(call pkg_size_after,$(STAGING_DIR),-staging) || exit 1; \
-		$(call pkg_size_after,$(BINARIES_DIR),-images) || exit 1; \
+		$(sstate-pkg-size-after-images); \
 		$(call pkg_size_after,$(HOST_DIR),-host) || exit 1; \
 		$(call check_bin_arch) || exit 1; \
 		if [ "$(BR2_SSTATE_CACHE)" = "y" ] && [ ! -f "$(@D)/.sstate-excluded" ]; then \
@@ -1351,8 +1468,15 @@ $$($(2)_TARGET_EXTRACT): | $$($(2)_FINAL_EXTRACT_DEPENDENCIES)
 ifeq ($$(BR2_SSTATE_CACHE),y)
 $(1)-sstate-checked:		$$($(2)_TARGET_SSTATE_CHECKED)
 $$($(2)_TARGET_SSTATE_CHECKED): | $$(patsubst %,%-sstate-checked,$$($(2)_FINAL_RECURSIVE_DEPENDENCIES))
+ifeq ($$(BR2_PER_PACKAGE_DIRECTORIES),y)
+# PPD restore needs dependency PPDs installed and the source already
+# extracted/patched before preparing and populating this package's PPD.
+$$($(2)_TARGET_SSTATE_CHECKED): | $$($(2)_FINAL_DEPENDENCIES)
+$$($(2)_TARGET_SSTATE_CHECKED): | $$($(2)_TARGET_PATCH)
+else
 $$($(2)_TARGET_SSTATE_CHECKED): | $$($(2)_TARGET_SOURCE)
 $$($(2)_TARGET_EXTRACT):	| $$($(2)_TARGET_SSTATE_CHECKED)
+endif
 $$($(2)_TARGET_CONFIGURE):	| $$($(2)_TARGET_SSTATE_CHECKED)
 endif
 
@@ -1390,6 +1514,9 @@ ifeq ($$(BR2_SSTATE_CACHE),y)
 $(1)-sstate-checked:		$$($(2)_TARGET_SSTATE_CHECKED)
 $$($(2)_TARGET_SSTATE_CHECKED): | $$(patsubst %,%-sstate-checked,$$($(2)_FINAL_RECURSIVE_DEPENDENCIES))
 $$($(2)_TARGET_SSTATE_CHECKED): | $$($(2)_TARGET_RSYNC)
+ifeq ($$(BR2_PER_PACKAGE_DIRECTORIES),y)
+$$($(2)_TARGET_SSTATE_CHECKED): | $$($(2)_FINAL_DEPENDENCIES)
+endif
 $$($(2)_TARGET_CONFIGURE): | $$($(2)_TARGET_SSTATE_CHECKED)
 endif
 
@@ -1467,6 +1594,9 @@ ifeq ($$(BR2_SSTATE_CACHE),y)
 			mkdir -p $$($(2)_DIR)
 			rm -f $$($(2)_TARGET_SSTATE_CHECKED) $$($(2)_DIR)/.sstate-hash
 			touch $$($(2)_DIR)/.sstate-force-miss
+ifeq ($$(BR2_PER_PACKAGE_DIRECTORIES),y)
+			rm -rf $$(PER_PACKAGE_DIR)/$(1)
+endif
 endif
 
 $(1)-reinstall:		$(1)-clean-for-reinstall .WAIT $(1)
diff --git a/support/scripts/compute-hash.sh b/support/scripts/compute-hash.sh
index 9554e170eb..2b1fd73b78 100755
--- a/support/scripts/compute-hash.sh
+++ b/support/scripts/compute-hash.sh
@@ -461,7 +461,8 @@ mv -f "${STATE_DIR}/${PKG_NAME}.hash.tmp.$$" "${STATE_DIR}/${PKG_NAME}.hash"
 # Save debug log and record in the shared cache hash directory
 if [ -n "$LOG_DIR" ]; then
     mkdir -p "$LOG_DIR"
-    cp "$INPUT_FILE" "${LOG_DIR}/${PKG_NAME}-${FINAL_HASH}.log"
+    cp "$INPUT_FILE" "${LOG_DIR}/${PKG_NAME}-${FINAL_HASH}.log.tmp.$$"
+    mv -f "${LOG_DIR}/${PKG_NAME}-${FINAL_HASH}.log.tmp.$$" "${LOG_DIR}/${PKG_NAME}-${FINAL_HASH}.log"
     printf '%s\n' "$FINAL_HASH" > "${LOG_DIR}/${PKG_NAME}-${FINAL_HASH}.hash.tmp.$$"
     mv -f "${LOG_DIR}/${PKG_NAME}-${FINAL_HASH}.hash.tmp.$$" "${LOG_DIR}/${PKG_NAME}-${FINAL_HASH}.hash"
 fi
diff --git a/support/scripts/sstate-cache-test.sh b/support/scripts/sstate-cache-test.sh
index 92769654a6..4188912c03 100755
--- a/support/scripts/sstate-cache-test.sh
+++ b/support/scripts/sstate-cache-test.sh
@@ -4,8 +4,9 @@
 # Usage:
 #   sstate-cache-test.sh unit      Run fast unit tests (hash + manifest + capture)
 #   sstate-cache-test.sh smoke     Build the minimal test config cold/warm/cross-O
+#   sstate-cache-test.sh ppd       Test parallel builds with per-package directories
 #   sstate-cache-test.sh external  Test external trees, local site and overrides
-#   sstate-cache-test.sh all       Run unit, smoke and external tests
+#   sstate-cache-test.sh all       Run unit, smoke, ppd and external tests
 #
 # Environment:
 #   JOBS                 parallelism for build tests (default: 8)
@@ -666,6 +667,19 @@ test_capture() {
     assert_eq "$(cat "$tmp/restore/sub/a.txt")" "file-a" "filelist capture/restore roundtrip"
     pass "filelist capture and restore roundtrip"
 
+    mkdir -p "$tmp/hardlink-dep" "$tmp/hardlink-src" "$tmp/hardlink-restore"
+    printf 'old-content\n' > "$tmp/hardlink-dep/file.txt"
+    ln "$tmp/hardlink-dep/file.txt" "$tmp/hardlink-restore/file.txt"
+    printf 'new-content\n' > "$tmp/hardlink-src/file.txt"
+    ( cd "$tmp/hardlink-src" && tar czf "$tmp/hardlink.tar.gz" ./file.txt )
+    "$CAPTURE_SCRIPT" restore --tarball "$tmp/hardlink.tar.gz" \
+        --dest "$tmp/hardlink-restore"
+    assert_eq "$(cat "$tmp/hardlink-restore/file.txt")" "new-content" \
+        "hardlink-safe restore did not install new content"
+    assert_eq "$(cat "$tmp/hardlink-dep/file.txt")" "old-content" \
+        "restore modified a hardlinked dependency file"
+    pass "restore unlinks hardlinked destination files before extraction"
+
     "$CAPTURE_SCRIPT" filelist --tarball "$tmp/out.tar.gz" \
         --package pkg --output "$tmp/reconstructed.txt"
     assert_eq "$(cat "$tmp/reconstructed.txt")" "pkg,./sub/a.txt" \
@@ -1014,7 +1028,7 @@ test_smoke() {
         || fail "sstate-disabled build did not build normally"
     pass "sstate disabled restores original build behavior"
 
-    echo "-- sstate-cache is unavailable with per-package directories"
+    echo "-- sstate-cache can be combined with per-package directories"
     local ppddef="$tmp/defconfig-ppd"
     local ppdout="$tmp/cfg-ppd"
     { cat "$DEFCONFIG"; printf '\nBR2_PER_PACKAGE_DIRECTORIES=y\n'; } > "$ppddef"
@@ -1022,10 +1036,9 @@ test_smoke() {
         > "$tmp/ppd-defconfig.log" 2>&1
     grep -q '^BR2_PER_PACKAGE_DIRECTORIES=y$' "$ppdout/.config" \
         || fail "PPD test config did not enable per-package directories"
-    if grep -q '^BR2_SSTATE_CACHE=y$' "$ppdout/.config"; then
-        fail "sstate-cache remained enabled with per-package directories"
-    fi
-    pass "per-package directories disable sstate-cache through Kconfig"
+    grep -q '^BR2_SSTATE_CACHE=y$' "$ppdout/.config" \
+        || fail "sstate-cache was disabled with per-package directories"
+    pass "per-package directories can be combined with sstate-cache through Kconfig"
 
     echo "-- concurrent builds sharing a cache"
     local concache="$tmp/cache-concurrent"
@@ -1135,6 +1148,149 @@ test_smoke() {
     fi
 }
 
+# ---------------------------------------------------------------------------
+# Parallel PPD smoke tests
+# ---------------------------------------------------------------------------
+
+test_ppd() {
+    echo "== parallel PPD smoke tests"
+    [ -f "$DEFCONFIG" ] || fail "missing $DEFCONFIG"
+    if [ ! -x /opt/gcc-arm-9.2-2019.12-x86_64-aarch64-none-linux-gnu/bin/aarch64-none-linux-gnu-gcc ]; then
+        echo "SKIP: preinstalled ARM GNU aarch64 toolchain not available"
+        return 0
+    fi
+
+    local tmp="$WORK/ppd"
+    local def="$tmp/defconfig-ppd"
+    local cache="$tmp/cache"
+    local out="$tmp/out-a"
+    local out2="$tmp/out-b"
+    local tree="$tmp/ext"
+    mkdir -p "$tmp" "$tree/package/ext-img1/src" "$tree/package/ext-img2/src"
+    cat > "$tree/external.desc" <<'EOF'
+name: PPD_IMG
+desc: PPD images test
+EOF
+    cat > "$tree/external.mk" <<'EOF'
+include $(sort $(wildcard $(BR2_EXTERNAL_PPD_IMG_PATH)/package/*/*.mk))
+EOF
+    cat > "$tree/Config.in" <<'EOF'
+source "$BR2_EXTERNAL_PPD_IMG_PATH/package/ext-img1/Config.in"
+source "$BR2_EXTERNAL_PPD_IMG_PATH/package/ext-img2/Config.in"
+EOF
+    local n
+    for n in 1 2; do
+        cat > "$tree/package/ext-img$n/Config.in" <<EOF
+config BR2_PACKAGE_EXT_IMG$n
+	bool "ext-img$n"
+EOF
+        printf 'img %s v1\n' "$n" > "$tree/package/ext-img$n/src/img.txt"
+        cat > "$tree/package/ext-img$n/ext-img$n.mk" <<EOF
+EXT_IMG${n}_VERSION = 1.0
+EXT_IMG${n}_SITE = \$(BR2_EXTERNAL_PPD_IMG_PATH)/package/ext-img$n/src
+EXT_IMG${n}_SITE_METHOD = local
+EXT_IMG${n}_INSTALL_TARGET = NO
+EXT_IMG${n}_INSTALL_STAGING = NO
+EXT_IMG${n}_INSTALL_IMAGES = YES
+
+define EXT_IMG${n}_CONFIGURE_CMDS
+	:
+endef
+
+define EXT_IMG${n}_BUILD_CMDS
+	cp \$(<D)/img.txt \$(<D)/img-built.txt
+endef
+
+define EXT_IMG${n}_INSTALL_IMAGES_CMDS
+	\$(INSTALL) -D -m 0644 \$(<D)/img-built.txt \$(BINARIES_DIR)/ext-img$n.txt
+endef
+
+\$(eval \$(generic-package))
+EOF
+    done
+    { cat "$DEFCONFIG"; printf '\nBR2_PER_PACKAGE_DIRECTORIES=y\nBR2_PACKAGE_EXT_IMG1=y\nBR2_PACKAGE_EXT_IMG2=y\n'; } > "$def"
+
+    echo "-- parallel cold build"
+    build_config "$out" "$tmp/cold.log" "$cache" "$def" "$tree"
+    grep -q '^BR2_PER_PACKAGE_DIRECTORIES=y$' "$out/.config" \
+        || fail "PPD was not enabled in the cold build config"
+    grep -q '^BR2_SSTATE_CACHE=y$' "$out/.config" \
+        || fail "sstate-cache was not enabled in the PPD build config"
+    verify_cache_manifests "$cache" >/dev/null
+    snapshot_hashes "$out" "$tmp/hashes-cold.txt"
+    snapshot_filelists "$out" "$tmp/filelists-cold.txt"
+    [ -s "$tmp/hashes-cold.txt" ] || fail "no package hashes recorded in PPD build"
+    [ -f "$out/build/packages-file-list.txt" ] \
+        || fail "packages-file-list.txt missing after PPD cold build"
+    grep -q '^busybox,' "$out/build/packages-file-list.txt" \
+        || fail "busybox missing from packages-file-list.txt after PPD cold build"
+    [ -d "$out/per-package/busybox/target" ] \
+        || fail "busybox per-package target directory was not created"
+    assert_eq "$(cat "$out/images/ext-img1.txt")" "img 1 v1" \
+        "ext-img1 image output is wrong after PPD cold build"
+    assert_eq "$(cat "$out/images/ext-img2.txt")" "img 2 v1" \
+        "ext-img2 image output is wrong after PPD cold build"
+    for n in 1 2; do
+        local art
+        art=$(ls "$cache"/ext-img"$n"-*-images.tar.gz 2>/dev/null | head -n1)
+        [ -n "$art" ] || fail "ext-img$n images artifact was not published"
+        assert_eq "$(tar tzf "$art" | LC_ALL=C sort | tr '\n' ' ')" "./ext-img$n.txt " \
+            "ext-img$n images artifact contains unexpected files"
+    done
+    pass "parallel PPD cold build produced valid cache manifests and PPD contents"
+
+    echo "-- parallel warm rebuild after make clean"
+    make -s -C "$TOPDIR" O="$out" clean > "$tmp/clean.log" 2>&1
+    if ! BR2_SSTATE_CACHE_DIR="$cache" make -C "$TOPDIR" O="$out" \
+        BR2_EXTERNAL="$tree" -j"$JOBS" > "$tmp/warm.log" 2>&1; then
+        tail -60 "$tmp/warm.log" >&2
+        fail "parallel PPD warm build failed"
+    fi
+    snapshot_hashes "$out" "$tmp/hashes-warm.txt"
+    diff -u "$tmp/hashes-cold.txt" "$tmp/hashes-warm.txt" \
+        || fail "package hashes changed between PPD cold and warm builds"
+    snapshot_filelists "$out" "$tmp/filelists-warm.txt"
+    diff -u "$tmp/filelists-cold.txt" "$tmp/filelists-warm.txt" \
+        || fail "package file lists changed on PPD cache hit"
+    assert_hits_were_restore_only "$tmp/warm.log"
+    local hits
+    hits=$(grep -c "sstate cache hit - restoring artifacts" "$tmp/warm.log" || true)
+    [ "$hits" -gt 0 ] || fail "parallel PPD warm rebuild did not use the cache"
+    [ -f "$out/target/bin/busybox" ] || fail "target busybox missing after PPD warm build"
+    [ -x "$out/host/bin/patchelf" ] || fail "host patchelf missing after PPD warm build"
+    "$out/host/bin/patchelf" --version >/dev/null 2>&1 \
+        || fail "restored host patchelf does not execute after PPD warm build"
+    assert_eq "$(cat "$out/images/ext-img1.txt")" "img 1 v1" \
+        "ext-img1 image output was not restored after PPD warm build"
+    assert_eq "$(cat "$out/images/ext-img2.txt")" "img 2 v1" \
+        "ext-img2 image output was not restored after PPD warm build"
+    verify_cache_manifests "$cache" >/dev/null
+    pass "parallel PPD warm rebuild restored cache and finalized output ($hits hits)"
+
+    echo "-- parallel PPD cross-output relocation"
+    mv "$out" "$out-retired"
+    build_config "$out2" "$tmp/cross.log" "$cache" "$def" "$tree"
+    snapshot_hashes "$out2" "$tmp/hashes-cross.txt"
+    diff -u "$tmp/hashes-cold.txt" "$tmp/hashes-cross.txt" \
+        || fail "package hashes differ across PPD output directories"
+    snapshot_filelists "$out2" "$tmp/filelists-cross.txt"
+    diff -u "$tmp/filelists-cold.txt" "$tmp/filelists-cross.txt" \
+        || fail "package file lists differ across PPD output directories"
+    assert_hits_were_restore_only "$tmp/cross.log"
+    if grep -aq "WARNING: sstate relocation failed" "$tmp/cross.log"; then
+        fail "sstate relocation reported an error in PPD cross-output build"
+    fi
+    hits=$(grep -c "sstate cache hit - restoring artifacts" "$tmp/cross.log" || true)
+    [ "$hits" -gt 0 ] || fail "PPD cross-output build did not use the cache"
+    assert_relocated "$out" "$out2"
+    assert_eq "$(cat "$out2/images/ext-img1.txt")" "img 1 v1" \
+        "ext-img1 image output was not restored after PPD cross-output build"
+    assert_eq "$(cat "$out2/images/ext-img2.txt")" "img 2 v1" \
+        "ext-img2 image output was not restored after PPD cross-output build"
+    mv "$out-retired" "$out"
+    pass "parallel PPD cross-output build relocated and restored from cache ($hits hits)"
+}
+
 # ---------------------------------------------------------------------------
 # External tree / local-site / override smoke tests
 # ---------------------------------------------------------------------------
@@ -1355,6 +1511,9 @@ main() {
         smoke)
             test_smoke
             ;;
+        ppd)
+            test_ppd
+            ;;
         external)
             test_external
             ;;
@@ -1367,13 +1526,14 @@ main() {
             test_relocate
             test_capture
             test_smoke
+            test_ppd
             test_external
             ;;
         -h|--help)
             sed -n '2,22p' "$0"
             ;;
         *)
-            echo "Usage: $0 {unit|smoke|external|all}" >&2
+            echo "Usage: $0 {unit|smoke|ppd|external|all}" >&2
             exit 1
             ;;
     esac
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
