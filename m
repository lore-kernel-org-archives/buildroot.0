Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4108606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 12:50:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=mVl6mQ/o;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=TSML6Egw
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id AD218606D5;
	Wed, 30 Dec 2026 12:50:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wmGLl7Q6Cd2k; Wed, 30 Dec 2026 12:50:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org ECCB160860
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798634980;
	b=X6J7DTIwLDVce/FOPd/KV1ngmGFkbWHogidAogHkpmffExe4LwFHSMPGiigTQr32bAqB
	 fPWEcKvaSe1paxdxR2C7KdsMJ5gKWq4M75TJtSmR+yePOiIKx7hXXu4Q4UZ7f6pBjPeGN
	 I/HvVqNJ0kKcpS5fhft2/ObQbURlNB3pC7VryNqab4vDhSlHEEFiLhkZ4nUM4BNJF5LV5
	 Jk1F0dUTPX9CZtQ/bpZpP7htyXOjQPRTi+3uLphDuOwdZqKoQ1lI2W0ZvL1u3cwH1Vno5
	 g8Yu8/zzkVZ3RaGNrz518a39yWJIXGeuPEritl4soHWdp9Cy8g60AVVXM3lh/e3+Neg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798634980;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=oA54s0Z3Leuhy6YZu8meAhiQflTcHWQ3ULQT1XmFDDE=;
	b=eyqSnFVp0frQ7RIEpA24eo2bNyA1796Jp+SdPAjRBH3JMkYlHSG+AWPxeD1TNquwF7cE
	 ciNYfRxjbOOwhBunfdcpuy53c3ieBhitHHAqkvgVjWL4wFy9FuRpvJ+1U+0/SMSFCNZy7
	 vb11NdO/R/fc30/flafQbyRQz4M375/cPKr6kwUgW0afSGeAlTwuIKGBPPitu9/P7DG65
	 8rwazuh0XIItkFHNuflue2zRbcbEo8yI+SZgJk7vnwjsMlSnJz+FJbfga22JuBt96XqTZ
	 AaNBldS1x9FnjVyuy4H7wI3fBzSpd4CFZYBfSGe5IDHFXIgGruxnHBBO7/DZYhfRYOQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798634980;
	bh=oA54s0Z3Leuhy6YZu8meAhiQflTcHWQ3ULQT1XmFDDE=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mVl6mQ/ohMZhaB+D2Yfz0cHedHGvg7TWA1mB00b2YtNFe29arlZQJVoxqkN80Qk+2
	 QrqC6qRSkgK6xfW+kkxELL7H0SdXtHA67KjQ6OoMUYv0nraIvae+MoCF9xbL55401c
	 lBMX/5hN7ofYjZpGEY7NO8xy83pQqazkxf8GLOtNV3F/R/XX6tquwP5sNgEDKFCfM8
	 vKVU8w3ep7tvoz12exMMHpNzCxTF89n441q/cXD+ff4KAV85iv9lzHOPy6R1iJZfBk
	 +go/VWrsL5JuGaC1wR6nsJqrIDMVsok+/oYt+o0AqH7oU5ZwjKpBeANfU3gMqCZbc1
	 hhOQ3RAkYgXww==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id ECCB160860;
	Wed, 30 Dec 2026 12:49:39 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 199891A6
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:49:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0B4A74015C
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:49:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id j4MamHFdX7rH for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 12:49:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 6F1CB400AF
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::336"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::336; helo=mail-wm1-x336.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=TSML6Egw
Received: from mail-wm1-x336.google.com (mail-wm1-x336.google.com
 [IPv6:2a00:1450:4864:20::336])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 6F1CB400AF
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:49:31 +0000 (UTC)
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-4bd8159a322so56107055e9.1
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 04:49:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798634970; x=1799239770;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=AHMY3gF5gcRmATDZ/wJiPDL2IJ8MeCztoMVk+LSMswU=;
 b=TSML6EgwxQKvyJlONgZbqiiYiPxoBmjV7ofMmAxKa7RHiJ96zUIaCKynnZmfTu4T6b
 /qotOngsvcfS/qzigTDiTs79KWGH3y3Zvkai5P2g42qSqoRr+wcHJ5WO7K6IoXgDSMCf
 6utHgMm0fPNwov6hC3W7KqjTZHsGnJDbMEy7k=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798634970; x=1799239770;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=AHMY3gF5gcRmATDZ/wJiPDL2IJ8MeCztoMVk+LSMswU=;
 b=xWm5kfK/g+VTR7bk+ynv8vsxz8Kf/cAyQ9FEF4vY9sa4wMMbGe1p10xeGngybjEaDV
 ODG0hbw2557qIQ68BP+OnhrvMiIM/z3RZaJzMRKHI/g+bFPxlpQQYzfcTQ6ZqEFXB5FN
 GGpezyQOGymWyTlKFXiXW8hgAdu+9VH9wiDKnVxTCDYxz0UeBR6EKpzsfmY3qCdHNKHO
 OIXIvKrw1IMMgrJExdhekxvyF4Z64PKj7Eecboz5k5kd9+MSLpw17Rx8cH5zEWFLtTFI
 jVka6m/GMY0L5lxcT51uQ3rPtCA4rC60eAh0JwP/CEjmRxtMikc4ZAIL+EVQKwiaFn6H
 bzIQ==
