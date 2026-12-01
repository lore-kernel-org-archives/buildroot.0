Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 770D6606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 07:40:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=nHB5Feqi;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZzsjzrxB
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 53016607FA;
	Tue,  1 Dec 2026 07:40:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NbP75Fhhoz_4; Tue,  1 Dec 2026 07:40:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E240560DF7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796110834;
	b=e8qjiVW1YI8poEOowjDM2LJMrTfSJDVCfqvQoxS1fUGUSmSEBCUURk+lhHmHl46lZYgT
	 U6T+gNzpYBLKSgB5aPbLT2g7YteA4bAKKbf3AmUGlD8KzqG3AOERq+DlcyKpq7677yXSz
	 nNnfEKfeziQHJmZoiZUepYqIqfSLnxQ9YK8+1v9TNZH67BDf+FtnsButEyJdtZGm4ZENp
	 gwscg6FeVNrkOd73V89ibsYzQNCdeJ368hLcJ4v2QzIHbTre+A49rBzefYpFJ82fDOFwK
	 tvFX1lmA3tWAgRFYYBjJYMF6korGpJUgvMfSC0NcrrAorfZyCcrW7Hcg7Ci08GwEQDw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796110834;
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
	b=S1FqjU1BEQM/OMg6FarZTqXbjxkw8z7LgGMwn9qp52CYGwvMFAKZIQNXcZmKnODJQTV+
	 yuJDn5HnWWuaYhUkRnaCSqax9gk5mS5J97bbzu4vk7E7/Lx6+OunmUCgqCZXAU+vxOyld
	 1d9447lHNMzycBDUJNZUpPKvCeJQZZihsQWKQMzqlHfIpdJYO0JKSshDZUqtWPhv+SM/P
	 G/wj+vZgJwxcEshTZYRJZhFRzz/HyabpIvu2XC7phyCsxjKx9hlz4dtytbmXQrM9XToFy
	 WSwPdqpjQJFHekh7uMGsRBMR8OoB4pZ2Gl5XzAuT/3RksSw1Fgy0uxp5K0dh63xLtWw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796110834;
	bh=EcomjKq6fVx9PgXR/eHSVWvXTTBxXeUeWzSnmlZ1yLQ=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=nHB5FeqiWQKk+Sj6sGltkhj6QD01UU1/KYrRx43s8pc3kz4Yc3yK6h6LprlIMYRr0
	 91LTyVo9608N1ns0/Z5d9pJPN4qXKlmwnpbU8EYA/3Qadx5s1N2Vx+cnGTETWhK8lt
	 HSM+dVaTPg8YYVXZ80E8DP7INhSoCODcijBVT/H0t8bgsEOZ+0VKesbGN3NN3o2w72
	 oKq2LSNbwz6gmj15K6KM9565fnFl8iAwns5y8gt2oTW2TGnc27VQcxvKPvVM+LhQn/
	 rarLpnyLkgkAo7TuIsOPy7ElnHj34+kqoR7LpnTFsTw46A5zgllxvCd2uUCaYi8P9Z
	 BrB1FjcIvCZMw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E240560DF7;
	Tue,  1 Dec 2026 07:40:33 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id AC461325
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 07:40:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id AA0CB80F82
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 07:40:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id htcHE1teRgfM for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 07:40:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 53C5880F81
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::233"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::233; helo=mail-lj1-x233.google.com;
 envelope-from=roykollensvendsen@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=ZzsjzrxB
