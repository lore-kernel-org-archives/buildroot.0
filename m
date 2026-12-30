Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27662606A335
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 12:48:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=kqk19Fri;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=lqqlRR4D
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id F3602606CC;
	Wed, 30 Dec 2026 12:48:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 07f8erghFKZp; Wed, 30 Dec 2026 12:48:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 76687606BF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798634922;
	b=PvyxYNG91FKlIMv4oHEQDheTzjWbnAuv4mfkyp+1aGeuemcrqs7dQ2PH/y4Tow3fUBzH
	 m0wx1RE+fAl2wYYf/iVbAMJzv5VwRFxpE+v1Dt3nfxGGg+itVNGHP7TzZdxCaG4gXv4cs
	 NIcVL8xnk5Wx/eGi+Fml975T4ObNFBIjRwub5hf3EHVSa810gIBO0fis3sCFJL26Z89gC
	 ucSTocPb3KONGCBwKcIkevb0tRGiuUwlAHWhYqhEwHYIM8Och0FStbAv1AVxc6oP3ELDo
	 JrL/fBTHshXRMI59I4iL4q+SFUUg34t3iNwxrWgAst8qFeOEhQmOkNPzkDDAIhra+Gg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798634922;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=V0CUk624DawDqSBChDl0JV3jkTdeTY1wrf3948Z3puI=;
	b=He0qfB+NOOdDrmjsNKBJtKw0EIgfvQc6AIYy54VOGLTQIsYqrh3ikiT+2IeQ6vyKNd3r
	 kdTGJll1CRv9TEaQAKNcC+oto2X4YC+CSzj5ZeG6aVRsvH4Q1LCxkY0CT6eGOshxX2/WE
	 LDvGH7SEPvzw2hrOAW/Xp3IWa59IjvcqlAMpJwR/AeNPjqy9NrfQx5eOBsgx29pvi4AMz
	 DhpTmraRiTCp7AB7QxuEhzB+RcOZSoPI7fU1PbR6yoONlErJ1JOAxbiq/oN4mTNIPznFp
	 9B5vJ3WluqeDVmKQSH7EoJHH7EW2gah1Tq2GLek5GuzM+ob+NWawKHPTp6XiH/ufeFw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798634922;
	bh=V0CUk624DawDqSBChDl0JV3jkTdeTY1wrf3948Z3puI=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=kqk19FriVvKCzvZZzTr804imoIzS0Jbi4PHzwtbtBoZBOHrxPIo8x34oncYQLIi30
	 ihDj9boENI73Th6F2f6AFIG5nPOFBO1MWDbkCgPbNjM8p736+qnai40lHXO338v+mV
	 Zn6mNvCwzSYnJGaWB0UfoG+2gyM7uXjL+9yYmM+2fDribMiSDv1p6tezSH4QQwck7H
	 P2I5jrq/+2j9sGQxM6DwfJUmsXUDVikGDTJEVWmniBzopPEaRfJ/QiPzzBNoMj/v0E
	 /PlLUNMvfdgkasgxlRGbbLP/KzI73gio2iUxtBmFrl4C0teP7/OugEUTR5meCjYloM
	 Ima0aM5fgrlwg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 76687606BF;
	Wed, 30 Dec 2026 12:48:42 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id C323891C
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:48:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B4FFC40536
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:48:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id m2klW4vXxDcO for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 12:48:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 3D3594052F
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32f; helo=mail-wm1-x32f.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=lqqlRR4D
Received: from mail-wm1-x32f.google.com (mail-wm1-x32f.google.com
 [IPv6:2a00:1450:4864:20::32f])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3D3594052F
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 12:48:39 +0000 (UTC)
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4bd88ecdb6cso67257405e9.0
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 04:48:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798634918; x=1799239718;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=9g1GHa5Rakk+FXm/GYPkpGL/h6KqZ39p+xniFTj5pgY=;
 b=lqqlRR4D10DVl08N/GeRP5NwebmmAm6fr6bw667GSwEUbToJewHUce2H1CJVBb1u0P
 SWFPuePGD0dabb+KStvRSMXC7gF7qS5M6KImv4zNFSSQqvMVYTezfy3T2pYG9mV6PkXX
 IVr4NsJW9pTwPmtq+yiJpsevO5lJ3J4z/6RFo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798634918; x=1799239718;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9g1GHa5Rakk+FXm/GYPkpGL/h6KqZ39p+xniFTj5pgY=;
 b=PZr21+OfC39n51IPGAoQ+s1vnTTIDsB1KuYJFftnwLKH6o8JGmIaFkj5RXmYxxCrZY
 BvopIWGanLbi0OlYR8LmTqGSqARX+K7BeLx7AIF7DksjPDz/f1OMycHrVL7ccnzqMizM
 bdL6oujXCfsMAOww09k0ofT+07YfOcGplcdwX5gtoGEuhHb4YNJCSa6eWvz+ftB+N2gy
 J9Lf2tQG3SMMOOzv/T5wdzmwCxxr2IfuUwc8rn7z64+yb3sx3jAbwiKCvvE5LD9RhMtM
 YRidK+r5riwiEOyOwm8HXybM2W76Ibs6C+YmiDEoQogB+gfNL9Pkgi583HTWeEljd7VT
 5bqw==
