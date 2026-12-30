Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 418CC606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 12:49:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Ck/i4YX8;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=GsIuZC66
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1B1726072C;
	Wed, 30 Dec 2026 12:49:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eEJpnWDW0g3J; Wed, 30 Dec 2026 12:48:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 87CE46071B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798634935;
	b=q+rLv7aaseJrcPMf6bkpWrf8gkbO6E4BwpIVMjqQQcSaqLxpqSaoMuIYlLELEsU0k0Ab
	 X9Ru+7dzq49dsrs5lTF/HKTJCWwliO+jC3l9+39/qyZ3/EgnYR96o9KFrIAzzwGo8Hv4A
	 ztagQBhNN88LVQCX6eBTg0B4N58+8s3ByW9d3+RKxNH+7WHrrgNLk8dRxE9i6rVYQGwgw
	 PeR1cURq+2YE8qSLEqCeU8Dp9yruAnoo9vyvzbs90pNUE2lMwFOHUoOGVhRISySurpFLH
	 hAAFFPc+cc8sjb98jqqV0ThFg7uyahBi2zyYGqUSqReIHcrdak31ntLJTofSwxxuFzA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798634935;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=1mJsG8peGX3J3/YflrcqsptsAO2ijNuQzHnwm781nsY=;
	b=skA/fcAhwzrfwV52sLcs7pstDNAOWIrLcqj6x1oQZCYE/XdIkvVrcl3g1JhR/MFPjk/s
	 +PETTd0EKPNAoqD5tbii3SGTVXehGx5l13A+eMvIADnBXVyI8lcgw6raHRQFSU1VzSem/
	 rlt0n1wzsMdmG+H2gajbuVykCW0QtrIcqQy0L8GYcUlKbrCPPPkuz/lVOxG6xwtu/hjow
	 rlHm4iKRdjr45NTxOcZOn73/57uaSt3JzbzAEKMCgjaDFilYMHM7N1deKJNpEAr3NKHcw
	 ueM9CTbAmU4+6oooz4kD9EKN3XCK274EX/vGSXxZKB0M7zWseRNdNBvWo5vGEsonSCA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798634935;
	bh=1mJsG8peGX3J3/YflrcqsptsAO2ijNuQzHnwm781nsY=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Ck/i4YX88Ma3nvFci73HlcwGmZ7nZ1qz8IpdNrdvpsLaMkbyB1le3yRevxoj9/fW3
	 MwdC+n10sbF+8GgjXHZSdy1YLJaC0emWLc9dQ+jUua76rRU6sBeUbVjoHVFpr5PRYX
	 g42vo23MpEIySd6ZHxUxQhE/WxDgmjeGriHv8+cjZtxbSZiVs/m452gORVRvG/LV1a
	 xxTfQzx1MZJU1djZBnzxh3y8pPYUY3sHfpDF4TEcLAtdosWZ5zrZtu7amlJN5DbfwU
	 4wcoB3VzU5v5yq3PtyIatqCada292VjBpyaLkLjFhBaMLtd5AaRXvjUcEdUkg30220
	 p0bB9P7kEtsOw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 87CE46071B;
	Wed, 30 Dec 2026 12:48:55 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id B338D1A6
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:48:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 98FC3401D4
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:48:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5S1jr7W7ajCn for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 12:48:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 7E228400AF
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32c; helo=mail-wm1-x32c.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=GsIuZC66
Received: from mail-wm1-x32c.google.com (mail-wm1-x32c.google.com
 [IPv6:2a00:1450:4864:20::32c])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7E228400AF
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:48:49 +0000 (UTC)
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4bdb779be7fso47293875e9.1
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 04:48:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798634928; x=1799239728;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=X+08spBCz+PnltTDocbPEz9W5s41c+NoXk/klxPo96k=;
 b=GsIuZC66iNGlWG7ic/Q3XouFWkvM8B6QRtG+2842KSk1aYjdQkTHDPtuc0JNhVWR/Y
 eadXXq/b5G75wkZwK+U9C3Ygt+dZVH6CrlNEhiRzEFKi9mbXTcfPst67zaOGt7pFeFc4
 pr8JKwMMSOjpYtbJVZbxvnYtgfScbNlZF0WGA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798634928; x=1799239728;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=X+08spBCz+PnltTDocbPEz9W5s41c+NoXk/klxPo96k=;
 b=WLfNwMagYak+O+IX/jqNmV9Hl/vMRMgpymjYQWkTtYlkG1lUg18cGiyIR8mDN8hQpB
 dB7WcnWvJgcm5UU75AVHHElifN0aX1VfpYiv1SPcnsnq+31aaicsdnnpIwST4mu7FD+S
 vnPPxnP7HPBt46U1idtfe84pOapKyWJ6glaQoFreik8kmFpF4m7crVIZSVIzHe4+r2ZV
 crmcr4a8OoXPboAF8dps+4u2ugu/xtZ9cVmQsllZ0AuQ8V4YKplDwlKMSX4vwfMtjW87
 m+hz4rdopJEmT68cIlfQO0GIF05zl9I/j5o7QU3YZzx/CBa/zzTq3axZ8UcdT1Wa4SMJ
 sCmw==
X-Gm-Message-State: AB4q+uFG2vOeP8lk6IiE0PE1jjARh8njIki/O18NjxayEhaYlJGp2vm9
 ClM8v/h3rXjyyQ4vLpv/T63kaWCsnF6mUbBHcZfG8GjNlA05zBzBvKnunJorRFpK+MrCLL12+lq
 hcHj667E=
X-Gm-Gg: AZFdTZeozvtB3N6dkFBP6t/YvvzvouEv1/uhVp+QHjJCBTF9lFeldaNgXOh26TMPi8q
 Xwsa8oV92WwZYs21OFA35gs3TRYfi0BoxS8sG9HHZeXCapf8HlbWZLLm1BpyP/fKnWkJE3Fxdx5
 EgFItT65jLEN9y47kTXUg4wonscKR+3moWWG1xej9LWqUQlLazfc3c3Z35nmyCIqQpdQ07nuny0
 DHt5iGmCfQp20mAVeIxvZJ6qInGUY2FUfHsSwkHndSSZqQhN9hHus1uM9pnQZp+zD560c9OGudx
 UCffsLQ2k9oZwKvaZmguhQgzxZuxPbOCgaVCS9rR1SsYufzvMPraJLBw1VcNcbdFi3HQui0wPLF
 jN643ZphxQLm8Uup5bOxQYp7PLTqQ3UzPXLEExVV6U3Y2IimHVMab1UlnTOqGr2vOMO3WyuoeW0
 ++jyMZ4WCnLh2V4/oBj/3rngeqtok4uuwTTWs0kCtbhI5mKNXzVSSddsghoV9USOYs46CRGT/pL
 mIDAHmth6gO7h+EqMPV1a9816EimgwrdhTgdDeJzEHJBmczVcdTFdI6jNOSwar1ER5tunBZ31bA
 wb2uv6RgMwczQ+HXIjfRiMIdiR7xtkiF3AuBzRlqjuHZB9pF6VeD5PjykUMOibp2H2fjPVSV1xG
 W0vUHXeARRPOW8f2YiLrfdoFVZ93JFQPuR7ODrfrRJj/1ZVgrPWacsPEpp1bTmgU9VFImmwjoOp
 M=
