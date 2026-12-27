Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D55D8606A31A
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 14:08:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Ha0K1hFU;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=f4qt9PHG
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 90DEF4058B;
	Sun, 27 Dec 2026 14:08:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id juENAfPxSR1S; Sun, 27 Dec 2026 14:08:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 685F540550
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798380495;
	b=UA0bJA9w3TRA+HYcz5+0RD8jIoz7tmyvRHFYaPmzr51KwDn56PTBF9DU1UTUp9KjX9ib
	 j8qW7qbO0npk9ST++XhnMLpaaRZLAgPGrlnAfz4+NI5wVhVxcDuOkeo/gQ1zdSfYq1T43
	 exyooBFauPSYYQM3p04shy4b3WJKmLlZyHG3N7pbjQJ4xkmo+Hu9TlovghAz85xzqdmkf
	 NNvcFRa4ZPcWQAZ0N43DJGYeaWg1tihoYtb5cjP10ZgketPgjfILKgdgkkOSaEEV8Mzmm
	 CeTJDKCRYmx619PAW5vaZmKHwqrZiDJyJGOjY41zqgW5zy4VPhmh15MXlBH4wN/O7Zw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798380495;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=qJZf5z7OvAFX/kzOS0VMAeckWS7Vua0LKgK3n7m6zyk=;
	b=CLALcfHsqmRUdiJBI259TMIsymlLsndivR9Sh3HJG2cVJer6vgfqoNrP8t8QlU3R/HfP
	 dAXtsGSuUjQUGcU26P7Xzo7TkqzPW/8g9Crl44DPOYmibibJdAxYVHMML4xkLlNDj7nz0
	 CD6p251wjOAjaaAw2BM8eIQbeOxnZDqokz3YBqfwqamTj4tXxk7wximnG7hxwU0zpU8q8
	 FFuteAY01nOd9w/9LPRSfpBhAuEkN31NO+tJrB8dDtlMs4v4zhN59r1C+7ypW0lEd2VBf
	 G7DFd6iuVCFWIiwLvKovF8z+x3wuPj/FJDdsPBNUhlGu1CQcv55QdMByxizFnJGhg5A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798380495;
	bh=qJZf5z7OvAFX/kzOS0VMAeckWS7Vua0LKgK3n7m6zyk=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Ha0K1hFU63JM8M3YF2dRjJaMLvTs26h+lf+9uhtVWzKn3S80jnYz6BUZ+KAyWO2YU
	 zjf2yKmsm77rV359+q9K5DqonuBYrR65u26CcdGjTKPyO87AieuVR22kB2eHVHOBiN
	 I06yKaNUQPXQKP1My89zFVsNvz2f4Y2P3eYpHp9VQkeWrUc7yQdW5RkFkoeGL0mCGI
	 XGj3k3ei4Aky5NPcNtapfAhXzS+TiIEeDxDSEcx6EqGT4sc/HoCOH/W62RDCLjVt7h
	 Vcrvd8XQZ7/uwmGL4VNO5JYFyLgpCnX3ntMLVasRVTA396N1Z4+Iv8ldjEDbKcApHt
	 64KVM2GFKh57Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 685F540550;
	Sun, 27 Dec 2026 14:08:15 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id E2615A0F
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:08:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CF41980849
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:08:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id p0rIvBe5_tOX for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 14:08:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 9A42080848
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32f; helo=mail-wm1-x32f.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=f4qt9PHG
Received: from mail-wm1-x32f.google.com (mail-wm1-x32f.google.com
 [IPv6:2a00:1450:4864:20::32f])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9A42080848
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:08:10 +0000 (UTC)
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a14so42463155e9.1
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 06:08:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798380489; x=1798985289;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=p4daIJpofdxerCwDyKXhYQwx5lshlur8Z0HufYrqqtc=;
 b=f4qt9PHGgFnKCpcRaa+kQzZl1OnIrL3bfNUW+kMWDtm3np+YY9gYa1wRRQV2v1q1U2
 33PZvNZpYhGK7FDc9bqk4DNZvipM4Ot4MbG0I7HN2HlOhq7zy2Os78JxDsyQCiJ7mB9G
 q8F4FeIjuQZJlHy9oru6qHPrywa+DrTdHOHF8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798380489; x=1798985289;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=p4daIJpofdxerCwDyKXhYQwx5lshlur8Z0HufYrqqtc=;
 b=1G0HrxPLRAuCnSOXfBXCp24fN0F6weCksZDg83W+3IaJWuF1shiuge2f7p31RoZeL2
 ARe53cuk8a+t4MugbYh+PzjJ2X1cNHlcmBI1+YTYyU6EaxqA9ES8eogIqIabQeK+VDnB
 Ju7pSwPcIXfHlo83vU2r+vN9bxtPdSm3T9pfhtRF0tyLB0LWDFOHqcckvad0joWF5tbY
 dHfowaQczNxVe/LsPOhHn4eh6mcpsBfs+F0e6j9Ljjt4+5Q90GNpq2uWjQobdSgnnlBe
 fon351FoX/Ef8fphK7EAyM8I4Zmw/7xdc5I7rZqmXPtS5LgN5+c1lpa62kl4keDTyrht
 RLIw==