Received: from mail-lj1-x233.google.com (mail-lj1-x233.google.com
 [IPv6:2a00:1450:4864:20::233])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 53C5880F81
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 07:40:29 +0000 (UTC)
Received: by mail-lj1-x233.google.com with SMTP id
 38308e7fff4ca-3ae0d0b9db2so107309711fa.1
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 23:40:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796110828; x=1796715628; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rQiNIOr64G74OZkSXLzt0fke4iAeijBfi/hD+iY14S0=;
 b=ZzsjzrxBCWPm2c1yVdonN7bNy2LJ8ZBMSAymXaH/Q8i1Sap6KFgIYkS+AT9K9fLdsp
 czbNx22GxSZlwIVMI7oh1k+O1C3U6+oT/ii9UrAzzyY29byLG+kKbwiStk7sl0mD5m+s
 gzmY/EEv7Xi7HMfKNSGkcOQUo+nQVzbDPslfPmMH84uS9RccZOgwPrbdeA2y8V0g6HTZ
 wHzIAc14U6Rv5qb5zrHgxHKZqGOcUkllHibMKigQQyYLHq7EySbVgB4syTCQU816dkHw
 88z6r57wsnBMSq+emqJ8H2mIT965b1TD8iMs4XQ/UB56ENME7L0WwpRQ1GvFx8GV8GPu
 1qGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796110828; x=1796715628;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=rQiNIOr64G74OZkSXLzt0fke4iAeijBfi/hD+iY14S0=;
 b=d5r8+CfEfsvZD8UoN6BRMMvo8ma4769wUjJiAD5Pfs4OD548o/Z/LKB8ty9IeDCrWn
 qvKVLXph+Nt2cGCEaOaC0GiNkm5Tn4qI5NTvmuLptSf14HRJ5Us2rR42GyDAULV/gJMm
 FQGETJ0C0XaKabmf9q1E86otCs0wUIJ42gDAQPoohdfKsRcKRhwcOaRzHiX2lFhxAS0m
 x6sPSltHyc4XVNpxf1ikbiBCLPd0B3ifpozGzUuhS45aAJm0Win/y+Ll4cBgeZBN/5BP
 Ks451TfpoZHh+i+HQr7cbOfKFhbvVUeGICD8S9iTcesXm1eH+0LQvCuI5pk/mqVDBYfq
 aITg==
X-Gm-Message-State: APuU4Z+Zg0LdpNV6fGuSmY7KDcDoPvbdS0MaIoNCfgDpXhgsjDpGhLpo
 XgGycepjs5paI0Qj4m2EmImOAbGQlQdVmEmHns6dsQpRikJxrj4axWGouz5BSw==
X-Gm-Gg: AZFdTZd6dGI6K29ggP8pELzm8TKFbRRD50+ynBW6S9vN+4i5UoZcwbpas9qpz87TBkI
 t+OqLxrTTqmGpTheaZPJipdPGrjsrmPUv3AXcdLpzrkbbS50KqizoAIPfBmNORT7cXCahPEpbJC
 USptzWIcYZHloOTeF5Dd2TEdflarvKiBcXbb5SjvPonVyJo5WW+TneS7mwFq2OKOu4TeO+DCW8u
 czZC47G/XIElSn2LexD4Fe3e4Crb66m7I7lXrtw+NsTHctE8f6jzIe+PKt57WgZTPdQLoqhATpf
 SUxLereDNFLEAZc17nVbCiE4ZWolfAbNYON446ku2zRfntEVvz9zTv4UfF3Bt5cY1grFjjqpEIU
 SrSA7MCahiLDehhlAfZM0tUPljHxZQOsTFBrp1y/gC65kxAP3Lt3xQZQihj6WfCbVR8jKHOfTle
 FJ09neEWurPwMQ4aWu/5uM0Qqp4l/+GIrrwFrw2Yz+sgmxTH4dgldopgeXEPALovWw08Q1nRytd
 PS7uQ4Z1bKHL4u9wyrfgi7DnSt0lWCWs+bRREUA0l8x82RgzbquBQmTRRzExvA4wIwqRrfoWNFS
 aeIkh40bR5uA4Z6yL/tJvwu8KnSaO/pMgOZIoPjZipvJdEdrlQTO9NqQzZiPQ1Zn5y9T+DiYw1C
 WlOtdQtkmbuHBr0l+Mlc+/q+8K1d+ZhDSxYh1Yxl6SSqoE8ySvwDR3qKijp9Oe3NV1e8OBDrWy+
 IKgYmWIrdQC4hpgQaW/cdae8RmEF77kBOtpU4AaPvkDzDf+QgLq8HlJA6JTlsD9K9zeCKY
X-Received: by 2002:a05:6512:3e1a:b0:5c1:6071:76f3 with SMTP id
 2adb3069b0e04-5c1bc87315amr10649501e87.34.1796110827577; 
 Mon, 30 Nov 2026 23:40:27 -0800 (PST)
Received: from precision7530-arch-roy.taild6993c.ts.net
 (12.79-161-109.customer.lyse.net. [79.161.109.12])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c1bcff993csm8936834e87.23.2026.11.30.23.40.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 23:40:26 -0800 (PST)
From: Roy Kollen Svendsen <roykollensvendsen@gmail.com>
To: buildroot@buildroot.org
Date: Tue,  1 Dec 2026 08:39:53 +0100
Message-ID: <20261201073958.4044178-6-roykollensvendsen@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201073958.4044178-1-roykollensvendsen@gmail.com>
References: <20261201073958.4044178-1-roykollensvendsen@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 6/6] support/testing: add Qt6 runtime tests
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
