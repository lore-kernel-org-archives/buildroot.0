Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD0E6606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 12:50:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=k7q/ioPK;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=TBEyCceJ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9C90F606F5;
	Wed, 30 Dec 2026 12:50:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MKIGV4SoH1eJ; Wed, 30 Dec 2026 12:50:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 4C0B660744
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798634985;
	b=Ho4tB7qPY6MVMjZjXAktsLR+zOl7bEPK0i3PfQO8F8xzcidAxT4Bcb0RXoIMwGayDRjy
	 wBNyCYLdBwPJgArDTWrwgeFrxdUAj28tcRiXuB0QGQuM/9UBU512WhOtFF923O1EnA8Zu
	 2iZHNorzr+oPYAsQQhCG0InhrGLWCN+kTKZQGLmXnyw+aIMn2ueY58R2qkvHSKK9EI79k
	 6ahigmQa9cSsIVZOYRvJ12401vvAw8T/Z+sK4aJTBRbK/Ejtc4R1sjRnzLSQsuIkWvuGY
	 zL25+nC645Q5txAXKG5vbEjYk8ddAQKjf8xcoBiDTHdW674O4oYceP1TNB83eXIC8gg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798634985;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=XMvBnMYT0grC3K+2WXNZo30VO/UMlBlxMAdWDCVLzsE=;
	b=omGIG7qf+mJZzEoervFlYGLwksSpeHkKzfBRvQjm1vE7ur2jPC2KTBcfiRODXq1mUeYn
	 F2Z5kzSQKUhY5Y56xifwLs/xlPd6rrEpdWM0X+QPzDXnIsKvrooosuzsF6efRV2pWKhyp
	 wIx+ay3LujV6wBBJpvTnP9wcOa00EmOGBKDxO2yAdAU532SRjQ9+icJhAE9Sr8CogkdOd
	 rcwWotUhF9MtPXU/7W64ChAr0csTIbLXeVYM1OkW77sQRZ88rwIKreUjNUHaUGVpagS2T
	 QuutMEYX2r/U40EjnTgDFb5XhICjKDARuxjzUC7vbqk0Rs87h/wBbASHjrJJjwxpqMA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798634985;
	bh=XMvBnMYT0grC3K+2WXNZo30VO/UMlBlxMAdWDCVLzsE=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=k7q/ioPKxIcyz521+7KNfvwwa5dz35x72bNZxvFYWlpfSSDOEp2Z78IZOrvRHJAsV
	 WkxNRevdSY5bYZqUtj6OHOcfQylaMxsoqNWNCa5LE1Q2VwXBe1HApXBjUawCby7fOm
	 vg3tk7UMPtwRTZeK2WjeIaNgWI6JgGlsREhrZgTrciJ3+C0paCmsVyywG+wyy4HB0g
	 Rjhb5oh7riUlafnQnPinTh+8ZnHmk6bSZEfDEpaPxi6rq7SZh1nD8RhJbq1ub2E5pB
	 2iQHjCWgEVmfFVY+A5ThV9Z8QuY8wKFUa0fnCtxAI2hdCrFaGB9jMXlzzoccUqOKcu
	 7vvTBbru2/OsQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4C0B660744;
	Wed, 30 Dec 2026 12:49:45 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 402F191C
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:49:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1C4B5809C1
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:49:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1wrG_y2_YuGO for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 12:49:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 5733680962
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::336"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::336; helo=mail-wm1-x336.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=TBEyCceJ
Received: from mail-wm1-x336.google.com (mail-wm1-x336.google.com
 [IPv6:2a00:1450:4864:20::336])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5733680962
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:49:35 +0000 (UTC)
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a00so47107575e9.3
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 04:49:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798634974; x=1799239774;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+s786kdKVU7n+saEBHfiDwbZEXbk7pa5XQ3duUAKOeg=;
 b=TBEyCceJQOemERhpIzkUvpWJBFm0obEkM0/G3dmdf29ZDcYPT3Q9pzXj0mkslXgmyz
 olMkk+8vvjFGiY1nED1IcPh075WM26s/oWa+SQdo0Ou/rg41IPWJY4K0E5Usb810CueL
 bgv5UmisuyIsWYlSrzzdfQo1OFt1EVfQCtGrI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798634974; x=1799239774;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=+s786kdKVU7n+saEBHfiDwbZEXbk7pa5XQ3duUAKOeg=;
 b=QKPMEhezcCXYhSD3UJDXSNz1ARWyu1NawPA+U2PG3u8kI9BzvDeH3BMaaawEnkhetz
 4U6DPWTaOf/7F7TuoXwcLF/Y9d6cCtAE1CYDRLi/w20FhZBjuBsEuLJZhnOU4QyFYG+Y
 LW+ER7J6AwPG8toStdyoG1QD25LkcX5VTLurHZS3QZzQmJhL5OkcQ9tUkQOUHr51cjXA
 2mod+oZzZFGqA+Jgluk8OwVMObXxdr24ZqvP5j1dUpjfNwVXlpaY47Zpmw56hVG8H6qb
 e9ymrgWVmfZHdLHMREa6MXz6AqlStrmUHcuJooTP8DUgiCQtvJb3kBIlc8R5pueQg+0y
 LxEg==
X-Gm-Message-State: AB4q+uE0UWF0mPXm2tJq9mfPXADRNJCt6x0C7c29qPwvLdvul05o/wbX
 I5QnEkM9gSTNjViIQx73Md2a4UXDyNRUuLby00CM7UHxm66+4dVdGAQMXE5R7w8XFnkOAVmn908
 25iq6c6s=
X-Gm-Gg: AZFdTZft7qwJiUl8FnlxWHCnM2+vK3+sBrMXcC+kwxZM4lyuu1CA4jCgbpF5lDd4n3t
 TLrAZsau/To7gE0C0sjqn0vPHCEEYzLEXX/PV/WoBBksrUwQORmWMorXoq3ToWcVJfWbefZ493G
 zuxbjmH37HqIIAar1ag0CGxOWy7v5+AvID2JqWNIFuQjkaVBsYQ0CktjevAec5wJRR9WBwQKUmV
 wWMl/Yb9g4pAW4k93pB4Oajis2OKUZijDvYRV/+BKXKwPaspgSAQL79WrKnOlF286kPX2wCdUzV
 w07Ttu2aZLbUGb5M7jAN19OYOE8F0W0u8YqmwZsvRxGLirtwZ96H/9AUN33eqFmIJykvRnldPkX
 54vN3FfQldejlkPuMyqUM9y00uGn4b6iUK4TSPWGlkI57I7+xPQeFl/r7lepi5zgdR1z+osdWEg
 2cA6SymExCnKsQZB73w1lxiYcB69+FAR70yaIs8Yf9U93EHwY2uqfe33nowjkmBjXNMTW/dAylz
 woI4g+RS5yaLu7CMD3DWQ/1GhNlIpqL9jjhL3N9DsxfHSIGNEZYWep0zECeucrh5uEZTnwguwjX
 FzZT18hvb3gtD45uFzfB1kPoO4ZsMWLLk8JH+iqcGtABXZtsSKnWUV5vojxq6/fRaZuvnxCgfql
 Mv/alMDoJg3az4o99Z9k0Z2Z/KY/vGRPyQHxQ3XNrItD1l5OiG9I1Z3HSF8TpniqWnkxMT80Iu1
 I=
X-Received: by 2002:a05:600c:4ecd:b0:4bd:bb06:c608 with SMTP id
 5b1f17b1804b1-4bdcf8b8dfemr436183695e9.27.1798634972267; 
 Wed, 30 Dec 2026 04:49:32 -0800 (PST)
Received: from panicking.amarulasolutions.com
 (mob-31-26-90-208.net.vodafone.it. [31.26.90.208])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf2a0125d5sm480272085e9.0.2026.12.30.04.49.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 04:49:31 -0800 (PST)
From: Michael Trimarchi <michael@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: linux-amarula@amarulasolutions.com, thomas.petazzoni@bootlin.com,
 giulio.benetti@benettiengineering.com,
 Michael Trimarchi <michael@amarulasolutions.com>
Date: Wed, 30 Dec 2026 13:48:23 +0100
Message-ID: <20261230124832.885341-26-michael@amarulasolutions.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230124832.885341-1-michael@amarulasolutions.com>
References: <20261230124832.885341-1-michael@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v3 25/29] sstate-cache: add timing
 instrumentation and benchmark framework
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

Record opt-in per-package sstate timings when SSTATE_TIMING=1: cache
checks, artifact captures and file-list restores are written as TSV rows
to $(BUILD_DIR)/sstate-timing.tsv (overridable with SSTATE_TIMING_LOG).
No timing helpers run when instrumentation is disabled.

Extend sstate-stats.sh with JSON (sstate-stats-v1) and TSV output,
plus timing aggregates parsed from the timing log. Pass the timing log
through the make sstate-stats target.

Add sstate-bench.sh and sstate-bench-report.py to run reproducible
benchmark matrices across variants (no-sstate, cold, shared, warm,
warm-clean), with source prefetch, disk-backed work directories and
TMPDIR isolation, per-phase stats and timing collection, and JSON/TSV/
Markdown reports with optional baseline comparisons.

Add unit and smoke test coverage and document the timing log, stats
formats and benchmark workflow in the manual.

Assisted-By: LLM
Signed-off-by: Michael Trimarchi <michael@amarulasolutions.com>
---
 Makefile                               |   6 +-
 docs/manual/sstate-cache-support.adoc  | 148 ++++++
 package/pkg-generic.mk                 | 102 ++++
 support/scripts/sstate-bench-report.py | 341 +++++++++++++
 support/scripts/sstate-bench.sh        | 633 +++++++++++++++++++++++++
 support/scripts/sstate-cache-test.sh   | 247 +++++++++-
 support/scripts/sstate-stats.sh        | 281 +++++++++--
 7 files changed, 1721 insertions(+), 37 deletions(-)
 create mode 100755 support/scripts/sstate-bench-report.py
 create mode 100755 support/scripts/sstate-bench.sh

diff --git a/Makefile b/Makefile
index 689845ee35..8f6a8a7cf5 100644
--- a/Makefile
+++ b/Makefile
@@ -515,11 +515,14 @@ export BINARIES_DIR
 SSTATE_DIR = $(or $(SSTATE_DIR_OVERRIDE),$(call qstrip,$(BR2_SSTATE_CACHE_DIR)),$(HOME)/.buildroot-sstate-cache)
 SSTATE_HASH_DIR = $(SSTATE_DIR)/hashes
 SSTATE_STATE_DIR = $(BUILD_DIR)/.sstate-hashes
+# Opt-in timing data for sstate operations (used by the benchmark framework).
+SSTATE_TIMING_LOG ?= $(BUILD_DIR)/sstate-timing.tsv
 
 export BASE_DIR
 export SSTATE_DIR
 export SSTATE_HASH_DIR
 export SSTATE_STATE_DIR
+export SSTATE_TIMING SSTATE_TIMING_LOG
 
 ################################################################################
 #
@@ -1192,7 +1195,8 @@ sstate-stats:
 	$(Q)$(TOPDIR)/support/scripts/sstate-stats.sh \
 		--build-dir "$(BUILD_DIR)" \
 		--cache-dir "$(SSTATE_DIR)" \
-		--hash-dir "$(SSTATE_HASH_DIR)"
+		--hash-dir "$(SSTATE_HASH_DIR)" \
+		--timing-log "$(SSTATE_TIMING_LOG)"
 
 .PHONY: distclean
 distclean: clean
diff --git a/docs/manual/sstate-cache-support.adoc b/docs/manual/sstate-cache-support.adoc
index 060be6a795..5c6fd1848f 100644
--- a/docs/manual/sstate-cache-support.adoc
+++ b/docs/manual/sstate-cache-support.adoc
@@ -378,3 +378,151 @@ files, and the current build's hit, miss and excluded package counts with
 the corresponding package names and hashes. Pass +--summary+ to the
 script together with +--build-dir+ and +--cache-dir+ to print only the
 summary counts.
