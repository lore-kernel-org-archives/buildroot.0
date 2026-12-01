Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14E3D606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 13:07:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=VzBr+83r;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VleDc28K
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D5AB880E87;
	Tue,  1 Dec 2026 13:07:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rO2zmZMVf8tV; Tue,  1 Dec 2026 13:07:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CB9B480F80
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796130454;
	b=pEk8caoQIx0HslOvCszDc6JlJFHIuHXu+o674/dk221jQIypoN8OMQmy+A5YLg2BB0Gb
	 vyLMyGJ8ggtZpyZUcbCG/kNTWNTH4ZlRNVErzuSvuzBMh8osRwZV//ax2vQ956tsfVGLU
	 3ACmhzdNvAn1UaxxYbawZi3bAgbe2RpnGy7H1AdE/VeEu8u5500Se2ZDpmqs3mR0/EEkL
	 noTR29V1S0rgJEZWf0c1BZRkve52Jk8o1ecIV3iD1buXenXKMIKZ+RpqZ/GUhsZJICN+D
	 TdpgN6RAsMcRviHAMvzdgq3p4q+/kWQ6qFBr9ZL7pQTiChMZadDxhQOijiV0m4X1vuQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796130454;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=1t+K5oca4LWfrF3EMTmkfIjkaqxjYt0tz/R6dkeeB10=;
	b=X74jZHdPmxeX6V9zCpfxpoLBS+UUT2/QhejJzB0bThiqX6P90+jQzOodffdMtBhShQq9
	 urlgyNKSwz07HxZHrDMmD52KSGRzr58guEi7Rp5R/l2Oa5S2NzYgGSkRBXydMz2WQp68u
	 R/IDl2e8BYDunPR8N1a5E3N5jMVzWI8FPjbHI5Xr+YGfH8TLNrSpMosGnRvbLLL1BMubX
	 knoW5lm4N2r/0R9tqk52xgPJnTIra0XbkFulaS21jVKRtJ4oomwR0+zE/OaqDpN8utvUf
	 3sAU9R47egvRPq1MJo7DIKUZ9u3igN3l3e/lHzW5eaErKIn/DDny2MVvuJl9P3WAh4A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796130454;
	bh=1t+K5oca4LWfrF3EMTmkfIjkaqxjYt0tz/R6dkeeB10=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=VzBr+83rLQVyvpEb7hU+ZSnDolm72m7/iZmvuyk/kVQaiBohWmNYy82Pga1FxxtQA
	 wuywQi/TXX+IW7c7KO1e583QuV1hr8lMhzq82OSv6tUBlmGRQvfRU3r23LzzoElxhc
	 WSmGkHLM+Hu0zMfvio5zDxFifZTJQvhDbEPV3rVwbr/beqA8lHTaHJL07DB80iPScG
	 3XK/pQwZUpjWAeDpOCwkia96a6j2ehkkPQH3Y+936yV8lAuCDs8gJUow2lc+Q8ifzK
	 dcTeGNcm3Qb4Lh4tX6kHHl674VVqrDdjLjH3esX9fIztc+hNdmV4nWnzhdVD+iuf9j
	 HcMeCwxCjeqog==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CB9B480F80;
	Tue,  1 Dec 2026 13:07:34 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 16813373
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 13:07:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id F139140557
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 13:07:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lixwKmeAfOs2 for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 13:07:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BFED6404F9
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::133"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::133; helo=mail-lf1-x133.google.com;
 envelope-from=roykollensvendsen@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=VleDc28K
Received: from mail-lf1-x133.google.com (mail-lf1-x133.google.com
 [IPv6:2a00:1450:4864:20::133])
 by smtp4.osuosl.org (Postfix) with ESMTPS id BFED6404F9
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 13:07:32 +0000 (UTC)
Received: by mail-lf1-x133.google.com with SMTP id
 2adb3069b0e04-5c0a520df2eso11237959e87.0
 for <buildroot@buildroot.org>; Tue, 01 Dec 2026 05:07:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796130450; x=1796735250; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=SNUX3el9aDfo1ec0o2zBEJbhVbBVwWbBww4bNDxQ7eY=;
 b=VleDc28KBid5GR5kWXHVJsIiXgPV1OGAv9zeeAHSKknRbKCz7gFXNwu9jGp5qtSUSI
 +1o6c3i17SXzLcqhnvxo+aYo/UJdqp0Wn7j+YFZgIxKUEnerpj263Cmh6xiAkhpCAIY3
 FmyeB3vkQs3bylf24aqcy+xuBbJlGNZB5CeP18UuGtpC3iqTi4lSRkUPUwn63C1JckR7
 WCdQbup0h7fz9c+gxqVno4r/15xhHIBdMgnDrWyP9cUALC8AAOW1TYLDFJXEmmGnJxWt
 ej9xocEAqY3bqS7+j0Fc/ZCi4Q++ESodFfZsY3PI4ch1XbmVTmBSd08dl0j8ykmIEKxX
 OpqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796130450; x=1796735250;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SNUX3el9aDfo1ec0o2zBEJbhVbBVwWbBww4bNDxQ7eY=;
 b=nJRsczegYe4/O2oWJYvyXdU3ysNxrCzs0QVFbkg9EbMgYvTxfDW4XAQE2foP0ZSYZN
 YgTPIMKtjZsunqg3htCkGvjKr81h09bEdtN6Z4q4Z2q+vpbdil/K6mN2GYsNiE2Ckh8B
 a61thSMj6Kh3Y+g/rp/Z4IMoCMdX0q7IDdwh/gW/7nqkLiA/CQahUybFpVhBPghlrgjA
 Qs4GWvIGSL/4AVPdeozSoWUtC5aDK2vNA4cDPLRBczKAAjLcaTBaEWLTFZxobvEUaJob
 6M97cZ3HCVF0U62Tfp/3QOjKsyBBEOEgZPbwuTHg0WUEyoPH0+sztVUJhp+owNnxRbWG
 dZRA==
