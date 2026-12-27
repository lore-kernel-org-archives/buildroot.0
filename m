Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C960606A31A
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 14:09:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=G1hvCAXZ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=dVVjOo9N
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5820940670;
	Sun, 27 Dec 2026 14:09:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pdrl9yCjEQwR; Sun, 27 Dec 2026 14:09:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org B2BCE40629
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798380534;
	b=V0YwJJshdUQBsOAaPKW0YHtkIcMMT2KSOUvFhpXHEW2jkhB5GffwPbnQxyehWpYrCrAC
	 wVQ03nyDZ6Ho3Zh+LKKcIayKZhimeo+qBe3MkyD026sZwgM9Kezf6sFpFhGZuoYjqvVH4
	 Z95+H1T4lzedKdnmh1zQ9Z6F8kbBt1WYfJ5tQ69Yqbu3sMm6iTbr92SFX8H0fUg9kmIVC
	 TMYSMQQyZEUoGNXtbXGra0CDJbZFlop774x90Edx6UAkKB0dkGpz53Pu4CUUw3bdhCSta
	 gxHvpZ91YBMDEvHZ712HFu9GJNDDDAOA3jIzWVHgNJCVGPv5pGUjCDzf8xoz6WUpo4Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798380534;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=m+Ph1YoCus8OASJsM2if0cZ5GEo7DmLCkELAXv15KTo=;
	b=W2SdJ0XY21Ye+J3LkkhtQz7h2L3CSzO5BU+vsO21Nnkt7a95rM6IWG79m4PigdIH3ftx
	 N4wysMbaq/0bgnRIq9CNYZjj4QMN6FWYfklRxpUr4JJqHRdhGa11WiZ1wKoxYLg2GUOC/
	 SSzpA3gI9P+/LrDVapE/wApIlsV8LqlcSpqvZQY5cuu7WEeS4xo6P7wAtvTrvwy1YV+Lm
	 /RQXr8nZ/UCSp7G1KA3K0aYzSiiPEKTO5P2gfrev+0xG1INkn2QOAeFdTLGs4yGI1j2c8
	 IpUm/t5nPM/iyzLJSqfyepBimoWnLEZVdwYcFdY599zCSv5KpBiRJKnflN7qSNAaQ/w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798380534;
	bh=m+Ph1YoCus8OASJsM2if0cZ5GEo7DmLCkELAXv15KTo=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=G1hvCAXZP0ROfJvZynbv9FTA1LRgrGjjvExdJE3wa69gcNREhNZv9AUAsww7JyGx0
	 PAmwN51YQy0L8eGwZDZpXb366yQwo+umj5VklsylyagbTUhL6eYiYMf+Fpp4qBbmZs
	 /1a65Ab2/0wX+jm2LL/pTTcmnL8fithenHISjY1R/T9rpaz2/ZTleVxFXcVyw6wqON
	 cB1Zy+gNHcqyUOuM4pK5kZwD5MidcPcjE0v6q9lZzTEzHiPMBG2+1a4IYKoYdCdZRG
	 G6IuwiBpvPDhlBf9ASloZHffTFcIoCEfkGeWwHuKnyHdugC9DvUHSH/FObTLSiP//D
	 Hhn+CLQSP0yfA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B2BCE40629;
	Sun, 27 Dec 2026 14:08:54 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 12A8EA0F
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:08:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id EC9DC605DF
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:08:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sLLJ7FUF25tm for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 14:08:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 7F43B605A9
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::334; helo=mail-wm1-x334.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=dVVjOo9N
Received: from mail-wm1-x334.google.com (mail-wm1-x334.google.com
 [IPv6:2a00:1450:4864:20::334])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7F43B605A9
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:08:50 +0000 (UTC)
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4bc37c1b6deso41301575e9.3
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 06:08:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798380529; x=1798985329;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XFSLOwsQvkuvBTNv9JyPl3icxpPOWoQCnp3gBuvto7U=;
 b=dVVjOo9NU9o1QFXEQY3lOwn9Fz2aSdlpeE3OsbPWK6ICSZQE2jNvJ7OpzEo7Cc5b3p
 CZTLu3ywph2jksmxQxZwDTW5RrnVX34OAO9xexTLxZ2GuvACT4LPGxwEvoslsXWm5CRt
 xCX66gBqTqpZplJKjbrEr4D531LER/bvBOGfY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798380529; x=1798985329;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=XFSLOwsQvkuvBTNv9JyPl3icxpPOWoQCnp3gBuvto7U=;
 b=y2QvEqi1/64EumW6iiM7kZ+UQjwjk1dWTzuD4kHYY9oRaY4Ijp36gbtOb9TKirh2py
 ZEhT8ZMP+aj5xcx7Gt7LtnUtOYL3P0iaKaVatuh1zkuEhcE5QGuQGvEB7Ctkj7Sl7jNw
 rsp1Crmy/JMClh1iVyvIl8f8+a0h8ZIUXlcOahnS6Seu9r81yTg7c0TTa//EkfS1G0IV
 +kB0uZ+ZBEtaQwUJpyBrdfgDVemLmkev99Z0BmZO5hpK76wr15Qy9+td+MjGkom0+aXt
 qoBhLM5fyH1BS2dbKIP2Etwe3mliEGnwqiKgKS53X7zQkjCCW/ogSFLxhkzA3N8ijK/x
 fxdg==
