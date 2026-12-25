Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9B9A606A31F
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 17:34:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=p1KzQy9p;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=W0uvbHfl
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 842A380DE1;
	Fri, 25 Dec 2026 17:34:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4oRuquNUrQxt; Fri, 25 Dec 2026 17:34:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 808A380DE7
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798220077;
	b=X9d92hLXpbm7QgVndany2YlIaXmVwYnpbgSPdBz1vd6bVO+kax2Vt/Zh15dHiFJ7ABCV
	 HxucxbKhtsL3lpXyzxg7/4kOuKzu+svs3/CmZq78N9ikUjbM+iGPsUOswzqc8db1U92bg
	 JBNFChfurSq+iSQq+sEh2GHYpO9hrAcltfl/xRvTDyKNq49nORsJ0W8slbMDxFK5g2X2O
	 OAnEs9JTf81iU+BuBgpoSA/0dgkh9CjnDCEnA2aK8Jk8or/NJF57pwPSK7XQimRil9myW
	 669cXHTg5spjqThCMoIBr6R97GsvogjsoKHHbAyxujWdzXpu/c+H8y6Hm8MhWp6a5zg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798220077;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=IF1zOqwbWsbQO9BrEmE6Qed5mEsjjMTiyBZ+naLLyKI=;
	b=dtmEoD992Yzlsu7a3AsWXDij72eRwZz0YNhcjl/GUS4hbC31N7LmYGBRPf7J8ll4ojTS
	 FCjkZsV9tj3sNl1tgP20TU8SPTdmLyObJsS7WyXEpzN5qSmRMZwJe1loK4/YxPNweciAC
	 v1zyfoXBVoLDsAQQJ8YPt0i7YUBVN1QqX/ty3OwL0AewgRZa06NFAZvQhTY8DZy2uPg/R
	 +8nZom9uGx9CMef67vE5DaO1dmK7zHIOp8TrOFYwU3mn6od5oGtnXjWjBOaE/A0/xQhSj
	 Ho8ND5w88g0F9vA2ahAVJE6pBzUJKV+rPCfnQLSFcl70W5LvXMyYxMgOdUs0tCAs5Fw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798220077;
	bh=IF1zOqwbWsbQO9BrEmE6Qed5mEsjjMTiyBZ+naLLyKI=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=p1KzQy9p9lqJPycrpph7Y2A/P3FU0Oa0bWM+5bqmsEjAwTbOJlTJgUDAhQchiT8gp
	 wIUK5J8YzesgWB02r9bNQyQ+sS27gdQnx3sDpZvSwqIMFjpNBLXvEtut9CQqnxvvOl
	 ogXfc/TrwNj4fj3tSwFcDyeiUPwpZPU/tbkzBMQwcZundOt3Fa+dgk8Z8/JhbwQUXM
	 wf/Fn5WkyWuC4ZS7jP6FSUDHiSSQkiP9jb6ieDrRJV6Xvr5lUXndHz1uqeWtQhLRfn
	 Di99UYafN4QNlRwu89yZCjFyqne6NrTDmdxc2AxVYz++6IeqNoyk2gstyOfkgDz58x
	 aaszf4M3i5MOw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 808A380DE7;
	Fri, 25 Dec 2026 17:34:37 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 4E19F345
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 17:34:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 33BD6406BE
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 17:34:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YmpEq93SPmYJ for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 17:34:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 1791740698
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::330"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::330; helo=mail-wm1-x330.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=W0uvbHfl
Received: from mail-wm1-x330.google.com (mail-wm1-x330.google.com
 [IPv6:2a00:1450:4864:20::330])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1791740698
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 17:34:33 +0000 (UTC)
Received: by mail-wm1-x330.google.com with SMTP id
 5b1f17b1804b1-4bdd1aca78bso22748955e9.3
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 09:34:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798220072; x=1798824872;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IEBYeVJ28sUzSGEzF+KCyL6O8Mh/U4mOAzykDIY0AI4=;
 b=W0uvbHfl61V4ar8+II911QNSK89Ke5c1ppGA0P0t1PZ0f9BWJqCrmvlsMj1roGKsJV
 JUPlm0GC28RvA/oQ4jTiIlr03GVgbOqdIxjbOqDMBXCRzJ40EJeILlqx42+LqjRmfcsV
 bBndu03Scbnqh6+SLFTcyjlaY/iR8zAPYyJ38=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798220072; x=1798824872;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=IEBYeVJ28sUzSGEzF+KCyL6O8Mh/U4mOAzykDIY0AI4=;
 b=cx2kMTZoz4zlvBK4H96PlHBUcW2F69A9Lw1U/qbRaVnB8JWdnWCIsiPtreGk34gs5T
 OqnbLYNbFr7s5/bZqGxV0cysMOa1NoGk2V4E0GQKarfBycUZvJnRibvAUepHucaQbxLC
 fHcneGI9ohILVa5UeqYQl7xnrKIG5+3wOD93d3xZie5wIVHIE9fLYZG250AHDVCBipyM
 Ju1ajEZd07/sWETxZEtX3c+JDoQRuE4vB4Yeml7qlMJmglwC6Pi95O0RXnEkVsxpjCNO
 fXNYeMg0gZwvmLGNd4XGJc+/JTvntUPSQbetoGMDR6UhMXZq2g1dW5qahIUrUYfagEtp
 cb3A==
