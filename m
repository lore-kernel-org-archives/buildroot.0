Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF0E2606A31A
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 14:08:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=gaynFdyV;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=CYqyFxKt
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 267FF40528;
	Sun, 27 Dec 2026 14:08:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id W5O8UmnBveGg; Sun, 27 Dec 2026 14:08:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 573F540523
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798380485;
	b=rs5E0Um9FHvzpeT7Y+tn5YHQGiVYVAyRLVvPcOeFeGSnANVlhlclT2ReMk6jfUx8nakm
	 uiAwTHw/GBqsH+8QaeGrervdampQ26ec3kQ9uUUvYMruB3s3Olbc66kJMP0ScwXozRhLi
	 ShJzPeILIOraYzoA6f8AJLtf3QOJz10vDJcAmyfCZvfAjzQ7lydspioke59a68+gfQGFA
	 x25IUcPfFpneaEnyTvA4sZF9JyXxmZA/WYze3AJYJ1dBczhQLHd+8KL7Z2UF0pbUfHoca
	 dd162dtYulI05V7pmfZo4fdqYsQadQ1H9MrMufjjPcLToeOFdTEIoQXjOCTHK8GyyKg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798380485;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=ViuMXSoDkK2t0OBEo1MZnm30XApspULVK5siejN+b3I=;
	b=iON/+gdGGfj0aWomQpXjEZUx65C6EIIk9Jccej1IneZJWwG7X6kfClAzf0f9iNT6q+z6
	 MmgrTFx1Mdg+AHSw/yZmEgM9j3COCt1HmjcPp+KvBO7vYkrneJ6uniD/F6DXedBw4UlW5
	 C7FzP9NCwaSWFNhGTsXanrweeUijy+Ozlcjax1e2MSTB9kpF0VWGnq3QdgHoEb8pGgYzT
	 TYV0IR4mTKUFbwTz7+fbt6pv/LLqUcRsj401npB2/RYQbXsQdc/HTmSWAmdI0Yqhk6WlL
	 mpVNzpbFD649Lpe/TCCCFYTDLxRU4PFK3Y4ccOSCdFNloOIVg4rrusgl7jOuHAfOJmA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798380485;
	bh=ViuMXSoDkK2t0OBEo1MZnm30XApspULVK5siejN+b3I=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gaynFdyVyNvz52pkzAUuS+bXFb4003QKc9Ag2NFw+st1Ez28cWfLlSvCbjR0hTc9I
	 nCK8pVzWrkoHvn91jzNsGxkgK+xWrOUqLviixS9WSSFcVoZaePtkraZGpkktDagAP3
	 HukADNdC3qhoubT1rpYnlWASZQhcoNPCZbKzl1N0wptDfSRe/bwvwrTFahN/cytLPD
	 uw///YY1jYQNoaPR1BCwxmDrkORhMc0tQt6FhbPhJHzEUGxyPQZzG9jTm7qRVWIR1X
	 jbHYLrO+4/NzKK3asoz9srGmbNQ4huIZZoIGmqsNaDr17/KL3zlNdJRa0mcc4Gkbln
	 qjgFJoWK7c2pQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 573F540523;
	Sun, 27 Dec 2026 14:08:05 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id D198AA66
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:08:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id BD55B605D3
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:08:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1FFVa06POiwj for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 14:08:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 91A7B605D2
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::334"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::334; helo=mail-wm1-x334.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=CYqyFxKt
Received: from mail-wm1-x334.google.com (mail-wm1-x334.google.com
 [IPv6:2a00:1450:4864:20::334])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 91A7B605D2
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:08:00 +0000 (UTC)
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4bd8494ac86so41725015e9.1
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 06:08:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798380478; x=1798985278;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kk9Fw8HQ/BTAUqqDKmRDi1NRY5vYVMkil7S55FJfOgY=;
 b=CYqyFxKtSBzA3Xu8VGtPIe1TL6k+Q+bjyfHTx1grHGt/iMff2HGCSYFsRlAhPNr0Ee
 F0YFscF0Fy4wc/hIwUI7UzFbf+gCdnfmocTK6DxKpfnWvec97WUH5pLimbbrP4oI1ZG+
 kKggLRUJvIEAW2nvKFkpdsVNlv/Lt5+VNJ/I0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798380478; x=1798985278;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=kk9Fw8HQ/BTAUqqDKmRDi1NRY5vYVMkil7S55FJfOgY=;
 b=kKD2zunRBJ8U8JmbHDFPbiT1NS5mNkrCJsKRhzscLWnA0XXIuyTXLrkeIBU6NTyf9r
 BwjxEgv8llzlLND/hybqP5lt41KX1vYZ9RVabIqGRCBEO5ZbSfVGw1mMBfuVRUGULH0V
 D32W1CWHE92FJ/99ANRUQcbBh/JEulUpx4TD0GHhZ3Ljc2en3WjRvT60gvTKGFHTNC6C
 IRwjDmgJnQtFBbSSzb6+Xk40az460VEYq3EHJTzHz5LH3d4enb6yRhYIS3KqG5g8OM6D
 2GmXpYJeIfvl8CBPFp4EPWH8yZMPMTQydioNZ0mNPTDevbfHdz7vbeAGKlYLCcnM4Gzz
 0miw==
