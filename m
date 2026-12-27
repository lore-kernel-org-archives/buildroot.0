Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BC08606A31A
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 14:09:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=XhbUHDgQ;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=j5qo63S1
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E997240586;
	Sun, 27 Dec 2026 14:09:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5llETIN_6rfA; Sun, 27 Dec 2026 14:09:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org E5FDF405F2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798380538;
	b=W3cB0SNbaieZbBfrZ0hdLAaTc/R8/irDgrohsnjiP89lYQBZEYgEkE0Q07EFtQwiT/n3
	 8Gly9kjRw0cE0B0FbqIOZCvEmOfat+LtwTVpHH2oPoVoglzfqeNFB+GbeB7158fLwGMWT
	 fTv4no6RufvjM/eep/Qk/c4MF0p9tWLi6mqyvpkoYBw7nBKznQCPQvgy7RPB2R2h/GLjt
	 cmncYBCCFB1gtC0andYzfzyl8kcqVorIkAkJziCLRNF6VntFrJD57TY2QbIZdlecW2Gvc
	 IasLaszU0hPAL+hCtvq2uHn93z4oBVW0JXk2iXZvfjHrxN/MkbuCUCco3cpKV2LjCqA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798380538;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=6AMF+bTyIAvJd+Jqz4IQ+4yYpvDRq3963NiNAuVJHk4=;
	b=IIIsZtRKEMiKRzbu5vfRv1D52QrDMF7d/1I+OQLLEgAYLV93b9dBtCVe2TQr8symKWIV
	 5KcD1YDnbqGIrXmkROmVE+6bqkHFsGywnhQyDjCv5AuLABxSkObUGeHn86z2++8lVmnqv
	 g4dOqocpJyBQaBn0VMb5XOfvqrqety+qhX2yxWbmA80yWGAV3viMLpmmtycwm/sqdWvlg
	 L2c5v/QDVXOPFisdpWY18RgNh49yR2WW/0KF5opxaGU0Layl6PanE+Heml8arkbLtVNLt
	 Dd0bAMxDi9WmwwsTD/rsDrlPq13+FCrHkzamMwE9mz227pA6KzrYOhrsYk9xdxlWKDw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798380538;
	bh=6AMF+bTyIAvJd+Jqz4IQ+4yYpvDRq3963NiNAuVJHk4=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XhbUHDgQLGnJNZjr7ksy79GmGaPciaPnb0zOeXlyxSs1FVEFlBhfBDclLe0N8g1fe
	 /1DuV0gBMkNP9bbCgqP5t+Ppy9I/jbKBf9jRNFbZTuCkG3w1Rg2AtoGA0O90REQR1e
	 zrGbavJHHdVZo6YnYT38kRFHvBG+aIwXso+vqkbg0bsOqsn7hoHD3Hx1G0EyriZ97G
	 dFfHnlATaMmXlxilR9xhQc3zNbK5DFWpEWCJhoODtP7jklLp76EnJuNA/Ud+vz1fYp
	 irGb/2FFq0h2smsleXd8ekKTS+dsgmqR/2u5D1hSsoDkBvvy6kEFz8hL3CQjmmtCXT
	 q48YmZjP48fhg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E5FDF405F2;
	Sun, 27 Dec 2026 14:08:57 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id B688FA0F
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:08:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9C5B4605D2
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:08:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TiAasrCLxHhT for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 14:08:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 67AA7605A9
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::333"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::333; helo=mail-wm1-x333.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=j5qo63S1
Received: from mail-wm1-x333.google.com (mail-wm1-x333.google.com
 [IPv6:2a00:1450:4864:20::333])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 67AA7605A9
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:08:52 +0000 (UTC)
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4bdd71a0288so26300825e9.1
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 06:08:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798380530; x=1798985330;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dj1in5kc54fS1W6t74f/Tt6K2gAVgsSIxR0E/Fs89xQ=;
 b=j5qo63S1hnCin8tIDTWFPlsNhbUtqSA9cITii3IdsSmgSSMmttsDMu+6H0nRaGnGcZ
 WVUic1ECPj53yZRKoiRryzXcrxdOCg/re7R8iOX48AQDl9JLT4oIkbYecNhd9N/CrTPS
 K8n83Va1QB/X6FXOaIsISrbw8NCYaWI1fipLs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798380530; x=1798985330;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=dj1in5kc54fS1W6t74f/Tt6K2gAVgsSIxR0E/Fs89xQ=;
 b=UX8WgvkiD4UM5rZKKIM18F4dfRsbqBctXRO5anfZxZkbaeBFwDy/L4OiGX58qJOY18
 VXsTAmHp4WnUDuD0z4ITgUy2ufo4eC4Y+7H9nDMxAnZDt9IGf82hyg9wCVgAeShsA/8V
 myWDMihe1CenCpI9pihIRxyYo0doO+px6Fx/E9ZCQl1mbRAHo5AVxd2E3eMT4vFn60Td
 Yyu87nXbWQ0PBG/+uYNd/XUBVZ/moqb28DkuMGqQE5YGKDkjGJmOGRO+preKRj06pEbv
 XsINE0HCSWYkm0tn9YbFxR6I7DswTJ2inAGZCW+kIhFK3RffNZ3fuvKTCLl+WS6zeGwO
 ZyaQ==
