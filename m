Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE0E6606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 12:48:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ImyGWJFN;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=A9VrOyV7
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3D9E760702;
	Wed, 30 Dec 2026 12:48:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jVzkyZacZTQw; Wed, 30 Dec 2026 12:48:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C6B78606D5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798634924;
	b=iAVglBTvs6rjUnBLKmfKPBxLvOYwHnrRVahV7H7lNPYwwjtJJkbXomnqR464RxnRxzpA
	 TTLnS7euthIORq+dq7C5gtv6CjOfDPGARdYrMsVkwJFICaNijzElgoP2gFA9bvUDRI/+T
	 94ro+wk6isvgNm2erVN3oSKrC93Te5cgpXXag5NvEM5vjEhi6TKKad2X/EtEtloEboRBu
	 +ePDC9m41A44TrMlapE78YL20GUPVRaGr/PHcRZmKOYdI9p4jWc1g3VeoKzulo5T5eXzd
	 9kjIcZp1zWauuQY+Lizk+mER4Pgh/yw67N0IiUc3l5DVYI1GbwtN2LMbFBu82uAMHXA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798634924;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=nhfzCTBRVRoB7QH+73zdZSNrPT6M4RMzkgnNvLwDDEQ=;
	b=Pm/U2Na8pB6eArmKK1XGh17/wk7ZX5nkNhOXsz9HWm6G+qgoXS4eChA9xg3znCTzwDyf
	 UKgjOZm2X0IbnYIPyNGqeexnFgIEKJmuY/1tqUcwSJXkj/drHMNPiqI9Yp0J1QVMhvjO/
	 +iLogamogXHY0+mVS2jKKLl4G6YCVJHDZPcRKgdIQ6DB3zdwJsM1JSp5m/OodB1ulLj/H
	 RMTBWyz1m76xdJEE3u6enNqXpzKesOXloBi3BkdQVqD4LVaw7NRNm4qrOlO3pbnx+fQ4c
	 ssRBPEAh9hLKANRSr09f/0SbW8dJfjVrV8ROxHNkiIf5IC+lR4J/5yCWdQcUumfA9sw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=A9VrOyV7;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798634924;
	bh=nhfzCTBRVRoB7QH+73zdZSNrPT6M4RMzkgnNvLwDDEQ=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ImyGWJFNJisBt1Wxo3Y07ylXHbaO5Tu4jxjScUtVVn7nMV9vSJ87wZ1gBNiIVEzhf
	 Q9wLCXfF0U3pDOxChHj1niQWCzCQRaejP3aqMiRvyn8GNJgr310uYypG1d2YwuR3wQ
	 ifDueJZI/EBueIaqnxw6uz7Ye5KHj4C2HNrrz2lFtYa3p7n/qYN4E1KOCehET1tAad
	 hFVb83FhtysjMzSOPaRSqmifsjknixhhjusLTTdthNMqBJR9d5u1f9+UVB2+lDs5wZ
	 Wf72vPBSqex4as9wBodwrTLXMXVtYCBrfZ7phZteb0cDdxERCwofZDpxjk1iEBsX9A
	 ItcC9PpOrrqTg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C6B78606D5;
	Wed, 30 Dec 2026 12:48:44 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9087D91C
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:48:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8E5F0606CC
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:48:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QiQjiSODDp0C for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 12:48:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 60F59606A6
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::332"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::332; helo=mail-wm1-x332.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=A9VrOyV7
Received: from mail-wm1-x332.google.com (mail-wm1-x332.google.com
 [IPv6:2a00:1450:4864:20::332])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 60F59606A6
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:48:41 +0000 (UTC)
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-4ba013938d7so61318045e9.2
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 04:48:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798634920; x=1799239720;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3+kjDxWm4BtRqDwl78SnM+iTokCuRvGljL+cbKNldX8=;
 b=A9VrOyV78zJGnWp8eor3EHo21DVoK5XP5JiWbBMG5rxezRaGaj/WozbyDBoXYbEQmU
 ZCYX0E967ZWOKanh0XbhZmYiuSbDXm3Kgln8MOtIKhDoHKKoVoBk0b9tH2JWyXdQgyRk
 sDEDG3b3fuXGNF5NBva2Miu/RQmBHv7uMZSzE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798634920; x=1799239720;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=3+kjDxWm4BtRqDwl78SnM+iTokCuRvGljL+cbKNldX8=;
 b=NUwsRS0n9QrI2KP7lV0CFqTUGJPosg0qeecXl1kB2iMhB92fZIL/cShVQQ2mhfT3FO
 67TTF4QHdIZg+2Yqoe7A3FEG/Y4YATQANhVLE1aoDhsjXxRWkXzTr9e3BC4ZCoHGahJt
 SddVDZbnBsvRvou3mRZq0MhtyjYAb3xKZlDd8VqfizJGleJeeZYIBeHtJV11VMxAq/ey
 QnIpY9llD+i1GQSEyvYn0og6rX9PuQAXucNIDMEM7FhPDWkW991+ryIn1k/2AtDRuTTH
 qLYqzYQerSS0ElrzeJcJSty3r0qt3fpmYEIHNtTH1IdK9eN7h2APw+cClDsKOHspOirp
 xRcw==
