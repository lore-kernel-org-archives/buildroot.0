Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E20C606A31A
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 14:08:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=FISLYeot;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=GHqx79t3
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0B828405A1;
	Sun, 27 Dec 2026 14:08:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id K-zET-IdnqZ2; Sun, 27 Dec 2026 14:08:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 897884055C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798380503;
	b=JXyzbPHNfQn3JOQGksfrpjDAzvcgvHp2jG1Y0Ur4LXjaEsE5VtZcQDrIcwLB1Fznj3X8
	 iwy0Dzp9jlJtuuCU+azhIa9POr80TI7dZ8RrVjPwxdLu6TE9IJB9B/Li/v4+gORGs+Hge
	 PSpOkYLpad1Tw7+uG9NyxvEbDS7mUy5iYXx3n8v/CANchk6vSyLshDFQ9lYX4HdjUBhvT
	 Ufu1Zms20rZqa6W81BP4JHEPesjctnUSjEWvq9uFH38rEKivVxPXwXan7yVlohqnPG2wQ
	 xHTf7ZgdlMON1mbtW50U697R5wrOjZXdU+pNMXKionzhUUUcllo1U015JodjVn+864w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798380503;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=f1jxQ74jymdqkxtjvdAaaTI1HhZubBiKHScNBVYgwlo=;
	b=WjcHX3kkZf2KIdTfNM9gUPLv6v5Q6dUYiT4VIlco9/3JQzijGFPmBkcuzGyOXHize5mh
	 Bk6vOpfEA8pB+veigss7EvdvvoL1yheqhFIp+HPnEBKe9Z5kBQ7rG1eM36GP7iLaWKh++
	 5FV9lDL+TWlwmKlNHmolJqlGH0qOv2fxuGQtvOIJGyhtwERMloIjuyx1bIBO5TZn5/3Af
	 QTk5B8FeMhQkc6zqrNFZ5GFuzPpTgHmo9DDAOzdMVFMFHOwH731Wv2FmEHZZx2a4ohw4a
	 Rb4RTGiZpTOaWk7PSdiIJdhK+AsOqGkXKgMeUiNcF+P27QsEqRUAQMQuAOzbyDfUa8Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798380503;
	bh=f1jxQ74jymdqkxtjvdAaaTI1HhZubBiKHScNBVYgwlo=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FISLYeotqkFXKUI8/rA5CC8jhDG1zIXWnHyvan1vizDWLZJIYSZNinxVWDhSrIZeH
	 ekAnExMtJ4JyX/3c+Jf+2gjf5CS5+6Xy445FDh8Qq9iroEpjpUGPxujNJ4czGgRm5P
	 2Z63LF3BBGtK/lfvFy+b84o3+6gQiVS4OHv6EswTZj61/9vz5INw2q9iSBb34GQqn5
	 oTqVdJ7ptzbutrOK8uoG4RmjMIbi9ddAEj9doys+0OgttZI+wnQvFLbu7X2ATZa08o
	 zNbP5bxn9yb5XgwUefAJ9EhRNhJcDPjKKKHHbXNn/iHzFsu7D0+M/WEyVAdEp6pgYF
	 Frvb1f32xHyWA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 897884055C;
	Sun, 27 Dec 2026 14:08:23 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 419ECA0F
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:08:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 32F6680849
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:08:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3Sg6LCqWetel for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 14:08:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 337D880848
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::333"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::333; helo=mail-wm1-x333.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=GHqx79t3
Received: from mail-wm1-x333.google.com (mail-wm1-x333.google.com
 [IPv6:2a00:1450:4864:20::333])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 337D880848
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:08:20 +0000 (UTC)
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4bdbf05de88so33096615e9.2
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 06:08:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798380499; x=1798985299;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=q+yItmusz2eaBNax5d4dTWVU5Lw0L7uMo+7id4FH6f8=;
 b=GHqx79t3ZRZvgRvQ8KeF7zSVXoTbDp4Y1IWKFeSOpa7Q3ThbyDoTjGlEcPbpedPjkA
 FVxyz+ObJ1TLQF3WU4pamuaTrnjPZXe0co5ZE8c5vJzTlKJpTW4w8ZsnSfQMFtB2rqQT
 YpAJ+0F5s9H+NsSfox5NxndOktAspU0s6ovM0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798380499; x=1798985299;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=q+yItmusz2eaBNax5d4dTWVU5Lw0L7uMo+7id4FH6f8=;
 b=jIB0yWg0HChcD4pPqn1E+QBS+RFkRcAIcOpzuJWumaJKnv6CkjFd5dnpUilf33C1Bt
 j05QzrQEIC4g8MiixbYVaHzd46jfdSaAwS5QYudDAX6cHezF+aw8v6xWRafNzid8GNYi
 IcxTbux+iiOX7Z27K0WmcMIDn/tETXpZA556T7+/thmcZGqvjgRXwF+g665ieL8jtWA2
 fEqVq5AyWDg1nr6Kiv1TyKzueTn5Om/bIP4DDdvjyAqZZCzvYGDJY7lTTaCIBd4HQAp0
 oGgKcKM3yjqTPRv7WuTYYNOo7dY4KA8vxM7ph15RyXGabszdyFUPagHaOYt56NvLzm+z
 nZ9Q==
