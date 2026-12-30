Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3A2F606A683
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 12:50:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=UnoNgZBD;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=nybT19x4
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D3ADC606F5;
	Wed, 30 Dec 2026 12:50:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gNbmetykP_zq; Wed, 30 Dec 2026 12:49:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org A5CFE60822
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798634966;
	b=E3Cuijuhe2amtAS9STXJ6vLlVdOE5ljV/p5ysPO60ODAHCxM6OZjYfYJMhNfU2r5eXgT
	 x+E2lsX5Rr12+9NsCztCVGUN6ueha9PVKct1y2ykaW6OkWHhDfaY5B7D5poh990x1aHXE
	 J7YU2v3iAIG8VFKQNIp1HtUmLc0af7UB2yo56TrK8gCEsmZbdq6oeoQOjelpUO8a8JlAK
	 BPmf0Am+JWg/QzC2wkQtvzlkrnvGke3boWoK25kpzK4qkCGIpgX9Kzk0LP+oVc4zEqVRS
	 SCMNPTcz3gKAy6mFLAv6nNLqcU5B9A7OBqNUBbmsJOcsOOTLv1zkkBqK1XcgYRlGa3g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798634966;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=NP+ieqVT+qVxH+gDB5afmytkPo0Apy7kCalSb+3I+bA=;
	b=PmyV2DLmBd/jbNz3QiapiLMGEzB+wDTOVhA8dbYbTyrJpVcXPG/2nCp6r35z2UAsc6xS
	 /4f1CIvNDeEVdyiBPRrd1oLplNNGze/tgR+mksxdXPMGNXrOe74cqBF8gT9ZHIHJzqB87
	 ZJNv4WSramH/3gniEsFNvzMCRs+bgKgc9M01wteRw9Sf3ngI+4RVgbuaKZQX29gYNdrHL
	 oYFyZVLxINUxSUm3y8Npy/4+zYGv8QGPEhBESc5OIF2WLpjp5Hyu2zRPuK4P1PuxNmWx+
	 CwMoNdg+DpJFG4Q7WprVKQNGkaKq8IsQibHa4CvIEQdxhZQ7/hP/iXJrB3fhk+l02HQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798634966;
	bh=NP+ieqVT+qVxH+gDB5afmytkPo0Apy7kCalSb+3I+bA=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=UnoNgZBDTJlyCk6XToqM6RaiuzKJ+hbkN3woZ48TMwvnmnNwo6B64DvulMcaQB+qF
	 +5CRBnACHbBzP++jMaycUXUdKiJcbYTFFLyO7YlkpW888eLvH0WniLkl2RRWyBQQDw
	 I9NdAVOYNwArCQy23lqy324UP99z06S2P2RWqJoTzuFbeblmSx8I2ALzyRMPmHSB68
	 hgCZou7yjOhmd7SvZFnsqmhylrMFa1lY9xmTzuN1jiCHwZB4CXHbWM7vAR2bxyei0J
	 FjH+tQi1SwwMl9xb4V4/GvW7G0DO+st8AzgEAAqmpcF/oePgBr3VZ0wcBuh4kFDoa7
	 54uJDWZG326yQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A5CFE60822;
	Wed, 30 Dec 2026 12:49:26 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id E8ABB91C
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:49:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id CE0704015C
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:49:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QqSy4LyE1K44 for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 12:49:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org DC97D400AF
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::434"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::434; helo=mail-wr1-x434.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=nybT19x4
Received: from mail-wr1-x434.google.com (mail-wr1-x434.google.com
 [IPv6:2a00:1450:4864:20::434])
 by smtp2.osuosl.org (Postfix) with ESMTPS id DC97D400AF
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:49:22 +0000 (UTC)
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-4eff3b8cf92so4011674f8f.0
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 04:49:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798634960; x=1799239760;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=657qYbIEkn85VDGLbJw1Ta29fVoUCiGF2U/hdaHrGLU=;
 b=nybT19x4oBZzwKANUwioyk3FLNXb7lkn7gjXUDNfjUI9DJZoYbgNMAsZt8enrm24Hr
 nitVwL+diK3aq6AvWXBHhqn2BzpBDkoJRJBCiiflfs5vqLp1EvWWMcCWcmy463eFlj/E
 Yz1HxXBDlGe0kKHi10mIs8FoMtD3YLZVpEDww=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798634960; x=1799239760;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=657qYbIEkn85VDGLbJw1Ta29fVoUCiGF2U/hdaHrGLU=;
 b=VKZwOmzRMCSgLvci90Vdeib4CHd7AUm7FZZp5rAX84N332P+HjM+6/x/yzNzXJfrU3
 wJya9b9D443lp7rRp36C60EWGAGj0qNNNVSQrPnqPGo/qZqJi2xWzGXpjBH7K8FXgAlu
 WMngWl1Ax6CCIY7xKNPtuz6EZF9o9sqTYBVBasLCJy0YsXjtY1ASu+/nlnjuyK2PxcNt
 eTX4VBCUMPCIj/4qCkDAHwVV7eenDts2hiKIpbSVmm3mmTtwmO0qB4RSOqp5LQzz3dWB
 YF+IDHnNDm09/QZ8RdANf3WLaiPwzyFUa0w3bhYxQWO3fmoyyD/h8YIyRvj0mlKFEkia
 rpdA==
