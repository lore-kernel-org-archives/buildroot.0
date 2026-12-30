Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B355606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 12:51:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=gsAZ/jkM;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=YUdKzkBc
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2981E60757;
	Wed, 30 Dec 2026 12:51:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6OIdS1x7zTKV; Wed, 30 Dec 2026 12:51:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 5FB99607A0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798635027;
	b=V2OpKQavXHgTPqmnDmzK0cMphG140iO95/QcnVacGjnbM/a3jqwAj+Qq8ImjkNe+NwUp
	 NDKKQdRlCoQc+gar3x0XN8WkvXFJhQEaoK7C6w7cjWshZGAnQLfFX+Re2FxAs0p9Y19x+
	 gxNNgK50UoetlWkwuoJMQv3oKqpXv9QunuI8kj802wWwaLpAdFwtE/Zsjara+LY5sPzMm
	 yXTogXlxWa+YT/6sN5N/MPRvNHIR25bWCkmT8S/3a59F5M3oDhbmPPNMebhzW6MlfQchf
	 pFC3BR9kdnJjkOfZpTkjxr/G9ZyaY6j9w/W4Su739b0gURR9Fuwqm6scA22wIOAQFmQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798635027;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=ft5U5qsRLEzei0Tbj8L9quqKdKCVpsi6J62sCJfc2DU=;
	b=h/hXSDP9jMkr81lPWtnqJyf7/3mXHrHuMAlTysve4d403fx1dHbfd309MI+SLhOVPIxI
	 Nn9l67kT+nYJWvghCS0f7E2n000FzYGWjzZD3kLkOANW68HjiM9jmreJU8l8Ryl/hJUPU
	 0rOBn8ZsJ1OmiuUyGSHKmlKYpqcmfOqbFiXdWZDMLcMLFmAIFXhbQ+sTRIWoMFUuniFfU
	 xb69s+90AZmqc7+gG5SLw6V0OHU3Tgjb+TuAKMaIweomR1dQU19RRaFJc05FdBlPqkn6Y
	 /unRKLulws8NxIaz+g6yqXfDfV4Jvg0aFeCM+33zRmXYnheyTDIa+zfqKSyCNcWvJlw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=YUdKzkBc;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798635027;
	bh=ft5U5qsRLEzei0Tbj8L9quqKdKCVpsi6J62sCJfc2DU=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gsAZ/jkMoGcIg3ZQAgQs4wR4ke3IZm8IwehKD2Oi4E8l4akQqt1rFDCUPIdRvo3aG
	 5BT8+7aIi0/qa4jIWxV3GMH1diC9HhB52YWzZweFyZcdfe0hh2JRPWWJi0qtDvFRSF
	 rc9D+BOoCRr/W2wTY8vwTVwg23Uy9VGpZ+oR30uxjbyp4Ww5QiN3/SLCARj8HXBUsj
	 DExO/BnIfkOFLzQbnXFx9n9FMR3SKDWG8S31cK9Nqg43G9Uy0b/MOIoFcKR8CmBCDZ
	 kYt3ISJ9wYBvBRPMDNjHz8IdhMb7l9NlLq42XdxvzjavD2C8BeFNRo3nJ3yEzj8m58
	 Al/chllud0ZNg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5FB99607A0;
	Wed, 30 Dec 2026 12:50:27 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id AD50E91C
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:50:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 880BD607D4
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:50:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id k7xY6e-BkeFt for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 12:50:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 1FFCE6088B
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::336"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::336; helo=mail-wm1-x336.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=YUdKzkBc
Received: from mail-wm1-x336.google.com (mail-wm1-x336.google.com
 [IPv6:2a00:1450:4864:20::336])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 1FFCE6088B
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:49:38 +0000 (UTC)
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-4bdc46187d0so48398565e9.3
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 04:49:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798634977; x=1799239777;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1MLVamr5+FYStVBklK95rPx4Oa6ZTRr/nNEeh/j4Gx4=;
 b=YUdKzkBcECHr1LQBkxRMvJLMeznzAbbvpcWzoAfmvzhiCWnmxDDNhYO8G8gc6pcFGI
 JA5gnFlDraouNHtulXw+wR2J4EQESZU8wkF6P6J1QmeRsWc3RjkoU2KTwsu4F0kwIQGs
 oWXmSWbnmWIvY+LHzUvUijCRt4qB14ajF6oz4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798634977; x=1799239777;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=1MLVamr5+FYStVBklK95rPx4Oa6ZTRr/nNEeh/j4Gx4=;
 b=hGnnigOS4wjKyFTTRiPoCo1zxTGE9JdnNfgxOpSeno38mdw6ApJ8vOKwS9fziwhkBX
 +81Q/QFIo/sRCOK8SP8WdhIAWWJj51LY6SbzzE35NRaQPeKp8x97tN3txHvGxmcNQVd5
 4/Bukq/SiaaaGu4au9Ldh9cR1PFYftbdSjVkqtxw+6cR8GtUpb+y65OXfDgtpAotu00H
 OrJ3praONrRjzXbtlrlnv4pgD2mGka2kWx+fdrJ2C49I14gbAvDUSsYmA+mUzc97/qo/
 85PzoSFXAefFfQ05UIMsTs75Q1f++dXR+lKDwXg8kKo0P3eEP3WFq2EZzJXE+J79pLjk
 Z3yw==
X-Gm-Message-State: AB4q+uEs5tZmtPSgCcBsBVj9bs78gmPGmIBsGDI6TeBefrLO3lIswXkj
 xZjNRRlWeCuTxt7ir9X43hvKlpBuJR9mfPxvP78CdUgbHgUe8797FS9/dAHJtElHpeXXErhpDT9
 SV/fXU1w=
X-Gm-Gg: AZFdTZdb2lDJVEz7eq6q6V1g4/4lUv58Bli0wAtKDFZhboPmREVb0qgsnQ+IJDggqt4
 01WCwWJbY+9hvUH7PdMVcbhCorWDdKdHHwCZDMqqZx9RLzoE8+fXxtwRsEr0K80kRMqzi8kfunj
 c5XSnGiCRxIlwXesQy8DtbGOiAX+//moX9x547Usk5Xy2oasuUeq8c3PvAKujxU4SIzwqGCKa4o
 dHo3nU65mIksPwh2kyrVMKA2y59Bmpnngj10OiedTeyBGTLlCkX1/85KiB1VSEVVXhUAwFEN3FP
 UeJ8F3ADnelRf+290qcQ/utODP5zaYBOHfRARt7L3xRoNOtx39aXdguKBQzh8tGxjMqmO9PBgjo
 SxEL8L7AJrYhOcKZXVYkI18l/XQ+A9DZaGKW7FOuGwEISjh1vHLq8+0aXw7hyRrR72EbFBOR+ss
 VLaoj4EtaTdExa6Q5ZvX6tyfIIHihvUnlKt3tSO30txMiMPgUe/8JoFNn1q5JjQcMiKlL2IVJMV
 o1y/n4XE+DndfSZldM8zPh2/AzXz9eMFpw2Fe5jfCB7tWRiGE6naBjS++WqQTOh7iN3m8ExpzpZ
 kEdV+3NUJAlO6XpTfhUqE9TfXb2Gl3u+JwldAZgxAgoeelMJ5eqfretSVhbskxV0rjkf410lSCW
 A6A6VoRny29ZPSdknub6452zdGu3rVKLPIoXOupxJtu3crWxoNUq1XK7PaefVYpJuqQ6GB/O/9Q
 4=
X-Received: by 2002:a05:600c:468a:b0:4bd:c197:b827 with SMTP id
 5b1f17b1804b1-4bdcf8b7635mr439258835e9.25.1798634976496; 
 Wed, 30 Dec 2026 04:49:36 -0800 (PST)
Received: from panicking.amarulasolutions.com
 (mob-31-26-90-208.net.vodafone.it. [31.26.90.208])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf2a0125d5sm480272085e9.0.2026.12.30.04.49.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 04:49:35 -0800 (PST)
From: Michael Trimarchi <michael@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: linux-amarula@amarulasolutions.com, thomas.petazzoni@bootlin.com,
 giulio.benetti@benettiengineering.com,
 Michael Trimarchi <michael@amarulasolutions.com>
Date: Wed, 30 Dec 2026 13:48:25 +0100
Message-ID: <20261230124832.885341-28-michael@amarulasolutions.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230124832.885341-1-michael@amarulasolutions.com>
References: <20261230124832.885341-1-michael@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v3 27/29] sstate-cache: add integrated benchmark
 suite selection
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

Add sstate-bench-preflight.py to materialize candidate board configs,
collect package metadata with make show-info and predict cross-board
cache sharing using the same targeted configuration rules as
compute-hash.sh.

Add sstate-bench-suite.py as an integrated benchmark entry point. It
runs preflight analysis, auto-selects high-sharing board combinations or
accepts explicit ordered groups, invokes sstate-bench.sh per group and
combines results into suite-results.json, suite-matrix.tsv,
suite-chain.tsv, suite-packages.tsv and suite-summary.md with chain-level
savings and package-level hit/miss data.

Document the selection workflow and add unit tests for auto-selection,
explicit groups, preflight reuse and result combination.

Assisted-By: LLM
Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
---
 docs/manual/sstate-cache-support.adoc     |  85 ++
 support/scripts/sstate-bench-preflight.py | 585 ++++++++++++++
 support/scripts/sstate-bench-suite.py     | 926 ++++++++++++++++++++++
 support/scripts/sstate-cache-test.sh      | 164 ++++
 4 files changed, 1760 insertions(+)
 create mode 100755 support/scripts/sstate-bench-preflight.py
 create mode 100755 support/scripts/sstate-bench-suite.py

diff --git a/docs/manual/sstate-cache-support.adoc b/docs/manual/sstate-cache-support.adoc
index 5f7cb47b22..3e9592ab03 100644
--- a/docs/manual/sstate-cache-support.adoc
+++ b/docs/manual/sstate-cache-support.adoc
@@ -529,3 +529,88 @@ flag), date, cache and work directories, scenario list and CPU count.
 Benchmark runs in CI should preserve the results directory as a build
 artifact; the sstate cache directory may be reused between jobs to
 measure cross-job sharing, or kept isolated for reproducible comparisons.
