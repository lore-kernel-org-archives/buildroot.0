Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7BE2606A695
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 17:35:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=TvjDxKmr;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=XCmnD7Kk
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C46EC607D5;
	Fri, 25 Dec 2026 17:35:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hgq26Hz4T4BO; Fri, 25 Dec 2026 17:35:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 8D55C60A7C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798220094;
	b=IM1ib06CYv57UwgyDkLAi7KwNAKjOCPGkmW7kjwsUIxAFh8qkFVvN/R9zTpRQS6nwwFa
	 26t4i7uPgyCJ4w6xwCjNwmwmAOS0Ku6Wf+uUbMLjK3CtKykwYh+ogB0ubWvpwuLSXvlhD
	 eQ6w9Nop5VnMnwNJPYrt7YcOQmGvIJyaszdEX/7+DFCCS2/IyaADqDpNgaRBhIsnvYE4I
	 DCPuibJNm9/vWRN2tbut7TnegiKrpt2n415gZht2r5slqIF0DxrjiJ59NMxiWEUp82V12
	 P8nRey5gZDzp/dFuVtEapSWX7IXPMBhMH3n4PBNAR1Pzpmc3FkMqeluiua3LlXNd38A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798220094;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=qj+j4tWC4HkHhw6zLZGpbFLsMBcYvUpZ1Kkgsn/Jc2A=;
	b=e8sGzZvSyylffUKDf1nuShupbG4fUT64C801PI/HbpKAsVxVY5pjBSXvk2Mpx2prjXVR
	 EobhO9yptpPxU7tsaRRL+fOo2SHONKEM6Cjnk3Nd9bicnOW38Ym9koYCx67049cEagbXc
	 3W/pT8HRYLAJSxYQBp8TuyXT4PtTqvVdd9m9iey/Qm0pAyFP1mSQ4for7eUfpC3ZQwYS4
	 fJiMgC3o2SOq6iP9IKx33ss1B+Bz4/6GuLsIEkFOzaOVEcuHxPi1coNTvVocTQ5kv9Uuv
	 f4aktHFHntAhnSxqf4mkldQSvqRTJCw7na/iHz9iXO+yyzmwTiobdG/QDSAzieSJ0+A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798220094;
	bh=qj+j4tWC4HkHhw6zLZGpbFLsMBcYvUpZ1Kkgsn/Jc2A=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=TvjDxKmrQtzZvAGFQXzbOqOdYFdaGLdoV9x3j+ykXebM2OOyWXt572KKz15LgJJFn
	 x1ydId7hLkYdx0IrRlA09YNuey2/6yQNAFvDwxF8NUQP8D41MLzWD1zoBgBwa+JYTe
	 f3ju5p5dn+J76MjKQ33+l1xmC5e/FoOF6X2IBhoFR1OG5TvwM4TxzMDqPKyWVrpXJH
	 lH8TN3vXIDTI1C+Q3CAhtZ+jUaUanPYUklGTGnS/MYa14Ddpr/t5VJnhv48xHUshI8
	 IJpOO8ciOodQDBv68voygFgPzhnZAfJ80vTsSM8WADtlPQKlyJoCnRRDPlFkAK8gHZ
	 Esd8ppi0SZyyw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8D55C60A7C;
	Fri, 25 Dec 2026 17:34:54 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id DE5F0389
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 17:34:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C4318406BE
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 17:34:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mlX5X_m8Ctte for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 17:34:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 28FA740698
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::329"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::329; helo=mail-wm1-x329.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=XCmnD7Kk
Received: from mail-wm1-x329.google.com (mail-wm1-x329.google.com
 [IPv6:2a00:1450:4864:20::329])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 28FA740698
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 17:34:49 +0000 (UTC)
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4bba5e17cbeso29189555e9.1
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 09:34:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798220088; x=1798824888;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3Rv3U+8BeANwhWEG7EUVTeEoBg+5PYxo9VX1ieF7nW0=;
 b=XCmnD7KkhzWC6TKMGtRrxjhLuJyuD4LdxsRCBBL1rOav8MpTK/aQ4kAoNl7kjukXRB
 SUjVSL5JBGC5aG02yaF3+ul8jL9KtH6PDpuXvRWyAS3Irz4yAIBsXXNxOJi6nuLQb/AY
 XCdKYTiB56/Wlfn2rNolkV+I0Mwv4EYSAGOAA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798220088; x=1798824888;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=3Rv3U+8BeANwhWEG7EUVTeEoBg+5PYxo9VX1ieF7nW0=;
 b=TdZJfGPPr6SI84JnFFouUtMDih02Asz75tTBku6qtoaX7R8f5D+1uWzxP/QHnNdHkf
 9XFESnrADZspJcAHObrml7Hjq2jQFqEZ+c1AS0mkQW1G5F+gStglbRARMf8fs2rHLZpX
 a5Y6ouOKIOLRV7WEw9ah4zzqAsknrybSt+g69eUU2wBYRP5j68PT3KhRa0yCbVgJOlFf
 9YWK8A544mBmjDvql3CsENdgmGB9XWPauCkpjACeuJhqkXu+fn3Cor8CW7oZh13BNq0z
 XIyi1QT8Gmpn8q4U/C9ZgXE21YFA6151LqGVqMLZwr6EFCwPIfx01vyCUyUB/5FSnjOy
 7Bjg==
