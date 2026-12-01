Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB8C6606A32E
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 14:29:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=CQ6BGOyj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n3Z5KfwU
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8679480F43;
	Tue,  1 Dec 2026 14:29:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HTqewMLPC0EG; Tue,  1 Dec 2026 14:29:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 771E580F5E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796135363;
	b=MGWxhy54WuMVK02WLOsGzLNLiKyXnAlfY68i+zPasayF/LZqQvlaL4fbt8gjk01CoO+G
	 Y1MY5uZDITImIzXN2UYk42gzNvWpCqRLYGkOPjM8xNPDZp3zzQ56A1K5elL1pGieLT5Vi
	 jcUv6QQcTkBQJmnmVmxJyJZj2XvTockT5NAdYPokqhuvqWJAPsVzSluGiKlaWN/bvmoCt
	 LD8+rGsbf0Ks0iNGfbl4/HlUEDvr+s3UhKeqXhmJlPZIILihqhW6xBnOsrUfudcPUAzKy
	 VMon5irllKtO0ve0KP//MYDhmHXrqEVvE24PaqICMCYCKxm+3Ku7vW08QWKQgvfS8TA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796135363;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=F4R5cjW92wTB2Yxja/9zJo0E0NhW/tknHQnr2Dl++G0=;
	b=b9z5wd87aHpzADSwczQwspxW4Ey4OiWASxddBgYwbqo8gpP34dETQa7/zHivS4x4Dbbj
	 P0Nd4DSSg74G02LP9I3qsVuPHnzxBHEGKSEqmRX4rSZ960ehvW6fqnD2k/3u3dFWz8yU5
	 r4Osq1T0UN8Q2yMhdsG3P4OUtx9KPAA0q8J+7yndPj/vzlfKdIBDGAQ5KhOyHHO0AkG0Y
	 dQiRoC0PBLSyEi/P/F0Ygn3moJRzr+b3rr59XtniOXgJXBlUcOkLlAQfFe0O8aIGZOJqe
	 rkTJKf+Rx0UaVcZvf0Kx4uNnHh+0VQLVijNqlpEZ4/p4oCEoKl+FEvJ96dFkasVI4Ug==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n3Z5KfwU;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796135363;
	bh=F4R5cjW92wTB2Yxja/9zJo0E0NhW/tknHQnr2Dl++G0=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=CQ6BGOyjUDkj+YRELA27NpytV4G1aHgeR7fE5tHinZ7ljKfFMqutoTwiyZ38UwJg3
	 ze98bGN8NWV3vCIdgK6IFY8ax/zxXAjQWAZWmQhPNGvA3wUxxrwijy+gtdphQBsX0d
	 4sb6gpV6SufxtJGo5/npX/99j/1vyd6ii620GAzJ4lwQZfOl8auSO3nXcYlTj3+w75
	 wWxAlKv8ZdVp/rTInmFtnayGS1VLIQ4OHy8ZFL+m5r7y3AgC84w0Z0TFiJeNVNluWk
	 Py8/7egRXTlnN/7UEDDc7+6n8YSbnO9Q7hhALUaYFxRl+2GTzOa0jEH6QUyugCvtkw
	 9H3KSZTfZhKyA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 771E580F5E;
	Tue,  1 Dec 2026 14:29:23 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8E956373
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:29:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7426580F5E
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:29:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tyOSMExTdgkG for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 14:29:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5DC2380F42
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::134"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::134; helo=mail-lf1-x134.google.com;
 envelope-from=roykollensvendsen@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=n3Z5KfwU
