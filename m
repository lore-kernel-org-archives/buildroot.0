Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22878606A32A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 14:29:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=CRHfa5sR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YNFGrKu0
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 02F45810E8;
	Tue,  1 Dec 2026 14:29:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HrVLt96qnpIN; Tue,  1 Dec 2026 14:29:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8F16081100
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796135384;
	b=DkvuTRSpkrxij9FCFQkVBS9yx3kfXCQiPmktBSKrXOKFCOTDnwVMVKWnz/ouiIvXgMnf
	 T0jJhhuovOrpK5ILC9I2axJEHJnW9vYZtpo3E3m1btBpG979JMG72uHaSvzhJGD958QEW
	 QcddAB0WGdXLLMPNabzBBjGu5uh2CRIOPBrn/WxX66dw06bh1qi0aoKIvUyYaGpDYLR9A
	 U+ibW9DPWoxtaVuh1IdJqqfTvcDivw+bLgAb7IoNOiTnxaLSuHga9rTLw9YQqmSWyWS6A
	 mIzFMsc0jZP5YZ9pTcG6/lShRfunreRIG2DqZN3m2P8bK318Beils1usL6stIY/UA1g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796135384;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=EcomjKq6fVx9PgXR/eHSVWvXTTBxXeUeWzSnmlZ1yLQ=;
	b=pLBmS+vIUHg7/c0/NUvpIaKIdm/of/nfGStHK8zuY4wz7OKP/2R2p4Qs9OrXXyI2xPAU
	 kI0WGY/fMbT7BdXPruADawH6iWHNO5LPFwwpeNAtoubvIqNtdeTSxLy8b4c8PKzgEsBh7
	 64pUgG7JZ4mRWxf6UCkNCjDCybn7WVzCgTv+VsWND7kpx1SSYBlwxmrbgME158z5TsVvh
	 7g3lxJJ0rQ4vb+y6vlgQDKlo/KjanRVeS0mUuL2K6yBg/wpQ/RDd0mFIKErBxArHexwhR
	 bgb7e6HYdbSIQoKNJ5zDCgGbJ+Mhke3qRriFK1gAFw7mR8o3iPMtqGUyxa7PY5M6HwA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796135384;
	bh=EcomjKq6fVx9PgXR/eHSVWvXTTBxXeUeWzSnmlZ1yLQ=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=CRHfa5sRVKMZhq3D9ygs5k2y939sAd/INxq3b+i1hVh9EPopbiwDoHiuRhJbOn/OM
	 8k7fK22lXM5nwyPV7U+zgll2NF5VrOV9tPhq7rwOJ0wKzPeYqSn+OrZ/57qh3T3PwA
	 XGLZE4YXG95CR8YzVHT1ulcY4titxDdL9UVv6+hzpk5zaWvJjVVl/ygtlhGTsdVGPA
	 Ag16gtS1/rP5eUKsLsCJMMohsyiPqn72Nm7/D4ICKHbHEJ60zJTOBussD/R+tgS/3y
	 hhQ09r7Gw2ftnq1ThMyuSL0YxGJR3tNEQolEiOukDz0QNL3HwRiI2+kU7R9E8LUYjT
	 t3sTwOsYXMwoA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8F16081100;
	Tue,  1 Dec 2026 14:29:44 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id C503449E
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:29:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id AAC24404EC
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:29:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mfCivJYYuexr for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 14:29:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0E2FB40510
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::129"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::129; helo=mail-lf1-x129.google.com;
 envelope-from=roykollensvendsen@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=YNFGrKu0
