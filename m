Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04AE0606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 17:34:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=L7AMT+9Y;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=bXTWMoel
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C9B576066B;
	Fri, 25 Dec 2026 17:34:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oxlosBL5n25x; Fri, 25 Dec 2026 17:34:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org BBEE56063E
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798220061;
	b=kX7FoE7W8sxEbufKSAWIxP0bFITeexV5GOG3leCwUhTrKcTrhJy4CBsnoJtbkZHzOpZC
	 62tgpA2JWX+LyQiOgCRyhkJYytNY604HLuulM6d3x6PI6vdFWU7PKq4dUske69ab0XW57
	 MPZ0wybVEq1pm8ixqhTU3hqj5xEuliF/Amys18XuSuD9djoXBUiM82DzEAY49z923oxfo
	 JD601Gda4AbhMlYN+JqNsEoryTN+NdzolBB2uMkMNV2C96L4zhudOD2ivGH73y3MtOXRf
	 HOcc0Ar+upYhJzLDJ/vdzoxpM7b4eIqLzeJ6vlRZCyXTqHY398fhey/o2KN8h3ds4tA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798220061;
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
	b=FEz6/bj5BDIqpCgz7YLCrKBOMtWGZGjlp1spkQc5LQp2Ef9TMBAyzrgCRCUV0bspsyI7
	 4mWDsTZKz1u8jZnwReFhebbg0YAt2Oh0vT3qMBFlED58T/VnoIotHi/vjSPN68ckGsE31
	 4wgzfAWXMA9Epsl9e+geEG3ulQ12NzA2ZGGICpaM7K3vS9jeCmLyCYh92/49yfVVcsg8e
	 Cm6gwwDlPz98JEPlqVOhjDi7bejFFO2UU0EjJiD17Lw667wChIIU2cpS/rxXD9UX8/pwj
	 qm7jMQKmApn/HMRRuYDbIloZhTAfxK/85qEYjZBRlDzqXw0SgdYuaUug2D34Lpkoa+w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798220061;
	bh=ViuMXSoDkK2t0OBEo1MZnm30XApspULVK5siejN+b3I=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=L7AMT+9YoALErL7QS32czWCDYejHVmfNANofyrl9SUlXosC0tJidJcTwSl5C2O4gy
	 CV4deI1o51rnPzbAA6M8oHo6LHL+fSbwhuBGtecLEiiDxXj8r9tHoh6JxNnvqVJD39
	 28oqhu8VxZF/Ms2f9SFzAaK+U7ZDwRZgJO+pGfMOexlaMy/6RH7M3xyi85y6NaDWT0
	 S491rTLGhmvjs2+duu5p+fHICv0fLNrHGWnXrPmwWGxwjYMw6iEOudq4Eev4F8tSq0
	 OsrsMDvB000RAoiYalVLQH38UQ0T+OIv7XBMrJ6oUFzyj4f5/aBuuTuZYBK/eqWrJd
	 JYxXihD/jguBQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BBEE56063E;
	Fri, 25 Dec 2026 17:34:21 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 1DD3D345
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 17:34:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 039B180DA8
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 17:34:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1vANonyxqfeq for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 17:34:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org DBC5C80DA6
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::335"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::335; helo=mail-wm1-x335.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=bXTWMoel
Received: from mail-wm1-x335.google.com (mail-wm1-x335.google.com
 [IPv6:2a00:1450:4864:20::335])
 by smtp1.osuosl.org (Postfix) with ESMTPS id DBC5C80DA6
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 17:34:17 +0000 (UTC)
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4bd8d604435so33073915e9.3
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 09:34:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798220055; x=1798824855;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kk9Fw8HQ/BTAUqqDKmRDi1NRY5vYVMkil7S55FJfOgY=;
 b=bXTWMoelE+eeM9IhjzLWSfuN4gWa7YAbJ987ZHhFVxFgzVre/M06WWECWso9h8WGII
 9TNRb/11Vc2YFH1WPwwVZkjzcNGAYpo7UFMD6V7q4u5gx0s52MuNGvRFeZobeg/mKAJQ
 L+bmlBLaC/8+EH6RaJXoKEIHSrfiR8QZ54hlg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798220055; x=1798824855;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=kk9Fw8HQ/BTAUqqDKmRDi1NRY5vYVMkil7S55FJfOgY=;
 b=P8W6t32D3HFxNt+kiQG5ujZpq1ahRG1Bqn6JTJ5Cg75xbeFrPFWlGljCEm3Q2XF4q9
 SODAJa72iyI3U79P0WcApjXZf90pSplU2o245vs1Rj2fqWrF4d/Kx5J5GaKjdmdZ4+3N
 vmJaTGJKgxCGqzfeR8emb2+cQEJoQfNXXJZDFHIR11KSDVPMCsQFIntJbEgt7HIcPU5B
 gWt9Lj8uPQaS014UBuX2tUrk6MkS9/qxv2IW1/ofdUYqAt7KTD8x1qXxom7Ejkaj7DDq
 d35hnQZ/T9VcZZ47GmmzeoaSS4gGOLnCahqULazWPkXu7XgqloRdf3CTrTPoW2tHz3Fb
 YCqg==