+
+[[sstate-cache-suite]]
+====== Selecting and benchmarking board combinations automatically
+
++support/scripts/sstate-bench-suite.py+ is the integrated entry point for
+running cross-board cache-sharing experiments. It accepts a pool of
+candidate boards, runs a preflight overlap analysis, selects high-sharing
+combinations, runs each combination through +sstate-bench.sh+, and
+combines all group results into one suite-level report.
+
+Start by listing candidate boards with +--board NAME=DEFCONFIG+ and run a
+dry-run first:
+
+----
+$ support/scripts/sstate-bench-suite.py \
+    --board bsh_pro=configs/imx8mn_bsh_smm_s2_pro_defconfig \
+    --board bsh_base=configs/imx8mn_bsh_smm_s2_defconfig \
+    --board rpi4=configs/raspberrypi4_64_defconfig \
+    --board cm4=configs/raspberrypicm4io_64_defconfig \
+    --work-dir /data/bench/suite \
+    --dry-run
+----
+
+The preflight step materializes each defconfig in a scratch output
+directory without building packages, reads +make show-info+ package
+metadata, and predicts shared package signatures using the same targeted
+configuration rules as +compute-hash.sh+. It reports global configuration
+differences (for example toolchain or CPU target settings),
+package-local configuration differences, source
+or version differences, new packages and dependency effects.
+
+In the default +--selection auto+ mode, the suite builds a similarity graph
+of candidate boards using predicted target hit percentages, forms
+connected groups, and orders each group greedily to maximize incremental
+cache hits. Configure the selection with +--min-hit-pct+ (default 10) and
++--max-group-size+ (default 4). Boards whose global build configuration
+differs (such as toolchain or CPU target settings) naturally fall outside
+the threshold and can be inspected in +preflight.json+. Global patch
+directory paths are not hashed globally; only patch files applicable to a
+package are hashed, so board-specific global patch directory paths do not
+invalidate unrelated packages.
+
+To force specific combinations, use +--group NAME=v1,v2[,v3]+ one or more
+times. Explicit groups can also be used to measure diagnostic cases that
+are expected to share little or nothing:
+
+----
+$ support/scripts/sstate-bench-suite.py \
+    --preflight-json results/preflight.json \
+    --group imx8m=evk8mn,evk8mm,evk8mp \
+    --work-dir /data/bench/evk-suite
+----
+
+The suite forwards benchmark options to each group invocation:
++--scenarios+, +--jobs+, +--dl-dir+, +--make-arg+, +--repeat+,
++--keep-outputs+, +--no-prefetch+, +--min-free-gb+, +--allow-tmp+ and
++--baseline+. Use +--preflight-json FILE+ to reuse an earlier preflight
+analysis instead of regenerating configs. Completed groups have a
++results.json+ and are skipped on a later run; use +--force+ to clean and
+rerun group outputs. +--dry-run+ performs preflight and selection, writes
++selection.json+, and prints the group commands without building.
+
+The suite results directory contains:
+
++preflight.json+:: Complete predicted package signatures, global config
+differences, ordered predictions and pairwise similarity data.
++selection.json+:: Selected groups, mode, thresholds and predicted
+hit/miss counts.
++groups/<group>/+:: Per-group results from +sstate-bench.sh+.
++suite-results.json+:: Machine-readable suite report
+(+sstate-bench-suite-v1+) with per-phase summaries and chain aggregates.
++suite-matrix.tsv+:: One row per group/phase with duration, savings,
++hit/miss counts and timing aggregates.
++suite-chain.tsv+:: Per-group incremental chain summary comparing the sum
++of no-sstate baselines with the cold/shared chain.
++suite-packages.tsv+:: Per-phase package-level restored, missed and
++excluded records with hashes.
++suite-summary.md+:: Human-readable summary of selected combinations,
++predicted sharing, actual phase results and chain savings.
+
+For a chain, the incremental chain summary compares the total no-sstate
+baseline duration of the chain variants against the combined duration of
+the +cold+ and +shared+ phases, and reports chain-wide and shared-phase
+hit ratios. This makes the cost of adding another board to an existing
+cache directly visible.
diff --git a/support/scripts/sstate-bench-preflight.py b/support/scripts/sstate-bench-preflight.py
new file mode 100755
index 0000000000..0ebfa2e44a
--- /dev/null
+++ b/support/scripts/sstate-bench-preflight.py
@@ -0,0 +1,585 @@
+#!/usr/bin/env python3
+# Preflight analysis for sstate benchmark variants.
+#
+# Materializes each selected Buildroot defconfig in a scratch output
+# directory (without building packages), extracts its package graph via
+# `make show-info`, and predicts cache sharing between variants using the
+# same targeted Buildroot configuration rules as compute-hash.sh.
+#
+# Uses only the Python standard library.
+
+import argparse
+import hashlib
+import json
+import os
+import re
+import shutil
+import subprocess
+import sys
+
+
+CONFIG_KEY_PREFIXES = [
+    "BR2_ARCH=",
+    "BR2_ENDIAN=",
+    "BR2_BINFMT_",
+    "BR2_GCC_",
+    "BR2_BINUTILS_",
+    "BR2_EXTRA_GCC_CONFIG_OPTIONS=",
+    "BR2_EXTRA_BINUTILS_CONFIG_OPTIONS=",
+    "BR2_TOOLCHAIN_BUILDROOT_",
+    "BR2_TOOLCHAIN_EXTERNAL_",
+    "BR2_TOOLCHAIN_USES_",
+    "BR2_TOOLCHAIN_HEADERS_",
+    "BR2_KERNEL_HEADERS_",
+    "BR2_OPTIMIZE_",
+    "BR2_PIC_PIE",
+    "BR2_SSP_",
+    "BR2_FORTIFY_",
+    "BR2_RELRO_",
+    "BR2_SHARED_LIBS",
+    "BR2_SHARED_STATIC_LIBS",
+    "BR2_STATIC_LIBS",
+    "BR2_ENABLE_DEBUG",
+    "BR2_DEBUG_",
+    "BR2_STRIP_",
+    "BR2_INIT_",
+    "BR2_REPRODUCIBLE",
+    "BR2_PER_PACKAGE_DIRECTORIES",
+    "BR2_TARGET_OPTIMIZATION=",
+    "BR2_EXTERNAL_",
+]
+EXTERNAL_PATH_RE = re.compile(r'^BR2_EXTERNAL_[A-Za-z0-9_]+_(PATH|DESC)=')
+
+
+def die(message):
+    sys.stderr.write("ERROR: {}\n".format(message))
+    sys.exit(1)
+
+
+def abspath(path):
+    return os.path.abspath(path)
+
+
+def is_tmp_path(path):
+    norm = os.path.normpath(path)
+    return (norm == "/tmp" or norm.startswith("/tmp/") or
+            norm == "/dev/shm" or norm.startswith("/dev/shm/"))
+
+
+def resolve_defconfig(topdir, defconfig):
+    if os.path.isabs(defconfig):
+        path = defconfig
+    else:
+        path = os.path.join(topdir, defconfig)
+        if not os.path.isfile(path):
+            path = os.path.join(topdir, "configs", defconfig)
+    if not os.path.isfile(path):
+        die("defconfig not found: {}".format(defconfig))
+    return abspath(path)
+
+
+def run_command(cmd, env, log_path):
+    with open(log_path, "w") as log:
+        proc = subprocess.Popen(cmd, stdout=log, stderr=subprocess.STDOUT,
+                                env=env)
+        rc = proc.wait()
+    if rc != 0:
+        tail = ""
+        try:
+            with open(log_path, "r") as log:
+                lines = log.readlines()
+            tail = "".join(lines[-40:])
+        except OSError:
+            pass
+        sys.stderr.write("Command failed (rc={}): {}\n{}\n".format(
+            rc, " ".join(cmd), tail))
+        sys.exit(1)
+
+
+def read_assignments(path):
+    lines = []
+    with open(path, "r") as handle:
+        for raw in handle:
+            line = raw.rstrip("\n")
+            if not line or line.startswith("#") or "=" not in line:
+                continue
+            lines.append(line)
+    return lines
+
+
+def matches_global(line):
+    return any(line.startswith(prefix) for prefix in CONFIG_KEY_PREFIXES)
+
+
+def package_token(pkg):
+    raw = pkg[5:] if pkg.startswith("host-") else pkg
+    return re.sub(r'[^A-Z0-9]', '_', raw.upper())
+
+
+def package_config_lines(pkg, assignment_lines):
+    token = package_token(pkg)
+    global_lines = set()
+    pkg_lines = set()
+    pkg_re = re.compile(
+        r'^(BR2_[A-Z0-9_]*_{token}(_|=)|BR2_{token}(_|=))'.format(
+            token=re.escape(token)))
+    for line in assignment_lines:
+        if EXTERNAL_PATH_RE.match(line):
+            continue
+        in_global = matches_global(line)
+        if in_global:
+            global_lines.add(line)
+        if pkg_re.match(line):
+            pkg_lines.add(line)
+    return sorted(global_lines), sorted(pkg_lines - global_lines)
+
+
+def sha256_json(value):
+    payload = json.dumps(value, sort_keys=True, separators=(",", ":"))
+    return hashlib.sha256(payload.encode("utf-8")).hexdigest()
+
+
+def summarize_value(value, limit=70):
+    text = str(value)
+    if len(text) > limit:
+        return text[:limit - 3] + "..."
+    return text
+
+
+def config_diff(a_lines, b_lines):
+    a = {}
+    b = {}
+    for line in a_lines:
+        key, value = line.split("=", 1)
+        a[key] = value
+    for line in b_lines:
+        key, value = line.split("=", 1)
+        b[key] = value
+    keys = sorted(set(a) | set(b))
+    diffs = []
+    for key in keys:
+        if a.get(key) != b.get(key):
+            diffs.append({
+                "key": key,
+                "a": a.get(key),
+                "b": b.get(key),
+            })
+    return diffs
+
+
+def build_variant(topdir, work_dir, name, defconfig, env):
+    out = os.path.join(work_dir, "out-" + name)
+    logs = os.path.join(work_dir, "logs")
+    os.makedirs(logs, exist_ok=True)
+    if os.path.isdir(out):
+        shutil.rmtree(out)
+    os.makedirs(out, exist_ok=True)
+    defconfig_log = os.path.join(logs, name + ".defconfig.log")
+    show_info_log = os.path.join(logs, name + ".show-info.log")
+    config_path = os.path.join(out, ".config")
+    show_info_path = os.path.join(work_dir, name + ".show-info.json")
+
+    run_command(["make", "-s", "-C", topdir, "O=" + out,
+                 "BR2_DEFCONFIG=" + defconfig, "defconfig"],
+                env, defconfig_log)
+    if not os.path.isfile(config_path):
+        die("defconfig did not produce {}".format(config_path))
+
+    assignment_lines = read_assignments(config_path)
+    global_lines = []
+    for line in assignment_lines:
+        if EXTERNAL_PATH_RE.match(line):
+            continue
+        if matches_global(line):
+            global_lines.append(line)
+    global_lines = sorted(set(global_lines))
+
+    with open(show_info_log, "w") as log:
+        proc = subprocess.Popen(
+            ["make", "-s", "-C", topdir, "O=" + out, "show-info"],
+            stdout=subprocess.PIPE, stderr=log, env=env)
+        stdout, _ = proc.communicate()
+        rc = proc.returncode
+    if rc != 0:
+        try:
+            with open(show_info_log, "r") as log:
+                tail = log.read()[-4000:]
+        except OSError:
+            tail = ""
+        sys.stderr.write("show-info failed for {} (rc={}):\n{}\n".format(
+            name, rc, tail))
+        sys.exit(1)
+    try:
+        show_info = json.loads(stdout.decode("utf-8"))
+    except ValueError as exc:
+        die("invalid show-info JSON for {}: {}".format(name, exc))
+    with open(show_info_path, "w") as handle:
+        json.dump(show_info, handle, indent=2, sort_keys=True)
+        handle.write("\n")
+
+    packages = {}
+    for pkg, info in sorted(show_info.items()):
+        if not isinstance(info, dict):
+            continue
+        global_for_pkg, specific_for_pkg = package_config_lines(
+            pkg, assignment_lines)
+        # global_for_pkg is the same for every package; keep the global
+        # fingerprint at variant level and package-specific lines here.
+        downloads = info.get("downloads")
+        patches = info.get("patches")
+        own_payload = {
+            "package": pkg,
+            "config": specific_for_pkg,
+            "version": info.get("version"),
+            "downloads": downloads,
+            "patches": patches,
+        }
+        packages[pkg] = {
+            "type": info.get("type"),
+            "version": info.get("version"),
+            "downloads": downloads,
+            "patches": patches,
+            "dependencies": sorted(info.get("dependencies") or []),
+            "config": specific_for_pkg,
+            "own_sig": sha256_json(own_payload),
+        }
+
+    return {
+        "name": name,
+        "defconfig": defconfig,
+        "output_dir": out,
+        "global_config": global_lines,
+        "global_fingerprint": sha256_json(global_lines),
+        "packages": packages,
+    }
+
+
+def compute_full_signatures(variant):
+    packages = variant["packages"]
+    memo = {}
+    visiting = set()
+
+    def full_sig(pkg):
+        if pkg in memo:
+            return memo[pkg]
+        if pkg in visiting:
+            return "cycle:" + pkg
+        visiting.add(pkg)
+        info = packages.get(pkg)
+        if info is None:
+            sig = "external:" + pkg
+        else:
+            deps = []
+            for dep in info["dependencies"]:
+                deps.append([dep, full_sig(dep)])
+            payload = {
+                "own_sig": info["own_sig"],
+                "global": variant["global_fingerprint"],
+                "deps": sorted(deps),
+            }
+            sig = sha256_json(payload)
+        visiting.discard(pkg)
+        memo[pkg] = sig
+        return sig
+
+    for pkg in packages:
+        full_sig(pkg)
+        variant["packages"][pkg]["full_sig"] = memo[pkg]
+    variant["full_sig_memo"] = memo
+
+
+def diff_keys(a_lines, b_lines):
+    a = {}
+    b = {}
+    for line in a_lines:
+        key, value = line.split("=", 1)
+        a[key] = value
+    for line in b_lines:
+        key, value = line.split("=", 1)
+        b[key] = value
+    changed = []
+    for key in sorted(set(a) | set(b)):
+        if a.get(key) != b.get(key):
+            changed.append(key)
+    return changed
+
+
+def classify_miss(target, source, pkg):
+    target_info = target["packages"][pkg]
+    source_info = source["packages"].get(pkg)
+    if source_info is None:
+        return "new-package", []
+    reasons = []
+    details = []
+    if target["global_fingerprint"] != source["global_fingerprint"]:
+        reasons.append("global-config")
+        details.extend(diff_keys(target["global_config"],
+                                 source["global_config"]))
+    if target_info["config"] != source_info["config"]:
+        reasons.append("package-config")
+        details.extend(diff_keys(target_info["config"],
+                                 source_info["config"]))
+    if (target_info["version"] != source_info["version"] or
+            target_info["downloads"] != source_info["downloads"] or
+            target_info["patches"] != source_info["patches"]):
+        reasons.append("source-version")
+    if target_info["dependencies"] != source_info["dependencies"]:
+        reasons.append("dependency")
+    elif (target_info["own_sig"] == source_info["own_sig"] and
+          target_info["full_sig"] != source_info["full_sig"]):
+        reasons.append("dependency")
+    if not reasons:
+        reasons.append("other")
+    return "+".join(reasons), sorted(set(details))
+
+
+def predict_variants(variants):
+    predictions = []
+    accumulated_sigs = {}
+    for idx, variant in enumerate(variants):
+        previous_names = [v["name"] for v in variants[:idx]]
+        misses = []
+        hits = 0
+        new_packages = 0
+        for pkg, info in sorted(variant["packages"].items()):
+            prior = accumulated_sigs.get(pkg)
+            if prior and info["full_sig"] in prior["sigs"]:
+                hits += 1
+                continue
+            if not prior:
+                new_packages += 1
+                misses.append({
+                    "package": pkg,
+                    "reason": "new-package" if idx == 0 else "new-package",
+                    "details": [],
+                })
+                continue
+            # Classify against the most relevant previous variant that
+            # contained this package.
+            source = None
+            for prev in reversed(variants[:idx]):
+                if pkg in prev["packages"]:
+                    source = prev
+                    break
+            if source is None:
+                new_packages += 1
+                misses.append({
+                    "package": pkg,
+                    "reason": "new-package",
+                    "details": [],
+                })
+            else:
+                reason, details = classify_miss(variant, source, pkg)
+                misses.append({
+                    "package": pkg,
+                    "reason": reason,
+                    "details": details,
+                })
+        total = len(variant["packages"])
+        predicted_misses = total - hits
+        hit_pct = (hits * 100.0 / total) if total else 0.0
+        predictions.append({
+            "variant": variant["name"],
+            "previous_variants": previous_names,
+            "packages": total,
+            "predicted_hits": hits,
+            "predicted_misses": predicted_misses,
+            "new_packages": new_packages,
+            "predicted_hit_pct": round(hit_pct, 2),
+            "misses": misses,
+        })
+        for pkg, info in variant["packages"].items():
+            entry = accumulated_sigs.setdefault(pkg, {"sigs": set(),
+                                                      "variants": []})
+            entry["sigs"].add(info["full_sig"])
+            entry["variants"].append(variant["name"])
+    return predictions
+
+
+def pairwise_predictions(variants):
+    result = []
+    for source in variants:
+        for target in variants:
+            if source["name"] == target["name"]:
+                continue
+            common = sorted(set(source["packages"]) & set(target["packages"]))
+            hits = 0
+            misses = 0
+            for pkg in common:
+                if (source["packages"][pkg]["full_sig"] ==
+                        target["packages"][pkg]["full_sig"]):
+                    hits += 1
+                else:
+                    misses += 1
+            target_total = len(target["packages"])
+            result.append({
+                "source": source["name"],
+                "target": target["name"],
+                "common_packages": len(common),
+                "shared_packages": hits,
+                "target_misses": misses,
+                "new_packages": target_total - len(common),
+                "hit_pct": round((hits * 100.0 / target_total)
+                                 if target_total else 0.0, 2),
+            })
+    return result
+
+
+def write_text(report, out):
+    variants = report["variants"]
+    out.write("sstate benchmark preflight\n")
+    out.write("variants: {}\n".format(len(variants)))
+    out.write("\n== Variant summary\n")
+    out.write("name\tpackages\tglobal-fingerprint\tdefconfig\n")
+    for v in variants:
+        out.write("{}\t{}\t{}\t{}\n".format(
+            v["name"], len(v["packages"]),
+            v["global_fingerprint"][:12], v["defconfig"]))
+    for v in variants:
+        if v["name"] == variants[0]["name"]:
+            continue
+        diffs = config_diff(variants[0]["global_config"],
+                            v["global_config"])
+        out.write("\n== Global config differences: {} vs {}\n".format(
+            variants[0]["name"], v["name"]))
+        if not diffs:
+            out.write("(none)\n")
+        else:
+            for item in diffs:
+                out.write("  {}: {} -> {}\n".format(
+                    item["key"], summarize_value(item["a"]),
+                    summarize_value(item["b"])))
+    out.write("\n== Ordered predicted sharing\n")
+    for pred in report["predictions"]:
+        out.write("{}: packages={} predicted_hits={} ({:.2f}%) "
+                  "predicted_misses={} new_packages={}\n".format(
+                      pred["variant"], pred["packages"],
+                      pred["predicted_hits"], pred["predicted_hit_pct"],
+                      pred["predicted_misses"], pred["new_packages"]))
+        for miss in pred["misses"]:
+            detail = ""
+            if miss["details"]:
+                detail = " [" + ", ".join(miss["details"][:6]) + "]"
+            out.write("  miss {}: {}{}\n".format(
+                miss["package"], miss["reason"], detail))
+    out.write("\n== Pairwise predicted sharing\n")
+    out.write("source\ttarget\tcommon\tshared\ttarget_misses\tnew\thit_pct\n")
+    for item in report["pairwise"]:
+        out.write("{}\t{}\t{}\t{}\t{}\t{}\t{:.2f}\n".format(
+            item["source"], item["target"], item["common_packages"],
+            item["shared_packages"], item["target_misses"],
+            item["new_packages"], item["hit_pct"]))
+
+
+def write_tsv(report, out):
+    out.write("record\tname=variant/source\ttarget\tpackages\tpredicted_hits\t"
+              "predicted_misses\tnew_packages\thit_pct\treason\n")
+    for pred in report["predictions"]:
+        out.write("prediction\t{}\t-\t{}\t{}\t{}\t{}\t{:.2f}\t-\n".format(
+            pred["variant"], pred["packages"], pred["predicted_hits"],
+            pred["predicted_misses"], pred["new_packages"],
+            pred["predicted_hit_pct"]))
+        for miss in pred["misses"]:
+            out.write("miss\t{}\t{}\t\t\t\t\t\t{}\n".format(
+                miss["package"], pred["variant"], miss["reason"]))
+    for item in report["pairwise"]:
+        out.write("pair\t{}\t{}\t{}\t{}\t{}\t{}\t{:.2f}\t-\n".format(
+            item["source"], item["target"], item["common_packages"],
+            item["shared_packages"], item["target_misses"],
+            item["new_packages"], item["hit_pct"]))
+
+
+def main(argv):
+    parser = argparse.ArgumentParser()
+    parser.add_argument("--variant", action="append", required=True,
+                        help="NAME=DEFCONFIG (repeatable)")
+    parser.add_argument("--work-dir", default=os.path.join(
+        os.getcwd(), "sstate-preflight-work"))
+    parser.add_argument("--format", choices=["text", "json", "tsv"],
+                        default="text")
+    parser.add_argument("--output", default="")
+    parser.add_argument("--allow-tmp", action="store_true")
+    args = parser.parse_args(argv)
+
+    topdir = os.path.abspath(os.path.join(os.path.dirname(__file__),
+                                          "..", ".."))
+    work_dir = abspath(args.work_dir)
+    if not args.allow_tmp and is_tmp_path(work_dir):
+        die("refusing tmpfs work dir {}; pass --allow-tmp to override".format(
+            work_dir))
+    if os.path.exists(work_dir) and not os.path.isdir(work_dir):
+        die("work dir is not a directory: {}".format(work_dir))
+    os.makedirs(work_dir, exist_ok=True)
+    tmpdir = os.path.join(work_dir, "tmp")
+    os.makedirs(tmpdir, exist_ok=True)
+    env = os.environ.copy()
+    env["TMPDIR"] = tmpdir
+    env["TMP"] = tmpdir
+    env["TEMP"] = tmpdir
+
+    variants = []
+    seen = set()
+    for spec in args.variant:
+        if "=" not in spec:
+            die("invalid --variant '{}' (expected NAME=DEFCONFIG)".format(spec))
+        name, defconfig = spec.split("=", 1)
+        if not re.match(r'^[A-Za-z0-9_.-]+$', name):
+            die("invalid variant name: {}".format(name))
+        if name in seen:
+            die("duplicate variant name: {}".format(name))
+        seen.add(name)
+        defconfig_path = resolve_defconfig(topdir, defconfig)
+        variant = build_variant(topdir, work_dir, name, defconfig_path, env)
+        compute_full_signatures(variant)
+        variants.append(variant)
+
+    predictions = predict_variants(variants)
+    pairwise = pairwise_predictions(variants)
+    report = {
+        "schema": "sstate-bench-preflight-v1",
+        "variants": [
+            {
+                "name": v["name"],
+                "defconfig": v["defconfig"],
+                "output_dir": v["output_dir"],
+                "global_fingerprint": v["global_fingerprint"],
+                "global_config": v["global_config"],
+                "packages": {
+                    pkg: {
+                        "type": info["type"],
+                        "version": info["version"],
+                        "dependencies": info["dependencies"],
+                        "config": info["config"],
+                        "own_sig": info["own_sig"],
+                        "full_sig": info["full_sig"],
+                    }
+                    for pkg, info in sorted(v["packages"].items())
+                },
+            }
+            for v in variants
+        ],
+        "predictions": predictions,
+        "pairwise": pairwise,
+    }
+
+    output = sys.stdout
+    handle = None
+    if args.output:
+        handle = open(args.output, "w")
+        output = handle
+    try:
+        if args.format == "json":
+            json.dump(report, output, indent=2, sort_keys=False)
+            output.write("\n")
+        elif args.format == "tsv":
+            write_tsv(report, output)
+        else:
+            write_text(report, output)
+    finally:
+        if handle is not None:
+            handle.close()
+    return 0
+
+
+if __name__ == "__main__":
+    sys.exit(main(sys.argv[1:]))
diff --git a/support/scripts/sstate-bench-suite.py b/support/scripts/sstate-bench-suite.py
new file mode 100755
index 0000000000..47736b45d0
--- /dev/null
+++ b/support/scripts/sstate-bench-suite.py
@@ -0,0 +1,926 @@
+#!/usr/bin/env python3
+# Integrated sstate benchmark suite orchestrator.
+#
+# Takes a pool of candidate boards, runs the preflight overlap analysis,
+# selects high-sharing board combinations (automatically or from explicit
+# groups), runs each combination through sstate-bench.sh and combines the
+# resulting per-group reports into a suite-level JSON/TSV/Markdown summary.
+#
+# Uses only the Python standard library.
+
+import argparse
+import datetime
+import json
+import os
+import re
+import shutil
+import subprocess
+import sys
+
+
+TOPDIR = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", ".."))
+PREFLIGHT_SCRIPT = os.path.join(TOPDIR, "support/scripts",
+                                "sstate-bench-preflight.py")
+BENCH_SCRIPT = os.path.join(TOPDIR, "support/scripts", "sstate-bench.sh")
+
+
+def die(message):
+    sys.stderr.write("ERROR: {}\n".format(message))
+    sys.exit(1)
+
+
+def log(message):
+    sys.stdout.write("==> {}\n".format(message))
+    sys.stdout.flush()
+
+
+def abspath(path):
+    return os.path.abspath(path)
+
+
+def is_tmp_path(path):
+    norm = os.path.normpath(path)
+    return (norm == "/tmp" or norm.startswith("/tmp/") or
+            norm == "/dev/shm" or norm.startswith("/dev/shm/"))
+
+
+def dir_has_entries(path):
+    return os.path.isdir(path) and len(os.listdir(path)) > 0
+
+
+def load_json(path):
+    with open(path, "r") as handle:
+        return json.load(handle)
+
+
+def write_json(path, value):
+    with open(path, "w") as handle:
+        json.dump(value, handle, indent=2, sort_keys=False)
+        handle.write("\n")
+
+
+def git_metadata():
+    commit = "unknown"
+    branch = "unknown"
+    dirty = "unknown"
+    try:
+        commit = subprocess.check_output(
+            ["git", "-C", TOPDIR, "rev-parse", "HEAD"],
+            stderr=subprocess.DEVNULL).decode("utf-8").strip()
+        branch = subprocess.check_output(
+            ["git", "-C", TOPDIR, "rev-parse", "--abbrev-ref", "HEAD"],
+            stderr=subprocess.DEVNULL).decode("utf-8").strip()
+        status = subprocess.check_output(
+            ["git", "-C", TOPDIR, "status", "--porcelain",
+             "--untracked-files=no"],
+            stderr=subprocess.DEVNULL).decode("utf-8")
+        dirty = "yes" if status.strip() else "no"
+    except (OSError, subprocess.CalledProcessError):
+        pass
+    return commit, branch, dirty
+
+
+def parse_board_specs(specs):
+    boards = []
+    seen = set()
+    for spec in specs:
+        if "=" in spec:
+            name, defconfig = spec.split("=", 1)
+        else:
+            defconfig = spec
+            base = os.path.basename(defconfig.rstrip("/"))
+            name = re.sub(r'_defconfig$', '', base)
+            if not name:
+                name = base
+        if not re.match(r'^[A-Za-z0-9_.-]+$', name):
+            die("invalid board name: {}".format(name))
+        if not defconfig:
+            die("empty defconfig for board {}".format(name))
+        if name in seen:
+            die("duplicate board name: {}".format(name))
+        seen.add(name)
+        boards.append({"name": name, "defconfig": defconfig})
+    return boards
+
+
+def variant_map_from_preflight(preflight):
+    result = {}
+    for variant in preflight.get("variants", []):
+        packages = {}
+        for pkg, info in (variant.get("packages") or {}).items():
+            packages[pkg] = {"full_sig": info.get("full_sig", ""),
+                             "version": info.get("version", "")}
+        result[variant["name"]] = {
+            "name": variant["name"],
+            "defconfig": variant["defconfig"],
+            "packages": packages,
+        }
+    return result
+
+
+def order_prediction(order, variants):
+    """Predict hit/miss counts for an ordered chain of variants."""
+    accumulated = {}
+    predictions = []
+    for name in order:
+        packages = variants[name]["packages"]
+        hits = 0
+        new_packages = 0
+        misses = []
+        for pkg, info in sorted(packages.items()):
+            sig = info["full_sig"]
+            if pkg in accumulated and sig in accumulated[pkg]:
+                hits += 1
+                continue
+            if pkg not in accumulated:
+                new_packages += 1
+                reason = "new-package"
+            else:
+                reason = "changed"
+            misses.append({"package": pkg, "reason": reason})
+        total = len(packages)
+        predictions.append({
+            "variant": name,
+            "packages": total,
+            "predicted_hits": hits,
+            "predicted_misses": total - hits,
+            "new_packages": new_packages,
+            "predicted_hit_pct": round((hits * 100.0 / total)
+                                       if total else 0.0, 2),
+            "misses": misses,
+        })
+        for pkg, info in packages.items():
+            accumulated.setdefault(pkg, set()).add(info["full_sig"])
+    return predictions
+
+
+def pair_shared_count(source, target, variants):
+    source_pkgs = variants[source]["packages"]
+    target_pkgs = variants[target]["packages"]
+    shared = 0
+    for pkg, info in target_pkgs.items():
+        if pkg in source_pkgs and \
+                source_pkgs[pkg]["full_sig"] == info["full_sig"]:
+            shared += 1
+    return shared
+
+
+def auto_select_groups(variants, min_hit_pct, max_group_size):
+    names = list(variants.keys())
+    adjacency = {name: set() for name in names}
+    for idx, first in enumerate(names):
+        for second in names[idx + 1:]:
+            shared_ab = pair_shared_count(first, second, variants)
+            shared_ba = pair_shared_count(second, first, variants)
+            shared = max(shared_ab, shared_ba)
+            if shared == 0:
+                continue
+            total_a = len(variants[first]["packages"])
+            total_b = len(variants[second]["packages"])
+            pct_a = (shared_ba * 100.0 / total_a) if total_a else 0.0
+            pct_b = (shared_ab * 100.0 / total_b) if total_b else 0.0
+            if max(pct_a, pct_b) >= min_hit_pct:
+                adjacency[first].add(second)
+                adjacency[second].add(first)
+
+    # Connected components, preserving candidate order.
+    visited = set()
+    components = []
+    for start in names:
+        if start in visited:
+            continue
+        stack = [start]
+        component = []
+        visited.add(start)
+        while stack:
+            current = stack.pop()
+            component.append(current)
+            for neighbor in reversed(names):
+                if neighbor in adjacency[current] and neighbor not in visited:
+                    visited.add(neighbor)
+                    stack.append(neighbor)
+        components.append([name for name in names if name in component])
+
+    groups = []
+    group_index = 1
+    for component in components:
+        remaining = list(component)
+        while len(remaining) >= 2:
+            best_chain = None
+            best_prediction = None
+            best_hits = -1
+            for start in remaining:
+                chain = [start]
+                rest = [name for name in remaining if name != start]
+                accumulated = {}
+                for pkg, info in variants[start]["packages"].items():
+                    accumulated.setdefault(pkg, set()).add(info["full_sig"])
+                while len(chain) < max_group_size and rest:
+                    best_candidate = None
+                    best_candidate_hits = -1
+                    best_candidate_pct = -1.0
+                    for candidate in rest:
+                        packages = variants[candidate]["packages"]
+                        hits = 0
+                        for pkg, info in packages.items():
+                            if pkg in accumulated and \
+                                    info["full_sig"] in accumulated[pkg]:
+                                hits += 1
+                        total = len(packages)
+                        pct = (hits * 100.0 / total) if total else 0.0
+                        if hits > best_candidate_hits or \
+                                (hits == best_candidate_hits and
+                                 pct > best_candidate_pct):
+                            best_candidate = candidate
+                            best_candidate_hits = hits
+                            best_candidate_pct = pct
+                    if best_candidate is None or best_candidate_hits <= 0:
+                        break
+                    chain.append(best_candidate)
+                    rest.remove(best_candidate)
+                    for pkg, info in variants[best_candidate]["packages"].items():
+                        accumulated.setdefault(pkg, set()).add(
+                            info["full_sig"])
+                prediction = order_prediction(chain, variants)
+                total_hits = sum(item["predicted_hits"]
+                                 for item in prediction)
+                if total_hits > best_hits:
+                    best_hits = total_hits
+                    best_chain = chain
+                    best_prediction = prediction
+            if best_chain is None or len(best_chain) < 2 or best_hits <= 0:
+                break
+            groups.append({
+                "name": "group-{}".format(group_index),
+                "variants": best_chain,
+                "predicted": best_prediction,
+            })
+            group_index += 1
+            remaining = [name for name in remaining
+                         if name not in best_chain]
+    return groups
+
+
+def explicit_groups(group_specs, variants):
+    groups = []
+    used_names = set()
+    for idx, spec in enumerate(group_specs):
+        if "=" in spec:
+            label, members_text = spec.split("=", 1)
+            if "," not in label:
+                pass
+            else:
+                die("invalid --group '{}': expected NAME=v1,v2".format(spec))
+        else:
+            label = "group-{}".format(idx + 1)
+            members_text = spec
+        if not re.match(r'^[A-Za-z0-9_.-]+$', label):
+            die("invalid group name: {}".format(label))
+        if label in used_names:
+            die("duplicate group name: {}".format(label))
+        used_names.add(label)
+        members = [item.strip() for item in members_text.split(",")
+                   if item.strip()]
+        if len(members) < 2:
+            die("group '{}' must contain at least two variants".format(label))
+        for member in members:
+            if member not in variants:
+                die("group '{}' references unknown board '{}'".format(
+                    label, member))
+        if len(set(members)) != len(members):
+            die("group '{}' contains duplicate members".format(label))
+        groups.append({
+            "name": label,
+            "variants": members,
+            "predicted": order_prediction(members, variants),
+        })
+    return groups
+
+
+def group_prediction_summary(group):
+    prediction = group.get("predicted") or []
+    return " -> ".join(
+        "{}: {}/{} predicted hits ({:.1f}%)".format(
+            item["variant"], item["predicted_hits"], item["packages"],
+            item["predicted_hit_pct"])
+        for item in prediction)
+
+
+def bench_command(group, variants, group_work, group_results, args):
+    cmd = [
+        BENCH_SCRIPT,
+        "--work-dir", group_work,
+        "--results-dir", group_results,
+        "--scenarios", args.scenarios,
+    ]
+    for name in group["variants"]:
+        cmd.extend(["--variant", "{}={}".format(
+            name, variants[name]["defconfig"])])
+    if args.jobs is not None:
+        cmd.extend(["--jobs", str(args.jobs)])
+    if args.dl_dir:
+        cmd.extend(["--dl-dir", args.dl_dir])
+    for make_arg in args.make_arg:
+        cmd.extend(["--make-arg", make_arg])
+    if args.repeat is not None:
+        cmd.extend(["--repeat", str(args.repeat)])
+    if args.keep_outputs:
+        cmd.append("--keep-outputs")
+    if args.no_prefetch:
+        cmd.append("--no-prefetch")
+    if args.min_free_gb is not None:
+        cmd.extend(["--min-free-gb", str(args.min_free_gb)])
+    if args.allow_tmp:
+        cmd.append("--allow-tmp")
+    if args.baseline:
+        cmd.extend(["--baseline", args.baseline])
+    return cmd
+
+
+def phase_summary(phase):
+    stats = phase.get("stats") or {}
+    build = stats.get("build") or {}
+    cache = stats.get("cache") or {}
+    timing = phase.get("timing") or {}
+    saving = phase.get("savings") or {}
+    return {
+        "phase": phase.get("phase", ""),
+        "variant": phase.get("variant", ""),
+        "mode": phase.get("mode", ""),
+        "repeat": phase.get("repeat", ""),
+        "duration_sec": phase.get("duration_sec", 0),
+        "rc": phase.get("rc", 1),
+        "baseline_sec": saving.get("baseline_sec"),
+        "saved_sec": saving.get("saved_sec"),
+        "saved_pct": saving.get("saved_pct"),
+        "speedup": saving.get("speedup"),
+        "packages": build.get("packages", 0),
+        "hits": build.get("hits", 0),
+        "misses": build.get("misses", 0),
+        "excluded": build.get("excluded", 0),
+        "cache_manifests": cache.get("manifests", 0),
+        "cache_artifacts": cache.get("artifacts", 0),
+        "cache_size_kb": cache.get("size_kb", 0),
+        "timing": timing,
+    }
+
+
+def extract_package_rows(group_name, phases):
+    rows = []
+    for phase in phases:
+        stats = phase.get("stats") or {}
+        build = stats.get("build") or {}
+        mappings = [
+            ("restored", "restored_packages"),
+            ("missed", "missed_packages"),
+            ("excluded", "excluded_packages"),
+        ]
+        for status, key in mappings:
+            for item in build.get(key) or []:
+                if isinstance(item, dict):
+                    pkg = item.get("name", "")
+                    pkg_hash = item.get("hash", "")
+                else:
+                    pkg = str(item)
+                    pkg_hash = ""
+                rows.append({
+                    "group": group_name,
+                    "phase": phase.get("phase", ""),
+                    "variant": phase.get("variant", ""),
+                    "mode": phase.get("mode", ""),
+                    "status": status,
+                    "package": pkg,
+                    "hash": pkg_hash,
+                })
+    return rows
+
+
+def compute_chain_summary(phases):
+    baselines = {}
+    for phase in phases:
+        if phase.get("mode") == "no-sstate":
+            baselines[phase.get("variant", "")] = phase.get(
+                "duration_sec", 0)
+    chain_phases = [phase for phase in phases
+                    if phase.get("mode") in ("cold", "shared")]
+    if not chain_phases:
+        return {
+            "variants": [],
+            "baseline_total_sec": None,
+            "chain_total_sec": 0.0,
+            "saved_sec": None,
+            "saved_pct": None,
+            "speedup": None,
+            "hits": 0,
+            "misses": 0,
+            "excluded": 0,
+            "hit_pct": None,
+            "shared_phase_hits": 0,
+            "shared_phase_misses": 0,
+            "shared_phase_hit_pct": None,
+        }
+    chain_variants = []
+    for phase in chain_phases:
+        variant = phase.get("variant", "")
+        if variant not in chain_variants:
+            chain_variants.append(variant)
+    chain_total = sum(float(phase.get("duration_sec", 0) or 0)
+                      for phase in chain_phases)
+    complete_baseline = all(variant in baselines
+                            for variant in chain_variants)
+    baseline_total = None
+    if complete_baseline:
+        baseline_total = sum(float(baselines[variant])
+                             for variant in chain_variants)
+    hits = 0
+    misses = 0
+    excluded = 0
+    for phase in chain_phases:
+        stats = phase.get("stats") or {}
+        build = stats.get("build") or {}
+        hits += int(build.get("hits", 0) or 0)
+        misses += int(build.get("misses", 0) or 0)
+        excluded += int(build.get("excluded", 0) or 0)
+    cacheable = hits + misses
+    hit_pct = round(hits * 100.0 / cacheable, 2) if cacheable else None
+    shared_phases = [phase for phase in chain_phases
+                     if phase.get("mode") == "shared"]
+    shared_hits = 0
+    shared_misses = 0
+    for phase in shared_phases:
+        stats = phase.get("stats") or {}
+        build = stats.get("build") or {}
+        shared_hits += int(build.get("hits", 0) or 0)
+        shared_misses += int(build.get("misses", 0) or 0)
+    shared_cacheable = shared_hits + shared_misses
+    shared_hit_pct = (round(shared_hits * 100.0 / shared_cacheable, 2)
+                      if shared_cacheable else None)
+    saved = None
+    saved_pct = None
+    speedup = None
+    if baseline_total is not None:
+        saved = baseline_total - chain_total
+        if baseline_total > 0:
+            saved_pct = round(saved * 100.0 / baseline_total, 2)
+        if chain_total > 0:
+            speedup = baseline_total / chain_total
+    return {
+        "variants": chain_variants,
+        "baseline_total_sec": baseline_total,
+        "chain_total_sec": chain_total,
+        "saved_sec": saved,
+        "saved_pct": saved_pct,
+        "speedup": speedup,
+        "hits": hits,
+        "misses": misses,
+        "excluded": excluded,
+        "hit_pct": hit_pct,
+        "shared_phase_hits": shared_hits,
+        "shared_phase_misses": shared_misses,
+        "shared_phase_hit_pct": shared_hit_pct,
+    }
+
+
+def fmt_opt(value, fmt="{:.3f}"):
+    if value is None:
+        return ""
+    try:
+        return fmt.format(value)
+    except (ValueError, TypeError):
+        return str(value)
+
+
+def fmt_int(value):
+    if value is None:
+        return ""
+    return str(value)
+
+
+def write_suite_matrix(path, group_reports):
+    columns = [
+        "group", "phase", "variant", "mode", "duration_sec", "rc",
+        "baseline_sec", "saved_sec", "saved_pct", "speedup", "hits",
+        "misses", "excluded", "cache_manifests", "cache_size_kb",
+        "check_total_ms", "check_restore_ms", "check_relocate_ms",
+        "capture_total_ms", "filelist_ms",
+    ]
+    with open(path, "w") as handle:
+        handle.write("\t".join(columns) + "\n")
+        for group in group_reports:
+            for phase in group["phases"]:
+                timing = phase.get("timing") or {}
+                values = [
+                    group["name"],
+                    phase["phase"],
+                    phase["variant"],
+                    phase["mode"],
+                    fmt_opt(phase["duration_sec"]),
+                    fmt_int(phase["rc"]),
+                    fmt_opt(phase["baseline_sec"]),
+                    fmt_opt(phase["saved_sec"]),
+                    fmt_opt(phase["saved_pct"], "{:.2f}"),
+                    fmt_opt(phase["speedup"], "{:.2f}"),
+                    fmt_int(phase["hits"]),
+                    fmt_int(phase["misses"]),
+                    fmt_int(phase["excluded"]),
+                    fmt_int(phase["cache_manifests"]),
+                    fmt_int(phase["cache_size_kb"]),
+                    fmt_int(timing.get("check_total_ms", 0)),
+                    fmt_int(timing.get("check_restore_ms", 0)),
+                    fmt_int(timing.get("check_relocate_ms", 0)),
+                    fmt_int(timing.get("capture_total_ms", 0)),
+                    fmt_int(timing.get("filelist_ms", 0)),
+                ]
+                handle.write("\t".join(values) + "\n")
+
+
+def write_suite_packages(path, package_rows):
+    with open(path, "w") as handle:
+        handle.write("group\tphase\tvariant\tmode\tstatus\tpackage\thash\n")
+        for row in package_rows:
+            handle.write("{}\t{}\t{}\t{}\t{}\t{}\t{}\n".format(
+                row["group"], row["phase"], row["variant"], row["mode"],
+                row["status"], row["package"], row["hash"]))
+
+
+def write_suite_chain(path, group_reports):
+    columns = [
+        "group", "variants", "baseline_total_sec", "chain_total_sec",
+        "saved_sec", "saved_pct", "speedup", "hits", "misses", "excluded",
+        "hit_pct", "shared_phase_hits", "shared_phase_misses",
+        "shared_phase_hit_pct",
+    ]
+    with open(path, "w") as handle:
+        handle.write("\t".join(columns) + "\n")
+        for group in group_reports:
+            chain = group["chain"]
+            values = [
+                group["name"],
+                ",".join(group["variants"]),
+                fmt_opt(chain.get("baseline_total_sec")),
+                fmt_opt(chain.get("chain_total_sec")),
+                fmt_opt(chain.get("saved_sec")),
+                fmt_opt(chain.get("saved_pct"), "{:.2f}"),
+                fmt_opt(chain.get("speedup"), "{:.2f}"),
+                fmt_int(chain.get("hits")),
+                fmt_int(chain.get("misses")),
+                fmt_int(chain.get("excluded")),
+                fmt_opt(chain.get("hit_pct"), "{:.2f}"),
+                fmt_int(chain.get("shared_phase_hits")),
+                fmt_int(chain.get("shared_phase_misses")),
+                fmt_opt(chain.get("shared_phase_hit_pct"), "{:.2f}"),
+            ]
+            handle.write("\t".join(values) + "\n")
+
+
+def write_summary(path, metadata, selection, group_reports, preflight_path):
+    lines = []
+    lines.append("# sstate benchmark suite report")
+    lines.append("")
+    lines.append("- Buildroot commit: `{}`".format(metadata.get("git_commit")))
+    lines.append("- Git branch: `{}` (dirty: {})".format(
+        metadata.get("git_branch"), metadata.get("git_dirty")))
+    lines.append("- Date: {}".format(metadata.get("date")))
+    lines.append("- Work dir: `{}`".format(metadata.get("work_dir")))
+    lines.append("- Results dir: `{}`".format(metadata.get("results_dir")))
+    lines.append("- Scenarios: {}".format(metadata.get("scenarios")))
+    lines.append("- Selection mode: {}".format(selection.get("mode")))
+    if selection.get("mode") == "auto":
+        lines.append("- Auto thresholds: min-hit-pct={}, max-group-size={}".format(
+            selection.get("min_hit_pct"), selection.get("max_group_size")))
+    lines.append("- Preflight report: `{}`".format(preflight_path))
+    lines.append("")
+    lines.append("## Selected combinations")
+    lines.append("")
+    lines.append("| Group | Ordered variants | Predicted sharing |")
+    lines.append("|---|---|---|")
+    for group in selection.get("groups", []):
+        lines.append("| {} | {} | {} |".format(
+            group["name"], " -> ".join(group["variants"]),
+            group_prediction_summary(group)))
+    lines.append("")
+    chain_by_name = {group["name"]: group["chain"]
+                     for group in group_reports}
+    lines.append("## Group chain summary")
+    lines.append("")
+    lines.append("| Group | Chain | Baseline (s) | Chain (s) | Saved (s) | Saved (%) | Speedup | Chain hits/misses | Hit (%) | Shared-phase hit (%) |")
+    lines.append("|---|---|---:|---:|---:|---:|---:|---:|---:|---:|")
+    for group in selection.get("groups", []):
+        name = group["name"]
+        chain = chain_by_name.get(name, {})
+        lines.append("| {} | {} | {} | {} | {} | {} | {} | {}/{} | {} | {} |".format(
+            name, " -> ".join(group["variants"]),
+            fmt_opt(chain.get("baseline_total_sec")),
+            fmt_opt(chain.get("chain_total_sec")),
+            fmt_opt(chain.get("saved_sec")),
+            fmt_opt(chain.get("saved_pct"), "{:.2f}"),
+            fmt_opt(chain.get("speedup"), "{:.2f}"),
+            fmt_int(chain.get("hits")), fmt_int(chain.get("misses")),
+            fmt_opt(chain.get("hit_pct"), "{:.2f}"),
+            fmt_opt(chain.get("shared_phase_hit_pct"), "{:.2f}")))
+    lines.append("")
+    for group in group_reports:
+        lines.append("## Group {}: {}".format(
+            group["name"], " -> ".join(group["variants"])))
+        lines.append("")
+        lines.append("Predicted: {}".format(
+            group_prediction_summary({"predicted": group["predicted"]})))
+        lines.append("")
+        lines.append("| Phase | Variant | Mode | Duration (s) | Saved vs baseline | Hits | Misses | Excluded | check ms | restore ms | relocate ms | capture ms | filelist ms |")
+        lines.append("|---|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|")
+        for phase in group["phases"]:
+            timing = phase.get("timing") or {}
+            saved = ""
+            if phase.get("saved_sec") is not None:
+                saved = "{}s ({:.1f}%, {:.2f}x)".format(
+                    fmt_opt(phase["saved_sec"]),
+                    phase["saved_pct"] if phase.get("saved_pct") is not None
+                    else 0.0,
+                    phase["speedup"] if phase.get("speedup") is not None
+                    else 0.0)
+            lines.append("| {} | {} | {} | {} | {} | {} | {} | {} | {} | {} | {} | {} | {} |".format(
+                phase["phase"], phase["variant"], phase["mode"],
+                fmt_opt(phase["duration_sec"]), saved,
+                fmt_int(phase["hits"]), fmt_int(phase["misses"]),
+                fmt_int(phase["excluded"]),
+                fmt_int(timing.get("check_total_ms", 0)),
+                fmt_int(timing.get("check_restore_ms", 0)),
+                fmt_int(timing.get("check_relocate_ms", 0)),
+                fmt_int(timing.get("capture_total_ms", 0)),
+                fmt_int(timing.get("filelist_ms", 0))))
+        lines.append("")
+        chain = group["chain"]
+        lines.append("Chain incremental summary: baseline {:.3f}s, chain "
+                     "{:.3f}s, saved {}, speedup {}, shared-phase hits/misses "
+                     "{}/{}, shared-phase hit {}%".format(
+                         chain.get("baseline_total_sec") or 0.0,
+                         chain.get("chain_total_sec") or 0.0,
+                         fmt_opt(chain.get("saved_sec")) or "n/a",
+                         fmt_opt(chain.get("speedup"), "{:.2f}") or "n/a",
+                         chain.get("shared_phase_hits", 0),
+                         chain.get("shared_phase_misses", 0),
+                         fmt_opt(chain.get("shared_phase_hit_pct"),
+                                 "{:.2f}") or "n/a"))
+        lines.append("")
+    lines.append("## Artifacts")
+    lines.append("")
+    lines.append("- `suite-results.json`: complete machine-readable suite results")
+    lines.append("- `suite-matrix.tsv`: phase-level metrics across groups")
+    lines.append("- `suite-chain.tsv`: chain-level incremental savings")
+    lines.append("- `suite-packages.tsv`: per-phase package hit/miss/excluded rows")
+    lines.append("- `selection.json`: selected groups and predicted sharing")
+    lines.append("- `preflight.json`: full preflight analysis")
+    lines.append("")
+    with open(path, "w") as handle:
+        handle.write("\n".join(lines))
+
+
+def main(argv):
+    parser = argparse.ArgumentParser(
+        description="Select and benchmark sstate-sharing board combinations")
+    parser.add_argument("--board", action="append", default=[],
+                        help="Candidate board NAME=DEFCONFIG (repeatable)")
+    parser.add_argument("--group", action="append", default=[],
+                        help="Explicit ordered group NAME=v1,v2[,v3] "
+                             "(repeatable; labels refer to --board names)")
+    parser.add_argument("--selection", choices=["auto", "explicit"],
+                        default=None)
+    parser.add_argument("--min-hit-pct", type=float, default=10.0,
+                        help="Auto-selection similarity threshold (default: 10)")
+    parser.add_argument("--max-group-size", type=int, default=4,
+                        help="Maximum variants per auto-selected group "
+                             "(default: 4)")
+    parser.add_argument("--work-dir", default=os.path.join(
+        os.getcwd(), "sstate-suite-work"))
+    parser.add_argument("--results-dir", default="")
+    parser.add_argument("--preflight-json", default="",
+                        help="Reuse an existing preflight JSON report")
+    parser.add_argument("--scenarios", default="no-sstate,cold,shared,warm")
+    parser.add_argument("--jobs", type=int, default=None)
+    parser.add_argument("--dl-dir", default="")
+    parser.add_argument("--make-arg", action="append", default=[])
+    parser.add_argument("--repeat", type=int, default=None)
+    parser.add_argument("--keep-outputs", action="store_true")
+    parser.add_argument("--no-prefetch", action="store_true")
+    parser.add_argument("--min-free-gb", type=int, default=None)
+    parser.add_argument("--allow-tmp", action="store_true")
+    parser.add_argument("--baseline", default="")
+    parser.add_argument("--force", action="store_true",
+                        help="Rerun/overwrite managed group directories")
+    parser.add_argument("--dry-run", action="store_true",
+                        help="Run preflight/selection and print the plan")
+    args = parser.parse_args(argv)
+
+    if args.max_group_size < 2:
+        die("--max-group-size must be at least 2")
+    if args.selection is None:
+        args.selection = "explicit" if args.group else "auto"
+    if args.selection == "explicit" and not args.group:
+        die("--selection explicit requires at least one --group")
+    if args.selection == "auto" and args.group:
+        die("--group cannot be combined with --selection auto")
+
+    work_dir = abspath(args.work_dir)
+    results_dir = abspath(args.results_dir) if args.results_dir else \
+        os.path.join(work_dir, "results")
+    if not args.allow_tmp:
+        for path in (work_dir, results_dir):
+            if is_tmp_path(path):
+                die("refusing tmpfs path '{}'; use disk-backed storage or "
+                    "--allow-tmp".format(path))
+    if os.path.exists(work_dir) and not os.path.isdir(work_dir):
+        die("work dir is not a directory: {}".format(work_dir))
+    if dir_has_entries(work_dir) and not args.force:
+        die("work dir must be new or empty: {} (use --force to reuse "
+            "managed outputs)".format(work_dir))
+    os.makedirs(work_dir, exist_ok=True)
+    os.makedirs(results_dir, exist_ok=True)
+    os.makedirs(os.path.join(work_dir, "tmp"), exist_ok=True)
+
+    env = os.environ.copy()
+    env["TMPDIR"] = os.path.join(work_dir, "tmp")
+    env["TMP"] = env["TMPDIR"]
+    env["TEMP"] = env["TMPDIR"]
+
+    preflight_path = os.path.join(results_dir, "preflight.json")
+    if args.preflight_json:
+        source = abspath(args.preflight_json)
+        if not os.path.isfile(source):
+            die("preflight JSON not found: {}".format(source))
+        preflight = load_json(source)
+        if source != preflight_path:
+            shutil.copyfile(source, preflight_path)
+        log("using existing preflight report {}".format(source))
+    else:
+        boards = parse_board_specs(args.board)
+        if not boards:
+            die("at least one --board is required unless --preflight-json "
+                "is given")
+        preflight_work = os.path.join(work_dir, "preflight")
+        cmd = [PREFLIGHT_SCRIPT]
+        for board in boards:
+            cmd.extend(["--variant", "{}={}".format(
+                board["name"], board["defconfig"])])
+        cmd.extend([
+            "--work-dir", preflight_work,
+            "--format", "json",
+            "--output", preflight_path,
+        ])
+        if args.allow_tmp:
+            cmd.append("--allow-tmp")
+        log("running preflight analysis for {} board(s)".format(len(boards)))
+        rc = subprocess.call(cmd, env=env)
+        if rc != 0:
+            die("preflight analysis failed (rc={})".format(rc))
+        preflight = load_json(preflight_path)
+
+    variants = variant_map_from_preflight(preflight)
+    if not variants:
+        die("preflight report contains no variants")
+
+    if args.selection == "auto":
+        groups = auto_select_groups(variants, args.min_hit_pct,
+                                    args.max_group_size)
+        if not groups:
+            die("no board combination met --min-hit-pct {}; lower the "
+                "threshold, add better candidates, or use --group".format(
+                    args.min_hit_pct))
+    else:
+        groups = explicit_groups(args.group, variants)
+
+    selection = {
+        "schema": "sstate-bench-selection-v1",
+        "mode": args.selection,
+        "min_hit_pct": args.min_hit_pct if args.selection == "auto" else None,
+        "max_group_size": args.max_group_size
+        if args.selection == "auto" else None,
+        "boards": [
+            {"name": name, "defconfig": variants[name]["defconfig"]}
+            for name in variants
+        ],
+        "groups": groups,
+    }
+    selection_path = os.path.join(results_dir, "selection.json")
+    write_json(selection_path, selection)
+
+    log("selected {} group(s):".format(len(groups)))
+    for group in groups:
+        log("  {}: {} ({})".format(
+            group["name"], " -> ".join(group["variants"]),
+            group_prediction_summary(group)))
+
+    if args.dry_run:
+        print("[dry-run] selection file: {}".format(selection_path))
+        print("[dry-run] preflight file: {}".format(preflight_path))
+        for group in groups:
+            group_work = os.path.join(work_dir, "groups", group["name"])
+            group_results = os.path.join(results_dir, "groups",
+                                         group["name"])
+            print("[dry-run] group {}: work={} results={}".format(
+                group["name"], group_work, group_results))
+            print("          command: {}".format(" ".join(
+                bench_command(group, variants, group_work, group_results,
+                              args))))
+        return 0
+
+    if args.baseline and not os.path.isfile(args.baseline):
+        die("baseline results JSON not found: {}".format(args.baseline))
+
+    group_reports = []
+    for group in groups:
+        group_name = group["name"]
+        group_work = os.path.join(work_dir, "groups", group_name)
+        group_results = os.path.join(results_dir, "groups", group_name)
+        result_json = os.path.join(group_results, "results.json")
+        if os.path.isfile(result_json) and not args.force:
+            log("group {} already has results, skipping (use --force to "
+                "rerun): {}".format(group_name, result_json))
+        else:
+            if args.force:
+                if os.path.isdir(group_work):
+                    shutil.rmtree(group_work)
+                if os.path.isdir(group_results):
+                    shutil.rmtree(group_results)
+            elif dir_has_entries(group_work):
+                die("group work dir exists without results: {} (use --force "
+                    "to clean and rerun)".format(group_work))
+            cmd = bench_command(group, variants, group_work, group_results,
+                                args)
+            log("running group {}: {}".format(
+                group_name, " -> ".join(group["variants"])))
+            rc = subprocess.call(cmd, env=env)
+            if rc != 0:
+                die("benchmark failed for group {} (rc={})".format(
+                    group_name, rc))
+            if not os.path.isfile(result_json):
+                die("benchmark for group {} did not produce {}".format(
+                    group_name, result_json))
+
+        group_data = load_json(result_json)
+        phases = group_data.get("phases") or []
+        summaries = [phase_summary(phase) for phase in phases]
+        package_rows = extract_package_rows(group_name, phases)
+        group_reports.append({
+            "name": group_name,
+            "variants": group["variants"],
+            "predicted": group["predicted"],
+            "results_dir": group_results,
+            "results_json": result_json,
+            "phases": summaries,
+            "chain": compute_chain_summary(phases),
+            "package_rows": package_rows,
+        })
+
+    git_commit, git_branch, git_dirty = git_metadata()
+    metadata = {
+        "date": datetime.datetime.now().astimezone().isoformat(
+            timespec="seconds"),
+        "git_commit": git_commit,
+        "git_branch": git_branch,
+        "git_dirty": git_dirty,
+        "work_dir": work_dir,
+        "results_dir": results_dir,
+        "scenarios": args.scenarios,
+        "preflight_json": preflight_path,
+    }
+    suite = {
+        "schema": "sstate-bench-suite-v1",
+        "metadata": metadata,
+        "selection": selection,
+        "groups": [
+            {
+                "name": group["name"],
+                "variants": group["variants"],
+                "predicted": group["predicted"],
+                "results_dir": group["results_dir"],
+                "results_json": group["results_json"],
+                "phases": group["phases"],
+                "chain": group["chain"],
+            }
+            for group in group_reports
+        ],
+    }
+    write_json(os.path.join(results_dir, "suite-results.json"), suite)
+    write_suite_matrix(os.path.join(results_dir, "suite-matrix.tsv"),
+                       group_reports)
+    write_suite_chain(os.path.join(results_dir, "suite-chain.tsv"),
+                      group_reports)
+    package_rows = []
+    for group in group_reports:
+        package_rows.extend(group["package_rows"])
+    write_suite_packages(os.path.join(results_dir, "suite-packages.tsv"),
+                         package_rows)
+    write_summary(os.path.join(results_dir, "suite-summary.md"),
+                  metadata, selection, group_reports, preflight_path)
+
+    log("suite results written to:")
+    log("  {}".format(os.path.join(results_dir, "suite-results.json")))
+    log("  {}".format(os.path.join(results_dir, "suite-matrix.tsv")))
+    log("  {}".format(os.path.join(results_dir, "suite-chain.tsv")))
+    log("  {}".format(os.path.join(results_dir, "suite-packages.tsv")))
+    log("  {}".format(os.path.join(results_dir, "suite-summary.md")))
+    return 0
+
+
+if __name__ == "__main__":
+    sys.exit(main(sys.argv[1:]))
diff --git a/support/scripts/sstate-cache-test.sh b/support/scripts/sstate-cache-test.sh
index 35490638d3..5b0fe534fa 100755
--- a/support/scripts/sstate-cache-test.sh
+++ b/support/scripts/sstate-cache-test.sh
@@ -26,6 +26,8 @@ RELOCATE_SCRIPT="$TOPDIR/support/scripts/sstate-relocate.sh"
 STATS_SCRIPT="$TOPDIR/support/scripts/sstate-stats.sh"
 BENCH_SCRIPT="$TOPDIR/support/scripts/sstate-bench.sh"
 BENCH_REPORT_SCRIPT="$TOPDIR/support/scripts/sstate-bench-report.py"