Received: from mail-lf1-x129.google.com (mail-lf1-x129.google.com
 [IPv6:2a00:1450:4864:20::129])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0E2FB40510
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:29:40 +0000 (UTC)
Received: by mail-lf1-x129.google.com with SMTP id
 2adb3069b0e04-5c31cdbeec9so5316152e87.2
 for <buildroot@buildroot.org>; Tue, 01 Dec 2026 06:29:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796135378; x=1796740178; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rQiNIOr64G74OZkSXLzt0fke4iAeijBfi/hD+iY14S0=;
 b=YNFGrKu0Cnv2R6akYJAIvWMc8WOMPo0TJ/lUpVVl2/UElyLxVzPeaz2jLTbXIO2wkL
 pRUCIBd5y9fFF7fVPfSRYa3wSN9Y0nHk/naL//g0M5SWxEVHyBP/+jGldfFHR38KlZXi
 TknCuw3HnWyRP3Q/KcijfK+wAxbMvAtMDMZg06SwglviRBKGQvgaSXcRkv1crVoFaGT2
 crLkTKx9eDeqy3ne+30YUgpHFMx8/+osVyGSyUjqgv2NgjzWuP7l/OGYyk70HA5JJD6W
 9G/83F5bEOkHm9IvdQe+lWGEKxXSeLLsNCY8EPep0y19KNixbIyuUMgpDCKKAY94o84r
 hbmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796135378; x=1796740178;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=rQiNIOr64G74OZkSXLzt0fke4iAeijBfi/hD+iY14S0=;
 b=RNEVUXlt9xow6Frgrg3B3B934VAOopuhZXYbNreAHM2hYZaz/yaOadp8oq6GK/RWGK
 VfCwajkyTn+s3XJgYQnUp3ByBE1HYt/xrJ2BQKKd9ZL6XzoQt4STihwaH7awZ5RG/zn+
 goCvBJrdJYq8n5aiZi84QyXChRioPke/wOmJfYNqSygzca2QQyl54IUdoUCJ3at5Vxtp
 vmggdTh62cZtHTlTDMe46qBp0y5jvTKwcywla/5WL0+8viUDi3cJeyXBMxxd1rZnmr6Z
 BCdxYR+nLyR5WTWn+dioVz0MD0hBfgfQzGjJ7AdrwkwK5iF2aMKFpj7Ava/nFzAXtjuZ
 4Ptw==
X-Gm-Message-State: APuU4Z8jG5Cr7B9nLFGMNR9qDMWZ1udqe/dJOgmQK42Ay+RXOJ6B3wHC
 bqkZH+xMB6yWAKOxPp4TPrU4Q014ELj1l6652AeENldpT0b1ig4IsRjmB0DjLg==
X-Gm-Gg: AZFdTZfwpcefm+638m0w7U0pHpGAXcG5Kpp+5JE8I+uPdvljTW03goThPN8keU2cbyG
 3l5/ksJMS6U6MtzBwTh94bS9yWTX6Hps+ecHS+he8Io7gPRuqbclcgV/IZpTygUfxq5pcM6XqyE
 Ilc3w4NQf1z4v+HUfk79s1u+ZweUwBExx5fRTh+VlhmoQj88Xarx4E/gnVy+R4WofFAKRTF10tq
 tpbUnWtlhb+zKBtJjoERucTmK2WwpK6Yuv2aNSsB5NwyVB/BGcXIbex2kE55e+tSTYOUPM8pAHF
 cmMD6fUAuIi8GtF6t/KK5sw3+WNFOkKHRaU8JTR8UMgddvQyoC6FGVTjtivxWrXgSCX+fpLpmGU
 bMylTDMhgJlKxaM9gOLT/Bvv40DFdHIrmMIm0/PPvuDl01ajjvH96NTncaD9JXEm/U+z5nZjKg0
 tY7BIc1xWYPs+N82U0mLaF1tcvcjlS7I/qYyEXvOCGLNaZT9+toGBTwIS76pewrN2deTaLJVy37
 aO1Jvw/gDX0n1jaZ2IKjKEm0pbv2kL3PTymX14NusWcjwvtFDquXwTYmRNS6U566eNDL8MAw4On
 cyyUcBAMaZwGBAuFEwqqgo9Bjl9m1Jz1OmbzkxxBMPZVFbIkITNC2sWHmOzapg5OyAlVmbAzivQ
 05Hn55NaF+VSUIdJoERsU3dMOo8I+IEztPDdP1LjS0qp4WY16uLKUobTglfk0Awq1geCXk/4v5U
 83TBCQQFnzNHfb/htvdrHhuHZ/fdvAO839L5LdgOjuc12rkQw=