X-Gm-Message-State: AB4q+uG1WBaA/F7QIjtuJaQruoTxKOyRSuoMefCK+skcmDjlhbQpK5K+
 JZkwDF8Wdubl/N6ot8DWqMljD1Z0dru+PxkSyhjDCvQe9bjXRejacFyHcW0BRSCydxRQkTcifzC
 b63DbKPs=
X-Gm-Gg: AZFdTZdiCH5mT1HO8LVAkSmDU3gaL13KotL1a8VnvDSdbNmGmkoj/JFwKiQeJPJ+A5f
 oxmgdShVt7uv8B+4EofHIwp8Hg79FgItv+5TtmzkzBsGomu22v51qm9yTAXU+P4cal2d4uZOc1G
 jyibrashM+H5lEVtsPG9e0yiGPHe+K54bLHzCdV+kMt1zFs6sgJAlpLR6zYaf+SWY7a/4Wc+tWM
 pEP9q36j2UFeUeIcWU4fxqg8YlNZROXVF1WG6O3tHRttrvUoOB7+MMi+VTBf1ZyUHcfKn0cd/Uz
 Mhd5kCpZ6BDGb7z9gZRbxbd5nfqcp3UA0QTwR21QrA9O6bfDdhT1lNI2kdK2Ln2POCirHceQIJk
 u4fhQbrZWrb0GDRV4qvRgGjUEFWEoZ+TYxmCbi4rJvRKYBP96DDyV1FclUT/0+ofkOUFVi48Uso
 80pOExolqevCy96DsQBZECWFw75RwfVPN2sw0ISp7XhzVH4j3RT1WsRfUictBjkzpHYg7cM9F+B
 fu7oitKV5r+UzvsHTC7+45uUrDbt5Q2m/x9/MmwvE5IfhXAu5/f61b8nlyWyUErDElVixgSvKbM
 XI5y49ytO4mtXdQHa/v/QK6YtP36i5qHW3AwJF4uFQTMOgY2bhy7RTWpD7Kz/YqXOtycaa+TQAf
 U9N7GuS+t1VEO1apqKtfDdZQRXO30OgAQ9shMI6A6Jzm/m7oxURyTiBTiHVSG9mItlVacKDGNC7
 CBTf3PpbODwCH6GBOIv+8V
X-Received: by 2002:a05:600c:1d07:b0:4bc:2bfe:978c with SMTP id
 5b1f17b1804b1-4bdcf8e3456mr279513105e9.26.1798380528764; 
 Sun, 27 Dec 2026 06:08:48 -0800 (PST)
Received: from panicking.amarulasolutions.com
 (mob-31-26-77-233.net.vodafone.it. [31.26.77.233])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb104a20esm539197095e9.11.2026.12.27.06.08.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 06:08:48 -0800 (PST)
