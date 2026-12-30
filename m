Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D175A606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 12:48:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=BgSNG8+x;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=gVcJUN3f
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 97C73606A6;
	Wed, 30 Dec 2026 12:48:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0920z_-jQiQz; Wed, 30 Dec 2026 12:48:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org EEB08606E6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798634932;
	b=o1w2dOxq/xRqOcbyXHRUbRDmW+8Z1xOSTGs3ZoUbr9ZQ2JquO+q5afW+Rthwjm55koFh
	 Wj+WesZiG/9WdmQyLCe+QtC5IMsJpUFKdOyzSrRv4XDnE6xwE50RLUFZCiOn7I9d4D1Q3
	 8Bax0SOa0iYjtDY8U7qgqbqo0Ax3KAIFVctRvhvk9RvrMnETwTGbIDLvXqos6bkyJuJBl
	 Yab1OsbYB1h1PyEDKfgS2hJ+x2cXd568Oa9LDFtusCRDvzJCKO7Se7+l0xPeGF6L2o3A3
	 HfeAD6qD96YgIlt88FX6PMKWf8G7RoSOK205oOsnQYSyZ8KBHE7SNZ8UuTapb6/xprA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798634932;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=5b/TV5pvTM9JXaHZJ0YZ5kFKfISJyKTudh7ygGQHuBw=;
	b=ltSyqh14ITJjVMLNaUj30aeyz1GmdOpnRRQQePjC/rYTa6A3RSlhTj6VPIbuaxmY/tJx
	 c+S0dyvTRHm99peT/BkR98y2pzHbbZgYEX4vafx4K3yeRblPFBxnhvm1fzigKI42XXD/Y
	 fxEI1F+JXLVFcW/XrRFsTgFmV0GYUhIVKzLxYzf5L3iA20U3koheGV25dKdW2nwFGuFeP
	 e5ajW6aQa57PuwwNKJWQpk/VS9fNbJ/k4PXYoYXfuTyGEq7AMzM/ck2HwKeR3/Pf9OxHK
	 u8Rwo2PfVTsJxlRuDqDNQ9pb9o4dIVonPIuvxZ2kdbaZZoRoIKrUoig8HOZxO3WUfow==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798634932;
	bh=5b/TV5pvTM9JXaHZJ0YZ5kFKfISJyKTudh7ygGQHuBw=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BgSNG8+xQ3EKgHeehhKIzlt1thvgxmFG0OhUVOg5ZkPKD2gVPY86+n9bJfEq8icIp
	 EGHtpQ1Ubr4/+mgU39ZNLmi3N6U2p6eOSlB/hDsDngTRVMOMS5DlDdQOFBddzMhLHJ
	 G8wvvdG6vBpGPQWZ2RjdXXBNFWhLPUtUHZj+vvEbSlZ4eYKwwLloegpxAAth17OPCD
	 kpQBdtUv21Htw+nzvDqTTuojupunoNe5TF+sy7tiV4jnTS5wZLEQLxA5Doi7eB9jyT
	 d+fR/FZk8decqyEOZZv5aD2sN15JQVFaUdTWvUgzRkFetFW7QvXmKe6aGpTnC6HEiN
	 eTAhaUee/tOzw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id EEB08606E6;
	Wed, 30 Dec 2026 12:48:51 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id A28F591C
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:48:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 88BC34015C
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:48:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id s4R7gpeuOfcQ for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 12:48:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 2AEFC400AF
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::436"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::436; helo=mail-wr1-x436.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=gVcJUN3f
Received: from mail-wr1-x436.google.com (mail-wr1-x436.google.com
 [IPv6:2a00:1450:4864:20::436])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 2AEFC400AF
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:48:47 +0000 (UTC)
Received: by mail-wr1-x436.google.com with SMTP id
 ffacd0b85a97d-4f16f23042fso1468510f8f.0
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 04:48:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798634926; x=1799239726;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+HXVu1QJk0FRLdzuy487392oZeq77dzS0VWFz0KNHHQ=;
 b=gVcJUN3fuGBH8kcWrpy8yRwv7rOTWNbCBR1zEXazDffNxy73NczLrk1Pc5xnkdT8Ot
 Rr9geGeYYQtdsEXWH1yQrl/J7vr83kWIokZ6VgR2K7LdL4liuVGbJRrU/3ofn7y7oA0p
 NlCapicS3Lz9f3uB+eYzL2OUOVXE0DZOQejMY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798634926; x=1799239726;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=+HXVu1QJk0FRLdzuy487392oZeq77dzS0VWFz0KNHHQ=;
 b=o9oXAIq8bLfmT0J+seWd/xmKEEUKqFWGpcn6ZD/1H0Xiv9KNyHwVOjttIfkKCdp34W
 Jal9mSuTs8zSBGwWhO5cnjcI8pGrEhH0Nu1hc9OpMskro4gamKF5kDogYmz8Ih1slg0Z
 jPdsGj+BZ2MWRbLanXsZ8jZ02aOJqUelAUWRjs9mNrvtNHVHhCc9t3RlJ9YaA0DPmr68
 GXq0We9FTXCfukSbYnuVa+STHXLTIE4qIIFtytXbIjzgwOGAYGRcE0BtVGxqc52vug8u
 4ohSJEXRmkHpV6K4EFuq39jlnZNp4NBCbP+9kayjHZKZtiz0ZT0cGW4P424R5h79XNz+
 vfzQ==
