Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E820606A320
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 13:07:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=T/+MCKsY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OzdwTLDK
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3F08280E87;
	Tue,  1 Dec 2026 13:07:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nRot5vYBgvld; Tue,  1 Dec 2026 13:07:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E85CE80F92
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796130472;
	b=DnbqmDBzkd2mXCLP9aXGoWrftqgSb06ihEshOMcg9txSp2m4tKDj+wzw6Na3Ytc98uSH
	 EEHZcU/qXxSYAYZwFDIts06RrEMXwsYz0VcxAHoZ8MA+DpOiNC/ab1D+32pe5sf/ZD1On
	 lkv7jhY7CwBYx64qtBEz2eltcFGiuttU+ebUd2Ss6uMZP+tIKNzt6CjYT4p4UMIpLvn1d
	 pkkkGjRGYqzYa0UE+/38Pempv8tDzZH4EHiu3UALsNRcqBi7eH++yxHq9QpLQkPvrw7PA
	 CY2nMt3kad4bgH6SXMk0g12JlAo3lIRdO5Ffb226J+MVPjvSsRZXSfSKjv90TpxB81Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796130472;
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
	b=SYcqKFJ7vw/1Oxsn4nhEgr88oUDFL1ePFR7n1SKFL3fM7RjIf4vpCjo7PfVdNLKJSciH
	 tQV4BSAZg5pyNTAAwldG4+xQXOzyajT3HPP6WpWw0xHmE/Gc9W1WSLa/WNQtX1Acs1rm5
	 VEW0n/8/HcYvuV4P/rub9+s9GKLRcAh9ger27w/8xNpBDYHc/w9I2xhHoI3PBEr6BWtiX
	 5JUgPVUVBnDEu5aDINTGQB9bGzhwG7vLPX+GhGjo44DWzoBDQnIrLnUAuMBCLPqtkFj3H
	 2AiSffdJG1JyIjNfLr7lL3QxoOG+AUeQ2zJAN3fD6CXARYqLNAMjwuy1UdiOAh2z1Mg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796130472;
	bh=EcomjKq6fVx9PgXR/eHSVWvXTTBxXeUeWzSnmlZ1yLQ=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=T/+MCKsYv0k21bBdR8obSdHyGMVOrkKor2r0hywUChKkZiEgzRaOzfTomXAhKD6xb
	 KVsoE6WMtvs1wh41KZKv9tQxyc16w4I9/eU1Jd7A63IWZC0UVbTIazgMP78Qu6UsjR
	 KLAmDH+SIjLGCHF1C3id6c7p7+KTw+J3HS+B4kzgONuQpt2Rd2K3Av2RqURF2OXzhY
	 8PNEZJw9xygKHPLApkF0FZo++JDTaAtOvukANP9yfpU096DpAuPmM1YTgh2MipICFm
	 X1g39aQ1SC7Nj+IYkb91lC6nk+77jLAEZ9fo0rDD+TD6hCkA7AreVT8h3AIz+M20Wx
	 0XK1ewDKr2K6w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E85CE80F92;
	Tue,  1 Dec 2026 13:07:51 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id C7926373
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 13:07:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A9D06608F3
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 13:07:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kH8Q-DmgudPN for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 13:07:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 15B5D608F0
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::129"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::129; helo=mail-lf1-x129.google.com;
 envelope-from=roykollensvendsen@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=OzdwTLDK
