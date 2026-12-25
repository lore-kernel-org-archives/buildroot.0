Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF103606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 17:34:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Gj521wIc;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=ovWu3v2i
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 005AB60659;
	Fri, 25 Dec 2026 17:34:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ksbz4y0rlUuI; Fri, 25 Dec 2026 17:34:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org E26EB606EB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798220064;
	b=WHsz8pAo3zmOBXMV4e0BUqJwRNQ792QfUCnQFXZqutHTYSWfdWxydb4E3UgtiMokI5k5
	 RJflucVLpS2mxblVAIHtcvCSYkA8UFGFzM95OUYJxpTg64eB5i0o/RADwAz3tOTWtAnbN
	 Q/dJCToGYTRU/dy5I6tpGX5MOIjkIc3jcqPB7begL7GnusImgi2cCNNjC8K3rtqH9mLM1
	 wgxS6SmfjW4GjF4KhXddFj01lD10tJH6DQuuWBf3fo7nkc+2yiitBkTzQznzEmPmR3C5O
	 SkPsyi3ipzi9TPfQdF9t7F6kQVkCYdl+OMci145WhPrfHRuz4kwcvno13KMP6176gzQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798220064;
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
	b=E+ZOXhfIqyBwpNFRiSkvpTJezYiXNVDiJup3r4DXBEZkuoNjj9gfpVCLujAn7Qp3jMXC
	 zHYIV0E70abQoVd1Aqte4hXzt3DvrUExBLTg6tMd/r1wa1zUB6bXE3gLmAGtH6Ygf3+Zp
	 CgWftlG9QxdAJ33MZ9wF4EB3i5W53tawv2l70kNXPuNrdE5cWxwad4MRo1FiKslJipCeR
	 UEQoIZ9Wbdjmryl86PmvOLd4f1oryFGGIYGBlBEmpy8BIqmohKwtqXs5tQER9YesbkFul
	 HOoQ7QATCBxY6ym0SWpobiOjoN9+2/sO5EYSLHf6ECiA+fWOwVuehCQoChzhVcLqjKQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798220064;
	bh=CPU1Tu5opTVtU2KuGoCXxfAAFS9dpKtwSyKtewiDBwY=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Gj521wIcbVwZob4ylTwfnPbjTvOwL5TVBl4n4fWtuXoFUA3I77obvpJBBF4/hapD0
	 exFUGgiGsPLR3tqLihY5OUP0fKvcjpqcJUucWJNKKoEqtavqhNt9E5cW1TXDJnNja3
	 Z5ims5oiQw4SG7X9jBiMUR7nEidya31Ovm7aA6scNLapstZlOzT+SG9kuXQVnDyXTM
	 B2jLVGTvTOlLokOWawCF+dqbQlrwPIROxRHmRQ6y2/igpdnlEBlXcxfeVSYTx5vvAK
	 8LXNXAKOElOX83Kj67B70nyU0OYHF8uJOjPpSSbdpN4BurLgo5cyc23db6Cd/g7nV3
	 gfsx5QFFTtzzA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E26EB606EB;
	Fri, 25 Dec 2026 17:34:23 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 512A23C4
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 17:34:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 425CE400F9
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 17:34:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F9HeiUpG-I37 for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 17:34:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org DEAD440068
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32c; helo=mail-wm1-x32c.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=ovWu3v2i
Received: from mail-wm1-x32c.google.com (mail-wm1-x32c.google.com
 [IPv6:2a00:1450:4864:20::32c])
 by smtp2.osuosl.org (Postfix) with ESMTPS id DEAD440068
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 17:34:19 +0000 (UTC)
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4bd92ae9808so27301395e9.0
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 09:34:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798220057; x=1798824857;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7OB5WQKOLdyIZIZ+ln2c/L0quV6HyjG1V7bDa2G4Zi8=;
 b=ovWu3v2imzQawxh+/+eArRW0kkUMu2rtLyeJBK6gvJz3I/KViozq+P8KuUB1PC4I2A
 KYGB0ymmp4Yiw0tkQd+7k6pQK98xYYIx/V5Khjmlduu9FyB5quvzAAV/zEVQsJKLOqtZ
 3QMFpHUtC7yH4V6COU3hsIUYMycHHche+xV6k=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798220057; x=1798824857;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=7OB5WQKOLdyIZIZ+ln2c/L0quV6HyjG1V7bDa2G4Zi8=;
 b=uqnJjqaUJXX2xLkp8mrbZXTbnfzJ+YRE6LnUB+T+EoBaOicux8MdZql3JxRmybOveR
 KQt109bpOJbchPXRPoY2dBFjRGRh0KrZzfgaHRaXc5eShnpO9xelT8bejY5Aup1ISvue
 1YY408o4bTdXkXweM89WDhPgRehQQ3KinnELZ9uLhMb2OaLC+ngvncq+OHwBQa8ioBjU
 OM1lxknRZAM/LOK3ti3VlIau6azkWubTyCLtM03pajNT8xkbahYoQzfmk5Srt+lBFzCK
 oha4P4V4vgbpGSi2PsPp0/4IKF2glQSW4incegRfq708Gcj8WuBqGigBmSmPL4vL0MsP
 JcuA==