X-Gm-Message-State: AB4q+uECc0D1FHf9W80H2PVuvmGQOeSdXOKe/zEDCZzUTJLd3a5yEHBW
 8K21DL3PYjiBR/2/+kP164oNJCTDiCy/YMTDhwHImMuLKqnhJIwjnKvDoBILY8Br6ZSdi8400qy
 6jARuhFs=
X-Gm-Gg: AZFdTZfscxNCeer9tM1yjz2+BR/62E2UhE1UIs40QOkektbLA09zJxbtbEbXRu5/jcS
 lPhB06nbFvccnoI4wxJfhHjemiL2P3zv7DLtzV/6EBGJCR4KpNU6eBaYPwblL0N/fcYQDxypiY+
 1jMkNIDn0en8XAFNsKVaHn3+GEA+SXn57A6RwOJsz2uH1VGTQf0L0diOd6f1VeRqWvahFner/Ji
 F7INcibZ64RbjOpw+zdNQ2J6C7L4b1cIyXa6ej5h6qKqADPnOyTugsPWu8eGEbIYZx7pkBXX9pw
 RWBoDwPipzqJ9Fb4TfNvs/YhKZ/gYsdpbWyyqTA1wSePbuVxWC2vL1w84PH8rvPXwQt1vzs4dOR
 TT+xKnev1fiS/1YxKEGKgxv0yZRnEfHB7lhy0hkBm8AsYvDF0RcRE1JjNOUpmnm1N+yQzDlbWR3
 a4mBUtCw0skzSCQMsw+DJj4Pks0e+aAg8Wz3DA2e5dEltOzeGWFnewthvRawpQaXySgDAWsO/oA
 8qii00xnSR6kQUGkBxLv/YgakutybiN8LnRyw5hOeXFGeA5URvA2uSjT3glgAxXP/CHL6uBy9ZV
 idgbGv4uZq+JbAjBIiiFpBSPfoAmsvDLnbhBRGaCZKiFAGapbuQdBRiO0DvcNAOJ0j4uSF4esjm
 n0rKuOhXrOLqeLZHXZjhTHWNvA9rrPXy9s9LUEvG7gWz54FNVc549jPpy6YSKkGxv4WujiNJFN3
 w=
X-Received: by 2002:a05:600c:468a:b0:4bd:c197:b827 with SMTP id
 5b1f17b1804b1-4bdcf8b7635mr439248835e9.25.1798634960252; 
 Wed, 30 Dec 2026 04:49:20 -0800 (PST)
Received: from panicking.amarulasolutions.com
 (mob-31-26-90-208.net.vodafone.it. [31.26.90.208])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf2a0125d5sm480272085e9.0.2026.12.30.04.49.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 04:49:19 -0800 (PST)
From: Michael Trimarchi <michael@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: linux-amarula@amarulasolutions.com, thomas.petazzoni@bootlin.com,
 giulio.benetti@benettiengineering.com,
 Michael Trimarchi <michael@amarulasolutions.com>
