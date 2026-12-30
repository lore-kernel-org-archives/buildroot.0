Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22AFA606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 12:49:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=R+czUz0M;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=Fi3RXN3J
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 01785608A9;
	Wed, 30 Dec 2026 12:49:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zHCNFqSKkThW; Wed, 30 Dec 2026 12:49:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org B4FFC60833
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798634959;
	b=SJO60zy4u6IlZ5h5muyzKTL4GERJCL5SCbBNKsTMCPac31bCDr6GQp2KbTKyWHFzGr0S
	 deU2oidNtBKcMlGTz7QI0QTbc/tOpfctf8B1UV1hoU+fSkMulYQzW0xznBVOELhPvUFsE
	 ubqFhF5057hvIEzymlJSvqjxvmFYbAiNbPk6nMQUsqvwCp9G6apHpphBwzFJXQ4sNkCws
	 pbkwe5ok6qkznEsLWzoSl0EbTVXqp3kGifSd4uDG0c+72ogibhhzrpSbEOW7hZ8dieVJD
	 y4ny0DpRVTeVeDQJAT47pJiWbIhFmpkrcm2fnSU0pThMkjK1CapNT7kEOA9bBv08L+w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798634959;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=6kWgVZ9Sr+npoLcSYgsj+BIp/BykwuW+ohlaYBYr8cw=;
	b=jOtQhEXvOmdFX8+d/bAtHcsOpPElawDAHffdii9R7ex4pAQkXHFnrEp0yhU8BPPPHRb8
	 qkjAT73m+E5vF1uQ6RKq3ilSqO2pP4alRUYWIGtuD0Wm65S370yDO3ruCJgoccxCDNKtb
	 SHrNlbIcCQlIJEQGNpbhP6Gpos/T0fnU6jyY4FEMn47GN8zNoKcdXVQNsKU9y0cu+lqzW
	 u5riFZbSkfcZJh4n6vjAJxmmxGWryq32PoaJXaAxhzDVOkuasgQi4HbUaAqDHX2gMo+YG
	 2XZZ7B45asS0MqcwPZGfy76AJy+neQVee21U8ODRsowJJONuzwhrAXnFrE4c6Jq4HDQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798634959;
	bh=6kWgVZ9Sr+npoLcSYgsj+BIp/BykwuW+ohlaYBYr8cw=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=R+czUz0MwLTAhRFDTZ+yxNWInkEgcvJWVd4wNEXzeD+7go4dGARXE6KF1WxtwWsvL
	 Fasdb2J2BW8A2/alzRRXdykBtrRDpAHNVePxVapvqwdpmzIz9qIXAcUZvh7w55fjE0
	 D0nK7lpWKhppSfmG/gbIwZAXF5C1nw2a9UNg49ej98mCLMP40Rqz5RX+rXMhbT5Uyx
	 lMK/yMSkK8brBFYtUOR1qKW1Jce3IRvtcFZJvLVjwzIqrHoeZ7QVA2NQaeZg06HiJK
	 LD1ruDUFiyPWFne6SyRJo//0GtIu6ZWt6iz3E2AsNOp2g1SO1F9PiaIQsgrFTwKx+x
	 LkkZ+PGIw+FEw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B4FFC60833;
	Wed, 30 Dec 2026 12:49:19 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 18B5291C
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:49:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id F268440536
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:49:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PyZ5uHIHOTeG for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 12:49:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 87BDF4052F
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::432"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::432; helo=mail-wr1-x432.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=Fi3RXN3J
Received: from mail-wr1-x432.google.com (mail-wr1-x432.google.com
 [IPv6:2a00:1450:4864:20::432])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 87BDF4052F
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:49:13 +0000 (UTC)
Received: by mail-wr1-x432.google.com with SMTP id
 ffacd0b85a97d-4efce28383aso4333026f8f.1
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 04:49:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798634952; x=1799239752;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IfsmN2ypdp7oJ5f9n1LhQM/1cWj+DiJAeNE4X09kj/w=;
 b=Fi3RXN3JxFmyk4YJQeFoHdnNcRpSMvQ6I+8MpkiNs23pAWULfaAYKY1cQ5UzB3QLOg
 JdYC5H+78LlVNFflVqS/jGZslb2RGoqA0aOqLHG0Q9kTPYgGpGFKPxXp0vnjSloxh5Do
 ++HdmE2eUpk/j6mzj+WBayaSdNRDN3bmFgop0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798634952; x=1799239752;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=IfsmN2ypdp7oJ5f9n1LhQM/1cWj+DiJAeNE4X09kj/w=;
 b=j01FemLlNIheY7CbtiNZ/E8UsdOpTORDPAPhGj3s0EXy7p0WbDuq4G7FrYmDnsvjA+
 QPtza0fNVu/9quNBgVv2uvgVh/ILHRhAYF+fI5XyL0iYSpz/TbGlbex+fToJ8Op1KrJe
 +UP5s7Qlotfof1cUiHa4nO8Haji0BC/UQBmxcQ4lHg2/5mwSELCSbq8dtpHETLdbylF/
 jX5VgZXC+sU+n7EbWGSQo29tgBI2fe1Xo9nIz08KNU+xcJ74tkSGNoSneUz6wulDt53X
 G1LvCBWX6kJnGUX9s9m0pr0cZGvSrs00q3prkPI6SsjIaGUXXQvjWbCzHGi8frfQtzbz
 m3bg==
