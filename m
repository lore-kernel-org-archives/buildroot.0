Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7AAA606A33D
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 17:35:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=qMSxWED8;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=GwHWADzl
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C256260AB0;
	Fri, 25 Dec 2026 17:35:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pn3HsT1Noj5U; Fri, 25 Dec 2026 17:35:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 0C8D760A8B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798220091;
	b=gPBXMIekM8lsc349u7rPmBCoEjUsZRE4GKQcfrKuFZYgM4oUHBGkbVKBHS9BrakK8lYd
	 urvt8LYfoCxbZIQ65h087ezZ0RKvSo1zOP3jXiy3k5OGOiC51l79VI/tDykaeszunE32w
	 sEm7kVk/4s1ySv/EMMD/JFSA+b2L8BOGvhujAerCzpI2q/K2eQM70C4cvaOsv3p19eTnB
	 fxjH5kBidEXaYiRs0jk07wR5lLMp+6qGBLode+2p/aGP0XtCyP9DL6HUoZjbBdmkD4Iuq
	 4/vSzhW4DNDfNMt3Y9Fb2bFBHF3O2kHJG+3aGQlOQCyxSWwuDvpO3/8Exk7j7KP06mw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798220091;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=P5KOR2u+7AvZ8jBPs360avFhMpgD9KyyigYKZnASXIk=;
	b=X0/YxMF2hDjbyHspcJtAD6a7bD6fHLfflPpmpJaLLv6tb/u2ZEGy6J6kOK+TutFwbLFx
	 Bn8w6qOehsFQjD6FmdFbE3mREWk6oT5O/vgvomfHH2qevtL5M6SF1nioMJVirdaP1+QE/
	 4XfGZTN+WDSLmQtp+kTLAyPRK84/RI4S7RyvLwXY8pmNhVv+dW/OpoSlxetjE1D7eXCG5
	 atTJxJKLUpjtOBkSu+WwgmyI55E9H2CRg8ieTZkDKzNK7sDsX9uqFU4wX5Mb9XKvednuJ
	 qtuy1juQb9R49sczX6S7/YKw8WvvwzJIQ/JpLbPMuFE/QAt9ipMvdQyQDo4HvdHjSdg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798220091;
	bh=P5KOR2u+7AvZ8jBPs360avFhMpgD9KyyigYKZnASXIk=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qMSxWED8poIck64kze/gyal1zIRBMTo45Rh6pmc6R0C9GvWzpVfid26u5GbQoaJGb
	 IDWO24LtL+SC9nquDwCwKfWXPELzsGAEfXJnk0r8X3FHoyfZXUL+Fvl6EIcdNtJUr8
	 621CXrIaQMRf0pATeMPp1HJNK6Ky0mmYfN88aK9KfHH71kRkQFv8Wb2wliLrIQIIv9
	 w3wEjqTeAq+bKM8BxE5j9X4irUTtXH8Ddr3cWsta9opKzNKMjRKVZy+KJxcnwwZ4Ws
	 1TyLiLabeJ00oghCYq2wH+c/wIGG1q+sNQqFQseeUVeIGmMO7vZmgxCZLw9lz96PGQ
	 UWqBwAlJQ73Vw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0C8D760A8B;
	Fri, 25 Dec 2026 17:34:51 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 7430F345
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 17:34:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 71D5A80E6D
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 17:34:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zzgv3-_d5P1d for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 17:34:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org F1F6680E7C
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::429"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::429; helo=mail-wr1-x429.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=GwHWADzl
Received: from mail-wr1-x429.google.com (mail-wr1-x429.google.com
 [IPv6:2a00:1450:4864:20::429])
 by smtp1.osuosl.org (Postfix) with ESMTPS id F1F6680E7C
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 17:34:44 +0000 (UTC)
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-4f1579078b9so536877f8f.1
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 09:34:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798220083; x=1798824883;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=e8LUa/1f+XwaxniBfu6a2vW3TVblbu3bZYgDGywGMZI=;
 b=GwHWADzl/X0QVteO0OJyhEFJcXasStfuIzVZpQvHYoeDK4vmtFcrTzgTM9y6fSBFC1
 Wc0cWVunLtaXUh5jujNKvG8w8OIvsXvIN+ZhIWRDdADDaOWsSJetUw+vLDgqzzHI8LT3
 OL+4xdCRN8e4VCU9S6YLkNZsQykW1rN3pUdEY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798220083; x=1798824883;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=e8LUa/1f+XwaxniBfu6a2vW3TVblbu3bZYgDGywGMZI=;
 b=PhY2ZxMeDUP+NTY9tEqhXyxXXsgjjOPNvhyLVmiclUMTggIDqwInGg3fUgvRfkjRxK
 71ky6DIUEi3O/2T6Y2E1tp4JgwcC9G3YJiyUC6EYo9BgtCK4TWaubohlOblGn/VTUnm8
 jiLTpz5fpRRJAu0Pdt4G0svNuMTmqc5fX4u5ckoLy/Hqow1jYv1QVPTJGPlcPGI/hJJ/
 que3cr9oKHLFU6LqsbvAnEDX8Mr2Xh6W8aZD9GdqXEGLnnUaBIdPPUM3QnzKbY8Omvj8
 Dw9sU73WWhxoiTUlKxRbKdPGf98cKOOsauCo6grRybjdsqHioDlwvRv+FRKvQJkgFRw8
 ReZA==
