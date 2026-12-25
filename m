Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD3BA606A31F
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 17:34:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=iMW581Iy;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=bWepg22x
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BCA1E80DA6;
	Fri, 25 Dec 2026 17:34:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BPn9K6pnVnhh; Fri, 25 Dec 2026 17:34:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 43CDE80DE7
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798220066;
	b=TALg7Gf1dt3XJZ8xbBsMO2Rkt4Vv6fIdjN5tJg7lo26Ixb0HyYsZObqRCOaqzfvkzaRG
	 hZImp59wvMEJSap4/uOCMv7z8V639iI4InmRo6PD5BJ0ZgELDoAkPw+xfxY5BcefmUU6Y
	 G6be16OtVKVa3zPcHDSWptvYunSUWptJq0Q/afeHi4bKHwQiJiobyVVumPN/A76R9uD4W
	 ymZleoQVhD/1Zc8ZXDUHCiyWqGBUZAw8o5WH+IyDZzHvZT6n1JfIIYK1Vm/QyD0Lr4idY
	 EYtke3jS3Gt7AYPrPreRewfJrfWYitiqGzK2ObQVmgxkkagibDQUnrWtyGTmL7TL62w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798220066;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=ngHhcJRRPccTtVTyFGwnGdbhI4sXkbyDBz3V7DNbak4=;
	b=cFhCGdg7TDDKAShQCNrVIL7vhjP9+HugG/PAnJqb2Dymg6ws3QkFt3ZppRJfjDir1vR2
	 KgutxNZa4nXusLj0dccE4FHnMcZ+TnD8F+UOTDYvr5LhRME81Lrj3LDf6cYBviR2/HEeM
	 8Afe59fY06OANEhO2lSnmdGb7hLk4YCBrxNcmkoN5wBkiogf/dcq2R1Ld2hagDpEu5sUB
	 vGAwnyjrE8lJxSG5qq9c8yBY/85jzWa8f7IwGJchT8ronU4oof6aFPFaUSOnK0OoNKuGW
	 hf70GYpOpB1iA7cbXCJbh0IJ6ZiP2ONE+KHlSx6gpR/bMg3WHlwScu6vhIYoNr4U/Mw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798220066;
	bh=ngHhcJRRPccTtVTyFGwnGdbhI4sXkbyDBz3V7DNbak4=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=iMW581Iy1t+G7Zaa2rOl4CqNiiTLDfBz1gBWeJNqZN5IVPNAUwCaz6gz/+icoOpSp
	 1lGrsIBHXb3S3YAtEqhJb8UGjcXh4ibnVhhwtYr1L7Jr8EYAfBMKPj+8RscF0TZAp8
	 Kr08W5hjnBXKue4Xc7AvGdxIP+d2fp3Wbb5mSfsmHVek8cbxMN4x1i76Ue9nJVcVOo
	 0UfsQjlAquDmGRgy7PQQgufplw5gf3dyh/8LJ5bFSp+YbgDYCmuJt5VczMoSwY9Sjr
	 OWJeZTkfaQwOZqfk6e4EBJYauAeUVWjuFimocW9MaGVpxXZyuf6s7C3lSNVL/fBsaL
	 vTayPrK70l4uA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 43CDE80DE7;
	Fri, 25 Dec 2026 17:34:26 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id EBCD9389
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 17:34:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id DD5346067E
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 17:34:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MS2SxyQHqMXg for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 17:34:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 2D2F360608
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32e; helo=mail-wm1-x32e.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=bWepg22x
Received: from mail-wm1-x32e.google.com (mail-wm1-x32e.google.com
 [IPv6:2a00:1450:4864:20::32e])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2D2F360608
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 17:34:20 +0000 (UTC)
Received: by mail-wm1-x32e.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a14so33706665e9.1
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 09:34:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798220059; x=1798824859;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OKBJH4Na4qaNW1GQX9wq5XcINQnEzpybPYx38TFCI0c=;
 b=bWepg22x9cyaAvA6g9EQ2pzZTjFgowwDUpEdcIcJ2D2sG2lnuXxReXHf/fFUbgtwXk
 H8Ak5Xtdt/E7MTperbwO6H4LJN74WVGFirKXaGXROCzzKcyqE0G9KXPRm53IWwaxHBKi
 6dxxrWiGonO6ivDSZ1CM4pCXXisF/98veDZPM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798220059; x=1798824859;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=OKBJH4Na4qaNW1GQX9wq5XcINQnEzpybPYx38TFCI0c=;
 b=uC83D0UyawR+Bn4MPt+/mmlrJU8jsc9pUojyBKMK3f85ex/uGM5UcnjpUkvyaDlkLG
 L7sOYYL7UocfsGaQgo4YSg4bJxMSGo7Za3bCHLkb70qxN0d9t0iLmxDxu4P5J8d/ZuBI
 fdvE7TcTR3yCtol6+RVXgN1TZAOfjcOgqj018DPlRtUGKNJxZ8YDSjZQVgKUJ3l6Alzk
 gDNsSe2JqIFFBh5WlKqNaALeSOY5wUdbX8/sPU46480aTWi96MywiiP+8tH9BY09lh97
 x6BbMppQJceHIs0l1aJHoLWev5MtHPA7Es1yYB/2Fi6SimnNlmTMFP2jI7gnma5QHvv6
 0TtA==
