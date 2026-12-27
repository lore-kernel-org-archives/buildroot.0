Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BF04606A31A
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 14:08:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=f+WSYhTP;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=OSNnk8Fx
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8190040564;
	Sun, 27 Dec 2026 14:08:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mryESNmf3pp1; Sun, 27 Dec 2026 14:08:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 27D654050C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798380494;
	b=k8iPazIp4TJjEGYar3is92UNJXU5lihLoUyzLssNY5oYbWRQECzQzVwHFPi0nOrxkuWR
	 Bo4XO1BV6RGf2ieT/gKivi4Rj6Up3e5K5FkQcvH+QZNhtO0RY/YhgAUU0yFSTNKlNkIPS
	 eCK0GP2Deq3SSQol+r+oh3Qb1daMmWSzgLCf+FqBerPKZOFo0Me6ai13zUgrp/OlMliiq
	 DknrT+KBOmZG+L4SV9LWCqWP8fu32whJ5g4s3lzMF+BDun26+t03KxeVSeAjplG6zHWF5
	 92JcCeZHiKqkYKbyKl7QNP5EnvtvH3NmcWkNL49pZCBGVjuYeNnSAZ6scnW/HXUpaWQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798380494;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=1+6D7Ll8jmTYu3ZYcixt+DYfQYS53hrnJanlWhMgKC0=;
	b=lIJmCSF6mevGg8tOofEFfgdiRQEt7rjz5sSbWQdhwV+0uhFjVQINaHv4pv8Uv16ocCsX
	 T6LvqeGVpsU3qELvlR0lU71ujJyJRLLZSAYrpLSUWQLHGcOO+aeSQ1kb+oK1+E1uYeTpf
	 rIylbWeomviYI9fO71YdZ9/V9/ZGKEapsT1WzO8MBUDXJCHkpHsUPssLDNqcMlmejzNAe
	 0uXVkPcRZGiVF9wgHYkQjjGuRT7IkXqFWUlonlc4EKx1HgmiDBgmBcAREFRv8y68aB2YA
	 MKKIn+6+WLtYKrqpmWPc/TcSzdY3OjRT2dImaXrotwGNV5p+BKxU7uzFXIx9nwYL5tg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798380494;
	bh=1+6D7Ll8jmTYu3ZYcixt+DYfQYS53hrnJanlWhMgKC0=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=f+WSYhTPTCSYgCd9cprer+GwtHx/scOf2EWnMPZewJyuINdWWpvOHrua8eXUJwniU
	 328y12JfbLtQLazRfdt27fx68wdHk6a1JNWoeHlF4XZ8AH1GabpiPRL/xWrW1Z52hL
	 j8S5fmq+3D/SoPz/sm8RUe7nwhRcJOwfWhOE1yR+zcwATswzaPai43MCkgs6FXkbX9
	 RiWCDJw/ibBNfiCcrewmzNJ4lKWacKuSIuUyf/NxTqs1ZDlrwAyr14dM00JmavpuEj
	 vknhJVMueZb0T2Vw1iWGhO08+IwyE6yyQpqJ1TQZXmWDXuKYtDYlUZ+qbIj1K8fU5/
	 zNgTRWWYDc+Hg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 27D654050C;
	Sun, 27 Dec 2026 14:08:14 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 718A5A0F
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:08:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5824F80849
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:08:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id G7HBNaVaDAqJ for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 14:08:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 16B4680848
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::333"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::333; helo=mail-wm1-x333.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=OSNnk8Fx
Received: from mail-wm1-x333.google.com (mail-wm1-x333.google.com
 [IPv6:2a00:1450:4864:20::333])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 16B4680848
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:08:05 +0000 (UTC)
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4bc37c1b6deso41298755e9.3
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 06:08:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798380484; x=1798985284;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=McABJuKkpccFrmvCAmzNNdnvCfI1xLMhSmc1cKwaE8M=;
 b=OSNnk8Fx2YC1ZKTE4B6GSIGtLvmP9AOI+F7IFWibCleHG1/cqKlX9la5nfJYhoZUWo
 7Aa2kUzbvBdHG40b3Yq2ZAgjwbD5gHkPhDtEKuEmmKuCSKcHSikWAA/K/hpgvqV0olJk
 gYtIgXIbE8shqn06MUc2FKwkn07caDI6STM+w=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798380484; x=1798985284;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=McABJuKkpccFrmvCAmzNNdnvCfI1xLMhSmc1cKwaE8M=;
 b=pxqloUiVwwtYSI7Lc70rbw8EwzzfIWZhhHg786emiCGv92tK8CMG4aIZI8nOdZtCtb
 CFyYU9ogq8Rq3PF5TzHsXKBg9YROGiTW2GFTuieN9IMR5ce1fRN4eWtrjQwersaSmVrq
 Ax5qieR/RDhU4gVISrxaCnsn16N3TTfy6VTUtPPOqP+FcPoVXI+HvCpDhvPGnqM/gIQI
 gAXYqYgBHeEuIdj93p/+KEie2vOat9W0larEI+4Rvgxc5aJFZjvZv9I3jF3WbWWQvZHp
 1XjOzXhO9DaIxvfkNJ24wZTxC6yBDOrL7A+3cRBPJAewemMHh25zmWAiYhR58RpcuPGT
 h42w==