X-Gm-Message-State: AB4q+uE0D3A0eG1cMPl36BenAudiRwFbJaxdY7T1eurk6l+GzdM2XdIV
 GMyIzq8Qxp4AijuVXTrLIfvIQeXYlInNrI8ZoPIpcz+QbgXdCa6BVZ2I6GTVIbwb2hSQZHYaDBF
 a5fUmXAc=
X-Gm-Gg: AZFdTZdv0buNujFhpiUMm8wq8rjKzQblqbQI+ZXxVEKJEzhz+TnEn8DUgNCOrv4YDda
 jPtv2nY3B3+e0Bm7aCUnt10Wf2fPMWGLk39JXyZ02FvVSVPBykf6s22zzFYEEsqDJtOI0DfdQ5Y
 Dnee74igSZPmP3D1TI4nXpz6lpBEQzBZbzbbZHsmY66/g6147wXYpPKqOsSATrHWy8AD1KV8/8F
 RpWWP/cbXpq4tcper1icR21++U1FWI1cvX0C2P0T4BRsGv3IXbyGmMFEcFermJmfXazUYlWykAL
 AQYh888kUEoyHUa+6P2972RiixOZb7f8UhbfxosuN4Bpa/JdZaiL3ftmy8jqYbxsnV7XwYASnf3
 m7ziXmTvmRjI7P4H++uCRUGAC26d0P83XVaW/nZXjMakFeLXTInuukP6hS9V0hvx5uJsb/kY8DR
 btUfTUIK0p0OrNRQOZ70cP6hNKKl7FAcNu77T7u1bocRChw+xKCyAbFH3DNovlWKJ13U/0JFbpG
 7Y2sO9XgH9JwM6PrPkjsXA+lPFCFVd80UvZNjCIglWHyWZ7G2ftleEOi2GVZHUMKJZERz75WfQq
 JhB3HaWUGchhG5JAMALenQOV8Y63Z+stgf/S2567f47PDcmlzoqOyOa0eK3mlgVUyHV0SeuMMK1
 fyev1VtN5zOT/oxlFQ0yUjEk9CYzDaNg6ZhkGVKPqdFPXcWixwYEpWwVldh26v+VLKYWdCSP4ay
 I=
X-Received: by 2002:a05:600c:c494:b0:4bd:9136:4190 with SMTP id
 5b1f17b1804b1-4bdcf8ab589mr262889665e9.11.1798380530404; 
 Sun, 27 Dec 2026 06:08:50 -0800 (PST)
Received: from panicking.amarulasolutions.com
 (mob-31-26-77-233.net.vodafone.it. [31.26.77.233])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb104a20esm539197095e9.11.2026.12.27.06.08.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 06:08:49 -0800 (PST)
From: Michael Trimarchi <michael@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: linux-amarula@amarulasolutions.com, thomas.petazzoni@bootlin.com,
 giulio.benetti@benettiengineering.com,
 Michael Trimarchi <michael@amarulasolutions.com>
Date: Sun, 27 Dec 2026 15:07:50 +0100
Message-ID: <20261227140751.651369-25-michael@amarulasolutions.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261227140751.651369-1-michael@amarulasolutions.com>
References: <20261227140751.651369-1-michael@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 24/24] sstate-relocate: add Python relocation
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
New in v2:
- Add a stdlib-only Python 3 relocation helper with the optimized Bash
  implementation as fallback, and run relocation tests through both.
---
 docs/manual/sstate-cache-support.adoc |   5 +
 support/scripts/sstate-cache-test.sh  |  24 +-
 support/scripts/sstate-relocate.py    | 413 ++++++++++++++++++++++++++
 support/scripts/sstate-relocate.sh    |   7 +
 4 files changed, 445 insertions(+), 4 deletions(-)
 create mode 100755 support/scripts/sstate-relocate.py

diff --git a/docs/manual/sstate-cache-support.adoc b/docs/manual/sstate-cache-support.adoc
index 78fa272db9..21d94bfa1b 100644
--- a/docs/manual/sstate-cache-support.adoc
+++ b/docs/manual/sstate-cache-support.adoc
@@ -155,6 +155,11 @@ recorded in the manifest to relocate the restored files:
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
index 9fa50cd98f..d8bbdbe350 100755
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
@@ -1653,6 +1660,15 @@ EOF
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
@@ -1666,7 +1682,7 @@ main() {
             test_docker_run_cache_mount
             test_sstate_stats
             test_manifest
-            test_relocate
+            run_relocation_tests
             test_capture
             ;;
         smoke)
@@ -1685,7 +1701,7 @@ main() {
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
