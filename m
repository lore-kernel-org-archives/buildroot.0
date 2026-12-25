Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64EFE606A68F
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 17:35:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=PxcjEty6;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=QCAYHvrl
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 41CA260AD6;
	Fri, 25 Dec 2026 17:35:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JPkHrLx0tY49; Fri, 25 Dec 2026 17:34:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 9681C60A3F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798220089;
	b=oLcm4+ybyNcpB5vtaJl4MtLEVEdT9xs+OXFdWubWVS++2Aa8HoTDIxe33emIdUgIwCmN
	 hfTIyN4OBZuOop2hBEZx3+MtfQoDPuwc7qWO0GTx89jamjoAgkOUtp9ETO/hs90W8MJ1F
	 Qqjtjg6RQ5Dn4twqbsoKq9ChEUk1noE95IY8biu5iufrD5ObSq1OECHBC4G+B/aWYF24v
	 c1vktQafNB1gVr0140/yzDfu9CZ2YOAnBoqylbupkpl3cBu/SPKD786o0qugZjJeankXO
	 tzZx79G7EdtYdEwk/P8bx2HLWKXz9evH+9oLCr1jdrxGj9kfwPQ7pCkSh0cCpFnybMw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798220089;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=YY7DVrAzzbanC2Yk0v4/cExtzvVdLx/yqiekIAVH0FY=;
	b=F5YTIYyxzcrQ8lggGRNAiNOLM+skLBTguk3KgxdfNzJMiKP+eZdSyzCugxWLQzgmdnpj
	 PeJZOvgKlBX/6+4u4J1yWqZDO95vurcG92oMVF1SIFz/70l+y60JVrUddUZ2JgoohAb2b
	 TOsGvPO3HJPLkXBRFyYE/unzWHVdhLNxqeFeDx65yEdirHhegDtBSLwSBZO+BXdKQasAm
	 AigjUTfu9g3fAc8WogeXRyfHiNjYImLRYk2WlIedEk3Ra2IUVzys42rvAPPh4PeSfAAXd
	 WTt9hH6Ys5QzX0gZNH/DtU3LNbMdB/EvJQ/GVe7k07V93CYIQAmeIMOFWCFibgXNhLA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798220089;
	bh=YY7DVrAzzbanC2Yk0v4/cExtzvVdLx/yqiekIAVH0FY=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PxcjEty6wSP84qAzFOiIUEnzcxpLMKs24+X/xGixNGkY5cCsrKI+uA7tF8HORmfXH
	 A7nEjovkj9jl1IBhszuOif9yM1KANoSYcL86JHXefRc7qoduM046z6APSdUl5KG/XK
	 ZVdBtkzo6RKOnvn4lPInDEkWvw0/X72MWPqRJ72zkJdzOTqX223CjoQ/2ydsknmUJQ
	 ORnLRDhExuvZmwqqxJvFMSQN2BtQgBKiJVVuvYPdm9jYumuynBX0spGU8o7gilkjUk
	 Gi7c19JjHMJXCM132l9qs7n5i/tGAwQMFme526+eQ5//xjDcBaoLBcII3earIUObsc
	 UpS6Ic2RwJLSw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9681C60A3F;
	Fri, 25 Dec 2026 17:34:49 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 24748389
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 17:34:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0AC37400FB
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 17:34:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7wXMREPrqOzc for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 17:34:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org CF1D640068
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32f; helo=mail-wm1-x32f.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=QCAYHvrl
Received: from mail-wm1-x32f.google.com (mail-wm1-x32f.google.com
 [IPv6:2a00:1450:4864:20::32f])
 by smtp2.osuosl.org (Postfix) with ESMTPS id CF1D640068
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 17:34:46 +0000 (UTC)
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4bdbc3dd062so25682715e9.0
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 09:34:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798220084; x=1798824884;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=25zzccl/ki2lLvFFCd0CzEq7z9dVr0nZxc8wuFWNks4=;
 b=QCAYHvrlfnhAubUFfHHkFOHocyEUAWexfxA5C1EQ65ERqzGzaX/SWceQ57LVRErtC2
 L5LKlX+6izYVBFYn/MxY71AzQx+mAROp5hwszPZSGlY4X3qBiXb5npcts2rlryB+e8Hi
 DIqewqi8oGenvv8BIoH5YAPo0+z6NPbrNFfCo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798220084; x=1798824884;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=25zzccl/ki2lLvFFCd0CzEq7z9dVr0nZxc8wuFWNks4=;
 b=i4R1ljSRylsTpmxfOnvoZBUzzMexs+it8UOoRqHWqjSMi1istomztN+jQ9AozyGnc6
 obqjfSbPurzz/WAT7OyCyXYxpg7mfVstHOBdW/25v+RZslUN9OEQ1HiTtFfaIjmJ9fVO
 mo09YnnGAMh5DDFhn/lCYqkpyYeggOXWjJ9G+/G81mTJMUbgK3yKfWfQYTZlAAcBFldz
 gr0D69y3sT7tRQE7fT//db8H5vi0JiUkWmIMnlyaLOvwi8tMctLxu7GeSGt4h/EUC++0
 IFAcQnKAaC5/QHgVPclVoXJOJ1jxisIIWFqSm4u0NZpSmhRJrjgcpfoUo+yvN9L4xe03
 6qyQ==