X-Gm-Message-State: AB4q+uFHl8VTVfMueP9dDJL8YV0hgusQ3p+8DfjjwKm9yHR2/JRYB8Jj
 Ni++0O3vCFaX6vPITXBNeU7qt2QkTysSLIGTa+lLhnBWYU4WIusY+agGtZw6FNASzLp+pCPJr7L
 xOksDVeA=
X-Gm-Gg: AZFdTZeQE0ITXlxX19WIuuduL5ccosYhQSZVhMjFpIVLnBbcAHNrPFImSuWUYbBOxZm
 ypRy5YG5l0mPDrm4pLZJkgNO4y6ayCOe3YLaON2zHoI5Ok9JAcWWFODAZO9o0476lE6hGMh9086
 tztfb1HO9Mqheq5h/rhumKMsFJK9D472Yi9JkQ0b8Pn505rkNr0oyFTJhl7pf9UGrmNLZP47PSp
 O2osqNcWQHU/i/ea+EFyTxz26UhSOHwiYKV2ED71dHGFolcoFLNb4tmqv9nPeRTlW7y9oUxZCZu
 Ei29VYHBmjmUbDzumJ1+/FSuypueAvuRX26qHYh/4PHbLSUPWeeYTzy91fT1v2m67TzBf9ceMrp
 HLA7LdQauB0K9D6hO4GNWa/96+iIW8URZHctwUC9vD/CIbHCOEnxXwmz7JYaDNyX1qVtoObTMbC
 +U9AM2XiNHC5H8uK55nzk9eKezmeTE+dyUnBZdtOeg/eQBbxT0E4ujcQWQRRfidDkulW72EM/8u
 g6q1ymM+GVLBONE3yJcmSXJEUmy1NMjCCkyz7oQclIbn69V1Q5tZfdQwFw/shHH6XabX/+qzE0Z
 XCJ/sgFaWz46NUx0f1xX0jbjlGi99/YV4OgcAdReG6fqaxqXlpI0zrAjtV7eo1+DWJXb8MHhb0u
 GKS0wF5A3QkKUnPPOdMIB+Q0S8X6AW9+31nRRFxVVOcXNB1OgQSsB2OOKjFUIJslOszyHTViCEO
 o=
X-Received: by 2002:a05:600c:3507:b0:4bd:93a4:5101 with SMTP id
 5b1f17b1804b1-4bdcf8b9125mr273948325e9.28.1798380488150; 
 Sun, 27 Dec 2026 06:08:08 -0800 (PST)
Received: from panicking.amarulasolutions.com
 (mob-31-26-77-233.net.vodafone.it. [31.26.77.233])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb104a20esm539197095e9.11.2026.12.27.06.08.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 06:08:06 -0800 (PST)
From: Michael Trimarchi <michael@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: linux-amarula@amarulasolutions.com, thomas.petazzoni@bootlin.com,
 giulio.benetti@benettiengineering.com,
 Michael Trimarchi <michael@amarulasolutions.com>
Date: Sun, 27 Dec 2026 15:07:31 +0100
Message-ID: <20261227140751.651369-6-michael@amarulasolutions.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261227140751.651369-1-michael@amarulasolutions.com>
References: <20261227140751.651369-1-michael@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 05/24] package/pkg-generic.mk: integrate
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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
 package/pkg-generic.mk | 645 ++++++++++++++++++++++++++++++++---------
 1 file changed, 503 insertions(+), 142 deletions(-)