X-Gm-Message-State: AB4q+uHcoFQ0y4ODsFlgQoZSsxDd52JuZASPfAuGsOnoRhBDnEkIItXV
 6GsdyiEbzM3udqOKDi3IGKUSa/azm/tI66TS+Z6darqiuL4eaoo+P8Oe/Z1NgSijxNcCf6N7gvv
 I6595GTQ=
X-Gm-Gg: AZFdTZfWs0auv32MHuyv7zpa/VJ+Ikm8ZCXM7wXpKjbCM5L+ReUTcrnpIrRzZYwzPBC
 /xzk8m6VWLH0zW12LgBYIKnJrDfCRD6zq6sYzuXekWJwi91MiJNM2WEaaCVdEinLOaXKIb949nJ
 TFTGcPz5WyoAZZLu5bXHvGqSIE3mT4p7w0KUj0QE3IqJaqUT0Gon1224Y4RGmXEzNgcIMYESFN5
 F2wYoMv32Affr1pa98lYlaOnUPLukUD7XMCCly6KVL0HVI9FKHnDG6CDIBzphpBV2AZi5mjQauN
 Bq9+IJQwnYXOfaGWz4XchUdOc+TE+GtNkBLMGZ77YKzghIojAI+rv979krcFLF2KKYXC5Zv2+CD
 1zw1Vr8O9JOzIS3dRzbgoRj57wCV9vMIvoTaSMBXtM4rUVOX+sh1NGg+6DDtMWBQDMF0MhHR4mZ
 s1e7c9Y6TOyVH8LIhjvZWP4hYCCBjHsN0+t+ZXaY/sHVJ9dew7wY8M0OFmw1vpn2VRd5kXtLIQ4
 Zfns3y7qahmw++fBEGqipM+3qG70LwPoLW2phsXDInnM9uUcRupu1XG5y76I5vgzRjKgRg+ElpC
 8TtW2/xc88PQvBGUXFq6NBw4KvfiMa6RrAWUsWvBdCkS49ETEIPuZveK/vtlVR1WPc3EkNk/ugp
 ioAR7G1b0MC+1roZqTZUNeJ/UxFDuKV1P0mNQv8UJm4eFDld+OCR8mGDMcQn6gPoRSIlzTrcDfP
 w=
X-Received: by 2002:a05:600c:3485:b0:4bd:c354:3886 with SMTP id
 5b1f17b1804b1-4bdcf8e79fcmr391562145e9.34.1798634917692; 
 Wed, 30 Dec 2026 04:48:37 -0800 (PST)
Received: from panicking.amarulasolutions.com
 (mob-31-26-90-208.net.vodafone.it. [31.26.90.208])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf2a0125d5sm480272085e9.0.2026.12.30.04.48.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 04:48:36 -0800 (PST)
From: Michael Trimarchi <michael@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: linux-amarula@amarulasolutions.com, thomas.petazzoni@bootlin.com,
 giulio.benetti@benettiengineering.com,
 Michael Trimarchi <michael@amarulasolutions.com>
Date: Wed, 30 Dec 2026 13:47:58 +0100
Message-ID: <20261230124832.885341-1-michael@amarulasolutions.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v3 00/29] sstate-cache: add shared state cache
 support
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds an optional Yocto-style shared state cache to Buildroot.
The idea start for some real problem on CI/CD and for short the build
time of several machines and allow me in the feauture to trigger x patch
verification build. The initial design done by me, was improved with LLM
interaction and the testing iteration was done using LLM. The reason
behind is that we try to cover a gap that was already known by the
community and in particular by Yann Morin. Now, I'm no Yann and not
having so deep understanding as him. This series should be considered
a PoC and needs a lot of input by the community. Drawio diagram that
are included in documentation could be considered as starting point but
need to be adjusted. Now let's describe a bit the architecture:

Basically each package gets a deterministic SHA256 state signature computed
from its package directory, patches, extra inputs, targeted Buildroot
configuration, source or local source tree, and recursive dependency signatures.
Host packages also include a fingerprint of the host build environment.

Package phases are implemented directly as Make recipes without generating
per-package shell scripts. On a cache miss, file-list based capture stores
the install output in separate target, staging, host and images compressed
tarballs and publishes a completion manifest. On a later build with the
same signature, the manifest and artifacts are verified, restored, recorded
deletions are applied and embedded paths are relocated when building in
another O= directory. The configure, build and install steps are then skipped.