Received: from mail-lf1-x134.google.com (mail-lf1-x134.google.com
 [IPv6:2a00:1450:4864:20::134])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5DC2380F42
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:29:20 +0000 (UTC)
Received: by mail-lf1-x134.google.com with SMTP id
 2adb3069b0e04-5c3683264fcso356710e87.2
 for <buildroot@buildroot.org>; Tue, 01 Dec 2026 06:29:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796135359; x=1796740159; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=WGxgulIE6R6GAbsNTdjXUFWGgcftMKIhQBShXTK3Pdk=;
 b=n3Z5KfwU/QfC8YDYUT1jMKMekfEwwAHM7iWr9OosZolUQIbPlzHDwPEfExKMY/51ou
 ELjSK2T4SikqvPAdBUrB9xkVB/SS4DCsGr4RDKVIqvj07yu39w80Ik98BhXfWqPEesLy
 ltdnwaL2FCT6UlKFFyXplJwnEGJMAshT9uhBPvv8WUaIX/DAWm02mTv8tpT4lx7CQeFH
 lWHrbpsJSAgwz8YkvvNj2xQ7460+R5ewGMqZc6v92mb7OCoH42eOoN9Ss+dNUEYJSdcN
 r2oKxVR/hPmUrwJIyn5wsB05COGS2APAmzZ9+CeeaHeW8bxqbwN3esEJ9LwWTVgSzBzI
 uy5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796135359; x=1796740159;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WGxgulIE6R6GAbsNTdjXUFWGgcftMKIhQBShXTK3Pdk=;
 b=NaoHlud28kfqmQPZ6n1A1ANnS12K1PTtWJEMeTYdWTRyTas5HByb64Y3lqCe5EtyoO
 b2S0uOaKLfbnQ3XdGnHWiqMGNYx07awgg4m5XNfD43NmGmaO01GLLHvJmDolH8QcCXC/
 mCb70Tbr7tXCcMlsdDXGYrDVTKbDratUssZR8xVnGiN5J2a1oue98Afgg4ovGRnXHdQt
 G3qTKtVDro0oinTV4l67cL25m9jmECir2paJkddIutMWme/5/JlI4neGi80xnrKh1t2Z
 e4dSspAeWi8uS9Oj088FeyWvHDTSIDGTqVyxwulIacwjFi8mAIMJ+QRFpFK168DbnTBI
 hXNg==
X-Gm-Message-State: APuU4Z+LSNSh6aP4VxOGZ+ffhZUVEN0LyAuHQjgUfM/F8oiir+YrLBra
 05vD8BhWrewH2uNpBrcOtV5vJjal7x5KuvErDBzeuk6U+IzUzVWopKZSmsqvTQ==
X-Gm-Gg: AZFdTZdFXLwMolFyAXN0kRgX4dnjQkMdd3qdDsICuNkkhcywG1/idCCgxIVWTGB6dlE
 JjMA3wo0ctDOidAOx4w/nUFKNrUIKy4RCP0kazkuidN8yPZKfo9ScURpjLVYAzCczWpn3oEPDfm
 DjMsNSTSswnB0dIK27a9hLre71uUAw3XuuSrw2ABfYuRpRbgUuvyp/5YQPacLa6pTciuQCSw8/f
 QMGTwYtzmRCs/vOsXc2G8ec87wiemdjK8JzM22okaMWp8hGcjQK7XmxuPhZd2GwUbjNYsFZLwuO
 XRcyMa7mov4J3K+9qsfsm4KHWWiIZl5CEF8T2zAXlmaOsbo5GNJyD3RhFVUUsdOyLHCe94eseWv
 Mj4q0+JoDwnAq6yA11YO6iMeQRyyL2gqK0EH/nVhImVMw4USzwXDzTEkJMut1dQzBp/E9ZfAeK0
 +Vt4XLeXZ53Vks4QO6xRkzb8dgyFeG2vMhfGrqf4chzaMw/2M6aDh/7AwsUQA7VYrt7d9cuh3t7
 0iITxiK3BU/jDEyw9ajrEzCxTK0X8pXCZi6+n+L2QypreCIHdKke74uUnLs52Lwu6wiZs78rb3k
 EwmEt6Pj4kK8g7d0Er89ZFDhpJ+2mQdPOVemYH4v94NJHSbTubhX6Z3iqwK5hgszicVOTp/SciF
 gETPJRlds6jmjH1tjdf30d1L8lNGABtikb5+Rly7qdG60qIzHQNAUlDGy6gT6L5AbiA4YR3tsRJ
 41/EmHfXxo3CgQVBQQH0GQm5+giiDmi358iqA1sCGgEgd5fNS7jouvf+gd8PafFpMFnY4e
