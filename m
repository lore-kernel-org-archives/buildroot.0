Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35A8F606A68B
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 12:48:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=O3veJXk7;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=CJQYS87t
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1311F6073D;
	Wed, 30 Dec 2026 12:48:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CTJlkvgOamst; Wed, 30 Dec 2026 12:48:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 2E6CD60711
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798634933;
	b=pRvqSt8I6CCP/d44dYJC43o08XrnicpvWM6RN0EJmtxE3/sAvyy1zX+12A4lOwuy90y1
	 VmBmZ1CFDXcefM67ON4t3NTutlnsnVm4YstagQUV13yoYhiPkREq+0QKQRnoEoBfo2149
	 q7bAB5X8FZJ6IsS7me3uQbwE78yNfRJ8e+vCzwrbix7k8HVlHirSyrgbODWWGdg2petRS
	 mZYavAWUNXRsd9k/Q9DqYKvG99mubKXqMZF+1zC+1DQTKbBVIcsj0Z1Yzi1v3CnqwjbKk
	 /isOKq6Dyduur3TYm48fsytkwyXxJMN/wcw6fevsOHN1Y0M0zi3FxZ4MYpimq7AlZZg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798634933;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=OKJUYkN08FId5Os6B+l/cys7qls5oJu+8EyuNdBLezI=;
	b=PFs3n+ETJHePpo/IozsOnJ2Zp7zkOdQHHgrb2tWDRxQglwpUV/2PCAc6pVa86qfODEFe
	 QpeQNcVa5xrMNsvKdHZAMpIfgJwjlVMHmoY4qnNZL5qvn/EZWOY7AhQfR3tC94oen6qCl
	 jHIpJKYXWEUwDqJBMoyTU/UJsTOhOkZdMfx8BEPtLNrZUedMQO15HrBN/YQwGUC8Urom4
	 4z/b5kdFCINCWlr4+jh5jnNuPU140p7jLjv6HgythSL0vK2zFPAD0kB9aH6eLG4qNWnqi
	 sETZghPbR4/RhW8GHbcBRL4DqaTz6UVMfFPz9J0EpjA7XcmcoMyM4fRoWVusIM4BBzA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798634933;
	bh=OKJUYkN08FId5Os6B+l/cys7qls5oJu+8EyuNdBLezI=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=O3veJXk70wVOPvmP1lT82N+9ZFQtln87ZTKMwcM4eVa/BL3qs34re1nsJFaQVnlGd
	 V3czWrX+L1qWBUd9hLNOTROR3QzZSWcgQ8uMj2w3V5ctSnlLP4IYX9NpCx7vvLa2bi
	 CEwkigc7LoqjLbfa0+nByYC1RzS0XOci/iUAOhvkZftTn1vQ7HBEU2LQl3UjCB77bx
	 +/ghLO1u04d6YtWSZ7jXQ/fMBybZNqrh1Jd0RggmpCVXCIUMIDtQ2e11q9T9cAdrmP
	 0kFYuTh/f+YkSmJIBqJo4wCi566nMkAwkol+sFjs4oTy3Mur0Iu4McRMM3L/iyGb9s
	 /yegCKTpV8JfQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2E6CD60711;
	Wed, 30 Dec 2026 12:48:53 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id E7C3A1A6
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:48:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id D984C40536
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:48:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Glfzb6ytTkIt for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 12:48:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 8F5704052F
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::431"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::431; helo=mail-wr1-x431.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=CJQYS87t
Received: from mail-wr1-x431.google.com (mail-wr1-x431.google.com
 [IPv6:2a00:1450:4864:20::431])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8F5704052F
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:48:45 +0000 (UTC)
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-4eff4679153so6149542f8f.2
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 04:48:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798634924; x=1799239724;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=v17hMSfuyUVXA8CveEMxBedmUuvBx2G5vxlx0rnzt6c=;
 b=CJQYS87tNW+fVMaY/jltev/IALE0mHpAzzLREyhGMN/lOPux0sKjA+P4MxFpQGObkU
 4ODnCUj/8aUkq2nW5ZlTLJdXQQdbgergUZy/0DCjkuVkZuFa2gbLXNKCbRb6RxEY/BP0
 PIbHWM6wPVv60479NudnXVSJnrXWbjTkTHKFs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798634924; x=1799239724;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=v17hMSfuyUVXA8CveEMxBedmUuvBx2G5vxlx0rnzt6c=;
 b=OH0/4zW1LfpHUVdXDH85xeWVnHJ+lomFQd3TvmTDblnxVPOtJvkgbfctAE1DgS/8Y4
 2oybkHtO31WITcKWhTmjQSMyG4WafARJ/pfdgyO/Q0G+zdqoHcJeYMKzNVJMLj2tYtLP
 M9zX20f02u1a3XtzAk6nMvvgzja47NwKk9oqFU+OEVlFJVkHpTXctd1Lpt59zWH7tIFt
 MNBh13Nb+SoAGaCbdEx1ivX54owK6ygZk7GQoTHvCFX2RbiBurlaxXiDrAgaBMULcBqP
 CGFs+gby+oLmbeQCcvu9HZtN8mfLiP2qJLCEO1w07RHiPX0ppPCctn0pgZWUwn7uhobE
 77yg==