X-Gm-Message-State: AB4q+uErOcsoWgM39Z07MnZB1yHIijobgqvYVHTa3G2qJg9Wtq7TEagf
 absF8qskYU3iU9j/JFHiACrKnBKCcNkHvugzZbY6h3YtHlbkvMGI3uyIDhVqNg2AlMybMTDsg6f
 N2m27e+k=
X-Gm-Gg: AZFdTZfdIYCp6Od7TEugN2Z1PxmbD/H0UnUZt9HgxnFfpzPZ/kAdJPFLTG6ljNIw8Ay
 62cta1Hcc7MmNOgrol1OMKBxSAn87yDxMGmzYKv+qfHNuUshvA9FAk2vvxyCHAOUT8m/NRx7Z9p
 +8BB/yS7uO8166WoxoykSU+583wCWXvP/YyOLx31n7gbHn9wLAgJ6uEVnjmhppvX7i+X7A+ARCT
 uGvh4v206AYE+eT7QZRzhe3C8VigyQ6YneL6LjjwuIUv3ViahZszMPq+3k0V6M+Qk3TdTsCyFtw
 mMQLmqtdj30OkKtZOXrLtTQ9oywa6Is4XAjkd43zCUYrldwwVo+QiJ3Og1GFr0LD5ncloLqx3m4
 4acZeMI/chuQWktPbl1CFT10d+167a53h579rLTkyMKgbM9ADZktBL24shzYBt/N1lyZYOraVW9
 wdhqntlkDJSgIKb9LAG1X6LDAvG7VTSKPbxgNvjLnEgOukexLXU7go/K0LI8R4pMu9Kozh2i9aj
 yVSacPJi84mpd/tpGWMYka34F7oiW+yj5bUMIOcj4/Rvju2eg9Ey9vyCdCkmUGDYUEohKAiNxVG
 WsB17faTmgLklcuhvX82uL7sNGo42JdCIuIv01KBpupJwLRafafxavCKa1d0kA/e/BIMPU4kfE+
 V0CDp2JwO+51sVZnxyQtBYYnNELh13e8XHXztNpOeHOxdvIZZ8rKUX+Hnel7XJ/LYWZI7NyvXNy
 c=
X-Received: by 2002:a05:600d:82c5:b0:4bd:d328:8371 with SMTP id
 5b1f17b1804b1-4bdd328864fmr367260125e9.9.1798634952157; 
 Wed, 30 Dec 2026 04:49:12 -0800 (PST)
Received: from panicking.amarulasolutions.com
 (mob-31-26-90-208.net.vodafone.it. [31.26.90.208])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf2a0125d5sm480272085e9.0.2026.12.30.04.49.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 04:49:11 -0800 (PST)
From: Michael Trimarchi <michael@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: linux-amarula@amarulasolutions.com, thomas.petazzoni@bootlin.com,
 giulio.benetti@benettiengineering.com,
 Michael Trimarchi <michael@amarulasolutions.com>,
 "Yann E. Morin" <yann.morin.1998@free.fr>
Date: Wed, 30 Dec 2026 13:48:14 +0100
Message-ID: <20261230124832.885341-17-michael@amarulasolutions.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230124832.885341-1-michael@amarulasolutions.com>
References: <20261230124832.885341-1-michael@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v3 16/29] support/scripts: add external tree and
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
index 4086d40f6f..87f5d044f4 100755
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
@@ -638,20 +639,25 @@ verify_cache_manifests() {
 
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
@@ -991,6 +997,208 @@ test_smoke() {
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
@@ -1007,6 +1215,9 @@ main() {
         smoke)
             test_smoke
             ;;
+        external)
+            test_external
+            ;;
         all)
             test_compute_hash_real
             test_external_and_local_hash
@@ -1014,12 +1225,13 @@ main() {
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
