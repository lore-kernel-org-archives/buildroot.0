Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7E8C606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 12:49:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=HySHr9E4;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=Opmq8G3D
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6571E608C2;
	Wed, 30 Dec 2026 12:49:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id c4ftWgjP3Je2; Wed, 30 Dec 2026 12:49:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org D3A546083B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798634961;
	b=CYrX3pFMWRtnnKxxR2NJKOWsnylXVSKwIBr3n64S6Wp7I6rDaGybYc4BMFnbmB2Hr9Bj
	 s7d9UQwj9f0crtnsOHOZU3Svauc0UPcWoxqrcr47XZL7wZ9BdoF1ngmsPZv2mnVZ9OBdw
	 HN0zLXUhFNt572VKwtvN6aK+Tj+v2uvJgfHA680FTF9Uzu+NzzqWjnonp6JUT9+pkEw5u
	 TCht213p66JLRAuWoHdr0SkK4O7OpGzYn7F6/2FespeMILeqk1ldMxay0t8IIUYAE0xcy
	 7yHIwjBNrz7JBq3bUtdANk7kMpYxC0vaSOra/TVG5Iam48BZdpxRWLWs01JslvtXOkw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798634961;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=pCoCKS/EO47A9WzgS8VewieJC5YkU8P2KLJ5PRfzr58=;
	b=BjjMCLvol3vu/MrGTphQiTc+w7a1Y7HC700VAhuJrLxLEz1grBayniiNAGy3Ed25oip3
	 spO66hCeW0PunMHD07VuX0zNluCT2Ck5BGGhLTjkD2ixWeZ0VqyW5TXDBK8DuSBE1EMJT
	 yf/WlFZ4lrkN669Ta4lbNhgKvPRH/QCqS2ZAQ5pkzCckegTZeiTmc1hdkmDK4susB0qEp
	 5Gvq1sCCnGbIrMzigpjtUUSRpR77PE8dDmKVnDwlykLMLMm10o5tfmmaB1GaseWLzRpRx
	 tUpzken4ABFS3DXBhMr757ppkzAQh2nCPfjoXqSLGii331+rKTSwwYAm7RNXt6Vsb6g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798634961;
	bh=pCoCKS/EO47A9WzgS8VewieJC5YkU8P2KLJ5PRfzr58=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=HySHr9E4Wv8sGPL4I8I02JkJi9O6x5G7InAZOPom0bUHWf9Zkzkj+riy0gnSml4Lu
	 FPuiL+NJxPEqKH4j/fwe5hAQlsKH1Oerm6Re9gt8Y2H/ZiOyk1u0hl1NIjkP7HWw3q
	 GhlX6PnwP1w7/Y1CFwig7V7tqmtlmf4YLtChMqgLaGX1eeo9Gut6ikO12MM70ZDGXc
	 Iw3t9O6xfj6d7ghTCwOZ9B7ncwNatcJThyaiIiPzFduHL2vpak8ID9pdYLHX5OjvJO
	 2UZ4IZVRLQeVMFS3kVI5RkLrHiL0YV6eEqEYRooqFMmlRksAV6IQ1ANYvkFPnzZxAH
	 kkdmuGgYJhVHQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D3A546083B;
	Wed, 30 Dec 2026 12:49:21 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 623461A6
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:49:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 5362A4015C
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:49:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3Y-Yecwq9yer for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 12:49:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 40A99400AF
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32d; helo=mail-wm1-x32d.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=Opmq8G3D
Received: from mail-wm1-x32d.google.com (mail-wm1-x32d.google.com
 [IPv6:2a00:1450:4864:20::32d])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 40A99400AF
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:49:15 +0000 (UTC)
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-4bce42696e3so65011305e9.0
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 04:49:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798634954; x=1799239754;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YqKZSYYmjPsTJ8xFfJuURrTwtYcUtFwvm1WMuCkkqGs=;
 b=Opmq8G3DWzpRcLwVwoTYquH8xwE0HX5yhIFub3oLg5rn4rHGkXJrQJS5IIIJON3TPr
 DcnRWBqNzmwKPnbaAYs0lB04L24uazPiJaonoIElmIzbmxLDw3KpagA+jZrmDD7WOTxC
 4SU5UeqBIsJnjzL/TmuhNFzc6YNHTH2Qi5Fu4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798634954; x=1799239754;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=YqKZSYYmjPsTJ8xFfJuURrTwtYcUtFwvm1WMuCkkqGs=;
 b=E2bZjlJIIFU666Lb1lR0K9nZdf9nXnmmKN6I07PQTEAnrlk45kAOXi/S07UXuvkUoe
 vqMRKADU5uDqGZULI6XDKmA/pzyMnBStSshw/QHXaqlZTF2RMe9z/oKNp1JNimzL7q0M
 uppZNk9xzZjXD5eiBf7BKfAChsXBBa3ksIYb2iJ7205Zy9JLc62m4gJoBX2lNO2espX9
 NJFhS9Cn30Sa3/EJ0SwKkxKOJvU72MlhdWSLvQLuIO4tvl2uw0ZbXHqBvG5KwKLmst1n
 lw30hup1jOYBKBOdiDGhvrliyQBLpRVLxumMdsEy2vK70eI6Ln+Ce2SFVx/nRAm7v9/u
 3hMg==