Date: Wed, 30 Dec 2026 13:48:18 +0100
Message-ID: <20261230124832.885341-21-michael@amarulasolutions.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230124832.885341-1-michael@amarulasolutions.com>
References: <20261230124832.885341-1-michael@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v3 20/29] sstate-cache: support parallel builds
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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
baseline or restoring cached files. Prepare the package PPD directly
from the sstate-checked step (copy dependency PPDs and run post-prepare
fixups), keep the configure recipe preparing PPDs only for non-sstate
builds, and order the PPD sstate-checked step after dependency install
targets and extract/patch so those inputs exist first. If a restore
fails after preparing the PPD, discard the package PPD and mark it for
re-preparation so the normal miss path rebuilds from a clean snapshot.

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
 package/pkg-generic.mk               | 182 ++++++++++++++++++++++-----
 support/scripts/compute-hash.sh      |   3 +-
 support/scripts/sstate-cache-test.sh | 174 +++++++++++++++++++++++--
 4 files changed, 324 insertions(+), 44 deletions(-)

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
index 5c90f7a7d6..047732be0c 100644
--- a/package/pkg-generic.mk
+++ b/package/pkg-generic.mk
@@ -296,32 +296,68 @@ define sstate-check-cache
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
-			$(TOPDIR)/support/scripts/sstate-artifacts.sh restore \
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
+						  $(TOPDIR)/support/scripts/sstate-artifacts.sh restore \
+							--tarball "$(SSTATE_DIR)/$$SSTATE_FILE" \
+							--dest "$$SSTATE_DEST" ) || SSTATE_RESTORE_FAIL=1; \
+					else \
+						$(TOPDIR)/support/scripts/sstate-artifacts.sh restore \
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
+					  $(TOPDIR)/support/scripts/sstate-artifacts.sh restore \
+						--tarball "$(SSTATE_DIR)/$$SSTATE_FILE" \
+						--dest "$$SSTATE_DEST" ) & \
+				else \
+					$(TOPDIR)/support/scripts/sstate-artifacts.sh restore \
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
@@ -418,16 +454,26 @@ define sstate-create-artifacts
 		: > "$$combined"; \
 		[ ! -f "$$file_list" ] || cat "$$file_list" >> "$$combined"; \
 		[ ! -f "$$dir_list" ] || cat "$$dir_list" >> "$$combined"; \
-		$(TOPDIR)/support/scripts/sstate-artifacts.sh capture \
-			--file-list "$$combined" \
-			--output "$(SSTATE_DIR)/$${PNAME}-$${HASH}-$${phase}.tar.gz" \
-			--dest "$$dest"; \
+		if [ "$$phase" = "images" ]; then \
+			( exec 7>"$(BUILD_DIR)/.sstate-images.lock"; \
+			  flock -x 7; \
+			  $(TOPDIR)/support/scripts/sstate-artifacts.sh capture \
+				--file-list "$$combined" \
+				--output "$(SSTATE_DIR)/$${PNAME}-$${HASH}-$${phase}.tar.gz" \
+				--dest "$$dest" ) \
+			|| { rm -f "$$combined"; exit 1; }; \
+		else \
+			$(TOPDIR)/support/scripts/sstate-artifacts.sh capture \
+				--file-list "$$combined" \
+				--output "$(SSTATE_DIR)/$${PNAME}-$${HASH}-$${phase}.tar.gz" \
+				--dest "$$dest"; \
+		fi; \
 		rm -f "$$combined"; \
 	done
 endef
 
 ################################################################################
-# Package phase recipe bodies
+# Package phase recipe bodies and PPD helpers
 ################################################################################
 
 # Non-empty when sstate-cache is enabled and the package hit marker exists.
@@ -456,11 +502,9 @@ endef
 
 define sstate-configure-body
 	$(Q)mkdir -p $(HOST_DIR) $(TARGET_DIR) $(STAGING_DIR) $(BINARIES_DIR)
-	$(call prepare-per-package-directory,$($(PKG)_FINAL_DEPENDENCIES))
-	$(foreach hook,$($(PKG)_POST_PREPARE_HOOKS),$(call $(hook))$(sep))
 	@$(call pkg_size_before,$(TARGET_DIR)) || exit 1
 	@$(call pkg_size_before,$(STAGING_DIR),-staging) || exit 1
-	@$(call pkg_size_before,$(BINARIES_DIR),-images) || exit 1
+	@$(sstate-pkg-size-before-images)
 	@$(call pkg_size_before,$(HOST_DIR),-host) || exit 1
 	@$(call MESSAGE,"Configuring")
 	$(foreach hook,$($(PKG)_PRE_CONFIGURE_HOOKS),$(call $(hook))$(sep))