X-Received: by 2002:a05:6512:31c3:b0:5bf:dc95:3817 with SMTP id
 2adb3069b0e04-5c1bc7bcbe9mr10364941e87.15.1796135378054; 
 Tue, 01 Dec 2026 06:29:38 -0800 (PST)
Received: from precision7530-arch-roy.taild6993c.ts.net
 (12.79-161-109.customer.lyse.net. [79.161.109.12])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c1bd07b242sm8858630e87.79.2026.12.01.06.29.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 06:29:37 -0800 (PST)
From: Roy Kollen Svendsen <roykollensvendsen@gmail.com>
To: buildroot@buildroot.org
Date: Tue,  1 Dec 2026 15:29:08 +0100
Message-ID: <20261201142915.577012-8-roykollensvendsen@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201142915.577012-1-roykollensvendsen@gmail.com>
References: <20261201142915.577012-1-roykollensvendsen@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v4 7/7] support/testing: add Qt6 runtime tests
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Qt6 ships no target binaries, so the test program is provided through
a br2-external tree. Two classes cover two scenarios, each with its
own build:

- TestQt6Base: a QCoreApplication, verifying that QtCore loads and
  runs on the target.
- TestQt6Gui: a QGuiApplication on the offscreen platform, verifying
  that QtGui and the QPA plugin machinery initialize and can create a
  window.

The offscreen platform is headless: no display, GPU or EGL is needed,
while still exercising QtGui and platform plugin loading. An armv7
configuration with a bootlin glibc toolchain is used because Qt 6
requires at least ARMv7.

Signed-off-by: Roy Kollen Svendsen <roykollensvendsen@gmail.com>
---
 .../tests/package/br2-external/qt6/Config.in  |   1 +
 .../package/br2-external/qt6/external.desc    |   1 +
 .../package/br2-external/qt6/external.mk      |   1 +
 .../qt6/package/qt6-testapp/CMakeLists.txt    |  17 +++
 .../qt6/package/qt6-testapp/Config.in         |  16 +++
 .../qt6/package/qt6-testapp/main-gui.cpp      |  21 ++++
 .../qt6/package/qt6-testapp/main.cpp          |  11 ++
 .../qt6/package/qt6-testapp/qt6-testapp.mk    |  20 ++++
 support/testing/tests/package/test_qt6base.py | 111 ++++++++++++++++++
 9 files changed, 199 insertions(+)
 create mode 100644 support/testing/tests/package/br2-external/qt6/Config.in
 create mode 100644 support/testing/tests/package/br2-external/qt6/external.desc
 create mode 100644 support/testing/tests/package/br2-external/qt6/external.mk
 create mode 100644 support/testing/tests/package/br2-external/qt6/package/qt6-testapp/CMakeLists.txt
 create mode 100644 support/testing/tests/package/br2-external/qt6/package/qt6-testapp/Config.in
 create mode 100644 support/testing/tests/package/br2-external/qt6/package/qt6-testapp/main-gui.cpp
 create mode 100644 support/testing/tests/package/br2-external/qt6/package/qt6-testapp/main.cpp
 create mode 100644 support/testing/tests/package/br2-external/qt6/package/qt6-testapp/qt6-testapp.mk
 create mode 100644 support/testing/tests/package/test_qt6base.py