X-Gm-Message-State: AB4q+uHTjIRx+uVVo5nnEfj3Ye64e13SMAWBJWmPAEcX51qLzbH7tMD6
 SFx0mPiUd5sXaWTBpQ+Lwk1gO5vqK3jnNGN41SNhiHI8f1IRFsY0nOYm5DVCW4NNug6z78LZqmg
 TCbUAyQ0=
X-Gm-Gg: AZFdTZeOJ6VPMn+JJM+MHkYL21N9UZps6zv4ysNAcQtXPG/dPLBgdyihwWBB2LL5KVw
 KR38SZmWhf1b5Ptp7wyK9EtkvOfpZGQGVMcKK6joeqx3tsuIVJAfhNxGTsPpaSQQu8KT3iGlKwA
 li4B+kTJoWWSO6ww3rBzMrSLOaVvJIMIulljeTlHx5/nCv2Lfjxz4LBhzipaZlyHYbM2UK5MEp1
 ukBcpSQuS75WC5V+PxDl9O9QhdOFQUWEaAP2dOQqiu1ObRGznPqfkY7lmbwpFdYdDB0G/vrRFWQ
 81eA1yUOep1bTbOkZtWL4tMAfX6X14nl+wtcNIIJbPwOzUf6LIXKvhmgW1Efwu0rUKEiigfj3IU
 r5+l32pvTSiGKMQHV++POH/UuleR1xjHendibxpEhqnzgXy/ByN5MR7eWkeH6KsXsZcS3XfOHyD
 DuOUJGEmygQK07tmT5K14GSWd3vfr526oig9WH0U9O8Lio75L4S+MNCLaGeD1mNKDrdkEE8XFmd
 hRVISOvIY/NlJqrCCRTRIx07XVLRZhFqtVmDb8yxi9jyVRi+d9lxH7kxrDfGGydHheuNs0kEFvK
 VXR6q9kxq3CYyV3atD4yvWWkPNiC1qfNgbCZ+dtdzS6BDsSE4VOKsyBugjZPtrpRz4PCnyucl0U
 rNrMhHtZNHDfRXMN3MoX2i5PSQ6C7Hka5jHzpuBo3PjVSwmDg90F2wwRSra3qoYaAH+uU+0Pi
X-Received: by 2002:a05:600d:6504:20b0:4bd:d38b:41be with SMTP id
 5b1f17b1804b1-4bdd38b46famr127889565e9.24.1798220058784; 
 Fri, 25 Dec 2026 09:34:18 -0800 (PST)
Received: from panicking.amarulasolutions.com
 (mob-31-26-99-80.net.vodafone.it. [31.26.99.80])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdcc57fe06sm332784635e9.1.2026.12.25.09.34.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 09:34:18 -0800 (PST)
From: Michael Trimarchi <michael@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: linux-amarula@amarulasolutions.com, thomas.petazzoni@bootlin.com,
 Michael Trimarchi <michael@amarulasolutions.com>
