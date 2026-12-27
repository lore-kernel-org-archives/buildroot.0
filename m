Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E55D3606A31A
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 14:09:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=NE7OAft5;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=ZjT7mDMI
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C3953405CC;
	Sun, 27 Dec 2026 14:09:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dgoHIjPf4a_B; Sun, 27 Dec 2026 14:09:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 4C2ED405F4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798380525;
	b=LyL5/jI0krr4ZNEnL4b9ahGkEyAZbSPmK29+BvYK1y5zYz0ilDlRal16sP6g88zbyKTo
	 geJZOYS8Cm2YdhbYC8p7vhdXUrxUthhKU5u6PB6C2H6jUBXWmZZMoICOlrLAzEN6lMUTr
	 ++CFL4oJsjbTNhzFIjCA26rlwf3NTqFtxPvnI3LkUvOBHbaJ3MUSOh0XSKg0PLA3zS0Jg
	 pN50zFFjehWNP5Co4Csha+sqm2pvZm41YfaAKbXhUFP6reT5Qn1wBhXWzyh9iNLvSFxbF
	 9gz45+sZ5cjL2gQRJIHPeNKysst4NiJAn09Fp0qvYLzrvfM226lqRi6WvOcUlZRa3uA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798380525;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=qMKgHynDDTgfFMmSUmoBwdOc28H65MBJpyw3pb3QAV4=;
	b=Z7Z78Kk9f0dEDGtbu9Qi9PX5+FNdUQ09ul+zaL7zht6SnyZc1Cwik6svatCDHGhf5onP
	 7fym/cf0FUDal4ffXEEDFFv37FewVhfLiWLUAp7yEARkTL6tqWmxQ/z93/l16jLTAGogu
	 m73gg7RQYe8zPjdVDBozAv9T+8/azisp3w5PHZqz0g8ieEEDrKMp1T2WTzs/TWzuqLCCK
	 CVn/GavCd1O54RCQIKF2kXCRWr4167yg7sblIHCNT+46nUPI9ayWbWFn7Kor3Fn0OOMtT
	 7RqwSaE20yF43HaEGFunzP74gzdjVRfbptDI21fYT2T+CCp+yy5AMkG59XCCwjFEcIg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798380525;
	bh=qMKgHynDDTgfFMmSUmoBwdOc28H65MBJpyw3pb3QAV4=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=NE7OAft5ZTOala6Bq5IlQk5bupt5RXw9Oc5R4B+lXx8xDfQDRfS3wAWLv1cQcZPRx
	 YI8FYEfgjdGY9B01h/ZRBF4mtHZc64ZV9ijVD1ZGvAMVBslGaQuWwxOA5xUIDDNAND
	 vKjy4WPEmjK9mHKU4NIYnRjnNImbH9JIxIm7l0yp01aqSf2XH5DEvtvjzwNuCNlO3t
	 Ld7c6854NlpZS/cxCwfx/uvxFN/ApZy5SlxWPhdjax0G5BciQKIj7y0BN7dlE6PvqR
	 UNQyA55FQIVkSp78ivvBDjTIdWlVI1jc1GExX+ydPSo1IefTS2BDsYcKpNc+VPywCR
	 CAWruOP+fLzEQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4C2ED405F4;
	Sun, 27 Dec 2026 14:08:45 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 96C8BA66
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:08:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7D27380848
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:08:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CcOjhwETEhMG for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 14:08:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 81D3880863
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32a; helo=mail-wm1-x32a.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=ZjT7mDMI
Received: from mail-wm1-x32a.google.com (mail-wm1-x32a.google.com
 [IPv6:2a00:1450:4864:20::32a])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 81D3880863
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:08:35 +0000 (UTC)
Received: by mail-wm1-x32a.google.com with SMTP id
 5b1f17b1804b1-4bdb779be7fso30371535e9.1
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 06:08:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798380514; x=1798985314;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zAIFHieM6CxWdTiOGDhS68bJRfjqzliR4YkkmtIaFh8=;
 b=ZjT7mDMIe0FVkbAqjJSasyZgwkV2rZMy/Miqce/6X5pahT6SeXlyPrcQSqyvfnCN+t
 R6HTD4D3qF7978z1jj1UgLu1QJaIUjdUTlJxEmByRx17Pur4DC1EKu1qSKGlCgwhu5SI
 Qr3ayqZRuvZpaG3zHg/3WZt0aPN8RXkkisuNs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798380514; x=1798985314;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=zAIFHieM6CxWdTiOGDhS68bJRfjqzliR4YkkmtIaFh8=;
 b=veHqR8rQb3DNHqcndRa3ztTwUR0YWP3Nh+E4NshtbwhIt4Ck2l0jaGw4yV3SDOdJce
 zTL3/0k6wHY+/L2KtZc8XafIG9HoQXjhsuChu7btj/EU720iq//qDnHCA0Lqs16vN9yU
 Gct2/1ntFGj8w1rst9NCJQt/yi6gGiRDF3H9RmvOknstJ4y/jtLgWOTq9OqbCxlMVMEb
 JuGEzaI4dNnvryQWRGeXwesG5/qyZTAwjyKMbgTAoUKwTQr7IiyHxbwk/A/Wb3y9Qs7T
 6Zd1Zl58OCwkYfWsnTs/tEHcd75XfVXByV1PdizdNVlG9KhoP+iF8/0HREo1X/1Uhn7f
 4LoA==