X-Gm-Message-State: AB4q+uHqbTVKUyeTbAbmz9rhl726EtCLtdWVUOpToaPHio5rzqo4M5Di
 NZYlK5hDHspaX4mEUKzrQbJmIGyBntVYgcVQmmD+gZpuVeDbpA8LY37N0WCPEKIpAp5FIvNu3Dh
 xIRd050s=
X-Gm-Gg: AZFdTZdO5i2kysIKuRoNTvEhwThR6ck8Li7oeH1ijnV3SiLDCDfKkvwA0pvzbpcS29w
 tsrfMRSexhpl2k4HlFW2uc+1IvRGVcskqx0RzeYmv0kNmgZcVew4RacGNeg8xHowfpoBcLrnaXa
 3Rt43X1JYq0PEI6Y0uAVTGrXYSJheWj27/PDJxtEN9bw7SiDKJZcf/2e7W+7CYb9n3GAhI9QHHK
 dGC4Foj09VAbV77x/MEYAv9QL9xdJqJIpQcPla4I/O26dwa4nH7R6BfVby8ECxNKGVM7vrGtjrn
 +OkWSh8dUm/kFNnDzplrXlPtoYvc9tcZsGyzpcYlg4xTsequsBPBPKAADNB9y5fjlZsLCMX/R2P
 LIltGIpkeZbWm2mdsA3BYVBDVRjgdOgCTInfEntS20vTt/LOB9vwix7xri19Z9IKXIdOcymB192
 GLgnZ9oM2a+ygeeTMipTK0XV0S2g0kFjgv9BjiciqGYTuCfLlqFKfkZuo1vVRvfOsZCpABxMZxl
 2FC7hXV2k3DwBTEm3ysmSoe2HwpPaApfynmARN92Xql+Qx7wKpWowI4ioXIgP5BH8ISZcBizi6a
 SKwUxmICizEsS89eJlYW6Y4XuyrSUNjTh7v7Q+Eu9V2/KGF/RzdD7OGCzyxpv5aRUX1yoArCDb+
 SzSvwbd9gfQ+1ZyhYvEveOnehmtk3GtK0n9BQh5VXLsvezFUubtMD5PiVMtVP4XTfkqDIECtP
X-Received: by 2002:a05:600d:82e3:b0:4bd:d38b:41fa with SMTP id
 5b1f17b1804b1-4bdd38b463dmr195472665e9.24.1798220087727; 
 Fri, 25 Dec 2026 09:34:47 -0800 (PST)
Received: from panicking.amarulasolutions.com
 (mob-31-26-99-80.net.vodafone.it. [31.26.99.80])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdcc57fe06sm332784635e9.1.2026.12.25.09.34.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 09:34:46 -0800 (PST)
From: Michael Trimarchi <michael@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: linux-amarula@amarulasolutions.com, thomas.petazzoni@bootlin.com,
 Michael Trimarchi <michael@amarulasolutions.com>
Date: Fri, 25 Dec 2026 18:34:03 +0100
Message-ID: <20261225173408.3993363-19-michael@amarulasolutions.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225173408.3993363-1-michael@amarulasolutions.com>
References: <20261225173408.3993363-1-michael@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 18/22] sstate-cache: support Docker builds with
 host environment signatures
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

Host packages are built with the build machine's compiler and libraries,
but their signatures did not account for the host environment. A host
package built inside the Buildroot Docker image could therefore be
restored outside the container even when the container toolchain or
operating system is incompatible.