X-Gm-Message-State: AB4q+uFEUWXVcBIRjMQpcXTQK/uf77dg6SkYIdgo1nJhTfG/dqpjC967
 kIfsB91iinuNCiusTf8j9sd+uzNVH7mKg7Few4I4iKwkP1MpyZotHLOmNb/WK7be2GjkRPccJH/
 Csc8vYpY=
X-Gm-Gg: AZFdTZfwMPPc6BiPmWlA7tdOKr5KJ36z9nAx4VRZvgg2mnC+PR+jJrs0q0SR/mrB2fs
 ZzF1myvR+yTMWCPPCT/nxZYN/EwGSCwOZ8rImj2I3n7txqWgM6pW2yKpiN0d2jRNOYXluhcm/Ql
 ADy/935BPXnedfy7NtfZxtc/GJfpoasIM4wtJ14KSwo+obVriiMoVPW9hJSqx0hEr1Nie4fKC4F
 HYVhMRypmIQp0Zrgvt5De6qjLc/Fg9cXlW+BxHPYSQ1aQEAV0DOx1CnQ+m6exyjQdtnGkDDdWLl
 ZBlfPh87nc6/2F+cKJQlVyqf4rdwUga08hCVZAQ8MmULH9ZWOCSleyWuy8/dgiU6XVIhbdMW6ZC
 ynxiwfLI8IpZZYVoKfs+Q1XK+J6zbcZyLSY1aFMa7Eo+Fhd4k5fqHsoSAnZ5/17bx+H2WIPcSVV
 Bm0sI6OV47ARTvOW2nFiZWAZ4a04WjVnwwEtlRj7RTTonviO3hPNcnsRi8dLFcyIYXEB5wIaEeO
 E/IOSVcIJPFjmsY6dTiLHL8eLepsJn1+tkx9iVdUovMGVvu9b8KXae02qMShMyjZVPV9yKFiAg/
 /fLNAMIVzNptQFJjK69pt8T36pMxq92fZ3MZ2aSP0jEQbgfxYNW4Q2fY3Ze4lkMjeuZ9sC983ss
 BDoSmphoyznAeDgHzyFQN00sO315D7RCwXP9Hm5LI+MuaH2Es/Nk3oofr5I08hTw6ABC3kz6XfZ
 s=
X-Received: by 2002:a05:600c:c83:b0:4bd:a3fe:3ee with SMTP id
 5b1f17b1804b1-4bdcf8ba123mr422816015e9.5.1798634969925; 
 Wed, 30 Dec 2026 04:49:29 -0800 (PST)
Received: from panicking.amarulasolutions.com
 (mob-31-26-90-208.net.vodafone.it. [31.26.90.208])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf2a0125d5sm480272085e9.0.2026.12.30.04.49.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 04:49:28 -0800 (PST)
