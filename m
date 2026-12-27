Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BCCE606A31A
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 14:08:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=E8jA+m5B;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=f50KuT/c
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4155F403EE;
	Sun, 27 Dec 2026 14:08:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Pg5amF377S_N; Sun, 27 Dec 2026 14:08:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 17974404C1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798380482;
	b=bdRddfytCGPFFPSFcbRHqFlWxk0mhdwddTXLYUaJPgXBTfGW1I2Vi4Q9F7NQwg1TRUW3
	 Hl7N9NKoMJpugw8htfdhGhXjGivvl6ZEq+YUMmbHdj/KfKS6MFrWcsr8aGCiXBBAJczQv
	 28RLdPoUvRbKdiHr85XuTQ94AmBzRfzqvW7iYETJIB28X9PVtFjRuAi+fIzlWallh6+EF
	 giHa8+zs9ZQiSOcRScBCQ3wV0jLw24Mj6GWvCe3jz1EFux5P8MwltmPIXMgrr72EidjIl
	 eTf4E8jn37FO2CFmClTvCV51qtWFgdtyqkrW1pItg0tUaLCJ7VQaYrIe+hNsVG5ljEA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798380482;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=tZdtPYj8CXVFzJEbUfS9BIID2kWgXCRQI0cMvT/GHsY=;
	b=LNvtktmi6rSY5a2mseyosiTLWrYEcqPoPxhZJcES77gK++MIi+qNF3JD04k0fUE+FMNo
	 KZft2txoBPsC7C2w6zZfEiKsjxFE1CFm55284coeSJ40xOHmQGQDF55gr4EzsOJsHF1Jp
	 0UhUSGzpUxOMEcFi18KWaCELVrZtPh05yEPmSZfijk0K5CiUHKkG9NGEZtKLjrLF5dCRU
	 lPYfCj4aUV959t4SGJVMsXrVX6tJ3UciSLr2FbYNGEQXn+SAiQqErXI6h7ofGMdvY2vHj
	 ys1tr/VKJNldigfxJ+xsB9NEFmt9BXfn8xJSFi0RDvAIjv5SuSZRAuMohSXn5rKosSw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798380482;
	bh=tZdtPYj8CXVFzJEbUfS9BIID2kWgXCRQI0cMvT/GHsY=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=E8jA+m5BebQm2GmfVabjEIpvF2sfmMdojaFRQDqP0PxssmjOexueo4Q8zh7tKGvnO
	 uQC1JSzPC0uPNV4x9cH2THkTimq2IjFcfpOk7LApxEfAabGuDrHFKIyTx59FQWtZ3B
	 aREbufL36g+Bv7S72bg/dF3MCddAYU/LCEOtZ1a8c8aQL7w5WtMKRujS13wnUbpXVg
	 BnC0ETE7i9I0JyIM1OaEJW5gVUtHI+6pFvZR4kwC3lwq9VSMA34JePB+kh7vdWVmO1
	 aFwxT9B2mpd1fZJqtMDvnGT0Pxp92iTFGzdtphBiy31pGdkL5w0dTLDH8H8iP5K0eQ
	 G1Tgylcp5wGYA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 17974404C1;
	Sun, 27 Dec 2026 14:08:02 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9AAEDA0F
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:08:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 80A9D4009D
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:08:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ld4yC16rZ8z7 for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 14:07:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 0A5904007B
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::333"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::333; helo=mail-wm1-x333.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=f50KuT/c
Received: from mail-wm1-x333.google.com (mail-wm1-x333.google.com
 [IPv6:2a00:1450:4864:20::333])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0A5904007B
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:07:58 +0000 (UTC)
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4bce42696e3so42702555e9.0
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 06:07:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798380477; x=1798985277;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=RtVDd3Wn1CN1VppKAEOvhDVqMuntwX1a3WotlHTcHLM=;
 b=f50KuT/cpERVrId0Ovt7x++PT4SczzJ+2cBU+bcJ1m3mOe6WYzqM3OoqJ4g/C8N/G+
 cMZ5Uob5cvZTFonlefW1HkGUe5edBKVTJqJf937bU/ytq6HQFe9EKsaUxQ10bGXYV1rk
 0hJOi53IBpV4XA100IREuI1KQfbftmXEm57B0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798380477; x=1798985277;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RtVDd3Wn1CN1VppKAEOvhDVqMuntwX1a3WotlHTcHLM=;
 b=rgyjEI4Lry4spJ6fcq2GECziSVILRapXz0L7Oz9HL2177EnxTyyCJxxtOupM0bmOFe
 0OAVyCRlWJ5MWMaTiPmxz27qTT5xQJsr2N5oRaU/Qgb38j+kiYR1ymrsB82PbW22/QSq
 NNM0JrrPePXypDcPH6u+Jhxau4+2VE77CepFudaojx4K+9LgVrpW/gOuw2eFdwq/oLaq
 ibESvgwgKuznzWqDVVUijDqFOrsaZF+Z/QHR7lL3BhO0nSgAIxveDxBy7yZmZDrWtmim
 sLn1thyuL9ioUvsXvIOhpJVscLFTKNfj/8rt0EXNgAQcdkuRJol26hUiX28QSJhAp9ns
 F5nQ==