X-Gm-Message-State: AB4q+uFGDKpRBI1Ju9vinz8jBIDjebB1bD+ukpnOsXtPEbee2+lXThr0
 QYEkBjfH0LCQO2Sbh4BxwzdadKWVq7geW+xRo6avT6UiJlfepoXpUlAVQls2960mLWBAiqFlQrn
 5G674pTI=
X-Gm-Gg: AZFdTZfiLjfxQBjkqhvqqfT+cGVhHL3T6R8hL6K31kK1UA//jY7vxOB7c3NvShcOINy
 YES/Uw7Cv9B6Bf8L8gRuuGMiMhu1hFBRN/rK6KB6iND+cswOys+2KgWSy83A87WXuUa0fbxtEdO
 bH4J1kZ5g21nM3en3wx984VHb6OqdyUP/GRIRKvL1WqpO3Khgn2sotMiTvW2mbVrR2q8whmWrCX
 w8v7t6NkaRCXf4xowirXw7FWCzHACf7s3EPoPNMsC1rd6Nb3KmnG1SYFdMR57O+5S3qdfbGVeZy
 0fVVWLIhTMwUZct8/TrP/7Eb0csaL81EwdVjNRS7fdYTgv8Sm/+nQcoFFWyaJObPu4x+p47oCRL
 XvmRCSU7BIEBuF7LRox/kD4Yb/S9CjFNqUFWKxMr4mEwqAAkqfJ8Q8h6xOjxl3OsXjmFUESqHvc
 SlcOSvfYz7JkThgypvhcyRQMEb5AZCyO1x92xeSgmrYWvUuN5jbYmTUaz6VmAJoz0PGMjKsFxKn
 vgscUq1mmByv0Qii+cSGTI7pVbRDSLR3Z3yB1ZyWQ0on7O10aNEGTKh9wmTLvBJ9J6tAd8GDbwf
 YxBarHXFot90vbOaJOfCdNZQTlQrJUusQCu9udRHwcLzUkYrNAWEsNHcOhEXmU6HjECnjTtITu0
 AdCf9Ljw6dBSRoKvoNbL6I0nngzhtP07nktu4DlZ/J3zNxKnDG+UrOjZDS2rcIhkXtGNQQkSxuL
 +z9tYqnAsJabfbgwX4FtQe
X-Received: by 2002:a05:600c:4705:b0:4bd:b317:22e4 with SMTP id
 5b1f17b1804b1-4bdcf85c81amr446420605e9.4.1798634919727; 
 Wed, 30 Dec 2026 04:48:39 -0800 (PST)
Received: from panicking.amarulasolutions.com
 (mob-31-26-90-208.net.vodafone.it. [31.26.90.208])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf2a0125d5sm480272085e9.0.2026.12.30.04.48.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 04:48:38 -0800 (PST)
From: Michael Trimarchi <michael@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: linux-amarula@amarulasolutions.com, thomas.petazzoni@bootlin.com,
 giulio.benetti@benettiengineering.com,
 Michael Trimarchi <michael@amarulasolutions.com>
Date: Wed, 30 Dec 2026 13:47:59 +0100
Message-ID: <20261230124832.885341-2-michael@amarulasolutions.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230124832.885341-1-michael@amarulasolutions.com>
References: <20261230124832.885341-1-michael@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v3 01/29] sstate-cache: add configuration option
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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
index 88e0f7c602..aba5b9513b 100644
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