X-Gm-Message-State: AB4q+uGUAUkCkRscw4ElSO9wtTvW5CrVCsH9ANnQDivfRNmIqEbvvp+e
 T00X6jep0IktyQhGncXX6Zmy+78p5Dg4JrxoAKYgpKoaPWfb55CvykGCjOkU296lg/wxMgfjpUC
 JoxR3HjE=
X-Gm-Gg: AZFdTZez0Ym/jLsWOemP0/VzWyEM1MdBSwbY5LpAx6PL+PcbN/KjE9AE/QRhDkSy5eI
 vN4cifeo26TqzGSdSOwamSqXLLOy1KGJo3xnt53+I1niNpbX8M97E9txzJGr0hVsgV8+hv5ZIWm
 cOcfs42PjyYj+F3pA/c1L95wecJIq/1lbjAcjJ9r0ZQFRfN4z+6eifgp3QfMQ706fpxQSRJscvQ
 EfAYJOvZtDDSdvBCTvP2LQnsh85P/QWg9kDmZsQKmlL/8lPasuKIE/wpJWcuolhwjwTniGPOJ1J
 1nTkMtG4nj9+M5DW9rfNRaqihxoR5w5xNm7nypOGPsFXDeO3Uzv6sk6xquKklB4x72Kppf1gaf4
 CSHLGKPKlQmm8mW595Z31+2MmmF4xCcbHC+Zc3ETjVxFbn8ZusLRyLadejA2hjgQQXX5SLkqjb4
 TAuSfJwHPgNu9XAeLGHk5h230V/bT3nS0KqlWMkABX8foakz1/R6z+J7UFQUfYc1ia/1CRsnv5Z
 d9LGfzRQ19t/RlpyL1QqrLRMFK1ZCkQAKSP/7XOpzPnCi95wo5yxQU3te03fcH+2z2hrivT73fK
 8qyHVl4e+g4hh7lB4Q0z92QOdbb8FZrFTogKPygNFzNkBqHp/vPk6LDTc6Rw7XaIfuwae8jaTac
 AG7a87rMM83/VHjFLSuMJpHNZZ1p0ZYRcWkXj3DGVH6I/lsWq7wrDaKx+HMQGm66aZgrCPcSgi/
 Ty8EnQ4rQUtBa5r4QRxw==
X-Received: by 2002:a05:600c:c4a7:b0:4bd:b54d:318e with SMTP id
 5b1f17b1804b1-4bdcf8d71c0mr206940925e9.21.1798220056937; 
 Fri, 25 Dec 2026 09:34:16 -0800 (PST)
Received: from panicking.amarulasolutions.com
 (mob-31-26-99-80.net.vodafone.it. [31.26.99.80])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdcc57fe06sm332784635e9.1.2026.12.25.09.34.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 09:34:16 -0800 (PST)
From: Michael Trimarchi <michael@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: linux-amarula@amarulasolutions.com, thomas.petazzoni@bootlin.com,
 Michael Trimarchi <michael@amarulasolutions.com>
Date: Fri, 25 Dec 2026 18:33:47 +0100
Message-ID: <20261225173408.3993363-3-michael@amarulasolutions.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225173408.3993363-1-michael@amarulasolutions.com>
References: <20261225173408.3993363-1-michael@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 02/22] sstate-cache: add deterministic package
 state signature script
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