+
+[[sstate-cache-measurement]]
+===== Measuring and benchmarking sstate-cache
+
+Two opt-in facilities help quantify sstate-cache performance: per-package
+timing emitted by the build, and a benchmark orchestrator that runs a
+reproducible scenario matrix across one or more Buildroot configurations.
+
+[[sstate-cache-timing]]
+====== Per-package timing data
+
+Set +SSTATE_TIMING=1+ when invoking +make+ to instruct sstate-cache to
+record timing data. The build writes tab-separated rows to
++$(BUILD_DIR)/sstate-timing.tsv+ by default; override the location with
++SSTATE_TIMING_LOG=/path/to/timing.tsv+. When +SSTATE_TIMING+ is not
++1+, no timing rows are written and no extra helper is invoked.
+
+The timing log contains three row types:
+
+----
+sstate-check	<pkg>	<hash>	<outcome>	<hash_ms>	<lock_ms>	<verify_ms>	<prepare_ms>	<restore_ms>	<relocate_ms>	<total_ms>
+sstate-capture	<pkg>	<hash>	<lock_ms>	<capture_ms>	<publish_ms>	<total_ms>
+sstate-filelist	<pkg>	<hash>	<ms>
+----
+
++sstate-check+ rows are emitted for every package considered by the cache
++check. Outcomes are +hit+, +miss+, +forced-miss+ or +excluded+.
++sstate-capture+ rows are emitted when a cache miss publishes artifacts.
++sstate-filelist+ rows are emitted when a cache hit reconstructs package
+file lists. Timings are in milliseconds and are only recorded when the
+corresponding phase ran; for example +restore_ms+ is zero on a miss.
+
++sstate-stats.sh+ (and +make sstate-stats+) automatically reads the
++timing log when it is present and aggregates the timing columns. The
+script also supports machine-readable output for scripts and CI:
+
+----
+$ support/scripts/sstate-stats.sh --build-dir output/build \
+    --cache-dir ~/.buildroot-sstate-cache --format json
+$ support/scripts/sstate-stats.sh --build-dir output/build \
+    --cache-dir ~/.buildroot-sstate-cache --format tsv
+----
+
++--format text+ is the default human-readable report. +--format json+
++emits the +sstate-stats-v1+ schema with +cache+, +build+ and +timing+
++objects. +--format tsv+ emits +key<TAB>value+ summary rows followed by
++restored-package+, +missed-package+ and +excluded-package+ rows.
++--summary+ suppresses package lists and package rows in all formats.
++Pass +--timing-log <file>+ to aggregate a timing log from another build.
+
+[[sstate-cache-benchmark]]
+====== Running the benchmark orchestrator
+
++support/scripts/sstate-bench.sh+ runs a controlled benchmark matrix on a
++dedicated work directory and produces JSON, TSV and Markdown reports.
++For example, to measure cache sharing between two similar configurations
++where +pro+ populates the cache and +base+ reuses it:
+
+----
+$ support/scripts/sstate-bench.sh \
+    --variant pro=configs/imx8mn_bsh_smm_s2_pro_defconfig \
+    --variant base=configs/imx8mn_bsh_smm_s2_defconfig \
+    --work-dir /path/on/disk/bench-imx8mn
+----
+
+Variants are processed in the order given. The default scenarios are
++no-sstate,cold,shared,warm+ and have the following meaning:
+
++no-sstate+:: Each variant is built in a fresh output directory with
+sstate-cache disabled. Its duration is the baseline for that variant.
++cold+:: The first variant is built in a fresh output directory with an
+empty sstate cache, populating the cache.
++shared+:: Each subsequent variant is built in a fresh output directory
+using the cache populated by earlier variants. Its hit rate shows how much
+of the variant could reuse shared state.
++warm+:: Every variant is built in a fresh output directory using the
+populated cache, measuring the fully warm build.
++warm-clean+:: After the warm build for a variant, +make clean+ is run in
+the same output directory and the rebuild is timed. Selecting
++warm-clean+ also runs +warm+.
+
+The orchestrator prepares each phase by running +make <defconfig>+ and
+merging a +BR2_SSTATE_CACHE+ configuration fragment outside the Buildroot
+tree. By default, it first runs an untimed +make source+ for each variant
+so that source downloads do not skew the measurements; pass
++--no-prefetch+ to skip this step. Each timed build runs with
++SSTATE_TIMING=1+ and a per-phase timing log and stats JSON file.
+
+Benchmarks refuse to use +/tmp+ or +/dev/shm+ as work, cache, results or
+download directories unless +--allow-tmp+ is given, because build outputs
+can exhaust tmpfs-based storage. Use +--work-dir+ on disk-backed storage.
+The work directory must be new or empty, and +TMPDIR+ is redirected to
++WORK_DIR/tmp+ for the duration of the benchmark. A free-space preflight
+requires 5 GiB by default; adjust it with +--min-free-gb+.
+
+Other useful options:
+
++--cache-dir DIR+:: Use an explicit cache directory. It must be empty when
++cold+ is selected. If +cold+ is not selected but a cache-consuming
+scenario is, the cache must already be populated.
++--results-dir DIR+:: Write reports, logs and per-phase data outside the
+work directory (default: +WORK_DIR/results+).
++--dl-dir DIR+:: Download directory, defaulting to +$BR2_DL_DIR+ or the
+Buildroot +dl/+ directory.
++--jobs N+:: Parallelism for timed builds (default: +nproc+).
++--make-arg ARG+:: Extra argument passed to every make invocation, such as
++BR2_EXTERNAL=/path/to/tree+. May be repeated.
++--repeat N+:: Repeat the full matrix N times. Each repetition uses its own
+cache (+CACHE_DIR-rN+ when N is greater than 1) and phase names are
+suffixed with +-rN+.
++--keep-outputs+:: Keep phase output directories after collecting
+statistics. By default they are removed to save disk space; logs, timing
+and results remain.
++--baseline results.json+:: Include a comparison against a previous
+benchmark result in the generated report.
++--dry-run+:: Validate arguments and print the planned phases without
+creating the work directory or running any build.
+
+The results directory contains +metadata.tsv+, +phases.tsv+, +logs/+,
+per-phase +<phase>.stats.json+, +<phase>.timing.tsv+ and
++<phase>.build-time.log+ files, plus three reports generated by
++support/scripts/sstate-bench-report.py+:
+
++results.json+:: Full machine-readable results using the +sstate-bench-v1+
+schema, including metadata, per-phase statistics and timing, baseline
+savings (+saved_sec+, +saved_pct+, +speedup+) and optional comparison
+data.
++results.tsv+:: One row per phase with durations, savings, hit/miss
+counts and timing aggregates.
++summary.md+:: Human-readable tables of phases, timing and baseline
+comparisons.
+
+The report script can also be run standalone on an existing results
+directory:
+
+----
+$ support/scripts/sstate-bench-report.py \
+    --results-dir results \
+    --phases-tsv results/phases.tsv \
+    --metadata-tsv results/metadata.tsv \
+    --compare previous-results/results.json
+----
+
+The summary report starts with the Buildroot git commit (and a dirty-tree
+flag), date, cache and work directories, scenario list and CPU count.
+Benchmark runs in CI should preserve the results directory as a build
+artifact; the sstate cache directory may be reused between jobs to
+measure cross-job sharing, or kept isolated for reproducible comparisons.
diff --git a/package/pkg-generic.mk b/package/pkg-generic.mk
index 09534f02c7..f075be2f2a 100644
--- a/package/pkg-generic.mk
+++ b/package/pkg-generic.mk
@@ -676,6 +676,12 @@ $(BUILD_DIR)/%/.stamp_downloaded:
 $(BUILD_DIR)/%/.stamp_sstate_checked:
 	$(sstate-ppd-prepare)
 	$(Q)if [ "$(BR2_SSTATE_CACHE)" = "y" ]; then \
+		if [ "$(SSTATE_TIMING)" = "1" ]; then \
+			mkdir -p "$$(dirname "$(SSTATE_TIMING_LOG)")"; \
+			SSTATE_T_START=$$(date +%s%N); \
+			SSTATE_T_HASH=0; SSTATE_T_LOCK=0; SSTATE_T_VERIFY=0; \
+			SSTATE_T_PREPARE=0; SSTATE_T_RESTORE=0; SSTATE_T_RELOCATE=0; \
+		fi; \
 		rm -f "$(@D)/.sstate-hit" "$(@D)/.sstate-excluded"; \
 		mkdir -p "$(SSTATE_STATE_DIR)" "$(SSTATE_DIR)"; \
 		$(call sstate-package-excluded); \
@@ -686,9 +692,21 @@ $(BUILD_DIR)/%/.stamp_sstate_checked:
 			echo "$($(PKG)_NAME)" > "$(@D)/.sstate-pkgname"; \
 			touch "$(@D)/.sstate-excluded"; \
 			$(call MESSAGE,"sstate cache bypassed - excluded from cache"); \
+			if [ "$(SSTATE_TIMING)" = "1" ]; then \
+				SSTATE_T_NOW=$$(date +%s%N); \
+				printf 'sstate-check\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\n' \
+					"$($(PKG)_NAME)" "" "excluded" 0 0 0 0 0 0 \
+					$$(( (SSTATE_T_NOW - SSTATE_T_START) / 1000000 )) \
+					>> "$(SSTATE_TIMING_LOG)" || true; \
+			fi; \
 		else \
 			rm -f "$(SSTATE_STATE_DIR)/$($(PKG)_NAME).excluded"; \
+			if [ "$(SSTATE_TIMING)" = "1" ]; then SSTATE_T_MARK=$$(date +%s%N); fi; \
 			$(call sstate-compute-hash) || exit 1; \
+			if [ "$(SSTATE_TIMING)" = "1" ]; then \
+				SSTATE_T_NOW=$$(date +%s%N); \
+				SSTATE_T_HASH=$$(( (SSTATE_T_NOW - SSTATE_T_MARK) / 1000000 )); \
+			fi; \
 			echo "$($(PKG)_NAME)" > "$(@D)/.sstate-pkgname"; \
 			SSTATE_HASH=$$(cat "$(@D)/.sstate-hash" | tr -d '\012'); \
 			SSTATE_FORCE_MISS="no"; \
@@ -698,19 +716,53 @@ $(BUILD_DIR)/%/.stamp_sstate_checked:
 			fi; \
 			if [ "$${SSTATE_FORCE_MISS}" = "yes" ]; then \
 				$(call MESSAGE,"sstate cache miss - forced rebuild (hash $${SSTATE_HASH}, log $(SSTATE_HASH_DIR)/$($(PKG)_NAME)-$${SSTATE_HASH}.log)"); \
+				if [ "$(SSTATE_TIMING)" = "1" ]; then \
+					SSTATE_T_NOW=$$(date +%s%N); \
+					printf 'sstate-check\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\n' \
+						"$($(PKG)_NAME)" "$${SSTATE_HASH}" "forced-miss" \
+						"$${SSTATE_T_HASH}" 0 0 0 0 0 \
+						$$(( (SSTATE_T_NOW - SSTATE_T_START) / 1000000 )) \
+						>> "$(SSTATE_TIMING_LOG)" || true; \
+				fi; \
 			else \
+				if [ "$(SSTATE_TIMING)" = "1" ]; then SSTATE_T_MARK=$$(date +%s%N); fi; \
 				exec 9>"$(SSTATE_DIR)/.lock-$($(PKG)_NAME)-$${SSTATE_HASH}"; \
 				flock -x 9; \
+				if [ "$(SSTATE_TIMING)" = "1" ]; then \
+					SSTATE_T_NOW=$$(date +%s%N); \
+					SSTATE_T_LOCK=$$(( (SSTATE_T_NOW - SSTATE_T_MARK) / 1000000 )); \
+					SSTATE_T_MARK=$$SSTATE_T_NOW; \
+				fi; \
 				$(call sstate-check-cache); \
+				if [ "$(SSTATE_TIMING)" = "1" ]; then \
+					SSTATE_T_NOW=$$(date +%s%N); \
+					SSTATE_T_VERIFY=$$(( (SSTATE_T_NOW - SSTATE_T_MARK) / 1000000 )); \
+					SSTATE_T_MARK=$$SSTATE_T_NOW; \
+				fi; \
 				if [ "$${SSTATE_CACHE_HIT}" = "yes" ]; then \
+					if [ "$(SSTATE_TIMING)" = "1" ]; then SSTATE_T_MARK=$$(date +%s%N); fi; \
+					if [ "$(SSTATE_TIMING)" = "1" ]; then \
+						SSTATE_T_NOW=$$(date +%s%N); \
+						SSTATE_T_PREPARE=$$(( (SSTATE_T_NOW - SSTATE_T_MARK) / 1000000 )); \
+						SSTATE_T_MARK=$$SSTATE_T_NOW; \
+					fi; \
 					$(call MESSAGE,"sstate cache hit - restoring artifacts"); \
 					$(call sstate-restore-all); \
+					if [ "$(SSTATE_TIMING)" = "1" ]; then \
+						SSTATE_T_NOW=$$(date +%s%N); \
+						SSTATE_T_RESTORE=$$(( (SSTATE_T_NOW - SSTATE_T_MARK) / 1000000 )); \
+						SSTATE_T_MARK=$$SSTATE_T_NOW; \
+					fi; \
 					if [ "$${SSTATE_CACHE_HIT}" = "yes" ]; then \
 						if ! $(call sstate-relocate); then \
 							echo "WARNING: sstate relocation failed for $($(PKG)_NAME) - rebuilding" >&2; \
 							SSTATE_CACHE_HIT="no"; \
 						fi; \
 					fi; \
+					if [ "$(SSTATE_TIMING)" = "1" ]; then \
+						SSTATE_T_NOW=$$(date +%s%N); \
+						SSTATE_T_RELOCATE=$$(( (SSTATE_T_NOW - SSTATE_T_MARK) / 1000000 )); \
+					fi; \
 					if [ "$${SSTATE_CACHE_HIT}" = "yes" ]; then \
 						touch "$(@D)/.sstate-hit"; \
 					elif [ "$(BR2_PER_PACKAGE_DIRECTORIES)" = "y" ]; then \
@@ -721,6 +773,20 @@ $(BUILD_DIR)/%/.stamp_sstate_checked:
 				if [ "$${SSTATE_CACHE_HIT}" != "yes" ]; then \
 					$(call MESSAGE,"sstate cache miss - rebuilding (hash $${SSTATE_HASH}, log $(SSTATE_HASH_DIR)/$($(PKG)_NAME)-$${SSTATE_HASH}.log)"); \
 				fi; \
+				if [ "$(SSTATE_TIMING)" = "1" ]; then \
+					SSTATE_T_NOW=$$(date +%s%N); \
+					if [ "$${SSTATE_CACHE_HIT}" = "yes" ]; then \
+						SSTATE_T_OUTCOME="hit"; \
+					else \
+						SSTATE_T_OUTCOME="miss"; \
+					fi; \
+					printf 'sstate-check\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\n' \
+						"$($(PKG)_NAME)" "$${SSTATE_HASH}" "$${SSTATE_T_OUTCOME}" \
+						"$${SSTATE_T_HASH}" "$${SSTATE_T_LOCK}" "$${SSTATE_T_VERIFY}" \
+						"$${SSTATE_T_PREPARE}" "$${SSTATE_T_RESTORE}" "$${SSTATE_T_RELOCATE}" \
+						$$(( (SSTATE_T_NOW - SSTATE_T_START) / 1000000 )) \
+						>> "$(SSTATE_TIMING_LOG)" || true; \
+				fi; \
 				flock -u 9 || true; \
 			fi; \
 		fi; \
@@ -806,7 +872,19 @@ $(BUILD_DIR)/%/.stamp_target_installed:
 	$(Q)touch $@
 $(BUILD_DIR)/%/.stamp_installed:
 	$(Q)if [ "$(BR2_SSTATE_CACHE)" = "y" ] && [ -f "$(@D)/.sstate-hit" ]; then \