X-Gm-Message-State: AB4q+uFtQdr676d8VkSzvMrQhyzNHXzzheTOkrikohT23TvNIEJEWXv+
 EgTrp3Y+CjmKyMBG3a2Ua1ZT/ToyWLrIjaCKMF1vGQrhf0K3cvpTnzKIye+hjhHuNNh64AWSIuZ
 IBvtmt2I=
X-Gm-Gg: AZFdTZd5YS096TQAdZ3LMgH1dz7SvBDrd2UlAH5yIZiAJBTdsw/uOFe0fhZyrhB5phL
 RPypD/yMe6o2AXPjVxIOakL7HNFQVFwLEoVt90ke6PiZnYJKwh1VBvJeGZpH+1lUyDHhUq2jN5h
 l8BKPIcAoC03erfnSoOQPOObEhn9HQ9fwsOifPns5fsiw6MSoUjTIvGuvgH/JEqM9OU87hjkmsV
 9iU0uUN59/B/qlKNAqqyv3aKYE1o7tRucj4PX46zG9O8LkC4RvxQpppbuanajItOAOraZaoxQqD
 b2kJXqYlIclwK6WpeGE10bTxYq69/HF+dK9nyBvHeHX8Nkm1DUtUayEGo7NeDRiehVKQPVxyiE5
 6LVoj4rnInzac3XQWJPNlXamBXu+Eph9XaIATaRmdzRH9x1oWNaqXoPYsvDJpMjO83r8UBrGHfV
 +6cLA4cT3FjRtTXb/FGL/SZ2L11c2qivwnMgE3oj03y4uZCNtwY1bXO7lpZZIcQoq0Ky0ZfThcl
 MCCpjgK5l+EtC0gesoaaBEsMKrEU6KgPgYG/g1uE1WNW5rUCajrZebpd5CWNYIjePU1IRyrcXp7
 d32Z47vzBY8zAjgsf+1TIHCKvVz4j1ejKjAVx+TWPup+ugPWIlzs1LFNtqKgnArPqcSE30yIDpU
 buv1lwQ0jv54sMhyXRhKc4LBiU7zjrkiuNv/VM5U8X4ZeT2UFxoETRL9aHFbesGrWuDgxbu/oqS
 M=
X-Received: by 2002:a05:600c:348c:b0:4bc:1be9:99bc with SMTP id
 5b1f17b1804b1-4bdcf8aaeb5mr293724195e9.12.1798380478321; 
 Sun, 27 Dec 2026 06:07:58 -0800 (PST)
Received: from panicking.amarulasolutions.com
 (mob-31-26-77-233.net.vodafone.it. [31.26.77.233])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb104a20esm539197095e9.11.2026.12.27.06.07.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 06:07:57 -0800 (PST)
From: Michael Trimarchi <michael@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: linux-amarula@amarulasolutions.com, thomas.petazzoni@bootlin.com,
 giulio.benetti@benettiengineering.com,
 Michael Trimarchi <michael@amarulasolutions.com>
Date: Sun, 27 Dec 2026 15:07:27 +0100
Message-ID: <20261227140751.651369-2-michael@amarulasolutions.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261227140751.651369-1-michael@amarulasolutions.com>
References: <20261227140751.651369-1-michael@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 01/24] sstate-cache: add configuration option
 and cache directories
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

Introduce BR2_SSTATE_CACHE and BR2_SSTATE_CACHE_DIR to enable the shared
state cache and configure its location. The default cache directory is
$HOME/.buildroot-sstate-cache and can be overridden through the
BR2_SSTATE_CACHE_DIR environment variable before the configuration is
parsed.

Define and export SSTATE_DIR, SSTATE_HASH_DIR and the per-build
SSTATE_STATE_DIR. Add a sstate-clean target that removes artifacts,
manifests, locks and signature logs for the packages of the current
configuration.

Disable sstate-cache when per-package directories are enabled.

Assisted-By: LLM
Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
---
 Config.in | 40 ++++++++++++++++++++++++++++++++++++++++
 Makefile  | 34 ++++++++++++++++++++++++++++++++++
 2 files changed, 74 insertions(+)

diff --git a/Config.in b/Config.in
index 208aa476da..08b0973dc0 100644
--- a/Config.in
+++ b/Config.in
@@ -444,6 +444,46 @@ config BR2_CCACHE_USE_BASEDIR
 
 endif
 