Add sstate-host-env.sh to collect a canonical host fingerprint: host
architecture and system, OS distribution ID and version from
/etc/os-release, libc version, host C/C++ compiler versions and target
triple, and host linker version. compute-hash.sh includes this block in
the signature when --host-env is passed, and pkg-generic.mk passes it
only for host packages. Bump the signature schema to sstate-hash-v7.
Target packages inherit host environment changes transitively through
their host package dependencies.

Teach utils/docker-run to share the sstate cache between host and
container: resolve the cache directory from BR2_SSTATE_CACHE_DIR or the
Buildroot configuration (expanding $(HOME) with the host home), create
it, bind-mount it at the same absolute path and export
BR2_SSTATE_CACHE_DIR to the container command. Add unit tests for both
the host fingerprint and docker-run cache mount behavior.

Assisted-By: LLM
Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
---
 package/pkg-generic.mk               |   1 +
 support/scripts/compute-hash.sh      |  29 ++++++-
 support/scripts/sstate-cache-test.sh | 112 +++++++++++++++++++++++++++
 support/scripts/sstate-host-env.sh   |  56 ++++++++++++++
 utils/docker-run                     |  54 +++++++++++++
 5 files changed, 248 insertions(+), 4 deletions(-)
 create mode 100755 support/scripts/sstate-host-env.sh

diff --git a/package/pkg-generic.mk b/package/pkg-generic.mk
index 1eb6bfcdee..11908e785e 100644
--- a/package/pkg-generic.mk
+++ b/package/pkg-generic.mk
@@ -296,6 +296,7 @@ define sstate-compute-hash
 		--state-dir "$(SSTATE_STATE_DIR)" \
 		--log-dir "$(SSTATE_HASH_DIR)" \
 		--output "$(@D)/.sstate-hash" \
+		$(if $(filter host,$($(PKG)_TYPE)),--host-env,) \
 		$(foreach name,$(BR2_EXTERNAL_NAMES),--external-root '$(name)=$(BR2_EXTERNAL_$(name)_PATH)') \
 		$(if $(filter local,$($(PKG)_SITE_METHOD)), \
 			--local-src '$(call qstrip,$($(PKG)_SITE))', \
diff --git a/support/scripts/compute-hash.sh b/support/scripts/compute-hash.sh
index 471501f544..bb382429bd 100755
--- a/support/scripts/compute-hash.sh
+++ b/support/scripts/compute-hash.sh
@@ -12,6 +12,8 @@
 #   - the source tarball, extra downloads, a local site source tree, or an
 #     override source directory
 #   - the state signatures of the package dependencies
+#   - for host packages, a fingerprint of the host build environment
+#     (architecture, OS, libc and host compiler/linker versions)
 #
 # Only content hashes and logical (repository- or external-tree-relative)
 # file names are written to the hashed stream; absolute build paths are
@@ -20,7 +22,7 @@
 #
 # Usage:
 #   compute-hash.sh --pkg-name <name> --pkg-dir <dir> --config <file> \
-#       --state-dir <dir> --output <file> [--log-dir <dir>] \
+#       --state-dir <dir> --output <file> [--log-dir <dir>] [--host-env] \
 #       [--source <file>] [--local-src <dir>] [--override-src <dir>] \
 #       [--external-root <name>=<dir> ...] \
 #       [--patch <file> ...] [--extra-file <file> ...] [--dep <name> ...]
@@ -34,7 +36,10 @@
 
 set -euo pipefail
 
-SSTATE_HASH_SCHEMA="sstate-hash-v6"
+SSTATE_HASH_SCHEMA="sstate-hash-v7"
+
+SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
+HOST_ENV=0
 
 PKG_NAME=""
 PKG_DIR=""
@@ -208,6 +213,8 @@ while [ $# -gt 0 ]; do
             LOG_DIR="$2"; shift 2 ;;
         --output)
             OUTPUT_FILE="$2"; shift 2 ;;
+        --host-env)
+            HOST_ENV=1; shift ;;
         --source)
             SOURCE_FILE="$2"; shift 2 ;;
         --local-src)
@@ -362,7 +369,21 @@ else
     echo "NO_CONFIG" >> "$INPUT_FILE"
 fi
 