X-Gm-Message-State: AB4q+uHKhbdIpLWNTBCIsmY22kvzffrDD25zxJO6frhUjEhZxBIwna7S
 mVtBBLieGfDsr6zFduzDMARD1harut8WWhdw081JTCjQJn5H5OdbP7c5Lg8Ou/RsobesAeuBmvO
 N1uGQ8dc=
X-Gm-Gg: AZFdTZf5xxlBIlQkT0DxbQsUf982/mxgxlqK/atIK9q2DjcKCJrq+feuucRr8lYmSo/
 mssc5YDqXaAhXPIoZcBOpr2qMJ0t/FfP1TTVkIbzixlUv2HDEqn5zaWKAVMKSyoraK//u8E196N
 1DvvDnS6XhPuk8bVv/IIVYkx6BLqEkIiXLPnvBSWUDl0DhYJfkH6vBjd1dAjukhCU+/ED5os+7O
 ailwi1hjetLY7uZpxNmLMknHzl1/kwE8TuDCeTG19hck5ZvIGAIj8MJP3IIa1M0mPyb0WGBWqXG
 56Sx49kX/RhMY8Sca8eHYVKqP8meMEh9N/yw+Quc9LL9hDL85mHAaLTGM+l7ZZf60PB4DxByQ8c
 7dy+LAg7KEMIS/CEZjwqIufa5Y+DRL6cX8Cue0FLtoEvPhwYNC7JMMa+/H1gEGLEvAgRN89UM0x
 xbsMK3OmxBV7p1RmG40Z5sNXoQZuAsFoJGjGP4aIX3LbY7RvqNGGzt8cpom8SMrtLiXRNN0ptUC
 v5XMDq/uG77uQ643oG5gWNwrHq+Fy6DA5YD2/o+NEX7Fl/6Drc6b6aGCw2lPZZHoG4cylz97Vo4
 5l9IBaWXQbvDTZw3tG/Tc6k80d1DpsRbDR2JrDX9S51csC3n3qj0Hv/EjKkPXpf2b4iz407EE0d
 qOonmh7pS6pgDJ1xBcDxk1E34g3va/Df/wI9YhCWT2F0RcSB830yg20ErSv3/hdBTy4LboP6c
X-Received: by 2002:a05:600c:8b84:b0:4bc:245f:67ab with SMTP id
 5b1f17b1804b1-4bdcf8c0617mr176939715e9.35.1798220082784; 
 Fri, 25 Dec 2026 09:34:42 -0800 (PST)
Received: from panicking.amarulasolutions.com
 (mob-31-26-99-80.net.vodafone.it. [31.26.99.80])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdcc57fe06sm332784635e9.1.2026.12.25.09.34.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 09:34:42 -0800 (PST)
From: Michael Trimarchi <michael@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: linux-amarula@amarulasolutions.com, thomas.petazzoni@bootlin.com,
 Michael Trimarchi <michael@amarulasolutions.com>,
 "Yann E. Morin" <yann.morin.1998@free.fr>