X-Received: by 2002:a05:600c:4f56:b0:4bc:309d:86a8 with SMTP id
 5b1f17b1804b1-4bdcf8b762amr435416045e9.9.1798634927701; 
 Wed, 30 Dec 2026 04:48:47 -0800 (PST)
Received: from panicking.amarulasolutions.com
 (mob-31-26-90-208.net.vodafone.it. [31.26.90.208])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf2a0125d5sm480272085e9.0.2026.12.30.04.48.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 04:48:47 -0800 (PST)
From: Michael Trimarchi <michael@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: linux-amarula@amarulasolutions.com, thomas.petazzoni@bootlin.com,
 giulio.benetti@benettiengineering.com,
 Michael Trimarchi <michael@amarulasolutions.com>
Date: Wed, 30 Dec 2026 13:48:03 +0100
Message-ID: <20261230124832.885341-6-michael@amarulasolutions.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230124832.885341-1-michael@amarulasolutions.com>
References: <20261230124832.885341-1-michael@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v3 05/29] package/pkg-generic.mk: integrate
 shared state cache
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

Compute each package's state signature in a dedicated checked stamp
ordered after its recursive dependencies. On a cache hit, verify and
restore the cached phase artifacts and skip the configure, build and
install steps. On a cache miss, track installed files and new
directories, capture the phase artifacts, publish the completion
manifest under a per-package lock, and relocate restored files when
reusing a cache across output directories.

Add host-patchelf as a dependency when sstate-cache is enabled so that
restored binaries can be relocated before any package is processed. Keep
the original behavior when sstate-cache is disabled.

Assisted-By: LLM
Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
---
 package/pkg-generic.mk | 600 +++++++++++++++++++++++++++++++----------
 1 file changed, 462 insertions(+), 138 deletions(-)

diff --git a/package/pkg-generic.mk b/package/pkg-generic.mk
index c11afe1068..a6db4c0545 100644
--- a/package/pkg-generic.mk
+++ b/package/pkg-generic.mk
@@ -1,3 +1,29 @@
+#
+# Some packages install libtool .la files alongside any installed
+# libraries. These .la files sometimes refer to paths relative to the
+# sysroot, which libtool will interpret as absolute paths to host
+# libraries instead of the target libraries. Since this is not what we
+# want, these paths are fixed by prefixing them with $(STAGING_DIR).
+# As we configure with --prefix=/usr, this fix needs to be applied to
+# any path that starts with /usr.
+#
+# To protect against the case that the output or staging directories or
+# the pre-installed external toolchain themselves are under /usr, we first
+# substitute away any occurrences of these directories with @BASE_DIR@,
+# @STAGING_DIR@ and @TOOLCHAIN_EXTERNAL_INSTALL_DIR@ respectively.
+#
+# Note that STAGING_DIR can be outside BASE_DIR when the user sets
+# BR2_HOST_DIR to a custom value. Note that TOOLCHAIN_EXTERNAL_INSTALL_DIR
+# can be under @BASE_DIR@ when it's a downloaded toolchain, and can be
+# empty when we use an internal toolchain.
+#
+$(BUILD_DIR)/%/.stamp_staging_installed:
+	@$(call step_start,install-staging)
+	$(if $(SSTATE_PHASE_HIT),\
+		@echo ">>> $($(PKG)_NAME)  Skipping install to staging (sstate cache hit)",\
+		$(sstate-install-staging-body))
+	@$(call step_end,install-staging)
+	$(Q)touch $@
 ################################################################################
 # Generic package infrastructure
 #
@@ -58,8 +84,10 @@ GLOBAL_INSTRUMENTATION_HOOKS += step_time
 # This hook checks that host packages that need libraries that we build
 # have a proper DT_RPATH or DT_RUNPATH tag
 define check_host_rpath
-	$(if $(filter install-host,$(2)),\
-		$(if $(filter end,$(1)),support/scripts/check-host-rpath $(3) $(HOST_DIR) $(PER_PACKAGE_DIR)))
+		$(if $(filter install-host,$(2)),\
+			$(if $(filter end,$(1)),\
+				$(if $(wildcard $($(PKG)_DIR)/.sstate-hit),,\
+					support/scripts/check-host-rpath $(3) $(HOST_DIR) $(PER_PACKAGE_DIR))))
 endef
 GLOBAL_INSTRUMENTATION_HOOKS += check_host_rpath
 
@@ -121,24 +149,45 @@ endif  # PPD
 # $(1): base directory to search in
 # $(2): suffix of file (optional)
 define pkg_size_before
-	cd $(1); \
+	( set -e; set -o pipefail; cd $(1); \
 	LC_ALL=C find . -not -path './$(STAGING_SUBDIR)/*' \( -type f -o -type l \) -printf '%T@:%i:%#m:%y:%s,%p\n' \
-		| LC_ALL=C sort > $($(PKG)_DIR)/.files-list$(2).before
+		| LC_ALL=C sort > $($(PKG)_DIR)/.files-list$(2).before; \
+	LC_ALL=C find . -not -path './$(STAGING_SUBDIR)/*' -type d -printf '%p\n' \
+		| LC_ALL=C sort > $($(PKG)_DIR)/.files-dirs$(2).before )
 endef
 
 # $(1): base directory to search in
 # $(2): suffix of file (optional)
 define pkg_size_after