From: Michael Trimarchi <michael@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: linux-amarula@amarulasolutions.com, thomas.petazzoni@bootlin.com,
 giulio.benetti@benettiengineering.com,
 Michael Trimarchi <michael@amarulasolutions.com>
Date: Sun, 27 Dec 2026 15:07:49 +0100
Message-ID: <20261227140751.651369-24-michael@amarulasolutions.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261227140751.651369-1-michael@amarulasolutions.com>
References: <20261227140751.651369-1-michael@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 23/24] sstate-cache: log cache misses and add
 statistics report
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

Cache hits printed a message, but misses were silent, making it hard to
see why a package was rebuilt or to collect cache statistics in CI.

Log explicit messages for forced rebuilds, normal cache misses with the
package signature hash and debug log path, and packages bypassed due to
an override. Record the package name for excluded packages so they can be
reported as well.

Add support/scripts/sstate-stats.sh and a make sstate-stats target that
reports the cache directory size, manifest/artifact/hash counts, and the
current build's hit, miss and excluded counts with the corresponding
package lists (or summary counts only with --summary). Add unit coverage
and smoke/PPD assertions for miss logging and the report, and document
the new messages and target.

Assisted-By: LLM
Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
---
New in v2:
- Add explicit cache miss logging and the sstate-stats report target.
---
 Makefile                              |   8 ++
 docs/manual/sstate-cache-support.adoc |  37 ++++++++
 package/pkg-generic.mk                |  11 ++-
 support/scripts/sstate-cache-test.sh  |  70 +++++++++++++++
 support/scripts/sstate-stats.sh       | 118 ++++++++++++++++++++++++++
 5 files changed, 242 insertions(+), 2 deletions(-)
 create mode 100755 support/scripts/sstate-stats.sh

diff --git a/Makefile b/Makefile
index 63cf7731e5..af37b4f4d0 100644
--- a/Makefile
+++ b/Makefile
@@ -1186,6 +1186,14 @@ sstate-clean:
 			"$(SSTATE_HASH_DIR)/$${name}-$${hash}.log"; \
 	done
 
+.PHONY: sstate-stats
+sstate-stats:
+	@$(call MESSAGE,"Collecting sstate cache statistics")
+	$(Q)$(TOPDIR)/support/scripts/sstate-stats.sh \
+		--build-dir "$(BUILD_DIR)" \
+		--cache-dir "$(SSTATE_DIR)" \
+		--hash-dir "$(SSTATE_HASH_DIR)"
+
 .PHONY: distclean
 distclean: clean
 ifeq ($(O),$(CURDIR)/output)
diff --git a/docs/manual/sstate-cache-support.adoc b/docs/manual/sstate-cache-support.adoc
index bae1a1c06e..78fa272db9 100644
--- a/docs/manual/sstate-cache-support.adoc
+++ b/docs/manual/sstate-cache-support.adoc
@@ -343,3 +343,40 @@ sections.
 
 Comparing the debug logs for two different hashes of the same package
 shows exactly which input changed between builds.
+
+Cache hits print a +sstate cache hit - restoring artifacts+ message, while
+cache misses print +sstate cache miss - rebuilding+ together with the
+package signature hash and the path of its debug log. Forced rebuilds
+print +sstate cache miss - forced rebuild+, and packages bypassed because
+of an override print +sstate cache bypassed - excluded from cache+.
+
+To get a summary of the current build and cache, run +make sstate-stats+:
+
+----
+$ make sstate-stats
+sstate-cache statistics
+cache-dir: /home/user/.buildroot-sstate-cache
+cache-manifests: 82
+cache-artifacts: 328
+cache-size: 303M
+cache-size-kb: 310272
+hash-files: 82
+build-dir: /home/user/buildroot/output/build
+packages: 74
+hits: 68
+misses: 6
+excluded: 0
+restored-packages:
+  busybox <hash>
+  ...
+missed-packages:
+  linux <hash>
+  ...
+excluded-packages:
+----
+
+The report lists cache manifests, artifacts and size, signature hash
+files, and the current build's hit, miss and excluded package counts with
+the corresponding package names and hashes. Pass +--summary+ to the
+script together with +--build-dir+ and +--cache-dir+ to print only the
+summary counts.
diff --git a/package/pkg-generic.mk b/package/pkg-generic.mk
index 8a5595157e..feeaa772a8 100644
--- a/package/pkg-generic.mk
+++ b/package/pkg-generic.mk
@@ -639,18 +639,22 @@ $(BUILD_DIR)/%/.stamp_sstate_checked:
 			rm -f "$(@D)/.sstate-hash" "$(@D)/.sstate-force-miss" \
 				"$(SSTATE_STATE_DIR)/$($(PKG)_NAME).hash"; \
 			: > "$(SSTATE_STATE_DIR)/$($(PKG)_NAME).excluded"; \