X-Gm-Message-State: AB4q+uHG/cAJob88j4sVI96cmjGdCpyT1e68ULlud4D18jtvMWT7FZ+q
 fFwukV2rB1uR+6oYLTWtdijUqKFAx+vKtlw+nWiAVczhd9oUDfCC3zmjIFONrbSRiPj+ISS8gGn
 Mlf/Y5wM=
X-Gm-Gg: AZFdTZemQCtux1ZaPDAY3BwspXiJWgnPUV+9j6q6quaKfPF4N3eWxJpYZ46a1db3g5w
 sPNVmqSzz1bPePoJIKgH2yVAdDEJOxpnmVgzCIUr9hHrbvXn12iNb0oe13/A+SYJPdzgHxEMFWo
 4hK9Z48RtLC3NKYmxaK2AP0duaozm5jAdx9fp3ATbjnDeSdRwFxaiajB/V5jw+LV25OkA2bL7xq
 RvTRfjUx9bATdnMCpUZMcrlPFVT/5T/YuPL3xgdI/yhwS37hm1t3uL+5tWSLC2G0SdDldk65/34
 4KYmWpDy20lIDbUHgkjKHFQ2ue6uIsBAZUJIdXKiuOu6Y8gIQOrOmmAhB6T2T5so61iXSQaFv8n
 DjW8zxwRSVHyIQDN0ZWCBdoCOCCH0UxaRBOcVoCCcwbbzUrYiS8CXLkFmOusy1bSmlfgP/Skw4z
 Bv5CfZZl5JAUm/0ZKL0UnINBugg3ug1piyCm4f0EowlKKAHqsxVrtUE8GacjNGyC7Z35CSo51WA
 zq55QaagpaTDPrePI/F3lQtEodsFlvISIXp3o416xVVY71lg4HDvetfRlpezu+Yl0TtSeedGgpd
 sbilUo1el1bXaBqnrAso6ZBCqN3gDgQXJlOmkmSssBo51u/q8x6hr5OqgWFWrH4xFB+yJ5DstvP
 q7DQVQp7t1y1a+hJKo5ecvSo4zMVJUmaHGst1oeBbXoSpAAaV6bMVmIOeNWPACTUp5GWPnw8i
X-Received: by 2002:a05:600c:3e8c:b0:4bd:a0a3:4dac with SMTP id
 5b1f17b1804b1-4bdcf8ccb48mr198576305e9.21.1798220084624; 
 Fri, 25 Dec 2026 09:34:44 -0800 (PST)
Received: from panicking.amarulasolutions.com
 (mob-31-26-99-80.net.vodafone.it. [31.26.99.80])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdcc57fe06sm332784635e9.1.2026.12.25.09.34.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 09:34:44 -0800 (PST)