@@ -538,9 +582,64 @@ define sstate-install-images-body
 	$(foreach hook,$($(PKG)_POST_INSTALL_IMAGES_HOOKS),$(call $(hook))$(sep))
 endef
 
+ifeq ($(BR2_PER_PACKAGE_DIRECTORIES),y)
+define sstate-ppd-prepare
+	$(Q)mkdir -p "$(HOST_DIR)" "$(TARGET_DIR)" "$(STAGING_DIR)" "$(BINARIES_DIR)"
+	$(call prepare-per-package-directory,$($(PKG)_FINAL_DOWNLOAD_DEPENDENCIES))
+	$(call prepare-per-package-directory,$($(PKG)_FINAL_EXTRACT_DEPENDENCIES))
+	$(call prepare-per-package-directory,$($(PKG)_FINAL_PATCH_DEPENDENCIES))
+	$(call prepare-per-package-directory,$($(PKG)_FINAL_DEPENDENCIES))
+	$(foreach hook,$($(PKG)_POST_PREPARE_HOOKS),$(call $(hook))$(sep))
+endef
+else
+define sstate-ppd-prepare
+endef
+endif
+
+ifeq ($(BR2_SSTATE_CACHE),y)
+define sstate-configure-prepare
+endef
+else
+define sstate-configure-prepare
+	$(call prepare-per-package-directory,$($(PKG)_FINAL_DEPENDENCIES))
+	$(foreach hook,$($(PKG)_POST_PREPARE_HOOKS),$(call $(hook))$(sep))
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
+define sstate-install-images-run
+	$(Q)mkdir -p "$(BINARIES_DIR)"
+	+$(Q)flock "$(BUILD_DIR)/.sstate-images.lock" \
+		$(MAKE) -C $(TOPDIR) --no-print-directory $(EXTRAMAKEARGS) \
+		SSTATE_DIR="$(SSTATE_DIR)" $(@D)/.stamp_images_installed_locked
+endef
+else
+define sstate-pkg-size-before-images
+	$(call pkg_size_before,$(BINARIES_DIR),-images) || exit 1
+endef
+define sstate-pkg-size-after-images
+	$(call pkg_size_after,$(BINARIES_DIR),-images) || exit 1
+endef
 define sstate-install-images-run
 	$(sstate-install-images-body)
 endef
+endif
+
+$(BUILD_DIR)/%/.stamp_images_installed_locked: $(BUILD_DIR)/%/.stamp_built
+	@$(call pkg_size_before,$(BINARIES_DIR),-images) || exit 1
+	$(sstate-install-images-body)
+	@$(call pkg_size_after,$(BINARIES_DIR),-images) || exit 1
 
 ################################################################################
 # Implicit targets -- produce a stamp file for each step of a package build
@@ -575,6 +674,7 @@ $(BUILD_DIR)/%/.stamp_downloaded:
 # complete entry exists. This is a separate step ordered after all dependency
 # hash steps so that dependency signatures are deterministic.
 $(BUILD_DIR)/%/.stamp_sstate_checked:
+	$(sstate-ppd-prepare)
 	$(Q)if [ "$(BR2_SSTATE_CACHE)" = "y" ]; then \
 		rm -f "$(@D)/.sstate-hit" "$(@D)/.sstate-excluded"; \
 		mkdir -p "$(SSTATE_STATE_DIR)" "$(SSTATE_DIR)"; \
@@ -609,6 +709,9 @@ $(BUILD_DIR)/%/.stamp_sstate_checked:
 					fi; \
 					if [ "$${SSTATE_CACHE_HIT}" = "yes" ]; then \
 						touch "$(@D)/.sstate-hit"; \
+					elif [ "$(BR2_PER_PACKAGE_DIRECTORIES)" = "y" ]; then \
+						rm -rf "$(PER_PACKAGE_DIR)/$($(PKG)_NAME)"; \
+						touch "$(@D)/.sstate-reprepare-ppd"; \
 					fi; \
 				fi; \
 				flock -u 9 || true; \
@@ -651,6 +754,9 @@ $(BUILD_DIR)/%/.stamp_patched:
 
 $(BUILD_DIR)/%/.stamp_configured:
 	@$(call step_start,configure)