-	cd $(1); \
+	( set -e; set -o pipefail; cd $(1); \
 	LC_ALL=C find . -not -path './$(STAGING_SUBDIR)/*' \( -type f -o -type l \) -printf '%T@:%i:%#m:%y:%s,%p\n' \
-		| LC_ALL=C sort > $($(PKG)_DIR)/.files-list$(2).after
+		| LC_ALL=C sort > $($(PKG)_DIR)/.files-list$(2).after; \
 	LC_ALL=C comm -13 \
 		$($(PKG)_DIR)/.files-list$(2).before \
 		$($(PKG)_DIR)/.files-list$(2).after \
 		| sed -r -e 's/^[^,]+/$($(PKG)_NAME)/' \
-		> $($(PKG)_DIR)/.files-list$(2).txt
-	rm -f $($(PKG)_DIR)/.files-list$(2).before
-	rm -f $($(PKG)_DIR)/.files-list$(2).after
+		> $($(PKG)_DIR)/.files-list$(2).txt; \
+	LC_ALL=C sed 's/^[^,]*,//' $($(PKG)_DIR)/.files-list$(2).before \
+		| LC_ALL=C sort -u > $($(PKG)_DIR)/.files-list$(2).before.paths; \
+	LC_ALL=C sed 's/^[^,]*,//' $($(PKG)_DIR)/.files-list$(2).after \
+		| LC_ALL=C sort -u > $($(PKG)_DIR)/.files-list$(2).after.paths; \
+	LC_ALL=C comm -23 \
+		$($(PKG)_DIR)/.files-list$(2).before.paths \
+		$($(PKG)_DIR)/.files-list$(2).after.paths \
+		> $($(PKG)_DIR)/.files-list$(2).deleted; \
+	LC_ALL=C find . -not -path './$(STAGING_SUBDIR)/*' -type d -printf '%p\n' \
+		| LC_ALL=C sort > $($(PKG)_DIR)/.files-dirs$(2).after; \
+	LC_ALL=C comm -13 \
+		$($(PKG)_DIR)/.files-dirs$(2).before \
+		$($(PKG)_DIR)/.files-dirs$(2).after \
+		| sed -r -e 's/^/$($(PKG)_NAME),/' \
+		> $($(PKG)_DIR)/.files-dirs$(2).txt; \
+	rm -f $($(PKG)_DIR)/.files-list$(2).before; \
+	rm -f $($(PKG)_DIR)/.files-list$(2).after; \
+	rm -f $($(PKG)_DIR)/.files-list$(2).before.paths; \
+	rm -f $($(PKG)_DIR)/.files-list$(2).after.paths; \
+	rm -f $($(PKG)_DIR)/.files-dirs$(2).before; \
+	rm -f $($(PKG)_DIR)/.files-dirs$(2).after )
 endef
 
 define check_bin_arch
@@ -167,72 +216,210 @@ define REMOVE_CONFLICTING_USELESS_FILES_IN_TARGET
 endef
 
 ################################################################################
-# Implicit targets -- produce a stamp file for each step of a package build
+# sstate-cache helper macros
 ################################################################################
 