From: Michael Trimarchi <michael@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: linux-amarula@amarulasolutions.com, thomas.petazzoni@bootlin.com,
 Michael Trimarchi <michael@amarulasolutions.com>
Date: Fri, 25 Dec 2026 18:34:02 +0100
Message-ID: <20261225173408.3993363-18-michael@amarulasolutions.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225173408.3993363-1-michael@amarulasolutions.com>
References: <20261225173408.3993363-1-michael@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 17/22] sstate-cache: normalize package file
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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
 docs/manual/sstate-cache-support.adoc |  4 ++--
 support/scripts/compute-hash.sh       | 29 ++++++++++++++++++---------
 support/scripts/sstate-cache-test.sh  |  6 ++++++
 3 files changed, 27 insertions(+), 12 deletions(-)

diff --git a/docs/manual/sstate-cache-support.adoc b/docs/manual/sstate-cache-support.adoc
index 8bb658af4c..fc2a28b8a9 100644
--- a/docs/manual/sstate-cache-support.adoc
+++ b/docs/manual/sstate-cache-support.adoc
@@ -49,7 +49,7 @@ signature from the following inputs:
 
 . The entire package directory tree, recursively: +.mk+ and +.hash+
   recipes, patches, configuration files and package-local assets,
-  including file modes, symbolic links and directory entries
+  including executable bits, symbolic links and directory entries
 . All downloaded patches applied to the package, including patches from
   +BR2_GLOBAL_PATCH_DIR+
 . Extra files referenced by the package configuration, such as kconfig
@@ -236,7 +236,7 @@ from cache (cache hit), inspect the debug log file:
 
 ----
 $ cat ~/.buildroot-sstate-cache/hashes/linux-<hash>.log
-schema sstate-hash-v5
+schema sstate-hash-v6
 section package-dir
 file boot/linux/linux.mk 644 <sha256>
 ...
diff --git a/support/scripts/compute-hash.sh b/support/scripts/compute-hash.sh
index 41431ed3ab..471501f544 100755
--- a/support/scripts/compute-hash.sh
+++ b/support/scripts/compute-hash.sh
@@ -34,7 +34,7 @@
 
 set -euo pipefail
 
-SSTATE_HASH_SCHEMA="sstate-hash-v5"
+SSTATE_HASH_SCHEMA="sstate-hash-v6"
 
 PKG_NAME=""
 PKG_DIR=""
@@ -153,6 +153,13 @@ sha256_file() {
     sha256sum -- "$1" | awk '{print $1}'
 }
 
+normalized_mode() {
+    case "${1: -1}" in
+        1|3|5|7) printf '755\n' ;;
+        *) printf '644\n' ;;
+    esac
+}
+
 escape_ere() {
     printf '%s' "$1" | sed 's/[][\.^$*+?(){}|]/\\&/g'
 }
@@ -163,26 +170,27 @@ hash_tree() {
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
@@ -295,7 +303,8 @@ if [ ${#EXTRA_FILES[@]} -gt 0 ]; then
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
index 6e662296da..8a6790a99b 100755
--- a/support/scripts/sstate-cache-test.sh
+++ b/support/scripts/sstate-cache-test.sh
@@ -371,6 +371,12 @@ EOF
     chmod 644 "$tree_a/package/demo/aux.sh"
     h_new=$(run_ext_hash "$tree_a" "$tmp/out-mode")
     assert_ne "$h_a" "$h_new" "package-directory mode change must invalidate hash"
+    local h_mode1
+    h_mode1="$h_new"
+    chmod 664 "$tree_a/package/demo/aux.sh"
+    h_new=$(run_ext_hash "$tree_a" "$tmp/out-mode2")
+    assert_eq "$h_mode1" "$h_new" \
+        "non-executable permission spread must not affect hash"
     chmod 755 "$tree_a/package/demo/aux.sh"
 
     mkdir "$tree_a/package/demo/new-empty-dir"
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
