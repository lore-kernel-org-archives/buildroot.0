Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EF26606A32F
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 14:51:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=OFzgo9oE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ze2rhNXj
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4CD3560A67;
	Tue,  1 Dec 2026 14:51:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YDzwop4U2xZn; Tue,  1 Dec 2026 14:51:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 582F760A3D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796136682;
	b=BvTSB/m6Y0sPTkSODnNAk+fhWV5t5kESMY/gy29f7HS2AfNvWQ7pL4UiPyxk4tmTNMQo
	 3O0bGG1ZZQ4ct1ot5/JicuQriCYPVkz8MFYuKW13HjJDnDPOoWrwBGXnGB0aZvxfbdXob
	 NlumcoaSuvQEb9PL3AZe0X8uD0e1i+Sq27Y38BlgmN+H6YKXxA1/HIrw1Gcm18MMeSjgx
	 grQXkPlB7AUMiEQsUDxPa8kQfIVJ3SqQ3sJ3e+QQAwfGUWcxJCXrtW+/JyleKTvW/cvgM
	 Zh8gCtbzZKGHLznoWiET273Pmv7Iey5m6deKlI1LH39eNGV13+qHmquF3z5Fo8W3osQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796136682;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=Liq4hBhS+g39WfB4WHdrF0dsziqcWf41qPwD+S/ZeVQ=;
	b=FvVvd66V0jjF0vJ/SWObXzoIc3cEsVH6LJJcWFRaNjFhK3efyfmwq9fiS8tHDEsKgd8D
	 yuionyjsANH0MDe0tK1yJejTBl9oiWeJ2tkIGezrciB5PcD8p9jw2Ie3hOyunSiaJxHtG
	 Iu4aarwgCAxMY643ZecWIfBPI16oJCmCLyy3sJrAAw9zjFdNWDpwY5BApcSAJi8azbSuk
	 TRD9HuTLzHbuntTNx1QEZ2jcokpIZwHthtbC4S1fFX5Uf6yqAEoTjzO/U2ppFMMZ/ALoY
	 wKqDMLoN+OmedzQUeWfeQEFi4gN6Kz/5TGxV5RX8BFuuqFBT2QzbJ2CZwI1vRkAmFQw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796136682;
	bh=Liq4hBhS+g39WfB4WHdrF0dsziqcWf41qPwD+S/ZeVQ=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=OFzgo9oE7OdDVAOeVh64tSeRfLoyQI82Ukr/+RdakqMSWG2sGFwUWwCeQ3B7UwV34
	 M939v+zgpumzTYSbwg1ctZ1tc21Gt6Ajlvlq9xtGIAftFpItY6fvT40+L2veJqBj02
	 FLn1Qb7qlskET3x4R8CF5MTiZ3M4jHWeXx+Fbivu4mg3t1f60LX6gwp1j05djnWnJV
	 DYS1KGOcQqA5kOgOxQF9wwccd1e/m+A7W7UjKU09N3aragDZ/88YkzEr5UPLcuTCrm
	 X24gpj3hiq411RieMDtohiwYLxefrAcGhe06UMmV3agEohx9kZ75WDTFQmf3lWVOYo
	 0+fCrSXddgGuQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 582F760A3D;
	Tue,  1 Dec 2026 14:51:22 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 6B0E3325
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:51:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5C89A81124
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:51:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id W_3zdu4cuZpE for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 14:51:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7585C81110
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::12b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::12b; helo=mail-lf1-x12b.google.com;
 envelope-from=roykollensvendsen@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=ze2rhNXj
Received: from mail-lf1-x12b.google.com (mail-lf1-x12b.google.com
 [IPv6:2a00:1450:4864:20::12b])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7585C81110
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:51:18 +0000 (UTC)
Received: by mail-lf1-x12b.google.com with SMTP id
 2adb3069b0e04-5bfa65c8617so3627308e87.0
 for <buildroot@buildroot.org>; Tue, 01 Dec 2026 06:51:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796136676; x=1796741476; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=M70ccl2b9TkTjzpdOK1G/xr9yDsAmQOY4bR67w3gqYs=;
 b=ze2rhNXjzyPwc/Awrd8INOV5L/d+sMUTEMvgBjCb+Xe1URUAzkl6UGu6H+ag0ik+FQ
 ZTDPU3N24utJw2JaORDcaPwurgdmixRuFLSaaPiC3MlG5PjdJIjmvYxqmy8Oplhglewp
 DhzYhMrLoz4d3cqMDyxok44K9QDSddJ3bKVaMvLpnHCXM7gBzqVsYJHK72dUYt3Jy4oO
 2xfKvzITeRdvG4qrUI8YGeaHuLUoUu4WrfPAPu4jh5ryb13hvMiv9WUfYxcuVWJt6HZN
 IYtVHhhMpsT2HZfe2cPKF6Mr6Z0WhYkhPgd8JAx384WA/i1UEQ+6w2r2Kfn+Tatg2y9x
 wlYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796136676; x=1796741476;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=M70ccl2b9TkTjzpdOK1G/xr9yDsAmQOY4bR67w3gqYs=;
 b=lnKvqefbiNKgwMzN04v0dpHSJPyxMHprR1fGmRTLRdqqKxlN4luO9DGZPNyT7edUD5
 NNdiED0Bsnf8IyBfWSqgO13av/zho/MmI1O8ITsbiMZjqrtsE4sK7MntmCyF/G0ol9Mw
 RDwypsXAe6YnEWGiMxJr+q3kY9/UajFj45GblU0+9auooZqGPrMe5gt3gW6PsvHHx7BI
 fCAhRQa6Csmus5BS30HyMeI0dY8sdfEx2WmdyH9zWJbC72OKj8E04rEzTdsOtFd5ldGZ
 aY3zLgHraJ5UmQR2YNIfqQ4YaFJsaD4iioZH1ZWYiYcZ957GtuuFKI8kRDEBCbX3/KPF
 dvzQ==