X-Gm-Message-State: AB4q+uHH8dS1s7BimcaKczlMGWDUj+1OxlT2vDbdIrQwC2VJbg3ub8uy
 XGWhdBem2HpNnO9iOiYwB43xBPl7a5idz7QI3E00J/MFe+8/FE8EJpORtSRO6sIXmYBhNdUiDP2
 17mPi8Cc=
X-Gm-Gg: AZFdTZduwNX0Q2D/tQYXVa5mlAsHL7MmVslLkoHv5UElEmGrVoccaTvTw874C5NB9yf
 n7A3gynTcm3YQEElUzr/AVNvNmib4bjGFTUzIUtaJyKijxM3+KhRvEhkUENfPS+asyscJAuFJZx
 nNSlYfjUUXh3/BrUSuwmN4zWIz3MOeB+TQvdJhtOX/taMz66F66CwSMQi6lQyaH9IFu/AJXq3+W
 U7KGw9fj7r8kUXqU2eQSohIhqdYz3P9mQ3JabYSu6CQmpctde7TZ+YNV0J9zFs+W+zaoVbJO3Lz
 fjNjWApj8qczNxD52tzxIJF3BziMZsyNhfDR7TVips7GVFs0vTf6G1dy8HG3r1cNdiHniXaAEz4
 UpNx5RHvFz632iujzXE8+MHl9BdXiR4QMoWvJgdTMH4dOi1dwMxFnIv7cIOz2bHdg4ciHr2EmRb
 KJDh8jMj3MGJipUpDZ/jlKn7KKtmLZmgcQ+OaU9K+aO1Cz5pZACl6M8i7GjmU4xoJn4fAXv8j5G
 wH5e+GUsFF6g93xw7tbnO0LlONS9PLEZXsXyg84t6DYULuXKjUy0wSStgioWntziZG0JA2YEwqW
 oIR6F5BDKU/xJkzinyVP6bPlcx0xT2he5wWxIXsHR8ZVzATacd1DDQZHZXPvXvZwpB7zLFpiSpH
 DK9CndSSRFYelUtKwK+CS4U+/vZvwkB1oYbmwmARxIaGjI6MUnj63ysfV/Ceoox7eS3RpcH4nwr
 hfqPoDUVe46fBjXXbC+1sp
X-Received: by 2002:a05:600c:4f4c:b0:4bf:341a:a8 with SMTP id
 5b1f17b1804b1-4bf341a0169mr25478955e9.28.1798380499031; 
 Sun, 27 Dec 2026 06:08:19 -0800 (PST)
Received: from panicking.amarulasolutions.com
 (mob-31-26-77-233.net.vodafone.it. [31.26.77.233])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb104a20esm539197095e9.11.2026.12.27.06.08.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 06:08:18 -0800 (PST)
From: Michael Trimarchi <michael@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: linux-amarula@amarulasolutions.com, thomas.petazzoni@bootlin.com,
 giulio.benetti@benettiengineering.com,
 Michael Trimarchi <michael@amarulasolutions.com>
Date: Sun, 27 Dec 2026 15:07:36 +0100
Message-ID: <20261227140751.651369-11-michael@amarulasolutions.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261227140751.651369-1-michael@amarulasolutions.com>
References: <20261227140751.651369-1-michael@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 10/24] support/scripts: add version bump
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
index c750e1ed93..d320d8839e 100755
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
 
@@ -513,9 +523,9 @@ build_config() {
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
@@ -782,6 +792,78 @@ test_smoke() {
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