X-Gm-Message-State: AB4q+uGUKRioN+vjgWVAd0yqXkF9BR9YRPmqMdnShkY173GDMoldAL6t
 AioKOT8CDfU6XsyCB31zxhtyy3dhasuTJB+tJKxfEYO3i6TFXp2jjpydD6ITJNKyMxeZ0d34xmn
 87Z3IoTo=
X-Gm-Gg: AZFdTZdJ+dGxzdHWFQH3dfJnQkznklseF7rxwfu/Z5nyVmfIFcOc9a9mCdy7xoU3r/2
 MdG5bLC2p9wTAoknUTSibXMO6ShFg+pvzk2G1v/Ai8ODmKHy5MMWpJ2AKM1+ONgFZijMipDno5D
 r9fE8fIU50wgne6zqQyHbtbSSk7smSofhUpTOar/0i6j5DCcsdhfUBN5zvewibH7k+lWr4Ceqpd
 E5WFl5VsP4mXUvZ12Zguj4qnrBKNj1WnXMB8XQoJKdtf3IjqivwjD9s2gWKJYeyPyZhkrREwLJN
 +cD1l2b+EIjJ/S/4aZe//Kgx1IZG46tBVq0A5qtI8M4y9uTG2WRpgjl4CIMmePfa+NGT/ZpSU/n
 fRCe94e51EvMC+DkE96m310Kj1WvsP4Xx2wDwXeEeVu+SWTZkhDQEUFA15H7ZRVyRSWLMdJ2F0n
 qTD/5Uerce6JQEMELe/WPDWOUInjTCAd4goijlzj0ZkRUA6a2fCH3FEBMgriFWFbzvaXqKtKkMw
 8CzXCe5jVyHQN4YZX3bRSkx1wcH21MkXitJHxZwV6fqEBCsHUzgPMsBpXdx6IqYgiUAqqOSPrQc
 oeM+ETnknkWwNGwZ8w0xcU79PbS2yISk2rC2lVuLIVvUiKiFDGPOzSWZVpsoOur65hmrCXDMnbW
 eIIbYjUy+7i8SvGb/xQP9mp62mmf2XYHwDVP6PjW3C1jEHjnjfDi4eVC3E5XCzlzMBk3ALHrd8a
 w=
X-Received: by 2002:a05:600c:4ed3:b0:4bd:c227:dead with SMTP id
 5b1f17b1804b1-4bdcf8c6e60mr298231665e9.15.1798380484143; 
 Sun, 27 Dec 2026 06:08:04 -0800 (PST)
Received: from panicking.amarulasolutions.com
 (mob-31-26-77-233.net.vodafone.it. [31.26.77.233])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb104a20esm539197095e9.11.2026.12.27.06.08.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 06:08:03 -0800 (PST)
From: Michael Trimarchi <michael@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: linux-amarula@amarulasolutions.com, thomas.petazzoni@bootlin.com,
 giulio.benetti@benettiengineering.com,
 Michael Trimarchi <michael@amarulasolutions.com>
Date: Sun, 27 Dec 2026 15:07:30 +0100
Message-ID: <20261227140751.651369-5-michael@amarulasolutions.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261227140751.651369-1-michael@amarulasolutions.com>
References: <20261227140751.651369-1-michael@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 04/24] sstate-cache: add artifact relocation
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
Changes in v2:
- Detect ELF magic with the Bash read builtin instead of head, avoiding
  null-byte warnings on binary files. Suggested by Giulio.
- Optimize relocation: combine origin-path checks into a single grep,
  skip patchelf for ELF files without origin paths, use the Bash -ef
  test instead of readlink -f, and avoid redundant stat/chmod calls
  for writable text files.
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
