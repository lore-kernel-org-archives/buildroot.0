Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1BDC606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 17:34:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=EiRUUUD9;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=KEzh6Gkr
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C277B80DCE;
	Fri, 25 Dec 2026 17:34:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xB3ryeIJH8CQ; Fri, 25 Dec 2026 17:34:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 7AAC080DA8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798220059;
	b=QrNUm/JgK0TraWNPSEelTSdYUhLQO2JN5kCBDu0Qmdr2hybebSmOONcBAMmGObtk0BjW
	 Bw/8ZebPXtPKY4KFFMcRViOJ0M+6Zf7dj9gm5E4ds5w5+YwOUg4tY33kv2hwYlox15c5x
	 cLUxWi+VcX5Z6lyjDwCkL0lBp/blO2sp0yHko8QLeEvyieyxY/9HNuSizZ4KuK3MqXVOU
	 9dLiyfcRcvgFcPX53gisTOErkp9n0LZtxw4KBL33xg+IRocK+Z70KWyz7t6K/pTuqgpXK
	 pJ3WkyJ272PsSld7Yun+v3dF+eAl1KkoQNTsGnlAOKRd5xkuWRaXqbsLiEozIWGGdag==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798220059;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=SkByovKh+qJ6+wWQn9qffsbx23KuqSAMv7XV7GTGrbo=;
	b=U5UtxaAdnHVNXfjqXi6+2PRbYOf03ckr2z4Df9jVUIRzmiWQtZvruBAPtjeih5u2GZ9V
	 6bhHRHy1ufv/uVdRAs/AnvNr+Vpg/bsD6wbqY9Y/ZQmenH+S4w4wg8/lYuKgGTpDL2AhK
	 ouuzXalrQQVPPcDCHELR+KM6gBMEw4Dzv3U4XNTPHWhJmS3LiRT+Jwnq06pxC+FmI9Pe6
	 5OX4yhNMZrt5F6qmF8hgqQkGQLhUvdOIQ5/EkLsmjtuHYZeNjO3tpixNqCATbLo591AiB
	 yTfwNwqQnfJa91m0QLcdVQraz09D35yZRKxNCcDJgVB8uzDWJ4UX9H5ORyVkfQfh05w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798220059;
	bh=SkByovKh+qJ6+wWQn9qffsbx23KuqSAMv7XV7GTGrbo=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=EiRUUUD9kQt7EPDIzWXU7UG+azqIKdeDLwPj9zu/ptXpeCaCXrDMyCXhOY/ZCELKq
	 aQPJ7FG9lKjSeGkwmIT6iqcAXHr9MAHAbRrgNyLgDMfeut+7Y0UZGJPFRXxufN06FJ
	 xg1PM6GK1YyBc7p828S7u1Flfm6tmzs7WmGLzAqFnJWezvTNHYsGE2rJLJ9M1Vm9kL
	 Zgc0dSRiC7D5ps0cgtTqmIKGGOzEPNyRy13HdYwJtmz0FwdkehPMaQSJsaFsiR5Rd6
	 NLJ2LeNUOjFLvQXj4Mvu/mz0ymK184kISx+AQOCS624unwaIkX4Rue7AwgJPejAef9
	 FvfVSeWmF953Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7AAC080DA8;
	Fri, 25 Dec 2026 17:34:19 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 55AB1345
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 17:34:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 479D6400FB
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 17:34:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dk7kC1gCUNd7 for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 17:34:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org EF3BB40068
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::329"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::329; helo=mail-wm1-x329.google.com;
 envelope-from=michael@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=amarulasolutions.com header.i=@amarulasolutions.com
 header.a=rsa-sha256 header.s=google header.b=KEzh6Gkr
Received: from mail-wm1-x329.google.com (mail-wm1-x329.google.com
 [IPv6:2a00:1450:4864:20::329])
 by smtp2.osuosl.org (Postfix) with ESMTPS id EF3BB40068
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 17:34:16 +0000 (UTC)
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4bd8d604435so33073825e9.3
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 09:34:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1798220054; x=1798824854;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=pUBkFC1L2H4cLmqHOZwd7WqUspdG2r2i45BSEzWPn/c=;
 b=KEzh6GkregR6SI/JuOflqTcFi3z3yM/bLxpgiLh68BgFZ/h9Sa9F298iKwtBHqL8H1
 Yg3k/3xdsFxRabF2k4ywEssOBaLX94lYSlghJSSPQ7J+x01T7Q+n4popRIzUFbD+l/JC
 JxuZCfIN23aFcuDkCBPXmmy8AoZdmyif/2+ag=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798220054; x=1798824854;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pUBkFC1L2H4cLmqHOZwd7WqUspdG2r2i45BSEzWPn/c=;
 b=tYB9YOpupCk7XmFw3kXir50D1aCieXB86McTRt8hFQ5CsH4+wNrsuF/8sZufj3wWky
 sReO5/YV6dUkh9qDQD9ShMa6gtbb2MZRhq1O0INTsCyQ53e99ImTaR+HMTu/sOF8L1CX
 oW+7Ob+tHPUy6fD12wV2OtghkK1AORn9VavtdmusO4ghetCj8njbx7+rQq4/Ly6X8qK0
 n/ckb6eEEsmxLTGXpU6QLGP/kUDHndW4lRZAExVMFORuNa29T59uKb0SBnNO1/J7dv/d
 KrhqQtEsvQdNtr750OfZW+GWCiDbJmzo5Bw1mwdRvth//YJShWUQewKt1GJZGoDVnPY0
 jP8w==