X-Gm-Message-State: AB4q+uGNpAHQAEEM+ccXrZC26JHomKD8tyCIpRGVRQVAhZiR/PZjL7Jt
 CLKQF0JXsNQG/3KDJ/o+S0BFdIP+fCG7tySe7x8oJuvYGYLcVF/lglb/hcYYuRuTvDUWNzy36AY
 ZSxID2A4=
X-Gm-Gg: AZFdTZdq/oKYAP2uA+xN7lsNtRDL+7CEGnF5pFddKtbJf3/saQ5AggBGDWk1BecFcJr
 898uQETI3ctpGbHrbhVQRkOdNPxO3Pf80mCo5rUco92oYHjxZXKHsGvaibRQX7OH0t0D41zsGzw
 pEKF5Jk3G88ltOt35EbUQkmsAE+Wq2dZRwOInXduEoq8BrBgCnrCL8nMOYJAdoF+HCjmZJ0u/G2
 qZTTkBCZLAlGaG9Ch7ZOD8zblJWsJX2cX6SpN1gLYbty3PBzfuLyhTp/c8Pd7jMBoyLtxv5vtvI
 Trcg5KmSbA1hD464S9r/CAHfUcBvthpjkiAcVagQtzMRSeRCY6Oqkd9517sANIW1HSQBAHY3VFg
 69QkKedF8ann3AJrc6nh/kEjS+x4sXdlKmmvA9RZMPTt1YFxqyQoJXYQn4kVAfyXy8KgwFxwTkP
 Bx+zFn9TkHjOcjsfuRgNrr7SqIwwy+uEjvFFySsOm5LzzPHPDUor/e4VFouc/BgyDGXxjbmm7P2
 t2Jk3AunZP/mmTbA5rOglha3OYvD1P9sPVM8lBWjfHLcwp8rp3Ekqox26i55x92hA/lW7YhrF6x
 lONhG9DXMsdMCwmoKi1aG+RIXPmtIDGEe5LLudD5gBuq6BHsFprV1qZb/zAaVYzlYOBwEQuT1ce
 xrPECVj6p5YpgjslgxHinZYaYyzbPkoj76YHhU+JSY8evy6nFlGbWwkbYiHT+6op+wvOwgGX0tt
 g=
X-Received: by 2002:a05:600c:8b32:b0:4bc:549a:d69 with SMTP id
 5b1f17b1804b1-4bdcf8958efmr253192315e9.8.1798380476613; 
 Sun, 27 Dec 2026 06:07:56 -0800 (PST)
Received: from panicking.amarulasolutions.com
 (mob-31-26-77-233.net.vodafone.it. [31.26.77.233])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb104a20esm539197095e9.11.2026.12.27.06.07.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 06:07:55 -0800 (PST)