+BENCH_PREFLIGHT_SCRIPT="$TOPDIR/support/scripts/sstate-bench-preflight.py"
+BENCH_SUITE_SCRIPT="$TOPDIR/support/scripts/sstate-bench-suite.py"
 DEFCONFIG="$TOPDIR/configs/sstate-cache-test_defconfig"
 JOBS="${JOBS:-8}"
 
@@ -801,6 +803,166 @@ PY
     pass "sstate-bench-report.py compares against a baseline results.json"
 }
 
+test_sstate_bench_suite() {
+    echo "== sstate-bench-suite integrated selection/report tests"
+    if ! command -v python3 >/dev/null 2>&1; then
+        echo "SKIP: python3 not available for suite tests"
+        return 0
+    fi
+    local tmp="$WORK/sstate-suite"
+    mkdir -p "$tmp"
+
+    # Auto-selection preflight on two identical configs; --dry-run must not
+    # execute any build.
+    "$BENCH_SUITE_SCRIPT" \
+        --board a=sstate-cache-test_defconfig \
+        --board b=sstate-cache-test_defconfig \
+        --work-dir "$tmp/dry" \
+        --allow-tmp --dry-run > "$tmp/dry.log" 2>&1 \
+        || fail "sstate-bench-suite dry-run failed"
+    grep -q 'group-1: a -> b' "$tmp/dry.log" \
+        || fail "sstate-bench-suite auto-selection did not select the pair"
+    [ -f "$tmp/dry/results/preflight.json" ] \
+        || fail "sstate-bench-suite did not save preflight report"
+    [ -f "$tmp/dry/results/selection.json" ] \
+        || fail "sstate-bench-suite did not save selection report"
+    pass "sstate-bench-suite auto-selects high-sharing boards and plans without building"
+
+    # Explicit groups with reusable preflight report.
+    "$BENCH_SUITE_SCRIPT" \
+        --preflight-json "$tmp/dry/results/preflight.json" \
+        --group custom=a,b \
+        --work-dir "$tmp/custom" \
+        --allow-tmp --dry-run > "$tmp/custom.log" 2>&1 \
+        || fail "sstate-bench-suite explicit-group dry-run failed"
+    grep -q 'custom: a -> b' "$tmp/custom.log" \
+        || fail "sstate-bench-suite did not honor explicit group"
+    python3 - "$tmp/custom/results/selection.json" <<'PY'
+import json
+import sys
+with open(sys.argv[1]) as handle:
+    d = json.load(handle)
+assert d["mode"] == "explicit"
+assert len(d["groups"]) == 1
+assert d["groups"][0]["name"] == "custom"
+assert d["groups"][0]["variants"] == ["a", "b"]
+assert d["groups"][0]["predicted"][1]["predicted_hits"] == \
+    d["groups"][0]["predicted"][1]["packages"]
+PY
+    pass "sstate-bench-suite supports explicit groups and preflight reuse"
+
+    # Inject synthetic benchmark results and let the suite combine them.
+    local results="$tmp/dry/results"
+    local group_results="$results/groups/group-1"
+    mkdir -p "$group_results"
+    python3 - "$group_results/results.json" <<'PY'
+import json
+import sys
+
+def phase(name, variant, mode, duration, hits, misses,
+          restored, missed, baseline, saved, pct, speedup):
+    return {
+        "phase": name,
+        "variant": variant,
+        "mode": mode,
+        "duration_sec": duration,
+        "rc": 0,
+        "stats": {
+            "cache": {
+                "dir": "/cache",
+                "manifests": 2 if hits else 0,
+                "artifacts": 0,
+                "size_human": "0",
+                "size_kb": 0,
+                "hash_files": 0,
+            },
+            "build": {
+                "dir": "/build",
+                "packages": 2,
+                "hits": hits,
+                "misses": misses,
+                "excluded": 0,
+                "restored_packages": restored,
+                "missed_packages": missed,
+                "excluded_packages": [],
+            },
+        },
+        "timing": {
+            "check_total_ms": 12 if mode != "no-sstate" else 0,
+            "check_restore_ms": 3 if mode != "no-sstate" else 0,
+            "check_relocate_ms": 2 if mode != "no-sstate" else 0,
+            "capture_total_ms": 0,
+            "filelist_ms": 1 if mode == "shared" else 0,
+        },
+        "savings": {
+            "baseline_sec": baseline,
+            "saved_sec": saved,
+            "saved_pct": pct,
+            "speedup": speedup,
+        },
+        "logs": {},
+    }
+
+p1 = {"name": "pkg1", "hash": "h1"}
+p2 = {"name": "pkg2", "hash": "h2"}
+report = {
+    "schema": "sstate-bench-v1",
+    "metadata": {"git_commit": "deadbeef"},
+    "phases": [
+        phase("no-sstate-a", "a", "no-sstate", 100.0, 0, 0,
+              [], [], None, None, None, None),
+        phase("no-sstate-b", "b", "no-sstate", 110.0, 0, 0,
+              [], [], None, None, None, None),
+        phase("cold-a", "a", "cold", 80.0, 0, 2,
+              [], [p1, p2], 100.0, 20.0, 20.0, 1.25),
+        phase("shared-b", "b", "shared", 30.0, 2, 0,
+              [p1, p2], [], 110.0, 80.0, 72.7272727, 3.6666667),
+    ],
+}
+with open(sys.argv[1], "w") as handle:
+    json.dump(report, handle, indent=2)
+PY
+
+    "$BENCH_SUITE_SCRIPT" \
+        --preflight-json "$results/preflight.json" \
+        --work-dir "$tmp/combine-work" \
+        --results-dir "$results" \
+        --allow-tmp > "$tmp/combine.log" 2>&1 \
+        || fail "sstate-bench-suite combine failed: $(tail -5 "$tmp/combine.log")"
+    for f in suite-results.json suite-matrix.tsv suite-chain.tsv \
+             suite-packages.tsv suite-summary.md; do
+        [ -s "$results/$f" ] || fail "sstate-bench-suite did not create $f"
+    done
+    python3 - "$results/suite-results.json" <<'PY'
+import json
+import sys
+with open(sys.argv[1]) as handle:
+    d = json.load(handle)
+assert d["schema"] == "sstate-bench-suite-v1"
+assert len(d["groups"]) == 1
+chain = d["groups"][0]["chain"]
+assert chain["baseline_total_sec"] == 210.0
+assert chain["chain_total_sec"] == 110.0
+assert abs(chain["saved_sec"] - 100.0) < 0.001
+assert abs(chain["saved_pct"] - 47.619) < 0.01
+assert chain["hits"] == 2 and chain["misses"] == 2
+assert chain["shared_phase_hits"] == 2
+assert chain["shared_phase_misses"] == 0
+assert abs(chain["shared_phase_hit_pct"] - 100.0) < 0.001
+PY
+    grep -q $'^group-1\tno-sstate-a\ta\tno-sstate' \
+        "$results/suite-matrix.tsv" \
+        || fail "sstate-bench-suite matrix TSV missing group row"
+    grep -q $'^group-1\ta,b\t210.000\t110.000\t100.000' \
+        "$results/suite-chain.tsv" \
+        || fail "sstate-bench-suite chain TSV missing computed totals"
+    [ "$(wc -l < "$results/suite-packages.tsv")" -eq 5 ] \
+        || fail "sstate-bench-suite package matrix row count mismatch"
+    grep -q 'Chain incremental summary' "$results/suite-summary.md" \
+        || fail "sstate-bench-suite summary missing chain summary"
+    pass "sstate-bench-suite combines group results into suite statistics"
+}
+
 test_manifest() {
     echo "== manifest helper unit tests"
     local tmp="$WORK/manifest"
@@ -1926,6 +2088,7 @@ main() {
             test_docker_run_cache_mount
             test_sstate_stats
             test_sstate_bench
+            test_sstate_bench_suite
             test_manifest
             run_relocation_tests
             test_capture
@@ -1946,6 +2109,7 @@ main() {
             test_docker_run_cache_mount
             test_sstate_stats
             test_sstate_bench
+            test_sstate_bench_suite
             test_manifest
             run_relocation_tests
             test_capture
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