X-Gm-Message-State: AB4q+uFDMpEHHGL1b0zEyezfcNouUbJopU8r3vwVwoylHNXuqLFufsdS
 S1AdekYqA2yJSegr75BLXR96tQwmgSCQm8LZHBID3oLh3Kn1+5Nxwlx2WdI9KovvX0ZpzmV2On7
 eVKxVoDg=
X-Gm-Gg: AZFdTZf4cDEkD/J8xfl3c8yYYAxjJ16jTIMGwoUfN7kmrwCS2TgWJWASgCt7kVjglHB
 712TZ/WDKmpDEeoUv4Yo2zEPdLRcCKrGIeOhwFKgQKzl2kxNDEnPMcHznu4ogWUTjY+CvilW6Dl
 usdVQfXARns3JKoxk0Y4UxdSYmLuj01+/E23NvV4I0HNAINdw78aogIvm3ncFDI8jSsT6vm1C6B
 b2Uwq8XfJfGo1NQZAJM/Xiu/OhyL3WZyOY4taC7fyQgFqWGI1XL5g9Ud7YT5d8W1XGJ8ieT0yfn
 IBaQbeN7dQTGiJ3Jv04bO4xy9ovBzw61zHijTJTl/yRDoDWs+aJhkkEDl8e7/bcytH3mNBVBqPz
 OVc2u49/dUw+H7fxqpS4bhqPTYitj+M8isFNExnn5Citk4wnC87Zxtv6Z9a3fzIwWnpWs5TIVfL
 cSB999wWOUr5JDu0AdCjL/r2xahik1XKO7LV8FKRccDQ7zm5+v7LPd+3ci35hmx4V5O0Q7zPOLT
 qkAmAqrwq82J45VvfH5AMSYUPePjT85KNtzO2kDk3o6cunuUqAbqsHQVtkCiBBBe/b1oGLcoww0
 LD0YUchtwvOq1MMmw3fsSFrnoBL6PhXB84Lq/Cc3Z9yCQWeBDZ677kTPoGhoeHMT/g84/ODXtgI
 1Y4lNZBdWWWiAixZ2zB10tUdDMWLUodZnkkYZiMzBaiHZwzAQHlmRfC2+IfqfiTAntnqH8QXy
X-Received: by 2002:a05:600d:2:b0:4bd:d38b:41f5 with SMTP id
 5b1f17b1804b1-4bdd38b44c4mr142811295e9.35.1798220053860; 
 Fri, 25 Dec 2026 09:34:13 -0800 (PST)
Received: from panicking.amarulasolutions.com
 (mob-31-26-99-80.net.vodafone.it. [31.26.99.80])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdcc57fe06sm332784635e9.1.2026.12.25.09.34.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 09:34:13 -0800 (PST)
From: Michael Trimarchi <michael@amarulasolutions.com>
To: buildroot@buildroot.org
Cc: linux-amarula@amarulasolutions.com, thomas.petazzoni@bootlin.com,
 Michael Trimarchi <michael@amarulasolutions.com>
Date: Fri, 25 Dec 2026 18:33:45 +0100
Message-ID: <20261225173408.3993363-1-michael@amarulasolutions.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 00/22] sstate-cache: add shared state cache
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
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

Testing is provided by support/scripts/sstate-cache-test.sh, with unit,
smoke, external and PPD modes covering cold/warm builds, cross-output
relocation, corrupt and missing cache entries, invalidation cascades,
concurrent builds, external trees, overrides and image packages.

Known limitations are documented in the manual: extract and patch still run
on cache hits, OverlayFS capture is optional, override packages bypass the
cache, and the PPD images phase is serialized.

Michael Trimarchi (22):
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

 Config.in                                     |   39 +
 Makefile                                      |   34 +
 .../arm-trusted-firmware.mk                   |    2 +
 boot/uboot/uboot.mk                           |    2 +
 configs/sstate-cache-test_defconfig           |   18 +
 docs/diagrams/sstate-cache-cache-hit.drawio   |  104 ++
 docs/diagrams/sstate-cache-cache-miss.drawio  |  149 ++
 docs/diagrams/sstate-cache-signatures.drawio  |  135 ++
 docs/manual/advanced.adoc                     |    2 +
 docs/manual/sstate-cache-support.adoc         |  344 ++++
 .../website/images/sstate-cache-cache-hit.svg |    3 +
 .../images/sstate-cache-cache-miss.svg        |    3 +
 .../images/sstate-cache-signatures.svg        |    3 +
 linux/linux.mk                                |   10 +
 package/pkg-generic.mk                        |  850 +++++++--
 support/scripts/capture-overlay.sh            |  470 +++++
 support/scripts/compute-hash.sh               |  469 +++++
 support/scripts/sstate-cache-test.sh          | 1624 +++++++++++++++++
 support/scripts/sstate-host-env.sh            |   56 +
 support/scripts/sstate-relocate.sh            |  323 ++++
 utils/docker-run                              |   54 +
 21 files changed, 4539 insertions(+), 155 deletions(-)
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
 create mode 100755 support/scripts/sstate-relocate.sh

-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