+			echo "$($(PKG)_NAME)" > "$(@D)/.sstate-pkgname"; \
 			touch "$(@D)/.sstate-excluded"; \
+			$(call MESSAGE,"sstate cache bypassed - excluded from cache"); \
 		else \
 			rm -f "$(SSTATE_STATE_DIR)/$($(PKG)_NAME).excluded"; \
 			$(call sstate-compute-hash) || exit 1; \
 			echo "$($(PKG)_NAME)" > "$(@D)/.sstate-pkgname"; \
+			SSTATE_HASH=$$(cat "$(@D)/.sstate-hash" | tr -d '\012'); \
 			SSTATE_FORCE_MISS="no"; \
 			if [ -f "$(@D)/.sstate-force-miss" ]; then \
 				SSTATE_FORCE_MISS="yes"; \
 				rm -f "$(@D)/.sstate-force-miss"; \
 			fi; \
-			if [ "$${SSTATE_FORCE_MISS}" = "no" ]; then \
-				SSTATE_HASH=$$(cat "$(@D)/.sstate-hash" | tr -d '\012'); \
+			if [ "$${SSTATE_FORCE_MISS}" = "yes" ]; then \
+				$(call MESSAGE,"sstate cache miss - forced rebuild (hash $${SSTATE_HASH}, log $(SSTATE_HASH_DIR)/$($(PKG)_NAME)-$${SSTATE_HASH}.log)"); \
+			else \
 				exec 9>"$(SSTATE_DIR)/.lock-$($(PKG)_NAME)-$${SSTATE_HASH}"; \
 				flock -x 9; \
 				$(call sstate-check-cache); \
@@ -672,6 +676,9 @@ $(BUILD_DIR)/%/.stamp_sstate_checked:
 						rm -rf "$(PER_PACKAGE_DIR)/$($(PKG)_NAME)"; \
 					fi; \
 				fi; \
+				if [ "$${SSTATE_CACHE_HIT}" != "yes" ]; then \
+					$(call MESSAGE,"sstate cache miss - rebuilding (hash $${SSTATE_HASH}, log $(SSTATE_HASH_DIR)/$($(PKG)_NAME)-$${SSTATE_HASH}.log)"); \
+				fi; \
 				flock -u 9 || true; \
 			fi; \
 		fi; \
diff --git a/support/scripts/sstate-cache-test.sh b/support/scripts/sstate-cache-test.sh
index af1729e554..9fa50cd98f 100755
--- a/support/scripts/sstate-cache-test.sh
+++ b/support/scripts/sstate-cache-test.sh
@@ -23,6 +23,7 @@ TOPDIR=$(cd "$(dirname "$0")/../.." && pwd)
 HASH_SCRIPT="$TOPDIR/support/scripts/compute-hash.sh"
 CAPTURE_SCRIPT="$TOPDIR/support/scripts/capture-overlay.sh"
 RELOCATE_SCRIPT="$TOPDIR/support/scripts/sstate-relocate.sh"
+STATS_SCRIPT="$TOPDIR/support/scripts/sstate-stats.sh"
 DEFCONFIG="$TOPDIR/configs/sstate-cache-test_defconfig"
 JOBS="${JOBS:-8}"
 
@@ -517,6 +518,50 @@ EOF
     pass "docker-run mounts and exports the sstate cache directory"
 }
 