X-Gm-Message-State: AB4q+uGX7PUXVlPFgcf9aeYIopbufDP8qw470zZnKqivi/WKsuv7rEkM
 tnuOrjgTXNCXzdUYtELAWSObUyZA7PSQzf6vpP3DI34q6YLHSs4IQ6XduRQ3m1Um8i9LbeB3xRK
 +s0H/fhU=
X-Gm-Gg: AZFdTZdLvXewi1UUaGUFcXXzJGW82tOVcnx4l7DO3L0ejOyM3tLPgRg+sXdalOUfByE
 G1KmCGu9vD+gnY80opYs8pc8Qgjjp7hKDfDDZeRaEJrmkK3kHRBKn4d5TvjOKpfyH1HWR5CI1q9
 UI3VJdR1xFuxnLisCzH2DeCEYA2GMULvRGjPuUVZKzrKf2CKE0l2zw2PNgRaTFFzGKX4dan4Cko
 CKXPuh0rOLsfBRkLa/SoOtQtfkxs1EKHFgWxpgj8fUPfcoi6+2XH/enO/WJsBK9colKtSsXvzsw
 iPK7y/fWr1/stsatGyeDu9QbqhhWKmWXZOvrsddOQ4sIZDW+9W409jihe7ZVI/vL2ZpoGlpYW/0
 hiTbo+nbvqckUXQ2XvcjHtMM5AHFSItSieIdZ64fTxzhy1DmGHSz5ZzPpT9e7160mr8nAowU7fk
 l+qm1fF+RC57lwLjS3Hyv+DtgAxhO/RQfxkKulO47/k4W+Ne4ZLNYxCZaqWBSTxNib18OCPbanF
 Zlz7GYhTpgsYxEFCDD3nbDkEdpSCpZDCQ7/qJkL9ku7/tFC4s3WolF7v3JKSLqQ8XgmubETM8ks
 7LzkP0nC3dMtqDYq2+1B2Pk8puyjBm+4flAHM73Leipg//6UoeaGiTFrvymMkRLfyBs/gbazj2V
 4JcDLaFjdu9tSmcNEPL9VFve5PvknE8oLKOnfyuTdCMSlSKqtPypn36RTUZQWM+mFH/VYOA42tT
 k=
X-Received: by 2002:a05:600c:8715:b0:4bd:84ee:f6c7 with SMTP id
 5b1f17b1804b1-4bdcf8be67fmr395839225e9.29.1798634953719; 
 Wed, 30 Dec 2026 04:49:13 -0800 (PST)
