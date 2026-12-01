Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9CC5606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 14:51:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=U6t8zrYd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WKJ8ug2y
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C8FB180DE8;
	Tue,  1 Dec 2026 14:51:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id e9I3YnTDwCPe; Tue,  1 Dec 2026 14:51:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D380D80D01
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796136671;
	b=AJ9GRfxaqIGOcdv8Uqm9U+/w1ctpDMPB36rnhGMU6gQm9tnI6j6XhndYgcWRbJWssDKt
	 7dk25L9H6KJY+o+82jlWWM2+lkY++4yg7dqoiUvCMXr3qVfZ1BZoyRYGYhyGkvvwGkls2
	 0RS01NJ+63A8x+l9NR6FaCS5LvrkiuSoudej+dmjYSMRcsfY7H1xKwY5zZdlvII5cStI2
	 DkH8ZeZH2Ydw0hBpXkAniA2LBU/sAR9cgR1tcHTg5IMbh3/miv36KedbI6Eo6wbvBP6bt
	 TIm5+7/tYIVkjXSDoiI3X6HP4VEcUndYgyK85xQWBf4h5jLJ3ZScsYZ2SFqjDjfEsbw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796136671;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=6dwPSqAMXT1w+0e2jgtTI5dD6nO7Xlhn50CvnI8GgOA=;
	b=Ib6JMdxU/bYrEYvhIriLLvsNJltUjMazvuxEiTOVxfg8BN4uJnHKkLY6vw9SaNSaZYQz
	 eRigK2DOOjiHPhDL2Ie4iYWBhen/1WPZTHQd/Hf+uTBK+vSLwqor83zjwpL4pRWZZNKYh
	 bjnbG9tngAfayFUEq6u1mCxgxfUj88rhpPQh6AtF44wWljTnI5Ly1cmOgIr9B3HxAOj3y
	 x7Ba0+PI2vf8M0NzGN2yB/Jvl8cUR5J/9RNof221zU3t3sZ9dYbTV+BLtd0si0IASI4xd
	 nptmi4dgP8vXceolTx44igUI4JeQFtldGRrM6+oQe9Yd2NkwtBBWmpklsorf7TCI1hw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796136670;
	bh=6dwPSqAMXT1w+0e2jgtTI5dD6nO7Xlhn50CvnI8GgOA=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=U6t8zrYd6Qm1sJ/ch+tuzzpJFaGsFKXgoaXhHPbEZAvWnY9t/Ij+Tt/ByGoPT/Rn2
	 jUSUwx5e3etQ+LF9ctuxngOTBf/aCClZs6ExrU0zq3wpSj+N75muWWInwKDyCDZsXP
	 RdKsWNEa2eHqjPkiW08fTXhbjI+c1VEQjxd6J0ZuJTz2Kbz80ihHa7rixENLxLCjMw
	 FZr+0dAZBQ4X285cGS7rei6CzU8FelS65FO7zLLzlzLLZY1L7m9vJATNavZdkoOp43
	 iRzBFky8Sv/YXEBevd9NQiqA/nzCnBZ4O/RBBdjkLHf7pz06LZApq5BJyE1HMv88Pj
	 zyhTD9xx6Gglg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D380D80D01;
	Tue,  1 Dec 2026 14:51:10 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 825E8325
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:51:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6810A405BF
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:51:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6HJPfBZf9ibJ for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 14:51:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 448F040611
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::234"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::234; helo=mail-lj1-x234.google.com;
 envelope-from=roykollensvendsen@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=WKJ8ug2y
