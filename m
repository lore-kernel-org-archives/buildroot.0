Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA7CF606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 12:48:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=rMaq0jMt;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=b39BAhKX
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8943A606CC;
	Wed, 30 Dec 2026 12:48:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3MNBgwp6Oqe2; Wed, 30 Dec 2026 12:48:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 878CE606F1
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798634929;
	b=N3YZpwRUyTRRN4TDWjjTl+J0pj4e9Fjh6TiY8SkFU+jCWUo6OcjoighWJCPmD+Q6iMnx
	 4/bZk4cbVghZxn4DTb1JGMiS9aShH0dL2zM5F8+jJ8b8z5jyfFT8dZrHInx3p99zLDopV
	 HswSWcIjG1k67ZrxK6ORvUA3BL1/nrBbsUWerg50DPVESoa8F2ZjtK8oQ1wLqh0BZAB/6
	 vuKd7UhADxW36wMh1HwnaoLEqJkNVn/bWiCYcn0+LHOkVeIpMEllOJ7rzFlUk2wflJf74
	 PF9w2i27dlpD9K4gAOhgUXJcuzBDogbD/gZmmPyxRVaOGCl0ZhaUf1AU1UEEs7xo/hA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798634929;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=CPU1Tu5opTVtU2KuGoCXxfAAFS9dpKtwSyKtewiDBwY=;
	b=TLq7oCDjoUvlEn448mGWtM0e7cOgX8OTKh1aa71iJhcAgBUyBUcQDzzVKTwzDynGG45G
	 APrUieYN8x+Spe1/asb7L+SeBGDO7sJj+g8BK+Al7WBO72m8NQw+CRWcPe027YzvrNGyg
	 YiuTtF1iph0Dl+LSX97eVzk+WvJvHjNur/sHHXCQybesT2JuM1xYQQrVQZcubpy1FZ2y9
	 ag+ouTwLT8G+A3b1PUX52WB4Cqjepo5Vf3SDwjpDtpprQqgkmdKpQXsBcAH8YcUEuYB+x
	 Na3CxuOxcB0cnexITD3AbcrijAjyHc1HpTQtsDpH7TBRtYQxlRhPFjdGCibYWKmS0iA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798634929;
	bh=CPU1Tu5opTVtU2KuGoCXxfAAFS9dpKtwSyKtewiDBwY=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=rMaq0jMtUFCX6NDvQG8xBNt4Yg92l68ykbRQflYBDwXrPp04N+m5KXDQoPl8TtcS6
	 Zg8NdawGk0TirtxPH8Zc2xFQaOfyN3NKjmldFTJZAikm5dvHRGSx6npfup5wbWqbTC
	 ylGpcb6IBGcTDlX0fhWpFEcPzrjWNwnAae8Ut9UJ+z7ARpcVGw/WikeF5lu21u2MXW
	 rqgtKv99D783qnlrVr59myWOlaUNKLRi76JSvgSqlUr9ruXCyGqf5u9dCxvEsC9uNp
	 gqPybztf4FbtiqIK2rQrPsqj10I2GUpEJVepmKacdGgEcn8bERsG34v8Cw+pT8eUtu
	 7MZEU6FIJ2yNQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 878CE606F1;
	Wed, 30 Dec 2026 12:48:49 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 751A91A6
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:48:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 66D814053D
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:48:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MURtwyUVbZdX for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 12:48:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org DBD0A40536
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::331"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::331; helo=mail-wm1-x331.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=b39BAhKX
Received: from mail-wm1-x331.google.com (mail-wm1-x331.google.com
 [IPv6:2a00:1450:4864:20::331])
 by smtp4.osuosl.org (Postfix) with ESMTPS id DBD0A40536
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:48:43 +0000 (UTC)
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-4bce42696e3so65007335e9.0
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 04:48:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798634922; x=1799239722;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7OB5WQKOLdyIZIZ+ln2c/L0quV6HyjG1V7bDa2G4Zi8=;
 b=b39BAhKXzaNI/PL5TaMODq8WtmjxdVp0W7bUvY2ssfOP5a7dnZs3cdS6ysnAb7om+u
 WhzujGiw5DFZy88FhY+M1ucrT3lLt52UI6tVGqqf36Pcu9Hs29LxNpGHaBfHbWrUT63v
 sQ+Bnj1zSSCOaP3nHbd3TrBhb0qibEK7i/j/M=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798634922; x=1799239722;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=7OB5WQKOLdyIZIZ+ln2c/L0quV6HyjG1V7bDa2G4Zi8=;
 b=YYM5rJbdSzfUGWWV4cv4qd7p/balE0TjZMmF4MrBquJnalxiqfXRtDVHJFwdkYSlcg
 dUa5UmZx59NLYcz6UGI15pVhTNno1li8O32+PeU6uFqL9B6AJTuq6WxREIDSzAeV0OF4
 74uQ+R2TaJ91aXLIEmVxw0wXs/iQSOEBVl++0XRTJAugXfgC8O07phATMh158VmeUe0+
 81i2zQCUb/Bfhnww3JIA3ZSQwZHaxux8IYI8WrKrxUOgfeMHKqfMWK/E16uTmvbkRQAM
 NxDZCpUl49+cGmPD2szpmXb3nqcWnKObGB33hDpgcY+58ZaIVqFe1xP1jqFMv6OfL2zX
 0TWg==