From: Michael Trimarchi <michael@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: linux-amarula@amarulasolutions.com, thomas.petazzoni@bootlin.com,
 giulio.benetti@benettiengineering.com,
 Michael Trimarchi <michael@amarulasolutions.com>
Date: Sun, 27 Dec 2026 15:07:26 +0100
Message-ID: <20261227140751.651369-1-michael@amarulasolutions.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 00/24] sstate-cache: add shared state cache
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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

On a cache miss, the package install output is captured into separate
target, staging, host and images compressed tarballs and published with a
completion manifest. On a later build with the same signature, the manifest
and artifacts are verified, restored, recorded deletions are applied and
embedded paths are relocated when building in another O= directory. The
configure, build and install steps are then skipped.

The implementation also handles:

- external projects, local-site packages and conservative exclusion of
  OVERRIDE_SRCDIR packages and their recursive dependents;
- explicit <pkg>-rebuild, -reconfigure and -reinstall cache bypass;
- Docker builds with host environment signatures and sstate cache sharing
  in utils/docker-run;
- top-level parallel builds with BR2_PER_PACKAGE_DIRECTORIES, including
  per-package directory preparation and serialized images handling.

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

Testing is provided by support/scripts/sstate-cache-test.sh, with unit,
smoke, external and PPD modes covering cold/warm builds, cross-output
relocation, corrupt and missing cache entries, invalidation cascades,
concurrent builds, external trees, overrides and image packages.

Known limitations are documented in the manual: extract and patch still run
on cache hits, OverlayFS capture is optional, override packages bypass the
cache, and the PPD images phase is serialized.

---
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
Michael Trimarchi (24):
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

 Config.in                                     |   39 +
 Makefile                                      |   42 +
 .../arm-trusted-firmware.mk                   |    2 +
 boot/uboot/uboot.mk                           |    2 +
 configs/sstate-cache-test_defconfig           |   18 +
 docs/diagrams/sstate-cache-cache-hit.drawio   |  104 +
 docs/diagrams/sstate-cache-cache-miss.drawio  |  149 ++
 docs/diagrams/sstate-cache-signatures.drawio  |  135 ++
 docs/manual/advanced.adoc                     |    2 +
 docs/manual/sstate-cache-support.adoc         |  387 ++++
 .../website/images/sstate-cache-cache-hit.svg |    3 +
 .../images/sstate-cache-cache-miss.svg        |    3 +
 .../images/sstate-cache-signatures.svg        |    3 +
 linux/linux.mk                                |   10 +
 package/pkg-generic.mk                        |  857 ++++++--
 support/scripts/capture-overlay.sh            |  470 +++++
 support/scripts/compute-hash.sh               |  470 +++++
 support/scripts/sstate-cache-test.sh          | 1721 +++++++++++++++++
 support/scripts/sstate-host-env.sh            |   56 +
 support/scripts/sstate-relocate.py            |  413 ++++
 support/scripts/sstate-relocate.sh            |  340 ++++
 support/scripts/sstate-stats.sh               |  118 ++
 utils/docker-run                              |   54 +
 23 files changed, 5243 insertions(+), 155 deletions(-)
 create mode 100644 configs/sstate-cache-test_defconfig
 create mode 100644 docs/diagrams/sstate-cache-cache-hit.drawio
 create mode 100644 docs/diagrams/sstate-cache-cache-miss.drawio
 create mode 100644 docs/diagrams/sstate-cache-signatures.drawio
 create mode 100644 docs/manual/sstate-cache-support.adoc
 create mode 100644 docs/website/images/sstate-cache-cache-hit.svg
 create mode 100644 docs/website/images/sstate-cache-cache-miss.svg
 create mode 100644 docs/website/images/sstate-cache-signatures.svg
 create mode 100755 support/scripts/capture-overlay.sh
 create mode 100755 support/scripts/compute-hash.sh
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
