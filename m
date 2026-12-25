Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DD5C606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 17:34:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=g1yIPSnz;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=lIueyTNB
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 53E1B60608;
	Fri, 25 Dec 2026 17:34:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yefeiT6RueNQ; Fri, 25 Dec 2026 17:34:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org A43246064D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798220067;
	b=GlFmRXGY3NdbnqvaAcCk7xjdcMcZ/JBma1b0298x6fsCUML05FGAIReztgciQTay7j9d
	 bnTbbD1Z6Ildm5AVMdR6rQ3pmTwUW8uhSfQysdYdHTcsoujvqIugErZMl+ScIqCMGR9We
	 LvWv2PwFz34pNRkGE5QtzyIfggkmy/zB6o0YxVBFeu7mYNiyOqQcdH79B/gNfr5Wk3AfC
	 rrgScp7yjT/xr2L2qKMXkloax3F4AdwTzzj4cvJUSKJ/Nmk+eZ2Ami5lPrTbargqTtdTi
	 7eemtu125CvVStfXlCDLk3+DapQ4ogpPT5wZFIBpkMrDai0hPfBwH05VWK9xm7WEPSQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798220067;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=TESTnJ2Y1Q1BlYEr+m1NUmHy3c1EU/wmsx/W6BfGqbU=;
	b=XiBepO1Ty1WgUZttv0aBzG3qT2qq2faDqtfuZuWcrV9IftHlcBvjHI1KUmPtAwutExha
	 gTbPHT6U3Kzywh2xZo70BJB8mMYDW+RdttqpqtAMyOKqp3UPkyOxGmmMDbxZMj/u+st9N
	 gZETeUXSHqeTJwz7DcgCDZogmzfXsg72mgq8kqNnFcMu9MGV5d/j7vRvdkxekk8KpQVWf
	 NMRkzVdrfBh7cRRdgd5JUFMdkiqHZw0olLFhVKML6pSs65p9TWXUfpE0D6GcHwXzKsYW9
	 3tYJGmdDX7xajEu+6ooqcO3CjhLapM1YV7uPqlynlKh1Yb0+NR8YZmRcxhkusUxYGZw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=lIueyTNB;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798220067;
	bh=TESTnJ2Y1Q1BlYEr+m1NUmHy3c1EU/wmsx/W6BfGqbU=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=g1yIPSnzbHOB3euXWJDMWw1J4jyXc50Mz8wK09ob7xD4vUyljTgUtCNuQPuZ2p0Vr
	 4WEwIhWDG3xbt6ETnzCKEWMtG16B14BBZLLgYf+2WkWc9gmTwfypw4s8iD9zdLbDiM
	 NT+X0lExviRmb+hxGfrd945DCf2Th9QnsNG3DJ9DXJg6Mrtub27zg1zOCJQezky70k
	 1MlrUl4EId+yL5O9+CsrcNz49u4f/Ix3lJjo98olZhH1AkqwjHhj0YxZC5gh3nJeBJ
	 TEE/TdK/iCXW11DdE0MS7gHDs4DyCuio7i0OH+/TBkqHzYeP+Q2tEW16eqsSdfjYDm
	 y9kJ42vKQCYHA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A43246064D;
	Fri, 25 Dec 2026 17:34:27 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 13CC7389
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 17:34:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E99F66063E
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 17:34:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lzvGDj541qQp for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 17:34:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 9E3C46065F
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32a; helo=mail-wm1-x32a.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=lIueyTNB
Received: from mail-wm1-x32a.google.com (mail-wm1-x32a.google.com
 [IPv6:2a00:1450:4864:20::32a])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9E3C46065F
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 17:34:22 +0000 (UTC)
Received: by mail-wm1-x32a.google.com with SMTP id
 5b1f17b1804b1-4bd8c5f3c53so25822855e9.0
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 09:34:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798220060; x=1798824860;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=eLP3pSMLqaKlbeU+R9MHt09rKQSOcSg8Li2YkJycXD8=;
 b=lIueyTNBx5WKxbmL0MS23sDNT1Do0WE7Ae6d3adexxiDmMphyke/oEMOwvKUN7IRcZ
 W/V9dJsn+NGJ9nIzTnRVQfaZkK1ohOoFY9maGmY5Vw6Ypk14DP0h/7RLZWFfK0rlbUB3
 TwANf8bVt0vd5KfNeTmS+ogt3PL5nzaOPNPME=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798220060; x=1798824860;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=eLP3pSMLqaKlbeU+R9MHt09rKQSOcSg8Li2YkJycXD8=;
 b=Tp0GOMHDY22WGw+QvTAqSaeigQX1+SuUSurUqWFdbN7Q+inpaOnQoEoF3IjS1QHjdn
 PwqPOU4FulI9EcxRZpLkg7EqUgCHacnSYaRPtnaq/8E/MqsRWtGX5aFWSTZONeO9IqV9
 /fbLFkVuPJeCak/Vt8YsemLam8XEL1Pxo34Og5XsdRR7x5pBFr8Xdhmd+OWu4+fCan9O
 oG9d7SgyZmbGb+XcqkqocR31/v/vwY3Zo5SPk6RAEwHQOEQp0L6p4MNJswK0qFGbc0M9
 Dq6hRGzUghELup5rV4u+JBK9yWNBUzxFN/6QGU8mHRIox6F2SOq8gYnQjiGuLmZUePrn
 frtA==