X-Received: by 2002:a05:6512:110d:b0:5bb:7923:207e with SMTP id
 2adb3069b0e04-5c1bc872e4bmr12104358e87.52.1796135358614; 
 Tue, 01 Dec 2026 06:29:18 -0800 (PST)
Received: from precision7530-arch-roy.taild6993c.ts.net
 (12.79-161-109.customer.lyse.net. [79.161.109.12])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c1bd07b242sm8858630e87.79.2026.12.01.06.29.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 06:29:18 -0800 (PST)
From: Roy Kollen Svendsen <roykollensvendsen@gmail.com>
To: buildroot@buildroot.org
Date: Tue,  1 Dec 2026 15:29:01 +0100
Message-ID: <20261201142915.577012-1-roykollensvendsen@gmail.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v4 0/7] package/qt6: bump version to 6.12.1,
 plus fixes
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Zoltan Gyarmati <mr.zoltan.gyarmati@gmail.com>,
 Christian Hitz <christian@klarinett.li>, Bernd Kuhls <bernd@kuhls.net>,
 Roy Kollen Svendsen <roykollensvendsen@gmail.com>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Baxiche Su <baxiche@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series bumps Qt6 to 6.12.1 and fixes four latent package issues, and
extends the Qt6 runtime-test coverage.

Changes in v4:
- Move the acknowledgment of Thomas Petazzoni's review input into the
  per-patch revision changelog (below the --- separator, with "(suggested by
  Thomas Petazzoni)" on the relevant bullets), per the buildroot patch
  revision changelog convention. No functional change.

Changes in v3 (per Thomas Petazzoni's review):
- Added a Fixes: tag pointing to the commit that introduced each issue
  (qt6positioning, qt6multimedia, qt6quick3d x2, qt6opcua), so the LTS
  branch maintainers can decide on backports.
- Folded the BR2_HOST_CMAKE_AT_LEAST_3_25 select into the 6.12.1 bump
  (it is a prerequisite of the bump, not an independent fix) and dropped
  the explanatory comment on the select line.
- Series is now 7 patches.

Changes in v2:
- Added 2 patches from Angelo Compagnucci's series (sent 2026-11-22):
  qt6positioning selects network for QML, and Qt6 now selects
  BR2_HOST_CMAKE_AT_LEAST_3_25 (Qt 6.12 requires CMake >= 3.25). They are
  re-sent here in his name, with his Signed-off-by and mine.
- qt6multimedia / qt6languageserver license metadata resolved against
  current master (it already carried the newer, more complete license
  lists). The bumped tarball hashes were validated with
  `make <pkg>-source` against the 6.12.1 tarballs.

Note for reviewers: patch 6/7 bumps to 6.12.1, which supersedes Angelo
Compagnucci's pending security bump to 6.12.0 (6.12.1 is a patch release
built on 6.12.0 and includes its security fixes).

Testing: Qt 6.12.1 built and ran on both product panels (mxxf1 armv7 and
ex7xxm aarch64; hmi-service + weston up), plus a test-pkg matrix across
bootlin toolchains including qt6quick3d on aarch64-glibc.

Angelo Compagnucci (1):
  package/qt6/qt6positioning: select network for QML