X-Gm-Message-State: AB4q+uEWm97oZnsAJmuRXZdZIgEpWmwlemHc5Z1Zk2l2k9Kk5GAJwchU
 v1iQtS8EZkCIf9Y19hIboquTza5btULt+e40iMu1wRPr08cEch1eoS9f/w1kOtJ+Gk1RApPLbPh
 cXgjnS1I=
X-Gm-Gg: AZFdTZdooUSEjb7drpbFE0RYzoSEvTxYDc0sSfEOtpiN8DDZuuC+0Sb9sISWpzVU0zI
 ERFecymUDz/BIA2GyloJaASfYCBdDeNDHmfJXjVnhZzd5w2dVVNEaSwu8aC5jgAgimiAeHj+/Pn
 dTni1uY5CngYSYxfZ1JM3tQoVPPzdbKcxVieFLxIZK4lkiMeGNkbO0FqzivFmaMsGdto4t46dCw
 QAlHY6bLNaVRspUK65W2GdIzpDicQtHR2i/Mq6gphms540J9G2FcImYRd+H/o4l/o+kDPErHefg
 kftqSw0JQKfdHntBRjjHNwSev/QIA6LaEp9dtqeUDi/MIWy0aJ3CPojU4CdxXiESM7nG963GBag
 HMYDAd9ASWysnLTn56nWJk6RcAXT2lmEs5x9VuyZiemhvWiQ33A/5u4ku8rScrq9+V37Hoz9ZHq
 8xE5DBJgc0aL3/vmwPU+mKObVNKLl9zYBmOx8J8m40RDDyV5moLOSMkJss6/fb0mrOSxslR5zpX
 nwgVDEmF3stuDRB+0K3YIJdpJgO4nxog1k+p/QxFYJGGGadvR2nEi6AUUIHdmD3LJy50rd/KgkM
 NbXZfIp+e7nZgApFG3WSy1gEClP+sB90P2+Yi0uzr2PMIc5iMNq0/OC8sR23LMNWZ1TnvBOd5Ln
 KTIdHSmKOe9w+LPpqddGGqA7GfLtYyypEEftUMpzreXhF0fB7JENK1i0tVLCxZMlv/Mpy5byAHA
 E=
X-Received: by 2002:a05:600c:8b41:b0:4bf:379e:e89b with SMTP id
 5b1f17b1804b1-4bf379eeb06mr146799245e9.12.1798634921884; 
 Wed, 30 Dec 2026 04:48:41 -0800 (PST)
Received: from panicking.amarulasolutions.com
 (mob-31-26-90-208.net.vodafone.it. [31.26.90.208])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf2a0125d5sm480272085e9.0.2026.12.30.04.48.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 04:48:41 -0800 (PST)
From: Michael Trimarchi <michael@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: linux-amarula@amarulasolutions.com, thomas.petazzoni@bootlin.com,
 giulio.benetti@benettiengineering.com,
 Michael Trimarchi <michael@amarulasolutions.com>