X-Gm-Message-State: AB4q+uFQUPPIhQo0pgMXul6MgKiad/86/4SSRo7kMod4i9cgzjVdTMTv
 v1iW/1kVwVUV6AGVU8HD0BvOZCAJdNL7jklS3W+Bv03Wkz5KEsuAFHBzrpUEh9KMSviwbPFHyRG
 zi4nUA2U=
X-Gm-Gg: AZFdTZcA9FGgj/L6eP5A6d6xOGnhwLK6GZK2fe3h+rfJt5UrnG/THTj1PYU4cvwSoVk
 ctGUnkgSm8b1vLfPyyOT+v28weU78TmAAu9gDq+Z38IFKQshDp8pKlStvBP8dTPHQ3ng4wq78tS
 UCRYKqWRwpTyrB/PrusBWKN1RL3+if5IJJ4QOsMXP1YCkOkrUMpHLW89gBRpAwCKgHY6oSQV6eR
 m6xEKroaG0eSvv8554RBQ40B4qmudEzj7052vCRHM7zI/MofwnAQkdiDERzoNsVX3nEgpuzDQkS
 /bmHCjmedvTs8yBm8C0ejxK5u0D4nZpckjKv9V5G8e3mXrRlKtwDpQuHrM0+eo7bMbVpckAi6QF
 a+q4xEYG8jA7TeBL7rdT6PL7ir/joQNu81a9qq+P1gYy/9xHOXjMUKyVyyquhDyKp5RRh1vQAXQ
 1TVGGerI+vPeb+eRlwEjkrDmr10d5uPtSNRoIwgaz1jsj3qKjZEyIB9uHejlGDZPMUjLYtzuaUt
 AIq5SWyPPgljZ9z0xPvkB0knwHRIjcHKlo8TUI1+yKiOGkhxqPcUqjyTevoadEuNIaVmNHwk2ja
 47ahAe8dL8nYGNE/NwewD5KeeWSIoWZyf67UY6hyJgaZpwgMg/RljjjShOjzo+YNKX1LYEI+mQR
 ML0+qhRPMJX6ptnwHd2TMSbAxnfXz6fQfSa74rWmexu6FdH0FYlarIo1jYXrCIjbxSi0X/bap+l
 92olHYZD2dIoiuDWBsoQ==
X-Received: by 2002:a05:600c:6287:b0:4bb:e7b4:31e8 with SMTP id
 5b1f17b1804b1-4bdcf80a2f5mr213874725e9.0.1798220060352; 
 Fri, 25 Dec 2026 09:34:20 -0800 (PST)
Received: from panicking.amarulasolutions.com
 (mob-31-26-99-80.net.vodafone.it. [31.26.99.80])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdcc57fe06sm332784635e9.1.2026.12.25.09.34.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 09:34:19 -0800 (PST)
From: Michael Trimarchi <michael@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: linux-amarula@amarulasolutions.com, thomas.petazzoni@bootlin.com,
 Michael Trimarchi <michael@amarulasolutions.com>
Date: Fri, 25 Dec 2026 18:33:49 +0100
Message-ID: <20261225173408.3993363-5-michael@amarulasolutions.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225173408.3993363-1-michael@amarulasolutions.com>
References: <20261225173408.3993363-1-michael@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 04/22] sstate-cache: add artifact relocation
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
 support/scripts/sstate-relocate.sh | 304 +++++++++++++++++++++++++++++
 1 file changed, 304 insertions(+)
 create mode 100755 support/scripts/sstate-relocate.sh

diff --git a/support/scripts/sstate-relocate.sh b/support/scripts/sstate-relocate.sh
new file mode 100755
index 0000000000..301aa64272
--- /dev/null
+++ b/support/scripts/sstate-relocate.sh
@@ -0,0 +1,304 @@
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
+for i in "${!SORTED_OLD[@]}"; do
+    SED_ARGS+=(-e "s|$(escape_sed "${SORTED_OLD[$i]}")|$(escape_sed "${SORTED_NEW[$i]}")|g")
+done
+
+is_elf() {
+    local magic
+    magic=$(LC_ALL=C head -c4 -- "$1" 2>/dev/null || true)
+    [ "$magic" = $'\x7fELF' ]
+}
+
+file_has_old_path() {
+    local path="$1" old
+    for old in "${SORTED_OLD[@]}"; do
+        if LC_ALL=C grep -IqF -- "$old" "$path" 2>/dev/null; then
+            return 0
+        fi
+    done
+    return 1
+}
+
+process_text_file() {
+    local path="$1"
+
+    file_has_old_path "$path" || return 0
+
+    local mode
+    mode=$(stat -c %a -- "$path")
+    chmod u+w -- "$path"
+    if ! sed -i "${SED_ARGS[@]}" "$path"; then
+        chmod "$mode" -- "$path"
+        return 1
+    fi
+    chmod "$mode" -- "$path"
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
+    local patchelf_bin="$PATCHELF"
+    local tmp_patchelf=""
+    if [ -n "$PATCHELF" ] && \
+       [ "$(readlink -f -- "$path")" = "$(readlink -f -- "$PATCHELF")" ]; then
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