Date: Fri, 25 Dec 2026 18:34:01 +0100
Message-ID: <20261225173408.3993363-17-michael@amarulasolutions.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225173408.3993363-1-michael@amarulasolutions.com>
References: <20261225173408.3993363-1-michael@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 16/22] support/scripts: add external tree and
 override smoke tests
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

Add an external test mode (also run as part of all) using a generated
external tree with local-site packages:

- verify external packages build, cache and restore with path-independent
  signatures and no absolute external-tree paths in hash logs
- move the external tree and build in a second output directory, checking
  cache hits, relocation and identical signatures
- change an _EXTRA_SOURCES file outside the package directory and verify
  that the package and its dependent rebuild while unrelated packages hit
- enable OVERRIDE_SRCDIR through local.mk and verify that the overridden
  package and its recursive dependent bypass the cache on cold and warm
  builds while unrelated packages still hit

The override exclusion behavior follows the conservative design from
Yann E. Morin's yem/br-cache branch.

Assisted-By: LLM
Suggested-by: Yann E. Morin <yann.morin.1998@free.fr>
Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
---
 support/scripts/sstate-cache-test.sh | 240 +++++++++++++++++++++++++--
 1 file changed, 226 insertions(+), 14 deletions(-)

diff --git a/support/scripts/sstate-cache-test.sh b/support/scripts/sstate-cache-test.sh
index 4aba2207b1..6e662296da 100755
--- a/support/scripts/sstate-cache-test.sh
+++ b/support/scripts/sstate-cache-test.sh
@@ -2,17 +2,18 @@
 # Test harness for the sstate-cache implementation.
 #
 # Usage:
-#   sstate-cache-test.sh unit    Run fast unit tests (hash + manifest + capture)
-#   sstate-cache-test.sh smoke   Build the minimal test config cold/warm/cross-O
-#   sstate-cache-test.sh all     Run unit tests and smoke tests
+#   sstate-cache-test.sh unit      Run fast unit tests (hash + manifest + capture)
+#   sstate-cache-test.sh smoke     Build the minimal test config cold/warm/cross-O
+#   sstate-cache-test.sh external  Test external trees, local site and overrides
+#   sstate-cache-test.sh all       Run unit, smoke and external tests
 #
 # Environment:
 #   JOBS                 parallelism for build tests (default: 8)
 #   SSTATE_TEST_KEEP=1   keep temporary directories and print their path
 #
-# The smoke test uses configs/sstate-cache-test_defconfig, which relies on a
-# pre-installed ARM GNU aarch64 external toolchain. It builds in temporary
-# output directories and uses a temporary cache, so it never touches the
+# The build tests use configs/sstate-cache-test_defconfig, which relies on a
+# pre-installed ARM GNU aarch64 external toolchain. They build in temporary
+# output directories and use temporary caches, so they never touch the
 # normal output directory or user cache.
 
 set -euo pipefail
