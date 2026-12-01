Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A2CC606A320
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 14:13:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=oJFEfHo7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G7jspgla
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1AF8140697;
	Tue,  1 Dec 2026 14:13:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id d5wcXjEM-oqg; Tue,  1 Dec 2026 14:13:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 14BFA406D2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796134436;
	b=Z02IL9gf2YQxLAcaUm6YO0IG1eDddILD/NkzvcPxcuq+QCjpgXbKwTN6DEUo6QCUUIT9
	 lX+AR6/vl5H9MAz9RDvxVHAxm/v9AOoufiLyb9W28ZHO4zt9wxf6nA0SfZQgzewrRCmHp
	 Tbtcs5w8Wsrva2muDJO9BO9BOU+m2d/uVf9xEmfA/eEv+AaxQCVPFJ/UllB9FXQmVjDL+
	 FDTs+Jnz/ZXxkbmcu0Op4hFmb4Okyb3LigNwFjbWil2fqQ3GC+MP3pf0iSRvJNtnvmjdr
	 ZdJv+zaJbSGkqDGyQtrB395Li2EM6fuXJIQ4YW6B7X12uU/fE5IUj9QGNQoyVoT1YsA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796134436;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=685PrHnqjytSUALY6nVOUGOiLO8CFqwdTIlahrBqSkk=;
	b=FTzc11+XIIWBgyV02WtYTlG1xc2zwejnT047ZBQaGAwm5HKg+0oLn7kJ9KfZk1E+0hBk
	 m5GELtx1SgXb6l85dQ76TnwK2qb9pvcllNBl/PvEs0ZmNsN80Y+hJSF1Y339mjtBzmtST
	 IlWv9aC2hcBNff1njLQ0zVPWanV4dYmmEA2jHhOErifA7lfMsGhlQAp1lIEyxaR3qAYDV
	 zbK7vCCr9/Oke1qOMKhcZsvuvCnmYAAtj/PoO6TR6zxrni9/SEUUtb8yb/iDBqDonpyai
	 ck/oqc6eiea9vMLUfB1IQPZsdw3Ys7CNjRtzH8eBld15V84ODuG8k83V4iUySCGEu0w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796134436;
	bh=685PrHnqjytSUALY6nVOUGOiLO8CFqwdTIlahrBqSkk=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=oJFEfHo7IL0Du9O2/rMjBTmKFMf0f7dW14FaGhKMJke1jb90W5mqZStSQMURL82r1
	 Hu9RhW1K8fqQSXqow6MTl/tenvmDXE7oXSqAPLz0TSTSypv8OAygiXzkFQtbvBzHgJ
	 0G2K6zm25r0VmoX43EYlWEB0hXU91xphVaHpzEPxC8x8sbfcRee7SNUegi9QM2MI+g
	 F8mdEwJcVwqSjhktjb2e79R1ScIxjEbu64Es7WuDCTutHsfxLsucFCINmlOw68eSb4
	 lNH6HsCi2Q0aPGFxV7wIaM5gjBOdKQ8vHXvc8eMsJduNFdbk08ZSO08Xlbv/yRKgEX
	 vvATN9m4eAYyw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 14BFA406D2;
	Tue,  1 Dec 2026 14:13:56 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 216A6325
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:13:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0F62C80C4E
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:13:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5_BV_TrasQNM for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 14:13:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DA15D80BCD
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::234"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::234; helo=mail-lj1-x234.google.com;
 envelope-from=roykollensvendsen@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=G7jspgla
Received: from mail-lj1-x234.google.com (mail-lj1-x234.google.com
 [IPv6:2a00:1450:4864:20::234])
 by smtp1.osuosl.org (Postfix) with ESMTPS id DA15D80BCD
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:13:52 +0000 (UTC)
Received: by mail-lj1-x234.google.com with SMTP id
 38308e7fff4ca-3ae1fd4252fso117501101fa.0
 for <buildroot@buildroot.org>; Tue, 01 Dec 2026 06:13:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796134430; x=1796739230; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=M2NwxUvKt9GRvYOcc23Ox/aC9i86LJCHaXq54AQrO6Q=;
 b=G7jspglaWlB+RaNhbha6eHKEeaw8naw86vMGVqiuF50V1cziKyaYSh4VpuYXh2a2Me
 aHjOY+2M7BCqBRk4f6YXHd43kIHjRs6tA4QT5RbYOiFR378Zx3vFb2/WVwXLBtTmHBzx
 WqjxRz4OX90SPXcTiPcO/sx7/fhemVCQJw542TZwOm/+yJYNNwv06x9xF8OdXUmPsu9m
 SkmJ0KcziL+uHke1vqoTo1Pg88EQ83cOEJ9PeFysQqY3JPjN9QIFGcPwxIGd8YqjLUX7
 ZXJekOaRU79EDaFBHG267/FscPbGe3KgpdjOLwNGeC+KBy6l5h1QOHWmninURMPP01/I
 NpXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796134430; x=1796739230;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=M2NwxUvKt9GRvYOcc23Ox/aC9i86LJCHaXq54AQrO6Q=;
 b=z9qQR+Ls681QaQEDc7roynQtOgQmNI3xYQiAb40Tqg9OPcSFSNjlINWjs4nihHEh8d
 2WQ9y5t6oAg0/Lim4Rq4IucYwb9hclA2qjfQS/y6RDJS5opzdlqp9B55ioaSW7kErSy1
 lNKyvUImCXd6af/7mpubJUVy92YT/eyOxCTTeoKQi5U7v+SVMOVWMv+YSi/LMI5eyQWw
 qwmH5HYnYHABXwX+rfNstM35qqhgSS3Zw6QMDdtLSpGjdNvPTTkfw6qmNXkZBkeR0orb
 AARJaCxuvJ6MK7XoLd+z2zkyMkjbpMDrxivEBmuM933zTT92aLMdxkB+79iqVkoYNU8q
 sT6g==