+config BR2_SSTATE_CACHE
+	bool "Enable shared state cache (sstate)"
+	depends on !BR2_PER_PACKAGE_DIRECTORIES
+	help
+	  This option enables a Yocto-style shared state cache (sstate).
+	  When enabled, Buildroot will compute a state signature for each
+	  package and cache its install output as compressed tarballs.
+	  On subsequent builds with matching signatures, the configure,
+	  build and install steps are skipped, and the cached install files
+	  are restored directly.
+
+	  Note that this feature relies on Buildroot's existing per-package
+	  file-list tracking (pkg_size_before/pkg_size_after) to determine
+	  which files belong to each package. Per-package directories are
+	  not supported with sstate-cache.
+
+	  Changing a package recipe, patches, relevant configuration,
+	  source or dependency state invalidates the cache for the affected
+	  packages and triggers a rebuild.
+
+if BR2_SSTATE_CACHE
+
+config BR2_SSTATE_CACHE_DIR
+	string "Shared state cache location"
+	default "$(HOME)/.buildroot-sstate-cache"
+	help
+	  Where Buildroot should store the shared state cache artifacts
+	  (compressed tarballs of per-package install output).
+
+	  If the Linux shell environment has defined the BR2_SSTATE_CACHE_DIR
+	  environment variable, then this overrides this configuration item.
+
+	  Debug logs of package state signatures are stored in a
+	  'hashes' subdirectory within this location.
+
+	  To share the cache across build machines, set this to a network
+	  filesystem path (e.g. /nfs/shared/sstate-cache).
+
+endif
+
 config BR2_ENABLE_DEBUG
 	bool "build packages with debugging symbols"
 	help
diff --git a/Makefile b/Makefile
index 1bb9b4b3e2..63cf7731e5 100644
--- a/Makefile
+++ b/Makefile
@@ -207,6 +207,12 @@ ifneq ($(BR2_CCACHE_DIR),)
 BR_CACHE_DIR := $(BR2_CCACHE_DIR)
 endif
 
+# Same for the sstate cache directory: remember an environment/command-line
+# override before .config is included.
+ifneq ($(BR2_SSTATE_CACHE_DIR),)
+SSTATE_DIR_OVERRIDE := $(BR2_SSTATE_CACHE_DIR)
+endif
+
 # Need that early, before we scan packages
 # Avoids doing the $(or...) everytime
 BR_GRAPH_OUT := $(or $(BR2_GRAPH_OUT),pdf)
@@ -215,6 +221,9 @@ BUILD_DIR := $(BASE_DIR)/build
 BINARIES_DIR := $(BASE_DIR)/images
 BASE_TARGET_DIR := $(BASE_DIR)/target
 PER_PACKAGE_DIR := $(BASE_DIR)/per-package
+# default, before .config is included
+SSTATE_DIR := $(HOME)/.buildroot-sstate-cache
+SSTATE_HASH_DIR := $(SSTATE_DIR)/hashes
 # initial definition so that 'make clean' works for most users, even without
 # .config. HOST_DIR will be overwritten later when .config is included.
 HOST_DIR := $(BASE_DIR)/host
@@ -500,7 +509,17 @@ export TARGET_DIR
 export STAGING_DIR
 export HOST_DIR
 export BINARIES_DIR
+# Use configured shared state cache path. The per-build state hash directory
+# holds the dependency signatures of the current build and is deliberately
+# separate from the shared cache hashes directory.
+SSTATE_DIR = $(or $(SSTATE_DIR_OVERRIDE),$(call qstrip,$(BR2_SSTATE_CACHE_DIR)),$(HOME)/.buildroot-sstate-cache)
+SSTATE_HASH_DIR = $(SSTATE_DIR)/hashes
+SSTATE_STATE_DIR = $(BUILD_DIR)/.sstate-hashes
+
 export BASE_DIR
+export SSTATE_DIR
+export SSTATE_HASH_DIR
+export SSTATE_STATE_DIR
 
 ################################################################################
 #
@@ -1152,6 +1171,21 @@ clean:
 		$(BUILD_DIR) $(BASE_DIR)/staging \
 		$(LEGAL_INFO_DIR) $(GRAPHS_DIR) $(PER_PACKAGE_DIR) $(O)/pkg-stats.*
 
+.PHONY: sstate-clean
+sstate-clean:
+	@$(call MESSAGE,"Cleaning sstate cache for current configuration")
+	$(Q)for f in $$(find $(BUILD_DIR) -maxdepth 2 -name .sstate-hash 2>/dev/null); do \
+		dir=$${f%/.sstate-hash}; \
+		name=$$(cat "$$dir/.sstate-pkgname" 2>/dev/null || true); \
+		hash=$$(tr -d '\012' < "$$f" 2>/dev/null || true); \
+		[ -n "$$name" ] && [ -n "$$hash" ] || continue; \
+		rm -f "$(SSTATE_DIR)/$${name}-$${hash}-"*.tar.gz \
+			"$(SSTATE_DIR)/$${name}-$${hash}.manifest" \
+			"$(SSTATE_DIR)/.lock-$${name}-$${hash}" \
+			"$(SSTATE_HASH_DIR)/$${name}-$${hash}.hash" \
+			"$(SSTATE_HASH_DIR)/$${name}-$${hash}.log"; \
+	done
+
 .PHONY: distclean
 distclean: clean
 ifeq ($(O),$(CURDIR)/output)
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