The implementation also handles:

- external projects, local-site packages and conservative exclusion of
  OVERRIDE_SRCDIR packages and their recursive dependents;
- explicit <pkg>-rebuild, -reconfigure and -reinstall cache bypass;
- Docker builds with host environment signatures and sstate cache sharing
  in utils/docker-run;
- top-level parallel builds with BR2_PER_PACKAGE_DIRECTORIES, including
  per-package directory preparation and serialized images handling;
- opt-in sstate timing instrumentation, machine-readable statistics
  output and a benchmark framework for measuring single-variant and
  cross-board cache sharing.

The feature is opt-in through BR2_SSTATE_CACHE and leaves existing build
behavior unchanged when disabled.

The series is organized roughly as follows:

  01-06  core cache, signature, artifact and pkg-generic integration
  07-12  test harness, documentation, diagrams and relocation fixes
  13-16  external trees, local packages, overrides and their tests/docs
  17-19  file-mode normalization and Docker/host environment support
  20-22  per-package-directory parallel build support and tests
  23     cache miss logging and sstate-stats report
  24     Python 3 relocation helper with Bash fallback
  25     sstate timing instrumentation and benchmark framework
  26     hash applicable global patches per package
  27     integrated benchmark suite selection and reporting
  28     drop VM caches before benchmark phases
  29     restore package build-directory outputs from cache

Testing is provided by support/scripts/sstate-cache-test.sh, with unit,
smoke, external and PPD modes covering cold/warm builds, cross-output
relocation, corrupt and missing cache entries, invalidation cascades,
concurrent builds, external trees, overrides and image packages. Unit
coverage also includes timing statistics, global patch directory hashing,
benchmark reporting and suite selection/combination. Reproducible
benchmark matrices and cross-board cache-sharing reports are provided by
sstate-bench.sh, sstate-bench-report.py, sstate-bench-preflight.py and
sstate-bench-suite.py.

Known limitations are documented in the manual: extract and patch still run
on cache hits, override packages bypass the cache, and the PPD images phase
is serialized.

---
Changes in v3:
- Rework the series so OverlayFS capture and generated per-package shell
  scripts are never introduced. The artifact helper is added as
  sstate-artifacts.sh with file-list capture only, and package phases use
  native Make recipe bodies with inline artifact capture from the start.
  PPD preparation and images serialization use Make macros and a locked
  recursive Make target.
- Fold the cache-hit rebuild fix that removes the configure stamp into the
  package integration patch so explicit rebuilds of restored packages
  reconfigure the build directory.
- Update tests, documentation and diagrams in the patches that introduce
  them so no commit adds OverlayFS support or .sstate-*.sh scripts.
- New patch 25: opt-in SSTATE_TIMING instrumentation, JSON/TSV output
  and timing aggregates for sstate-stats.sh, plus the sstate-bench.sh and
  sstate-bench-report.py benchmark orchestration and reporting tools.
- New patch 26: hash only applicable global patch files per package
  instead of the raw BR2_GLOBAL_PATCH_DIR value, covering versioned
  directories and the special GCC and Linux header global patch
  locations; bump the signature schema to sstate-hash-v8.
- New patch 27: add sstate-bench-preflight.py for cross-board overlap
  prediction and sstate-bench-suite.py for selecting board combinations
  and combining benchmark statistics.
- New patch 28: add opt-in --drop-caches / --drop-caches-cmd support to
  drop filesystem caches before every timed benchmark phase. Suggested
  by Thomas Petazzoni.
- New patch 29: add <PKG>_SSTATE_BUILD_OUTPUTS support for caching
  package build-directory outputs in a build manifest phase; use it to
  preserve generated U-Boot DTBs needed by Freescale i.MX8M EVK
  post-image scripts on cache hits.
- Update documentation and tests for timing, statistics, global patch
  hashing, the benchmark suite and cache dropping.
- Series grew from 24 to 29 patches.

Changes in v2:
- Fix normalized file mode hashing to follow Git's owner-execute-bit
  convention, with tests for 0700/0750 matching 0755. Reported by Giulio.
- Detect ELF magic in sstate-relocate.sh with the Bash read builtin to
  avoid NUL-byte warnings on binary files, and add a regression test.
  Suggested by Giulio.
- Optimize the Bash sstate-relocate.sh: combine origin path checks into
  one grep, skip patchelf for ELF files without origin paths, use the
  Bash -ef test instead of readlink -f, and avoid redundant stat/chmod
  calls for writable text files.
- Add a stdlib-only Python 3 relocation helper with the optimized Bash
  implementation kept as fallback; run relocation tests through both.