X-Gm-Message-State: AB4q+uHeGdE0enS7GEXlcgsqixAhK62gWk/CtlvPHRAzK8ODIYXV6X9y
 3P3S3KELQmKffBTQ24ZBnwwOoEnpCWTJY2skLnd0kPubbDesLqO6AaEneFyZTQvaHDUwfRmYQCw
 BJ3m60A4=
X-Gm-Gg: AZFdTZeKI+QWatWgLYkAv9NYSZNuOLVSOFqU5vbLgAFS4qpyAWifa18k0cjW6kodfCf
 7nmjsLeid9C/Huwm6/HDh0Mu8Y6S3XSwYlUjBhH8ETu2j3cDR/iDR4yYVFDVPB2RMa/KiSnsCg1
 Rpvwnn5gWVAmun2WIUu9vLN/AyXA15pncvWyKR3w6mwktuRHhUaPCadL0k8PLqcZ0XHcFkcSUgU
 RQKMTvhNB+zCLY17JTmk1tj/VMrmR+h+mThv+jz2r5SofTx1f+wWw+VpY9bOnpV8X6JcoPgO/YZ
 p2luzQaAtSi0GqFzuRDb4k9HNXqfZEC3zdlWXpudnllkvC7iEmjitycV1PtYnfpAcvEC2uo86Rx
 Ho/tGvqZP9TZBhnb1Yn+OhFeA9hwGrSSkY5anlX5co8+FFptq/FxpfG6WZIO7h8k090lVsbK3bS
 Imo97pKzv9pVIHdTZlS7rYZAAp8RNbAsNwdN0oHXGmfy1e8Qx036I20/0K7FDMEZ5+tIQ6NzAZZ
 82bnhwDCehAE2HpNICp5BQTGOVYVxB8zJs1yAFCH+cHDTxNKwsgK1fI54doNaiORijGxlXAklAn
 v2aItdIZnLNVYw1hX38l/r3Cbu53reS3ALZv9r85O2yh1Tzb9mmxig0a7ExHp4zoJP74rOCotoX
 r6i8mJawPgvTUDMzK6qxUAV5j/oHV8anwYDc+qdK5M4t20IAojE9RUYrjeEh8g77Xvs8W2amWPw
 ==
X-Received: by 2002:a05:600c:3b99:b0:4bc:2433:520c with SMTP id
 5b1f17b1804b1-4bdcf8dc7f9mr161947155e9.25.1798220071720; 
 Fri, 25 Dec 2026 09:34:31 -0800 (PST)
Received: from panicking.amarulasolutions.com
 (mob-31-26-99-80.net.vodafone.it. [31.26.99.80])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdcc57fe06sm332784635e9.1.2026.12.25.09.34.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 09:34:30 -0800 (PST)
From: Michael Trimarchi <michael@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: linux-amarula@amarulasolutions.com, thomas.petazzoni@bootlin.com,
 Michael Trimarchi <michael@amarulasolutions.com>
Date: Fri, 25 Dec 2026 18:33:55 +0100
Message-ID: <20261225173408.3993363-11-michael@amarulasolutions.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225173408.3993363-1-michael@amarulasolutions.com>
References: <20261225173408.3993363-1-michael@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 10/22] support/scripts: add version bump cascade
 regression test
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
index 49ffe5397b..9afde16270 100755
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
 
@@ -508,9 +518,9 @@ build_config() {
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
@@ -777,6 +787,78 @@ test_smoke() {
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