+		if [ "$(SSTATE_TIMING)" = "1" ]; then \
+			mkdir -p "$$(dirname "$(SSTATE_TIMING_LOG)")"; \
+			SSTATE_T_MARK=$$(date +%s%N); \
+		fi; \
 		$(call sstate-restore-filelists); \
+		if [ "$(SSTATE_TIMING)" = "1" ]; then \
+			SSTATE_T_NOW=$$(date +%s%N); \
+			HASH=$$(cat "$(@D)/.sstate-hash" | tr -d '\012'); \
+			printf 'sstate-filelist\t%s\t%s\t%s\n' \
+				"$($(PKG)_NAME)" "$${HASH}" \
+				$$(( (SSTATE_T_NOW - SSTATE_T_MARK) / 1000000 )) \
+				>> "$(SSTATE_TIMING_LOG)" || true; \
+		fi; \
 		echo ">>> $($(PKG)_NAME)  Skipping install finalize (sstate cache hit)"; \
 	else \
 		$(call pkg_size_after,$(TARGET_DIR)) || exit 1; \
@@ -815,12 +893,36 @@ $(BUILD_DIR)/%/.stamp_installed:
 		$(call pkg_size_after,$(HOST_DIR),-host) || exit 1; \
 		$(call check_bin_arch) || exit 1; \
 		if [ "$(BR2_SSTATE_CACHE)" = "y" ] && [ ! -f "$(@D)/.sstate-excluded" ]; then \
+			if [ "$(SSTATE_TIMING)" = "1" ]; then \
+				mkdir -p "$$(dirname "$(SSTATE_TIMING_LOG)")"; \
+				SSTATE_T_START=$$(date +%s%N); \
+				SSTATE_T_MARK=$$SSTATE_T_START; \
+			fi; \
 			HASH=$$(cat "$(@D)/.sstate-hash" | tr -d '\012'); \
 			mkdir -p "$(SSTATE_DIR)"; \
 			exec 8>"$(SSTATE_DIR)/.lock-$($(PKG)_NAME)-$${HASH}"; \
 			flock -x 8; \
+			if [ "$(SSTATE_TIMING)" = "1" ]; then \
+				SSTATE_T_NOW=$$(date +%s%N); \
+				SSTATE_T_LOCK=$$(( (SSTATE_T_NOW - SSTATE_T_MARK) / 1000000 )); \
+				SSTATE_T_MARK=$$SSTATE_T_NOW; \
+			fi; \
 			( $(call sstate-create-artifacts) ) || { flock -u 8; exit 1; }; \
+			if [ "$(SSTATE_TIMING)" = "1" ]; then \
+				SSTATE_T_NOW=$$(date +%s%N); \
+				SSTATE_T_CAPTURE=$$(( (SSTATE_T_NOW - SSTATE_T_MARK) / 1000000 )); \
+				SSTATE_T_MARK=$$SSTATE_T_NOW; \
+			fi; \
 			$(call sstate-manifest-publish) || { flock -u 8; exit 1; }; \
+			if [ "$(SSTATE_TIMING)" = "1" ]; then \
+				SSTATE_T_NOW=$$(date +%s%N); \
+				SSTATE_T_PUBLISH=$$(( (SSTATE_T_NOW - SSTATE_T_MARK) / 1000000 )); \
+				printf 'sstate-capture\t%s\t%s\t%s\t%s\t%s\t%s\n' \
+					"$($(PKG)_NAME)" "$${HASH}" "$${SSTATE_T_LOCK}" \
+					"$${SSTATE_T_CAPTURE}" "$${SSTATE_T_PUBLISH}" \
+					$$(( (SSTATE_T_NOW - SSTATE_T_START) / 1000000 )) \
+					>> "$(SSTATE_TIMING_LOG)" || true; \
+			fi; \
 			flock -u 8; \
 		fi; \
 	fi