X-Gm-Message-State: APuU4Z8vjD3htO0Fjh1y8yxt97LZAEGqZM0f3AwMWBr+oSGFrjy/P09c
 PwSJyEZZg2mUhPyXoCq+7xpP17RktUireKBxFxFoPH8THHyk7vQjwAMazksxrw==
X-Gm-Gg: AZFdTZf6Gd/wKLRVOFMil3wrWLfd50eClf/EJ7MN8Utw0r3Eg6f3LJNnt6xGX7ZejUp
 5Kmkubf3gidneTRPXd3oSdm+5zwNNp/Xfo08gThxr+CXekD9mVmhw4YqdS/OVZa6aO4uS7E7AFz
 gs/tWJga6Zf6ToJu0tMeb90qG9YabKGxu+GlZ2N05rfNtbvRo4C+9PH5v0GuypkTPZLLabRPaDO
 y145xQijGDrezpcUfmqBpBX6S20jNs7N93wl5w288HlmjCwVPt5o/UBtQxbnP5H1ciVtVxxKuiR
 Z68cphd/1yxRYKivlplsVNJhnp7nVysTHtTLNZli1JNJ3CsMHsCLQvmqqTPI0tWM0l3qtd9ls31
 W+n4exLY9ZUt5Wad9yT2WOSGeVahaf8t8mgK/hN8Wy6MpphIWWtsYbjPpTliQiOgnhYkSNMBVUy
 rUX0HKYfa5hXpsMQXwQD1NXxQADl02eCuewIlKMsB9v/dFst8SeCpJWv8RhfAtLUwIM390SL5fw
 Lf+sj07sysKMvM/W7jbc9IgA0dHWfMd/4XRLKfewLsqEKBdJ9DRktWX5pBj3X3nqYI5pmRwybVy
 AxstQ5gIKFYzTuyAQmJ1TmnaFkXBQhEBWZCwjoYfhwKfMlrOx42vwVWv0ur0G326f0FvlHepuIb
 Oewyn6Pk+sp0pF6Y5LS5RYz1J3oPc7Zvh7ToDbRAoUFLO8MgWr3rGUiF08W9kV5XGTDvbszVrbT
 0euftp+xqmpX7MUFUNfQpabyKkcV3SvMmWznjBQKml9n3jq2Q=
X-Received: by 2002:a05:6512:23aa:b0:5c0:a57:1d3b with SMTP id
 2adb3069b0e04-5c1bc84fcffmr10263572e87.43.1796134429971; 
 Tue, 01 Dec 2026 06:13:49 -0800 (PST)
Received: from precision7530-arch-roy.taild6993c.ts.net
 (12.79-161-109.customer.lyse.net. [79.161.109.12])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c1bd017803sm8833069e87.38.2026.12.01.06.13.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 06:13:49 -0800 (PST)
From: Roy Kollen Svendsen <roykollensvendsen@gmail.com>
To: buildroot@buildroot.org
Date: Tue,  1 Dec 2026 15:13:31 +0100
Message-ID: <20261201141345.546588-1-roykollensvendsen@gmail.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v3 0/7] package/qt6: bump version to 6.12.1,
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
extends the Qt6 runtime-test coverage. v3 addresses review comments from
Thomas Petazzoni.

Changes in v2:
- Added 2 patches from Angelo Compagnucci's series (sent 2026-11-22):
  qt6positioning selects network for QML, and Qt6 now selects
  BR2_HOST_CMAKE_AT_LEAST_3_25 (Qt 6.12 requires CMake >= 3.25). They are
  re-sent here in his name, with his Signed-off-by and mine.
- qt6multimedia / qt6languageserver license metadata resolved against
  current master (it already carried the newer, more complete license
  lists). The bumped tarball hashes were validated with
  `make <pkg>-source` against the 6.12.1 tarballs.

Changes in v3 (per Thomas Petazzoni's review):
- Added a Fixes: tag pointing to the commit that introduced each issue
  (qt6positioning, qt6multimedia, qt6quick3d x2, qt6opcua), so the LTS
  branch maintainers can decide on backports.
- Folded the BR2_HOST_CMAKE_AT_LEAST_3_25 select into the 6.12.1 bump
  (it is a prerequisite of the bump, not an independent fix) and dropped
  the explanatory comment on the select line.
- Series is now 7 patches.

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