Received: from mail-lj1-x234.google.com (mail-lj1-x234.google.com
 [IPv6:2a00:1450:4864:20::234])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 448F040611
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:51:06 +0000 (UTC)
Received: by mail-lj1-x234.google.com with SMTP id
 38308e7fff4ca-3ae81ae52ffso91536041fa.2
 for <buildroot@buildroot.org>; Tue, 01 Dec 2026 06:51:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796136662; x=1796741462; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=/0MkB13zpIqdbg+RNbGeB6Y0eYs1h93e0GtP8r0mtVU=;
 b=WKJ8ug2yxIlbZNQoKZjQvkX2Gkl236ZyJobQGc+dHDLmLxL3WlE37pC3BduzQbJUIj
 L2BgXetDhJoALNqsvl0kXYhz0PYIS+j/i5pw3PQGoZcfpEFX+4B9uma2ybH/ZAgfFkWd
 XWB3LfOYP5Y5pefi+KR/jGNSCernZTIG2HRXNz+syfXCug31/8jtZKPQ2iYNjeTFQMX7
 UzJNPCrlkTbyTA1Z/LHQJhAmiORzjiVnSJgpIEFfYuvIx3la92KCdOvuvcp8cnGp9FCo
 BV0DeB+xnF/9Vf6674emcDgJ+wcJ0nP5p6C9kCg7uvlivjLq6eK+y0uAebeM7sqPFpXe
 VX9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796136662; x=1796741462;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/0MkB13zpIqdbg+RNbGeB6Y0eYs1h93e0GtP8r0mtVU=;
 b=FceA+GIx8OXBv3SEbnkINUv7FX4WahxoAspMRuIm5zUfGsPOtrJZgnFRaRf75+XcKT
 UMuzpRovp1bvpO+HbDAAj1S2ph8P6dYSncPH9CZT7kqnW+rzI6I8f6q5z1Yvn3VmmCdZ
 ouVlwOGC6A+O7kLrCuPa7Y6RIvcEy2vVz5/ITdBbDrt5CGSxMUstBmP+i81XB7a5w05b
 gLFwXmFk6PYs57lD1fjeyI5he4Eixg6ZkLE+GPtTWSArWYt6Tl/M7IV93GiT02HRYUVg
 DnXqy51Gy3ZQLctUnf5IDSdfJJBAqXyK6E9Ou5D4wXl2BIWl6mE/zLoaZrrc38s4tQhS
 i/fw==
X-Gm-Message-State: APuU4Z/Vlumdy5UJpwU7ErEDGFwiMgIrzeqrid54hPx4zJX121VZ15qR
 /Mwyy/AJ/Od6hMkMvaBfXLRq1kGWkuF3nrOVmds7DIN2j63Myz6HssmgACcFjg==
X-Gm-Gg: AZFdTZeVU+qj0RX9/wY4g2NoxRsdYV8yzFdgLlhJDCjup1sfnHJ1FJf1DzJgo3C9g4r
 mZFrC/+fwbk952cBY1yovd7nFhq2i9de3gWaPYdKlCfbVbWwwMpCjKVlPUxjJ2Dm3LkUvEa2Fvt
 Jq4ZpRNWWKX8qA6d6RdFxA+hTU08rTKDzoJtE4gbJbU2BymE1N14flosd8EhS/qOMniMsw76f58
 eUYLbwpZOWFsj03r2R+UTp7vS5UsJN8/ndi4HfTefrPKPjztRqBMtQib6Z2EbbKotUJTXl3xRlm
 cIvV0DgWV+I81N5Mr7pvPksxClIVYeahdPJbg3h6mLONVj07OvHRnIkpoEAsjcrhZIwzLfWQsI5
 P/ndawpgI7A4soz6Odmde8lodnp/mpOMdx1qOLv8Mhpng3FRh4hjOvIISSnKUgYnBcffxWG116H
 SSGGefPhtWQbytzGQ1bJPq3pyrZloMvy372mmF85H/mzuvAa2pa/fcqSlPISuXPz5MaI7cQmN4H
 vsivJp1IftoobqX+OqcyXpX+zRHQW00SVI8mJkcbUMU+a4gNhrZef82kqxpv5aYmfOE/CUDr4IC
 v+1piSCOgeFnKhMOpCWgP/IqngsoCyeJIknns6cC0hiUnC+uGgRTQLurNN4iKV5sSazQHYvpgug
 jB/TJH95r9bot+4tVWokMkhfkdSY3FcPTboVPw2l4SF6O93nmoLTZXD4qfLB1Z5Y6DWZaf4TekW
 UYWT2CaQXaIJ2udr/553b2SKUbpXbUPSCi0Pa4ZmXvsLiXDupKTBSyE2kApYIIXpCAsyYm
X-Received: by 2002:a05:6512:31cd:b0:5c0:d78:ebb5 with SMTP id
 2adb3069b0e04-5c1bc8a6154mr10936853e87.66.1796136662357; 
 Tue, 01 Dec 2026 06:51:02 -0800 (PST)
Received: from precision7530-arch-roy.taild6993c.ts.net
 (12.79-161-109.customer.lyse.net. [79.161.109.12])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c1bcff86c4sm8908148e87.22.2026.12.01.06.51.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 06:51:01 -0800 (PST)
From: Roy Kollen Svendsen <roykollensvendsen@gmail.com>
To: buildroot@buildroot.org
Date: Tue,  1 Dec 2026 15:50:46 +0100
Message-ID: <20261201145058.610486-1-roykollensvendsen@gmail.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v5 0/6] package/qt6: security bump version to
 6.12.1, plus fixes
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series bumps Qt6 to 6.12.1 (as a security bump, since master is
frozen) and fixes four latent package issues.