X-Gm-Message-State: AB4q+uGcGxbHNLVNjoFw04XLeGFKq82VQMqf3Etaob0W38X4dFyPw+8+
 CMMkKjp/V4pvus+C7pgfiTkUlz/jaXWRz9+RvjRlt1dI7LGFI6TX2xWo06Gi0+txxRN4M03W5EB
 Au+fzAIs=
X-Gm-Gg: AZFdTZfD/HfNp4FqRauuZzl4hYk/VBSwixaAhsGX/94KN2vwEpe8dPpxkAjXrJmJSqV
 PYKzBqB9CACiYdFpByM+39Pe5DG4Cc2J9utz+cp/RfwMCt8v5hQ4H+S4nPCjXX5+46zjO/WPl1c
 R8KFmlSHy+CfyOs/xNvJhjLoHKkfrWWaiNGbwb7h6ToKH9C0syYlb/0zMEtZwZBENl5LLlIg+C/
 qlELyEWfkcxNfUtVWiQ6GQ1PNl84ZB7IE8drsfmbADggKMKilZM6p5bSPp527zJC03pOx8FtZ/u
 e01PRPZYICIYYcaLKFsHpjgXOJSFhartznsQFEftAM6kCa6H2H0IYmrXr9RkczOlnui42ya8aQc
 RK9q23fygfAjUim11pfkhjHMhT6hjNzvDkwj9xbatvv5xhMPDOIJvvFZJjZs43a1k7mjPUsLojw
 ZnUYnaGtzmKX9qGuAsfxQdOenkGYTH4gMHyPizdGLQLL5xBr4tUeucLAhrwU4v67qjGVbZREbRR
 LDtluRmIcHTsotsSxo63kbpnIa8FqbUpgZCnnqvHuxR5Ha0zxRE3JLNd2pKAFE2yBl+ZG31My7m
 Dj6P9cjIVy8LtZg+48GO2tLk0oiQ/UuVqc48ZnRW5ddTH0rVK+W23glZjXVLUQjiFg+sOInSVwm
 i173vHyz1Fr22i2zSGJuksW3q7SYq5kEQ0Ub48WX4A9gm8N3YoGNqgZRgFTIcbwAvDWO0y1g+H9
 kqd/zgwEPA+UJUezpXfg==
X-Received: by 2002:a05:600d:82c5:b0:4bd:d328:8371 with SMTP id
 5b1f17b1804b1-4bdd328864fmr181804935e9.9.1798220055474; 
 Fri, 25 Dec 2026 09:34:15 -0800 (PST)
Received: from panicking.amarulasolutions.com
 (mob-31-26-99-80.net.vodafone.it. [31.26.99.80])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdcc57fe06sm332784635e9.1.2026.12.25.09.34.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 09:34:14 -0800 (PST)
From: Michael Trimarchi <michael@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: linux-amarula@amarulasolutions.com, thomas.petazzoni@bootlin.com,
 Michael Trimarchi <michael@amarulasolutions.com>
Date: Fri, 25 Dec 2026 18:33:46 +0100
Message-ID: <20261225173408.3993363-2-michael@amarulasolutions.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225173408.3993363-1-michael@amarulasolutions.com>
References: <20261225173408.3993363-1-michael@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 01/22] sstate-cache: add configuration option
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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