Date: Wed, 30 Dec 2026 13:48:00 +0100
Message-ID: <20261230124832.885341-3-michael@amarulasolutions.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230124832.885341-1-michael@amarulasolutions.com>
References: <20261230124832.885341-1-michael@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v3 02/29] sstate-cache: add deterministic
 package state signature script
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

Add compute-hash.sh, which computes a canonical SHA256 signature for a
package from its recipe, patches, extra referenced files, a targeted set
of Buildroot configuration values, source tarball or override tree, and
the exact signatures of all recursive dependencies.

The hash inputs use logical paths and content checksums only, so the same
inputs produce the same signature across output directories and build
machines. Dependency signatures are read from a per-build state directory
and missing dependencies are treated as an error.

Assisted-By: LLM
Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
---
 support/scripts/compute-hash.sh | 366 ++++++++++++++++++++++++++++++++
 1 file changed, 366 insertions(+)
 create mode 100755 support/scripts/compute-hash.sh

diff --git a/support/scripts/compute-hash.sh b/support/scripts/compute-hash.sh
new file mode 100755
index 0000000000..a789ee5ec2
--- /dev/null
+++ b/support/scripts/compute-hash.sh
@@ -0,0 +1,366 @@
+#!/usr/bin/env bash
+# Compute a package state signature (SHA256 hash) for sstate-cache.
+#
+# The hash is computed from a canonical, machine-independent description of
+# the package inputs:
+#   - the package recipe (.mk files) and top-level .hash files
+#   - all patches applied to the package
+#   - extra files referenced by the package configuration (kconfig files,
+#     fragments, DTS files, ...)
+#   - a targeted subset of the Buildroot .config (global build settings plus
+#     package-specific options)
+#   - the source tarball, or the content of an override source directory
+#   - the state signatures of the package dependencies
+#
+# Only content hashes and logical (usually repository-relative) file names are
+# written to the hashed stream; absolute build paths are deliberately kept out
+# so that the same inputs produce the same signature on different machines or
+# in different output directories.
+#
+# Usage:
+#   compute-hash.sh --pkg-name <name> --pkg-dir <dir> --config <file> \
+#       --state-dir <dir> --output <file> [--log-dir <dir>] \
+#       [--source <file>] [--override-src <dir>] \
+#       [--patch <file> ...] [--extra-file <file> ...] [--dep <name> ...]
+#
+# Outputs:
+#   - Writes hex hash to --output file (in package build dir)
+#   - Writes hex hash to --state-dir/<pkg-name>.hash (for dependents in this
+#     build)
+#   - If --log-dir is given, writes <pkg-name>-<hash>.log and .hash there
+#   - Echoes hex hash to stdout
+
+set -euo pipefail
+
+SSTATE_HASH_SCHEMA="sstate-hash-v4"
+
+PKG_NAME=""
+PKG_DIR=""
+CONFIG_FILE=""
+STATE_DIR=""
+LOG_DIR=""
+OUTPUT_FILE=""
+SOURCE_FILE=""
+OVERRIDE_SRC=""
+PATCH_FILES=()
+EXTRA_FILES=()
+EXTRA_SOURCES=()
+DEPS=()
+
+# Sorted list of BR2_ config key prefixes that affect binary build output.
+# Only variables matching these prefixes are hashed globally. Package-specific
+# options are added separately based on the package name.
+#
+# Categories:
+#   Architecture:   BR2_ARCH, BR2_ENDIAN, BR2_BINFMT
+#   Compiler:       BR2_GCC_*, BR2_BINUTILS_*, BR2_EXTRA_*_CONFIG_OPTIONS
+#   Toolchain:      BR2_TOOLCHAIN_BUILDROOT_*, BR2_TOOLCHAIN_EXTERNAL_*,
+#                   BR2_TOOLCHAIN_USES_*, BR2_TOOLCHAIN_HEADERS_*,
+#                   BR2_KERNEL_HEADERS_*
+#   Optimization:   BR2_OPTIMIZE_*
+#   PIC/SSP/RELRO:  BR2_PIC_PIE, BR2_SSP_*, BR2_FORTIFY_*, BR2_RELRO_*
+#   Shared/static:  BR2_SHARED_LIBS, BR2_SHARED_STATIC_LIBS, BR2_STATIC_LIBS
+#   Debug/strip:    BR2_ENABLE_DEBUG, BR2_DEBUG_*, BR2_STRIP_*
+#   Init system:    BR2_INIT_* (package install scripts are init-dependent)
+#   Build options:  BR2_REPRODUCIBLE, BR2_PER_PACKAGE_DIRECTORIES,
+#                   BR2_TARGET_OPTIMIZATION
+#   Global patches: BR2_GLOBAL_PATCH_DIR
+#
+# NOTE: the trailing '=' or prefix match ensures we match the resolved value
+# line (e.g. BR2_GCC_VERSION="15.3.0"), not the choice menu entry
+# (BR2_GCC_VERSION_15_X=y).
+CONFIG_KEY_PREFIXES=(
+    "BR2_ARCH="
+    "BR2_ENDIAN="
+    "BR2_BINFMT_"
+    "BR2_GCC_"
+    "BR2_BINUTILS_"
+    "BR2_EXTRA_GCC_CONFIG_OPTIONS="
+    "BR2_EXTRA_BINUTILS_CONFIG_OPTIONS="
+    "BR2_TOOLCHAIN_BUILDROOT_"
+    "BR2_TOOLCHAIN_EXTERNAL_"
+    "BR2_TOOLCHAIN_USES_"
+    "BR2_TOOLCHAIN_HEADERS_"
+    "BR2_KERNEL_HEADERS_"
+    "BR2_OPTIMIZE_"
+    "BR2_PIC_PIE"
+    "BR2_SSP_"
+    "BR2_FORTIFY_"
+    "BR2_RELRO_"
+    "BR2_SHARED_LIBS"
+    "BR2_SHARED_STATIC_LIBS"
+    "BR2_STATIC_LIBS"
+    "BR2_ENABLE_DEBUG"
+    "BR2_DEBUG_"
+    "BR2_STRIP_"
+    "BR2_INIT_"
+    "BR2_REPRODUCIBLE"
+    "BR2_PER_PACKAGE_DIRECTORIES"
+    "BR2_TARGET_OPTIMIZATION="
+    "BR2_GLOBAL_PATCH_DIR="
+)
+
+canonical_path() {
+    local p="$1"
+    p="${p#./}"
+    case "$p" in
+        "$PWD"/*)
+            printf '%s\n' "${p#"$PWD"/}"
+            ;;
+        /*)
+            printf '%s\n' "$(basename "$p")"
+            ;;
+        *)
+            printf '%s\n' "$p"
+            ;;
+    esac
+}
+
+sha256_file() {
+    sha256sum -- "$1" | awk '{print $1}'
+}
+
+escape_ere() {
+    printf '%s' "$1" | sed 's/[][\.^$*+?(){}|]/\\&/g'
+}
+
+hash_tree() {
+    local root="$1" prefix="$2"
+    if [ ! -d "$root" ]; then
+        printf 'missing-dir %s\n' "$prefix" >> "$INPUT_FILE"
+        return
+    fi
+    while IFS= read -r rel; do
+        [ -n "$rel" ] || continue
+        local path="$root/$rel"
+        if [ -L "$path" ]; then
+            printf 'link %s/%s -> %s\n' "$prefix" "$rel" "$(readlink "$path")" >> "$INPUT_FILE"
+        elif [ -f "$path" ]; then
+            printf 'file %s/%s %s\n' "$prefix" "$rel" "$(sha256_file "$path")" >> "$INPUT_FILE"
+        fi
+    done < <(cd "$root" && find . \( -name .git -o -name .svn -o -name .hg \) -prune -o \( -type f -o -type l \) -print | sed 's#^\./##' | LC_ALL=C sort)
+}
+
+# Parse arguments
+while [ $# -gt 0 ]; do
+    case "$1" in
+        --pkg-name)
+            PKG_NAME="$2"; shift 2 ;;
+        --pkg-dir)
+            PKG_DIR="$2"; shift 2 ;;
+        --config)
+            CONFIG_FILE="$2"; shift 2 ;;
+        --state-dir)
+            STATE_DIR="$2"; shift 2 ;;
+        --log-dir|--hash-dir)
+            LOG_DIR="$2"; shift 2 ;;
+        --output)
+            OUTPUT_FILE="$2"; shift 2 ;;
+        --source)
+            SOURCE_FILE="$2"; shift 2 ;;
+        --override-src)
+            OVERRIDE_SRC="$2"; shift 2 ;;
+        --patch)
+            PATCH_FILES+=("$2"); shift 2 ;;
+        --extra-file)
+            EXTRA_FILES+=("$2"); shift 2 ;;
+        --extra-source)
+            EXTRA_SOURCES+=("$2"); shift 2 ;;
+        --dep)
+            DEPS+=("$2"); shift 2 ;;
+        *)
+            echo "ERROR: unknown argument: $1" >&2
+            exit 1 ;;
+    esac
+done
+
+# Validate required arguments
+if [ -z "$PKG_NAME" ] || [ -z "$PKG_DIR" ] || [ -z "$CONFIG_FILE" ] || \
+   [ -z "$STATE_DIR" ] || [ -z "$OUTPUT_FILE" ]; then
+    echo "ERROR: missing required arguments" >&2
+    echo "Usage: $0 --pkg-name <name> --pkg-dir <dir> --config <file> --state-dir <dir> --output <file> [--log-dir <dir>] [--source <file>] [--override-src <dir>] [--patch <file> ...] [--extra-file <file> ...] [--dep <name> ...]" >&2
+    exit 1
+fi
+
+# Create temp directory for intermediate files
+TMPDIR=$(mktemp -d /tmp/compute-hash.XXXXXX)
+trap 'rm -rf "$TMPDIR"' EXIT
+
+# Collect all input data into a single file for hashing
+INPUT_FILE="$TMPDIR/input-data"
+: >"$INPUT_FILE"  # Create/truncate
+
+printf 'schema %s\n' "$SSTATE_HASH_SCHEMA" >> "$INPUT_FILE"
+
+# 1. Recipe: all top-level .mk and .hash files in the package directory
+echo "=== Recipe: .mk/.hash files ===" >> "$INPUT_FILE"
+printf 'section recipe\n' >> "$INPUT_FILE"
+if [ -d "$PKG_DIR" ]; then
+    while IFS= read -r f; do
+        [ -n "$f" ] || continue
+        printf 'file %s %s\n' "$(canonical_path "$f")" "$(sha256_file "$f")" >> "$INPUT_FILE"
+    done < <(find "$PKG_DIR" -maxdepth 1 \( -name '*.mk' -o -name '*.hash' \) -type f | LC_ALL=C sort)
+else
+    printf 'missing_pkg_dir %s\n' "$(canonical_path "$PKG_DIR")" >> "$INPUT_FILE"
+fi
+
+# 2. Patches (sorted for determinism)
+echo "=== Patches ===" >> "$INPUT_FILE"
+printf 'section patches\n' >> "$INPUT_FILE"
+if [ ${#PATCH_FILES[@]} -gt 0 ]; then
+    while IFS= read -r patch; do
+        [ -n "$patch" ] || continue
+        logical="$(canonical_path "$patch")"
+        if [ -f "$patch" ]; then
+            printf 'patch %s %s\n' "$logical" "$(sha256_file "$patch")" >> "$INPUT_FILE"
+        elif [ -L "$patch" ]; then
+            printf 'patch-link %s -> %s\n' "$logical" "$(readlink "$patch")" >> "$INPUT_FILE"
+        else
+            printf 'patch-missing %s\n' "$logical" >> "$INPUT_FILE"
+        fi
+    done < <(printf '%s\n' "${PATCH_FILES[@]}" | LC_ALL=C sort)
+fi
+
+# 3. Extra files referenced by the package configuration
+#    (kconfig file/fragments, DTS files, board config, ...)
+echo "=== Extra files ===" >> "$INPUT_FILE"
+printf 'section extra-files\n' >> "$INPUT_FILE"
+if [ ${#EXTRA_FILES[@]} -gt 0 ]; then
+    while IFS= read -r extra; do
+        [ -n "$extra" ] || continue
+        logical="$(canonical_path "$extra")"
+        if [ -d "$extra" ]; then
+            hash_tree "$extra" "$logical"
+        elif [ -L "$extra" ]; then
+            printf 'link %s -> %s\n' "$logical" "$(readlink "$extra")" >> "$INPUT_FILE"
+        elif [ -f "$extra" ]; then
+            printf 'file %s %s\n' "$logical" "$(sha256_file "$extra")" >> "$INPUT_FILE"
+        else
+            printf 'missing %s\n' "$logical" >> "$INPUT_FILE"
+        fi
+    done < <(printf '%s\n' "${EXTRA_FILES[@]}" | LC_ALL=C sort)
+fi
+
+# 4. Hash targeted Buildroot config variables (global + package-specific).
+#    This is a targeted subset rather than the entire .config, so that
+#    adding or removing unrelated packages does not invalidate the cache.
+echo "=== Buildroot config (targeted) ===" >> "$INPUT_FILE"
+printf 'section config\n' >> "$INPUT_FILE"
+if [ -f "$CONFIG_FILE" ]; then
+    PATTERNS=()
+    for prefix in "${CONFIG_KEY_PREFIXES[@]}"; do
+        PATTERNS+=("$(escape_ere "$prefix")")
+    done
+
+    # Add package-specific config variables. Config keys are matched at
+    # underscore boundaries so e.g. package "acl" matches BR2_PACKAGE_ACL and
+    # BR2_PACKAGE_ACL_FOO, but not BR2_PACKAGE_LIBACL.
+    RAWNAME="${PKG_NAME#host-}"
+    TOKEN="$(printf '%s' "$RAWNAME" | tr '[:lower:]' '[:upper:]' | sed 's/[^A-Z0-9]/_/g')"
+    if [ -n "$TOKEN" ]; then
+        PATTERNS+=("BR2_[A-Z0-9_]*_${TOKEN}(_|=)")
+        PATTERNS+=("BR2_${TOKEN}(_|=)")
+    fi
+
+    GREP_PATTERN="^("
+    first=1
+    for pattern in "${PATTERNS[@]}"; do
+        if [ "$first" -eq 1 ]; then
+            GREP_PATTERN="${GREP_PATTERN}${pattern}"
+            first=0
+        else
+            GREP_PATTERN="${GREP_PATTERN}|${pattern}"
+        fi
+    done
+    GREP_PATTERN="${GREP_PATTERN})"
+
+    if ! { grep -E "$GREP_PATTERN" "$CONFIG_FILE" || true; } | LC_ALL=C sort -u > "$TMPDIR/config-filtered"; then
+        echo "ERROR: failed to filter config variables" >&2
+        exit 1
+    fi
+    if [ -s "$TMPDIR/config-filtered" ]; then
+        cat "$TMPDIR/config-filtered" >> "$INPUT_FILE"
+        echo "  ($(wc -l < "$TMPDIR/config-filtered") config variables)" >> "$INPUT_FILE"
+    else
+        echo "EMPTY_TARGETED_CONFIG" >> "$INPUT_FILE"
+    fi
+else
+    echo "WARNING: config file not found: $CONFIG_FILE" >&2
+    echo "NO_CONFIG" >> "$INPUT_FILE"
+fi
+
+# 5. Source: main tarball, additional source files, or override source tree
+echo "=== Source ===" >> "$INPUT_FILE"
+printf 'section source\n' >> "$INPUT_FILE"
+if [ -n "$SOURCE_FILE" ]; then
+    if [ -f "$SOURCE_FILE" ]; then
+        printf 'source %s %s\n' "$(basename "$SOURCE_FILE")" "$(sha256_file "$SOURCE_FILE")" >> "$INPUT_FILE"
+    else
+        printf 'source-missing %s\n' "$(basename "$SOURCE_FILE")" >> "$INPUT_FILE"
+    fi
+fi
+if [ ${#EXTRA_SOURCES[@]} -gt 0 ]; then
+    while IFS= read -r extra; do
+        [ -n "$extra" ] || continue
+        if [ -f "$extra" ]; then
+            printf 'extra-source %s %s\n' "$(basename "$extra")" "$(sha256_file "$extra")" >> "$INPUT_FILE"
+        elif [ -L "$extra" ]; then
+            printf 'extra-source-link %s -> %s\n' "$(basename "$extra")" "$(readlink "$extra")" >> "$INPUT_FILE"
+        else
+            printf 'extra-source-missing %s\n' "$(basename "$extra")" >> "$INPUT_FILE"
+        fi
+    done < <(printf '%s\n' "${EXTRA_SOURCES[@]}" | LC_ALL=C sort)
+fi
+if [ -n "$OVERRIDE_SRC" ]; then
+    hash_tree "$OVERRIDE_SRC" "@OVERRIDE_SRC@"
+fi
+if [ -z "$SOURCE_FILE" ] && [ ${#EXTRA_SOURCES[@]} -eq 0 ] && [ -z "$OVERRIDE_SRC" ]; then
+    printf 'NO_SOURCE\n' >> "$INPUT_FILE"
+fi
+
+# 6. Dependency states (cascading invalidation). Dependencies are looked up in
+#    the per-build state directory and must have been hashed already
+#    (pkg-generic orders the dependency hash steps before this one).
+echo "=== Dependencies ===" >> "$INPUT_FILE"
+printf 'section deps\n' >> "$INPUT_FILE"
+if [ ${#DEPS[@]} -gt 0 ]; then
+    while IFS= read -r dep; do
+        [ -n "$dep" ] || continue
+        dep_file="$STATE_DIR/${dep}.hash"
+        if [ ! -f "$dep_file" ]; then
+            echo "ERROR: state hash for dependency '$dep' not found: $dep_file" >&2
+            echo "ERROR: dependencies must be hashed before '$PKG_NAME'" >&2
+            exit 1
+        fi
+        dep_hash="$(tr -d '[:space:]' < "$dep_file")"
+        if ! [[ "$dep_hash" =~ ^[0-9a-f]{64}$ ]]; then
+            echo "ERROR: invalid state hash for dependency '$dep' in $dep_file" >&2
+            exit 1
+        fi
+        printf 'dep %s %s\n' "$dep" "$dep_hash" >> "$INPUT_FILE"
+    done < <(printf '%s\n' "${DEPS[@]}" | LC_ALL=C sort -u)
+else
+    printf 'NO_DEPENDENCIES\n' >> "$INPUT_FILE"
+fi
+
+# Compute final SHA256 hash
+FINAL_HASH=$(sha256sum "$INPUT_FILE" | awk '{print $1}')
+
+# Write hash to output file (atomic: write to tmp, then rename)
+mkdir -p "$(dirname "$OUTPUT_FILE")" "$STATE_DIR"
+printf '%s\n' "$FINAL_HASH" > "${OUTPUT_FILE}.tmp.$$"
+mv -f "${OUTPUT_FILE}.tmp.$$" "$OUTPUT_FILE"
+
+# Save per-build dependency state (atomic)
+printf '%s\n' "$FINAL_HASH" > "${STATE_DIR}/${PKG_NAME}.hash.tmp.$$"
+mv -f "${STATE_DIR}/${PKG_NAME}.hash.tmp.$$" "${STATE_DIR}/${PKG_NAME}.hash"
+
+# Save debug log and record in the shared cache hash directory
+if [ -n "$LOG_DIR" ]; then
+    mkdir -p "$LOG_DIR"
+    cp "$INPUT_FILE" "${LOG_DIR}/${PKG_NAME}-${FINAL_HASH}.log"
+    printf '%s\n' "$FINAL_HASH" > "${LOG_DIR}/${PKG_NAME}-${FINAL_HASH}.hash.tmp.$$"
+    mv -f "${LOG_DIR}/${PKG_NAME}-${FINAL_HASH}.hash.tmp.$$" "${LOG_DIR}/${PKG_NAME}-${FINAL_HASH}.hash"
+fi
+
+echo "$FINAL_HASH"
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