X-Gm-Message-State: AB4q+uFNZS9PD2UN2EhY2IXurqB7EFK1KtOU1kZmFCR20WQ85w4r63JF
 t6o2n0iZrDEPM2FXIlsUZrd113owSgI5nUq//VJo/90OxmupYa28Lldq+cFy6KWSzpcqZCZWy1n
 GtvQcvFc=
X-Gm-Gg: AZFdTZfmgSphdJkMJT2CBM1Dfdbqd6ggT0COb8Y0+yw8aFOGHfn2iArNJftbrcX+zdF
 AF5m437ikmyZI+8c5S5UejgcUhguryyGjXO9ewcQJvc8JxWOy2eQEUF+ZE1GDdcQhEM+dQ1NFso
 zysN8dF0gflnyaYhoY60j72OhQ0IAFSPotQEase/mLUBDjhMmzIgtRRBm/eGMKjXmEt4rvWUJAf
 3h+X4CyP8o56ANVjUPPdTzJHaLZ7aLTisU0SzSKXyHmfsSDc4EEyzwwpZqT65ksobTt7TgbOEex
 76+LNHO0p+x8wNy0bMiOJMF293okZJTcuviHZCfRLQVWir5YsjP2NkfadSINsnU/T6I6lcjztGA
 i5X8DQI7FgLe5b5tNIquGLlS8AMj/6jDeCcwlm/j/jzNYGV7iLbyTGbhyfR8vdp7Rm5d72SbWaT
 Zn2c5nkssk+ISLutpi/8yj6AT1cmcbe19beHWRLoA6vYF5XXgIOVptD044p1DoLoWuYlW8+Dcra
 YzFpl4cioX4iCGhRQiYn/FNkjVWqLpMzINCRHVtVKb02OgjNbADtA56O9y8qHbjZT0U8Guzqezw
 Pgt4y0TS6D9pXhlQU3x80xCFFOFsvebiWtXa2ZHOzmGTpabWXHpxGlif7tvG32QLW8t5+rPlGhx
 Gj7n9+ZBDc+u173opMAL0Ix8dugbUBz8Yo0orcHd+rCJz/DIXGJVhJyo+yCUrZVVFO/qqXzaH9L
 M=
X-Received: by 2002:a05:600c:4747:b0:4bd:8348:62ab with SMTP id
 5b1f17b1804b1-4bdcf8c089emr423428875e9.34.1798634925777; 
 Wed, 30 Dec 2026 04:48:45 -0800 (PST)
Received: from panicking.amarulasolutions.com
 (mob-31-26-90-208.net.vodafone.it. [31.26.90.208])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf2a0125d5sm480272085e9.0.2026.12.30.04.48.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 04:48:45 -0800 (PST)
From: Michael Trimarchi <michael@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: linux-amarula@amarulasolutions.com, thomas.petazzoni@bootlin.com,
 giulio.benetti@benettiengineering.com,
 Michael Trimarchi <michael@amarulasolutions.com>
Date: Wed, 30 Dec 2026 13:48:02 +0100
Message-ID: <20261230124832.885341-5-michael@amarulasolutions.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230124832.885341-1-michael@amarulasolutions.com>
References: <20261230124832.885341-1-michael@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v3 04/29] sstate-cache: add artifact relocation
 helper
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

Add sstate-relocate.sh to move restored files from the manifest's origin
output directory to the current output directory. It rewrites origin
paths in text files, adjusts ELF RPATH/RUNPATH with patchelf, and
rewrites absolute symbolic links that point under an origin directory.
Same-output restores return immediately.