X-Gm-Message-State: AB4q+uH4KCZFAh2kNXoXrczlkoSIdCngf77xLmT/qfq8QBjH5MK+IXdL
 BY8sVGK5w6cH5hiXrunDnuI5ZLSS/Ek74SnfjrK9T/yKRSYWPpbIXsa9SX0Rf8fwxSZvUSYEG85
 IpliKTeQ=
X-Gm-Gg: AZFdTZeE2uuxergFERbDhZVtOaSHb6IbHVa89g/8LFDnK+GT1hpKHQ5I12wj5jtiJwP
 wuGtOcIs/MSbRJBxnl3061Kwi0Uz760WHPJMLqwAtan+05zOrkAr1nTjlKf2Ms2lbrfTxY0uIKz
 yoq+cyyQ7Bq7yI4UNT+1mgsE1KCWC6p/wr/T8YWEt/CwlvxV8DJSpxiLkWz3k6fdaV+WKg87VMb
 +dk7tnISfcPXwhKqAD0s6+6/5HR6tTg7BmkC+RN4Mj44Eq6VWjJXoOeIDaaevdJZtO7t4dk1Bxr
 AHLUbr/GtqvcFld2qstuu/DeIne4BxmhczBk6vWvhlpM1YxBlIr2mTr4cj+suo5eP7mh0UWEiZd
 dk3yp6E5VjgBknNyVSz4qsqNqz7o+iH84ATSdtg7QQb2mwZzHjPcY9zuiacAbK09rG46SmzKVK4
 6iUGZdZhMUw3T5iKCFndzQtGqbSavV1DNbgnnxtoLXa+IxkrBg1RLOcrKrJlU8/a0ZEula6+9cN
 jm0n1rmo28D+MWLJnP5ODz1m0G4T5oweWJdCTnlegI/MZLuJd+gEIMOnQgazJe78pt6eQwHUB8B
 ml0Ex322RdXmpayyPAvNCc6jo2KO7dNUXihZNOzouhrfqjVXnfuhT+CGDSHP1PI0NrViORqz6O3
 zdfatrbmOOaH8YUkfLarvNm0gne1Ii621iq0Z05tRprIRLv3xQty2Y6BZTA6qa5LSC6evXbOj7I
 v0O9SomgN9kTTnxMxD1dar
X-Received: by 2002:a05:600d:82d1:b0:4bd:bcf1:8f7f with SMTP id
 5b1f17b1804b1-4bdcf8d60cbmr428930385e9.19.1798634924127; 
 Wed, 30 Dec 2026 04:48:44 -0800 (PST)
Received: from panicking.amarulasolutions.com
 (mob-31-26-90-208.net.vodafone.it. [31.26.90.208])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf2a0125d5sm480272085e9.0.2026.12.30.04.48.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 04:48:43 -0800 (PST)