+test_sstate_stats() {
+    echo "== sstate-stats report tests"
+    local tmp="$WORK/sstate-stats"
+    mkdir -p "$tmp/build/hitpkg-1.0" "$tmp/build/misspkg-2.0" \
+        "$tmp/build/exclpkg-3.0" "$tmp/cache/hashes"
+    printf 'hitpkg\n' > "$tmp/build/hitpkg-1.0/.sstate-pkgname"
+    printf 'h1\n' > "$tmp/build/hitpkg-1.0/.sstate-hash"
+    : > "$tmp/build/hitpkg-1.0/.sstate-hit"
+    printf 'misspkg\n' > "$tmp/build/misspkg-2.0/.sstate-pkgname"
+    printf 'h2\n' > "$tmp/build/misspkg-2.0/.sstate-hash"
+    printf 'exclpkg\n' > "$tmp/build/exclpkg-3.0/.sstate-pkgname"
+    : > "$tmp/build/exclpkg-3.0/.sstate-excluded"
+    : > "$tmp/cache/hitpkg-h1.manifest"
+    : > "$tmp/cache/hitpkg-h1-target.tar.gz"
+    : > "$tmp/cache/hashes/hitpkg-h1.hash"
+
+    local out summary
+    out=$("$STATS_SCRIPT" --build-dir "$tmp/build" --cache-dir "$tmp/cache")
+    assert_eq "$(printf '%s\n' "$out" | sed -n 's/^cache-manifests: //p')" "1" \
+        "sstate-stats did not report cache manifest count"
+    assert_eq "$(printf '%s\n' "$out" | sed -n 's/^cache-artifacts: //p')" "1" \
+        "sstate-stats did not report cache artifact count"
+    assert_eq "$(printf '%s\n' "$out" | sed -n 's/^packages: //p')" "3" \
+        "sstate-stats did not report build package count"
+    assert_eq "$(printf '%s\n' "$out" | sed -n 's/^hits: //p')" "1" \
+        "sstate-stats did not report hit count"
+    assert_eq "$(printf '%s\n' "$out" | sed -n 's/^misses: //p')" "1" \
+        "sstate-stats did not report miss count"
+    assert_eq "$(printf '%s\n' "$out" | sed -n 's/^excluded: //p')" "1" \
+        "sstate-stats did not report excluded count"
+    printf '%s\n' "$out" | grep -qx '  hitpkg h1' \
+        || fail "sstate-stats did not list restored package"
+    printf '%s\n' "$out" | grep -qx '  misspkg h2' \
+        || fail "sstate-stats did not list missed package"
+    printf '%s\n' "$out" | grep -qx '  exclpkg' \
+        || fail "sstate-stats did not list excluded package"
+
+    summary=$("$STATS_SCRIPT" --build-dir "$tmp/build" --cache-dir "$tmp/cache" --summary)
+    if printf '%s\n' "$summary" | grep -q '^restored-packages:'; then
+        fail "sstate-stats --summary unexpectedly printed package lists"
+    fi
+    pass "sstate-stats reports build and cache statistics"
+}
+
 test_manifest() {
     echo "== manifest helper unit tests"
     local tmp="$WORK/manifest"
@@ -871,6 +916,8 @@ test_smoke() {
     if grep -RFq "$tmp" "$CACHE/hashes"/*.log; then
         fail "absolute test directory path leaked into hash logs"
     fi
+    grep -aq "sstate cache miss - rebuilding (hash " "$tmp/cold.log" \
+        || fail "cold build did not log sstate cache miss messages"
     pass "cold build produced valid cache manifests and path-independent hashes"
 
     echo "-- warm rebuild after make clean"
@@ -894,6 +941,18 @@ test_smoke() {
     verify_cache_manifests "$CACHE" >/dev/null
     pass "warm rebuild reused cache restore-only with identical signatures and file lists ($hits hits)"
 
+    BR2_SSTATE_CACHE_DIR="$CACHE" make -s -C "$TOPDIR" O="$out" sstate-stats \
+        > "$tmp/stats.log" 2>&1
+    local stats_hits
+    stats_hits=$(sed -n 's/^hits: //p' "$tmp/stats.log")
+    [ -n "$stats_hits" ] && [ "$stats_hits" -gt 0 ] \
+        || fail "sstate-stats did not report cache hits after warm build"
+    grep -q '^cache-manifests: ' "$tmp/stats.log" \
+        || fail "sstate-stats did not report cache directory statistics"
+    grep -q '^  busybox ' "$tmp/stats.log" \
+        || fail "sstate-stats did not list restored busybox package"
+    pass "sstate-stats reports cache and restored package statistics"
+
     echo "-- second output directory with the same cache"
     # Move the origin output directory away so that stale absolute paths would
     # actually be observable during the cross-output build.
@@ -1226,6 +1285,8 @@ EOF
         || fail "busybox missing from packages-file-list.txt after PPD cold build"
     [ -d "$out/per-package/busybox/target" ] \
         || fail "busybox per-package target directory was not created"
+    grep -aq "sstate cache miss - rebuilding (hash " "$tmp/cold.log" \
+        || fail "PPD cold build did not log sstate cache miss messages"
     assert_eq "$(cat "$out/images/ext-img1.txt")" "img 1 v1" \
         "ext-img1 image output is wrong after PPD cold build"
     assert_eq "$(cat "$out/images/ext-img2.txt")" "img 2 v1" \
@@ -1265,6 +1326,13 @@ EOF
     assert_eq "$(cat "$out/images/ext-img2.txt")" "img 2 v1" \
         "ext-img2 image output was not restored after PPD warm build"
     verify_cache_manifests "$cache" >/dev/null
+    BR2_SSTATE_CACHE_DIR="$cache" make -s -C "$TOPDIR" O="$out" sstate-stats \
+        > "$tmp/stats.log" 2>&1
+    stats_hits=$(sed -n 's/^hits: //p' "$tmp/stats.log")
+    [ -n "$stats_hits" ] && [ "$stats_hits" -gt 0 ] \
+        || fail "sstate-stats did not report PPD cache hits"
+    grep -q '^  busybox ' "$tmp/stats.log" \
+        || fail "sstate-stats did not list restored PPD busybox package"
     pass "parallel PPD warm rebuild restored cache and finalized output ($hits hits)"
 
     echo "-- parallel PPD cross-output relocation"
@@ -1596,6 +1664,7 @@ main() {
             test_external_and_local_hash
             test_host_env_hash
             test_docker_run_cache_mount
+            test_sstate_stats
             test_manifest
             test_relocate
             test_capture
@@ -1614,6 +1683,7 @@ main() {
             test_external_and_local_hash
             test_host_env_hash
             test_docker_run_cache_mount
+            test_sstate_stats
             test_manifest
             test_relocate
             test_capture
diff --git a/support/scripts/sstate-stats.sh b/support/scripts/sstate-stats.sh
new file mode 100755
index 0000000000..0da2552ac2
--- /dev/null
+++ b/support/scripts/sstate-stats.sh
@@ -0,0 +1,118 @@
+#!/usr/bin/env bash
+# Report sstate-cache statistics for the current build and cache directory.
+
+set -uo pipefail
+
+usage() {
+    cat >&2 <<'HELP'
+Usage: sstate-stats.sh --build-dir <dir> --cache-dir <dir> [--hash-dir <dir>] [--summary]
+HELP
+}
+
+BUILD_DIR=""
+CACHE_DIR=""
+HASH_DIR=""
+SUMMARY=0
+
+while [ $# -gt 0 ]; do
+    case "$1" in
+        --build-dir) BUILD_DIR="$2"; shift 2 ;;
+        --cache-dir) CACHE_DIR="$2"; shift 2 ;;
+        --hash-dir)  HASH_DIR="$2"; shift 2 ;;
+        --summary)   SUMMARY=1; shift ;;
+        -h|--help)   usage; exit 0 ;;
+        *) echo "ERROR: unknown argument: $1" >&2; usage; exit 1 ;;
+    esac
+done
+
+if [ -z "$BUILD_DIR" ] || [ -z "$CACHE_DIR" ]; then
+    echo "ERROR: --build-dir and --cache-dir are required" >&2
+    usage
+    exit 1
+fi
+[ -n "$HASH_DIR" ] || HASH_DIR="$CACHE_DIR/hashes"
+
+count_files() {
+    local dir="$1" pattern="$2"
+    if [ -d "$dir" ]; then
+        find "$dir" -maxdepth 1 -type f -name "$pattern" 2>/dev/null | wc -l | tr -d ' '
+    else
+        printf '0\n'
+    fi
+}
+
+cache_size_human=$(du -sh "$CACHE_DIR" 2>/dev/null | awk '{print $1}')
+[ -n "$cache_size_human" ] || cache_size_human="0"
+cache_size_kb=$(du -sk "$CACHE_DIR" 2>/dev/null | awk '{print $1}')
+[ -n "$cache_size_kb" ] || cache_size_kb=0
+
+manifest_count=$(count_files "$CACHE_DIR" '*.manifest')
+artifact_count=$(count_files "$CACHE_DIR" '*.tar.gz')
+hash_count=$(count_files "$HASH_DIR" '*.hash')
+
+declare -a hit_lines=()
+declare -a miss_lines=()
+declare -a excluded_lines=()
+hit_count=0
+miss_count=0
+excluded_count=0
+
+if [ -d "$BUILD_DIR" ]; then
+    for dir in "$BUILD_DIR"/*; do
+        [ -d "$dir" ] || continue
+        if [ ! -e "$dir/.sstate-hit" ] && \
+           [ ! -e "$dir/.sstate-excluded" ] && \
+           [ ! -e "$dir/.sstate-hash" ]; then
+            continue
+        fi
+        pkg=""
+        if [ -f "$dir/.sstate-pkgname" ]; then
+            pkg=$(sed -n '1p' "$dir/.sstate-pkgname")
+        fi
+        [ -n "$pkg" ] || pkg=$(basename "$dir")
+        hash=""
+        if [ -f "$dir/.sstate-hash" ]; then
+            hash=$(tr -d '[:space:]' < "$dir/.sstate-hash")
+        fi
+        if [ -f "$dir/.sstate-excluded" ]; then
+            excluded_lines+=("  $pkg")
+            excluded_count=$((excluded_count + 1))
+        elif [ -f "$dir/.sstate-hit" ]; then
+            hit_lines+=("  $pkg${hash:+ $hash}")
+            hit_count=$((hit_count + 1))
+        elif [ -f "$dir/.sstate-hash" ]; then
+            miss_lines+=("  $pkg${hash:+ $hash}")
+            miss_count=$((miss_count + 1))
+        fi
+    done
+fi
+
+total_count=$((hit_count + miss_count + excluded_count))
+
+printf 'sstate-cache statistics\n'
+printf 'cache-dir: %s\n' "$CACHE_DIR"
+printf 'cache-manifests: %s\n' "$manifest_count"
+printf 'cache-artifacts: %s\n' "$artifact_count"
+printf 'cache-size: %s\n' "$cache_size_human"
+printf 'cache-size-kb: %s\n' "$cache_size_kb"
+printf 'hash-files: %s\n' "$hash_count"
+printf 'build-dir: %s\n' "$BUILD_DIR"
+printf 'packages: %s\n' "$total_count"
+printf 'hits: %s\n' "$hit_count"
+printf 'misses: %s\n' "$miss_count"
+printf 'excluded: %s\n' "$excluded_count"
+
+if [ "$SUMMARY" -eq 0 ]; then
+    printf 'restored-packages:\n'
+    if [ "${#hit_lines[@]}" -gt 0 ]; then
+        printf '%s\n' "${hit_lines[@]}" | LC_ALL=C sort
+    fi
+    printf 'missed-packages:\n'
+    if [ "${#miss_lines[@]}" -gt 0 ]; then
+        printf '%s\n' "${miss_lines[@]}" | LC_ALL=C sort
+    fi
+    printf 'excluded-packages:\n'
+    if [ "${#excluded_lines[@]}" -gt 0 ]; then
+        printf '%s\n' "${excluded_lines[@]}" | LC_ALL=C sort
+    fi
+fi
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
