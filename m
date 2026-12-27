Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F5AA606A31A
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 14:08:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=f1RrQhja;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=c4SlH2d9
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 15DEA4015B;
	Sun, 27 Dec 2026 14:08:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ysvW2wTIVmWC; Sun, 27 Dec 2026 14:08:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 1C23840526
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798380487;
	b=Jil6C+nhcBlKWLuot56D6KHjpi+w6ohnPIYWFl428TtWg7yireAPZT2KwbFfl16lBw6a
	 6j8WuJiy9ihiK+Sp7JgH6fCVOTDFZtFIIavtUmZ6Qzizh93//0cQ1KCvS/4cORwzoqq0q
	 O2NNXOw1vboW8kzlheDSq8NS3AFKY8vPIEV1JXQivCy+IJoA8sW8pepo6EVrgA8nsnjhN
	 uJAIIXDeWpN8E/iR9XgdLN7dmqNWP6miJ356j17SIZaMkVD/6AO7f1Wm8cqEcs4B88hiQ
	 qLnVkZYS+IGJsgk2K4NBX/qyXDUKE+Sz9i3SBPvulHhFAFb4UdBHHPFiwJzGrz8i6bw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798380487;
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
	b=qh93WKw+NnXIU/SH7btdijavPqxuS2pGy6kTIooYW07leJBYbwNgIEXb8a1/yCIcJexx
	 qpiIX0dEjDGBWL76ZrwGEg0RMxzzxAtB55wncl9pEQLP1KErr52hNiAe0XCgPoNmTqlXM
	 soExDdahNzcPpdwLRRVXQs+FT5KLbcXZPb7s1j7TNBspw0JidxA3xvSKqm7SJHlZdbCD6
	 18I0K8JdldFZF/8gNU5gWK/TBkrtGZ9Ol7R9zjZMZB7qOOWT8UJI7xPT27iti+TyJAzI4
	 0V7yVWOvZg5m/PYiPcy5EI7ue8IanbZa+O0zFOr9l7WgboWrBUaBMVOu0CgZ5eNypwA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=c4SlH2d9;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798380487;
	bh=CPU1Tu5opTVtU2KuGoCXxfAAFS9dpKtwSyKtewiDBwY=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=f1RrQhja7g6DzT/9qNQm8zEvnVJmskrj5ukWGwUiXfTFSawVhuD7Lss1fozhsV3KY
	 h3mdewkfvora0wKckmo2lTSOtCIXCSlrTc8W6GuWOVF6u2z8kfyZJU1/bHMQlFXDZA
	 XTRaQghHgi0/Z/T8fgC6NVJY2jwaEahUD1jFLUtiapcA8mPJhOwFk4AUnRRe7wnnPw
	 64HgxNy5bzfmuECfaqfyMNEx6g72vTkVBZYkvVqHJeDZ2l1VTKJu9I0BbnTDzoOsLl
	 +LOIYKXDEX/WTlGY5iwAt7a730TAFBYOjBcZ/07Pb2+IypuY3A/y2/N4mtqfY7IYAX
	 LgekqP0nec0oQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1C23840526;
	Sun, 27 Dec 2026 14:08:07 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 24316A0F
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:08:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 10D8D4051F
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:08:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tas-NDtfhGry for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 14:08:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 3BFDF404F2
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::335"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::335; helo=mail-wm1-x335.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=c4SlH2d9
Received: from mail-wm1-x335.google.com (mail-wm1-x335.google.com
 [IPv6:2a00:1450:4864:20::335])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3BFDF404F2
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:08:01 +0000 (UTC)
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4bdbf05de88so33094925e9.2
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 06:08:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798380480; x=1798985280;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7OB5WQKOLdyIZIZ+ln2c/L0quV6HyjG1V7bDa2G4Zi8=;
 b=c4SlH2d92eVjYpS7tP1wzSAdS2xK3xxswTyxEa0e/LLVUuRjD2Iof82xPuhd3JtXSp
 qNSN5Ielvy1WE0fM2KNmqTjlN5yGsChzgStk5lGKtK8yYhcnq9mWTUj2hpnNAXqTuZO1
 ujCYGkmweKiywxCadF4rWGMssQrEDz9CDN4Iw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798380480; x=1798985280;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=7OB5WQKOLdyIZIZ+ln2c/L0quV6HyjG1V7bDa2G4Zi8=;
 b=RqODBO6lu5LayppyIgO1sg/GL5/Tuw8u+IdeNvcdnIpfMw5/zY7x/+39+R3X/sTovD
 QwzOK3vf1viJQNe3zoZK7hIvYssiG1Ggq0tAf+55ZOe08TPGM9cyTrqPngQr336UM1Er
 TykH54GqRJ+V59ThG2wRy0tr+gA26NRYKDNn4vZTYR10CpsOegfgIKp1sj8o3yMQkavI
 8/LlOkyHZ66wuuCExxpeNdk2l178xmrUX/rug4iUn7PwLu9F2s9TzLzBrGGaJ4R+1WYE
 Gkp72UYVYV565k2x4Y+887YtsDm+gtCrlhfVnFXa/cX+2xZmlFnyJ4bwTGK6P1bK6Xwx
 CoIQ==