From: Michael Trimarchi <michael@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: linux-amarula@amarulasolutions.com, thomas.petazzoni@bootlin.com,
 giulio.benetti@benettiengineering.com,
 Michael Trimarchi <michael@amarulasolutions.com>
Date: Wed, 30 Dec 2026 13:48:22 +0100
Message-ID: <20261230124832.885341-25-michael@amarulasolutions.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230124832.885341-1-michael@amarulasolutions.com>
References: <20261230124832.885341-1-michael@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v3 24/29] sstate-relocate: add Python relocation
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Relocating restored cache artifacts in Bash spends most of its time
spawning per-file processes (grep, stat/chmod/sed, readlink and patchelf)
and is a significant portion of warm cache-hit builds. Implement the
same relocation logic in Python using only the standard library and
dispatch to it from sstate-relocate.sh when python3 is available, keeping
the optimized Bash implementation as fallback.

The Python helper scans files in-process for origin paths, skips patchelf
for ELF files that contain no origin path, preserves file modes and
hardlink-safe replacement via temporary files, rewrites absolute symlinks
with the same single-pass mapping, and lists artifacts with tarfile while
keeping GNU tar extraction.

Run the relocation unit tests through both the Python helper and the
forced Bash fallback, covering read-only file modes, symlinks, binary
files and nested prefix mappings. Document the Python helper and Bash
fallback in the manual.

Assisted-By: LLM
Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
---
 docs/manual/sstate-cache-support.adoc |   5 +
 support/scripts/sstate-cache-test.sh  |  24 +-
 support/scripts/sstate-relocate.py    | 413 ++++++++++++++++++++++++++
 support/scripts/sstate-relocate.sh    |   7 +
 4 files changed, 445 insertions(+), 4 deletions(-)
 create mode 100755 support/scripts/sstate-relocate.py

diff --git a/docs/manual/sstate-cache-support.adoc b/docs/manual/sstate-cache-support.adoc
index 80cacd483f..060be6a795 100644
--- a/docs/manual/sstate-cache-support.adoc
+++ b/docs/manual/sstate-cache-support.adoc
@@ -151,6 +151,11 @@ recorded in the manifest to relocate the restored files:
   rewritten to the corresponding new directory; relative symbolic links
   are left unchanged.
 
