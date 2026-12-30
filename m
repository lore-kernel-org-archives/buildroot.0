Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2973606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 12:49:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=FMMZDdgW;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=A+nhVSLX
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7CE5360871;
	Wed, 30 Dec 2026 12:49:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Q61ALTIF2jS1; Wed, 30 Dec 2026 12:49:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 0CEEE60757
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798634952;
	b=DmBY2S20o5K4izE0u77+xcLGTA8yG77p3VNrm8adbVKkAsK3aiQZTwxUQzOcE+EYkPZw
	 kngyO9I6jK7hlv+ECTL35Zc9qZ4ehycHeKP1phwghE5eKo7XZtc3XzLKSHl0JcPBAAvwD
	 Dqru0DKHL7y1svTDo1QypSSxTbmP+BvR1yr99b9aRkqadTPmde9lKt+MVUHpbIcKSw1Pr
	 RgJkOuzkKKklKANP6A3vXXGhkz04ytxZ7TMaSP9B6lV20TqYYgGyuejKzI7TVd1TYr5no
	 /3e3bzBn8TaWGv+vkAbb8jOjQ8Y116AbJF2cu8KA0rT8BSWyVA/sn9gB2jln4UiSX0Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798634952;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=/DVMUN/z+sfNuDDU6Dn+jEq+np9APUep3DyAIwAVLOQ=;
	b=IKRLGqRslgfigfyX8GdquCcgBMDK9xOQIVrNF/mleK3cVDfATJFANweptLdQFEVNRY15
	 HjnkHUPNBUcwRDjuQV/ciF3qyAFlRCMD1pwAiM1Qjl+/SkHPXErZamg0DhJNwYDUrCT+p
	 nrij/1Leew5fDXhj7evtYQwk4bBOBTaSRjbN4WPI/zWc1ghA96u6OPB9659OxPKMjTBvf
	 NWDXN/2B6OJUtLdopSKe9ZTedLI9UhQ0tzoqx2EnSY6UwSiqgIf8s3xqsWV4Jju28T6Qu
	 lGx2VgVgSEAZaq+Ebe+JGUMJgbZxoijSZCkaS5yfxURSjHJp9EcU8DnAEKkTJKbVjiw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=A+nhVSLX;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798634952;
	bh=/DVMUN/z+sfNuDDU6Dn+jEq+np9APUep3DyAIwAVLOQ=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FMMZDdgWcSvfLaoSaVQ/Uxy92W3sOAwTMKibdcAyQ7rz3tgwdPcuFO0sA4TVeWQpG
	 1WpghLdBwaVtwu6gwZxyuzHws2li6URtPwZcM3nYFgc7MoGmQel+0jGcpFmx7bSFmH
	 WWK+rKgYdw/RT8/7UBsnehjqAnaBAbYq0uvQ2JHsC+0D26xJ14l81ku2eed+0hLb5j
	 K6yjvfWpZ7UXto+A0sQNuJdQ7wnbPwx+aY2cAoUlmq5Ivn+QALLMST6bjvvrhUrbL9
	 E/5WiVO3HMPEWIWa5YV7fYgD0OhA9fKM8sognHUHlNFKoy0W18w5CbxnasxOtRIxkp
	 IpbZ9+0y2gADg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0CEEE60757;
	Wed, 30 Dec 2026 12:49:12 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 4AE3A1A6
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:49:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3A72A60724
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:49:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GVTPTFidzAI8 for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 12:49:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 7900E606E8
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::333"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::333; helo=mail-wm1-x333.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=A+nhVSLX
Received: from mail-wm1-x333.google.com (mail-wm1-x333.google.com
 [IPv6:2a00:1450:4864:20::333])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7900E606E8
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:49:00 +0000 (UTC)
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4bdc46187d0so48395415e9.3
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 04:49:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798634939; x=1799239739;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jLh9ENToND1PzzXE8SHz7w3NaV/gwchgezzjGg7NPP8=;
 b=A+nhVSLXjUZXxF/mq4XHwaPPyFu615/9Vo0NSSii1NNAzqyuqAnHBfZTvt9tqA2kbN
 nuvMFMlbaTvLRxHv1GNYs3bRi5HSB8w1EU0E30TzZ/TMKlshJ3uCqbERoRGRQLX3GL5j
 hJuyBbGkKpFHifbULWIx1elNr+QbFCd7qwt9c=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798634939; x=1799239739;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=jLh9ENToND1PzzXE8SHz7w3NaV/gwchgezzjGg7NPP8=;
 b=QddygMd/hvheXY/Fv+iQHhQdEiNFWVgDNXqlqIodOea/c2LqCkpb/Ual5KWE5/P7H1
 +hOGSYd6OvvHtJe+VSJ6yh5RzddWyLpQ2S1npIoAe+VHn1uwccUzSmYI6g5jOqGPHqCe
 YrDfsjs2WHlPqYJCOOTHzxe75nk93c+PAifHUjLHLqFGsoz/x8uEaYL5WMU6gcvpRBUy
 T649e9MBPt0f2OE64O8dA4vBPz7CPFOzzwX8GFO/9pU7YfjVkB25C3NM3+4SoEmkQXOk
 XHq+Eds/QRXtaDwga3kHtx0YLuv4nzTBDaEfA6KdJQtHQCvg/rJpCp8KgCckuREMVV2D
 r6MA==