X-Gm-Message-State: APuU4Z/dW3Zc3y9L7AM38jf+Al+EmZkkdQqg7AMRhMKMYtPHH7BybPYu
 Z6vPHH7bWyfqo6H57f5KHhY5HjUlUKCqnxg54NCrIbKX4BvCuNpOklhUpUPTkg==
X-Gm-Gg: AZFdTZcJTW3YMj5kZdNzNbdcJVU6swIP7Em07thueaoPCwhoYsE9i4g3ORErdj9dcN5
 RAaLsu+Ypxvh6vNU4nebcw5M1uIMvBwMSTQt/++t/TYwOBLv5mp3aDkxrZR6YXZFOGk8GXeMbgZ
 mW9MhHAUrH1KXoFeoorKfAKRGDOotqMdgvJ0ruoz9bEAcYT2Eru8+Ur+NZzqQnVFJYu7fOkpwxd
 U/O+iAz6/zu9YFZI2BEZqoDJLAGUlkaV2ueS77GTF8WvCHKJQjksPyB4D+BtPjQ0gbEtRi10Wcv
 G1BBY7fxj/XB1f1RIvuaJG9xnY3VhSgJM2BocPCLOaWNPXaICwlzk4/bjUdraHDENdq52rDiiUg
 lSp4xN07kj46bUHl8DSLaMWulY+vLm7DLk7vp2L/SsKa5daJ8LooQ55xUrCK9c7+5YtSileNqm9
 FHO/lq/Ry7zKfqfZrJ/4BlHN0P6tKKq8CE3xCjRmO1S1894OBRgaMA272QTVWNHLpQY5uFTMAke
 j7aolAWc6+aX8X5/CL5o0GM37F/hQaXGB5ghe4DJGpgE1ADFrKs78RUcO4IwhBv/NMrFAuVpV8X
 NJk2TSYJeRHflQnkH5bACCBCVwRX+6tAZW0du68RYBZktdsu3nsbvb5skjJRriDUJzdluCL9dU+
 +YFQR3mU6K2js8WYncSOHjmaot18sUKGd1sKVgrkHxgPcsc/63bHt8xEhzwRPkEJ6bilhaF6f3L
 jxTw/Vx92bbyMNNg8SCiEMxBTuOqH9WF8kmJSCvguCZxnvjgBB
X-Received: by 2002:a05:6512:a86:b0:5c3:5dbf:7cde with SMTP id
 2adb3069b0e04-5c35dbf7f92mr1540864e87.49.1796136675518; 
 Tue, 01 Dec 2026 06:51:15 -0800 (PST)
Received: from precision7530-arch-roy.taild6993c.ts.net
 (12.79-161-109.customer.lyse.net. [79.161.109.12])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c1bcff86c4sm8908148e87.22.2026.12.01.06.51.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 06:51:14 -0800 (PST)
From: Roy Kollen Svendsen <roykollensvendsen@gmail.com>
To: buildroot@buildroot.org
Date: Tue,  1 Dec 2026 15:50:52 +0100
Message-ID: <20261201145058.610486-7-roykollensvendsen@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201145058.610486-1-roykollensvendsen@gmail.com>
References: <20261201145058.610486-1-roykollensvendsen@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v5 6/6] package/qt6: security bump version to
 6.12.1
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

For details see [1] and [2].
[1] https://code.qt.io/cgit/qt/qtreleasenotes.git/about/qt/6.12.0/release-note.md
[2] https://code.qt.io/cgit/qt/qtreleasenotes.git/about/qt/6.12.1/release-note.md
qt6multimedia:
The vendored dr_libs copies are now Unlicense-licensed; add the license
file and update the license summary.
qt6languageserver:
The LSP meta-model was updated to 3.17 and is now MIT-licensed; add the
license file and update the license summary.
qt6wayland:
Qt removed the Qt-GPL-exception-1.0 license file; the tests are now
GPL-3.0-only.
qt6mqtt, qt6opcua, qt6websockets:
The Qt-GPL-exception-1.0 license file is no longer present in these
repositories; drop the stale hash entries.
qt6coap:
Update the git archive hash to 6.12.1.
Build-tested with test-pkg on the bootlin glibc toolchains:
qt6base (aarch64, armv7, x86-64), qt6declarative (armv7),
qt6multimedia (aarch64), qt6wayland (x86-64, with mesa3d),
qt6languageserver (aarch64), qt6svg (x86-64). Runtime-tested in
QEMU: Qt6 core and Qt6 GUI on the offscreen platform.