X-Gm-Message-State: AB4q+uEvxCXSMeTiZUBUF6FjFX9YJ3XStvSNDTruQDAgKEAapqUvgTKg
 UVoTYkNROtWjpWcyMp/UR5b60XMHZ0CnwGDp7KpxrtNZMYezALAi2UCJNVCRaYLVFnL/Z6EFkbz
 jI0A+o6s=
X-Gm-Gg: AZFdTZetMEt0hOq24rkfLx/R5FCkvF6GcUPtlJLcA0xCz9FLB3SbSiCFsjY3KQALfGn
 8XJqA+bfrsjAfL6zt6UWli/ehffbktIM3Lt4b87vLcNW+NFxTM8zVHMS7QwVwW3KIelB4KhIkOD
 cOCXNhXPXBJY2aFuq0ZacsL6c5hfAztuTXRI59rZdFSGwGZteHdtNafIQu4tQWC+83ehhZRDU0H
 v6+1xkv6JO5qr+yCggiXevwl32MHlJexx0dC2r1+re4Nq2I3R7opQnHpGeCtNoGe/tM73EvV++U
 Q2sf09sJ4JJXteLIrKjrzF0swxUjFvKDVT62qkbHBcyVlFpKQZ2RjqV5/nmV3qwuekIaV4SOZKC
 C3b5Cj6eGF5EKyWVuxtq04bYAovsAeOSXkcBdfUG4hahZ0SzkNEM2uevJz1BxCBP91IvpgW3EK+
 R9AZkTQ+tnEeSg+f/dvK9/jaoFVjHuqq7IJ940VTmjbxCoz8W23gRfNde7xtfg9uD9JpthBU2ke
 1I/6eblwzlP4sLclg7ug5IsuOv8yAwcITPWGptrAC+eRb9PQP9o1xlWUAEkx9Aq0lJmj23tfGD0
 y3UgS4h1weJE2Y4z4wIdrj9Pnjsg7MBVsfO82n1VoCJz56e2JRu2YM8awoMy4Yer4ctWgZKjih6
 E4PNwdFpggqoMk/TGp6R3Vvhcxj8iK8y/z5hKvoQCRHCCm7looroOnQbSTyko4K4AVMP2Xmz7ar
 g=
X-Received: by 2002:a05:600c:8519:b0:4bd:bca1:ff60 with SMTP id
 5b1f17b1804b1-4bdcf8ba224mr269767025e9.30.1798380480083; 
 Sun, 27 Dec 2026 06:08:00 -0800 (PST)
Received: from panicking.amarulasolutions.com
 (mob-31-26-77-233.net.vodafone.it. [31.26.77.233])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb104a20esm539197095e9.11.2026.12.27.06.07.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 06:07:59 -0800 (PST)
From: Michael Trimarchi <michael@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: linux-amarula@amarulasolutions.com, thomas.petazzoni@bootlin.com,
 giulio.benetti@benettiengineering.com,
 Michael Trimarchi <michael@amarulasolutions.com>
Date: Sun, 27 Dec 2026 15:07:28 +0100
Message-ID: <20261227140751.651369-3-michael@amarulasolutions.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261227140751.651369-1-michael@amarulasolutions.com>
References: <20261227140751.651369-1-michael@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 02/24] sstate-cache: add deterministic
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