+	$(if $(wildcard $(@D)/.sstate-reprepare-ppd),@rm -f "$(@D)/.sstate-reprepare-ppd")
+	$(if $(wildcard $(@D)/.sstate-reprepare-ppd),$(sstate-ppd-prepare))
+	$(sstate-configure-prepare)
 	$(if $(SSTATE_PHASE_HIT),\
 		@echo ">>> $($(PKG)_NAME)  Skipping configure (sstate cache hit)",\
 		$(sstate-configure-body))
@@ -698,7 +804,7 @@ $(BUILD_DIR)/%/.stamp_installed:
 	else \
 		$(call pkg_size_after,$(TARGET_DIR)) || exit 1; \
 		$(call pkg_size_after,$(STAGING_DIR),-staging) || exit 1; \
-		$(call pkg_size_after,$(BINARIES_DIR),-images) || exit 1; \
+		$(sstate-pkg-size-after-images); \
 		$(call pkg_size_after,$(HOST_DIR),-host) || exit 1; \
 		$(call check_bin_arch) || exit 1; \
 		if [ "$(BR2_SSTATE_CACHE)" = "y" ] && [ ! -f "$(@D)/.sstate-excluded" ]; then \
@@ -1311,8 +1417,15 @@ $$($(2)_TARGET_EXTRACT): | $$($(2)_FINAL_EXTRACT_DEPENDENCIES)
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
 
@@ -1350,6 +1463,9 @@ ifeq ($$(BR2_SSTATE_CACHE),y)
 $(1)-sstate-checked:		$$($(2)_TARGET_SSTATE_CHECKED)
 $$($(2)_TARGET_SSTATE_CHECKED): | $$(patsubst %,%-sstate-checked,$$($(2)_FINAL_RECURSIVE_DEPENDENCIES))
 $$($(2)_TARGET_SSTATE_CHECKED): | $$($(2)_TARGET_RSYNC)
+ifeq ($$(BR2_PER_PACKAGE_DIRECTORIES),y)
+$$($(2)_TARGET_SSTATE_CHECKED): | $$($(2)_FINAL_DEPENDENCIES)
+endif
 $$($(2)_TARGET_CONFIGURE): | $$($(2)_TARGET_SSTATE_CHECKED)
 endif
 
@@ -1430,6 +1546,9 @@ ifeq ($$(BR2_SSTATE_CACHE),y)
 			mkdir -p $$($(2)_DIR)
 			rm -f $$($(2)_TARGET_SSTATE_CHECKED) $$($(2)_DIR)/.sstate-hash
 			touch $$($(2)_DIR)/.sstate-force-miss
+ifeq ($$(BR2_PER_PACKAGE_DIRECTORIES),y)
+			rm -rf $$(PER_PACKAGE_DIR)/$(1)
+endif
 endif
 
 $(1)-reinstall:		$(1)-clean-for-reinstall .WAIT $(1)
@@ -1450,6 +1569,7 @@ $$($(2)_TARGET_INSTALL):		PKG=$(2)
 $$($(2)_TARGET_INSTALL_TARGET):		PKG=$(2)
 $$($(2)_TARGET_INSTALL_STAGING):	PKG=$(2)
 $$($(2)_TARGET_INSTALL_IMAGES):		PKG=$(2)
+$$($(2)_TARGET_INSTALL_IMAGES)_locked:	PKG=$(2)
 $$($(2)_TARGET_INSTALL_HOST):		PKG=$(2)
 $$($(2)_TARGET_BUILD):			PKG=$(2)
 $$($(2)_TARGET_CONFIGURE):		PKG=$(2)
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
index 0d10c8065e..cc843c9394 100755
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
@@ -996,7 +1010,7 @@ test_smoke() {
         || fail "sstate-disabled build did not build normally"
     pass "sstate disabled restores original build behavior"
 
-    echo "-- sstate-cache is unavailable with per-package directories"
+    echo "-- sstate-cache can be combined with per-package directories"
     local ppddef="$tmp/defconfig-ppd"
     local ppdout="$tmp/cfg-ppd"
     { cat "$DEFCONFIG"; printf '\nBR2_PER_PACKAGE_DIRECTORIES=y\n'; } > "$ppddef"
@@ -1004,10 +1018,9 @@ test_smoke() {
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
@@ -1117,6 +1130,149 @@ test_smoke() {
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
@@ -1337,6 +1493,9 @@ main() {
         smoke)
             test_smoke
             ;;
+        ppd)
+            test_ppd
+            ;;
         external)
             test_external
             ;;
@@ -1349,13 +1508,14 @@ main() {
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