Assisted-By: LLM
Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
---
 support/scripts/sstate-relocate.sh | 314 +++++++++++++++++++++++++++++
 1 file changed, 314 insertions(+)
 create mode 100755 support/scripts/sstate-relocate.sh

diff --git a/support/scripts/sstate-relocate.sh b/support/scripts/sstate-relocate.sh
new file mode 100755
index 0000000000..01367b5c71
--- /dev/null
+++ b/support/scripts/sstate-relocate.sh
@@ -0,0 +1,314 @@
+#!/usr/bin/env bash
+# Relocate restored sstate artifacts from their original build directory to
+# the current one.
+#
+# For every file listed in the restored phase artifacts:
+#   - ELF files have their RPATH/RUNPATH rewritten using the origin paths
+#     recorded in the manifest and then sanitised with patchelf
+#     (host: $ORIGIN-relative, staging/target: sanitised relative to root)
+#   - text files containing an origin path have it replaced in place
+#   - absolute symlinks pointing under an origin directory are rewritten to
+#     point under the corresponding new directory (relative symlinks are kept)
+#
+# When all origin paths match the current paths (warm hit in the same output
+# directory) the script returns immediately without touching anything.
+#
+# Usage:
+#   sstate-relocate.sh --manifest <file> \
+#       --new-base-dir <dir> --new-host-dir <dir> --new-staging-dir <dir> \
+#       --new-target-dir <dir> --new-binaries-dir <dir> \
+#       [--patchelf <file>]
+
+set -euo pipefail
+
+MANIFEST=""
+NEW_BASE_DIR=""
+NEW_HOST_DIR=""
+NEW_STAGING_DIR=""
+NEW_TARGET_DIR=""
+NEW_BINARIES_DIR=""
+PATCHELF=""
+
+while [ $# -gt 0 ]; do
+    case "$1" in
+        --manifest)         MANIFEST="$2"; shift 2 ;;
+        --new-base-dir)     NEW_BASE_DIR="$2"; shift 2 ;;
+        --new-host-dir)     NEW_HOST_DIR="$2"; shift 2 ;;
+        --new-staging-dir)  NEW_STAGING_DIR="$2"; shift 2 ;;
+        --new-target-dir)   NEW_TARGET_DIR="$2"; shift 2 ;;
+        --new-binaries-dir) NEW_BINARIES_DIR="$2"; shift 2 ;;
+        --patchelf)         PATCHELF="$2"; shift 2 ;;
+        *)
+            echo "ERROR: unknown sstate-relocate argument: $1" >&2
+            exit 1
+            ;;
+    esac
+done
+
+if [ -z "$MANIFEST" ] || [ -z "$NEW_BASE_DIR" ] || [ -z "$NEW_HOST_DIR" ] || \
+   [ -z "$NEW_STAGING_DIR" ] || [ -z "$NEW_TARGET_DIR" ] || \
+   [ -z "$NEW_BINARIES_DIR" ]; then
+    echo "ERROR: sstate-relocate: missing required argument" >&2
+    exit 1
+fi
+
+if [ ! -f "$MANIFEST" ]; then
+    echo "ERROR: sstate-relocate: manifest not found: $MANIFEST" >&2
+    exit 1
+fi
+
+: "${PATCHELF:=${NEW_HOST_DIR}/bin/patchelf}"
+
+read_origin() {
+    awk -v key="$1" 'index($0, key " ") == 1 {
+        print substr($0, length(key) + 2); exit
+    }' "$MANIFEST"
+}
+
+OLD_BASE_DIR=$(read_origin origin-base-dir)
+OLD_HOST_DIR=$(read_origin origin-host-dir)
+OLD_STAGING_DIR=$(read_origin origin-staging-dir)
+OLD_TARGET_DIR=$(read_origin origin-target-dir)
+OLD_BINARIES_DIR=$(read_origin origin-binaries-dir)
+
+if [ -z "$OLD_BASE_DIR" ] || [ -z "$OLD_HOST_DIR" ] || \
+   [ -z "$OLD_STAGING_DIR" ] || [ -z "$OLD_TARGET_DIR" ] || \
+   [ -z "$OLD_BINARIES_DIR" ]; then
+    echo "ERROR: sstate-relocate: manifest lacks origin paths: $MANIFEST" >&2
+    exit 1
+fi
+
+# Same output directory: nothing to relocate.
+if [ "$OLD_BASE_DIR" = "$NEW_BASE_DIR" ] && \
+   [ "$OLD_HOST_DIR" = "$NEW_HOST_DIR" ] && \
+   [ "$OLD_STAGING_DIR" = "$NEW_STAGING_DIR" ] && \
+   [ "$OLD_TARGET_DIR" = "$NEW_TARGET_DIR" ] && \
+   [ "$OLD_BINARIES_DIR" = "$NEW_BINARIES_DIR" ]; then
+    exit 0
+fi
+
+declare -a MAP_OLD=()
+declare -a MAP_NEW=()
+
+add_mapping() {
+    local old="$1" new="$2"
+    [ -n "$old" ] && [ -n "$new" ] && [ "$old" != "$new" ] || return 0
+    MAP_OLD+=("$old")
+    MAP_NEW+=("$new")
+}
+
+add_mapping "$OLD_STAGING_DIR" "$NEW_STAGING_DIR"
+add_mapping "$OLD_HOST_DIR" "$NEW_HOST_DIR"
+add_mapping "$OLD_TARGET_DIR" "$NEW_TARGET_DIR"
+add_mapping "$OLD_BINARIES_DIR" "$NEW_BINARIES_DIR"
+add_mapping "$OLD_BASE_DIR" "$NEW_BASE_DIR"
+
+# Sort mappings longest-old-first so nested paths (e.g. staging under host
+# under base) are replaced before their parents.
+declare -a SORTED_OLD=()
+declare -a SORTED_NEW=()
+if [ ${#MAP_OLD[@]} -gt 0 ]; then
+    while IFS=$'\t' read -r old new; do
+        [ -n "$old" ] || continue
+        SORTED_OLD+=("$old")
+        SORTED_NEW+=("$new")
+    done < <(
+        for i in "${!MAP_OLD[@]}"; do
+            printf '%d\t%s\t%s\n' "${#MAP_OLD[$i]}" "${MAP_OLD[$i]}" "${MAP_NEW[$i]}"
+        done | LC_ALL=C sort -t $'\t' -k1,1nr | cut -f2-
+    )
+fi
+
+if [ ${#SORTED_OLD[@]} -eq 0 ]; then
+    exit 0
+fi
+
+replace_paths() {
+    local value="$1" i
+    for i in "${!SORTED_OLD[@]}"; do
+        value="${value//"${SORTED_OLD[$i]}"/"${SORTED_NEW[$i]}"}"
+    done
+    printf '%s' "$value"
+}
+
+escape_sed() {
+    printf '%s' "$1" | sed 's/[\\&|]/\\&/g'
+}
+
+declare -a SED_ARGS=()
+declare -a OLD_PATH_GREP_ARGS=()
+for i in "${!SORTED_OLD[@]}"; do
+    SED_ARGS+=(-e "s|$(escape_sed "${SORTED_OLD[$i]}")|$(escape_sed "${SORTED_NEW[$i]}")|g")
+    OLD_PATH_GREP_ARGS+=(-e "${SORTED_OLD[$i]}")
+done
+
+is_elf() {
+    local magic
+    LC_ALL=C IFS= read -r -d '' -n 4 magic < "$1" || return 1
+    [ "$magic" = $'\x7fELF' ]
+}
+
+file_has_old_path() {
+    local path="$1"
+    LC_ALL=C grep -IqF "${OLD_PATH_GREP_ARGS[@]}" -- "$path" 2>/dev/null
+}
+
+elf_has_old_path() {
+    local path="$1"
+    LC_ALL=C grep -aqF "${OLD_PATH_GREP_ARGS[@]}" -- "$path" 2>/dev/null
+}
+
+process_text_file() {
+    local path="$1"
+
+    file_has_old_path "$path" || return 0
+
+    # GNU sed -i preserves file modes and can replace read-only files when
+    # their directory is writable. Only touch permissions when the file is
+    # not writable, avoiding three process spawns for the common case.
+    local mode=""
+    if [ ! -w "$path" ]; then
+        mode=$(stat -c %a -- "$path") || return 1
+        chmod u+w -- "$path" || return 1
+    fi
+    if ! sed -i "${SED_ARGS[@]}" "$path"; then
+        [ -z "$mode" ] || chmod "$mode" -- "$path"
+        return 1
+    fi
+    [ -z "$mode" ] || chmod "$mode" -- "$path"
+}
+
+process_elf_file() {
+    local phase="$1" path="$2"
+
+    case "$phase" in
+        host|staging|target) ;;
+        *) return 0 ;;
+    esac
+
+    # Avoid spawning patchelf for ELF files that cannot reference an origin
+    # path (the vast majority of restored binaries).
+    elf_has_old_path "$path" || return 0
+
+    local patchelf_bin="$PATCHELF"
+    local tmp_patchelf=""
+    if [ -n "$PATCHELF" ] && [ "$path" -ef "$PATCHELF" ]; then
+        # patchelf is about to be rewritten: use a temporary copy as the tool
+        # so that the executable being run is not modified in place.
+        tmp_patchelf=$(mktemp /tmp/sstate-patchelf.XXXXXX)
+        cp -- "$PATCHELF" "$tmp_patchelf"
+        chmod u+x -- "$tmp_patchelf"
+        patchelf_bin="$tmp_patchelf"
+    fi
+
+    local rc=0
+    if [ ! -x "$patchelf_bin" ]; then
+        echo "ERROR: sstate-relocate: patchelf not executable: $patchelf_bin" >&2
+        rc=1
+    else
+        local rpath=""
+        if rpath=$("$patchelf_bin" --print-rpath "$path" 2>/dev/null) && \
+           [ -n "$rpath" ]; then
+            local new_rpath
+            new_rpath=$(replace_paths "$rpath")
+            if [ "$new_rpath" != "$rpath" ]; then
+                local mode
+                mode=$(stat -c %a -- "$path")
+                chmod u+w -- "$path"
+                if "$patchelf_bin" --set-rpath "$new_rpath" "$path"; then
+                    case "$phase" in
+                        host)
+                            "$patchelf_bin" --make-rpath-relative "$NEW_HOST_DIR" \
+                                --relative-to-file "$path" || rc=1
+                            ;;
+                        staging)
+                            "$patchelf_bin" --make-rpath-relative "$NEW_STAGING_DIR" \
+                                --no-standard-lib-dirs "$path" || rc=1
+                            ;;
+                        target)
+                            "$patchelf_bin" --make-rpath-relative "$NEW_TARGET_DIR" \
+                                --no-standard-lib-dirs "$path" || rc=1
+                            ;;
+                    esac
+                else
+                    rc=1
+                fi
+                chmod "$mode" -- "$path"
+            fi
+        fi
+    fi
+
+    [ -z "$tmp_patchelf" ] || rm -f -- "$tmp_patchelf"
+    return $rc
+}
+
+process_symlink() {
+    local path="$1"
+    local target new_target
+
+    target=$(readlink -- "$path") || return 1
+    case "$target" in
+        /*) ;;
+        *) return 0 ;;
+    esac
+
+    new_target=$(replace_paths "$target")
+    if [ "$new_target" != "$target" ]; then
+        ln -sfn -- "$new_target" "$path" || return 1
+    fi
+    return 0
+}
+
+process_file() {
+    local phase="$1" dest="$2" rel="$3"
+    local path="$dest/$rel"
+
+    if [ -L "$path" ]; then
+        process_symlink "$path"
+        return 0
+    fi
+    [ -f "$path" ] || return 0
+
+    if is_elf "$path"; then
+        process_elf_file "$phase" "$path"
+    else
+        process_text_file "$path"
+    fi
+}
+
+CACHE_DIR=$(cd "$(dirname "$MANIFEST")" && pwd)
+TMP_LIST=$(mktemp /tmp/sstate-relocate.XXXXXX)
+# shellcheck disable=SC2064
+trap 'rm -f "$TMP_LIST"' EXIT
+
+while IFS= read -r line; do
+    case "$line" in
+        "phase "*) ;;
+        *) continue ;;
+    esac
+    read -r _tag phase _sha _size filename <<< "$line"
+    case "$phase" in
+        host)     dest="$NEW_HOST_DIR" ;;
+        staging)  dest="$NEW_STAGING_DIR" ;;
+        target)   dest="$NEW_TARGET_DIR" ;;
+        images)   dest="$NEW_BINARIES_DIR" ;;
+        *) continue ;;
+    esac
+    tarball="$CACHE_DIR/$filename"
+    if [ ! -f "$tarball" ]; then
+        echo "ERROR: sstate-relocate: missing artifact: $tarball" >&2
+        exit 1
+    fi
+    if ! tar tzf "$tarball" > "$TMP_LIST"; then
+        echo "ERROR: sstate-relocate: cannot list artifact: $tarball" >&2
+        exit 1
+    fi
+    while IFS= read -r entry; do
+        [ -n "$entry" ] || continue
+        rel="${entry#./}"
+        case "$rel" in
+            ""|/*|*..*) continue ;;
+        esac
+        process_file "$phase" "$dest" "$rel"
+    done < "$TMP_LIST"
+done < "$MANIFEST"
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