-# Retrieve the archive
-$(BUILD_DIR)/%/.stamp_downloaded:
-	@$(call step_start,download)
-	$(call prepare-per-package-directory,$($(PKG)_FINAL_DOWNLOAD_DEPENDENCIES))
-	$(foreach hook,$($(PKG)_PRE_DOWNLOAD_HOOKS),$(call $(hook))$(sep))
-# Only show the download message if it isn't already downloaded
-	$(Q)for p in $($(PKG)_ALL_DOWNLOADS); do \
-		if test ! -e $($(PKG)_DL_DIR)/`basename $$p` ; then \
-			$(call MESSAGE,"Downloading") ; \
-			break ; \
-		fi ; \
+# sstate-expected-phases
+# List the install phases that a package is expected to provide cache
+# artifacts for. Empty install phases are still captured as valid empty
+# tarballs so that the manifest is complete. All destination directories are
+# included because a package's install/hook commands may legitimately write to
+# more than one destination (e.g. a target package installing host toolchain
+# symlinks).
+define sstate-expected-phases
+$(strip target staging host images)
+endef
+
+# sstate-compute-hash
+# Called from .stamp_sstate_checked to compute package state signature.
+define sstate-compute-hash
+	mkdir -p "$(SSTATE_DIR)" "$(SSTATE_HASH_DIR)" "$(SSTATE_STATE_DIR)"; \
+	$(TOPDIR)/support/scripts/compute-hash.sh \
+		--pkg-name "$($(PKG)_NAME)" \
+		--pkg-dir "$($(PKG)_PKGDIR)" \
+		--config "$(BR2_CONFIG)" \
+		--state-dir "$(SSTATE_STATE_DIR)" \
+		--log-dir "$(SSTATE_HASH_DIR)" \
+		--output "$(@D)/.sstate-hash" \
+		$(if $($(PKG)_SOURCE),--source "$($(PKG)_DL_DIR)/$($(PKG)_SOURCE)",) \
+		$(if $($(PKG)_OVERRIDE_SRCDIR),--override-src "$(call qstrip,$($(PKG)_OVERRIDE_SRCDIR))",) \
+		$(foreach p,$(sort $(wildcard $($(PKG)_PKGDIR)/*.patch)),--patch '$(p)') \
+		$(foreach p,$(sort $(wildcard $($(PKG)_PKGDIR)/$($(PKG)_VERSION)/*.patch)),--patch '$(p)') \
+		$(foreach d,$(call qstrip,$(BR2_GLOBAL_PATCH_DIR)), \
+			$(foreach p,$(sort $(wildcard $(d)/$($(PKG)_RAWNAME)/*.patch)),--patch '$(p)') \
+			$(foreach p,$(sort $(wildcard $(d)/$($(PKG)_RAWNAME)/$($(PKG)_VERSION)/*.patch)),--patch '$(p)')) \
+		$(foreach f,$(call qstrip,$($(PKG)_KCONFIG_FILE)) $(call qstrip,$($(PKG)_KCONFIG_FRAGMENT_FILES)) $($(PKG)_SSTATE_EXTRA_FILES),--extra-file '$(f)') \
+		$(foreach e,$($(PKG)_EXTRA_DOWNLOADS),--extra-source "$($(PKG)_DL_DIR)/$(notdir $(e))") \
+		$(foreach dep,$($(PKG)_FINAL_RECURSIVE_DEPENDENCIES),--dep $(dep))
+endef
+
+# sstate-check-cache
+# Check whether a complete, manifest-validated cache entry exists for this
+# package. Sets shell var SSTATE_CACHE_HIT to "yes" or "no".
+define sstate-check-cache
+		SSTATE_CACHE_HIT="no"; \
+		SSTATE_HASH=$$(cat "$(@D)/.sstate-hash" 2>/dev/null | tr -d '\012' || true); \
+		if [ -n "$${SSTATE_HASH}" ] && \
+		   $(TOPDIR)/support/scripts/sstate-artifacts.sh manifest-verify \
+			--manifest "$(SSTATE_DIR)/$($(PKG)_NAME)-$${SSTATE_HASH}.manifest" \
+			--package "$($(PKG)_NAME)" \
+			--hash "$${SSTATE_HASH}" \
+			--phases "$(call sstate-expected-phases)" \
+			--dir "$(SSTATE_DIR)"; then \
+			SSTATE_CACHE_HIT="yes"; \
+		fi
+endef
+
+# sstate-restore-all
+# Restore every phase listed in the cache manifest in parallel and check
+# the result of each restore. On failure, invalidate the manifest and mark
+# the lookup as a miss so that the package is rebuilt.
+define sstate-restore-all
+		HASH=$$(cat "$(@D)/.sstate-hash" | tr -d '\012'); \
+		mkdir -p "$(HOST_DIR)" "$(TARGET_DIR)" "$(STAGING_DIR)" "$(BINARIES_DIR)" "$(@D)"; \
+		SSTATE_RESTORE_FAIL=0; \
+		SSTATE_PIDS=""; \
+		while read -r SSTATE_TAG SSTATE_PHASE SSTATE_SHA SSTATE_SIZE SSTATE_FILE; do \
+			[ "$$SSTATE_TAG" = "phase" ] || continue; \
+			case "$$SSTATE_PHASE" in \
+				host) SSTATE_DEST="$(HOST_DIR)";; \
+				target) SSTATE_DEST="$(TARGET_DIR)";; \
+				staging) SSTATE_DEST="$(STAGING_DIR)";; \
+				images) SSTATE_DEST="$(BINARIES_DIR)";; \
+				*) echo "WARNING: unknown sstate phase '$$SSTATE_PHASE'" >&2; \
+				   SSTATE_RESTORE_FAIL=1; continue;; \
+			esac; \
+			$(TOPDIR)/support/scripts/sstate-artifacts.sh restore \
+				--tarball "$(SSTATE_DIR)/$$SSTATE_FILE" \
+				--dest "$$SSTATE_DEST" & \
+			SSTATE_PIDS="$$SSTATE_PIDS $$!"; \
+		done < "$(SSTATE_DIR)/$($(PKG)_NAME)-$${HASH}.manifest"; \
+		for SSTATE_PID in $$SSTATE_PIDS; do \
+			wait $$SSTATE_PID || SSTATE_RESTORE_FAIL=1; \
+		done; \
+		if [ "$$SSTATE_RESTORE_FAIL" -ne 0 ]; then \
+			rm -f "$(SSTATE_DIR)/$($(PKG)_NAME)-$${HASH}.manifest"; \
+			SSTATE_CACHE_HIT="no"; \
+			echo "WARNING: sstate restore failed for $($(PKG)_NAME) - rebuilding" >&2; \
+		else \
+			while read -r SSTATE_TAG SSTATE_PHASE SSTATE_REST; do \
+				[ "$$SSTATE_TAG" = "deleted" ] || continue; \
+				case "$$SSTATE_PHASE" in \
+					host) SSTATE_DEST="$(HOST_DIR)";; \
+					target) SSTATE_DEST="$(TARGET_DIR)";; \
+					staging) SSTATE_DEST="$(STAGING_DIR)";; \
+					images) SSTATE_DEST="$(BINARIES_DIR)";; \
+					*) continue;; \
+				esac; \
+				case "$$SSTATE_REST" in \
+					""|/*|*..*) continue;; \
+				esac; \
+				rm -f -- "$$SSTATE_DEST/$$SSTATE_REST"; \
+			done < "$(SSTATE_DIR)/$($(PKG)_NAME)-$${HASH}.manifest"; \
+		fi
+endef
+
+# sstate-manifest-publish
+# Publish the completion manifest after all phase artifacts exist.
+define sstate-manifest-publish
+	HASH=$$(cat "$(@D)/.sstate-hash" | tr -d '\012'); \
+	$(TOPDIR)/support/scripts/sstate-artifacts.sh manifest-publish \
+		--dir "$(SSTATE_DIR)" \
+		--package "$($(PKG)_NAME)" \
+		--hash "$${HASH}" \
+		--phases "$(call sstate-expected-phases)" \
+		--base-dir "$(BASE_DIR)" \
+		--host-dir "$(HOST_DIR)" \
+		--staging-dir "$(STAGING_DIR)" \
+		--target-dir "$(TARGET_DIR)" \
+		--binaries-dir "$(BINARIES_DIR)" \
+		$(foreach phase,target staging host images,--deletions '$(phase):$(@D)/.files-list$(if $(filter target,$(phase)),,-$(phase)).deleted')
+endef
+
+# sstate-relocate
+# Relocate the restored package files from the cache origin output directory
+# to the current output directory (text paths and ELF RPATHs).
+define sstate-relocate
+	$(TOPDIR)/support/scripts/sstate-relocate.sh \
+		--manifest "$(SSTATE_DIR)/$($(PKG)_NAME)-$${SSTATE_HASH}.manifest" \
+		--new-base-dir "$(BASE_DIR)" \
+		--new-host-dir "$(HOST_DIR)" \
+		--new-staging-dir "$(STAGING_DIR)" \
+		--new-target-dir "$(TARGET_DIR)" \
+		--new-binaries-dir "$(BINARIES_DIR)" \
+		--patchelf "$(HOST_DIR)/bin/patchelf"
+endef
+
+# sstate-restore-filelists
+# Reconstruct pkg_size_before/pkg_size_after file lists from the restored phase
+# artifacts so that finalization and package file-list generation remain
+# complete on cache hits without rescanning the destination directories.
+define sstate-restore-filelists
+		HASH=$$(cat "$(@D)/.sstate-hash" | tr -d '\012'); \
+		for phase in $(call sstate-expected-phases); do \
+			case "$$phase" in \
+				target) file_list="$(@D)/.files-list.txt";; \
+				staging) file_list="$(@D)/.files-list-staging.txt";; \
+				host) file_list="$(@D)/.files-list-host.txt";; \
+				images) file_list="$(@D)/.files-list-images.txt";; \
+				*) continue;; \
+			esac; \
+			$(TOPDIR)/support/scripts/sstate-artifacts.sh filelist \
+				--tarball "$(SSTATE_DIR)/$($(PKG)_NAME)-$${HASH}-$${phase}.tar.gz" \
+				--package "$($(PKG)_NAME)" \
+				--output "$$file_list" || exit 1; \
+		done
+endef
+
+# sstate-create-artifacts
+# Create cache tarballs from pkg_size_after file lists for every expected
+# phase. Called from .stamp_installed on cache miss. Empty phases produce
+# valid empty tarballs.
+define sstate-create-artifacts
+	set -e; \
+	HASH=$$(cat "$(@D)/.sstate-hash" | tr -d '\012'); \
+	PNAME="$($(PKG)_NAME)"; \
+	test -n "$${HASH}" || exit 0; \
+	mkdir -p "$(SSTATE_DIR)"; \
+	for phase in $(call sstate-expected-phases); do \
+		case "$$phase" in \
+			target) file_list="$(@D)/.files-list.txt"; dir_list="$(@D)/.files-dirs.txt"; dest="$(TARGET_DIR)";; \
+			staging) file_list="$(@D)/.files-list-staging.txt"; dir_list="$(@D)/.files-dirs-staging.txt"; dest="$(STAGING_DIR)";; \
+			host) file_list="$(@D)/.files-list-host.txt"; dir_list="$(@D)/.files-dirs-host.txt"; dest="$(HOST_DIR)";; \
+			images) file_list="$(@D)/.files-list-images.txt"; dir_list="$(@D)/.files-dirs-images.txt"; dest="$(BINARIES_DIR)";; \
+			*) echo "WARNING: unknown sstate phase '$$phase'" >&2; continue;; \
+		esac; \
+		combined="$(@D)/.sstate-filelist-$$phase.$$$$"; \
+		: > "$$combined"; \
+		[ ! -f "$$file_list" ] || cat "$$file_list" >> "$$combined"; \
+		[ ! -f "$$dir_list" ] || cat "$$dir_list" >> "$$combined"; \
+		$(TOPDIR)/support/scripts/sstate-artifacts.sh capture \
+			--file-list "$$combined" \
+			--output "$(SSTATE_DIR)/$${PNAME}-$${HASH}-$${phase}.tar.gz" \
+			--dest "$$dest"; \
+		rm -f "$$combined"; \
 	done
-	$(if $($(PKG)_MAIN_DOWNLOAD), \
-		$(call DOWNLOAD, \
-			$($(PKG)_MAIN_DOWNLOAD), \
-			$(patsubst %,-p '%',$($(PKG)_DOWNLOAD_POST_PROCESS)) \
-			$(patsubst %,-P '%',$($(PKG)_DOWNLOAD_POST_PROCESS_OPTS)) \
-		) \
-	)
-	$(foreach p,$($(PKG)_ADDITIONAL_DOWNLOADS),$(call DOWNLOAD,$(p))$(sep))
-	$(foreach hook,$($(PKG)_POST_DOWNLOAD_HOOKS),$(call $(hook))$(sep))
-	$(Q)mkdir -p $(@D)
-	@$(call step_end,download)
-	$(Q)touch $@
+endef
 
-# Retrieve actual source archive, e.g. for prebuilt external toolchains
-$(BUILD_DIR)/%/.stamp_actual_downloaded:
-	@$(call step_start,actual-download)
-	$(call DOWNLOAD,$($(PKG)_ACTUAL_SOURCE_SITE)/$($(PKG)_ACTUAL_SOURCE_TARBALL))
-	$(Q)mkdir -p $(@D)
-	@$(call step_end,actual-download)
-	$(Q)touch $@
+################################################################################
+# Package phase recipe bodies
+################################################################################
 
-# Unpack the archive
-$(BUILD_DIR)/%/.stamp_extracted:
-	@$(call step_start,extract)
+# Non-empty when sstate-cache is enabled and the package hit marker exists.
+# This is evaluated during recipe expansion, after .stamp_sstate_checked.
+SSTATE_PHASE_HIT = $(and $(filter y,$(BR2_SSTATE_CACHE)),$(wildcard $(@D)/.sstate-hit))
+
+define sstate-extract-body
 	@$(call MESSAGE,"Extracting")
 	$(call prepare-per-package-directory,$($(PKG)_FINAL_EXTRACT_DEPENDENCIES))
 	$(foreach hook,$($(PKG)_PRE_EXTRACT_HOOKS),$(call $(hook))$(sep))
 	$(Q)mkdir -p $(@D)
 	$($(PKG)_EXTRACT_CMDS)
-# some packages have messed up permissions inside
 	$(Q)chmod -R +rw $(@D)
 	$(foreach hook,$($(PKG)_POST_EXTRACT_HOOKS),$(call $(hook))$(sep))
-	@$(call step_end,extract)
-	$(Q)touch $@
-
-# Rsync the source directory if the <pkg>_OVERRIDE_SRCDIR feature is
-# used.
-$(BUILD_DIR)/%/.stamp_rsynced:
-	@$(call step_start,rsync)
-	@$(call MESSAGE,"Syncing from source dir $(SRCDIR)")
-	@mkdir -p $(@D)
-	$(foreach hook,$($(PKG)_PRE_RSYNC_HOOKS),$(call $(hook))$(sep))
-	@test -d $(SRCDIR) || (echo "ERROR: $(SRCDIR) does not exist" ; exit 1)
-	rsync -au --chmod=u=rwX,go=rX $($(PKG)_OVERRIDE_SRCDIR_RSYNC_EXCLUSIONS) $(RSYNC_VCS_EXCLUSIONS) $(call qstrip,$(SRCDIR))/ $(@D)
-	$(foreach hook,$($(PKG)_POST_RSYNC_HOOKS),$(call $(hook))$(sep))
-	@$(call step_end,rsync)
-	$(Q)touch $@
+endef
 
-# Patch
-$(BUILD_DIR)/%/.stamp_patched:
-	@$(call step_start,patch)
+define sstate-patch-body
 	@$(call MESSAGE,"Patching")
 	$(foreach hook,$($(PKG)_PRE_PATCH_HOOKS),$(call $(hook))$(sep))
 	$(foreach p,$($(PKG)_PATCH),$(APPLY_PATCHES) $(@D) $($(PKG)_DL_DIR) $(notdir $(p))$(sep))
@@ -240,73 +427,37 @@ $(BUILD_DIR)/%/.stamp_patched:
 		$(Q)$(APPLY_PATCHES) $(@D) $(dir) \*.patch$(sep)\
 	)
 	$(foreach hook,$($(PKG)_POST_PATCH_HOOKS),$(call $(hook))$(sep))
-	@$(call step_end,patch)
-	$(Q)touch $@
-
-# Check that all directories specified in BR2_GLOBAL_PATCH_DIR exist.
-$(foreach dir,$(call qstrip,$(BR2_GLOBAL_PATCH_DIR)),\
-	$(if $(wildcard $(dir)),,\
-		$(error BR2_GLOBAL_PATCH_DIR contains nonexistent directory $(dir))))
+endef
 
-# Configure
-$(BUILD_DIR)/%/.stamp_configured:
-	@$(call step_start,configure)
-	@$(call MESSAGE,"Configuring")
+define sstate-configure-body
 	$(Q)mkdir -p $(HOST_DIR) $(TARGET_DIR) $(STAGING_DIR) $(BINARIES_DIR)
 	$(call prepare-per-package-directory,$($(PKG)_FINAL_DEPENDENCIES))
 	$(foreach hook,$($(PKG)_POST_PREPARE_HOOKS),$(call $(hook))$(sep))
-	@$(call pkg_size_before,$(TARGET_DIR))
-	@$(call pkg_size_before,$(STAGING_DIR),-staging)
-	@$(call pkg_size_before,$(BINARIES_DIR),-images)
-	@$(call pkg_size_before,$(HOST_DIR),-host)
+	@$(call pkg_size_before,$(TARGET_DIR)) || exit 1
+	@$(call pkg_size_before,$(STAGING_DIR),-staging) || exit 1
+	@$(call pkg_size_before,$(BINARIES_DIR),-images) || exit 1
+	@$(call pkg_size_before,$(HOST_DIR),-host) || exit 1
+	@$(call MESSAGE,"Configuring")
 	$(foreach hook,$($(PKG)_PRE_CONFIGURE_HOOKS),$(call $(hook))$(sep))
 	$($(PKG)_CONFIGURE_CMDS)
 	$(foreach hook,$($(PKG)_POST_CONFIGURE_HOOKS),$(call $(hook))$(sep))
-	@$(call step_end,configure)
-	$(Q)touch $@
+endef
 
-# Build
-$(BUILD_DIR)/%/.stamp_built:
-	@$(call step_start,build)
+define sstate-build-body
 	@$(call MESSAGE,"Building")
 	$(foreach hook,$($(PKG)_PRE_BUILD_HOOKS),$(call $(hook))$(sep))
 	+$($(PKG)_BUILD_CMDS)
 	$(foreach hook,$($(PKG)_POST_BUILD_HOOKS),$(call $(hook))$(sep))
-	@$(call step_end,build)
-	$(Q)touch $@
+endef
 
-# Install to host dir
-$(BUILD_DIR)/%/.stamp_host_installed:
-	@$(call step_start,install-host)
+define sstate-install-host-body
 	@$(call MESSAGE,"Installing to host directory")
 	$(foreach hook,$($(PKG)_PRE_INSTALL_HOOKS),$(call $(hook))$(sep))
 	+$($(PKG)_INSTALL_CMDS)
 	$(foreach hook,$($(PKG)_POST_INSTALL_HOOKS),$(call $(hook))$(sep))
-	@$(call step_end,install-host)
-	$(Q)touch $@
+endef
 
-# Install to staging dir
-#
-# Some packages install libtool .la files alongside any installed
-# libraries. These .la files sometimes refer to paths relative to the
-# sysroot, which libtool will interpret as absolute paths to host
-# libraries instead of the target libraries. Since this is not what we
-# want, these paths are fixed by prefixing them with $(STAGING_DIR).
-# As we configure with --prefix=/usr, this fix needs to be applied to
-# any path that starts with /usr.
-#
-# To protect against the case that the output or staging directories or
-# the pre-installed external toolchain themselves are under /usr, we first
-# substitute away any occurrences of these directories with @BASE_DIR@,
-# @STAGING_DIR@ and @TOOLCHAIN_EXTERNAL_INSTALL_DIR@ respectively.
-#
-# Note that STAGING_DIR can be outside BASE_DIR when the user sets
-# BR2_HOST_DIR to a custom value. Note that TOOLCHAIN_EXTERNAL_INSTALL_DIR
-# can be under @BASE_DIR@ when it's a downloaded toolchain, and can be
-# empty when we use an internal toolchain.
-#
-$(BUILD_DIR)/%/.stamp_staging_installed:
-	@$(call step_start,install-staging)
+define sstate-install-staging-body
 	@$(call MESSAGE,"Installing to staging directory")
 	$(foreach hook,$($(PKG)_PRE_INSTALL_STAGING_HOOKS),$(call $(hook))$(sep))
 	+$($(PKG)_INSTALL_STAGING_CMDS)
@@ -330,8 +481,8 @@ $(BUILD_DIR)/%/.stamp_staging_installed:
 			-e "s:$(STAGING_DIR):@STAGING_DIR@:g" \
 			$(if $(TOOLCHAIN_EXTERNAL_INSTALL_DIR),\
 				-e "s:$(TOOLCHAIN_EXTERNAL_INSTALL_DIR):@TOOLCHAIN_EXTERNAL_INSTALL_DIR@:g") \
-			-e "s:\(['= ]\)/usr:\\1@STAGING_DIR@/usr:g" \
-			-e "s:\(['= ]\)/lib:\\1@STAGING_DIR@/lib:g" \
+			-e "s:\(['= ]\)/usr:\1@STAGING_DIR@/usr:g" \
+			-e "s:\(['= ]\)/lib:\1@STAGING_DIR@/lib:g" \
 			$(if $(TOOLCHAIN_EXTERNAL_INSTALL_DIR),\
 				-e "s:@TOOLCHAIN_EXTERNAL_INSTALL_DIR@:$(TOOLCHAIN_EXTERNAL_INSTALL_DIR):g") \
 			-e "s:@STAGING_DIR@:$(STAGING_DIR):g" \
@@ -343,47 +494,182 @@ $(BUILD_DIR)/%/.stamp_staging_installed:
 			mv "$${la}.fixed" "$${la}"; \
 		fi || exit 1; \
 	done
-	@$(call step_end,install-staging)
-	$(Q)touch $@
+endef
 
-# Install to images dir
-$(BUILD_DIR)/%/.stamp_images_installed:
-	@$(call step_start,install-image)
+define sstate-install-target-body
+	@$(call MESSAGE,"Installing to target")
+	$(foreach hook,$($(PKG)_PRE_INSTALL_TARGET_HOOKS),$(call $(hook))$(sep))
+	+$($(PKG)_INSTALL_TARGET_CMDS)
+	$(if $(BR2_INIT_SYSTEMD),$($(PKG)_INSTALL_INIT_SYSTEMD))
+	$(if $(BR2_INIT_SYSV)$(BR2_INIT_BUSYBOX),$($(PKG)_INSTALL_INIT_SYSV))
+	$(if $(BR2_INIT_OPENRC),$(or $($(PKG)_INSTALL_INIT_OPENRC),$($(PKG)_INSTALL_INIT_SYSV)))
+	$(foreach hook,$($(PKG)_POST_INSTALL_TARGET_HOOKS),$(call $(hook))$(sep))
+endef
+
+define sstate-install-images-body
 	@$(call MESSAGE,"Installing to images directory")
 	$(foreach hook,$($(PKG)_PRE_INSTALL_IMAGES_HOOKS),$(call $(hook))$(sep))
 	+$($(PKG)_INSTALL_IMAGES_CMDS)
 	$(foreach hook,$($(PKG)_POST_INSTALL_IMAGES_HOOKS),$(call $(hook))$(sep))
+endef
+
+define sstate-install-images-run
+	$(sstate-install-images-body)
+endef
+
+################################################################################
+# Implicit targets -- produce a stamp file for each step of a package build
+################################################################################
+
+# Retrieve the archive
+$(BUILD_DIR)/%/.stamp_downloaded:
+	@$(call step_start,download)
+	$(call prepare-per-package-directory,$($(PKG)_FINAL_DOWNLOAD_DEPENDENCIES))
+	$(foreach hook,$($(PKG)_PRE_DOWNLOAD_HOOKS),$(call $(hook))$(sep))
+# Only show the download message if it isn't already downloaded
+	$(Q)for p in $($(PKG)_ALL_DOWNLOADS); do \
+		if test ! -e $($(PKG)_DL_DIR)/`basename $$p` ; then \
+			$(call MESSAGE,"Downloading") ; \
+			break ; \
+		fi ; \
+	done
+	$(if $($(PKG)_MAIN_DOWNLOAD), \
+		$(call DOWNLOAD, \
+			$($(PKG)_MAIN_DOWNLOAD), \
+			$(patsubst %,-p '%',$($(PKG)_DOWNLOAD_POST_PROCESS)) \
+			$(patsubst %,-P '%',$($(PKG)_DOWNLOAD_POST_PROCESS_OPTS)) \
+		) \
+	)
+	$(foreach p,$($(PKG)_ADDITIONAL_DOWNLOADS),$(call DOWNLOAD,$(p))$(sep))
+	$(foreach hook,$($(PKG)_POST_DOWNLOAD_HOOKS),$(call $(hook))$(sep))
+	$(Q)mkdir -p $(@D)
+	@$(call step_end,download)
+	$(Q)touch $@
+
+# Compute the package state signature and restore the cache artifacts if a
+# complete entry exists. This is a separate step ordered after all dependency
+# hash steps so that dependency signatures are deterministic.
+$(BUILD_DIR)/%/.stamp_sstate_checked:
+	$(Q)if [ "$(BR2_SSTATE_CACHE)" = "y" ]; then \
+		rm -f "$(@D)/.sstate-hit"; \
+		$(call sstate-compute-hash) || exit 1; \
+		echo "$($(PKG)_NAME)" > "$(@D)/.sstate-pkgname"; \
+		mkdir -p "$(SSTATE_DIR)"; \
+		SSTATE_HASH=$$(cat "$(@D)/.sstate-hash" | tr -d '\012'); \
+		exec 9>"$(SSTATE_DIR)/.lock-$($(PKG)_NAME)-$${SSTATE_HASH}"; \
+		flock -x 9; \
+		$(call sstate-check-cache); \
+		if [ "$${SSTATE_CACHE_HIT}" = "yes" ]; then \
+			$(call MESSAGE,"sstate cache hit - restoring artifacts"); \
+			$(call sstate-restore-all); \
+			if [ "$${SSTATE_CACHE_HIT}" = "yes" ]; then \
+				if ! $(call sstate-relocate); then \
+					echo "WARNING: sstate relocation failed for $($(PKG)_NAME) - rebuilding" >&2; \
+					SSTATE_CACHE_HIT="no"; \
+				fi; \
+			fi; \
+			if [ "$${SSTATE_CACHE_HIT}" = "yes" ]; then \
+				touch "$(@D)/.sstate-hit"; \
+			fi; \
+		fi; \
+		flock -u 9 || true; \
+	fi
+	$(Q)touch $@
+
+# Retrieve actual source archive, e.g. for prebuilt external toolchains
+$(BUILD_DIR)/%/.stamp_actual_downloaded:
+	@$(call step_start,actual-download)
+	$(call DOWNLOAD,$($(PKG)_ACTUAL_SOURCE_SITE)/$($(PKG)_ACTUAL_SOURCE_TARBALL))
+	$(Q)mkdir -p $(@D)
+	@$(call step_end,actual-download)
+	$(Q)touch $@
+
+# Unpack the archive
+$(BUILD_DIR)/%/.stamp_extracted:
+	@$(call step_start,extract)
+	$(sstate-extract-body)
+	@$(call step_end,extract)
+	$(Q)touch $@
+$(BUILD_DIR)/%/.stamp_rsynced:
+	@$(call step_start,rsync)
+	@$(call MESSAGE,"Syncing from source dir $(SRCDIR)")
+	@mkdir -p $(@D)
+	$(foreach hook,$($(PKG)_PRE_RSYNC_HOOKS),$(call $(hook))$(sep))
+	@test -d $(SRCDIR) || (echo "ERROR: $(SRCDIR) does not exist" ; exit 1)
+	rsync -au --chmod=u=rwX,go=rX $($(PKG)_OVERRIDE_SRCDIR_RSYNC_EXCLUSIONS) $(RSYNC_VCS_EXCLUSIONS) $(call qstrip,$(SRCDIR))/ $(@D)
+	$(foreach hook,$($(PKG)_POST_RSYNC_HOOKS),$(call $(hook))$(sep))
+	@$(call step_end,rsync)
+	$(Q)touch $@
+
+# Patch
+$(BUILD_DIR)/%/.stamp_patched:
+	@$(call step_start,patch)
+	$(sstate-patch-body)
+	@$(call step_end,patch)
+	$(Q)touch $@
+
+$(BUILD_DIR)/%/.stamp_configured:
+	@$(call step_start,configure)
+	$(if $(SSTATE_PHASE_HIT),\
+		@echo ">>> $($(PKG)_NAME)  Skipping configure (sstate cache hit)",\
+		$(sstate-configure-body))
+	@$(call step_end,configure)
+	$(Q)touch $@
+
+$(BUILD_DIR)/%/.stamp_built:
+	@$(call step_start,build)
+	$(if $(SSTATE_PHASE_HIT),\
+		@echo ">>> $($(PKG)_NAME)  Skipping building (sstate cache hit)",\
+		$(sstate-build-body))
+	@$(call step_end,build)
+	$(Q)touch $@
+$(BUILD_DIR)/%/.stamp_host_installed:
+	@$(call step_start,install-host)
+	$(if $(SSTATE_PHASE_HIT),\
+		@echo ">>> $($(PKG)_NAME)  Skipping install to host (sstate cache hit)",\
+		$(sstate-install-host-body))
+	@$(call step_end,install-host)
+	$(Q)touch $@
+
+$(BUILD_DIR)/%/.stamp_images_installed:
+	@$(call step_start,install-image)
+	$(if $(SSTATE_PHASE_HIT),\
+		@echo ">>> $($(PKG)_NAME)  Skipping install to images (sstate cache hit)",\
+		$(sstate-install-images-run))
 	@$(call step_end,install-image)
 	$(Q)touch $@
 
 # Install to target dir
 $(BUILD_DIR)/%/.stamp_target_installed:
 	@$(call step_start,install-target)
-	@$(call MESSAGE,"Installing to target")
-	$(foreach hook,$($(PKG)_PRE_INSTALL_TARGET_HOOKS),$(call $(hook))$(sep))
-	+$($(PKG)_INSTALL_TARGET_CMDS)
-	$(if $(BR2_INIT_SYSTEMD),\
-		$($(PKG)_INSTALL_INIT_SYSTEMD))
-	$(if $(BR2_INIT_SYSV)$(BR2_INIT_BUSYBOX),\
-		$($(PKG)_INSTALL_INIT_SYSV))
-	$(if $(BR2_INIT_OPENRC), \
-		$(or $($(PKG)_INSTALL_INIT_OPENRC), \
-			$($(PKG)_INSTALL_INIT_SYSV)))
-	$(foreach hook,$($(PKG)_POST_INSTALL_TARGET_HOOKS),$(call $(hook))$(sep))
+	$(if $(SSTATE_PHASE_HIT),\
+		@echo ">>> $($(PKG)_NAME)  Skipping install to target (sstate cache hit)",\
+		$(sstate-install-target-body))
 	$(Q)if test -n "$($(PKG)_CONFIG_SCRIPTS)" ; then \
 		$(RM) -f $(addprefix $(TARGET_DIR)/usr/bin/,$($(PKG)_CONFIG_SCRIPTS)) ; \
 	fi
 	@$(call step_end,install-target)
 	$(Q)touch $@
-
-# Final installation step, completed when all installation steps
-# (host, images, staging, target) have completed
 $(BUILD_DIR)/%/.stamp_installed:
-	@$(call pkg_size_after,$(TARGET_DIR))
-	@$(call pkg_size_after,$(STAGING_DIR),-staging)
-	@$(call pkg_size_after,$(BINARIES_DIR),-images)
-	@$(call pkg_size_after,$(HOST_DIR),-host)
-	@$(call check_bin_arch)
+	$(Q)if [ "$(BR2_SSTATE_CACHE)" = "y" ] && [ -f "$(@D)/.sstate-hit" ]; then \
+		$(call sstate-restore-filelists); \
+		echo ">>> $($(PKG)_NAME)  Skipping install finalize (sstate cache hit)"; \
+	else \
+		$(call pkg_size_after,$(TARGET_DIR)) || exit 1; \
+		$(call pkg_size_after,$(STAGING_DIR),-staging) || exit 1; \
+		$(call pkg_size_after,$(BINARIES_DIR),-images) || exit 1; \
+		$(call pkg_size_after,$(HOST_DIR),-host) || exit 1; \
+		$(call check_bin_arch) || exit 1; \
+		if [ "$(BR2_SSTATE_CACHE)" = "y" ]; then \
+			HASH=$$(cat "$(@D)/.sstate-hash" | tr -d '\012'); \
+			mkdir -p "$(SSTATE_DIR)"; \
+			exec 8>"$(SSTATE_DIR)/.lock-$($(PKG)_NAME)-$${HASH}"; \
+			flock -x 8; \
+			( $(call sstate-create-artifacts) ) || { flock -u 8; exit 1; }; \
+			$(call sstate-manifest-publish) || { flock -u 8; exit 1; }; \
+			flock -u 8; \
+		fi; \
+	fi
 	$(Q)touch $@
 
 # Remove package sources
@@ -781,6 +1067,16 @@ ifneq ($(1),host-skeleton)
 $(2)_DEPENDENCIES += host-skeleton
 endif
 
+# sstate-cache needs host-patchelf available before any package restore so
+# that restored host/staging ELF files can be relocated immediately.
+ifeq ($$(BR2_SSTATE_CACHE),y)
+ifneq ($(1),host-skeleton)
+ifneq ($(1),host-patchelf)
+$(2)_DEPENDENCIES += host-patchelf
+endif
+endif
+endif
+
 ifneq ($$(filter cvs git svn,$$($(2)_SITE_METHOD)),)
 $(2)_DOWNLOAD_DEPENDENCIES += \
 	$(BR2_GZIP_HOST_DEPENDENCY) \
@@ -852,6 +1148,15 @@ $(2)_TARGET_EXTRACT =		$$($(2)_DIR)/.stamp_extracted
 $(2)_TARGET_SOURCE =		$$($(2)_DIR)/.stamp_downloaded
 $(2)_TARGET_ACTUAL_SOURCE =	$$($(2)_DIR)/.stamp_actual_downloaded
 $(2)_TARGET_DIRCLEAN =		$$($(2)_DIR)/.stamp_dircleaned
+$(2)_TARGET_SSTATE_CHECKED =	$$($(2)_DIR)/.stamp_sstate_checked
+
+# sstate-cache: per-package state files (virtual packages have no build output)
+ifeq ($$(BR2_SSTATE_CACHE),y)
+ifneq ($$($(2)_IS_VIRTUAL),YES)
+$(2)_SSTATE_HASH_FILE = $$($(2)_DIR)/.sstate-hash
+$(2)_SSTATE_HIT_FILE = $$($(2)_DIR)/.sstate-hit
+endif # !virtual
+endif # BR2_SSTATE_CACHE
 
 # default extract command
 $(2)_EXTRACT_CMDS ?= \
@@ -963,6 +1268,18 @@ $(1)-extract:			$$($(2)_TARGET_EXTRACT)
 $$($(2)_TARGET_EXTRACT):	$$($(2)_TARGET_SOURCE)
 $$($(2)_TARGET_EXTRACT): | $$($(2)_FINAL_EXTRACT_DEPENDENCIES)
 
+ifeq ($$(BR2_SSTATE_CACHE),y)
+$(1)-sstate-checked:		$$($(2)_TARGET_SSTATE_CHECKED)
+$$($(2)_TARGET_SSTATE_CHECKED): | $$(patsubst %,%-sstate-checked,$$($(2)_FINAL_RECURSIVE_DEPENDENCIES))
+ifeq ($$($(2)_OVERRIDE_SRCDIR),)
+$$($(2)_TARGET_SSTATE_CHECKED): | $$($(2)_TARGET_SOURCE)
+else
+$$($(2)_TARGET_SSTATE_CHECKED): | $$($(2)_TARGET_RSYNC)
+endif
+$$($(2)_TARGET_EXTRACT):	$$($(2)_TARGET_SSTATE_CHECKED)
+$$($(2)_TARGET_CONFIGURE):	$$($(2)_TARGET_SSTATE_CHECKED)
+endif
+
 $(1)-depends:		$$($(2)_FINAL_ALL_DEPENDENCIES)
 
 $(1)-source:		$$($(2)_TARGET_SOURCE)
@@ -1062,6 +1379,10 @@ endif
 			rm -f $$($(2)_TARGET_INSTALL_TARGET)
 			rm -f $$($(2)_TARGET_INSTALL_IMAGES)
 			rm -f $$($(2)_TARGET_INSTALL_HOST)
+			if [ -f $$($(2)_DIR)/.sstate-hit ]; then \
+				rm -f $$($(2)_TARGET_CONFIGURE); \
+			fi
+			rm -f $$($(2)_DIR)/.sstate-hit
 
 $(1)-reinstall:		$(1)-clean-for-reinstall .WAIT $(1)
 
@@ -1090,6 +1411,7 @@ $$($(2)_TARGET_RSYNC):			PKG=$(2)
 $$($(2)_TARGET_PATCH):			PKG=$(2)
 $$($(2)_TARGET_EXTRACT):		PKG=$(2)
 $$($(2)_TARGET_SOURCE):			PKG=$(2)
+$$($(2)_TARGET_SSTATE_CHECKED):		PKG=$(2)
 $$($(2)_TARGET_ACTUAL_SOURCE):		PKG=$(2)
 $$($(2)_TARGET_DIRCLEAN):		PKG=$(2)
 $$($(2)_TARGET_DIRCLEAN):		NAME=$(1)
@@ -1310,7 +1632,8 @@ DL_TOOLS_DEPENDENCIES += $$(call extractor-system-dependency,$$($(2)_SOURCE))
 	$(1)-show-depends \
 	$(1)-show-info \
 	$(1)-show-version \
-	$(1)-source
+	$(1)-source \
+	$(1)-sstate-checked
 
 ifneq ($$($(2)_SOURCE),)
 ifeq ($$($(2)_SITE),)
@@ -1339,3 +1662,4 @@ generic-package = $(call inner-generic-package,$(pkgname),$(call UPPERCASE,$(pkg
 host-generic-package = $(call inner-generic-package,host-$(pkgname),$(call UPPERCASE,host-$(pkgname)),$(call UPPERCASE,$(pkgname)),host)
 
 # :mode=makefile:
+# Install to staging dir
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