diff --git a/support/scripts/sstate-bench-report.py b/support/scripts/sstate-bench-report.py
new file mode 100755
index 0000000000..286ed8eeaf
--- /dev/null
+++ b/support/scripts/sstate-bench-report.py
@@ -0,0 +1,341 @@
+#!/usr/bin/env python3
+# Aggregate sstate-bench phase results into JSON, TSV and Markdown reports.
+# Uses only the Python standard library.
+
+import argparse
+import json
+import os
+import sys
+
+
+def read_tsv(path):
+    rows = []
+    if not os.path.isfile(path):
+        return rows
+    with open(path, "r") as handle:
+        header = None
+        for raw in handle:
+            line = raw.rstrip("\n")
+            if not line:
+                continue
+            fields = line.split("\t")
+            if header is None:
+                header = fields
+                continue
+            row = {}
+            for i, name in enumerate(header):
+                row[name] = fields[i] if i < len(fields) else ""
+            rows.append(row)
+    return rows
+
+
+def read_metadata(path):
+    meta = {}
+    if not os.path.isfile(path):
+        return meta
+    with open(path, "r") as handle:
+        for line in handle:
+            line = line.rstrip("\n")
+            if not line or "\t" not in line:
+                continue
+            key, value = line.split("\t", 1)
+            meta[key] = value
+    return meta
+
+
+def load_json(path):
+    if not path or not os.path.isfile(path):
+        return None
+    try:
+        with open(path, "r") as handle:
+            return json.load(handle)
+    except (OSError, ValueError):
+        return None
+
+
+def timing_from_stats(stats):
+    if not stats:
+        return {}
+    timing = stats.get("timing") or {}
+    check = timing.get("check") or {}
+    capture = timing.get("capture") or {}
+    filelist = timing.get("filelist") or {}
+    return {
+        "check_hash_ms": check.get("hash_ms", 0),
+        "check_lock_ms": check.get("lock_ms", 0),
+        "check_verify_ms": check.get("verify_ms", 0),
+        "check_prepare_ms": check.get("prepare_ms", 0),
+        "check_restore_ms": check.get("restore_ms", 0),
+        "check_relocate_ms": check.get("relocate_ms", 0),
+        "check_total_ms": check.get("total_ms", 0),
+        "capture_total_ms": capture.get("total_ms", 0),
+        "filelist_ms": filelist.get("ms", 0),
+    }
+
+
+def fmt_sec(value):
+    return "{:.3f}".format(value)
+
+
+def build_report(results_dir, metadata, phase_rows, baseline_path):
+    phases = []
+    for row in phase_rows:
+        stats = load_json(row.get("stats_json", ""))
+        duration = float(row.get("duration_sec", "0") or 0)
+        phase = {
+            "phase": row.get("phase", ""),
+            "variant": row.get("variant", ""),
+            "mode": row.get("mode", ""),
+            "repeat": row.get("repeat", ""),
+            "defconfig": row.get("defconfig", ""),
+            "output": row.get("output", ""),
+            "cache": row.get("cache", ""),
+            "start_epoch": float(row.get("start_epoch", "0") or 0),
+            "end_epoch": float(row.get("end_epoch", "0") or 0),
+            "duration_sec": duration,
+            "rc": int(row.get("rc", "1") or 1),
+            "logs": {
+                "build": row.get("log", ""),
+                "stats": row.get("stats_json", ""),
+                "timing": row.get("timing_tsv", ""),
+                "build_time": row.get("build_time_log", ""),
+            },
+            "stats": stats,
+            "timing": timing_from_stats(stats),
+        }
+        phases.append(phase)
+
+    baselines = {}
+    baselines_by_key = {}
+    baseline_lists = {}
+    for phase in phases:
+        if phase["mode"] == "no-sstate":
+            repeat = phase.get("repeat", "") or ""
+            baselines_by_key[(phase["variant"], repeat)] = phase["duration_sec"]
+            baseline_lists.setdefault(phase["variant"], []).append(
+                phase["duration_sec"])
+    for variant, values in baseline_lists.items():
+        baselines[variant] = sum(values) / len(values)
+
+    savings = []
+    for phase in phases:
+        repeat = phase.get("repeat", "") or ""
+        base = None
+        if phase["mode"] != "no-sstate":
+            base = baselines_by_key.get((phase["variant"], repeat))
+            if base is None:
+                base = baselines.get(phase["variant"])
+        entry = {
+            "phase": phase["phase"],
+            "variant": phase["variant"],
+            "mode": phase["mode"],
+            "baseline_sec": base,
+            "duration_sec": phase["duration_sec"],
+            "saved_sec": None,
+            "saved_pct": None,
+            "speedup": None,
+        }
+        if base is not None and phase["mode"] != "no-sstate":
+            saved = base - phase["duration_sec"]
+            entry["saved_sec"] = saved
+            if base > 0:
+                entry["saved_pct"] = (saved / base) * 100.0
+            if phase["duration_sec"] > 0:
+                entry["speedup"] = base / phase["duration_sec"]
+        savings.append(entry)
+        phase["savings"] = entry
+
+    comparison = []
+    if baseline_path:
+        previous = load_json(baseline_path)
+        if previous:
+            prev_map = {}
+            prev_map_no_repeat = {}
+            for item in previous.get("phases") or []:
+                repeat = str(item.get("repeat", "") or "")
+                key = (item.get("variant", ""), item.get("mode", ""), repeat)
+                prev_map[key] = item
+                prev_map_no_repeat[(item.get("variant", ""),
+                                    item.get("mode", ""))] = item
+            for phase in phases:
+                repeat = str(phase.get("repeat", "") or "")
+                key = (phase["variant"], phase["mode"], repeat)
+                old = prev_map.get(key)
+                if not old:
+                    old = prev_map_no_repeat.get((phase["variant"],
+                                                  phase["mode"]))
+                if not old:
+                    continue
+                old_dur = float(old.get("duration_sec", 0) or 0)
+                cur_dur = phase["duration_sec"]
+                old_stats = old.get("stats") or {}
+                cur_stats = phase.get("stats") or {}
+                old_build = old_stats.get("build") or {}
+                cur_build = cur_stats.get("build") or {}
+                old_timing = timing_from_stats(old_stats)
+                cur_timing = timing_from_stats(cur_stats)
+                entry = {
+                    "phase": phase["phase"],
+                    "variant": phase["variant"],
+                    "mode": phase["mode"],
+                    "previous_sec": old_dur,
+                    "current_sec": cur_dur,
+                    "delta_sec": cur_dur - old_dur,
+                    "delta_pct": ((cur_dur - old_dur) / old_dur * 100.0)
+                                 if old_dur > 0 else None,
+                    "hits_delta": (cur_build.get("hits", 0) or 0) -
+                                  (old_build.get("hits", 0) or 0),
+                    "misses_delta": (cur_build.get("misses", 0) or 0) -
+                                    (old_build.get("misses", 0) or 0),
+                    "timing_delta_ms": {
+                        k: (cur_timing.get(k, 0) or 0) -
+                           (old_timing.get(k, 0) or 0)
+                        for k in cur_timing
+                    },
+                }
+                comparison.append(entry)
+
+    report = {
+        "schema": "sstate-bench-v1",
+        "metadata": metadata,
+        "phases": phases,
+        "summary": {
+            "baselines": baselines,
+            "savings": savings,
+        },
+        "comparison": comparison,
+    }
+    return report
+
+
+def write_tsv(path, report):
+    columns = [
+        "phase", "variant", "mode", "duration_sec", "rc", "baseline_sec",
+        "saved_sec", "saved_pct", "speedup", "hits", "misses", "excluded",
+        "cache_manifests", "cache_size_kb", "check_total_ms",
+        "check_restore_ms", "check_relocate_ms", "capture_total_ms",
+        "filelist_ms",
+    ]
+    with open(path, "w") as handle:
+        handle.write("\t".join(columns) + "\n")
+        for phase in report["phases"]:
+            stats = phase.get("stats") or {}
+            build = stats.get("build") or {}
+            cache = stats.get("cache") or {}
+            timing = phase.get("timing") or {}
+            saving = phase.get("savings") or {}
+            values = [
+                phase["phase"],
+                phase["variant"],
+                phase["mode"],
+                fmt_sec(phase["duration_sec"]),
+                str(phase["rc"]),
+                "" if saving.get("baseline_sec") is None
+                   else fmt_sec(saving["baseline_sec"]),
+                "" if saving.get("saved_sec") is None
+                   else fmt_sec(saving["saved_sec"]),
+                "" if saving.get("saved_pct") is None
+                   else "{:.2f}".format(saving["saved_pct"]),
+                "" if saving.get("speedup") is None
+                   else "{:.2f}".format(saving["speedup"]),
+                str(build.get("hits", "")),
+                str(build.get("misses", "")),
+                str(build.get("excluded", "")),
+                str(cache.get("manifests", "")),
+                str(cache.get("size_kb", "")),
+                str(timing.get("check_total_ms", "")),
+                str(timing.get("check_restore_ms", "")),
+                str(timing.get("check_relocate_ms", "")),
+                str(timing.get("capture_total_ms", "")),
+                str(timing.get("filelist_ms", "")),
+            ]
+            handle.write("\t".join(values) + "\n")
+
+
+def write_markdown(path, report):
+    meta = report.get("metadata") or {}
+    lines = []
+    lines.append("# sstate-bench report")
+    lines.append("")
+    if meta:
+        lines.append("- Buildroot commit: `{}`".format(meta.get("git_commit", "unknown")))
+        lines.append("- Date: {}".format(meta.get("date", "unknown")))
+        lines.append("- Work dir: `{}`".format(meta.get("work_dir", "")))
+        lines.append("- Cache dir: `{}`".format(meta.get("cache_dir", "")))
+        lines.append("- CPUs: {}".format(meta.get("nproc", "unknown")))
+        lines.append("- Scenarios: {}".format(meta.get("scenarios", "")))
+        lines.append("")
+    lines.append("## Phases")
+    lines.append("")
+    lines.append("| Phase | Variant | Mode | Duration (s) | Saved vs baseline | Hits | Misses | Excluded | Cache manifests | rc |")
+    lines.append("|---|---|---|---:|---:|---:|---:|---:|---:|---:|")
+    for phase in report["phases"]:
+        stats = phase.get("stats") or {}
+        build = stats.get("build") or {}
+        cache = stats.get("cache") or {}
+        saving = phase.get("savings") or {}
+        saved = ""
+        if saving.get("saved_sec") is not None:
+            saved = "{}s ({:.1f}%, {:.2f}x)".format(
+                fmt_sec(saving["saved_sec"]), saving["saved_pct"],
+                saving["speedup"] if saving["speedup"] else 0)
+        lines.append("| {} | {} | {} | {} | {} | {} | {} | {} | {} | {} |".format(
+            phase["phase"], phase["variant"], phase["mode"],
+            fmt_sec(phase["duration_sec"]), saved,
+            build.get("hits", ""), build.get("misses", ""),
+            build.get("excluded", ""), cache.get("manifests", ""),
+            phase["rc"]))
+    lines.append("")
+    lines.append("## Sstate timing (ms)")
+    lines.append("")
+    lines.append("| Phase | check total | hash | lock | verify | prepare | restore | relocate | capture | filelist |")
+    lines.append("|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|")
+    for phase in report["phases"]:
+        t = phase.get("timing") or {}
+        lines.append("| {} | {} | {} | {} | {} | {} | {} | {} | {} | {} |".format(
+            phase["phase"], t.get("check_total_ms", ""),
+            t.get("check_hash_ms", ""), t.get("check_lock_ms", ""),
+            t.get("check_verify_ms", ""), t.get("check_prepare_ms", ""),
+            t.get("check_restore_ms", ""), t.get("check_relocate_ms", ""),
+            t.get("capture_total_ms", ""), t.get("filelist_ms", "")))
+    lines.append("")
+    if report.get("comparison"):
+        lines.append("## Comparison with baseline")
+        lines.append("")
+        lines.append("| Phase | Previous (s) | Current (s) | Delta (s) | Delta (%) | Hits delta | Misses delta |")
+        lines.append("|---|---:|---:|---:|---:|---:|---:|")
+        for item in report["comparison"]:
+            delta_pct = "" if item.get("delta_pct") is None \
+                else "{:.1f}".format(item["delta_pct"])
+            lines.append("| {} | {} | {} | {} | {} | {} | {} |".format(
+                item["phase"], fmt_sec(item["previous_sec"]),
+                fmt_sec(item["current_sec"]), fmt_sec(item["delta_sec"]),
+                delta_pct, item["hits_delta"], item["misses_delta"]))
+        lines.append("")
+    with open(path, "w") as handle:
+        handle.write("\n".join(lines) + "\n")
+
+
+def main(argv):
+    parser = argparse.ArgumentParser()
+    parser.add_argument("--results-dir", required=True)
+    parser.add_argument("--phases-tsv", required=True)
+    parser.add_argument("--metadata-tsv", required=True)
+    parser.add_argument("--compare", default="")
+    args = parser.parse_args(argv)
+
+    metadata = read_metadata(args.metadata_tsv)
+    phase_rows = read_tsv(args.phases_tsv)
+    report = build_report(args.results_dir, metadata, phase_rows, args.compare)
+
+    os.makedirs(args.results_dir, exist_ok=True)
+    with open(os.path.join(args.results_dir, "results.json"), "w") as handle:
+        json.dump(report, handle, indent=2, sort_keys=False)
+        handle.write("\n")
+    write_tsv(os.path.join(args.results_dir, "results.tsv"), report)
+    write_markdown(os.path.join(args.results_dir, "summary.md"), report)
+    return 0
+
+
+if __name__ == "__main__":
+    sys.exit(main(sys.argv[1:]))
diff --git a/support/scripts/sstate-bench.sh b/support/scripts/sstate-bench.sh
new file mode 100755
index 0000000000..4076fdb25b
--- /dev/null
+++ b/support/scripts/sstate-bench.sh
@@ -0,0 +1,633 @@
+#!/usr/bin/env bash
+# Orchestration for reproducible Buildroot sstate-cache benchmarks.
+#
+# Runs each selected variant through a scenario matrix (no-sstate baseline,
+# cold cache population, shared cache for subsequent variants, warm cache
+# restore and warm rebuild after make clean), collects sstate statistics and
+# timings, and invokes sstate-bench-report.py to produce results.
+
+set -euo pipefail
+
+TOPDIR=$(cd "$(dirname "$0")/../.." && pwd)
+STATS_SCRIPT="$TOPDIR/support/scripts/sstate-stats.sh"
+REPORT_SCRIPT="$TOPDIR/support/scripts/sstate-bench-report.py"
+MERGE_CONFIG="$TOPDIR/support/kconfig/merge_config.sh"
+
+usage() {
+    cat <<'HELP'
+Usage: sstate-bench.sh --variant NAME=DEFCONFIG [--variant ...] [options]
+
+Required:
+  --variant NAME=DEFCONFIG   Variant to benchmark. DEFCONFIG may be a path
+                             relative to the Buildroot tree (configs/... is
+                             also searched) or an absolute path. May be given
+                             multiple times; the first variant populates the
+                             cold cache and later variants use the shared
+                             cache.
+
+Options:
+  --work-dir DIR           Working directory (must be new or empty; default:
+                           ./sstate-bench-work). Never defaults to /tmp.
+  --cache-dir DIR          Sstate cache directory (default:
+                           WORK_DIR/sstate-cache). Must be empty for cold.
+  --results-dir DIR        Results directory (default: WORK_DIR/results).
+  --dl-dir DIR             Buildroot download directory (default:
+                           $BR2_DL_DIR or TOPDIR/dl).
+  --scenarios LIST         Comma-separated scenarios in canonical order:
+                           no-sstate,cold,shared,warm,warm-clean
+                           (default: no-sstate,cold,shared,warm).
+                           warm-clean also runs warm first, then make clean
+                           and a timed rebuild.
+  --jobs N                 Parallel make jobs (default: nproc).
+  --make-arg ARG           Extra argument passed to every make invocation.
+                           May be given multiple times (e.g. BR2_EXTERNAL=...).
+  --repeat N               Run the matrix N times with separate caches/outputs
+                           (default: 1).
+  --keep-outputs           Keep output directories after collecting stats.
+  --no-prefetch            Skip the untimed `make source` source prefetch.
+  --min-free-gb N          Minimum free space required in work-dir filesystem
+                           before starting (default: 5; 0 disables).
+  --allow-tmp              Allow work/cache/results/dl paths under /tmp or
+                           /dev/shm. Refused by default to avoid tmpfs use.
+  --baseline results.json  Compare against a previous results.json.
+  --dry-run                Validate inputs and print planned phases only.
+  -h, --help               Show this help.
+
+Environment:
+  TMPDIR is forced to WORK_DIR/tmp after work-dir validation so temporary
+  files created by the build stay on disk-backed storage.
+HELP
+}
+
+die() {
+    echo "ERROR: $*" >&2
+    exit 1
+}
+
+log() {
+    echo "==> $*"
+}
+
+abspath() {
+    local path="$1"
+    if command -v realpath >/dev/null 2>&1; then
+        realpath -m -- "$path"
+    elif command -v readlink >/dev/null 2>&1; then
+        readlink -m -- "$path"
+    else
+        case "$path" in
+            /*) printf '%s\n' "$path" ;;
+            *) printf '%s/%s\n' "$PWD" "$path" ;;
+        esac
+    fi
+}
+
+is_tmp_path() {
+    case "$1" in
+        /tmp|/tmp/*|/dev/shm|/dev/shm/*) return 0 ;;
+        *) return 1 ;;
+    esac
+}
+
+dir_has_entries() {
+    [ -d "$1" ] && [ -n "$(ls -A "$1" 2>/dev/null || true)" ]
+}
+
+WORK_DIR=""
+CACHE_DIR=""
+RESULTS_DIR=""
+DL_DIR="${BR2_DL_DIR:-$TOPDIR/dl}"
+SCENARIOS="no-sstate,cold,shared,warm"
+JOBS=$(nproc 2>/dev/null || echo 1)
+REPEAT=1
+KEEP_OUTPUTS=0
+NO_PREFETCH=0
+MIN_FREE_GB=5
+ALLOW_TMP=0
+BASELINE=""
+DRY_RUN=0
+declare -a VARIANT_SPECS=()
+declare -a MAKE_ARGS=()
+
+while [ $# -gt 0 ]; do
+    case "$1" in
+        --variant)
+            [ $# -ge 2 ] || die "--variant requires an argument"
+            VARIANT_SPECS+=("$2"); shift 2 ;;
+        --work-dir)
+            [ $# -ge 2 ] || die "--work-dir requires an argument"
+            WORK_DIR="$2"; shift 2 ;;
+        --cache-dir)
+            [ $# -ge 2 ] || die "--cache-dir requires an argument"
+            CACHE_DIR="$2"; shift 2 ;;
+        --results-dir)
+            [ $# -ge 2 ] || die "--results-dir requires an argument"
+            RESULTS_DIR="$2"; shift 2 ;;
+        --dl-dir)
+            [ $# -ge 2 ] || die "--dl-dir requires an argument"
+            DL_DIR="$2"; shift 2 ;;
+        --scenarios)
+            [ $# -ge 2 ] || die "--scenarios requires an argument"
+            SCENARIOS="$2"; shift 2 ;;
+        --jobs)
+            [ $# -ge 2 ] || die "--jobs requires an argument"
+            JOBS="$2"; shift 2 ;;
+        --make-arg)
+            [ $# -ge 2 ] || die "--make-arg requires an argument"
+            MAKE_ARGS+=("$2"); shift 2 ;;
+        --repeat)
+            [ $# -ge 2 ] || die "--repeat requires an argument"
+            REPEAT="$2"; shift 2 ;;
+        --keep-outputs)
+            KEEP_OUTPUTS=1; shift ;;
+        --no-prefetch)
+            NO_PREFETCH=1; shift ;;
+        --min-free-gb)
+            [ $# -ge 2 ] || die "--min-free-gb requires an argument"
+            MIN_FREE_GB="$2"; shift 2 ;;
+        --allow-tmp)
+            ALLOW_TMP=1; shift ;;
+        --baseline)
+            [ $# -ge 2 ] || die "--baseline requires an argument"
+            BASELINE="$2"; shift 2 ;;
+        --dry-run)
+            DRY_RUN=1; shift ;;
+        -h|--help)
+            usage; exit 0 ;;
+        *)
+            echo "ERROR: unknown argument: $1" >&2
+            usage >&2
+            exit 1 ;;
+    esac
+done
+
+[ "${#VARIANT_SPECS[@]}" -gt 0 ] || die "at least one --variant NAME=DEFCONFIG is required"
+[[ "$REPEAT" =~ ^[1-9][0-9]*$ ]] || die "--repeat must be a positive integer"
+[[ "$JOBS" =~ ^[1-9][0-9]*$ ]] || die "--jobs must be a positive integer"
+[[ "$MIN_FREE_GB" =~ ^[0-9]+$ ]] || die "--min-free-gb must be a non-negative integer"
+[ -z "$BASELINE" ] || [ -f "$BASELINE" ] || die "baseline file not found: $BASELINE"
+
+# Resolve and validate variants (order is significant: first variant is cold).
+declare -a VARIANT_NAMES=()
+declare -a VARIANT_DEFCONFIGS=()
+for spec in "${VARIANT_SPECS[@]}"; do
+    case "$spec" in
+        *=*) ;;
+        *) die "invalid --variant '$spec' (expected NAME=DEFCONFIG)" ;;
+    esac
+    name="${spec%%=*}"
+    defconfig="${spec#*=}"
+    [[ "$name" =~ ^[A-Za-z0-9_.-]+$ ]] || die "invalid variant name: $name"
+    [ -n "$defconfig" ] || die "empty defconfig for variant $name"
+    for existing in "${VARIANT_NAMES[@]}"; do
+        [ "$existing" = "$name" ] && die "duplicate variant name: $name"
+    done
+    if [[ "$defconfig" != /* ]]; then
+        if [ -f "$TOPDIR/$defconfig" ]; then
+            defconfig="$TOPDIR/$defconfig"
+        elif [ -f "$TOPDIR/configs/$defconfig" ]; then
+            defconfig="$TOPDIR/configs/$defconfig"
+        else
+            die "defconfig not found for variant $name: $defconfig"
+        fi
+    fi
+    [ -f "$defconfig" ] || die "defconfig not found for variant $name: $defconfig"
+    defconfig=$(abspath "$defconfig")
+    VARIANT_NAMES+=("$name")
+    VARIANT_DEFCONFIGS+=("$defconfig")
+done
+
+# Parse scenarios into canonical booleans.
+SEL_NO_SSTATE=0
+SEL_COLD=0
+SEL_SHARED=0
+SEL_WARM=0
+SEL_WARM_CLEAN=0
+IFS=',' read -r -a SCENARIO_TOKENS <<< "$SCENARIOS"
+for token in "${SCENARIO_TOKENS[@]}"; do
+    token="${token//[[:space:]]/}"
+    [ -n "$token" ] || continue
+    case "$token" in
+        no-sstate)   SEL_NO_SSTATE=1 ;;
+        cold)        SEL_COLD=1 ;;
+        shared)      SEL_SHARED=1 ;;
+        warm)        SEL_WARM=1 ;;
+        warm-clean)  SEL_WARM_CLEAN=1; SEL_WARM=1 ;;
+        *) die "unknown scenario: $token" ;;
+    esac
+done
+[ $((SEL_NO_SSTATE + SEL_COLD + SEL_SHARED + SEL_WARM + SEL_WARM_CLEAN)) -gt 0 ] \
+    || die "no scenarios selected"
+
+SCENARIO_LIST=""
+add_scenario_name() {
+    if [ -n "$SCENARIO_LIST" ]; then
+        SCENARIO_LIST="$SCENARIO_LIST,$1"
+    else
+        SCENARIO_LIST="$1"
+    fi
+}
+[ "$SEL_NO_SSTATE" -eq 1 ] && add_scenario_name "no-sstate"
+[ "$SEL_COLD" -eq 1 ] && add_scenario_name "cold"
+[ "$SEL_SHARED" -eq 1 ] && add_scenario_name "shared"
+[ "$SEL_WARM" -eq 1 ] && add_scenario_name "warm"
+[ "$SEL_WARM_CLEAN" -eq 1 ] && add_scenario_name "warm-clean"
+
+# Defaults and normalization.
+[ -n "$WORK_DIR" ] || WORK_DIR="$PWD/sstate-bench-work"
+WORK_DIR=$(abspath "$WORK_DIR")
+[ -n "$CACHE_DIR" ] || CACHE_DIR="$WORK_DIR/sstate-cache"
+CACHE_DIR=$(abspath "$CACHE_DIR")
+[ -n "$RESULTS_DIR" ] || RESULTS_DIR="$WORK_DIR/results"
+RESULTS_DIR=$(abspath "$RESULTS_DIR")
+DL_DIR=$(abspath "$DL_DIR")
+
+if [ "$ALLOW_TMP" -ne 1 ]; then
+    for path in "$WORK_DIR" "$CACHE_DIR" "$RESULTS_DIR" "$DL_DIR"; do
+        if is_tmp_path "$path"; then
+            die "refusing tmpfs path '$path'; choose disk-backed storage or pass --allow-tmp"
+        fi
+    done
+fi
+
+if [ -e "$WORK_DIR" ]; then
+    [ -d "$WORK_DIR" ] || die "work-dir exists and is not a directory: $WORK_DIR"
+    if dir_has_entries "$WORK_DIR"; then
+        die "work-dir must be new or empty: $WORK_DIR"
+    fi
+fi
+
+# Validate cache lifecycle before doing any work.
+cache_for_repeat() {
+    local r="$1"
+    if [ "$REPEAT" -eq 1 ]; then
+        printf '%s' "$CACHE_DIR"
+    else
+        printf '%s-r%s' "$CACHE_DIR" "$r"
+    fi
+}
+
+NEED_CACHE=0
+if [ "$SEL_COLD" -eq 1 ] || [ "$SEL_SHARED" -eq 1 ] || \
+   [ "$SEL_WARM" -eq 1 ] || [ "$SEL_WARM_CLEAN" -eq 1 ]; then
+    NEED_CACHE=1
+fi
+for ((r = 1; r <= REPEAT; r++)); do
+    cache_r=$(cache_for_repeat "$r")
+    if [ "$SEL_COLD" -eq 1 ]; then
+        if dir_has_entries "$cache_r"; then
+            die "cache directory must be empty for cold scenario: $cache_r"
+        fi
+    elif [ "$NEED_CACHE" -eq 1 ]; then
+        if ! dir_has_entries "$cache_r"; then
+            die "cache directory is empty and cold scenario is not selected: $cache_r"
+        fi
+    fi
+done
+
+phase_name() {
+    local mode="$1" variant="$2" repeat="$3"
+    if [ "$REPEAT" -gt 1 ]; then
+        printf '%s-%s-r%s' "$mode" "$variant" "$repeat"
+    else
+        printf '%s-%s' "$mode" "$variant"
+    fi
+}
+
+print_dry_run_plan() {
+    echo "[dry-run] work-dir: $WORK_DIR"
+    echo "[dry-run] results-dir: $RESULTS_DIR"
+    echo "[dry-run] dl-dir: $DL_DIR"
+    echo "[dry-run] scenarios: $SCENARIO_LIST"
+    echo "[dry-run] variants: ${VARIANT_SPECS[*]}"
+    echo "[dry-run] repeat: $REPEAT jobs: $JOBS"
+    local r cache_r variant mode phase out
+    for ((r = 1; r <= REPEAT; r++)); do
+        cache_r=$(cache_for_repeat "$r")
+        if [ "$SEL_NO_SSTATE" -eq 1 ]; then
+            for variant in "${VARIANT_NAMES[@]}"; do
+                phase=$(phase_name "no-sstate" "$variant" "$r")
+                out="$WORK_DIR/outputs/$phase"
+                echo "[dry-run] phase $phase: variant=$variant mode=no-sstate output=$out cache=disabled"
+            done
+        fi
+        if [ "$SEL_COLD" -eq 1 ]; then
+            variant="${VARIANT_NAMES[0]}"
+            phase=$(phase_name "cold" "$variant" "$r")
+            out="$WORK_DIR/outputs/$phase"
+            echo "[dry-run] phase $phase: variant=$variant mode=cold output=$out cache=$cache_r"
+        fi
+        if [ "$SEL_SHARED" -eq 1 ]; then
+            for ((i = 1; i < ${#VARIANT_NAMES[@]}; i++)); do
+                variant="${VARIANT_NAMES[$i]}"
+                phase=$(phase_name "shared" "$variant" "$r")
+                out="$WORK_DIR/outputs/$phase"
+                echo "[dry-run] phase $phase: variant=$variant mode=shared output=$out cache=$cache_r"
+            done
+        fi
+        if [ "$SEL_WARM" -eq 1 ]; then
+            for variant in "${VARIANT_NAMES[@]}"; do
+                phase=$(phase_name "warm" "$variant" "$r")
+                out="$WORK_DIR/outputs/$phase"
+                echo "[dry-run] phase $phase: variant=$variant mode=warm output=$out cache=$cache_r"
+                if [ "$SEL_WARM_CLEAN" -eq 1 ]; then
+                    local clean_phase
+                    clean_phase=$(phase_name "warm-clean" "$variant" "$r")
+                    echo "[dry-run] phase $clean_phase: variant=$variant mode=warm-clean output=$out cache=$cache_r (after make clean)"
+                fi
+            done
+        fi
+    done
+    echo "[dry-run] planned commands: make defconfig + merge BR2_SSTATE_CACHE fragment + olddefconfig; make -j$JOBS; sstate-stats --format json; sstate-bench-report.py"
+    if [ "$NO_PREFETCH" -eq 0 ]; then
+        echo "[dry-run] prefetch: make source for each variant into $DL_DIR (untimed)"
+    fi
+    echo "[dry-run] report: $RESULTS_DIR/results.json $RESULTS_DIR/results.tsv $RESULTS_DIR/summary.md"
+}
+
+if [ "$DRY_RUN" -eq 1 ]; then
+    print_dry_run_plan
+    exit 0
+fi
+
+command -v python3 >/dev/null 2>&1 || die "python3 is required for sstate-bench-report.py"
+
+# Preflight free disk space on the filesystem that will hold work-dir.
+if [ "$MIN_FREE_GB" -gt 0 ]; then
+    probe="$WORK_DIR"
+    while [ ! -d "$probe" ]; do
+        parent=$(dirname "$probe")
+        [ "$parent" != "$probe" ] || break
+        probe="$parent"
+    done
+    avail_kb=$(df -Pk "$probe" | awk 'NR == 2 { print $4 }')
+    [ -n "$avail_kb" ] || die "could not determine free space for $WORK_DIR"
+    need_kb=$((MIN_FREE_GB * 1024 * 1024))
+    if [ "$avail_kb" -lt "$need_kb" ]; then
+        die "insufficient free space in $probe: need ${MIN_FREE_GB} GiB, available $((avail_kb / 1024 / 1024)) GiB"
+    fi
+fi
+
+mkdir -p "$WORK_DIR" "$RESULTS_DIR" "$RESULTS_DIR/logs" \
+    "$WORK_DIR/configs" "$WORK_DIR/outputs" "$WORK_DIR/tmp"
+export TMPDIR="$WORK_DIR/tmp"
+export TMP="$TMPDIR"
+export TEMP="$TMPDIR"
+
+PHASES_TSV="$RESULTS_DIR/phases.tsv"
+METADATA_TSV="$RESULTS_DIR/metadata.tsv"
+printf 'phase\tvariant\tmode\trepeat\tdefconfig\toutput\tcache\tstart_epoch\tend_epoch\tduration_sec\trc\tstats_json\ttiming_tsv\tbuild_time_log\tlog\n' > "$PHASES_TSV"
+
+meta_line() {
+    printf '%s\t%s\n' "$1" "$2" >> "$METADATA_TSV"
+}
+: > "$METADATA_TSV"
+git_commit=$(git -C "$TOPDIR" rev-parse HEAD 2>/dev/null || echo unknown)
+git_branch=$(git -C "$TOPDIR" rev-parse --abbrev-ref HEAD 2>/dev/null || echo unknown)
+if [ -n "$(git -C "$TOPDIR" status --porcelain --untracked-files=no 2>/dev/null || true)" ]; then
+    git_dirty="yes"
+else
+    git_dirty="no"
+fi
+variant_meta=""
+for ((i = 0; i < ${#VARIANT_NAMES[@]}; i++)); do
+    [ -z "$variant_meta" ] || variant_meta="$variant_meta,"
+    variant_meta="${variant_meta}${VARIANT_NAMES[$i]}=${VARIANT_DEFCONFIGS[$i]}"
+done
+meta_line "date" "$(date -Is)"
+meta_line "git_commit" "$git_commit"
+meta_line "git_branch" "$git_branch"
+meta_line "git_dirty" "$git_dirty"
+meta_line "work_dir" "$WORK_DIR"
+meta_line "cache_dir" "$CACHE_DIR"
+meta_line "results_dir" "$RESULTS_DIR"
+meta_line "dl_dir" "$DL_DIR"
+meta_line "nproc" "$(nproc 2>/dev/null || echo 1)"
+meta_line "jobs" "$JOBS"
+meta_line "scenarios" "$SCENARIO_LIST"
+meta_line "variants" "$variant_meta"
+meta_line "repeat" "$REPEAT"
+
+make_defconfig() {
+    local out="$1" defconfig="$2" logfile="$3"
+    mkdir -p "$out"
+    local -a cmd=(make -s -C "$TOPDIR" O="$out" BR2_DL_DIR="$DL_DIR")
+    if [ "${#MAKE_ARGS[@]}" -gt 0 ]; then
+        cmd+=("${MAKE_ARGS[@]}")
+    fi
+    cmd+=(BR2_DEFCONFIG="$defconfig" defconfig)
+    if ! "${cmd[@]}" > "$logfile" 2>&1; then
+        tail -n 60 "$logfile" >&2 || true
+        die "defconfig failed for $defconfig (see $logfile)"
+    fi
+}
+
+prepare_phase_output() {
+    local variant="$1" defconfig="$2" mode="$3" out="$4" logfile="$5"
+    make_defconfig "$out" "$defconfig" "$logfile"
+    local frag="$WORK_DIR/configs/${variant}.${mode}.config"
+    if [ "$mode" = "no-sstate" ]; then
+        printf '# BR2_SSTATE_CACHE is not set\n' > "$frag"
+    else
+        printf 'BR2_SSTATE_CACHE=y\n' > "$frag"
+    fi
+    if ! CONFIG_="" "$MERGE_CONFIG" -m -O "$out" "$out/.config" "$frag" >> "$logfile" 2>&1; then
+        tail -n 60 "$logfile" >&2 || true
+        die "failed to merge sstate configuration for $variant/$mode"
+    fi
+    local -a cmd=(make -s -C "$TOPDIR" O="$out" BR2_DL_DIR="$DL_DIR")
+    if [ "${#MAKE_ARGS[@]}" -gt 0 ]; then
+        cmd+=("${MAKE_ARGS[@]}")
+    fi
+    cmd+=(olddefconfig)
+    if ! "${cmd[@]}" >> "$logfile" 2>&1; then
+        tail -n 60 "$logfile" >&2 || true
+        die "olddefconfig failed for $variant/$mode"
+    fi
+    if [ "$mode" = "no-sstate" ]; then
+        grep -qx '# BR2_SSTATE_CACHE is not set' "$out/.config" || \
+            die "failed to disable BR2_SSTATE_CACHE for $variant/$mode"
+    else
+        grep -qx 'BR2_SSTATE_CACHE=y' "$out/.config" || \
+            die "failed to enable BR2_SSTATE_CACHE for $variant/$mode"
+    fi
+}
+
+run_timed_phase() {
+    local variant="$1" mode="$2" repeat="$3" defconfig="$4" out="$5" \
+        cache="$6" use_sstate="$7" phase="$8"
+    local logfile="$RESULTS_DIR/logs/$phase.log"
+    local timing_tsv="$RESULTS_DIR/$phase.timing.tsv"
+    local stats_json="$RESULTS_DIR/$phase.stats.json"
+    local build_time_copy="$RESULTS_DIR/$phase.build-time.log"
+    rm -f "$timing_tsv" "$stats_json" "$build_time_copy"
+
+    local -a env_prefix=(env -u BR2_SSTATE_CACHE_DIR)
+    if [ "$use_sstate" = "yes" ]; then
+        env_prefix+=(BR2_SSTATE_CACHE_DIR="$cache")
+    fi
+    local -a cmd=(make -s -C "$TOPDIR" O="$out" BR2_DL_DIR="$DL_DIR")
+    if [ "${#MAKE_ARGS[@]}" -gt 0 ]; then
+        cmd+=("${MAKE_ARGS[@]}")
+    fi
+    cmd+=(-j"$JOBS" SSTATE_TIMING=1 SSTATE_TIMING_LOG="$timing_tsv")
+
+    log "phase $phase ($mode/$variant) start"
+    local start end duration rc
+    start=$(date +%s.%N)
+    set +e
+    "${env_prefix[@]}" "${cmd[@]}" > "$logfile" 2>&1
+    rc=$?
+    set -e
+    end=$(date +%s.%N)
+    duration=$(awk -v a="$start" -v b="$end" 'BEGIN { printf "%.3f", b - a }')
+    printf '%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\n' \
+        "$phase" "$variant" "$mode" "$repeat" "$defconfig" "$out" "$cache" \
+        "$start" "$end" "$duration" "$rc" "$stats_json" "$timing_tsv" \
+        "$build_time_copy" "$logfile" >> "$PHASES_TSV"
+
+    if ! "$STATS_SCRIPT" \
+        --build-dir "$out/build" \
+        --cache-dir "$cache" \
+        --hash-dir "$cache/hashes" \
+        --timing-log "$timing_tsv" \
+        --format json > "$stats_json" 2> "$RESULTS_DIR/logs/$phase.stats.err"; then
+        rm -f "$stats_json" || true
+    fi
+    if [ -f "$out/build/build-time.log" ]; then
+        cp "$out/build/build-time.log" "$build_time_copy"
+    fi
+    log "phase $phase done rc=$rc duration=${duration}s"
+    if [ "$rc" -ne 0 ]; then
+        echo "ERROR: build failed for phase $phase; see $logfile" >&2
+        tail -n 60 "$logfile" >&2 || true
+        return 1
+    fi
+}
+
+cleanup_output() {
+    local out="$1"
+    if [ "$KEEP_OUTPUTS" -eq 1 ]; then
+        log "keeping output directory $out"
+    else
+        rm -rf "$out"
+    fi
+}
+
+if [ "$NO_PREFETCH" -eq 0 ]; then
+    log "prefetching sources for ${#VARIANT_NAMES[@]} variant(s)"
+    for ((i = 0; i < ${#VARIANT_NAMES[@]}; i++)); do
+        variant="${VARIANT_NAMES[$i]}"
+        defconfig="${VARIANT_DEFCONFIGS[$i]}"
+        out="$WORK_DIR/prefetch/$variant"
+        logfile="$RESULTS_DIR/logs/prefetch-$variant.log"
+        make_defconfig "$out" "$defconfig" "$logfile"
+        log "prefetch variant $variant (make source)"
+        local_cmd=(make -s -C "$TOPDIR" O="$out" BR2_DL_DIR="$DL_DIR")
+        if [ "${#MAKE_ARGS[@]}" -gt 0 ]; then
+            local_cmd+=("${MAKE_ARGS[@]}")
+        fi
+        local_cmd+=(source)
+        set +e
+        env -u BR2_SSTATE_CACHE_DIR "${local_cmd[@]}" >> "$logfile" 2>&1
+        rc=$?
+        set -e
+        if [ "$rc" -ne 0 ]; then
+            tail -n 60 "$logfile" >&2 || true
+            die "source prefetch failed for variant $variant (see $logfile)"
+        fi
+        rm -rf "$out"
+    done
+    rm -rf "$WORK_DIR/prefetch"
+fi
+
+for ((r = 1; r <= REPEAT; r++)); do
+    cache_r=$(cache_for_repeat "$r")
+    log "repeat $r/$REPEAT using cache $cache_r"
+
+    if [ "$SEL_NO_SSTATE" -eq 1 ]; then
+        for ((i = 0; i < ${#VARIANT_NAMES[@]}; i++)); do
+            variant="${VARIANT_NAMES[$i]}"
+            defconfig="${VARIANT_DEFCONFIGS[$i]}"
+            phase=$(phase_name "no-sstate" "$variant" "$r")
+            out="$WORK_DIR/outputs/$phase"
+            prepare_phase_output "$variant" "$defconfig" "no-sstate" "$out" \
+                "$RESULTS_DIR/logs/$phase.config.log"
+            run_timed_phase "$variant" "no-sstate" "$r" "$defconfig" \
+                "$out" "$cache_r" "no" "$phase"
+            cleanup_output "$out"
+        done
+    fi
+
+    if [ "$SEL_COLD" -eq 1 ]; then
+        variant="${VARIANT_NAMES[0]}"
+        defconfig="${VARIANT_DEFCONFIGS[0]}"
+        phase=$(phase_name "cold" "$variant" "$r")
+        out="$WORK_DIR/outputs/$phase"
+        prepare_phase_output "$variant" "$defconfig" "sstate" "$out" \
+            "$RESULTS_DIR/logs/$phase.config.log"
+        run_timed_phase "$variant" "cold" "$r" "$defconfig" \
+            "$out" "$cache_r" "yes" "$phase"
+        cleanup_output "$out"
+    fi
+
+    if [ "$SEL_SHARED" -eq 1 ]; then
+        for ((i = 1; i < ${#VARIANT_NAMES[@]}; i++)); do
+            variant="${VARIANT_NAMES[$i]}"
+            defconfig="${VARIANT_DEFCONFIGS[$i]}"
+            phase=$(phase_name "shared" "$variant" "$r")
+            out="$WORK_DIR/outputs/$phase"
+            prepare_phase_output "$variant" "$defconfig" "sstate" "$out" \
+                "$RESULTS_DIR/logs/$phase.config.log"
+            run_timed_phase "$variant" "shared" "$r" "$defconfig" \
+                "$out" "$cache_r" "yes" "$phase"
+            cleanup_output "$out"
+        done
+    fi
+
+    if [ "$SEL_WARM" -eq 1 ]; then
+        for ((i = 0; i < ${#VARIANT_NAMES[@]}; i++)); do
+            variant="${VARIANT_NAMES[$i]}"
+            defconfig="${VARIANT_DEFCONFIGS[$i]}"
+            phase=$(phase_name "warm" "$variant" "$r")
+            out="$WORK_DIR/outputs/$phase"
+            prepare_phase_output "$variant" "$defconfig" "sstate" "$out" \
+                "$RESULTS_DIR/logs/$phase.config.log"
+            run_timed_phase "$variant" "warm" "$r" "$defconfig" \
+                "$out" "$cache_r" "yes" "$phase"
+
+            if [ "$SEL_WARM_CLEAN" -eq 1 ]; then
+                clean_phase=$(phase_name "warm-clean" "$variant" "$r")
+                log "cleaning output for phase $clean_phase"
+                clean_cmd=(make -s -C "$TOPDIR" O="$out" BR2_DL_DIR="$DL_DIR")
+                if [ "${#MAKE_ARGS[@]}" -gt 0 ]; then
+                    clean_cmd+=("${MAKE_ARGS[@]}")
+                fi
+                clean_cmd+=(clean)
+                if ! "${clean_cmd[@]}" > "$RESULTS_DIR/logs/$clean_phase.clean.log" 2>&1; then
+                    tail -n 60 "$RESULTS_DIR/logs/$clean_phase.clean.log" >&2 || true
+                    die "make clean failed for $clean_phase"
+                fi
+                run_timed_phase "$variant" "warm-clean" "$r" "$defconfig" \
+                    "$out" "$cache_r" "yes" "$clean_phase"
+            fi
+            cleanup_output "$out"
+        done
+    fi
+done
+
+log "generating benchmark report"
+report_args=(
+    --results-dir "$RESULTS_DIR"
+    --phases-tsv "$PHASES_TSV"
+    --metadata-tsv "$METADATA_TSV"
+)
+if [ -n "$BASELINE" ]; then
+    report_args+=(--compare "$BASELINE")
+fi
+python3 "$REPORT_SCRIPT" "${report_args[@]}"
+
+log "results written to:"
+log "  $RESULTS_DIR/results.json"
+log "  $RESULTS_DIR/results.tsv"
+log "  $RESULTS_DIR/summary.md"
diff --git a/support/scripts/sstate-cache-test.sh b/support/scripts/sstate-cache-test.sh
index b477ddd617..cd34335927 100755
--- a/support/scripts/sstate-cache-test.sh
+++ b/support/scripts/sstate-cache-test.sh
@@ -24,6 +24,8 @@ HASH_SCRIPT="$TOPDIR/support/scripts/compute-hash.sh"
 CAPTURE_SCRIPT="$TOPDIR/support/scripts/sstate-artifacts.sh"
 RELOCATE_SCRIPT="$TOPDIR/support/scripts/sstate-relocate.sh"
 STATS_SCRIPT="$TOPDIR/support/scripts/sstate-stats.sh"
+BENCH_SCRIPT="$TOPDIR/support/scripts/sstate-bench.sh"
+BENCH_REPORT_SCRIPT="$TOPDIR/support/scripts/sstate-bench-report.py"
 DEFCONFIG="$TOPDIR/configs/sstate-cache-test_defconfig"
 JOBS="${JOBS:-8}"
 
@@ -559,7 +561,221 @@ test_sstate_stats() {
     if printf '%s\n' "$summary" | grep -q '^restored-packages:'; then
         fail "sstate-stats --summary unexpectedly printed package lists"
     fi
-    pass "sstate-stats reports build and cache statistics"
+
+    # Timing aggregates and machine-readable output formats.
+    cat > "$tmp/timing.tsv" <<'EOF'
+sstate-check	hitpkg	h1	hit	10	2	3	4	5	6	30
+sstate-check	misspkg	h2	miss	11	0	0	0	0	0	12
+sstate-check	exclpkg		excluded	0	0	0	0	0	0	1
+sstate-check	forcepkg	h3	forced-miss	9	0	0	0	0	0	10
+sstate-capture	misspkg	h2	1	20	2	25
+sstate-filelist	hitpkg	h1	7
+EOF
+    out=$("$STATS_SCRIPT" --build-dir "$tmp/build" --cache-dir "$tmp/cache" \
+        --timing-log "$tmp/timing.tsv")
+    assert_eq "$(printf '%s\n' "$out" | sed -n 's/^timing-check-count: //p')" "4" \
+        "sstate-stats did not report timing check count"
+    assert_eq "$(printf '%s\n' "$out" | sed -n 's/^timing-check-total-ms: //p')" "53" \
+        "sstate-stats did not aggregate check total time"
+    assert_eq "$(printf '%s\n' "$out" | sed -n 's/^timing-check-hash-ms: //p')" "30" \
+        "sstate-stats did not aggregate check hash time"
+    assert_eq "$(printf '%s\n' "$out" | sed -n 's/^timing-capture-total-ms: //p')" "25" \
+        "sstate-stats did not aggregate capture time"
+    assert_eq "$(printf '%s\n' "$out" | sed -n 's/^timing-filelist-ms: //p')" "7" \
+        "sstate-stats did not aggregate file-list time"
+
+    local json tsv
+    json=$("$STATS_SCRIPT" --build-dir "$tmp/build" --cache-dir "$tmp/cache" \
+        --timing-log "$tmp/timing.tsv" --format json)
+    if command -v python3 >/dev/null 2>&1; then
+        python3 - "$json" <<'PY'
+import json
+import sys
+d = json.loads(sys.argv[1])
+assert d["schema"] == "sstate-stats-v1"
+assert d["cache"]["manifests"] == 1
+assert d["cache"]["artifacts"] == 1
+assert d["cache"]["hash_files"] == 1
+assert d["build"]["packages"] == 3
+assert d["build"]["hits"] == 1
+assert d["build"]["misses"] == 1
+assert d["build"]["excluded"] == 1
+assert d["build"]["restored_packages"] == [{"name": "hitpkg", "hash": "h1"}]
+assert d["build"]["missed_packages"] == [{"name": "misspkg", "hash": "h2"}]
+assert d["build"]["excluded_packages"] == [{"name": "exclpkg", "hash": ""}]
+t = d["timing"]
+assert t["present"] is True
+assert t["check"]["count"] == 4
+assert t["check"]["hash_ms"] == 30
+assert t["check"]["total_ms"] == 53
+assert t["check"]["hits"] == 1
+assert t["check"]["misses"] == 1
+assert t["check"]["forced_misses"] == 1
+assert t["check"]["excluded"] == 1
+assert t["capture"]["count"] == 1
+assert t["capture"]["total_ms"] == 25
+assert t["filelist"]["count"] == 1
+assert t["filelist"]["ms"] == 7
+PY
+    else
+        printf '%s\n' "$json" | grep -q '"schema": "sstate-stats-v1"' \
+            || fail "sstate-stats JSON output is missing schema"
+    fi
+
+    tsv=$("$STATS_SCRIPT" --build-dir "$tmp/build" --cache-dir "$tmp/cache" \
+        --timing-log "$tmp/timing.tsv" --format tsv)
+    assert_eq "$(printf '%s\n' "$tsv" | awk -F'\t' '$1 == "hits" { print $2 }')" "1" \
+        "sstate-stats TSV did not report hit count"
+    assert_eq "$(printf '%s\n' "$tsv" | awk -F'\t' '$1 == "timing-check-total-ms" { print $2 }')" "53" \
+        "sstate-stats TSV did not report timing total"
+    printf '%s\n' "$tsv" | grep -qx $'restored-package\thitpkg\th1' \
+        || fail "sstate-stats TSV did not list restored package"
+    summary=$("$STATS_SCRIPT" --build-dir "$tmp/build" --cache-dir "$tmp/cache" \
+        --format tsv --summary)
+    if printf '%s\n' "$summary" | grep -q '^restored-package'; then
+        fail "sstate-stats TSV --summary unexpectedly printed package rows"
+    fi
+    pass "sstate-stats reports text/JSON/TSV statistics and timing aggregates"
+}
+
+test_sstate_bench() {
+    echo "== sstate-bench dry-run and report tests"
+    local tmp="$WORK/sstate-bench"
+    mkdir -p "$tmp"
+    local work="$tmp/work"
+
+    local dry
+    dry=$("$BENCH_SCRIPT" \
+        --variant base=sstate-cache-test_defconfig \
+        --variant pro=sstate-cache-test_defconfig \
+        --work-dir "$work" \
+        --scenarios no-sstate,cold,shared,warm,warm-clean \
+        --allow-tmp --dry-run)
+    if [ -e "$work" ]; then
+        fail "sstate-bench --dry-run created the work directory"
+    fi
+    printf '%s\n' "$dry" | grep -q 'phase no-sstate-base:' \
+        || fail "sstate-bench dry-run did not plan no-sstate baseline"
+    printf '%s\n' "$dry" | grep -q 'phase cold-base:' \
+        || fail "sstate-bench dry-run did not plan cold phase for first variant"
+    printf '%s\n' "$dry" | grep -q 'phase shared-pro:' \
+        || fail "sstate-bench dry-run did not plan shared phase for second variant"
+    printf '%s\n' "$dry" | grep -q 'phase warm-base:' \
+        || fail "sstate-bench dry-run did not plan warm phase"
+    printf '%s\n' "$dry" | grep -q 'phase warm-clean-base:' \
+        || fail "sstate-bench dry-run did not plan warm-clean phase"
+    pass "sstate-bench dry-run prints the complete scenario plan without touching disk"
+
+    if "$BENCH_SCRIPT" --variant base=sstate-cache-test_defconfig \
+        --work-dir /tmp/sstate-bench-test --dry-run >/dev/null 2>&1; then
+        fail "sstate-bench accepted a work directory under /tmp"
+    fi
+    if "$BENCH_SCRIPT" --variant base=sstate-cache-test_defconfig \
+        --work-dir "$work" --allow-tmp --scenarios warm --dry-run >/dev/null 2>&1; then
+        fail "sstate-bench accepted an empty cache for a warm-only run"
+    fi
+    pass "sstate-bench rejects tmpfs work dirs and unpopulated warm caches"
+
+    if ! command -v python3 >/dev/null 2>&1; then
+        echo "SKIP: python3 not available for report tests"
+        return 0
+    fi
+
+    # Build a small synthetic result set through sstate-stats.sh, then feed it
+    # to sstate-bench-report.py in normal and comparison modes.
+    local results="$tmp/results"
+    local build="$tmp/build" cache="$tmp/cache"
+    mkdir -p "$results" "$build/warmpkg-1.0" "$cache/hashes"
+    printf 'warmpkg\n' > "$build/warmpkg-1.0/.sstate-pkgname"
+    printf 'abc123\n' > "$build/warmpkg-1.0/.sstate-hash"
+    : > "$build/warmpkg-1.0/.sstate-hit"
+    : > "$cache/warmpkg-abc123.manifest"
+    : > "$cache/warmpkg-abc123-target.tar.gz"
+    : > "$cache/hashes/warmpkg-abc123.hash"
+    cat > "$tmp/timing.tsv" <<'EOF'
+sstate-check	warmpkg	abc123	hit	10	1	2	3	40	50	106
+sstate-filelist	warmpkg	abc123	4
+EOF
+    "$STATS_SCRIPT" --build-dir "$build" --cache-dir "$cache" \
+        --timing-log "$tmp/timing.tsv" --format json \
+        > "$tmp/warm.stats.json"
+    mkdir -p "$tmp/nostate-build" "$tmp/nostate-cache"
+    "$STATS_SCRIPT" --build-dir "$tmp/nostate-build" \
+        --cache-dir "$tmp/nostate-cache" --format json \
+        > "$tmp/no-sstate.stats.json"
+
+    cat > "$results/metadata.tsv" <<'EOF'
+date	2026-01-01T00:00:00+00:00
+git_commit	deadbeef
+work_dir	/tmp/unused-work
+results_dir	/tmp/unused-results
+nproc	8
+jobs	8
+scenarios	no-sstate,warm
+repeat	1
+EOF
+    printf 'phase\tvariant\tmode\trepeat\tdefconfig\toutput\tcache\tstart_epoch\tend_epoch\tduration_sec\trc\tstats_json\ttiming_tsv\tbuild_time_log\tlog\n' \
+        > "$results/phases.tsv"
+    printf 'no-sstate-base\tbase\tno-sstate\t1\tbase_defconfig\t%s\t%s\t0\t100\t100.000\t0\t%s\t\t\t%s\n' \
+        "$tmp/nostate-build" "$tmp/nostate-cache" \
+        "$tmp/no-sstate.stats.json" "$tmp/no-sstate.log" \
+        >> "$results/phases.tsv"
+    printf 'warm-base\tbase\twarm\t1\tbase_defconfig\t%s\t%s\t0\t25\t25.000\t0\t%s\t%s\t\t%s\n' \
+        "$build" "$cache" "$tmp/warm.stats.json" "$tmp/timing.tsv" \
+        "$tmp/warm.log" >> "$results/phases.tsv"
+
+    python3 "$BENCH_REPORT_SCRIPT" \
+        --results-dir "$results" \
+        --phases-tsv "$results/phases.tsv" \
+        --metadata-tsv "$results/metadata.tsv"
+    python3 - "$results/results.json" <<'PY'
+import json
+import sys
+with open(sys.argv[1]) as handle:
+    d = json.load(handle)
+assert d["schema"] == "sstate-bench-v1"
+assert d["metadata"]["git_commit"] == "deadbeef"
+phases = {p["phase"]: p for p in d["phases"]}
+warm = phases["warm-base"]
+assert warm["duration_sec"] == 25.0
+assert warm["stats"]["build"]["hits"] == 1
+assert warm["timing"]["check_total_ms"] == 106
+assert warm["timing"]["check_restore_ms"] == 40
+assert warm["timing"]["check_relocate_ms"] == 50
+assert warm["timing"]["filelist_ms"] == 4
+assert abs(warm["savings"]["saved_sec"] - 75.0) < 0.001
+assert abs(warm["savings"]["saved_pct"] - 75.0) < 0.001
+assert abs(warm["savings"]["speedup"] - 4.0) < 0.001
+PY
+    grep -q $'^warm-base\tbase\twarm\t25.000\t0\t100.000\t75.000\t75.00\t4.00\t1' \
+        "$results/results.tsv" \
+        || fail "sstate-bench-report.py TSV savings row mismatch"
+    grep -q '| warm-base | base | warm | 25.000 | 75.000s (75.0%, 4.00x)' \
+        "$results/summary.md" \
+        || fail "sstate-bench-report.py Markdown summary missing savings"
+    pass "sstate-bench-report.py generates JSON, TSV and Markdown reports"
+
+    local compare="$tmp/compare"
+    mkdir -p "$compare"
+    python3 "$BENCH_REPORT_SCRIPT" \
+        --results-dir "$compare" \
+        --phases-tsv "$results/phases.tsv" \
+        --metadata-tsv "$results/metadata.tsv" \
+        --compare "$results/results.json"
+    python3 - "$compare/results.json" <<'PY'
+import json
+import sys
+with open(sys.argv[1]) as handle:
+    d = json.load(handle)
+comp = {c["phase"]: c for c in d["comparison"]}
+assert "warm-base" in comp
+assert abs(comp["warm-base"]["delta_sec"]) < 0.001
+assert comp["warm-base"]["hits_delta"] == 0
+assert comp["warm-base"]["timing_delta_ms"]["check_total_ms"] == 0
+PY
+    grep -q '## Comparison with baseline' "$compare/summary.md" \
+        || fail "sstate-bench-report.py comparison section missing"
+    pass "sstate-bench-report.py compares against a baseline results.json"
 }
 
 test_manifest() {
@@ -895,7 +1111,16 @@ test_smoke() {
     local out2="$tmp/cfg2"
 
     echo "-- cold build"
-    build_config "$out" "$tmp/cold.log"
+    local timing_log="$out/build/sstate-timing.tsv"
+    SSTATE_TIMING=1 SSTATE_TIMING_LOG="$timing_log" \
+        build_config "$out" "$tmp/cold.log"
+    [ -s "$timing_log" ] || fail "SSTATE_TIMING=1 did not create timing log"
+    awk -F'\t' '$1 == "sstate-check" && $4 == "miss" { n++ } END { exit !(n > 0) }' \
+        "$timing_log" || fail "cold timing log did not record check misses"
+    awk -F'\t' '$1 == "sstate-check" && $4 == "hit" { n++ } END { exit !(n == 0) }' \
+        "$timing_log" || fail "cold timing log unexpectedly recorded check hits"
+    awk -F'\t' '$1 == "sstate-capture" { n++ } END { exit !(n > 0) }' \
+        "$timing_log" || fail "cold timing log did not record capture phases"
     local n_manifests
     n_manifests=$(verify_cache_manifests "$CACHE")
     echo "   manifests: $n_manifests"
@@ -912,7 +1137,15 @@ test_smoke() {
     echo "-- warm rebuild after make clean"
     make -s -C "$TOPDIR" O="$out" clean > "$tmp/clean.log" 2>&1
     BR2_SSTATE_CACHE_DIR="$CACHE" make -C "$TOPDIR" O="$out" -j"$JOBS" \
+        SSTATE_TIMING=1 SSTATE_TIMING_LOG="$timing_log" \
         > "$tmp/warm.log" 2>&1
+    [ -s "$timing_log" ] || fail "warm build did not create timing log"
+    awk -F'\t' '$1 == "sstate-check" && $4 == "hit" { n++ } END { exit !(n > 0) }' \
+        "$timing_log" || fail "warm timing log did not record check hits"
+    awk -F'\t' '$1 == "sstate-filelist" { n++ } END { exit !(n > 0) }' \
+        "$timing_log" || fail "warm timing log did not record file-list restores"
+    awk -F'\t' '$1 == "sstate-capture" { n++ } END { exit !(n == 0) }' \
+        "$timing_log" || fail "warm timing log unexpectedly recorded captures"
     snapshot_hashes "$out" "$tmp/hashes-warm.txt"
     diff -u "$tmp/hashes-cold.txt" "$tmp/hashes-warm.txt" \
         || fail "package hashes changed between cold and warm builds"
@@ -940,7 +1173,13 @@ test_smoke() {
         || fail "sstate-stats did not report cache directory statistics"
     grep -q '^  busybox ' "$tmp/stats.log" \
         || fail "sstate-stats did not list restored busybox package"
-    pass "sstate-stats reports cache and restored package statistics"
+    local stats_timing
+    stats_timing=$(sed -n 's/^timing-check-total-ms: //p' "$tmp/stats.log")
+    [ -n "$stats_timing" ] && [ "$stats_timing" -gt 0 ] \
+        || fail "sstate-stats did not report timing aggregates from build log"
+    grep -q '^timing-check-count: [1-9]' "$tmp/stats.log" \
+        || fail "sstate-stats did not report timing check count from build log"
+    pass "sstate-stats reports cache, restored package and timing statistics"
 
     echo "-- second output directory with the same cache"
     # Move the origin output directory away so that stale absolute paths would
@@ -1663,6 +1902,7 @@ main() {
             test_host_env_hash
             test_docker_run_cache_mount
             test_sstate_stats
+            test_sstate_bench
             test_manifest
             run_relocation_tests
             test_capture
@@ -1682,6 +1922,7 @@ main() {
             test_host_env_hash
             test_docker_run_cache_mount
             test_sstate_stats
+            test_sstate_bench
             test_manifest
             run_relocation_tests
             test_capture
diff --git a/support/scripts/sstate-stats.sh b/support/scripts/sstate-stats.sh
index 0da2552ac2..b59793be54 100755
--- a/support/scripts/sstate-stats.sh
+++ b/support/scripts/sstate-stats.sh
@@ -5,32 +5,44 @@ set -uo pipefail
 
 usage() {
     cat >&2 <<'HELP'
-Usage: sstate-stats.sh --build-dir <dir> --cache-dir <dir> [--hash-dir <dir>] [--summary]
+Usage: sstate-stats.sh --build-dir <dir> --cache-dir <dir> \
+           [--hash-dir <dir>] [--timing-log <file>] \
+           [--format text|json|tsv] [--summary]
 HELP
 }
 
 BUILD_DIR=""
 CACHE_DIR=""
 HASH_DIR=""
+TIMING_LOG=""
+FORMAT="text"
 SUMMARY=0
 
 while [ $# -gt 0 ]; do
     case "$1" in
-        --build-dir) BUILD_DIR="$2"; shift 2 ;;
-        --cache-dir) CACHE_DIR="$2"; shift 2 ;;
-        --hash-dir)  HASH_DIR="$2"; shift 2 ;;
-        --summary)   SUMMARY=1; shift ;;
-        -h|--help)   usage; exit 0 ;;
+        --build-dir)  BUILD_DIR="$2"; shift 2 ;;
+        --cache-dir)  CACHE_DIR="$2"; shift 2 ;;
+        --hash-dir)   HASH_DIR="$2"; shift 2 ;;
+        --timing-log) TIMING_LOG="$2"; shift 2 ;;
+        --format)     FORMAT="$2"; shift 2 ;;
+        --summary)    SUMMARY=1; shift ;;
+        -h|--help)    usage; exit 0 ;;
         *) echo "ERROR: unknown argument: $1" >&2; usage; exit 1 ;;
     esac
 done
 
+case "$FORMAT" in
+    text|json|tsv) ;;
+    *) echo "ERROR: invalid format: $FORMAT" >&2; usage; exit 1 ;;
+esac
+
 if [ -z "$BUILD_DIR" ] || [ -z "$CACHE_DIR" ]; then
     echo "ERROR: --build-dir and --cache-dir are required" >&2
     usage
     exit 1
 fi
 [ -n "$HASH_DIR" ] || HASH_DIR="$CACHE_DIR/hashes"
+[ -n "$TIMING_LOG" ] || TIMING_LOG="$BUILD_DIR/sstate-timing.tsv"
 
 count_files() {
     local dir="$1" pattern="$2"
@@ -41,6 +53,32 @@ count_files() {
     fi
 }
 
+json_escape() {
+    printf '%s' "$1" | sed \
+        -e 's/\\/\\\\/g' \
+        -e 's/"/\\"/g' \
+        -e 's/\t/\\t/g' \
+        -e 's/\r/\\r/g'
+}
+
+json_package_list() {
+    local first=1 line pkg hash
+    printf '['
+    while IFS= read -r line; do
+        [ -n "$line" ] || continue
+        pkg="${line%% *}"
+        hash=""
+        case "$line" in
+            *" "*) hash="${line#* }" ;;
+        esac
+        [ "$first" -eq 1 ] || printf ','
+        first=0
+        printf '{"name":"%s","hash":"%s"}' \
+            "$(json_escape "$pkg")" "$(json_escape "$hash")"
+    done
+    printf ']'
+}
+
 cache_size_human=$(du -sh "$CACHE_DIR" 2>/dev/null | awk '{print $1}')
 [ -n "$cache_size_human" ] || cache_size_human="0"
 cache_size_kb=$(du -sk "$CACHE_DIR" 2>/dev/null | awk '{print $1}')
@@ -75,13 +113,13 @@ if [ -d "$BUILD_DIR" ]; then
             hash=$(tr -d '[:space:]' < "$dir/.sstate-hash")
         fi
         if [ -f "$dir/.sstate-excluded" ]; then
-            excluded_lines+=("  $pkg")
+            excluded_lines+=("$pkg")
             excluded_count=$((excluded_count + 1))
         elif [ -f "$dir/.sstate-hit" ]; then
-            hit_lines+=("  $pkg${hash:+ $hash}")
+            hit_lines+=("$pkg${hash:+ $hash}")
             hit_count=$((hit_count + 1))
         elif [ -f "$dir/.sstate-hash" ]; then
-            miss_lines+=("  $pkg${hash:+ $hash}")
+            miss_lines+=("$pkg${hash:+ $hash}")
             miss_count=$((miss_count + 1))
         fi
     done
@@ -89,30 +127,207 @@ fi
 
 total_count=$((hit_count + miss_count + excluded_count))
 
-printf 'sstate-cache statistics\n'
-printf 'cache-dir: %s\n' "$CACHE_DIR"
-printf 'cache-manifests: %s\n' "$manifest_count"
-printf 'cache-artifacts: %s\n' "$artifact_count"
-printf 'cache-size: %s\n' "$cache_size_human"
-printf 'cache-size-kb: %s\n' "$cache_size_kb"
-printf 'hash-files: %s\n' "$hash_count"
-printf 'build-dir: %s\n' "$BUILD_DIR"
-printf 'packages: %s\n' "$total_count"
-printf 'hits: %s\n' "$hit_count"
-printf 'misses: %s\n' "$miss_count"
-printf 'excluded: %s\n' "$excluded_count"
-
-if [ "$SUMMARY" -eq 0 ]; then
-    printf 'restored-packages:\n'
-    if [ "${#hit_lines[@]}" -gt 0 ]; then
-        printf '%s\n' "${hit_lines[@]}" | LC_ALL=C sort
+# Optional per-package timing data emitted when SSTATE_TIMING=1.
+timing_present=0
+check_n=0; check_hash=0; check_lock=0; check_verify=0
+check_prepare=0; check_restore=0; check_relocate=0; check_total=0
+check_hits=0; check_misses=0; check_forced=0; check_excluded=0
+capture_n=0; capture_lock=0; capture_capture=0; capture_publish=0; capture_total=0
+filelist_n=0; filelist_ms=0
+
+if [ -f "$TIMING_LOG" ]; then
+    timing_present=1
+    timing_values=$(awk -F'\t' '
+        $1 == "sstate-check" {
+            check_n++
+            check_hash += $5
+            check_lock += $6
+            check_verify += $7
+            check_prepare += $8
+            check_restore += $9
+            check_relocate += $10
+            check_total += $11
+            if ($4 == "hit") check_hits++
+            else if ($4 == "miss") check_misses++
+            else if ($4 == "forced-miss") check_forced++
+            else if ($4 == "excluded") check_excluded++
+        }
+        $1 == "sstate-capture" {
+            capture_n++
+            capture_lock += $4
+            capture_capture += $5
+            capture_publish += $6
+            capture_total += $7
+        }
+        $1 == "sstate-filelist" {
+            filelist_n++
+            filelist_ms += $4
+        }
+        END {
+            printf "%d %d %d %d %d %d %d %d %d %d %d %d %d %d %d %d %d %d %d\n", \
+                check_n, check_hash, check_lock, check_verify, check_prepare, \
+                check_restore, check_relocate, check_total, check_hits, \
+                check_misses, check_forced, check_excluded, capture_n, \
+                capture_lock, capture_capture, capture_publish, capture_total, \
+                filelist_n, filelist_ms
+        }
+    ' "$TIMING_LOG" 2>/dev/null || true)
+    if [ -n "$timing_values" ]; then
+        read -r check_n check_hash check_lock check_verify check_prepare \
+            check_restore check_relocate check_total check_hits check_misses \
+            check_forced check_excluded capture_n capture_lock capture_capture \
+            capture_publish capture_total filelist_n filelist_ms <<< "$timing_values"
+    fi
+fi
+
+hit_json="[]"
+miss_json="[]"
+excluded_json="[]"
+if [ "$hit_count" -gt 0 ]; then
+    hit_json=$(printf '%s\n' "${hit_lines[@]}" | LC_ALL=C sort | json_package_list)
+fi
+if [ "$miss_count" -gt 0 ]; then
+    miss_json=$(printf '%s\n' "${miss_lines[@]}" | LC_ALL=C sort | json_package_list)
+fi
+if [ "$excluded_count" -gt 0 ]; then
+    excluded_json=$(printf '%s\n' "${excluded_lines[@]}" | LC_ALL=C sort | \
+        while IFS= read -r line; do
+            [ -n "$line" ] || continue
+            printf '%s\n' "$line"
+        done | json_package_list)
+fi
+
+case "$FORMAT" in
+text)
+    printf 'sstate-cache statistics\n'
+    printf 'cache-dir: %s\n' "$CACHE_DIR"
+    printf 'cache-manifests: %s\n' "$manifest_count"
+    printf 'cache-artifacts: %s\n' "$artifact_count"
+    printf 'cache-size: %s\n' "$cache_size_human"
+    printf 'cache-size-kb: %s\n' "$cache_size_kb"
+    printf 'hash-files: %s\n' "$hash_count"
+    printf 'build-dir: %s\n' "$BUILD_DIR"
+    printf 'packages: %s\n' "$total_count"
+    printf 'hits: %s\n' "$hit_count"
+    printf 'misses: %s\n' "$miss_count"
+    printf 'excluded: %s\n' "$excluded_count"
+    if [ "$timing_present" -eq 1 ]; then
+        printf 'timing-log: %s\n' "$TIMING_LOG"
+        printf 'timing-check-count: %s\n' "$check_n"
+        printf 'timing-check-hash-ms: %s\n' "$check_hash"
+        printf 'timing-check-lock-ms: %s\n' "$check_lock"
+        printf 'timing-check-verify-ms: %s\n' "$check_verify"
+        printf 'timing-check-prepare-ms: %s\n' "$check_prepare"
+        printf 'timing-check-restore-ms: %s\n' "$check_restore"
+        printf 'timing-check-relocate-ms: %s\n' "$check_relocate"
+        printf 'timing-check-total-ms: %s\n' "$check_total"
+        printf 'timing-capture-count: %s\n' "$capture_n"
+        printf 'timing-capture-total-ms: %s\n' "$capture_total"
+        printf 'timing-filelist-count: %s\n' "$filelist_n"
+        printf 'timing-filelist-ms: %s\n' "$filelist_ms"
+    fi
+    if [ "$SUMMARY" -eq 0 ]; then
+        printf 'restored-packages:\n'
+        if [ "${#hit_lines[@]}" -gt 0 ]; then
+            printf '%s\n' "${hit_lines[@]}" | LC_ALL=C sort | sed 's/^/  /'
+        fi
+        printf 'missed-packages:\n'
+        if [ "${#miss_lines[@]}" -gt 0 ]; then
+            printf '%s\n' "${miss_lines[@]}" | LC_ALL=C sort | sed 's/^/  /'
+        fi
+        printf 'excluded-packages:\n'
+        if [ "${#excluded_lines[@]}" -gt 0 ]; then
+            printf '%s\n' "${excluded_lines[@]}" | LC_ALL=C sort | sed 's/^/  /'
+        fi
     fi
-    printf 'missed-packages:\n'
-    if [ "${#miss_lines[@]}" -gt 0 ]; then
-        printf '%s\n' "${miss_lines[@]}" | LC_ALL=C sort
+    ;;
+json)
+    printf '{\n'
+    printf '  "schema": "sstate-stats-v1",\n'
+    printf '  "cache": {\n'
+    printf '    "dir": "%s",\n' "$(json_escape "$CACHE_DIR")"
+    printf '    "manifests": %s,\n' "$manifest_count"
+    printf '    "artifacts": %s,\n' "$artifact_count"
+    printf '    "size_human": "%s",\n' "$(json_escape "$cache_size_human")"
+    printf '    "size_kb": %s,\n' "$cache_size_kb"
+    printf '    "hash_files": %s\n' "$hash_count"
+    printf '  },\n'
+    printf '  "build": {\n'
+    printf '    "dir": "%s",\n' "$(json_escape "$BUILD_DIR")"
+    printf '    "packages": %s,\n' "$total_count"
+    printf '    "hits": %s,\n' "$hit_count"
+    printf '    "misses": %s,\n' "$miss_count"
+    printf '    "excluded": %s,\n' "$excluded_count"
+    if [ "$SUMMARY" -eq 1 ]; then
+        printf '    "restored_packages": [],\n'
+        printf '    "missed_packages": [],\n'
+        printf '    "excluded_packages": []\n'
+    else
+        printf '    "restored_packages": %s,\n' "$hit_json"
+        printf '    "missed_packages": %s,\n' "$miss_json"
+        printf '    "excluded_packages": %s\n' "$excluded_json"
     fi
-    printf 'excluded-packages:\n'
-    if [ "${#excluded_lines[@]}" -gt 0 ]; then
-        printf '%s\n' "${excluded_lines[@]}" | LC_ALL=C sort
+    printf '  },\n'
+    printf '  "timing": {\n'
+    printf '    "log": "%s",\n' "$(json_escape "$TIMING_LOG")"
+    printf '    "present": %s,\n' "$([ "$timing_present" -eq 1 ] && printf true || printf false)"
+    printf '    "check": {"count": %s, "hash_ms": %s, "lock_ms": %s, "verify_ms": %s, "prepare_ms": %s, "restore_ms": %s, "relocate_ms": %s, "total_ms": %s, "hits": %s, "misses": %s, "forced_misses": %s, "excluded": %s},\n' \
+        "$check_n" "$check_hash" "$check_lock" "$check_verify" "$check_prepare" \
+        "$check_restore" "$check_relocate" "$check_total" "$check_hits" \
+        "$check_misses" "$check_forced" "$check_excluded"
+    printf '    "capture": {"count": %s, "lock_ms": %s, "capture_ms": %s, "publish_ms": %s, "total_ms": %s},\n' \
+        "$capture_n" "$capture_lock" "$capture_capture" "$capture_publish" "$capture_total"
+    printf '    "filelist": {"count": %s, "ms": %s}\n' "$filelist_n" "$filelist_ms"
+    printf '  }\n'
+    printf '}\n'
+    ;;
+tsv)
+    printf 'key\tvalue\n'
+    printf 'cache-dir\t%s\n' "$CACHE_DIR"
+    printf 'cache-manifests\t%s\n' "$manifest_count"
+    printf 'cache-artifacts\t%s\n' "$artifact_count"
+    printf 'cache-size\t%s\n' "$cache_size_human"
+    printf 'cache-size-kb\t%s\n' "$cache_size_kb"
+    printf 'hash-files\t%s\n' "$hash_count"
+    printf 'build-dir\t%s\n' "$BUILD_DIR"
+    printf 'packages\t%s\n' "$total_count"
+    printf 'hits\t%s\n' "$hit_count"
+    printf 'misses\t%s\n' "$miss_count"
+    printf 'excluded\t%s\n' "$excluded_count"
+    printf 'timing-log\t%s\n' "$TIMING_LOG"
+    printf 'timing-present\t%s\n' "$timing_present"
+    printf 'timing-check-count\t%s\n' "$check_n"
+    printf 'timing-check-hash-ms\t%s\n' "$check_hash"
+    printf 'timing-check-lock-ms\t%s\n' "$check_lock"
+    printf 'timing-check-verify-ms\t%s\n' "$check_verify"
+    printf 'timing-check-prepare-ms\t%s\n' "$check_prepare"
+    printf 'timing-check-restore-ms\t%s\n' "$check_restore"
+    printf 'timing-check-relocate-ms\t%s\n' "$check_relocate"
+    printf 'timing-check-total-ms\t%s\n' "$check_total"
+    printf 'timing-capture-count\t%s\n' "$capture_n"
+    printf 'timing-capture-total-ms\t%s\n' "$capture_total"
+    printf 'timing-filelist-count\t%s\n' "$filelist_n"
+    printf 'timing-filelist-ms\t%s\n' "$filelist_ms"
+    if [ "$SUMMARY" -eq 0 ]; then
+        if [ "${#hit_lines[@]}" -gt 0 ]; then
+            while IFS= read -r line; do
+                pkg="${line%% *}"; hash=""
+                case "$line" in *" "*) hash="${line#* }" ;; esac
+                printf 'restored-package\t%s\t%s\n' "$pkg" "$hash"
+            done < <(printf '%s\n' "${hit_lines[@]}" | LC_ALL=C sort)
+        fi
+        if [ "${#miss_lines[@]}" -gt 0 ]; then
+            while IFS= read -r line; do
+                pkg="${line%% *}"; hash=""
+                case "$line" in *" "*) hash="${line#* }" ;; esac
+                printf 'missed-package\t%s\t%s\n' "$pkg" "$hash"
+            done < <(printf '%s\n' "${miss_lines[@]}" | LC_ALL=C sort)
+        fi
+        if [ "${#excluded_lines[@]}" -gt 0 ]; then
+            while IFS= read -r line; do
+                printf 'excluded-package\t%s\n' "$line"
+            done < <(printf '%s\n' "${excluded_lines[@]}" | LC_ALL=C sort)
+        fi
     fi
-fi
+    ;;
+esac
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