diff --git a/support/testing/tests/package/br2-external/qt6/Config.in b/support/testing/tests/package/br2-external/qt6/Config.in
new file mode 100644
index 0000000000..1bd77160e5
--- /dev/null
+++ b/support/testing/tests/package/br2-external/qt6/Config.in
@@ -0,0 +1 @@
+source "$BR2_EXTERNAL_QT6_PATH/package/qt6-testapp/Config.in"
diff --git a/support/testing/tests/package/br2-external/qt6/external.desc b/support/testing/tests/package/br2-external/qt6/external.desc
new file mode 100644
index 0000000000..41fa26165e
--- /dev/null
+++ b/support/testing/tests/package/br2-external/qt6/external.desc
@@ -0,0 +1 @@
+name: QT6
diff --git a/support/testing/tests/package/br2-external/qt6/external.mk b/support/testing/tests/package/br2-external/qt6/external.mk
new file mode 100644
index 0000000000..be308fcb90
--- /dev/null
+++ b/support/testing/tests/package/br2-external/qt6/external.mk
@@ -0,0 +1 @@
+include $(sort $(wildcard $(BR2_EXTERNAL_QT6_PATH)/package/*/*.mk))
diff --git a/support/testing/tests/package/br2-external/qt6/package/qt6-testapp/CMakeLists.txt b/support/testing/tests/package/br2-external/qt6/package/qt6-testapp/CMakeLists.txt
new file mode 100644
index 0000000000..00d7d9b71b
--- /dev/null
+++ b/support/testing/tests/package/br2-external/qt6/package/qt6-testapp/CMakeLists.txt
@@ -0,0 +1,17 @@
+cmake_minimum_required(VERSION 3.16)
+project(qt6-testapp LANGUAGES CXX)
+
+option(BUILD_QT6_TESTAPP_GUI "Build the QGuiApplication test app" OFF)
+
+find_package(Qt6 REQUIRED COMPONENTS Core)
+
+qt_add_executable(qt6-testapp main.cpp)
+target_link_libraries(qt6-testapp PRIVATE Qt6::Core)
+install(TARGETS qt6-testapp RUNTIME DESTINATION bin)
+
+if(BUILD_QT6_TESTAPP_GUI)
+    find_package(Qt6 REQUIRED COMPONENTS Gui)
+    qt_add_executable(qt6-testapp-gui main-gui.cpp)
+    target_link_libraries(qt6-testapp-gui PRIVATE Qt6::Core Qt6::Gui)
+    install(TARGETS qt6-testapp-gui RUNTIME DESTINATION bin)
+endif()
diff --git a/support/testing/tests/package/br2-external/qt6/package/qt6-testapp/Config.in b/support/testing/tests/package/br2-external/qt6/package/qt6-testapp/Config.in
new file mode 100644
index 0000000000..cd24f9845a
--- /dev/null
+++ b/support/testing/tests/package/br2-external/qt6/package/qt6-testapp/Config.in
@@ -0,0 +1,16 @@
+config BR2_PACKAGE_QT6_TESTAPP
+	bool "qt6-testapp"
+	depends on BR2_PACKAGE_QT6
+	depends on BR2_PACKAGE_QT6BASE
+	help
+	  Small test program used by the Qt6 runtime tests. It instantiates
+	  a QCoreApplication and prints the Qt version at runtime.
+
+config BR2_PACKAGE_QT6_TESTAPP_GUI
+	bool "qt6-testapp-gui"
+	depends on BR2_PACKAGE_QT6
+	depends on BR2_PACKAGE_QT6BASE_GUI
+	help
+	  Small test program used by the Qt6 GUI runtime test. It
+	  instantiates a QGuiApplication on the offscreen platform, creates
+	  a window, and prints the Qt version and platform name at runtime.
diff --git a/support/testing/tests/package/br2-external/qt6/package/qt6-testapp/main-gui.cpp b/support/testing/tests/package/br2-external/qt6/package/qt6-testapp/main-gui.cpp
new file mode 100644
index 0000000000..0f6893f322
--- /dev/null
+++ b/support/testing/tests/package/br2-external/qt6/package/qt6-testapp/main-gui.cpp
@@ -0,0 +1,21 @@
+// SPDX-License-Identifier: BSD-3-Clause
+#include <QGuiApplication>
+#include <QString>
+#include <QWindow>
+#include <cstdio>
+
+int main(int argc, char **argv)
+{
+    QGuiApplication app(argc, argv);
+
+    // Create and realize a window on the offscreen platform. This exercises
+    // the QtGui module and the platform plugin loading at runtime.
+    QWindow window;
+    window.resize(320, 240);
+    window.create();
+
+    printf("qt6-testapp-gui: Qt %s, platform %s\n",
+           qVersion(),
+           app.platformName().toUtf8().constData());
+    return 0;
+}
diff --git a/support/testing/tests/package/br2-external/qt6/package/qt6-testapp/main.cpp b/support/testing/tests/package/br2-external/qt6/package/qt6-testapp/main.cpp
new file mode 100644
index 0000000000..557c645ce5
--- /dev/null
+++ b/support/testing/tests/package/br2-external/qt6/package/qt6-testapp/main.cpp
@@ -0,0 +1,11 @@
+// SPDX-License-Identifier: BSD-3-Clause
+#include <QCoreApplication>
+#include <QString>
+#include <cstdio>
+
+int main(int argc, char **argv)
+{
+    QCoreApplication app(argc, argv);
+    printf("qt6-testapp: Qt %s\n", qVersion());
+    return 0;
+}
diff --git a/support/testing/tests/package/br2-external/qt6/package/qt6-testapp/qt6-testapp.mk b/support/testing/tests/package/br2-external/qt6/package/qt6-testapp/qt6-testapp.mk
new file mode 100644
index 0000000000..dd48f391b9
--- /dev/null
+++ b/support/testing/tests/package/br2-external/qt6/package/qt6-testapp/qt6-testapp.mk
@@ -0,0 +1,20 @@
+################################################################################
+#
+# qt6-testapp
+#
+################################################################################
+
+QT6_TESTAPP_VERSION = 1.0
+QT6_TESTAPP_SITE = $(BR2_EXTERNAL_QT6_PATH)/package/qt6-testapp
+QT6_TESTAPP_SITE_METHOD = local
+QT6_TESTAPP_LICENSE = BSD-3-Clause
+QT6_TESTAPP_DEPENDENCIES = qt6base
+
+QT6_TESTAPP_CONF_OPTS = \
+	-DQT_HOST_PATH=$(HOST_DIR)
+
+ifeq ($(BR2_PACKAGE_QT6_TESTAPP_GUI),y)
+QT6_TESTAPP_CONF_OPTS += -DBUILD_QT6_TESTAPP_GUI=ON
+endif
+
+$(eval $(cmake-package))
diff --git a/support/testing/tests/package/test_qt6base.py b/support/testing/tests/package/test_qt6base.py
new file mode 100644
index 0000000000..dfe9601ca5
--- /dev/null
+++ b/support/testing/tests/package/test_qt6base.py
@@ -0,0 +1,111 @@
+import os
+
+import infra.basetest
+
+# Qt6 runtime tests.
+#
+# These tests build a minimal Qt6 rootfs and boot it in QEMU to verify
+# that the Qt libraries actually run on the target, not just that they
+# compile.
+#
+# Qt6 ships no target binaries, so the test program is provided through
+# a br2-external tree (tests/package/br2-external/qt6).
+#
+# Two classes cover two scenarios, each with its own build:
+#   - TestQt6Base: a QCoreApplication, verifying that QtCore loads and
+#     runs on the target.
+#   - TestQt6Gui: a QGuiApplication on the offscreen platform,
+#     verifying that QtGui and the QPA plugin machinery initialize and
+#     can create a window.
+#
+# The offscreen platform is used because it is headless: no display,
+# GPU or EGL is needed, while it still exercises QtGui and the platform
+# plugin loading. Actual rendering is deliberately not covered; it
+# would require a full graphics stack (mesa3d, DRM CRC), which is out
+# of scope for these tests.
+#
+# An armv7 configuration with a bootlin glibc toolchain is used because
+# Qt 6 requires at least ARMv7, while the generic
+# BASIC_TOOLCHAIN_CONFIG is ARMv5. BR2_PER_PACKAGE_DIRECTORIES is used
+# to isolate each package's build directory.
+
+
+# gitlab-runner: medium
+class TestQt6Base(infra.basetest.BRTest):
+    br2_external = [infra.filepath("tests/package/br2-external/qt6")]
+
+    config = \
+        """
+        BR2_arm=y
+        BR2_cortex_a9=y
+        BR2_ARM_ENABLE_VFP=y
+        BR2_TOOLCHAIN_EXTERNAL=y
+        BR2_TOOLCHAIN_EXTERNAL_BOOTLIN=y
+        BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_ARMV7_EABIHF_GLIBC_STABLE=y
+        BR2_PER_PACKAGE_DIRECTORIES=y
+        BR2_PACKAGE_QT6=y
+        BR2_PACKAGE_QT6BASE=y
+        BR2_PACKAGE_QT6_TESTAPP=y
+        BR2_TARGET_ROOTFS_CPIO=y
+        # BR2_TARGET_ROOTFS_TAR is not set
+        """
+
+    def test_run(self):
+        cpio_file = os.path.join(self.builddir, "images", "rootfs.cpio")
+        self.emulator.boot(arch="armv7",
+                           kernel="builtin",
+                           options=["-initrd", cpio_file])
+        self.emulator.login()
+
+        # The test program instantiates a QCoreApplication at runtime, so
+        # this verifies that the QtCore library actually runs on the target
+        # (library loading, QtCore initialization), not just that it
+        # compiles.
+        out, ret = self.emulator.run("/usr/bin/qt6-testapp")
+        self.assertEqual(ret, 0,
+                         "\nFailed to run qt6-testapp\noutput was:\n{}".format(
+                             "\n".join(out)))
+        self.assertRegex("\n".join(out), r"qt6-testapp: Qt 6\.\d+\.\d+")
+
+
+# gitlab-runner: medium
+class TestQt6Gui(infra.basetest.BRTest):
+    br2_external = [infra.filepath("tests/package/br2-external/qt6")]
+
+    config = \
+        """
+        BR2_arm=y
+        BR2_cortex_a9=y
+        BR2_ARM_ENABLE_VFP=y
+        BR2_TOOLCHAIN_EXTERNAL=y
+        BR2_TOOLCHAIN_EXTERNAL_BOOTLIN=y
+        BR2_TOOLCHAIN_EXTERNAL_BOOTLIN_ARMV7_EABIHF_GLIBC_STABLE=y
+        BR2_PER_PACKAGE_DIRECTORIES=y
+        BR2_PACKAGE_QT6=y
+        BR2_PACKAGE_QT6BASE=y
+        BR2_PACKAGE_QT6BASE_GUI=y
+        BR2_PACKAGE_QT6_TESTAPP=y
+        BR2_PACKAGE_QT6_TESTAPP_GUI=y
+        BR2_TARGET_ROOTFS_CPIO=y
+        # BR2_TARGET_ROOTFS_TAR is not set
+        """
+
+    def test_run(self):
+        cpio_file = os.path.join(self.builddir, "images", "rootfs.cpio")
+        self.emulator.boot(arch="armv7",
+                           kernel="builtin",
+                           options=["-initrd", cpio_file])
+        self.emulator.login()
+
+        # The test program instantiates a QGuiApplication and creates a
+        # window on the offscreen platform at runtime, so this verifies
+        # that QtGui and the offscreen platform plugin actually run on the
+        # target, not just that they compile.
+        out, ret = self.emulator.run(
+            "QT_QPA_PLATFORM=offscreen /usr/bin/qt6-testapp-gui")
+        self.assertEqual(ret, 0,
+                         "\nFailed to run qt6-testapp-gui\noutput was:\n{}".format(
+                             "\n".join(out)))
+        self.assertRegex(
+            "\n".join(out),
+            r"qt6-testapp-gui: Qt 6\.\d+\.\d+, platform offscreen")
-- 
2.55.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