Received: from mail-lf1-x129.google.com (mail-lf1-x129.google.com
 [IPv6:2a00:1450:4864:20::129])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 15B5D608F0
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 13:07:46 +0000 (UTC)
Received: by mail-lf1-x129.google.com with SMTP id
 2adb3069b0e04-5c14a204305so7876548e87.3
 for <buildroot@buildroot.org>; Tue, 01 Dec 2026 05:07:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796130464; x=1796735264; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rQiNIOr64G74OZkSXLzt0fke4iAeijBfi/hD+iY14S0=;
 b=OzdwTLDKZ+te9I8OuwL518CotpuAx1oAIjUkELp461eNg1uBPrDfEUFZLUyNQNG5lx
 yjPWZ0YP9wS7VN11QdcJskPB6jrJlHvDBd+XD6V5LNiC0h8EMpXOxPIrPSaqgnZkkRvo
 SL7JH0UfCmqZs1PY+ga5u6vQK7ROSUNNFgb48LOHzMsygFSudXNWBiXI8/fKe87vOIPf
 mu4rYU/hUeOH4VYGjzkyHQ096YMIWWxhCL6642/rqc0Kp1rymFe2vdG6vve3B5i6c8f/
 Fb1W9f+MUhHUOxNIeW+c5yujprMlIEWgKjDG7qUY8XaK6wCJm0LzsdRgOxeoyDQZo7zY
 w/yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796130464; x=1796735264;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=rQiNIOr64G74OZkSXLzt0fke4iAeijBfi/hD+iY14S0=;
 b=uRkNp99BPcYZNCeZ9YAiii/Za3xfkcKHwQwKdKeGN+bgpMs9gibWFMCiBZDPtTy4XQ
 NOiG+q/1PB4sAngP8W+ZFDbBfa50IpvFeTrT3LoO4FeB3RngR9uQZpHk6/gmsR2UtbSW
 kZqisAbmnidGoj2zImwj5Bwyqig3Jyi6XF3vJvuFoVgt5oxMiVtHQgrFbYrVOkFI11ei
 Qhfzhn3kT7JsjcssrrvbGW5s5M7Sn/UnAyXL0oHUvogk4v2G4q05eTHfAeSXSm0Vg+Tq
 l2mj86wULpW4vDfPY3hQFso1QhqDnhPEslVcmNEc+XpuyHtS2fdthDtQWNhQRasQ8i34
 sogA==
X-Gm-Message-State: APuU4Z/GlDcLmph24O3zfFMv/xRhVPlN/BGeTNx9eiubVxppM99/m15k
 MkiIALWJu9kKwkiIl9gK9fLeicSGenCkeGOnVhGl5mwVacN8xPQtcjX7XXX6Ng==
X-Gm-Gg: AZFdTZfL+1WLyB8d8ldnMnYLjFrB4aULLBA9i/HNbJOYeEutLktSx6jmBAQYz9NSiOd
 19JAymXNbqwhI4QlvyT4D+zmUSM/V3WUsn8fEseDYd0pYHjgp2ThlF+Iyk+uzSXqx0C36Jnga6u
 4WIEMWPwtmXuvnCRFMY20+6QOtpm3wbksKqGzuEJiDMSOAE6P8X8zWkBEYjd24E5+UzX4ChWYUy
 yZHS/p++VIEbLrNJI6nu58muDtIgay+Ot8Okz9kJGJFDe4gTynoy5t+B1TbK1hyPfLYgg3nLvij
 K67nHnOmyDHVQRKD7/vCMJ1oFsL85Yfi4DcDJMSIRYQhvDB1HFwlRx2th+B81WcFaYvh229BY0h
 JRNHeS+UtVqCkSEca5NT/2Jm/Y1flLHe2ILlmbNFqxnRMW0hc5G5TMAvhP3BnUnGI4OWNGSEZh2
 /8vNwtF6jkivbEQJ9biR4xDhmCpbz2vgpOvXuxafy7uqILluU8IO8Pzu948R67LytdzxUM/W+Jt
 B4hTGyZHKhy8Ln3qtdQLPfwvfsxw7Y5GEuPC07Rtm0UaNazb1tbZQMYfKmz3lDdv31Y9M7TY77M
 05x8BTxdEpGjTjoO6VrDFod9Z8FymkQYbbi6zW8n7OV3HPxAWjYa6yXIoOsq/+01gLNDGS985IY
 LNGSRIaeClCjyAicyIsWoNwNrYYlMEQOgk3T+B6e4TEq8KKwOrZM8xficdRwNTAxbUCUM/xTK1z
 gtIg8Z3P1wUzTrIM+9hRLBEAY9yM6oXCTKi7M7wQ8qKjzXh/E=
X-Received: by 2002:a05:6512:3d27:b0:5bf:c2fa:3261 with SMTP id
 2adb3069b0e04-5c1bc8507bbmr11114037e87.62.1796130464117; 
 Tue, 01 Dec 2026 05:07:44 -0800 (PST)
Received: from precision7530-arch-roy.taild6993c.ts.net
 (12.79-161-109.customer.lyse.net. [79.161.109.12])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3ae80572914sm86923721fa.39.2026.12.01.05.07.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 05:07:43 -0800 (PST)
From: Roy Kollen Svendsen <roykollensvendsen@gmail.com>
To: buildroot@buildroot.org
Date: Tue,  1 Dec 2026 14:07:18 +0100
Message-ID: <20261201130725.346386-9-roykollensvendsen@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201130725.346386-1-roykollensvendsen@gmail.com>
References: <20261201130725.346386-1-roykollensvendsen@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 8/8] support/testing: add Qt6 runtime tests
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