Roy Kollen Svendsen (6):
  package/qt6/qt6multimedia: select qt6base-concurrent
  package/qt6/qt6quick3d: fix host build
  package/qt6/qt6quick3d: select qt6base-concurrent
  package/qt6/qt6opcua: add host dependencies
  package/qt6: bump version to 6.12.1
  support/testing: add Qt6 runtime tests

 package/qt6/Config.in                         |   1 +
 package/qt6/qt6.mk                            |   4 +-
 package/qt6/qt6base/qt6base.hash              |   4 +-
 package/qt6/qt6charts/qt6charts.hash          |   4 +-
 package/qt6/qt6coap/qt6coap.hash              |   2 +-
 .../qt6/qt6core5compat/qt6core5compat.hash    |   4 +-
 .../qt6/qt6declarative/qt6declarative.hash    |   4 +-
 package/qt6/qt6graphs/qt6graphs.hash          |   4 +-
 package/qt6/qt6grpc/qt6grpc.hash              |   4 +-
 .../qt6languageserver/qt6languageserver.hash  |   4 +-
 .../qt6languageserver/qt6languageserver.mk    |   4 +-
 package/qt6/qt6mqtt/qt6mqtt.hash              |   2 +-
 package/qt6/qt6multimedia/Config.in           |   5 +-
 package/qt6/qt6multimedia/qt6multimedia.hash  |   4 +-
 package/qt6/qt6opcua/qt6opcua.hash            |   2 +-
 package/qt6/qt6opcua/qt6opcua.mk              |   3 +
 package/qt6/qt6positioning/Config.in          |   2 +
 .../qt6/qt6positioning/qt6positioning.hash    |   4 +-
 package/qt6/qt6quick3d/Config.in              |   1 +
 package/qt6/qt6quick3d/qt6quick3d.hash        |   6 +-
 package/qt6/qt6quick3d/qt6quick3d.mk          |  10 ++
 .../qt6quicktimeline/qt6quicktimeline.hash    |   4 +-
 package/qt6/qt6scxml/qt6scxml.hash            |   4 +-
 package/qt6/qt6serialbus/qt6serialbus.hash    |   4 +-
 package/qt6/qt6serialport/qt6serialport.hash  |   4 +-
 .../qt6/qt6shadertools/qt6shadertools.hash    |   4 +-
 package/qt6/qt6svg/qt6svg.hash                |   4 +-
 package/qt6/qt6tools/qt6tools.hash            |   4 +-
 .../qt6virtualkeyboard.hash                   |   4 +-
 package/qt6/qt6wayland/qt6wayland.hash        |   5 +-
 package/qt6/qt6wayland/qt6wayland.mk          |   2 +-
 package/qt6/qt6websockets/qt6websockets.hash  |   4 +-
 .../tests/package/br2-external/qt6/Config.in  |   1 +
 .../package/br2-external/qt6/external.desc    |   1 +
 .../package/br2-external/qt6/external.mk      |   1 +
 .../qt6/package/qt6-testapp/CMakeLists.txt    |  17 +++
 .../qt6/package/qt6-testapp/Config.in         |  16 +++
 .../qt6/package/qt6-testapp/main-gui.cpp      |  21 ++++
 .../qt6/package/qt6-testapp/main.cpp          |  11 ++
 .../qt6/package/qt6-testapp/qt6-testapp.mk    |  20 ++++
 support/testing/tests/package/test_qt6base.py | 111 ++++++++++++++++++
 41 files changed, 269 insertions(+), 51 deletions(-)
 create mode 100644 support/testing/tests/package/br2-external/qt6/Config.in
 create mode 100644 support/testing/tests/package/br2-external/qt6/external.desc
 create mode 100644 support/testing/tests/package/br2-external/qt6/external.mk
 create mode 100644 support/testing/tests/package/br2-external/qt6/package/qt6-testapp/CMakeLists.txt
 create mode 100644 support/testing/tests/package/br2-external/qt6/package/qt6-testapp/Config.in
 create mode 100644 support/testing/tests/package/br2-external/qt6/package/qt6-testapp/main-gui.cpp
 create mode 100644 support/testing/tests/package/br2-external/qt6/package/qt6-testapp/main.cpp
 create mode 100644 support/testing/tests/package/br2-external/qt6/package/qt6-testapp/qt6-testapp.mk
 create mode 100644 support/testing/tests/package/test_qt6base.py

-- 
2.55.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