Date: Fri, 25 Dec 2026 18:33:48 +0100
Message-ID: <20261225173408.3993363-4-michael@amarulasolutions.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225173408.3993363-1-michael@amarulasolutions.com>
References: <20261225173408.3993363-1-michael@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 03/22] sstate-cache: add artifact capture,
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add capture-overlay.sh with helpers to capture install outputs from
tracked file and directory lists (or optional rootless OverlayFS),
restore phase tarballs, reconstruct file lists, and publish and verify
completion manifests. Manifests record artifact checksums and sizes,
origin output paths, and paths deleted by the package.

Assisted-By: LLM
Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
---
 support/scripts/capture-overlay.sh | 470 +++++++++++++++++++++++++++++
 1 file changed, 470 insertions(+)
 create mode 100755 support/scripts/capture-overlay.sh

diff --git a/support/scripts/capture-overlay.sh b/support/scripts/capture-overlay.sh
new file mode 100755
index 0000000000..8d47213bde
--- /dev/null
+++ b/support/scripts/capture-overlay.sh
@@ -0,0 +1,470 @@
+#!/usr/bin/env bash
+# sstate-cache artifact capture, restore and manifest helper.
+#
+# v2 adds OverlayFS-based capture (kernel intercepts writes during install),
+# with file-list-based tar as fallback for systems without user namespaces.
+#
+# Subcommands:
+#   check                          Test if OverlayFS capture is supported
+#   restore --tarball --dest       Extract cached artifact to destination
+#   capture --file-list --output --dest  File-list-based tarball creation
+#   overlay --dest --output --script     OverlayFS-based capture
+#   overlay --dest --script --no-artifact  OverlayFS run/sync without tarball
+#   filelist --tarball --package --output
+#                                  Reconstruct a pkg_size file list from a tarball
+#   manifest-publish --dir --package --hash --phases --base-dir --host-dir \
+#       --staging-dir --target-dir --binaries-dir [--deletions <phase>:<file>]
+#                                  Atomically publish the completion manifest
+#   manifest-verify --manifest --package --hash --phases --dir
+#                                  Verify a cache entry is complete
+#
+# Usage:
+#   capture-overlay.sh check
+#   capture-overlay.sh restore --tarball <file> --dest <dir>
+#   capture-overlay.sh capture --file-list <file> --output <file> --dest <dir>
+#   capture-overlay.sh overlay --dest <dir> --output <file> --script <file>
+#   capture-overlay.sh manifest-publish --dir <dir> --package <name> \
+#       --hash <hash> --phases "<phase> ..." --base-dir <dir> --host-dir <dir> \
+#       --staging-dir <dir> --target-dir <dir> --binaries-dir <dir> \
+#       [--deletions <phase>:<file> ...]
+#   capture-overlay.sh manifest-verify --manifest <file> --package <name> \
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
+sstate_overlay_capture() {
+    local dest="$1" output="$2" script="$3"
+
+    if [ ! -f "$script" ] || [ ! -s "$script" ]; then
+        echo "ERROR: install script not found or empty: $script" >&2
+        return 1
+    fi
+
+    mkdir -p "$dest"
+
+    # Create temp dirs for overlay upper and work layers
+    local tmpdir upper work
+    tmpdir=$(mktemp -d /tmp/sstate-overlay.XXXXXX)
+    upper="$tmpdir/upper"
+    work="$tmpdir/work"
+    mkdir -p "$upper" "$work"
+
+    # The install script runs inside a user+mount namespace where
+    # OverlayFS is mounted over $dest, intercepting all writes to $upper.
+    local rc=0
+    if ! unshare -Urm bash -c '
+        dest="$1"; upper="$2"; work="$3"; script="$4"
+        mount -t overlay overlay -o lowerdir="$dest",upperdir="$upper",workdir="$work" "$dest" || exit 1
+        bash "$script"
+        ret=$?
+        umount "$dest" 2>/dev/null || true
+        exit $ret
+    ' _ "$dest" "$upper" "$work" "$script"; then
+        rc=1
+    fi
+
+    # Package the captured files and sync them to the real destination
+    if [ "$rc" -eq 0 ]; then
+        # OverlayFS represents deletions as character device whiteouts in the
+        # upper layer. Apply those deletions to the real destination and strip
+        # the whiteout nodes before creating the tarball.
+        local whiteout rel
+        while IFS= read -r -d '' whiteout; do
+            rel="${whiteout#"$upper"/}"
+            case "$rel" in
+                ""|/*|*..*) continue ;;
+            esac
+            rm -rf -- "${dest:?}/${rel:?}"
+            rm -f -- "$whiteout"
+        done < <(find "$upper" -type c -print0 2>/dev/null)
+
+        local out_abs="" tmpout=""
+        if [ -n "$output" ]; then
+            mkdir -p "$(dirname "$output")"
+            out_abs="$(cd "$(dirname "$output")" && pwd)/$(basename "$output")"
+            tmpout=$(mktemp "${out_abs}.tmp.XXXXXX")
+
+            # Create tarball from upper layer (atomic via tempfile+rename).
+            # Empty upper layers produce a valid empty tarball so that the
+            # package's expected phase set is still complete.
+            if [ -n "$(ls -A "$upper" 2>/dev/null)" ]; then
+                if ! ( cd "$upper" && tar czf "$tmpout" . ); then
+                    rm -f "$tmpout"
+                    echo "ERROR: failed to create OverlayFS sstate tarball: $output" >&2
+                    rc=1
+                fi
+            else
+                if ! tar czf "$tmpout" --files-from /dev/null; then
+                    rm -f "$tmpout"
+                    echo "ERROR: failed to create empty OverlayFS sstate tarball: $output" >&2
+                    rc=1
+                fi
+            fi
+        fi
+
+        # Sync captured files to the real destination
+        # --no-owner --no-group avoids chown/chgrp failures in user namespaces
+        if [ "$rc" -eq 0 ] && [ -n "$(ls -A "$upper" 2>/dev/null)" ]; then
+            if ! rsync -rlptDH --no-owner --no-group "$upper/" "$dest/"; then
+                echo "ERROR: failed to sync OverlayFS files to $dest" >&2
+                rc=1
+            fi
+        fi
+
+        if [ "$rc" -eq 0 ] && [ -n "$tmpout" ]; then
+            mv -f "$tmpout" "$out_abs"
+        fi
+        if [ "$rc" -ne 0 ] && [ -n "$tmpout" ]; then
+            rm -f "$tmpout"
+        fi
+    fi
+
+    rm -rf "$tmpdir" 2>/dev/null || true
+    return $rc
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
+check)
+    if ! unshare -Urm true 2>/dev/null; then
+        echo "unsupported"
+        exit 0
+    fi
+    tmpcheck=$(mktemp -d /tmp/sstate-overlay-check.XXXXXX)
+    mkdir -p "$tmpcheck/lower" "$tmpcheck/upper" "$tmpcheck/work" "$tmpcheck/merged"
+    if unshare -Urm bash -c '
+        mount -t overlay overlay \
+            -o lowerdir="$1",upperdir="$2",workdir="$3" "$4" 2>/dev/null || exit 1
+        umount "$4" 2>/dev/null || exit 1
+    ' _ "$tmpcheck/lower" "$tmpcheck/upper" "$tmpcheck/work" "$tmpcheck/merged" 2>/dev/null; then
+        echo "supported"
+    else
+        echo "unsupported"
+    fi
+    rm -rf "$tmpcheck"
+    ;;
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
+overlay)
+    DEST=""
+    OUTPUT=""
+    SCRIPT=""
+    NO_ARTIFACT=0
+    while [ $# -gt 0 ]; do
+        case "$1" in
+            --dest)   DEST="$2"; shift 2 ;;
+            --output) OUTPUT="$2"; shift 2 ;;
+            --script) SCRIPT="$2"; shift 2 ;;
+            --no-artifact) NO_ARTIFACT=1; shift ;;
+            *) echo "ERROR: unknown overlay arg: $1" >&2; exit 1 ;;
+        esac
+    done
+    [ -z "$DEST" ] && { echo "ERROR: --dest required" >&2; exit 1; }
+    [ -z "$SCRIPT" ] && { echo "ERROR: --script required" >&2; exit 1; }
+    if [ "$NO_ARTIFACT" -eq 0 ]; then
+        [ -z "$OUTPUT" ] && { echo "ERROR: --output required" >&2; exit 1; }
+    else
+        OUTPUT=""
+    fi
+    sstate_overlay_capture "$DEST" "$OUTPUT" "$SCRIPT"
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
+    echo "Usage: $0 {check|restore|capture|overlay|filelist|manifest-publish|manifest-verify}" >&2
+    exit 1
+    ;;
+esac
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