X-Gm-Message-State: APuU4Z+v8xKo1yntq5fEh5r+kRPJ+hohd8gqXtEJYOroWl3a/F0lNdCG
 zvzDGKnPBqm7QgbcVIdkyFFZKHLNLB/3LYiQQelgA5U5Mfe5sO6ZD7ZcAQAeZA==
X-Gm-Gg: AZFdTZetEtV3RL8uZ8WDuAle20WtXKaPF+SC3NusfS4UalkmxaanWTvnUcvF/R/RLbK
 UxQpGkV1wMJeIB0JVrs+CVtTJ79P2GtlwWEW+5Dru/jjVEMx6TnvVFu+9RGcUjIlnDUyDjkiDS9
 oW1fSZ5RANWU9maySmRYbHdcjs/NF/q/ZIuk8ONckHLR4XelnOomtfx4O3+JFmCLkVPvEbTazkQ
 ZV0os3aIB/coEC5mnDnoF+uKrmEm83Gf3d/W1SxL0qXKtIZZtZCokliAD3DLUJU9UwtM8seKCmk
 Y0w62zHC1jQGUVxYSyyvdcJaOvNg6NIZmJH+P2ZspGbc9RVCLKiV61IpmtFr5RW96Ceixq+PILH
 9edAxDgCdtIbkjDHPqk8QHSC9w1iPpkl4qzMQ7+AnoTad97CiP5931BoPvRkghKHRlGelLDAqS1
 zTZqJIj8Io0Cr5EuV3vqAWJwOY6MHplhxuvZRlEhU/tdQml5macinxFR8TNecLOay9OXWvrmu5q
 AQknCkWwKZV4BU0obhAdbPQn0luysx5BmqJNcwHHa6qIUOPUTlTYNIsKUcp8k3G2oc01vo0YOJM
 jJogD/EZoqgluGH4BnnyRmHvIclT3kORlVDK5KJ5O2rEFRTe3IUlsNLVQWMLcJHwDZFk9L7/a1N
 sSo30b5nC+TCuSi4t+mV/+JgECLcfAcuWAwwCI0q326euY/ajKJ2oJh7fAVXv65uJ4Psbnvwqov
 oXbdgdO5MqEbHjD8nRXEKUNNZ+p4ZdCbYTvhiTWb97Zh3t4VUErFMqhxDBkFcAY1mTLJKL
X-Received: by 2002:a05:6512:3056:b0:5c1:ac31:b13b with SMTP id
 2adb3069b0e04-5c1bc866c06mr11401611e87.32.1796130449628; 
 Tue, 01 Dec 2026 05:07:29 -0800 (PST)
Received: from precision7530-arch-roy.taild6993c.ts.net
 (12.79-161-109.customer.lyse.net. [79.161.109.12])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3ae80572914sm86923721fa.39.2026.12.01.05.07.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 05:07:28 -0800 (PST)
From: Roy Kollen Svendsen <roykollensvendsen@gmail.com>
To: buildroot@buildroot.org
Date: Tue,  1 Dec 2026 14:07:10 +0100
Message-ID: <20261201130725.346386-1-roykollensvendsen@gmail.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 0/8] package/qt6: bump version to 6.12.1,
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
extends the Qt6 runtime-test coverage. v2 supersedes the v1 series sent
2026-12-01.

v2 changes since v1:
- Added 2 patches from Angelo Compagnucci's series (sent 2026-11-22):
  qt6positioning selects network for QML, and Qt6 now selects
  BR2_HOST_CMAKE_AT_LEAST_3_25 (Qt 6.12 requires CMake >= 3.25). They are
  re-sent here in his name, with his Signed-off-by and mine.
- qt6multimedia / qt6languageserver license metadata resolved against
  current master (it already carried the newer, more complete license
  lists). The bumped tarball hashes were validated with
  `make <pkg>-source` against the 6.12.1 tarballs.

Note for reviewers: patch 7/8 bumps to 6.12.1, which supersedes Angelo
Compagnucci's pending security bump to 6.12.0 (6.12.1 is a patch release
built on 6.12.0 and includes its security fixes). Patches 1/8 and 2/8 are
taken from his series.

Testing: Qt 6.12.1 built and ran on both product panels (mxxf1 armv7 and
ex7xxm aarch64; hmi-service + weston up), plus a test-pkg matrix across
bootlin toolchains including qt6quick3d on aarch64-glibc.

Angelo Compagnucci (2):
  package/qt6/qt6positioning: select network for QML
  package/qt6: select BR2_HOST_CMAKE_AT_LEAST_3_25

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