-# 5. Source: main tarball, additional source files, or override source tree
+# 5. Host build environment fingerprint (host packages only)
+if [ "$HOST_ENV" = 1 ]; then
+    echo "=== Host environment ===" >> "$INPUT_FILE"
+    printf 'section host-env\n' >> "$INPUT_FILE"
+    if [ ! -x "$SCRIPT_DIR/sstate-host-env.sh" ]; then
+        echo "ERROR: host environment fingerprint script not found" >&2
+        exit 1
+    fi
+    if ! "$SCRIPT_DIR/sstate-host-env.sh" >> "$INPUT_FILE"; then
+        echo "ERROR: failed to collect host environment fingerprint" >&2
+        exit 1
+    fi
+fi
+
+# 6. Source: main tarball, additional source files, or override source tree
 echo "=== Source ===" >> "$INPUT_FILE"
 printf 'section source\n' >> "$INPUT_FILE"
 if [ -n "$SOURCE_FILE" ]; then
@@ -395,7 +416,7 @@ if [ -z "$SOURCE_FILE" ] && [ ${#EXTRA_SOURCES[@]} -eq 0 ] && \
     printf 'NO_SOURCE\n' >> "$INPUT_FILE"
 fi
 
-# 6. Dependency states (cascading invalidation). Dependencies are looked up in
+# 7. Dependency states (cascading invalidation). Dependencies are looked up in
 #    the per-build state directory and must have been hashed already
 #    (pkg-generic orders the dependency hash steps before this one).
 echo "=== Dependencies ===" >> "$INPUT_FILE"
diff --git a/support/scripts/sstate-cache-test.sh b/support/scripts/sstate-cache-test.sh
index 8a6790a99b..8ea8e4801c 100755
--- a/support/scripts/sstate-cache-test.sh
+++ b/support/scripts/sstate-cache-test.sh
@@ -402,6 +402,114 @@ EOF
     pass "local source trees and external make fragments are hashed correctly"
 }
 
+test_host_env_hash() {
+    echo "== host environment fingerprint tests"
+    local tmp="$WORK/host-env"
+    local state="$tmp/state"
+    local logs="$tmp/logs"
+    mkdir -p "$tmp/pkg" "$tmp/bin1" "$tmp/bin2" "$state" "$logs"
+    printf 'DEMO_VERSION = 1.0\n' > "$tmp/pkg/demo.mk"
+    cat > "$tmp/.config" <<'EOF'
+BR2_ARCH="aarch64"
+EOF
+
+    local b ver
+    for b in bin1 bin2; do
+        if [ "$b" = bin1 ]; then ver=1.0; else ver=2.0; fi
+        cat > "$tmp/$b/cc" <<EOF
+#!/bin/sh
+case "\$1" in
+    --version) echo "cc version $ver" ;;
+    -dumpmachine) echo "test-$b-linux-gnu" ;;
+esac
+EOF
+        cat > "$tmp/$b/cxx" <<EOF
+#!/bin/sh
+echo "cxx version $ver"
+EOF
+        cat > "$tmp/$b/ld" <<EOF
+#!/bin/sh
+echo "ld version $ver"
+EOF
+        chmod +x "$tmp/$b/cc" "$tmp/$b/cxx" "$tmp/$b/ld"
+    done
+
+    run_host_hash() {
+        local bin="$1" out="$2"
+        shift 2
+        (cd "$tmp" && \
+            HOSTARCH="test-arch" \
+            HOSTCC_NOCCACHE="$tmp/$bin/cc" \
+            HOSTCXX_NOCCACHE="$tmp/$bin/cxx" \
+            HOSTLD="$tmp/$bin/ld" \
+            "$HASH_SCRIPT" --pkg-name demo --pkg-dir pkg \
+                --config .config --state-dir "$state" --log-dir "$logs" \
+                --output "$out" "$@")
+    }
+
+    local host1 host2 target1 target2
+    host1=$(run_host_hash bin1 out-host1 --host-env)
+    host2=$(run_host_hash bin2 out-host2 --host-env)
+    assert_ne "$host1" "$host2" \
+        "host package hash must change with host environment"
+
+    target1=$(run_host_hash bin1 out-target1)
+    target2=$(run_host_hash bin2 out-target2)
+    assert_eq "$target1" "$target2" \
+        "target package hash must not depend on host environment"
+
+    if grep -RFq "$tmp" "$logs" "$state"; then
+        fail "absolute host environment path leaked into hash logs"
+    fi
+    if ! grep -q '^section host-env$' "$logs/demo-$host1.log"; then
+        fail "host package hash log lacks host-env section"
+    fi
+    if grep -q '^section host-env$' "$logs/demo-$target1.log"; then
+        fail "target package hash log unexpectedly contains host-env section"
+    fi
+    pass "host environment fingerprint invalidates host packages only"
+}
+
+test_docker_run_cache_mount() {
+    echo "== docker-run sstate cache mount tests"
+    local tmp="$WORK/docker-run"
+    local outdir="$tmp/out"
+    local fake_home="$tmp/home"
+    local fake_docker="$tmp/fake-docker"
+    mkdir -p "$outdir" "$fake_home"
+    cat > "$fake_docker" <<'EOF'
+#!/bin/sh
+printf '%s\n' "$@"
+EOF
+    chmod +x "$fake_docker"
+
+    cat > "$outdir/.config" <<'EOF'
+BR2_SSTATE_CACHE=y
+BR2_SSTATE_CACHE_DIR="$(HOME)/sstate-cache-test-docker"
+EOF
+    local run_out
+    run_out=$(HOME="$fake_home" BR2_DOCKER="$fake_docker" \
+        "$TOPDIR/utils/docker-run" make O="$outdir" 2>/dev/null)
+    assert_eq "$(printf '%s\n' "$run_out" | grep -c "^BR2_SSTATE_CACHE_DIR=$fake_home/sstate-cache-test-docker$")" \
+        "1" "docker-run did not export the configured sstate cache directory"
+    printf '%s\n' "$run_out" | \
+        grep -Fq "type=bind,src=$fake_home/sstate-cache-test-docker,dst=$fake_home/sstate-cache-test-docker" \
+        || fail "docker-run did not mount the sstate cache directory"
+    [ -d "$fake_home/sstate-cache-test-docker" ] \
+        || fail "docker-run did not create the sstate cache directory"
+
+    local env_cache="$tmp/env-cache"
+    run_out=$(HOME="$fake_home" BR2_DOCKER="$fake_docker" \
+        BR2_SSTATE_CACHE_DIR="$env_cache" \
+        "$TOPDIR/utils/docker-run" true 2>/dev/null)
+    assert_eq "$(printf '%s\n' "$run_out" | grep -c "^BR2_SSTATE_CACHE_DIR=$env_cache$")" \
+        "1" "docker-run did not honor BR2_SSTATE_CACHE_DIR from environment"
+    printf '%s\n' "$run_out" | \
+        grep -Fq "type=bind,src=$env_cache,dst=$env_cache" \
+        || fail "docker-run did not mount BR2_SSTATE_CACHE_DIR from environment"
+    pass "docker-run mounts and exports the sstate cache directory"
+}
+
 test_manifest() {
     echo "== manifest helper unit tests"
     local tmp="$WORK/manifest"
@@ -1227,6 +1335,8 @@ main() {
         unit)
             test_compute_hash_real
             test_external_and_local_hash
+            test_host_env_hash
+            test_docker_run_cache_mount
             test_manifest
             test_relocate
             test_capture
@@ -1240,6 +1350,8 @@ main() {
         all)
             test_compute_hash_real
             test_external_and_local_hash
+            test_host_env_hash
+            test_docker_run_cache_mount
             test_manifest
             test_relocate
             test_capture
diff --git a/support/scripts/sstate-host-env.sh b/support/scripts/sstate-host-env.sh
new file mode 100755
index 0000000000..07de838165
--- /dev/null
+++ b/support/scripts/sstate-host-env.sh
@@ -0,0 +1,56 @@
+#!/usr/bin/env bash
+# Print a canonical fingerprint of the host build environment.
+#
+# Host packages are compiled for and run on the build machine. Their
+# artifacts must not be restored across incompatible host environments
+# (for example, a Docker container and the host system). This fingerprint
+# is hashed into host-package signatures by compute-hash.sh.
+
+set -uo pipefail
+
+tool_first_line() {
+    local tool="$1"
+    shift
+    local out=""
+    if [ -z "$tool" ]; then
+        printf 'unknown'
+        return
+    fi
+    # shellcheck disable=SC2086
+    out=$(LC_ALL=C $tool "$@" 2>/dev/null | sed -n '1p' | tr -d '\r')
+    printf '%s' "${out:-unknown}"
+}
+
+host_arch="${HOSTARCH:-$(uname -m 2>/dev/null || true)}"
+host_system="$(uname -s 2>/dev/null || true)"
+os_id=unknown
+os_version=unknown
+if [ -r /etc/os-release ]; then
+    os_id="$(sed -n 's/^ID=//p' /etc/os-release | sed -n '1p' | tr -d '"' || true)"
+    os_version="$(sed -n 's/^VERSION_ID=//p' /etc/os-release | sed -n '1p' | tr -d '"' || true)"
+    [ -n "$os_id" ] || os_id=unknown
+    [ -n "$os_version" ] || os_version=unknown
+fi
+
+libc=""
+if command -v getconf >/dev/null 2>&1; then
+    libc="$(getconf GNU_LIBC_VERSION 2>/dev/null | sed -n '1p' | tr -d '\r' || true)"
+fi
+if [ -z "$libc" ] && command -v ldd >/dev/null 2>&1; then
+    libc="$(ldd --version 2>/dev/null | sed -n '1p' | tr -d '\r' || true)"
+fi
+[ -n "$libc" ] || libc=unknown
+
+hostcc="${HOSTCC_NOCCACHE:-${HOSTCC:-gcc}}"
+hostcxx="${HOSTCXX_NOCCACHE:-${HOSTCXX:-g++}}"
+hostld="${HOSTLD:-ld}"
+
+printf 'host-arch %s\n' "${host_arch:-unknown}"
+printf 'host-system %s\n' "${host_system:-unknown}"
+printf 'os-id %s\n' "$os_id"
+printf 'os-version %s\n' "$os_version"
+printf 'libc %s\n' "$libc"
+printf 'hostcc-version %s\n' "$(tool_first_line "$hostcc" --version)"
+printf 'hostcc-target %s\n' "$(tool_first_line "$hostcc" -dumpmachine)"
+printf 'hostcxx-version %s\n' "$(tool_first_line "$hostcxx" --version)"
+printf 'hostld-version %s\n' "$(tool_first_line "$hostld" --version)"
diff --git a/utils/docker-run b/utils/docker-run
index 675e945193..10d4e15439 100755
--- a/utils/docker-run
+++ b/utils/docker-run
@@ -97,6 +97,60 @@ if [ "${BR2_DL_DIR}" ]; then
     docker_opts+=( --env BR2_DL_DIR )
 fi
 
+# Share the sstate cache directory with the host. The environment variable
+# takes precedence; otherwise read the configured path from the Buildroot
+# configuration when sstate-cache is enabled.
+sstate_cache_dir="${BR2_SSTATE_CACHE_DIR:-}"
+if [ -z "${sstate_cache_dir}" ]; then
+    config_dir=""
+    for arg in "$@"; do
+        case "${arg}" in
+            O=*) config_dir="${arg#O=}" ;;
+        esac
+    done
+    if [ -n "${config_dir}" ]; then
+        case "${config_dir}" in
+            /*) ;;
+            *) config_dir="$(pwd)/${config_dir}" ;;
+        esac
+    fi
+    declare -a sstate_configs=()
+    [ -z "${config_dir}" ] || sstate_configs+=( "${config_dir}/.config" )
+    sstate_configs+=(
+        "${MAIN_DIR}/.config"
+        "$(pwd)/.config"
+        "${MAIN_DIR}/output/.config"
+    )
+    for config in "${sstate_configs[@]}"; do
+        [ -f "${config}" ] || continue
+        grep -qx 'BR2_SSTATE_CACHE=y' "${config}" || continue
+        sstate_cache_dir="$(
+            sed -n 's/^BR2_SSTATE_CACHE_DIR="\(.*\)"$/\1/p' "${config}" |
+                sed -n '1p'
+        )"
+        [ -n "${sstate_cache_dir}" ] ||
+            sstate_cache_dir='$(HOME)/.buildroot-sstate-cache'
+        break
+    done
+fi
+if [ -n "${sstate_cache_dir}" ]; then
+    sstate_cache_dir="${sstate_cache_dir//\$\(HOME\)/${HOME}}"
+    sstate_cache_dir="${sstate_cache_dir//\$\{HOME\}/${HOME}}"
+    sstate_cache_dir="${sstate_cache_dir//\$HOME/${HOME}}"
+    mkdir -p "${sstate_cache_dir}"
+    sstate_cache_dir="$(cd "${sstate_cache_dir}" && pwd -P)"
+    docker_opts+=( --env "BR2_SSTATE_CACHE_DIR=${sstate_cache_dir}" )
+    sstate_mount_needed=1
+    for mountpoint in "${mountpoints[@]}"; do
+        case "${sstate_cache_dir}" in
+            "${mountpoint}"|"${mountpoint}"/*) sstate_mount_needed=0 ;;
+        esac
+    done
+    if [ "${sstate_mount_needed}" -eq 1 ]; then
+        mountpoints+=( "${sstate_cache_dir}" )
+    fi
+fi
+
 # Testing the existence of the variable instead of a non-empty value
 # allows passing an empty BR2_EXTERNAL variable to disable currently
 # set external trees.
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