Received: from panicking.amarulasolutions.com
 (mob-31-26-90-208.net.vodafone.it. [31.26.90.208])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf2a0125d5sm480272085e9.0.2026.12.30.04.49.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 04:49:13 -0800 (PST)
From: Michael Trimarchi <michael@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: linux-amarula@amarulasolutions.com, thomas.petazzoni@bootlin.com,
 giulio.benetti@benettiengineering.com,
 Michael Trimarchi <michael@amarulasolutions.com>
Date: Wed, 30 Dec 2026 13:48:15 +0100
Message-ID: <20261230124832.885341-18-michael@amarulasolutions.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230124832.885341-1-michael@amarulasolutions.com>
References: <20261230124832.885341-1-michael@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v3 17/29] sstate-cache: normalize package file
 modes in signatures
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

Hashing raw permission bits makes signatures depend on the checkout
umask (for example 644 vs 664 for non-executable files), breaking cache
sharing between build machines using the same source tree. Normalize
regular-file modes to their executable bit (644 or 755), use 755 for
directories and omit symlink modes from the hash.

Sort tree entries by path rather than by raw mode so normalization cannot
affect ordering either. Bump the hash schema to sstate-hash-v6 and cover
the non-executable permission normalization in the unit tests.

Assisted-By: LLM
Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
---
 docs/manual/sstate-cache-support.adoc |  5 +++--
 support/scripts/compute-hash.sh       | 30 ++++++++++++++++++---------
 support/scripts/sstate-cache-test.sh  | 12 +++++++++++
 3 files changed, 35 insertions(+), 12 deletions(-)

diff --git a/docs/manual/sstate-cache-support.adoc b/docs/manual/sstate-cache-support.adoc
index 00e94d25a8..dea68a6c37 100644
--- a/docs/manual/sstate-cache-support.adoc
+++ b/docs/manual/sstate-cache-support.adoc
@@ -49,7 +49,8 @@ signature from the following inputs:
 
 . The entire package directory tree, recursively: +.mk+ and +.hash+
   recipes, patches, configuration files and package-local assets,
-  including file modes, symbolic links and directory entries
+  including the owner-executable bit, symbolic links and directory
+  entries
 . All downloaded patches applied to the package, including patches from
   +BR2_GLOBAL_PATCH_DIR+
 . Extra files referenced by the package configuration, such as kconfig
@@ -229,7 +230,7 @@ from cache (cache hit), inspect the debug log file:
 
 ----
 $ cat ~/.buildroot-sstate-cache/hashes/linux-<hash>.log
-schema sstate-hash-v5
+schema sstate-hash-v6
 section package-dir
 file boot/linux/linux.mk 644 <sha256>
 ...
diff --git a/support/scripts/compute-hash.sh b/support/scripts/compute-hash.sh
index 41431ed3ab..7cf0d19514 100755
--- a/support/scripts/compute-hash.sh
+++ b/support/scripts/compute-hash.sh
@@ -34,7 +34,7 @@
 
 set -euo pipefail
 
-SSTATE_HASH_SCHEMA="sstate-hash-v5"
+SSTATE_HASH_SCHEMA="sstate-hash-v6"
 
 PKG_NAME=""
 PKG_DIR=""
@@ -153,6 +153,14 @@ sha256_file() {
     sha256sum -- "$1" | awk '{print $1}'
 }
 
+normalized_mode() {
+    # Follow Git's owner-execute convention for regular files.
+    case "$(( (8#$1 >> 6) & 1 ))" in
+        1) printf '755\n' ;;
+        *) printf '644\n' ;;
+    esac
+}
+
 escape_ere() {
     printf '%s' "$1" | sed 's/[][\.^$*+?(){}|]/\\&/g'
 }
@@ -163,26 +171,27 @@ hash_tree() {
         printf 'missing-dir %s\n' "$prefix" >> "$INPUT_FILE"
         return
     fi
-    local type mode rel path
-    while IFS=$'\t' read -r type mode rel; do
+    local rel type mode path
+    while IFS=$'\t' read -r rel type mode; do
         [ -n "$rel" ] || continue
         path="$root/$rel"
         case "$type" in
             f)