- New patch 23: explicit cache miss logging and sstate-stats report.
- New patch 24: Python 3 relocation helper with Bash fallback.
- Series grew from 22 to 24 patches.
---
Michael Trimarchi (29):
  sstate-cache: add configuration option and cache directories
  sstate-cache: add deterministic package state signature script
  sstate-cache: add artifact capture, restore and manifest helper
  sstate-cache: add artifact relocation helper
  package/pkg-generic.mk: integrate shared state cache
  linux, uboot, arm-trusted-firmware: hash extra configuration files
  support/scripts: add sstate-cache test harness
  docs/manual: document shared state cache support
  docs/manual: add sstate-cache architecture diagrams
  support/scripts: add version bump cascade regression test
  package/pkg-generic.mk: separate local packages from overrides
  sstate-relocate: avoid recursive path replacement
  sstate-cache: hash external trees, package dirs and local sources
  sstate-cache: support external projects, local packages and overrides
  docs/manual: document external projects, local sources and overrides
  support/scripts: add external tree and override smoke tests
  sstate-cache: normalize package file modes in signatures
  sstate-cache: support Docker builds with host environment signatures
  docs/manual: document host environment fingerprints and Docker builds
  sstate-cache: support parallel builds with per-package directories
  docs/manual: document parallel builds with per-package directories
  support/scripts: add PPD external tree and override tests
  sstate-cache: log cache misses and add statistics report
  sstate-relocate: add Python relocation helper
  sstate-cache: add timing instrumentation and benchmark framework
  sstate-cache: hash applicable global patches per package
  sstate-cache: add integrated benchmark suite selection
  sstate-cache: drop VM caches before benchmark phases
  sstate-cache: restore package build-directory outputs from cache

 Config.in                                     |   39 +
 Makefile                                      |   46 +
 .../arm-trusted-firmware.mk                   |    2 +
 boot/uboot/uboot.mk                           |    7 +
 configs/sstate-cache-test_defconfig           |   18 +
 docs/diagrams/sstate-cache-cache-hit.drawio   |  104 +
 docs/diagrams/sstate-cache-cache-miss.drawio  |  149 ++
 docs/diagrams/sstate-cache-signatures.drawio  |  135 ++
 docs/manual/advanced.adoc                     |    2 +
 docs/manual/sstate-cache-support.adoc         |  633 +++++
 .../website/images/sstate-cache-cache-hit.svg |    3 +
 .../images/sstate-cache-cache-miss.svg        |    3 +
 .../images/sstate-cache-signatures.svg        |    3 +
 linux/linux.mk                                |   10 +
 package/pkg-generic.mk                        |  948 ++++++--
 support/scripts/compute-hash.sh               |  473 ++++
 support/scripts/sstate-artifacts.sh           |  328 +++
 support/scripts/sstate-bench-preflight.py     |  585 +++++
 support/scripts/sstate-bench-report.py        |  341 +++
 support/scripts/sstate-bench-suite.py         |  937 ++++++++
 support/scripts/sstate-bench.sh               |  682 ++++++
 support/scripts/sstate-cache-test.sh          | 2137 +++++++++++++++++
 support/scripts/sstate-host-env.sh            |   56 +
 support/scripts/sstate-relocate.py            |  413 ++++
 support/scripts/sstate-relocate.sh            |  340 +++
 support/scripts/sstate-stats.sh               |  333 +++
 utils/docker-run                              |   54 +
 27 files changed, 8629 insertions(+), 152 deletions(-)
 create mode 100644 configs/sstate-cache-test_defconfig
 create mode 100644 docs/diagrams/sstate-cache-cache-hit.drawio
 create mode 100644 docs/diagrams/sstate-cache-cache-miss.drawio
 create mode 100644 docs/diagrams/sstate-cache-signatures.drawio
 create mode 100644 docs/manual/sstate-cache-support.adoc
 create mode 100644 docs/website/images/sstate-cache-cache-hit.svg
 create mode 100644 docs/website/images/sstate-cache-cache-miss.svg
 create mode 100644 docs/website/images/sstate-cache-signatures.svg
 create mode 100755 support/scripts/compute-hash.sh
 create mode 100755 support/scripts/sstate-artifacts.sh
 create mode 100755 support/scripts/sstate-bench-preflight.py
 create mode 100755 support/scripts/sstate-bench-report.py
 create mode 100755 support/scripts/sstate-bench-suite.py
 create mode 100755 support/scripts/sstate-bench.sh
 create mode 100755 support/scripts/sstate-cache-test.sh
 create mode 100755 support/scripts/sstate-host-env.sh
 create mode 100755 support/scripts/sstate-relocate.py
 create mode 100755 support/scripts/sstate-relocate.sh
 create mode 100755 support/scripts/sstate-stats.sh

-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