Changes in v5 (per Angelo Compagnucci's review of the v3 series):
- Retitled the bump as a security bump and listed the CVEs fixed after
  6.11.3. The initial list came from Angelo Compagnucci; it was
  cross-checked against the Qt 6.12.0 and 6.12.1 release notes and
  completed to the full 23 CVEs.
- Dropped the runtime-test patch: Angelo Compagnucci's more comprehensive
  Qt6 runtime test (sent separately) covers it.
- Series is now 6 patches.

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
  and dropped the explanatory comment on the select line.

Changes in v2:
- Added 2 patches from Angelo Compagnucci's series (sent 2026-11-22):
  qt6positioning selects network for QML, and Qt6 now selects
  BR2_HOST_CMAKE_AT_LEAST_3_25. They are re-sent here in his name, with
  his Signed-off-by and mine.
- qt6multimedia / qt6languageserver license metadata resolved against
  current master; bumped tarball hashes validated with
  `make <pkg>-source` against the 6.12.1 tarballs.

Note for reviewers: patch 5/6 bumps to 6.12.1, which supersedes Angelo
Compagnucci's pending security bump to 6.12.0 (6.12.1 is a patch release
built on 6.12.0 and includes its security fixes).

Testing: Qt 6.12.1 built and ran on both product panels (mxxf1 armv7 and
ex7xxm aarch64; hmi-service + weston up), plus a test-pkg matrix across
bootlin toolchains including qt6quick3d on aarch64-glibc.

Angelo Compagnucci (1):
  package/qt6/qt6positioning: select network for QML

Roy Kollen Svendsen (5):
  package/qt6/qt6multimedia: select qt6base-concurrent
  package/qt6/qt6quick3d: fix host build
  package/qt6/qt6quick3d: select qt6base-concurrent
  package/qt6/qt6opcua: add host dependencies
  package/qt6: security bump version to 6.12.1

 package/qt6/Config.in                                  |  1 +
 package/qt6/qt6.mk                                     |  4 ++--
 package/qt6/qt6base/qt6base.hash                       |  4 ++--
 package/qt6/qt6charts/qt6charts.hash                   |  4 ++--
 package/qt6/qt6coap/qt6coap.hash                       |  2 +-
 package/qt6/qt6core5compat/qt6core5compat.hash         |  4 ++--
 package/qt6/qt6declarative/qt6declarative.hash         |  4 ++--
 package/qt6/qt6graphs/qt6graphs.hash                   |  4 ++--
 package/qt6/qt6grpc/qt6grpc.hash                       |  4 ++--
 package/qt6/qt6languageserver/qt6languageserver.hash   |  4 ++--
 package/qt6/qt6languageserver/qt6languageserver.mk     |  4 +++-
 package/qt6/qt6mqtt/qt6mqtt.hash                       |  2 +-
 package/qt6/qt6multimedia/Config.in                    |  5 +++--
 package/qt6/qt6multimedia/qt6multimedia.hash           |  4 ++--
 package/qt6/qt6opcua/qt6opcua.hash                     |  2 +-
 package/qt6/qt6opcua/qt6opcua.mk                       |  3 +++
 package/qt6/qt6positioning/Config.in                   |  2 ++
 package/qt6/qt6positioning/qt6positioning.hash         |  4 ++--
 package/qt6/qt6quick3d/Config.in                       |  1 +
 package/qt6/qt6quick3d/qt6quick3d.hash                 |  6 +++---
 package/qt6/qt6quick3d/qt6quick3d.mk                   | 10 ++++++++++
 package/qt6/qt6quicktimeline/qt6quicktimeline.hash     |  4 ++--
 package/qt6/qt6scxml/qt6scxml.hash                     |  4 ++--
 package/qt6/qt6serialbus/qt6serialbus.hash             |  4 ++--
 package/qt6/qt6serialport/qt6serialport.hash           |  4 ++--
 package/qt6/qt6shadertools/qt6shadertools.hash         |  4 ++--
 package/qt6/qt6svg/qt6svg.hash                         |  4 ++--
 package/qt6/qt6tools/qt6tools.hash                     |  4 ++--
 package/qt6/qt6virtualkeyboard/qt6virtualkeyboard.hash |  4 ++--
 package/qt6/qt6wayland/qt6wayland.hash                 |  5 ++---
 package/qt6/qt6wayland/qt6wayland.mk                   |  2 +-
 package/qt6/qt6websockets/qt6websockets.hash           |  4 ++--
 32 files changed, 70 insertions(+), 51 deletions(-)

-- 
2.55.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