+Relocation is performed by +support/scripts/sstate-relocate.py+ when a
++python3+ interpreter is available on the build host. It uses only the
+Python standard library; if +python3+ is not available,
++sstate-relocate.sh+ falls back to its pure Bash implementation.
+
 When the manifest origin paths already match the current output
 directory, relocation is a no-op. Buildroot adds +host-patchelf+ as a
 dependency of all packages (except +host-skeleton+ and +host-patchelf+
diff --git a/support/scripts/sstate-cache-test.sh b/support/scripts/sstate-cache-test.sh
index e0500cc403..b477ddd617 100755
--- a/support/scripts/sstate-cache-test.sh
+++ b/support/scripts/sstate-cache-test.sh
@@ -610,8 +610,11 @@ test_manifest() {
 }
 
 test_relocate() {
-    echo "== relocation unit tests"
-    local tmp="$WORK/relocate"
+    local impl="python3"
+    [ "${SSTATE_RELOCATE_BASH:-0}" = "1" ] && impl="bash fallback"
+    echo "== relocation unit tests ($impl)"
+    local variant="${SSTATE_RELOCATE_BASH:+bash}"
+    local tmp="$WORK/relocate${variant:+-$variant}"
     local old_base="$tmp/old-base"
     local old_host="$old_base/host"
     local old_staging="$old_host/sysroot"
@@ -631,6 +634,7 @@ libdir=$old_staging/usr/lib
 target=$old_target/usr
 base=$old_base
 EOF
+    chmod 0444 "$tmp/src/host/share/demo.pc"
     ln -s "$old_host/share/real" "$tmp/src/host/share/abs-link"
     ln -s demo.pc "$tmp/src/host/share/rel-link"
     printf '\x00\x01\x02\x03binary\n' > "$tmp/src/host/share/data.bin"
@@ -659,6 +663,8 @@ EOF
         "absolute symlink target was not relocated"
     assert_eq "$(readlink "$new_host/share/rel-link")" "demo.pc" \
         "relative symlink target was changed"
+    assert_eq "$(stat -c %a "$new_host/share/demo.pc")" "444" \
+        "file mode was not preserved during relocation"
     [ ! -s "$tmp/relocate.err" ] \
         || fail "relocation emitted warnings for binary files: $(cat "$tmp/relocate.err")"
     cmp -s "$tmp/src/host/share/data.bin" "$new_host/share/data.bin" \
@@ -674,6 +680,7 @@ EOF
     local nested_binaries="$nested_base/images"
     local nested_restore="$tmp/restore-nested"
     mkdir -p "$nested_restore"
+    chmod 644 "$tmp/src/host/share/demo.pc"
     cat > "$tmp/src/host/share/demo.pc" <<EOF
 prefix=$old_host
 libdir=$old_staging/usr/lib
@@ -1635,6 +1642,15 @@ EOF
     pass "PPD override package and recursive dependents bypass cache; unrelated packages hit"
 }
 
+run_relocation_tests() {
+    if command -v python3 >/dev/null 2>&1; then
+        test_relocate
+        ( SSTATE_RELOCATE_BASH=1 test_relocate )
+    else
+        test_relocate
+    fi
+}
+
 # ---------------------------------------------------------------------------
 
 main() {
@@ -1648,7 +1664,7 @@ main() {
             test_docker_run_cache_mount
             test_sstate_stats
             test_manifest
-            test_relocate
+            run_relocation_tests
             test_capture
             ;;
         smoke)
@@ -1667,7 +1683,7 @@ main() {
             test_docker_run_cache_mount
             test_sstate_stats
             test_manifest
-            test_relocate
+            run_relocation_tests
             test_capture
             test_smoke
             test_ppd
diff --git a/support/scripts/sstate-relocate.py b/support/scripts/sstate-relocate.py
new file mode 100755
index 0000000000..8c53ad11bf
--- /dev/null
+++ b/support/scripts/sstate-relocate.py
@@ -0,0 +1,413 @@
+#!/usr/bin/env python3
+# Relocate restored sstate artifacts from their original build directory to
+# the current one. Python 3 standard library implementation used by
+# sstate-relocate.sh when python3 is available.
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
+
+import io
+import mmap
+import os
+import re
+import shutil
+import stat
+import subprocess
+import sys
+import tarfile
+import tempfile
+
+
+def error(message):
+    sys.stderr.write(message + "\n")
+
+
+def usage():
+    error("Usage: sstate-relocate.sh --manifest <file> "
+          "--new-base-dir <dir> --new-host-dir <dir> "
+          "--new-staging-dir <dir> --new-target-dir <dir> "
+          "--new-binaries-dir <dir> [--patchelf <file>]")
+
+
+def read_origin(manifest, key):
+    prefix = key + " "
+    with io.open(manifest, "r", encoding="utf-8",
+                 errors="surrogateescape") as handle:
+        for line in handle:
+            if line.startswith(prefix):
+                return line[len(prefix):].rstrip("\n")
+    return ""
+
+
+def make_replacer(mappings):
+    # Mappings are ordered longest-old-first by the caller. Python's
+    # regex alternation is leftmost-first, and matches are substituted
+    # against the original data so replacement paths are never rescanned.
+    old_new = dict(mappings)
+    pattern = re.compile(b"|".join(re.escape(old) for old, _ in mappings))
+    return lambda data: pattern.sub(lambda match: old_new[match.group(0)], data)
+
+
+def run_command(args, stdout=subprocess.PIPE, stderr=subprocess.DEVNULL):
+    proc = subprocess.Popen(args, stdout=stdout, stderr=stderr)
+    out, _ = proc.communicate()
+    return proc.returncode, out
+
+
+def is_elf(path):
+    try:
+        with open(path, "rb") as handle:
+            return handle.read(4) == b"\x7fELF"
+    except OSError:
+        return False
+
+
+def file_contains_old_path(path, old_paths):
+    try:
+        size = os.path.getsize(path)
+        if size == 0:
+            return False
+        with open(path, "rb") as handle:
+            try:
+                mapped = mmap.mmap(handle.fileno(), 0, access=mmap.ACCESS_READ)
+            except (OSError, ValueError):
+                data = handle.read()
+                return any(old in data for old in old_paths)
+            try:
+                for old in old_paths:
+                    if mapped.find(old) != -1:
+                        return True
+                return False
+            finally:
+                mapped.close()
+    except OSError:
+        return False
+
+
+def process_text_file(path, old_paths, replace_bytes):
+    try:
+        with open(path, "rb") as handle:
+            data = handle.read()
+    except OSError:
+        return 0
+
+    # Match grep -I behaviour for non-ELF binary files.
+    if b"\0" in data:
+        return 0
+    if not any(old in data for old in old_paths):
+        return 0
+
+    new_data = replace_bytes(data)
+    if new_data == data:
+        return 0
+
+    try:
+        file_stat = os.stat(path)
+        dirname = os.path.dirname(path) or "."
+        fd, tmp_path = tempfile.mkstemp(prefix=".sstate-relocate.",
+                                        dir=dirname)
+        try:
+            with os.fdopen(fd, "wb") as tmp:
+                tmp.write(new_data)
+            os.chmod(tmp_path, stat.S_IMODE(file_stat.st_mode))
+            if hasattr(os, "geteuid") and os.geteuid() == 0:
+                try:
+                    os.chown(tmp_path, file_stat.st_uid, file_stat.st_gid)
+                except OSError:
+                    pass
+            os.replace(tmp_path, path)
+        except Exception:
+            try:
+                os.unlink(tmp_path)
+            except OSError:
+                pass
+            raise
+    except OSError as exc:
+        error("ERROR: sstate-relocate: failed to rewrite %s: %s" %
+              (path, exc))
+        return 1
+    return 0
+
+
+def process_symlink(path, replace_bytes):
+    try:
+        target = os.readlink(os.fsencode(path))
+    except OSError:
+        return 1
+    if not target.startswith(b"/"):
+        return 0
+    new_target = replace_bytes(target)
+    if new_target == target:
+        return 0
+    try:
+        os.unlink(os.fsencode(path))
+        os.symlink(new_target, os.fsencode(path))
+    except OSError as exc:
+        error("ERROR: sstate-relocate: failed to rewrite symlink %s: %s" %
+              (path, exc))
+        return 1
+    return 0
+
+
+def process_elf_file(path, phase, new_dirs, patchelf, old_paths,
+                     replace_bytes):
+    if phase not in ("host", "staging", "target"):
+        return 0
+    if not file_contains_old_path(path, old_paths):
+        return 0
+
+    patchelf_bin = patchelf
+    tmp_patchelf = ""
+    if patchelf:
+        try:
+            same_file = os.path.samefile(path, patchelf)
+        except OSError:
+            same_file = False
+        if same_file:
+            try:
+                fd, tmp_patchelf = tempfile.mkstemp(prefix="sstate-patchelf.")
+                os.close(fd)
+                shutil.copyfile(patchelf, tmp_patchelf)
+                os.chmod(tmp_patchelf,
+                         stat.S_IMODE(os.stat(patchelf).st_mode) | stat.S_IXUSR)
+                patchelf_bin = tmp_patchelf
+            except OSError as exc:
+                if tmp_patchelf:
+                    try:
+                        os.unlink(tmp_patchelf)
+                    except OSError:
+                        pass
+                error("ERROR: sstate-relocate: failed to copy patchelf: %s" %
+                      exc)
+                return 1
+
+    rc = 0
+    try:
+        if not os.access(patchelf_bin, os.X_OK):
+            error("ERROR: sstate-relocate: patchelf not executable: %s" %
+                  patchelf_bin)
+            return 1
+        patchelf_arg = os.fsencode(patchelf_bin)
+        path_arg = os.fsencode(path)
+        status, output = run_command(
+            [patchelf_arg, b"--print-rpath", path_arg])
+        if status == 0:
+            rpath = output.rstrip(b"\n")
+            if rpath:
+                new_rpath = replace_bytes(rpath)
+                if new_rpath != rpath:
+                    try:
+                        file_stat = os.stat(path)
+                        mode = stat.S_IMODE(file_stat.st_mode)
+                        os.chmod(path, mode | stat.S_IWUSR)
+                    except OSError:
+                        mode = None
+                    try:
+                        status, _ = run_command(
+                            [patchelf_arg, b"--set-rpath", new_rpath,
+                             path_arg], stdout=None, stderr=None)
+                        if status == 0:
+                            if phase == "host":
+                                status, _ = run_command(
+                                    [patchelf_arg, b"--make-rpath-relative",
+                                     os.fsencode(new_dirs["host"]),
+                                     b"--relative-to-file", path_arg],
+                                    stdout=None, stderr=None)
+                            elif phase == "staging":
+                                status, _ = run_command(
+                                    [patchelf_arg, b"--make-rpath-relative",
+                                     os.fsencode(new_dirs["staging"]),
+                                     b"--no-standard-lib-dirs", path_arg],
+                                    stdout=None, stderr=None)
+                            elif phase == "target":
+                                status, _ = run_command(
+                                    [patchelf_arg, b"--make-rpath-relative",
+                                     os.fsencode(new_dirs["target"]),
+                                     b"--no-standard-lib-dirs", path_arg],
+                                    stdout=None, stderr=None)
+                        if status != 0:
+                            rc = 1
+                    finally:
+                        if mode is not None:
+                            try:
+                                os.chmod(path, mode)
+                            except OSError:
+                                pass
+    finally:
+        if tmp_patchelf:
+            try:
+                os.unlink(tmp_patchelf)
+            except OSError:
+                pass
+    return rc
+
+
+def process_file(path, phase, new_dirs, patchelf, old_paths, replace_bytes):
+    try:
+        file_stat = os.lstat(path)
+    except OSError:
+        return 0
+    if stat.S_ISLNK(file_stat.st_mode):
+        return process_symlink(path, replace_bytes)
+    if not stat.S_ISREG(file_stat.st_mode):
+        return 0
+    if is_elf(path):
+        return process_elf_file(path, phase, new_dirs, patchelf, old_paths,
+                                replace_bytes)
+    return process_text_file(path, old_paths, replace_bytes)
+
+
+def main(argv):
+    manifest = ""
+    new_dirs = {
+        "base": "",
+        "host": "",
+        "staging": "",
+        "target": "",
+        "binaries": "",
+    }
+    patchelf = ""
+
+    i = 0
+    while i < len(argv):
+        arg = argv[i]
+        if arg in ("--manifest", "--new-base-dir", "--new-host-dir",
+                   "--new-staging-dir", "--new-target-dir",
+                   "--new-binaries-dir", "--patchelf"):
+            if i + 1 >= len(argv):
+                error("ERROR: sstate-relocate: missing required argument")
+                return 1
+            value = argv[i + 1]
+            if arg == "--manifest":
+                manifest = value
+            elif arg == "--new-base-dir":
+                new_dirs["base"] = value
+            elif arg == "--new-host-dir":
+                new_dirs["host"] = value
+            elif arg == "--new-staging-dir":
+                new_dirs["staging"] = value
+            elif arg == "--new-target-dir":
+                new_dirs["target"] = value
+            elif arg == "--new-binaries-dir":
+                new_dirs["binaries"] = value
+            elif arg == "--patchelf":
+                patchelf = value
+            i += 2
+        elif arg in ("-h", "--help"):
+            usage()
+            return 0
+        else:
+            error("ERROR: unknown sstate-relocate argument: %s" % arg)
+            return 1
+
+    if not manifest or not all(new_dirs.values()):
+        error("ERROR: sstate-relocate: missing required argument")
+        return 1
+    if not os.path.isfile(manifest):
+        error("ERROR: sstate-relocate: manifest not found: %s" % manifest)
+        return 1
+
+    if not patchelf:
+        patchelf = os.path.join(new_dirs["host"], "bin", "patchelf")
+
+    old_dirs = {
+        "base": read_origin(manifest, "origin-base-dir"),
+        "host": read_origin(manifest, "origin-host-dir"),
+        "staging": read_origin(manifest, "origin-staging-dir"),
+        "target": read_origin(manifest, "origin-target-dir"),
+        "binaries": read_origin(manifest, "origin-binaries-dir"),
+    }
+    if not all(old_dirs.values()):
+        error("ERROR: sstate-relocate: manifest lacks origin paths: %s" %
+              manifest)
+        return 1
+
+    if all(old_dirs[key] == new_dirs[key] for key in old_dirs):
+        return 0
+
+    mappings = []
+    for key in ("staging", "host", "target", "binaries", "base"):
+        old = old_dirs[key]
+        new = new_dirs[key]
+        if old and new and old != new:
+            mappings.append((os.fsencode(old), os.fsencode(new)))
+    if not mappings:
+        return 0
+    mappings.sort(key=lambda item: len(item[0]), reverse=True)
+    old_paths = [old for old, _ in mappings]
+    replace_bytes = make_replacer(mappings)
+
+    cache_dir = os.path.abspath(os.path.dirname(manifest))
+    phase_dirs = {
+        "host": new_dirs["host"],
+        "staging": new_dirs["staging"],
+        "target": new_dirs["target"],
+        "images": new_dirs["binaries"],
+    }
+
+    try:
+        manifest_handle = io.open(manifest, "r", encoding="utf-8",
+                                  errors="surrogateescape")
+    except OSError as exc:
+        error("ERROR: sstate-relocate: cannot read manifest %s: %s" %
+              (manifest, exc))
+        return 1
+
+    with manifest_handle:
+        for line in manifest_handle:
+            if not line.startswith("phase "):
+                continue
+            parts = line.rstrip("\n").split()
+            if len(parts) < 5:
+                continue
+            phase = parts[1]
+            filename = parts[4]
+            if phase not in phase_dirs:
+                continue
+            tarball = os.path.join(cache_dir, filename)
+            if not os.path.isfile(tarball):
+                error("ERROR: sstate-relocate: missing artifact: %s" %
+                      tarball)
+                return 1
+            try:
+                archive = tarfile.open(tarball, "r:gz")
+            except (OSError, EOFError, tarfile.TarError):
+                error("ERROR: sstate-relocate: cannot list artifact: %s" %
+                      tarball)
+                return 1
+            try:
+                for member in archive:
+                    name = member.name
+                    if not name:
+                        continue
+                    rel = name[2:] if name.startswith("./") else name
+                    if not rel or rel.startswith("/") or ".." in rel:
+                        continue
+                    path = os.path.join(phase_dirs[phase], rel)
+                    rc = process_file(path, phase, new_dirs, patchelf,
+                                      old_paths, replace_bytes)
+                    if rc:
+                        return rc
+            except (OSError, EOFError, tarfile.TarError):
+                error("ERROR: sstate-relocate: cannot list artifact: %s" %
+                      tarball)
+                return 1
+            finally:
+                archive.close()
+    return 0
+
+
+if __name__ == "__main__":
+    try:
+        sys.exit(main(sys.argv[1:]))
+    except (OSError, IOError) as exc:
+        error("ERROR: sstate-relocate: %s" % exc)
+        sys.exit(1)
diff --git a/support/scripts/sstate-relocate.sh b/support/scripts/sstate-relocate.sh
index 96b939c237..9efd8ee206 100755
--- a/support/scripts/sstate-relocate.sh
+++ b/support/scripts/sstate-relocate.sh
@@ -21,6 +21,13 @@
 
 set -euo pipefail
 
+SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
+if [ "${SSTATE_RELOCATE_BASH:-0}" != "1" ] && \
+   command -v python3 >/dev/null 2>&1 && \
+   [ -f "$SCRIPT_DIR/sstate-relocate.py" ]; then
+    exec python3 "$SCRIPT_DIR/sstate-relocate.py" "$@"
+fi
+
 MANIFEST=""
 NEW_BASE_DIR=""
 NEW_HOST_DIR=""
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