X-Gm-Message-State: AB4q+uGb8rV7iNOIPfklMAJuNYOO7IVvjUv7wRVxx2qFsr93RKvJ/7qc
 9AFBbfgLmDSwxqeR0Zt4R1p1bZ1pQLf0uoiN2wSkkkFTuDHYJJXMGOLlWHoEaq18zdMU+p5nJco
 JVCOmJrc=
X-Gm-Gg: AZFdTZePbNb9MIfdUiRkJWfL1cez4GOqx1vwyoaLYvRHtz4ZYwtFoiOkZKwsaTjA9p9
 D2LlQtFw7u6HJt5/W0zNEk6ZZGmDVLseLH82QL0xMA9oExWj/YGx+ai3MyMHyeenR/+cTMCng5I
 UEr/7w3+H329LHz5v/z6XNi91qyIQf+nvK7P9Qcju0kYLfE8IRxVdQAuY2sTx7dgSiOWhgJqISJ
 x7kCeYJHvenXI7nJWGvW78ahnUa+lvgNNYUPERsNrrLURnmbJdb7aZMjZSpLclzIJrAiY7Hpzb8
 JXtOvZkq+MTdCgfAXPPS4kZ+nxO6oqh5FRfqAKFmH5vckLMEVSkqB9ZHRzDhU+jzvkkKyJ+0fA1
 CouCMl8jJfKvdJlgxfZ0cqL5t8+HpPrCMloyC4Yzt7WgDC7Rk4bPWcZHR4OKJ+vbQ7bnB8nbOI/
 A9GJCaSMqriXHbAZb0XAiBEjygiNNlukerMhHp+3Ie5qXdb1vmdVOBwkaeuz3rJJtsL8fdeBXAj
 wwVZlb5HghqM0tXX+DM2WAyjGNrl0bto4R7t4zrH+GPfH2Gnlj76iSdhDDn9aCWfdwHXyeJ9v3X
 KLwKKN1wAkA4XXLv386EV774JYSa0s+QNM4q/2xuczRy83FNNlzryAxrBScEIF4yqq6/N2Aot1u
 aA86IfumrIiAdj8FLFmV6jsZ8/AhzaW0YqT40ahRTNCKW4LG+eltxcm1dnqmMqFnL47Ey1cm40Q
 o=
X-Received: by 2002:a05:600c:4e91:b0:4bd:a2ff:c0c6 with SMTP id
 5b1f17b1804b1-4bdcf8bfc73mr390960545e9.32.1798634939163; 
 Wed, 30 Dec 2026 04:48:59 -0800 (PST)
Received: from panicking.amarulasolutions.com
 (mob-31-26-90-208.net.vodafone.it. [31.26.90.208])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf2a0125d5sm480272085e9.0.2026.12.30.04.48.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 04:48:58 -0800 (PST)
From: Michael Trimarchi <michael@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: linux-amarula@amarulasolutions.com, thomas.petazzoni@bootlin.com,
 giulio.benetti@benettiengineering.com,
 Michael Trimarchi <michael@amarulasolutions.com>
Date: Wed, 30 Dec 2026 13:48:08 +0100
Message-ID: <20261230124832.885341-11-michael@amarulasolutions.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230124832.885341-1-michael@amarulasolutions.com>
References: <20261230124832.885341-1-michael@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v3 10/29] support/scripts: add version bump
 cascade regression test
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

Extend the smoke test matrix with a scenario that builds libarchive
(which depends on the virtual zlib provider libzlib), bumps libzlib from
1.4 to 1.3.2, rebuilds from the cache, and verifies that:

- libzlib, the virtual zlib package and libarchive signatures change and
  rebuild
- unrelated busybox and host-makedevs restore from cache
- only the expected package set is invalidated
- new cache manifests remain valid

Allow backup_file/restore_file to track multiple files and accept an
explicit cache directory in clean_and_build.

Assisted-By: LLM
Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
---
 support/scripts/sstate-cache-test.sh | 108 +++++++++++++++++++++++----
 1 file changed, 95 insertions(+), 13 deletions(-)

diff --git a/support/scripts/sstate-cache-test.sh b/support/scripts/sstate-cache-test.sh
index be3e90c033..bf82f4ce01 100755
--- a/support/scripts/sstate-cache-test.sh
+++ b/support/scripts/sstate-cache-test.sh
@@ -25,11 +25,16 @@ DEFCONFIG="$TOPDIR/configs/sstate-cache-test_defconfig"
 JOBS="${JOBS:-8}"
 
 WORK=""
-RECIPE_ORIG=""
-RECIPE_BACKUP=""
+RECIPE_ORIG=()
+RECIPE_BACKUP=()
 cleanup() {
-    if [ -n "$RECIPE_ORIG" ] && [ -f "$RECIPE_BACKUP" ]; then
-        cp -a "$RECIPE_BACKUP" "$RECIPE_ORIG"
+    local i
+    if [ "${#RECIPE_ORIG[@]}" -gt 0 ]; then
+        for i in "${!RECIPE_ORIG[@]}"; do
+            if [ -f "${RECIPE_BACKUP[$i]}" ]; then
+                cp -a "${RECIPE_BACKUP[$i]}" "${RECIPE_ORIG[$i]}"
+            fi
+        done
     fi
     if [ -n "$WORK" ] && [ -d "$WORK" ]; then
         if [ "${SSTATE_TEST_KEEP:-0}" = "1" ]; then
@@ -43,16 +48,21 @@ trap cleanup EXIT
 
 backup_file() {
     local path="$1"
-    RECIPE_ORIG="$path"
-    RECIPE_BACKUP="$WORK/backup.$(basename "$path")"
-    cp -a "$path" "$RECIPE_BACKUP"
+    local backup
+    backup="$WORK/backup.$(basename "$path").${#RECIPE_ORIG[@]}"
+    cp -a "$path" "$backup"
+    RECIPE_ORIG+=("$path")
+    RECIPE_BACKUP+=("$backup")
 }
 
 restore_file() {
-    if [ -n "$RECIPE_ORIG" ]; then
-        cp -a "$RECIPE_BACKUP" "$RECIPE_ORIG"
-        RECIPE_ORIG=""
-        RECIPE_BACKUP=""
+    local i
+    if [ "${#RECIPE_ORIG[@]}" -gt 0 ]; then
+        for i in "${!RECIPE_ORIG[@]}"; do
+            cp -a "${RECIPE_BACKUP[$i]}" "${RECIPE_ORIG[$i]}"
+        done
+        RECIPE_ORIG=()
+        RECIPE_BACKUP=()
     fi
 }
 
@@ -495,9 +505,9 @@ build_config() {
 }
 
 clean_and_build() {
-    local out="$1" log="$2"
+    local out="$1" log="$2" cache="${3:-$CACHE}"
     make -s -C "$TOPDIR" O="$out" clean > "$log.clean" 2>&1
-    if ! BR2_SSTATE_CACHE_DIR="$CACHE" make -C "$TOPDIR" O="$out" -j"$JOBS" \
+    if ! BR2_SSTATE_CACHE_DIR="$cache" make -C "$TOPDIR" O="$out" -j"$JOBS" \
         > "$log" 2>&1; then
         tail -60 "$log" >&2
         fail "clean_and_build failed for $out"
@@ -764,6 +774,78 @@ test_smoke() {
         fi
     done < "$tmp/hashes-clean.txt"
     pass "sstate-clean removed artifacts for the current configuration"
+
+    echo "-- package version bump cascades to dependents only"
+    local alt_ver="1.3.2"
+    local alt_tar="$TOPDIR/dl/libzlib/zlib-$alt_ver.tar.xz"
+    if [ ! -f "$alt_tar" ]; then
+        echo "SKIP: alternate source tarball not available: $alt_tar"
+    else
+        local bumpdef="$tmp/defconfig-bump"
+        local bumpout="$tmp/cfg-bump"
+        local bumpcache="$tmp/cache-bump"
+        { cat "$DEFCONFIG"; printf '\nBR2_PACKAGE_LIBARCHIVE=y\n'; } > "$bumpdef"
+        build_config "$bumpout" "$tmp/bump-cold.log" "$bumpcache" "$bumpdef"
+        snapshot_hashes "$bumpout" "$tmp/bump-hashes-before.txt"
+
+        local alt_sha
+        alt_sha=$(sha256sum "$alt_tar" | awk '{print $1}')
+        backup_file "$TOPDIR/package/libzlib/libzlib.mk"
+        backup_file "$TOPDIR/package/libzlib/libzlib.hash"
+        sed -i "s/^LIBZLIB_VERSION = .*/LIBZLIB_VERSION = $alt_ver/" \
+            "$TOPDIR/package/libzlib/libzlib.mk"
+        sed -i "s|^sha256  .*  zlib-[^ ]*\\.tar\\.xz|sha256  $alt_sha  zlib-$alt_ver.tar.xz|" \
+            "$TOPDIR/package/libzlib/libzlib.hash"
+        clean_and_build "$bumpout" "$tmp/bump-rebuild.log" "$bumpcache"
+        restore_file
+        snapshot_hashes "$bumpout" "$tmp/bump-hashes-after.txt"
+
+        local lz_old lz_new zl_old zl_new la_old la_new bb_old bb_new hm_old hm_new
+        lz_old=$(hash_of "$tmp/bump-hashes-before.txt" libzlib)
+        lz_new=$(hash_of "$tmp/bump-hashes-after.txt" libzlib)
+        zl_old=$(hash_of "$tmp/bump-hashes-before.txt" zlib)
+        zl_new=$(hash_of "$tmp/bump-hashes-after.txt" zlib)
+        la_old=$(hash_of "$tmp/bump-hashes-before.txt" libarchive)
+        la_new=$(hash_of "$tmp/bump-hashes-after.txt" libarchive)
+        bb_old=$(hash_of "$tmp/bump-hashes-before.txt" busybox)
+        bb_new=$(hash_of "$tmp/bump-hashes-after.txt" busybox)
+        hm_old=$(hash_of "$tmp/bump-hashes-before.txt" host-makedevs)
+        hm_new=$(hash_of "$tmp/bump-hashes-after.txt" host-makedevs)
+        assert_ne "$lz_old" "$lz_new" \
+            "libzlib hash must change after version bump"
+        assert_ne "$zl_old" "$zl_new" \
+            "virtual zlib hash must change after provider version bump"
+        assert_ne "$la_old" "$la_new" \
+            "libarchive hash must change after zlib version bump"
+        assert_eq "$bb_old" "$bb_new" \
+            "unrelated busybox hash must not change after version bump"
+        assert_eq "$hm_old" "$hm_new" \
+            "unrelated host-makedevs hash must not change after version bump"
+
+        local changed
+        changed=$(join "$tmp/bump-hashes-before.txt" "$tmp/bump-hashes-after.txt" | \
+            awk '$2 != $3 { print $1 }' | LC_ALL=C sort | tr '\n' ' ' | \
+            sed 's/ $//')
+        assert_eq "$changed" "libarchive libzlib zlib" \
+            "version bump invalidated the wrong package set"
+
+        grep -aq ">>> libzlib .* Building" "$tmp/bump-rebuild.log" \
+            || fail "libzlib was not rebuilt after version bump"
+        grep -aq ">>> libarchive .* Building" "$tmp/bump-rebuild.log" \
+            || fail "libarchive was not rebuilt after zlib version bump"
+        if grep -aq ">>> libzlib .* sstate cache hit" "$tmp/bump-rebuild.log"; then
+            fail "libzlib unexpectedly hit cache after version bump"
+        fi
+        if grep -aq ">>> libarchive .* sstate cache hit" "$tmp/bump-rebuild.log"; then
+            fail "libarchive unexpectedly hit cache after zlib version bump"
+        fi
+        grep -aq ">>> busybox .* sstate cache hit" "$tmp/bump-rebuild.log" \
+            || fail "unrelated busybox did not hit cache after version bump"
+        grep -aq ">>> host-makedevs .* sstate cache hit" "$tmp/bump-rebuild.log" \
+            || fail "unrelated host-makedevs did not hit cache after version bump"
+        verify_cache_manifests "$bumpcache" >/dev/null
+        pass "version bump rebuilt libzlib, virtual zlib and libarchive; unrelated packages stayed cached"
+    fi
 }
 
 # ---------------------------------------------------------------------------
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