diff --git a/package/pkg-generic.mk b/package/pkg-generic.mk
index c11afe1068..1c6a7bd022 100644
--- a/package/pkg-generic.mk
+++ b/package/pkg-generic.mk
@@ -1,3 +1,84 @@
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
+	@# Generate install script (Make-level, no shell involved)
+	$(file >$(@D)/.sstate-install-staging.sh,#!/bin/bash)
+	$(foreach h,$($(PKG)_PRE_INSTALL_STAGING_HOOKS),$(file >>$(@D)/.sstate-install-staging.sh,cd "$(TOPDIR)")$(file >>$(@D)/.sstate-install-staging.sh,$(call $(h))))
+	$(file >>$(@D)/.sstate-install-staging.sh,$($(PKG)_INSTALL_STAGING_CMDS))
+	$(foreach h,$($(PKG)_POST_INSTALL_STAGING_HOOKS),$(file >>$(@D)/.sstate-install-staging.sh,cd "$(TOPDIR)")$(file >>$(@D)/.sstate-install-staging.sh,$(call $(h))))
+	@sed -i 's/^[[:space:]]*@//' "$(@D)/.sstate-install-staging.sh"
+	@# Execute: skip on cache hit, overlay capture, or direct
+	+$(Q)if [ "$(BR2_SSTATE_CACHE)" = "y" ] && [ -f "$(@D)/.sstate-hit" ]; then \
+		echo ">>> $($(PKG)_NAME)  Skipping install to staging (sstate cache hit)"; \
+	elif [ "$(BR2_SSTATE_CACHE)" = "y" ] && \
+		OVL=$$($(TOPDIR)/support/scripts/capture-overlay.sh check) && \
+		[ "$${OVL}" = "supported" ]; then \
+		$(call MESSAGE,"Installing to staging directory (capturing with OverlayFS)"); \
+		$(call sstate-overlay-capture,staging,$(STAGING_DIR),$(@D)/.sstate-install-staging.sh) || exit 1; \
+		touch "$(@D)/.sstate-overlay"; \
+	else \
+		$(call MESSAGE,"Installing to staging directory"); \
+		$(SHELL) "$(@D)/.sstate-install-staging.sh"; \
+	fi
+	@# Post-install fixups are captured in the staging artifact; skip on hit
+	$(Q)if [ "$(BR2_SSTATE_CACHE)" = "y" ] && [ -f "$(@D)/.sstate-hit" ]; then \
+		:; \
+	elif test -n "$($(PKG)_CONFIG_SCRIPTS)" ; then \
+		$(call MESSAGE,"Fixing package configuration files") ;\
+			$(SED)  "s,$(HOST_DIR),@HOST_DIR@,g" \
+				-e "s,$(BASE_DIR),@BASE_DIR@,g" \
+				-e "s,^\(exec_\)\?prefix=.*,\1prefix=@STAGING_DIR@/usr,g" \
+				-e "s,-I/usr/,-I@STAGING_DIR@/usr/,g" \
+				-e "s,-L/usr/,-L@STAGING_DIR@/usr/,g" \
+				-e 's,@STAGING_DIR@,$$(dirname $$(readlink -e $$0))/../..,g' \
+				-e 's,@HOST_DIR@,$$(dirname $$(readlink -e $$0))/../../../..,g' \
+				-e "s,@BASE_DIR@,$(BASE_DIR),g" \
+				$(addprefix $(STAGING_DIR)/usr/bin/,$($(PKG)_CONFIG_SCRIPTS)) ;\
+	fi
+	$(Q)if [ "$(BR2_SSTATE_CACHE)" = "y" ] && [ -f "$(@D)/.sstate-hit" ]; then \
+		:; \
+	else \
+		$(call MESSAGE,"Fixing libtool files"); \
+		for la in $$(find $(STAGING_DIR)/usr/lib* -name "*.la"); do \
+			cp -a "$${la}" "$${la}.fixed" && \
+			$(SED) "s:$(BASE_DIR):@BASE_DIR@:g" \
+				-e "s:$(STAGING_DIR):@STAGING_DIR@:g" \
+				$(if $(TOOLCHAIN_EXTERNAL_INSTALL_DIR),\
+					-e "s:$(TOOLCHAIN_EXTERNAL_INSTALL_DIR):@TOOLCHAIN_EXTERNAL_INSTALL_DIR@:g") \
+				-e "s:\(['= ]\)/usr:\1@STAGING_DIR@/usr:g" \
+				-e "s:\(['= ]\)/lib:\1@STAGING_DIR@/lib:g" \
+				$(if $(TOOLCHAIN_EXTERNAL_INSTALL_DIR),\
+					-e "s:@TOOLCHAIN_EXTERNAL_INSTALL_DIR@:$(TOOLCHAIN_EXTERNAL_INSTALL_DIR):g") \
+				-e "s:@STAGING_DIR@:$(STAGING_DIR):g" \
+				-e "s:@BASE_DIR@:$(BASE_DIR):g" \
+				"$${la}.fixed" && \
+			if cmp -s "$${la}" "$${la}.fixed"; then \
+				rm -f "$${la}.fixed"; \
+			else \
+				mv "$${la}.fixed" "$${la}"; \
+			fi || exit 1; \
+		done; \
+	fi
+	@$(call step_end,install-staging)
+	$(Q)touch $@
 ################################################################################
 # Generic package infrastructure
 #
@@ -58,8 +139,10 @@ GLOBAL_INSTRUMENTATION_HOOKS += step_time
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
 
@@ -121,24 +204,45 @@ endif  # PPD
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
@@ -166,6 +270,204 @@ define REMOVE_CONFLICTING_USELESS_FILES_IN_TARGET
 	$(call remove-conflicting-useless-files,$(TARGET_DIR))
 endef
 
+################################################################################
+# sstate-cache helper macros
+################################################################################
+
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
+		   $(TOPDIR)/support/scripts/capture-overlay.sh manifest-verify \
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
+			$(TOPDIR)/support/scripts/capture-overlay.sh restore \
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
+	$(TOPDIR)/support/scripts/capture-overlay.sh manifest-publish \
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
+			$(TOPDIR)/support/scripts/capture-overlay.sh filelist \
+				--tarball "$(SSTATE_DIR)/$($(PKG)_NAME)-$${HASH}-$${phase}.tar.gz" \
+				--package "$($(PKG)_NAME)" \
+				--output "$$file_list" || exit 1; \
+		done
+endef
+
+# sstate-overlay-capture
+# Capture a single install phase using OverlayFS.
+# $1: phase name (host, staging, target)
+# $2: destination directory
+# $3: path to install script
+define sstate-overlay-capture
+	$(TOPDIR)/support/scripts/capture-overlay.sh overlay \
+		--dest "$(2)" \
+		--script "$(3)" \
+		--no-artifact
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
+		$(TOPDIR)/support/scripts/capture-overlay.sh capture \
+			--file-list "$$combined" \
+			--output "$(SSTATE_DIR)/$${PNAME}-$${HASH}-$${phase}.tar.gz" \
+			--dest "$$dest"; \
+		rm -f "$$combined"; \
+	done
+endef
+
 ################################################################################
 # Implicit targets -- produce a stamp file for each step of a package build
 ################################################################################
@@ -195,6 +497,36 @@ $(BUILD_DIR)/%/.stamp_downloaded:
 	@$(call step_end,download)
 	$(Q)touch $@
 
+# Compute the package state signature and restore the cache artifacts if a
+# complete entry exists. This is a separate step ordered after all dependency
+# hash steps so that dependency signatures are deterministic.
+$(BUILD_DIR)/%/.stamp_sstate_checked:
+	$(Q)if [ "$(BR2_SSTATE_CACHE)" = "y" ]; then \
+		rm -f "$(@D)/.sstate-hit" "$(@D)/.sstate-overlay"; \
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
 # Retrieve actual source archive, e.g. for prebuilt external toolchains
 $(BUILD_DIR)/%/.stamp_actual_downloaded:
 	@$(call step_start,actual-download)
@@ -206,19 +538,18 @@ $(BUILD_DIR)/%/.stamp_actual_downloaded:
 # Unpack the archive
 $(BUILD_DIR)/%/.stamp_extracted:
 	@$(call step_start,extract)
+	$(file >$(@D)/.sstate-extract.sh,#!/bin/bash)
+	$(file >>$(@D)/.sstate-extract.sh,$(call prepare-per-package-directory,$($(PKG)_FINAL_EXTRACT_DEPENDENCIES)))
+	$(file >>$(@D)/.sstate-extract.sh,mkdir -p $(@D))
+	$(foreach hook,$($(PKG)_PRE_EXTRACT_HOOKS),$(file >>$(@D)/.sstate-extract.sh,cd "$(TOPDIR)")$(file >>$(@D)/.sstate-extract.sh,$(call $(hook))))
+	$(file >>$(@D)/.sstate-extract.sh,$($(PKG)_EXTRACT_CMDS))
+	$(foreach hook,$($(PKG)_POST_EXTRACT_HOOKS),$(file >>$(@D)/.sstate-extract.sh,cd "$(TOPDIR)")$(file >>$(@D)/.sstate-extract.sh,$(call $(hook))))
+	$(file >>$(@D)/.sstate-extract.sh,chmod -R +rw $(@D))
+	@sed -i 's/^[[:space:]]*@//' "$(@D)/.sstate-extract.sh"
 	@$(call MESSAGE,"Extracting")
-	$(call prepare-per-package-directory,$($(PKG)_FINAL_EXTRACT_DEPENDENCIES))
-	$(foreach hook,$($(PKG)_PRE_EXTRACT_HOOKS),$(call $(hook))$(sep))
-	$(Q)mkdir -p $(@D)
-	$($(PKG)_EXTRACT_CMDS)
-# some packages have messed up permissions inside
-	$(Q)chmod -R +rw $(@D)
-	$(foreach hook,$($(PKG)_POST_EXTRACT_HOOKS),$(call $(hook))$(sep))
+	$(SHELL) "$(@D)/.sstate-extract.sh"
 	@$(call step_end,extract)
 	$(Q)touch $@
-
-# Rsync the source directory if the <pkg>_OVERRIDE_SRCDIR feature is
-# used.
 $(BUILD_DIR)/%/.stamp_rsynced:
 	@$(call step_start,rsync)
 	@$(call MESSAGE,"Syncing from source dir $(SRCDIR)")
@@ -233,157 +564,152 @@ $(BUILD_DIR)/%/.stamp_rsynced:
 # Patch
 $(BUILD_DIR)/%/.stamp_patched:
 	@$(call step_start,patch)
+	$(file >$(@D)/.sstate-patch.sh,#!/bin/bash)
+	$(foreach hook,$($(PKG)_PRE_PATCH_HOOKS),$(file >>$(@D)/.sstate-patch.sh,cd "$(TOPDIR)")$(file >>$(@D)/.sstate-patch.sh,$(call $(hook))))
+	$(foreach p,$($(PKG)_PATCH),$(file >>$(@D)/.sstate-patch.sh,$(APPLY_PATCHES) $(@D) $($(PKG)_DL_DIR) $(notdir $(p))))
+	$(foreach dir,$(call pkg-patches-dirs,$(PKG)),$(file >>$(@D)/.sstate-patch.sh,$(APPLY_PATCHES) $(@D) $(dir) \*.patch))
+	$(foreach hook,$($(PKG)_POST_PATCH_HOOKS),$(file >>$(@D)/.sstate-patch.sh,cd "$(TOPDIR)")$(file >>$(@D)/.sstate-patch.sh,$(call $(hook))))
+	@sed -i 's/^[[:space:]]*@//' "$(@D)/.sstate-patch.sh"
 	@$(call MESSAGE,"Patching")
-	$(foreach hook,$($(PKG)_PRE_PATCH_HOOKS),$(call $(hook))$(sep))
-	$(foreach p,$($(PKG)_PATCH),$(APPLY_PATCHES) $(@D) $($(PKG)_DL_DIR) $(notdir $(p))$(sep))
-	$(foreach dir,$(call pkg-patches-dirs,$(PKG)),\
-		$(Q)$(APPLY_PATCHES) $(@D) $(dir) \*.patch$(sep)\
-	)
-	$(foreach hook,$($(PKG)_POST_PATCH_HOOKS),$(call $(hook))$(sep))
+	$(SHELL) "$(@D)/.sstate-patch.sh"
 	@$(call step_end,patch)
 	$(Q)touch $@
-
-# Check that all directories specified in BR2_GLOBAL_PATCH_DIR exist.
-$(foreach dir,$(call qstrip,$(BR2_GLOBAL_PATCH_DIR)),\
-	$(if $(wildcard $(dir)),,\
-		$(error BR2_GLOBAL_PATCH_DIR contains nonexistent directory $(dir))))
-
-# Configure
 $(BUILD_DIR)/%/.stamp_configured:
 	@$(call step_start,configure)
-	@$(call MESSAGE,"Configuring")
-	$(Q)mkdir -p $(HOST_DIR) $(TARGET_DIR) $(STAGING_DIR) $(BINARIES_DIR)
-	$(call prepare-per-package-directory,$($(PKG)_FINAL_DEPENDENCIES))
-	$(foreach hook,$($(PKG)_POST_PREPARE_HOOKS),$(call $(hook))$(sep))
-	@$(call pkg_size_before,$(TARGET_DIR))
-	@$(call pkg_size_before,$(STAGING_DIR),-staging)
-	@$(call pkg_size_before,$(BINARIES_DIR),-images)
-	@$(call pkg_size_before,$(HOST_DIR),-host)
-	$(foreach hook,$($(PKG)_PRE_CONFIGURE_HOOKS),$(call $(hook))$(sep))
-	$($(PKG)_CONFIGURE_CMDS)
-	$(foreach hook,$($(PKG)_POST_CONFIGURE_HOOKS),$(call $(hook))$(sep))
+	$(file >$(@D)/.sstate-configure.sh,#!/bin/bash)
+	$(file >>$(@D)/.sstate-configure.sh,mkdir -p $(HOST_DIR) $(TARGET_DIR) $(STAGING_DIR) $(BINARIES_DIR))
+	$(file >>$(@D)/.sstate-configure.sh,$(call prepare-per-package-directory,$($(PKG)_FINAL_DEPENDENCIES)))
+	$(foreach hook,$($(PKG)_POST_PREPARE_HOOKS),$(file >>$(@D)/.sstate-configure.sh,cd "$(TOPDIR)")$(file >>$(@D)/.sstate-configure.sh,$(call $(hook))))
+	$(foreach hook,$($(PKG)_PRE_CONFIGURE_HOOKS),$(file >>$(@D)/.sstate-configure.sh,cd "$(TOPDIR)")$(file >>$(@D)/.sstate-configure.sh,$(call $(hook))))
+	$(file >>$(@D)/.sstate-configure.sh,$($(PKG)_CONFIGURE_CMDS))
+	$(foreach hook,$($(PKG)_POST_CONFIGURE_HOOKS),$(file >>$(@D)/.sstate-configure.sh,cd "$(TOPDIR)")$(file >>$(@D)/.sstate-configure.sh,$(call $(hook))))
+	@sed -i 's/^[[:space:]]*@//' "$(@D)/.sstate-configure.sh"
+	$(Q)if [ "$(BR2_SSTATE_CACHE)" = "y" ] && [ -f "$(@D)/.sstate-hit" ]; then \
+		echo ">>> $($(PKG)_NAME)  Skipping configure (sstate cache hit)"; \
+	else \
+		mkdir -p "$(HOST_DIR)" "$(TARGET_DIR)" "$(STAGING_DIR)" "$(BINARIES_DIR)"; \
+		$(call pkg_size_before,$(TARGET_DIR)) || exit 1; \
+		$(call pkg_size_before,$(STAGING_DIR),-staging) || exit 1; \
+		$(call pkg_size_before,$(BINARIES_DIR),-images) || exit 1; \
+		$(call pkg_size_before,$(HOST_DIR),-host) || exit 1; \
+		$(call MESSAGE,"Configuring"); \
+		$(SHELL) "$(@D)/.sstate-configure.sh"; \
+	fi
 	@$(call step_end,configure)
 	$(Q)touch $@
-
-# Build
 $(BUILD_DIR)/%/.stamp_built:
 	@$(call step_start,build)
-	@$(call MESSAGE,"Building")
-	$(foreach hook,$($(PKG)_PRE_BUILD_HOOKS),$(call $(hook))$(sep))
-	+$($(PKG)_BUILD_CMDS)
-	$(foreach hook,$($(PKG)_POST_BUILD_HOOKS),$(call $(hook))$(sep))
+	$(file >$(@D)/.sstate-build.sh,#!/bin/bash)
+	$(foreach hook,$($(PKG)_PRE_BUILD_HOOKS),$(file >>$(@D)/.sstate-build.sh,cd "$(TOPDIR)")$(file >>$(@D)/.sstate-build.sh,$(call $(hook))))
+	$(file >>$(@D)/.sstate-build.sh,$($(PKG)_BUILD_CMDS))
+	$(foreach hook,$($(PKG)_POST_BUILD_HOOKS),$(file >>$(@D)/.sstate-build.sh,cd "$(TOPDIR)")$(file >>$(@D)/.sstate-build.sh,$(call $(hook))))
+	@sed -i 's/^[[:space:]]*@//' "$(@D)/.sstate-build.sh"
+	+$(Q)if [ "$(BR2_SSTATE_CACHE)" = "y" ] && [ -f "$(@D)/.sstate-hit" ]; then \
+		echo ">>> $($(PKG)_NAME)  Skipping building (sstate cache hit)"; \
+	else \
+		$(call MESSAGE,"Building"); \
+		$(SHELL) "$(@D)/.sstate-build.sh"; \
+	fi
 	@$(call step_end,build)
 	$(Q)touch $@
-
-# Install to host dir
 $(BUILD_DIR)/%/.stamp_host_installed:
 	@$(call step_start,install-host)
-	@$(call MESSAGE,"Installing to host directory")
-	$(foreach hook,$($(PKG)_PRE_INSTALL_HOOKS),$(call $(hook))$(sep))
-	+$($(PKG)_INSTALL_CMDS)
-	$(foreach hook,$($(PKG)_POST_INSTALL_HOOKS),$(call $(hook))$(sep))
-	@$(call step_end,install-host)
-	$(Q)touch $@
-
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
-	@$(call MESSAGE,"Installing to staging directory")
-	$(foreach hook,$($(PKG)_PRE_INSTALL_STAGING_HOOKS),$(call $(hook))$(sep))
-	+$($(PKG)_INSTALL_STAGING_CMDS)
-	$(foreach hook,$($(PKG)_POST_INSTALL_STAGING_HOOKS),$(call $(hook))$(sep))
-	$(Q)if test -n "$($(PKG)_CONFIG_SCRIPTS)" ; then \
-		$(call MESSAGE,"Fixing package configuration files") ;\
-			$(SED)  "s,$(HOST_DIR),@HOST_DIR@,g" \
-				-e "s,$(BASE_DIR),@BASE_DIR@,g" \
-				-e "s,^\(exec_\)\?prefix=.*,\1prefix=@STAGING_DIR@/usr,g" \
-				-e "s,-I/usr/,-I@STAGING_DIR@/usr/,g" \
-				-e "s,-L/usr/,-L@STAGING_DIR@/usr/,g" \
-				-e 's,@STAGING_DIR@,$$(dirname $$(readlink -e $$0))/../..,g' \
-				-e 's,@HOST_DIR@,$$(dirname $$(readlink -e $$0))/../../../..,g' \
-				-e "s,@BASE_DIR@,$(BASE_DIR),g" \
-				$(addprefix $(STAGING_DIR)/usr/bin/,$($(PKG)_CONFIG_SCRIPTS)) ;\
+	@# Generate install script (Make-level, no shell involved)
+	$(file >$(@D)/.sstate-install-host.sh,#!/bin/bash)
+	$(foreach h,$($(PKG)_PRE_INSTALL_HOOKS),$(file >>$(@D)/.sstate-install-host.sh,cd "$(TOPDIR)")$(file >>$(@D)/.sstate-install-host.sh,$(call $(h))))
+	$(file >>$(@D)/.sstate-install-host.sh,$($(PKG)_INSTALL_CMDS))
+	$(foreach h,$($(PKG)_POST_INSTALL_HOOKS),$(file >>$(@D)/.sstate-install-host.sh,cd "$(TOPDIR)")$(file >>$(@D)/.sstate-install-host.sh,$(call $(h))))
+	@# Strip @ prefixes left from $(Q) expansion in the script
+	@sed -i 's/^[[:space:]]*@//' "$(@D)/.sstate-install-host.sh"
+	@# Execute: skip on cache hit, overlay capture, or run directly
+	+$(Q)if [ "$(BR2_SSTATE_CACHE)" = "y" ] && [ -f "$(@D)/.sstate-hit" ]; then \
+		echo ">>> $($(PKG)_NAME)  Skipping install to host (sstate cache hit)"; \
+	elif [ "$(BR2_SSTATE_CACHE)" = "y" ] && \
+		OVL=$$($(TOPDIR)/support/scripts/capture-overlay.sh check) && \
+		[ "$${OVL}" = "supported" ]; then \
+		$(call MESSAGE,"Installing to host directory (capturing with OverlayFS)"); \
+		$(call sstate-overlay-capture,host,$(HOST_DIR),$(@D)/.sstate-install-host.sh) || exit 1; \
+		touch "$(@D)/.sstate-overlay"; \
+	else \
+		$(call MESSAGE,"Installing to host directory"); \
+		$(SHELL) "$(@D)/.sstate-install-host.sh"; \
 	fi
-	@$(call MESSAGE,"Fixing libtool files")
-	for la in $$(find $(STAGING_DIR)/usr/lib* -name "*.la"); do \
-		cp -a "$${la}" "$${la}.fixed" && \
-		$(SED) "s:$(BASE_DIR):@BASE_DIR@:g" \
-			-e "s:$(STAGING_DIR):@STAGING_DIR@:g" \
-			$(if $(TOOLCHAIN_EXTERNAL_INSTALL_DIR),\
-				-e "s:$(TOOLCHAIN_EXTERNAL_INSTALL_DIR):@TOOLCHAIN_EXTERNAL_INSTALL_DIR@:g") \
-			-e "s:\(['= ]\)/usr:\\1@STAGING_DIR@/usr:g" \
-			-e "s:\(['= ]\)/lib:\\1@STAGING_DIR@/lib:g" \
-			$(if $(TOOLCHAIN_EXTERNAL_INSTALL_DIR),\
-				-e "s:@TOOLCHAIN_EXTERNAL_INSTALL_DIR@:$(TOOLCHAIN_EXTERNAL_INSTALL_DIR):g") \
-			-e "s:@STAGING_DIR@:$(STAGING_DIR):g" \
-			-e "s:@BASE_DIR@:$(BASE_DIR):g" \
-			"$${la}.fixed" && \
-		if cmp -s "$${la}" "$${la}.fixed"; then \
-			rm -f "$${la}.fixed"; \
-		else \
-			mv "$${la}.fixed" "$${la}"; \
-		fi || exit 1; \
-	done
-	@$(call step_end,install-staging)
+	@$(call step_end,install-host)
 	$(Q)touch $@
-
-# Install to images dir
 $(BUILD_DIR)/%/.stamp_images_installed:
 	@$(call step_start,install-image)
-	@$(call MESSAGE,"Installing to images directory")
-	$(foreach hook,$($(PKG)_PRE_INSTALL_IMAGES_HOOKS),$(call $(hook))$(sep))
-	+$($(PKG)_INSTALL_IMAGES_CMDS)
-	$(foreach hook,$($(PKG)_POST_INSTALL_IMAGES_HOOKS),$(call $(hook))$(sep))
+	$(file >$(@D)/.sstate-install-images.sh,#!/bin/bash)
+	$(file >>$(@D)/.sstate-install-images.sh,cd "$(TOPDIR)")
+	$(foreach h,$($(PKG)_PRE_INSTALL_IMAGES_HOOKS),$(file >>$(@D)/.sstate-install-images.sh,cd "$(TOPDIR)")$(file >>$(@D)/.sstate-install-images.sh,$(call $(h))))
+	$(file >>$(@D)/.sstate-install-images.sh,$($(PKG)_INSTALL_IMAGES_CMDS))
+	$(foreach h,$($(PKG)_POST_INSTALL_IMAGES_HOOKS),$(file >>$(@D)/.sstate-install-images.sh,cd "$(TOPDIR)")$(file >>$(@D)/.sstate-install-images.sh,$(call $(h))))
+	@sed -i 's/^[[:space:]]*@//' "$(@D)/.sstate-install-images.sh"
+	+$(Q)if [ "$(BR2_SSTATE_CACHE)" = "y" ] && [ -f "$(@D)/.sstate-hit" ]; then \
+		echo ">>> $($(PKG)_NAME)  Skipping install to images (sstate cache hit)"; \
+	elif [ "$(BR2_SSTATE_CACHE)" = "y" ] && \
+		OVL=$$($(TOPDIR)/support/scripts/capture-overlay.sh check) && \
+		[ "$${OVL}" = "supported" ]; then \
+		$(call MESSAGE,"Installing to images directory (capturing with OverlayFS)"); \
+		$(call sstate-overlay-capture,images,$(BINARIES_DIR),$(@D)/.sstate-install-images.sh) || exit 1; \
+		touch "$(@D)/.sstate-overlay"; \
+	else \
+		$(call MESSAGE,"Installing to images directory"); \
+		$(SHELL) "$(@D)/.sstate-install-images.sh"; \
+	fi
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
+	@# Generate install script (Make-level, no shell involved)
+	$(file >$(@D)/.sstate-install-target.sh,#!/bin/bash)
+	$(foreach h,$($(PKG)_PRE_INSTALL_TARGET_HOOKS),$(file >>$(@D)/.sstate-install-target.sh,cd "$(TOPDIR)")$(file >>$(@D)/.sstate-install-target.sh,$(call $(h))))
+	$(file >>$(@D)/.sstate-install-target.sh,$($(PKG)_INSTALL_TARGET_CMDS))
+	$(if $(BR2_INIT_SYSTEMD),$(file >>$(@D)/.sstate-install-target.sh,$($(PKG)_INSTALL_INIT_SYSTEMD)))
+	$(if $(BR2_INIT_SYSV)$(BR2_INIT_BUSYBOX),$(file >>$(@D)/.sstate-install-target.sh,$($(PKG)_INSTALL_INIT_SYSV)))
+	$(if $(BR2_INIT_OPENRC),$(file >>$(@D)/.sstate-install-target.sh,$(or $($(PKG)_INSTALL_INIT_OPENRC),$($(PKG)_INSTALL_INIT_SYSV))))
+	$(foreach h,$($(PKG)_POST_INSTALL_TARGET_HOOKS),$(file >>$(@D)/.sstate-install-target.sh,cd "$(TOPDIR)")$(file >>$(@D)/.sstate-install-target.sh,$(call $(h))))
+	@sed -i 's/^[[:space:]]*@//' "$(@D)/.sstate-install-target.sh"
+	@# Execute: skip on cache hit, overlay capture, or direct
+	+$(Q)if [ "$(BR2_SSTATE_CACHE)" = "y" ] && [ -f "$(@D)/.sstate-hit" ]; then \
+		echo ">>> $($(PKG)_NAME)  Skipping install to target (sstate cache hit)"; \
+	elif [ "$(BR2_SSTATE_CACHE)" = "y" ] && \
+		OVL=$$($(TOPDIR)/support/scripts/capture-overlay.sh check) && \
+		[ "$${OVL}" = "supported" ]; then \
+		$(call MESSAGE,"Installing to target (capturing with OverlayFS)"); \
+		$(call sstate-overlay-capture,target,$(TARGET_DIR),$(@D)/.sstate-install-target.sh) || exit 1; \
+		touch "$(@D)/.sstate-overlay"; \
+	else \
+		$(call MESSAGE,"Installing to target"); \
+		$(SHELL) "$(@D)/.sstate-install-target.sh"; \
+	fi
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
+	$(if $(filter y,$(BR2_SSTATE_CACHE)),$(file >$(@D)/.sstate-artifacts.sh,$(call sstate-create-artifacts)))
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
+			$(SHELL) "$(@D)/.sstate-artifacts.sh" || { flock -u 8; exit 1; }; \
+			$(call sstate-manifest-publish) || { flock -u 8; exit 1; }; \
+			flock -u 8; \
+		fi; \
+	fi
 	$(Q)touch $@
 
 # Remove package sources
@@ -781,6 +1107,16 @@ ifneq ($(1),host-skeleton)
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
@@ -852,6 +1188,15 @@ $(2)_TARGET_EXTRACT =		$$($(2)_DIR)/.stamp_extracted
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
@@ -963,6 +1308,18 @@ $(1)-extract:			$$($(2)_TARGET_EXTRACT)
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
@@ -1062,6 +1419,7 @@ endif
 			rm -f $$($(2)_TARGET_INSTALL_TARGET)
 			rm -f $$($(2)_TARGET_INSTALL_IMAGES)
 			rm -f $$($(2)_TARGET_INSTALL_HOST)
+			rm -f $$($(2)_DIR)/.sstate-hit $$($(2)_DIR)/.sstate-overlay
 
 $(1)-reinstall:		$(1)-clean-for-reinstall .WAIT $(1)
 
@@ -1090,6 +1448,7 @@ $$($(2)_TARGET_RSYNC):			PKG=$(2)
 $$($(2)_TARGET_PATCH):			PKG=$(2)
 $$($(2)_TARGET_EXTRACT):		PKG=$(2)
 $$($(2)_TARGET_SOURCE):			PKG=$(2)
+$$($(2)_TARGET_SSTATE_CHECKED):		PKG=$(2)
 $$($(2)_TARGET_ACTUAL_SOURCE):		PKG=$(2)
 $$($(2)_TARGET_DIRCLEAN):		PKG=$(2)
 $$($(2)_TARGET_DIRCLEAN):		NAME=$(1)
@@ -1310,7 +1669,8 @@ DL_TOOLS_DEPENDENCIES += $$(call extractor-system-dependency,$$($(2)_SOURCE))
 	$(1)-show-depends \
 	$(1)-show-info \
 	$(1)-show-version \
-	$(1)-source
+	$(1)-source \
+	$(1)-sstate-checked
 
 ifneq ($$($(2)_SOURCE),)
 ifeq ($$($(2)_SITE),)
@@ -1339,3 +1699,4 @@ generic-package = $(call inner-generic-package,$(pkgname),$(call UPPERCASE,$(pkg
 host-generic-package = $(call inner-generic-package,host-$(pkgname),$(call UPPERCASE,host-$(pkgname)),$(call UPPERCASE,$(pkgname)),host)
 
 # :mode=makefile:
+# Install to staging dir
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