Also select BR2_HOST_CMAKE_AT_LEAST_3_25, as Qt 6.12 requires CMake >= 3.25
(this requirement comes from Angelo Compagnucci's series).

Fixes the following security issues:

CVE-2025-14576 (qtdeclarative), CVE-2026-6210 (qtsvg), CVE-2026-8168 (qtsvg),
CVE-2026-9499 (qt5compat), CVE-2026-13326 (qtconnectivity), CVE-2026-15037 (qtbase),
CVE-2026-16762 (qtbase), CVE-2026-19248 (qtbase), CVE-2026-76151 (qtbase),
CVE-2026-78253 (qtbase), CVE-2026-79616 (qtdeclarative), CVE-2026-79680 (qtvncserver),
CVE-2026-95611 (qtsvg), CVE-2026-105943 (qtbase), CVE-2026-114369 (qtwebsockets),
CVE-2026-116337 (qtbase), CVE-2026-118968 (qtmultimedia), CVE-2026-120973 (qtconnectivity),
CVE-2026-121815 (qtdeclarative), CVE-2026-123706 (qtdeclarative), CVE-2026-124670 (qtbase),
CVE-2026-126606 (qtsvg), CVE-2026-131915 (qtbase).

Signed-off-by: Roy Kollen Svendsen <roykollensvendsen@gmail.com>

---
Changes v4 -> v5:
  - retitle as a security bump and list the CVEs fixed after 6.11.3
    (initial list provided by Angelo Compagnucci; cross-checked against the
    Qt 6.12.0/6.12.1 release notes, adding 7 CVEs he had omitted)
  - drop the runtime-test patch from the series (Angelo Compagnucci's more
    comprehensive runtime test covers it)

Changes v2 -> v3:
  - fold the BR2_HOST_CMAKE_AT_LEAST_3_25 select into this bump (suggested by Thomas Petazzoni)
  - drop the explanatory comment on the select line (suggested by Thomas Petazzoni)
---
 package/qt6/Config.in                                  | 1 +
 package/qt6/qt6.mk                                     | 4 ++--
 package/qt6/qt6base/qt6base.hash                       | 4 ++--
 package/qt6/qt6charts/qt6charts.hash                   | 4 ++--
 package/qt6/qt6coap/qt6coap.hash                       | 2 +-
 package/qt6/qt6core5compat/qt6core5compat.hash         | 4 ++--
 package/qt6/qt6declarative/qt6declarative.hash         | 4 ++--
 package/qt6/qt6graphs/qt6graphs.hash                   | 4 ++--
 package/qt6/qt6grpc/qt6grpc.hash                       | 4 ++--
 package/qt6/qt6languageserver/qt6languageserver.hash   | 4 ++--
 package/qt6/qt6languageserver/qt6languageserver.mk     | 4 +++-
 package/qt6/qt6mqtt/qt6mqtt.hash                       | 2 +-
 package/qt6/qt6multimedia/qt6multimedia.hash           | 4 ++--
 package/qt6/qt6opcua/qt6opcua.hash                     | 2 +-
 package/qt6/qt6positioning/qt6positioning.hash         | 4 ++--
 package/qt6/qt6quick3d/qt6quick3d.hash                 | 6 +++---
 package/qt6/qt6quicktimeline/qt6quicktimeline.hash     | 4 ++--
 package/qt6/qt6scxml/qt6scxml.hash                     | 4 ++--
 package/qt6/qt6serialbus/qt6serialbus.hash             | 4 ++--
 package/qt6/qt6serialport/qt6serialport.hash           | 4 ++--
 package/qt6/qt6shadertools/qt6shadertools.hash         | 4 ++--
 package/qt6/qt6svg/qt6svg.hash                         | 4 ++--
 package/qt6/qt6tools/qt6tools.hash                     | 4 ++--
 package/qt6/qt6virtualkeyboard/qt6virtualkeyboard.hash | 4 ++--
 package/qt6/qt6wayland/qt6wayland.hash                 | 5 ++---
 package/qt6/qt6wayland/qt6wayland.mk                   | 2 +-
 package/qt6/qt6websockets/qt6websockets.hash           | 4 ++--
 27 files changed, 51 insertions(+), 49 deletions(-)

diff --git a/package/qt6/Config.in b/package/qt6/Config.in
index f3a540e9f8..3117443af0 100644
--- a/package/qt6/Config.in
+++ b/package/qt6/Config.in
@@ -35,6 +35,7 @@ menuconfig BR2_PACKAGE_QT6
 	depends on BR2_USE_WCHAR
 	depends on !BR2_PACKAGE_QT5
 	select BR2_PACKAGE_QT6BASE
+	select BR2_HOST_CMAKE_AT_LEAST_3_25
 	help
 	  This option enables the Qt6 framework. Sub-options allow to
 	  select which modules should be built.
diff --git a/package/qt6/qt6.mk b/package/qt6/qt6.mk
index 94ef6df360..00e5b0ac61 100644
--- a/package/qt6/qt6.mk
+++ b/package/qt6/qt6.mk
@@ -4,8 +4,8 @@
 #
 ################################################################################
 
-QT6_VERSION_MAJOR = 6.11
-QT6_VERSION = $(QT6_VERSION_MAJOR).3
+QT6_VERSION_MAJOR = 6.12
+QT6_VERSION = $(QT6_VERSION_MAJOR).1
 QT6_SOURCE_TARBALL_PREFIX = everywhere-src
 QT6_SITE = https://download.qt.io/archive/qt/$(QT6_VERSION_MAJOR)/$(QT6_VERSION)/submodules
 
diff --git a/package/qt6/qt6base/qt6base.hash b/package/qt6/qt6base/qt6base.hash
index 5600cb9937..e535dc9f4b 100644
--- a/package/qt6/qt6base/qt6base.hash
+++ b/package/qt6/qt6base/qt6base.hash
@@ -1,5 +1,5 @@
-# Hash from: https://download.qt.io/official_releases/qt/6.11/6.11.3/submodules/qtbase-everywhere-src-6.11.3.tar.xz.sha256
-sha256  46de0710b594945a5d446ae44354daa386141c6903c53781b2ca547bc62f8f8f  qtbase-everywhere-src-6.11.3.tar.xz
+# Hash from: https://download.qt.io/official_releases/qt/6.12/6.12.1/submodules/qtbase-everywhere-src-6.12.1.tar.xz.sha256
+sha256  cd837bb9fd631e20439a04eaa0c2f252f19ad92fdf5adf10229d0fbc2fab2d53  qtbase-everywhere-src-6.12.1.tar.xz
 
 # Hashes for license files
 sha256  e3ba223bb1423f0aad8c3dfce0fe3148db48926d41e6fbc3afbbf5ff9e1c89cb  LICENSES/Apache-2.0.txt
diff --git a/package/qt6/qt6charts/qt6charts.hash b/package/qt6/qt6charts/qt6charts.hash
index 016e6d297a..a7f50a1833 100644
--- a/package/qt6/qt6charts/qt6charts.hash
+++ b/package/qt6/qt6charts/qt6charts.hash
@@ -1,5 +1,5 @@
-# Hash from: https://download.qt.io/official_releases/qt/6.11/6.11.3/submodules/qtcharts-everywhere-src-6.11.3.tar.xz.sha256
-sha256  1d51d18e6f36e8b0dbbcd1a59f3ce9452ca5bf9b2d2fc8465be18cd0d06d6700  qtcharts-everywhere-src-6.11.3.tar.xz
+# Hash from: https://download.qt.io/official_releases/qt/6.12/6.12.1/submodules/qtcharts-everywhere-src-6.12.1.tar.xz.sha256
+sha256  ba7ef1ec8fcd1b70d0a0d39d31924009b146ebc38db92b657a39387e33c2cd07  qtcharts-everywhere-src-6.12.1.tar.xz
 
 # Hashes for license files
 sha256  8ceb4b9ee5adedde47b31e975c1d90c73ad27b6b165a1dcd80c7c545eb65b903  LICENSES/GPL-3.0-only.txt
diff --git a/package/qt6/qt6coap/qt6coap.hash b/package/qt6/qt6coap/qt6coap.hash
index edbd2bc7b7..193ac97754 100644
--- a/package/qt6/qt6coap/qt6coap.hash
+++ b/package/qt6/qt6coap/qt6coap.hash
@@ -1,5 +1,5 @@
 # Locally computed
-sha256  909e9820b08c77ae5a1d68f1325914f931ea3e25e9c6855493925b1ecd8d4fd5  qt6coap-6.11.3-git4.tar.gz
+sha256  a32a5b976d993e789bbc13cff21c06e876e796d8861d4e6731a7bcdc85e19393  qt6coap-6.12.1-git4.tar.gz
 
 # Hashes for license files
 sha256  9f0490f18656c6f2435bd14f603ef0c96434d1825615363dce43abb42ed1dcce  LICENSES/BSD-3-Clause.txt
diff --git a/package/qt6/qt6core5compat/qt6core5compat.hash b/package/qt6/qt6core5compat/qt6core5compat.hash
index db6adc896c..53701dad14 100644
--- a/package/qt6/qt6core5compat/qt6core5compat.hash
+++ b/package/qt6/qt6core5compat/qt6core5compat.hash
@@ -1,5 +1,5 @@
-# Hash from: https://download.qt.io/official_releases/qt/6.11/6.11.3/submodules/qt5compat-everywhere-src-6.11.3.tar.xz.sha256
-sha256  2e998067417de46355b6750c3709aaa6032fb27e4b16edb5f73fba79fe436516  qt5compat-everywhere-src-6.11.3.tar.xz
+# Hash from: https://download.qt.io/official_releases/qt/6.12/6.12.1/submodules/qt5compat-everywhere-src-6.12.1.tar.xz.sha256
+sha256  32f47f68de1299d48faf02858be66fd708ee1273b1579e4fad474e7e728318b5  qt5compat-everywhere-src-6.12.1.tar.xz
 
 # Hashes for license files:
 sha256  9f0490f18656c6f2435bd14f603ef0c96434d1825615363dce43abb42ed1dcce  LICENSES/BSD-3-Clause.txt
diff --git a/package/qt6/qt6declarative/qt6declarative.hash b/package/qt6/qt6declarative/qt6declarative.hash
index 32aa367fa1..3869905c23 100644
--- a/package/qt6/qt6declarative/qt6declarative.hash
+++ b/package/qt6/qt6declarative/qt6declarative.hash
@@ -1,5 +1,5 @@
-# Hash from: https://download.qt.io/official_releases/qt/6.11/6.11.3/submodules/qtdeclarative-everywhere-src-6.11.3.tar.xz.sha256
-sha256  6d6db328a02ae3bb0b1e6944aeef8dfe44cd6b55ab59b1708bbf0400f5759cb5  qtdeclarative-everywhere-src-6.11.3.tar.xz
+# Hash from: https://download.qt.io/official_releases/qt/6.12/6.12.1/submodules/qtdeclarative-everywhere-src-6.12.1.tar.xz.sha256
+sha256  91853e52d7ba958bfd85ea46b5efcf4a3b28b02e7bcd0e7c97a7b797ed6d1ecc  qtdeclarative-everywhere-src-6.12.1.tar.xz
 
 # Hashes for license files:
 sha256  9f0490f18656c6f2435bd14f603ef0c96434d1825615363dce43abb42ed1dcce  LICENSES/BSD-3-Clause.txt
diff --git a/package/qt6/qt6graphs/qt6graphs.hash b/package/qt6/qt6graphs/qt6graphs.hash
index 3a18a1e7a3..4b980bb420 100644
--- a/package/qt6/qt6graphs/qt6graphs.hash
+++ b/package/qt6/qt6graphs/qt6graphs.hash
@@ -1,5 +1,5 @@
-# Hash from: https://download.qt.io/official_releases/qt/6.11/6.11.3/submodules/qtgraphs-everywhere-src-6.11.3.tar.xz.sha256
-sha256  4e74b45c64930022a3c0127a6ea5d406ae973e1af130a9fe22158ab1d784bb6a  qtgraphs-everywhere-src-6.11.3.tar.xz
+# Hash from: https://download.qt.io/official_releases/qt/6.12/6.12.1/submodules/qtgraphs-everywhere-src-6.12.1.tar.xz.sha256
+sha256  41bf52c13ab64e69037604187ba8d20463b9d1db292d8e2ad89e1be04a14298d  qtgraphs-everywhere-src-6.12.1.tar.xz
 
 # Hashes for license files
 sha256  8ceb4b9ee5adedde47b31e975c1d90c73ad27b6b165a1dcd80c7c545eb65b903  LICENSES/GPL-3.0-only.txt
diff --git a/package/qt6/qt6grpc/qt6grpc.hash b/package/qt6/qt6grpc/qt6grpc.hash
index 2ecda8548f..808508669f 100644
--- a/package/qt6/qt6grpc/qt6grpc.hash
+++ b/package/qt6/qt6grpc/qt6grpc.hash
@@ -1,5 +1,5 @@
-# Hash from: https://download.qt.io/official_releases/qt/6.11/6.11.3/submodules/qtgrpc-everywhere-src-6.11.3.tar.xz.sha256
-sha256  17984706311571d329cead7aff9cc9d744c10fb3004af24a82591baf758485f6  qtgrpc-everywhere-src-6.11.3.tar.xz
+# Hash from: https://download.qt.io/official_releases/qt/6.12/6.12.1/submodules/qtgrpc-everywhere-src-6.12.1.tar.xz.sha256
+sha256  b68068b0b60924dde6199950ff0f813feb93f7df62a1f2c854e63dbb6b509f67  qtgrpc-everywhere-src-6.12.1.tar.xz
 
 # Hashes for license files:
 sha256  e3ba223bb1423f0aad8c3dfce0fe3148db48926d41e6fbc3afbbf5ff9e1c89cb  LICENSE.Apache-2.0.txt
diff --git a/package/qt6/qt6languageserver/qt6languageserver.hash b/package/qt6/qt6languageserver/qt6languageserver.hash
index f4b0727a54..fb893b25cb 100644
--- a/package/qt6/qt6languageserver/qt6languageserver.hash
+++ b/package/qt6/qt6languageserver/qt6languageserver.hash
@@ -1,5 +1,5 @@
-# Hash from: https://download.qt.io/official_releases/qt/6.11/6.11.3/submodules/qtlanguageserver-everywhere-src-6.11.3.tar.xz.sha256
-sha256  64f4310b5403157eb7652bbd57bdd09b0ed080c9cd9e98b5bf84883ecaa8d60f  qtlanguageserver-everywhere-src-6.11.3.tar.xz
+# Hash from: https://download.qt.io/official_releases/qt/6.12/6.12.1/submodules/qtlanguageserver-everywhere-src-6.12.1.tar.xz.sha256
+sha256  4e9315a05fb9ef7c8e33d1077b11ea40a364947a8a77768bb4dab58a189ea7e7  qtlanguageserver-everywhere-src-6.12.1.tar.xz
 
 # Hashes for license files:
 sha256  9f0490f18656c6f2435bd14f603ef0c96434d1825615363dce43abb42ed1dcce  LICENSES/BSD-3-Clause.txt
diff --git a/package/qt6/qt6languageserver/qt6languageserver.mk b/package/qt6/qt6languageserver/qt6languageserver.mk
index 7ef5b9d92d..e4fe68a4f8 100644
--- a/package/qt6/qt6languageserver/qt6languageserver.mk
+++ b/package/qt6/qt6languageserver/qt6languageserver.mk
@@ -14,13 +14,15 @@ QT6LANGUAGESERVER_CMAKE_BACKEND = ninja
 
 QT6LANGUAGESERVER_LICENSE = \
 	GPL-2.0 or LGPL-3.0 or GPL-3.0, \
+	MIT (3rdparty LSP meta-model), \
 	GPL-3.0 (tests)
 
 QT6LANGUAGESERVER_LICENSE_FILES = \
 	LICENSES/GPL-2.0-only.txt \
 	LICENSES/GPL-3.0-only.txt \
 	LICENSES/LGPL-3.0-only.txt \
-	LICENSES/GFDL-1.3-no-invariants-only.txt
+	LICENSES/GFDL-1.3-no-invariants-only.txt \
+	LICENSES/MIT.txt
 
 QT6LANGUAGESERVER_CONF_OPTS = \
 	-DQT_HOST_PATH=$(HOST_DIR) \
diff --git a/package/qt6/qt6mqtt/qt6mqtt.hash b/package/qt6/qt6mqtt/qt6mqtt.hash
index cb345f43ee..1d47a3e6d4 100644
--- a/package/qt6/qt6mqtt/qt6mqtt.hash
+++ b/package/qt6/qt6mqtt/qt6mqtt.hash
@@ -1,5 +1,5 @@
 # Locally computed
-sha256  f4b9f412c6e85363fc0009c8a9333b35390bb47f1c4da44e6914fd7143bd7cc5  qt6mqtt-6.11.3-git4.tar.gz
+sha256  bca6a0a844edfb8a82ee55e198dfa1afd8b7583db5c191f1a8948619ea330ab2  qt6mqtt-6.12.1-git4.tar.gz
 
 # Hashes for license files
 sha256  9f0490f18656c6f2435bd14f603ef0c96434d1825615363dce43abb42ed1dcce  LICENSES/BSD-3-Clause.txt
diff --git a/package/qt6/qt6multimedia/qt6multimedia.hash b/package/qt6/qt6multimedia/qt6multimedia.hash
index 19aeef8a92..2b70766038 100644
--- a/package/qt6/qt6multimedia/qt6multimedia.hash
+++ b/package/qt6/qt6multimedia/qt6multimedia.hash
@@ -1,5 +1,5 @@
-# Hash from: https://download.qt.io/official_releases/qt/6.11/6.11.3/submodules/qtmultimedia-everywhere-src-6.11.3.tar.xz.sha256
-sha256  3d172de9bdd137686c3871762a4adff988a1ec0faec15df0c4560cfc417288e6  qtmultimedia-everywhere-src-6.11.3.tar.xz
+# Hash from: https://download.qt.io/official_releases/qt/6.12/6.12.1/submodules/qtmultimedia-everywhere-src-6.12.1.tar.xz.sha256
+sha256  5a125bc2bede8c6512296e0f3204a9922741fd144fcae7d4a66b3c007bb125e3  qtmultimedia-everywhere-src-6.12.1.tar.xz
 
 # Hashes for license files
 sha256  9f0490f18656c6f2435bd14f603ef0c96434d1825615363dce43abb42ed1dcce  LICENSES/BSD-3-Clause.txt
diff --git a/package/qt6/qt6opcua/qt6opcua.hash b/package/qt6/qt6opcua/qt6opcua.hash
index ed0602e407..e7ad924a5d 100644
--- a/package/qt6/qt6opcua/qt6opcua.hash
+++ b/package/qt6/qt6opcua/qt6opcua.hash
@@ -1,5 +1,5 @@
 # Locally computed
-sha256  4d6dd7d8352597143e69bd7ec9e0cf092508a652fe3421357c0d890f1289d924  qt6opcua-6.11.3-git4.tar.gz
+sha256  16bf207d7a83247e2ca6b68d5ee6adc734ec268425436518f3c9203cf5abad54  qt6opcua-6.12.1-git4.tar.gz
 
 # Hashes for license files
 sha256  9f0490f18656c6f2435bd14f603ef0c96434d1825615363dce43abb42ed1dcce  LICENSES/BSD-3-Clause.txt
diff --git a/package/qt6/qt6positioning/qt6positioning.hash b/package/qt6/qt6positioning/qt6positioning.hash
index 7d9352b998..ef6319ca1a 100644
--- a/package/qt6/qt6positioning/qt6positioning.hash
+++ b/package/qt6/qt6positioning/qt6positioning.hash
@@ -1,5 +1,5 @@
-# From https://download.qt.io/official_releases/qt/6.11/6.11.3/submodules/qtpositioning-everywhere-src-6.11.3.tar.xz.sha256
-sha256  a38695bc412b7261476e8e96178460ec9319e61c34ecc6a14eb2e76e5c73eca1  qtpositioning-everywhere-src-6.11.3.tar.xz
+# Hash from: https://download.qt.io/official_releases/qt/6.12/6.12.1/submodules/qtpositioning-everywhere-src-6.12.1.tar.xz.sha256
+sha256  8d8a27660c52c45ad71ab552968c1b073912cd09a4eb864ef67b7d6133e74fef  qtpositioning-everywhere-src-6.12.1.tar.xz
 
 # Hashes for license files
 sha256  8177f97513213526df2cf6184d8ff986c675afb514d4e68a404010521b880643  LICENSES/GPL-2.0-only.txt
diff --git a/package/qt6/qt6quick3d/qt6quick3d.hash b/package/qt6/qt6quick3d/qt6quick3d.hash
index beb7b11345..a72675e83f 100644
--- a/package/qt6/qt6quick3d/qt6quick3d.hash
+++ b/package/qt6/qt6quick3d/qt6quick3d.hash
@@ -1,5 +1,5 @@
-# Hash from: https://download.qt.io/official_releases/qt/6.11/6.11.3/submodules/qtquick3d-everywhere-src-6.11.3.tar.xz.sha256
-sha256  c05d2491ead3ee22d2c8e9b7c9cc8e5874e7c05c1fc3329bc6a0ece70eaccc96  qtquick3d-everywhere-src-6.11.3.tar.xz
+# Hash from: https://download.qt.io/official_releases/qt/6.12/6.12.1/submodules/qtquick3d-everywhere-src-6.12.1.tar.xz.sha256
+sha256  32ba7a637f05ae2e198b215a814a3945b6b9ddd3b5fafff2406436994ccc0843  qtquick3d-everywhere-src-6.12.1.tar.xz
 
 # Hashes for license files
 sha256  9f0490f18656c6f2435bd14f603ef0c96434d1825615363dce43abb42ed1dcce  LICENSES/BSD-3-Clause.txt
@@ -7,6 +7,6 @@ sha256  8ceb4b9ee5adedde47b31e975c1d90c73ad27b6b165a1dcd80c7c545eb65b903  LICENS
 sha256  d040359701c01996a017d5c515678929cd1b0625e64cb86db44025fbb6cdf1fc  LICENSES/MIT.txt
 sha256  c3ed04bcbea49f521e4ab32c638fa86b13ebc7b8e1a8972807265079fcd1e6b9  src/3rdparty/assimp/LICENSE
 sha256  cfc7749b96f63bd31c3c42b5c471bf756814053e847c10f3eb003417bc523d30  src/3rdparty/embree/LICENSE.txt
-sha256  e4a26033e3551fb2722888949fbb41e77aee628e8e8f04dcffeee301aa7e5634  src/3rdparty/meshoptimizer/LICENSE.md
+sha256  f03037ca7bad1e3eb7f4a63fa6084a8baabd5ba30d3c239a9a7f35705d873e26  src/3rdparty/meshoptimizer/LICENSE.md
 sha256  b90388aaadc2b6f77a5c01278697a2a0539eab471a3befc6a081728becdc3390  src/3rdparty/tinyexr/LICENSE
 sha256  2c16d5b1c2808277fe975b4f70f0fd9afc9b3bcf04e6c676665a82cb2d5579e3  src/3rdparty/xatlas/LICENSE
diff --git a/package/qt6/qt6quicktimeline/qt6quicktimeline.hash b/package/qt6/qt6quicktimeline/qt6quicktimeline.hash
index 60717a3e52..791877a2ec 100644
--- a/package/qt6/qt6quicktimeline/qt6quicktimeline.hash
+++ b/package/qt6/qt6quicktimeline/qt6quicktimeline.hash
@@ -1,5 +1,5 @@
-# Hash from: https://download.qt.io/official_releases/qt/6.11/6.11.3/submodules/qtquicktimeline-everywhere-src-6.11.3.tar.xz.sha256
-sha256  e0e52453a4d13f6378fc4dff4cac8ef874fea35ddb9a72c1604e124ee941c692  qtquicktimeline-everywhere-src-6.11.3.tar.xz
+# Hash from: https://download.qt.io/official_releases/qt/6.12/6.12.1/submodules/qtquicktimeline-everywhere-src-6.12.1.tar.xz.sha256
+sha256  2dea872fa020f7f0b12a340127c88108cff00439e54f6bfe61853507e8f01617  qtquicktimeline-everywhere-src-6.12.1.tar.xz
 
 # Hashes for license files
 sha256  8ceb4b9ee5adedde47b31e975c1d90c73ad27b6b165a1dcd80c7c545eb65b903  LICENSES/GPL-3.0-only.txt
diff --git a/package/qt6/qt6scxml/qt6scxml.hash b/package/qt6/qt6scxml/qt6scxml.hash
index 62b1da2cbc..ce969ac4a1 100644
--- a/package/qt6/qt6scxml/qt6scxml.hash
+++ b/package/qt6/qt6scxml/qt6scxml.hash
@@ -1,5 +1,5 @@
-# Hash from: https://download.qt.io/official_releases/qt/6.11/6.11.3/submodules/qtscxml-everywhere-src-6.11.3.tar.xz.sha256
-sha256  d89d7782d24d9609695c99ffbe8775c74348dc7e742af2b153e357d0ded2081f  qtscxml-everywhere-src-6.11.3.tar.xz
+# Hash from: https://download.qt.io/official_releases/qt/6.12/6.12.1/submodules/qtscxml-everywhere-src-6.12.1.tar.xz.sha256
+sha256  d86c009901920732e7e579b2bf50e6d6b9e9b64c6f70b75e494eb68b98fd95d5  qtscxml-everywhere-src-6.12.1.tar.xz
 
 # Hashes for license files:
 sha256  9f0490f18656c6f2435bd14f603ef0c96434d1825615363dce43abb42ed1dcce  LICENSES/BSD-3-Clause.txt
diff --git a/package/qt6/qt6serialbus/qt6serialbus.hash b/package/qt6/qt6serialbus/qt6serialbus.hash
index 843ba8b548..2174aee2e6 100644
--- a/package/qt6/qt6serialbus/qt6serialbus.hash
+++ b/package/qt6/qt6serialbus/qt6serialbus.hash
@@ -1,5 +1,5 @@
-# Hash from: https://download.qt.io/official_releases/qt/6.11/6.11.3/submodules/qtserialbus-everywhere-src-6.11.3.tar.xz.sha256
-sha256  934aa90721b17a7f2d7c59a9afcee2526030bfcf3a8caf95278d2690b284569e  qtserialbus-everywhere-src-6.11.3.tar.xz
+# Hash from: https://download.qt.io/official_releases/qt/6.12/6.12.1/submodules/qtserialbus-everywhere-src-6.12.1.tar.xz.sha256
+sha256  a8932fe92971e6db8d4694067b485d59f507554f56468d4e000ba285b4b0d010  qtserialbus-everywhere-src-6.12.1.tar.xz
 
 # Hashes for license files:
 sha256  9f0490f18656c6f2435bd14f603ef0c96434d1825615363dce43abb42ed1dcce  LICENSES/BSD-3-Clause.txt
diff --git a/package/qt6/qt6serialport/qt6serialport.hash b/package/qt6/qt6serialport/qt6serialport.hash
index 4f573a924a..29535e424f 100644
--- a/package/qt6/qt6serialport/qt6serialport.hash
+++ b/package/qt6/qt6serialport/qt6serialport.hash
@@ -1,5 +1,5 @@
-# Hash from: https://download.qt.io/official_releases/qt/6.11/6.11.3/submodules/qtserialport-everywhere-src-6.11.3.tar.xz.sha256
-sha256  b09bfb0eace070ce1b980f7f2c9ba9fb885c2cc29a4cd0416061496426601722  qtserialport-everywhere-src-6.11.3.tar.xz
+# Hash from: https://download.qt.io/official_releases/qt/6.12/6.12.1/submodules/qtserialport-everywhere-src-6.12.1.tar.xz.sha256
+sha256  ee05511d4993438b6b2babd8df8f8fae8c5e7aab563090dd81f1f0be9bbb3374  qtserialport-everywhere-src-6.12.1.tar.xz
 
 # Hashes for license files:
 sha256  9f0490f18656c6f2435bd14f603ef0c96434d1825615363dce43abb42ed1dcce  LICENSES/BSD-3-Clause.txt
diff --git a/package/qt6/qt6shadertools/qt6shadertools.hash b/package/qt6/qt6shadertools/qt6shadertools.hash
index c88f40bbdb..3aaa438977 100644
--- a/package/qt6/qt6shadertools/qt6shadertools.hash
+++ b/package/qt6/qt6shadertools/qt6shadertools.hash
@@ -1,5 +1,5 @@
-# Hash from: https://download.qt.io/official_releases/qt/6.11/6.11.3/submodules/qtshadertools-everywhere-src-6.11.3.tar.xz.sha256
-sha256  d86079425ec71eecbb05f4d20623b0a403a7d21a5cfa7efb9734ea3d538d801b  qtshadertools-everywhere-src-6.11.3.tar.xz
+# Hash from: https://download.qt.io/official_releases/qt/6.12/6.12.1/submodules/qtshadertools-everywhere-src-6.12.1.tar.xz.sha256
+sha256  f8c5b9c91eca0927198918c537d1b4d515f96dc9a3b178a88a1ff1d2f85c7877  qtshadertools-everywhere-src-6.12.1.tar.xz
 
 # Hashes for license files:
 sha256  9f0490f18656c6f2435bd14f603ef0c96434d1825615363dce43abb42ed1dcce  LICENSES/BSD-3-Clause.txt
diff --git a/package/qt6/qt6svg/qt6svg.hash b/package/qt6/qt6svg/qt6svg.hash
index a520d8d79f..e9af3bcaf2 100644
--- a/package/qt6/qt6svg/qt6svg.hash
+++ b/package/qt6/qt6svg/qt6svg.hash
@@ -1,5 +1,5 @@
-# Hash from: https://download.qt.io/official_releases/qt/6.11/6.11.3/submodules/qtsvg-everywhere-src-6.11.3.tar.xz.sha256
-sha256  9bdf6fa4b5a2d91c3eaa2edd12263fdff0ae19d0ac25d3c99946cd4189a07123  qtsvg-everywhere-src-6.11.3.tar.xz
+# Hash from: https://download.qt.io/official_releases/qt/6.12/6.12.1/submodules/qtsvg-everywhere-src-6.12.1.tar.xz.sha256
+sha256  6a7157a9a0556a129ae6582c7fbe57a0d6c0b83083cfcbd38d5d4a93b30c46e1  qtsvg-everywhere-src-6.12.1.tar.xz
 
 # Hashes for license files:
 sha256  9f0490f18656c6f2435bd14f603ef0c96434d1825615363dce43abb42ed1dcce  LICENSES/BSD-3-Clause.txt
diff --git a/package/qt6/qt6tools/qt6tools.hash b/package/qt6/qt6tools/qt6tools.hash
index 3a9a1e4fbe..8c0a9a8786 100644
--- a/package/qt6/qt6tools/qt6tools.hash
+++ b/package/qt6/qt6tools/qt6tools.hash
@@ -1,5 +1,5 @@
-# Hash from: https://download.qt.io/official_releases/qt/6.11/6.11.3/submodules/qttools-everywhere-src-6.11.3.tar.xz.sha256
-sha256  524ca79ee653fa36d4644ce66a5c0825930ee2550ff1d0987e703a66fd6c61ec  qttools-everywhere-src-6.11.3.tar.xz
+# Hash from: https://download.qt.io/official_releases/qt/6.12/6.12.1/submodules/qttools-everywhere-src-6.12.1.tar.xz.sha256
+sha256  0d3d1a7eba32d1477f36211fb527c2c75f60cb10f3ddc41fdb804fd94147b640  qttools-everywhere-src-6.12.1.tar.xz
 
 # Hashes for license files:
 sha256  9f0490f18656c6f2435bd14f603ef0c96434d1825615363dce43abb42ed1dcce  LICENSES/BSD-3-Clause.txt
diff --git a/package/qt6/qt6virtualkeyboard/qt6virtualkeyboard.hash b/package/qt6/qt6virtualkeyboard/qt6virtualkeyboard.hash
index def4ff4b76..b7f0b01c45 100644
--- a/package/qt6/qt6virtualkeyboard/qt6virtualkeyboard.hash
+++ b/package/qt6/qt6virtualkeyboard/qt6virtualkeyboard.hash
@@ -1,5 +1,5 @@
-# Hash from: https://download.qt.io/official_releases/qt/6.11/6.11.3/submodules/qtvirtualkeyboard-everywhere-src-6.11.3.tar.xz.sha256
-sha256  7c0ea4c6e05cc4d8225c862781efc78284d5f61809eedc405f37ea31acbb7478  qtvirtualkeyboard-everywhere-src-6.11.3.tar.xz
+# Hash from: https://download.qt.io/official_releases/qt/6.12/6.12.1/submodules/qtvirtualkeyboard-everywhere-src-6.12.1.tar.xz.sha256
+sha256  cafb30cf36bc67c486911da05f04ddc8f2e2965540999078aeff7ed809d1803c  qtvirtualkeyboard-everywhere-src-6.12.1.tar.xz
 
 # Hashes for license files:
 sha256  9f0490f18656c6f2435bd14f603ef0c96434d1825615363dce43abb42ed1dcce  LICENSES/BSD-3-Clause.txt
diff --git a/package/qt6/qt6wayland/qt6wayland.hash b/package/qt6/qt6wayland/qt6wayland.hash
index 37ee1b7375..5d987a88b8 100644
--- a/package/qt6/qt6wayland/qt6wayland.hash
+++ b/package/qt6/qt6wayland/qt6wayland.hash
@@ -1,5 +1,5 @@
-# Hash from: https://download.qt.io/official_releases/qt/6.11/6.11.3/submodules/qtwayland-everywhere-src-6.11.3.tar.xz.sha256
-sha256  7f6185eb6e7d75202c42dfaf18dc54ae96f2d9a7a265358d061a6f85366f6c97  qtwayland-everywhere-src-6.11.3.tar.xz
+# Hash from: https://download.qt.io/official_releases/qt/6.12/6.12.1/submodules/qtwayland-everywhere-src-6.12.1.tar.xz.sha256
+sha256  226cafcfd3b8c009f178d157d0772f902f6ee693ee39d219aba50eef0473c143  qtwayland-everywhere-src-6.12.1.tar.xz
 
 # Hashes for license files:
 sha256  9f0490f18656c6f2435bd14f603ef0c96434d1825615363dce43abb42ed1dcce  LICENSES/BSD-3-Clause.txt
@@ -8,4 +8,3 @@ sha256  8177f97513213526df2cf6184d8ff986c675afb514d4e68a404010521b880643  LICENS
 sha256  8ceb4b9ee5adedde47b31e975c1d90c73ad27b6b165a1dcd80c7c545eb65b903  LICENSES/GPL-3.0-only.txt
 sha256  da7eabb7bafdf7d3ae5e9f223aa5bdc1eece45ac569dc21b3b037520b4464768  LICENSES/LGPL-3.0-only.txt
 sha256  9b1f50aae6267f9d5e0ceb6775ee86450262c25ec7c0573e151fe5d3f18a4700  LICENSES/LicenseRef-Qt-Commercial.txt
-sha256  40678d338ce53cd93f8b22b281a2ecbcaa3ee65ce60b25ffb0c462b0530846b2  LICENSES/Qt-GPL-exception-1.0.txt
diff --git a/package/qt6/qt6wayland/qt6wayland.mk b/package/qt6/qt6wayland/qt6wayland.mk
index 29fc25edb0..3ec5266138 100644
--- a/package/qt6/qt6wayland/qt6wayland.mk
+++ b/package/qt6/qt6wayland/qt6wayland.mk
@@ -17,7 +17,7 @@ QT6WAYLAND_LICENSE = \
 	BSD-3-Clause (examples, tests), \
 	GPL-3.0 (compositor), \
 	LGPL-3.0 or GPL-2.0 or GPL-3.0, \
-	GPL-3.0 WITH Qt-GPL-exception-1.0 (tests), \
+	GPL-3.0 (tests), \
 	GFDL-1.3 no invariants (docs)
 
 QT6WAYLAND_LICENSE_FILES = \
diff --git a/package/qt6/qt6websockets/qt6websockets.hash b/package/qt6/qt6websockets/qt6websockets.hash
index 3387892890..d7b61102c1 100644
--- a/package/qt6/qt6websockets/qt6websockets.hash
+++ b/package/qt6/qt6websockets/qt6websockets.hash
@@ -1,5 +1,5 @@
-# Hash from: https://download.qt.io/official_releases/qt/6.11/6.11.3/submodules/qtwebsockets-everywhere-src-6.11.3.tar.xz.sha256
-sha256  19b39acc37ec67a344fe0f080201c2c64d04d2a3d0c7dfa84955033f1016983b  qtwebsockets-everywhere-src-6.11.3.tar.xz
+# Hash from: https://download.qt.io/official_releases/qt/6.12/6.12.1/submodules/qtwebsockets-everywhere-src-6.12.1.tar.xz.sha256
+sha256  a8d91e4649b22e9f606eb1f363a10f77ac82d1c22945d5ff3c88a8f7410a0d8e  qtwebsockets-everywhere-src-6.12.1.tar.xz
 
 # Hashes for license files:
 sha256  9f0490f18656c6f2435bd14f603ef0c96434d1825615363dce43abb42ed1dcce  LICENSES/BSD-3-Clause.txt
-- 
2.55.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