-                printf 'file %s/%s %s %s\n' "$prefix" "$rel" "$mode" \
-                    "$(sha256_file "$path")" >> "$INPUT_FILE" ;;
+                printf 'file %s/%s %s %s\n' "$prefix" "$rel" \
+                    "$(normalized_mode "$mode")" "$(sha256_file "$path")" \
+                    >> "$INPUT_FILE" ;;
             l)
-                printf 'link %s/%s %s -> %s\n' "$prefix" "$rel" "$mode" \
+                printf 'link %s/%s -> %s\n' "$prefix" "$rel" \
                     "$(readlink "$path")" >> "$INPUT_FILE" ;;
             d)
-                printf 'dir %s/%s %s\n' "$prefix" "$rel" "$mode" >> "$INPUT_FILE" ;;
+                printf 'dir %s/%s 755\n' "$prefix" "$rel" >> "$INPUT_FILE" ;;
             *)
-                printf 'node %s/%s %s %s\n' "$prefix" "$rel" "$mode" "$type" \
+                printf 'node %s/%s %s\n' "$prefix" "$rel" "$type" \
                     >> "$INPUT_FILE" ;;
         esac
     done < <(cd "$root" && find . -mindepth 1 \
         \( -name .git -o -name .svn -o -name .hg -o -name .bzr -o -name CVS \) -prune -o \
-        -printf '%y\t%m\t%p\n' | sed 's#^\([^\t]*\t[^\t]*\t\)\./#\1#' | LC_ALL=C sort)
+        -printf '%p\t%y\t%m\n' | sed 's#^\./##' | LC_ALL=C sort)
 }
 
 # Parse arguments
@@ -295,7 +304,8 @@ if [ ${#EXTRA_FILES[@]} -gt 0 ]; then
         elif [ -L "$extra" ]; then
             printf 'link %s -> %s\n' "$logical" "$(readlink "$extra")" >> "$INPUT_FILE"
         elif [ -f "$extra" ]; then
-            printf 'file %s %s %s\n' "$logical" "$(stat -c %a -- "$extra")" \
+            printf 'file %s %s %s\n' "$logical" \
+                "$(normalized_mode "$(stat -c %a -- "$extra")")" \
                 "$(sha256_file "$extra")" >> "$INPUT_FILE"
         else
             printf 'missing %s\n' "$logical" >> "$INPUT_FILE"
diff --git a/support/scripts/sstate-cache-test.sh b/support/scripts/sstate-cache-test.sh
index 87f5d044f4..a902ef52f4 100755
--- a/support/scripts/sstate-cache-test.sh
+++ b/support/scripts/sstate-cache-test.sh
@@ -371,6 +371,18 @@ EOF
     chmod 644 "$tree_a/package/demo/aux.sh"
     h_new=$(run_ext_hash "$tree_a" "$tmp/out-mode")
     assert_ne "$h_a" "$h_new" "package-directory mode change must invalidate hash"
+    local h_mode1
+    h_mode1="$h_new"
+    chmod 664 "$tree_a/package/demo/aux.sh"
+    h_new=$(run_ext_hash "$tree_a" "$tmp/out-mode2")
+    assert_eq "$h_mode1" "$h_new" \
+        "non-executable permission spread must not affect hash"
+    chmod 750 "$tree_a/package/demo/aux.sh"
+    h_new=$(run_ext_hash "$tree_a" "$tmp/out-mode3")
+    assert_eq "$h_a" "$h_new" "owner-executable mode must match 755"
+    chmod 700 "$tree_a/package/demo/aux.sh"
+    h_new=$(run_ext_hash "$tree_a" "$tmp/out-mode4")
+    assert_eq "$h_a" "$h_new" "private executable must match 755"
     chmod 755 "$tree_a/package/demo/aux.sh"
 
     mkdir "$tree_a/package/demo/new-empty-dir"
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