X-Gm-Message-State: AB4q+uGe404UlWVQvKruX9E0qfFNtlswqQZxjN5i6AvlySnC2e/+iotY
 NygmuvmT1UDNTQh0Ay7y4B0bOPdD4UArNrHPPOzuYAKCRjlUzOh7EbCX0yyThRlfJnZvlw+hk4U
 9hhJCSnQ=
X-Gm-Gg: AZFdTZds5QFZzEnVCur381BosYoCcJhWG+KG0jcExH7TjDC7Cp4KQ8g3JMb3jgdYCLX
 6hIoFV/JMrTrgSqXYnFayngrp8HdLkRRCC2iTIKXnpMB9aerS2iW9koVL+qxKoM2kxQdhBfvCAn
 Zb8rDuyCnYuYCjhtdBE7WpoOFLUJhZNxMrbU/qxfHtwAR6EFL3BSXZQuNPTN8yg+xXUm6IJ1gVA
 VONoCVAH+gtZtP+1fxOjHXJzjzRtcxYJtZs8fQeXM5RE62diTPjmobSECEIP1ni5NosUnYbjUul
 7Xtqdnhh0iN56uliuwZkBI7oU3wC2dX3pvulh8XtkS1xQju6OGEU/YUv20gkif1AO0JNBtrXVWY
 JIwhMmdtG6+I+0VOxGFvyhDyQdqA/y3rY4KzlHZw6iHyPfAtNd3AB+Nr0SD3XF4ybJb2yNizJ+t
 lX5WwtELqHsqaPfs/fRHS0qIsp6VyylmxBCzVCZT5CtaJNIOy8NsyhHFPC9iEqa1lE4DN/I+ong
 OT/ELASgFkph73dTij6jZ242GwkNLBzSSGVd9WBpu853EJZT6DSyGMnCBZ0jxa6jmV28Yhi3mi6
 9oDXJozlT5F9FrNUkR43NMSwUu1XVGyidIU3BVB2pPMAjtuMLfr3lu4q9tUzofb7qkheEi5AvwN
 O9Iw525HFAr990L/ZjJFIUVnFQqgKoK4jTtBnyaaJqg3C47vm0QpRa951/JIV0LcuDoJs5+eIuN
 LA
X-Received: by 2002:a05:600c:8b82:b0:4bd:c852:6e51 with SMTP id
 5b1f17b1804b1-4bdcf8df3e5mr289627915e9.30.1798380513675; 
 Sun, 27 Dec 2026 06:08:33 -0800 (PST)
Received: from panicking.amarulasolutions.com
 (mob-31-26-77-233.net.vodafone.it. [31.26.77.233])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb104a20esm539197095e9.11.2026.12.27.06.08.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 06:08:33 -0800 (PST)
From: Michael Trimarchi <michael@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: linux-amarula@amarulasolutions.com, thomas.petazzoni@bootlin.com,
 giulio.benetti@benettiengineering.com,
 Michael Trimarchi <michael@amarulasolutions.com>
Date: Sun, 27 Dec 2026 15:07:43 +0100
Message-ID: <20261227140751.651369-18-michael@amarulasolutions.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261227140751.651369-1-michael@amarulasolutions.com>
References: <20261227140751.651369-1-michael@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 17/24] sstate-cache: normalize package file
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
Changes in v2:
- Follow Git's owner-execute convention when normalizing regular-file
  modes, so 0700 and 0750 match 0755; add tests for those modes.
  Reported by Giulio.
---
 docs/manual/sstate-cache-support.adoc |  5 +++--
 support/scripts/compute-hash.sh       | 30 ++++++++++++++++++---------
 support/scripts/sstate-cache-test.sh  | 12 +++++++++++
 3 files changed, 35 insertions(+), 12 deletions(-)

diff --git a/docs/manual/sstate-cache-support.adoc b/docs/manual/sstate-cache-support.adoc
index 8bb658af4c..a4ad6aa07a 100644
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
@@ -236,7 +237,7 @@ from cache (cache hit), inspect the debug log file:
 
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
index 365eb6b3ab..4a9b4f7840 100755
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