From: Michael Trimarchi <michael@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: linux-amarula@amarulasolutions.com, thomas.petazzoni@bootlin.com,
 giulio.benetti@benettiengineering.com,
 Michael Trimarchi <michael@amarulasolutions.com>
Date: Wed, 30 Dec 2026 13:48:01 +0100
Message-ID: <20261230124832.885341-4-michael@amarulasolutions.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230124832.885341-1-michael@amarulasolutions.com>
References: <20261230124832.885341-1-michael@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v3 03/29] sstate-cache: add artifact capture,
 restore and manifest helper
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

Add sstate-artifacts.sh with helpers to capture install outputs from
tracked file and directory lists, restore phase tarballs, reconstruct
file lists, and publish and verify completion manifests. Manifests
record artifact checksums and sizes, origin output paths, and paths
deleted by the package.

Assisted-By: LLM
Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
---
 support/scripts/sstate-artifacts.sh | 328 ++++++++++++++++++++++++++++
 1 file changed, 328 insertions(+)
 create mode 100755 support/scripts/sstate-artifacts.sh

diff --git a/support/scripts/sstate-artifacts.sh b/support/scripts/sstate-artifacts.sh
new file mode 100755
index 0000000000..165d6035cc
--- /dev/null
+++ b/support/scripts/sstate-artifacts.sh
@@ -0,0 +1,328 @@
+#!/usr/bin/env bash
+# sstate-cache artifact capture, restore and manifest helper.
+#
+# Subcommands:
+#   restore --tarball --dest       Extract cached artifact to destination
+#   capture --file-list --output --dest  File-list-based tarball creation
+#   filelist --tarball --package --output
+#                                  Reconstruct a pkg_size file list from a tarball
+#   manifest-publish --dir --package --hash --phases --base-dir --host-dir \
+#       --staging-dir --target-dir --binaries-dir [--deletions <phase>:<file>]
+#                                  Atomically publish the completion manifest
+#   manifest-verify --manifest --package --hash --phases --dir
+#                                  Verify a cache entry is complete
+#
+# Usage:
+#   sstate-artifacts.sh restore --tarball <file> --dest <dir>
+#   sstate-artifacts.sh capture --file-list <file> --output <file> --dest <dir>
+#   sstate-artifacts.sh manifest-publish --dir <dir> --package <name> \
+#       --hash <hash> --phases "<phase> ..." --base-dir <dir> --host-dir <dir> \
+#       --staging-dir <dir> --target-dir <dir> --binaries-dir <dir> \
+#       [--deletions <phase>:<file> ...]
+#   sstate-artifacts.sh manifest-verify --manifest <file> --package <name> \
+#       --hash <hash> --phases "<phase> ..." --dir <dir>
+
+set -e
+
+CMD="${1:-}"
+[ $# -gt 0 ] && shift
+
+sstate_restore() {
+    local tarball="$1" dest="$2"
+
+    if [ ! -f "$tarball" ]; then
+        # Package declared this phase but produced no files. Skip.
+        return 0
+    fi
+
+    if [ ! -s "$tarball" ]; then
+        # Empty tarball: nothing to restore
+        return 0
+    fi
+
+    mkdir -p "$dest"
+    if ! tar xzf "$tarball" -C "$dest"; then
+        echo "ERROR: failed to extract sstate tarball: $tarball" >&2
+        echo "The cache artifact may be corrupted. Rebuilding package." >&2
+        rm -f "$tarball"
+        return 1
+    fi
+}
+
+sstate_filelist() {
+    local tarball="$1" pkg="$2" output="$3"
+    local tmpout list
+
+    mkdir -p "$(dirname "$output")"
+    tmpout=$(mktemp "${output}.tmp.XXXXXX")
+    # shellcheck disable=SC2064
+    trap 'rm -f "$tmpout"' EXIT
+
+    if [ ! -f "$tarball" ]; then
+        echo "ERROR: sstate tarball not found: $tarball" >&2
+        return 1
+    fi
+
+    list=$(mktemp /tmp/sstate-tar-list.XXXXXX)
+    # shellcheck disable=SC2064
+    trap 'rm -f "$tmpout" "$list"' EXIT
+
+    if ! tar tzf "$tarball" > "$list"; then
+        echo "ERROR: failed to list sstate tarball: $tarball" >&2
+        return 1
+    fi
+
+    if ! awk -v p="$pkg" '$0 !~ /\/$/ { print p "," $0 }' "$list" > "$tmpout"; then
+        echo "ERROR: failed to write file list: $output" >&2
+        return 1
+    fi
+
+    mv -f "$tmpout" "$output"
+}
+
+sstate_capture_filelist() {
+    local file_list="$1" output="$2" dest="$3"
+
+    mkdir -p "$(dirname "$output")"
+    local output_abs
+    output_abs="$(cd "$(dirname "$output")" && pwd)/$(basename "$output")"
+
+    local tmpfile
+    tmpfile=$(mktemp "${output_abs}.tmp.XXXXXX")
+    # shellcheck disable=SC2064
+    trap 'rm -f "$tmpfile"' EXIT
+
+    if [ ! -f "$file_list" ] || [ ! -s "$file_list" ]; then
+        tar czf "$tmpfile" --files-from /dev/null
+        mv -f "$tmpfile" "$output_abs"
+        return 0
+    fi
+
+    local paths
+    paths=$(mktemp /tmp/sstate-filelist.XXXXXX)
+    # shellcheck disable=SC2064
+    trap 'rm -f "$tmpfile" "$paths"' EXIT
+
+    sed -n 's/^[^,]*,//p' "$file_list" > "$paths"
+
+    if [ ! -s "$paths" ]; then
+        tar czf "$tmpfile" --files-from /dev/null
+        mv -f "$tmpfile" "$output_abs"
+        return 0
+    fi
+
+    # Tar from within DEST so relative paths resolve correctly. Explicit
+    # directory entries must not recurse (files are listed separately).
+    if ( cd "$dest" && tar czf "$tmpfile" --no-recursion --files-from "$paths" ); then
+        mv -f "$tmpfile" "$output_abs"
+    else
+        rm -f "$tmpfile"
+        echo "ERROR: failed to create sstate tarball: $output" >&2
+        return 1
+    fi
+}
+
+sstate_manifest_publish() {
+    local dir="$1" pkg="$2" hash="$3" phases="$4"
+    shift 4
+    local manifest="$dir/$pkg-$hash.manifest"
+    local tmp="$manifest.tmp.$$"
+
+    local base_dir="" host_dir="" staging_dir="" target_dir="" binaries_dir=""
+    local -a deletions=()
+    while [ $# -gt 0 ]; do
+        case "$1" in
+            --base-dir)     base_dir="$2"; shift 2 ;;
+            --host-dir)     host_dir="$2"; shift 2 ;;
+            --staging-dir)  staging_dir="$2"; shift 2 ;;
+            --target-dir)   target_dir="$2"; shift 2 ;;
+            --binaries-dir) binaries_dir="$2"; shift 2 ;;
+            --deletions)    deletions+=("$2"); shift 2 ;;
+            *) echo "ERROR: unknown manifest-publish option: $1" >&2; return 1 ;;
+        esac
+    done
+
+    mkdir -p "$dir"
+    {
+        printf 'sstate-manifest-v2\n'
+        printf 'package %s\n' "$pkg"
+        printf 'hash %s\n' "$hash"
+        printf 'origin-base-dir %s\n' "$base_dir"
+        printf 'origin-host-dir %s\n' "$host_dir"
+        printf 'origin-staging-dir %s\n' "$staging_dir"
+        printf 'origin-target-dir %s\n' "$target_dir"
+        printf 'origin-binaries-dir %s\n' "$binaries_dir"
+    } > "$tmp"
+
+    local phase
+    for phase in $phases; do
+        local file="$dir/$pkg-$hash-$phase.tar.gz"
+        if [ ! -f "$file" ]; then
+            echo "ERROR: missing sstate artifact for phase '$phase': $file" >&2
+            rm -f "$tmp"
+            return 1
+        fi
+        local sha size
+        sha=$(sha256sum -- "$file" | awk '{print $1}')
+        size=$(stat -c %s -- "$file")
+        printf 'phase %s %s %s %s-%s-%s.tar.gz\n' \
+            "$phase" "$sha" "$size" "$pkg" "$hash" "$phase" >> "$tmp"
+    done
+
+    local item del_phase del_file path
+    for item in "${deletions[@]}"; do
+        del_phase="${item%%:*}"
+        del_file="${item#*:}"
+        [ -f "$del_file" ] || continue
+        while IFS= read -r path; do
+            [ -n "$path" ] || continue
+            printf 'deleted %s %s\n' "$del_phase" "$path" >> "$tmp"
+        done < "$del_file"
+    done
+
+    mv -f "$tmp" "$manifest"
+}
+
+sstate_manifest_verify() {
+    local manifest="$1" pkg="$2" hash="$3" phases="$4" dir="$5"
+
+    [ -f "$manifest" ] || return 1
+    grep -qx 'sstate-manifest-v2' "$manifest" || return 1
+    grep -qx "package $pkg" "$manifest" || return 1
+    grep -qx "hash $hash" "$manifest" || return 1
+    grep -q '^origin-base-dir ' "$manifest" || return 1
+    grep -q '^origin-host-dir ' "$manifest" || return 1
+    grep -q '^origin-staging-dir ' "$manifest" || return 1
+    grep -q '^origin-target-dir ' "$manifest" || return 1
+    grep -q '^origin-binaries-dir ' "$manifest" || return 1
+
+    local phase line
+    for phase in $phases; do
+        line=$(awk -v p="$phase" '$1 == "phase" && $2 == p { print; exit }' "$manifest")
+        [ -n "$line" ] || return 1
+        # shellcheck disable=SC2086
+        set -- $line
+        [ "$1" = "phase" ] || return 1
+        [ "$2" = "$phase" ] || return 1
+        [ -n "$3" ] || return 1
+        [ -n "$4" ] || return 1
+        [ "$5" = "$pkg-$hash-$phase.tar.gz" ] || return 1
+        local file="$dir/$5"
+        [ -f "$file" ] || return 1
+        local size
+        size=$(stat -c %s -- "$file")
+        [ "$size" = "$4" ] || return 1
+    done
+    return 0
+}
+
+case "$CMD" in
+
+restore)
+    TARBALL=""
+    DEST=""
+    while [ $# -gt 0 ]; do
+        case "$1" in
+            --tarball) TARBALL="$2"; shift 2 ;;
+            --dest)    DEST="$2"; shift 2 ;;
+            *) echo "ERROR: unknown restore arg: $1" >&2; exit 1 ;;
+        esac
+    done
+    [ -z "$TARBALL" ] && { echo "ERROR: --tarball required" >&2; exit 1; }
+    [ -z "$DEST" ] && { echo "ERROR: --dest required" >&2; exit 1; }
+    sstate_restore "$TARBALL" "$DEST"
+    ;;
+
+capture)
+    FILE_LIST=""
+    OUTPUT=""
+    DEST=""
+    while [ $# -gt 0 ]; do
+        case "$1" in
+            --file-list) FILE_LIST="$2"; shift 2 ;;
+            --output)    OUTPUT="$2"; shift 2 ;;
+            --dest)      DEST="$2"; shift 2 ;;
+            *) echo "ERROR: unknown capture arg: $1" >&2; exit 1 ;;
+        esac
+    done
+    [ -z "$FILE_LIST" ] && { echo "ERROR: --file-list required" >&2; exit 1; }
+    [ -z "$OUTPUT" ] && { echo "ERROR: --output required" >&2; exit 1; }
+    [ -z "$DEST" ] && { echo "ERROR: --dest required" >&2; exit 1; }
+    sstate_capture_filelist "$FILE_LIST" "$OUTPUT" "$DEST"
+    ;;
+
+filelist)
+    TARBALL=""
+    PACKAGE=""
+    OUTPUT=""
+    while [ $# -gt 0 ]; do
+        case "$1" in
+            --tarball) TARBALL="$2"; shift 2 ;;
+            --package) PACKAGE="$2"; shift 2 ;;
+            --output)  OUTPUT="$2"; shift 2 ;;
+            *) echo "ERROR: unknown filelist arg: $1" >&2; exit 1 ;;
+        esac
+    done
+    [ -z "$TARBALL" ] && { echo "ERROR: --tarball required" >&2; exit 1; }
+    [ -z "$PACKAGE" ] && { echo "ERROR: --package required" >&2; exit 1; }
+    [ -z "$OUTPUT" ] && { echo "ERROR: --output required" >&2; exit 1; }
+    sstate_filelist "$TARBALL" "$PACKAGE" "$OUTPUT"
+    ;;
+
+manifest-publish)
+    DIR=""
+    PACKAGE=""
+    HASH=""
+    PHASES=""
+    PUBLISH_OPTS=()
+    while [ $# -gt 0 ]; do
+        case "$1" in
+            --dir)          DIR="$2"; shift 2 ;;
+            --package)      PACKAGE="$2"; shift 2 ;;
+            --hash)         HASH="$2"; shift 2 ;;
+            --phases)       PHASES="$2"; shift 2 ;;
+            --base-dir|--host-dir|--staging-dir|--target-dir|--binaries-dir|--deletions)
+                            PUBLISH_OPTS+=("$1" "$2"); shift 2 ;;
+            *) echo "ERROR: unknown manifest-publish arg: $1" >&2; exit 1 ;;
+        esac
+    done
+    [ -z "$DIR" ] && { echo "ERROR: --dir required" >&2; exit 1; }
+    [ -z "$PACKAGE" ] && { echo "ERROR: --package required" >&2; exit 1; }
+    [ -z "$HASH" ] && { echo "ERROR: --hash required" >&2; exit 1; }
+    if [ ${#PUBLISH_OPTS[@]} -eq 0 ]; then
+        sstate_manifest_publish "$DIR" "$PACKAGE" "$HASH" "$PHASES"
+    else
+        sstate_manifest_publish "$DIR" "$PACKAGE" "$HASH" "$PHASES" \
+            "${PUBLISH_OPTS[@]}"
+    fi
+    ;;
+
+manifest-verify)
+    MANIFEST=""
+    PACKAGE=""
+    HASH=""
+    PHASES=""
+    DIR=""
+    while [ $# -gt 0 ]; do
+        case "$1" in
+            --manifest) MANIFEST="$2"; shift 2 ;;
+            --package)  PACKAGE="$2"; shift 2 ;;
+            --hash)     HASH="$2"; shift 2 ;;
+            --phases)   PHASES="$2"; shift 2 ;;
+            --dir)      DIR="$2"; shift 2 ;;
+            *) echo "ERROR: unknown manifest-verify arg: $1" >&2; exit 1 ;;
+        esac
+    done
+    [ -z "$MANIFEST" ] && { echo "ERROR: --manifest required" >&2; exit 1; }
+    [ -z "$PACKAGE" ] && { echo "ERROR: --package required" >&2; exit 1; }
+    [ -z "$HASH" ] && { echo "ERROR: --hash required" >&2; exit 1; }
+    [ -z "$DIR" ] && { echo "ERROR: --dir required" >&2; exit 1; }
+    sstate_manifest_verify "$MANIFEST" "$PACKAGE" "$HASH" "$PHASES" "$DIR"
+    ;;
+
+*)
+    echo "ERROR: unknown subcommand: $CMD" >&2
+    echo "Usage: $0 {restore|capture|filelist|manifest-publish|manifest-verify}" >&2
+    exit 1
+    ;;
+esac
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