@@ -651,20 +652,25 @@ verify_cache_manifests() {
 
 build_config() {
     local out="$1" log="$2" cache="${3:-$CACHE}" defconfig="${4:-$DEFCONFIG}"
-    make -s -C "$TOPDIR" O="$out" BR2_DEFCONFIG="$defconfig" defconfig \
-        > "$out.defconfig.log" 2>&1
+    local external="${5:-}"
+    local -a ext_args=()
+    [ -z "$external" ] || ext_args+=("BR2_EXTERNAL=$external")
+    make -s -C "$TOPDIR" O="$out" BR2_DEFCONFIG="$defconfig" \
+        "${ext_args[@]}" defconfig > "$out.defconfig.log" 2>&1
     if ! BR2_SSTATE_CACHE_DIR="$cache" make -C "$TOPDIR" O="$out" -j"$JOBS" \
-        > "$log" 2>&1; then
+        "${ext_args[@]}" > "$log" 2>&1; then
         tail -60 "$log" >&2
         fail "build failed for $out"
     fi
 }
 
 clean_and_build() {
-    local out="$1" log="$2" cache="${3:-$CACHE}"
-    make -s -C "$TOPDIR" O="$out" clean > "$log.clean" 2>&1
+    local out="$1" log="$2" cache="${3:-$CACHE}" external="${4:-}"
+    local -a ext_args=()
+    [ -z "$external" ] || ext_args+=("BR2_EXTERNAL=$external")
+    make -s -C "$TOPDIR" O="$out" "${ext_args[@]}" clean > "$log.clean" 2>&1
     if ! BR2_SSTATE_CACHE_DIR="$cache" make -C "$TOPDIR" O="$out" -j"$JOBS" \
-        > "$log" 2>&1; then
+        "${ext_args[@]}" > "$log" 2>&1; then
         tail -60 "$log" >&2
         fail "clean_and_build failed for $out"
     fi
@@ -1004,6 +1010,208 @@ test_smoke() {
     fi
 }
 
+# ---------------------------------------------------------------------------
+# External tree / local-site / override smoke tests
+# ---------------------------------------------------------------------------
+
+test_external() {
+    echo "== external tree, local-site and override tests"
+    if [ ! -x /opt/gcc-arm-9.2-2019.12-x86_64-aarch64-none-linux-gnu/bin/aarch64-none-linux-gnu-gcc ]; then
+        echo "SKIP: preinstalled ARM GNU aarch64 toolchain not available"
+        return 0
+    fi
+
+    local tmp="$WORK/external"
+    local tree="$tmp/tree"
+    local moved="$tmp/tree-moved"
+    local def="$tmp/defconfig-ext"
+    mkdir -p "$tmp" "$tree/package/ext-local/src/sub" \
+        "$tree/package/ext-app/src" "$tree/board"
+
+    cat > "$tree/external.desc" <<'EOF'
+name: SSTATE_TEST
+desc: sstate-cache external tree test
+EOF
+    cat > "$tree/Config.in" <<'EOF'
+menu "SSTATE test packages"
+source "$BR2_EXTERNAL_SSTATE_TEST_PATH/package/ext-local/Config.in"
+source "$BR2_EXTERNAL_SSTATE_TEST_PATH/package/ext-app/Config.in"
+endmenu
+EOF
+    cat > "$tree/external.mk" <<'EOF'
+include $(sort $(wildcard $(BR2_EXTERNAL_SSTATE_TEST_PATH)/package/*/*.mk))
+EOF
+    cat > "$tree/package/ext-local/Config.in" <<'EOF'
+config BR2_PACKAGE_EXT_LOCAL
+	bool "ext-local"
+	help
+	  External local-site package for sstate-cache testing.
+
+config BR2_PACKAGE_EXT_LOCAL_OPTION
+	bool "ext-local option"
+	default y
+	help
+	  Package-specific external configuration option.
+EOF
+    cat > "$tree/package/ext-local/ext-local.mk" <<'EOF'
+EXT_LOCAL_VERSION = 1.0
+EXT_LOCAL_SITE = $(BR2_EXTERNAL_SSTATE_TEST_PATH)/package/ext-local/src
+EXT_LOCAL_SITE_METHOD = local
+EXT_LOCAL_LICENSE = MIT
+EXT_LOCAL_INSTALL_TARGET = YES
+EXT_LOCAL_EXTRA_SOURCES = $(BR2_EXTERNAL_SSTATE_TEST_PATH)/board/extra.txt
+
+define EXT_LOCAL_CONFIGURE_CMDS
+	:
+endef
+
+define EXT_LOCAL_BUILD_CMDS
+	cat $(@D)/payload.txt $(@D)/sub/data.txt > $(@D)/built.txt
+endef
+
+define EXT_LOCAL_INSTALL_TARGET_CMDS
+	$(INSTALL) -D -m 0644 $(@D)/built.txt $(TARGET_DIR)/usr/share/ext-local/built.txt
+	$(INSTALL) -D -m 0644 $(EXT_LOCAL_PKGDIR)/aux.txt $(TARGET_DIR)/usr/share/ext-local/aux.txt
+	$(INSTALL) -D -m 0644 $(BR2_EXTERNAL_SSTATE_TEST_PATH)/board/extra.txt $(TARGET_DIR)/usr/share/ext-local/extra.txt
+endef
+
+$(eval $(generic-package))
+EOF
+    cat > "$tree/package/ext-app/Config.in" <<'EOF'
+config BR2_PACKAGE_EXT_APP
+	bool "ext-app"
+	depends on BR2_PACKAGE_EXT_LOCAL
+	help
+	  External package depending on ext-local.
+EOF
+    cat > "$tree/package/ext-app/ext-app.mk" <<'EOF'
+EXT_APP_VERSION = 1.0
+EXT_APP_SITE = $(BR2_EXTERNAL_SSTATE_TEST_PATH)/package/ext-app/src
+EXT_APP_SITE_METHOD = local
+EXT_APP_DEPENDENCIES = ext-local
+EXT_APP_INSTALL_TARGET = YES
+
+define EXT_APP_CONFIGURE_CMDS
+	:
+endef
+
+define EXT_APP_BUILD_CMDS
+	cp $(@D)/app.txt $(@D)/app-built.txt
+endef
+
+define EXT_APP_INSTALL_TARGET_CMDS
+	$(INSTALL) -D -m 0644 $(@D)/app-built.txt $(TARGET_DIR)/usr/share/ext-app/app.txt
+endef
+
+$(eval $(generic-package))
+EOF
+    printf 'payload v1\n' > "$tree/package/ext-local/src/payload.txt"
+    printf 'sub data v1\n' > "$tree/package/ext-local/src/sub/data.txt"
+    printf 'aux file\n' > "$tree/package/ext-local/aux.txt"
+    printf 'board extra v1\n' > "$tree/board/extra.txt"
+    printf 'app v1\n' > "$tree/package/ext-app/src/app.txt"
+    {
+        cat "$DEFCONFIG"
+        printf '\nBR2_PACKAGE_EXT_LOCAL=y\nBR2_PACKAGE_EXT_APP=y\n'
+    } > "$def"
+
+    echo "-- external tree cold build"
+    local extout="$tmp/out-ext-a"
+    local extout2="$tmp/out-ext-b"
+    local extcache="$tmp/cache-ext"
+    build_config "$extout" "$tmp/ext-cold.log" "$extcache" "$def" "$tree"
+    if grep -RFq "$tmp" "$extcache/hashes"/*.log; then
+        fail "absolute external tree path leaked into hash logs"
+    fi
+    verify_cache_manifests "$extcache" >/dev/null
+    assert_eq "$(cat "$extout/target/usr/share/ext-local/built.txt")" \
+        "$(printf 'payload v1\nsub data v1')" \
+        "external local-site package build output is wrong"
+    assert_eq "$(cat "$extout/target/usr/share/ext-app/app.txt")" "app v1" \
+        "external dependent package build output is wrong"
+    pass "external tree packages built and cached with path-independent signatures"
+
+    echo "-- external tree moved to a second output directory"
+    snapshot_hashes "$extout" "$tmp/ext-hashes-before.txt"
+    mv "$extout" "$extout-retired"
+    mv "$tree" "$moved"
+    build_config "$extout2" "$tmp/ext-cross.log" "$extcache" "$def" "$moved"
+    snapshot_hashes "$extout2" "$tmp/ext-hashes-after.txt"
+    diff -u "$tmp/ext-hashes-before.txt" "$tmp/ext-hashes-after.txt" \
+        || fail "external tree hashes changed after moving tree/output"
+    assert_hits_were_restore_only "$tmp/ext-cross.log"
+    if grep -aq "WARNING: sstate relocation failed" "$tmp/ext-cross.log"; then
+        fail "external cross-output build reported a relocation failure"
+    fi
+    assert_relocated "$extout" "$extout2"
+    pass "moved external tree and cross-output build restored from cache"
+
+    echo "-- external extra source change cascades to dependents"
+    printf 'board extra v2\n' > "$moved/board/extra.txt"
+    clean_and_build "$extout2" "$tmp/ext-extra.log" "$extcache" "$moved"
+    snapshot_hashes "$extout2" "$tmp/ext-hashes-extra.txt"
+    local changed
+    changed=$(join "$tmp/ext-hashes-after.txt" "$tmp/ext-hashes-extra.txt" | \
+        awk '$2 != $3 { print $1 }' | LC_ALL=C sort | tr '\n' ' ' | \
+        sed 's/ $//')
+    assert_eq "$changed" "ext-app ext-local" \
+        "external extra-source change invalidated the wrong package set"
+    grep -aq ">>> ext-local .* Building" "$tmp/ext-extra.log" \
+        || fail "ext-local was not rebuilt after extra-source change"
+    grep -aq ">>> busybox .* sstate cache hit" "$tmp/ext-extra.log" \
+        || fail "unrelated busybox did not hit cache after external change"
+    assert_eq "$(cat "$extout2/target/usr/share/ext-local/extra.txt")" \
+        "board extra v2" "external extra source was not rebuilt"
+    verify_cache_manifests "$extcache" >/dev/null
+    pass "external extra-source change invalidated package and dependent only"
+
+    echo "-- OVERRIDE_SRCDIR package and dependents bypass cache"
+    local ovout="$tmp/out-ov"
+    local ovcache="$tmp/cache-ov"
+    local ovsrc="$tmp/override-src"
+    mkdir -p "$ovout" "$ovsrc/sub"
+    printf 'override payload\n' > "$ovsrc/payload.txt"
+    printf 'override sub\n' > "$ovsrc/sub/data.txt"
+    make -s -C "$TOPDIR" O="$ovout" BR2_DEFCONFIG="$def" \
+        BR2_EXTERNAL="$moved" defconfig > "$tmp/ov-def.log" 2>&1
+    printf 'EXT_LOCAL_OVERRIDE_SRCDIR = %s\n' "$ovsrc" > "$ovout/local.mk"
+    if ! BR2_SSTATE_CACHE_DIR="$ovcache" make -C "$TOPDIR" O="$ovout" \
+        BR2_EXTERNAL="$moved" -j"$JOBS" > "$tmp/ov-cold.log" 2>&1; then
+        tail -60 "$tmp/ov-cold.log" >&2
+        fail "override cold build failed"
+    fi
+    if compgen -G "$ovcache/ext-local-*.manifest" >/dev/null || \
+       compgen -G "$ovcache/ext-app-*.manifest" >/dev/null; then
+        fail "overridden package or dependent published a cache manifest"
+    fi
+    compgen -G "$ovout/build/ext-local*/.sstate-excluded" >/dev/null \
+        || fail "overridden package lacks exclusion marker"
+    compgen -G "$ovout/build/ext-app*/.sstate-excluded" >/dev/null \
+        || fail "dependent of overridden package lacks exclusion marker"
+    assert_eq "$(cat "$ovout/target/usr/share/ext-local/built.txt")" \
+        "$(printf 'override payload\noverride sub')" \
+        "overridden package did not use override source"
+    verify_cache_manifests "$ovcache" >/dev/null
+
+    clean_and_build "$ovout" "$tmp/ov-warm.log" "$ovcache" "$moved"
+    grep -aq ">>> busybox .* sstate cache hit" "$tmp/ov-warm.log" \
+        || fail "unrelated package did not hit cache with override active"
+    grep -aq ">>> ext-local .* Building" "$tmp/ov-warm.log" \
+        || fail "overridden package was not rebuilt"
+    grep -aq ">>> ext-app .* Building" "$tmp/ov-warm.log" \
+        || fail "dependent of overridden package was not rebuilt"
+    if grep -aq ">>> ext-local .* sstate cache hit" "$tmp/ov-warm.log" || \
+       grep -aq ">>> ext-app .* sstate cache hit" "$tmp/ov-warm.log"; then
+        fail "overridden package or dependent unexpectedly hit cache"
+    fi
+    if compgen -G "$ovcache/ext-local-*.manifest" >/dev/null || \
+       compgen -G "$ovcache/ext-app-*.manifest" >/dev/null; then
+        fail "overridden package or dependent published a cache manifest"
+    fi
+    verify_cache_manifests "$ovcache" >/dev/null
+    pass "override package and recursive dependents bypass cache; unrelated packages hit"
+}
+
 # ---------------------------------------------------------------------------
 
 main() {
@@ -1020,6 +1228,9 @@ main() {
         smoke)
             test_smoke
             ;;
+        external)
+            test_external
+            ;;
         all)
             test_compute_hash_real
             test_external_and_local_hash
@@ -1027,12 +1238,13 @@ main() {
             test_relocate
             test_capture
             test_smoke
+            test_external
             ;;
         -h|--help)
-            sed -n '2,20p' "$0"
+            sed -n '2,22p' "$0"
             ;;
         *)
-            echo "Usage: $0 {unit|smoke|all}" >&2
+            echo "Usage: $0 {unit|smoke|external|all}" >&2
             exit 1
             ;;
     esac
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
