Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B343E606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 14:14:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=dAPLoozK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fqRc8jHn
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9188E608DE;
	Tue,  1 Dec 2026 14:14:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lMHMuu7SsklP; Tue,  1 Dec 2026 14:14:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3A02C608F8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796134451;
	b=V3UakEG6i56G3A6RFfJZi/uZwcphfqejlInmyl77mQ359oEMtpsIhXUW8Fp2N2ROzJ6D
	 TjLnhCWQYACVPSWxxlHtPR+ghxjp42HX4OEwOgG0z4nnuexvQl0T240l3a1F1FgKRnSQ+
	 X/Ane7f1HYDIYS+JxoLdTueL4MPbEeEjfTP34SapTTwTyHK0imY6L8tkYfQJyn99Mazbu
	 U0NDVGj5tE1l0M2Qh3B7ZeUl8PrZzb3bwSIUVm4EFXsatBtPCAVJBF0pW/aFzNd1Y3h/s
	 y/NsC49d33lPFDVaQFwh8+6knTQOxlBbaoElBIZMzHt0CWa+cP/KPw3B/syrY/1n7yw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796134451;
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
	b=r9aYMXMTnwM5vLEBjhEQ9h7SdK6I5tsrZCpktcX2ks48FuC6mIQhFWuDAvkGJYgnuuVR
	 6Y1w6CCWFIoskuZ5Nfk33fi79j4SPTcTrNCOltMcNYP+VYxenjKU+em4aSlBema7N9a7D
	 iq78shpEIvOwHU0lEfGfgZ5Q5FvC0LhzXczkGLUz3lcTbIIwfOYNsGtkrPn+RWx2hWJsm
	 jmT+a7rjc+5i/KjmrSHlJhYlorhh9kKA0RZo090okAmSB18E5QxQTW2EeWSQ5Xor4Saqu
	 PZ213YbK/qk4sSu/7YldC/zMIxmhIRP6dumNzGCgRtOjwlf+mFliJ84UC/RNX0FrS/Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796134451;
	bh=EcomjKq6fVx9PgXR/eHSVWvXTTBxXeUeWzSnmlZ1yLQ=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=dAPLoozKeH2BsOcMn3KOvg0asR0eoYekJDK+NRy2gfIfDyyC2tmepPJxrm9yqdzuW
	 spFnRlbZO0RsVVu97MSNqPUYs5tltKQsqMrtKbgjakE2hZMWSnmJV+viiiBxrq94BA
	 t/Kce8iIjiljwOsHrV+ETkH6ZA/P6vs2tYI7ejabog+T4s3XU/cYK3nuPbLXc9JkWy
	 Ii16LKhg9XVH30XvdAB0FLhhtqA5HDabTvEyHYTg+ZsQSVb2cLtCRMCkaKnOFYgT0V
	 HQIz/akK/+3AXdqdlxfpOugwhruC8syzbb1FZ05CeHInTvKVSLHDQAGiw9PwIleSf6
	 72iR08iEKCjpA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3A02C608F8;
	Tue,  1 Dec 2026 14:14:11 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 85ADD2BD
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:14:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7783C4077F
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:14:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id O_QzxqCBuCGS for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 14:14:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1F201406DD
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::22a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::22a; helo=mail-lj1-x22a.google.com;
 envelope-from=roykollensvendsen@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=fqRc8jHn
Received: from mail-lj1-x22a.google.com (mail-lj1-x22a.google.com
 [IPv6:2a00:1450:4864:20::22a])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1F201406DD
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:14:07 +0000 (UTC)
Received: by mail-lj1-x22a.google.com with SMTP id
 38308e7fff4ca-3adef977ad9so88331831fa.1
 for <buildroot@buildroot.org>; Tue, 01 Dec 2026 06:14:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796134446; x=1796739246; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rQiNIOr64G74OZkSXLzt0fke4iAeijBfi/hD+iY14S0=;
 b=fqRc8jHnctp9ybogpvelUeVC4SSJGqROx31hQQvpcmrK+g7gaMqbFiJQT9VETvMDbZ
 /rdivFOrkOPvJdCubpG1SKiyQk3pcZMOqcjITmRXceQcExElUsCuSaiZ011Ed+4gFTFB
 Ep9IxjBiuIZMzjFNJ1lrUJj1zbiZ1kxICVnhAZvqgdhCcCnbn4B4MzEOrJk9UPVxdOrG
 pXqSjMGCbNOkj2Pcnz4wl8b9ILnzSR1ZSRFryxUEvkas4hjzk7Bav7qXzAVton4RY3X0
 sw6bJFPWM8jN7nhn4AgW/Vpb0DiK9tASWN6zG8780zWHIpxs8Kai2WJO46euGsV6PJ4L
 jVOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796134446; x=1796739246;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=rQiNIOr64G74OZkSXLzt0fke4iAeijBfi/hD+iY14S0=;
 b=agXG13ZHnTCZQ7RLgEyWNVe1XdO4mbCaDnTyhL3kOnwlvBtMOdffBA106KNmYCfawG
 FLYOow/I2sxYpXoy8zxgIJ5ngfjxqklj/WKIgGCNOJ7c98HJO96dhK8sNZDPJ6khDs1Q
 kF4i0FThnYkAmQIs3jVkwhKPQbKVmkV34bycJjE9s7+t2Jn2QfpCmBl/iKKNNV5o4hvy
 mqYJq2k/zYHLwXYOlgp4jMKdG9LrEGWjQ20qVwVwvAIIYGxoX7xAj6QTOqbYfK9Vsuc5
 gy/RJKIsWQhWDLfSwuH/jxXX7fOcjiFnkDmyi/JbzJD+A7Vqn7uwiExqzc2ovqmYoDTr
 BiRQ==
X-Gm-Message-State: APuU4Z/NmQPF9nnBGYifN1YAOezF04vD58XaIVi4lEV+keipd+9o3Ows
 d5didcrEHNSVx+C+AMiK/zKstBqYC/54nsA+MXO8wdvJisEf17Pmg5JToL/C0Q==
X-Gm-Gg: AZFdTZcAUkza1a88Ty2Ob+mgxAllIcRdcEfJuYu86mR/O7XLKNE6SSG/p4JPanty88e
 8YSKKtVcM/hSrEQR+7NVg8+S0GGpmNbHK7DwmPdfKuMfb9N/cCn5bSDvycxXzmDjIhyNxGyspD6
 j50dsPVROW9epWUwonSLZimNPLuksuG9cS8+VomTTbusw7FBGbE7nKNh4Iysv/uyGtPqVeYrbv6
 5RyKOYILRPyEBSZv8Dnrn8HJJIRdlQlFpdTHsc6PIsgQOp1TByEI7VI+bcwKOzEVi8GC39mOtwy
 kjVDeIxNSkToXdGDPtpZC2MQSB9N2cl8/ZvGeA0aUkhzZc7t+CrFzsVKUeGzZLPvUh56E8h0XcS
 u6/YoVDlUekDG1C5tv285Pmq6XdWqbIgOB4d8n+Z1PCTNjBM4hRzY9Nxir7kn76PS/L8RP51osx
 iYGcuz8R7ecgqo/6R4mmbUBMZRnHsGt/vBZKeNVntIa6MEt1AyGvgS8jl9SrnX/e3HUiTWR88e8
 T0xd2/wtP66/uh53Vx/qTjIreLH4MdjWiRjEqEplMrUg2co8h+eFts/jY0jYz69yWn8dSfF7fJG
 OmtPrLMpjWnZFfndEWvooaF2dx61UkmNkC0L8W8J/t5R9OfIlgQQ5Vs3r8VWK9dwmWp7cskraYz
 r0dFvAvt2fbvKDLq1fnQ98U8cdINgBUrVFYuEDYb7AhFOy8xp32cOLI8VH3o4hLVWIRABUjNh71
 RaNjAjAe92xwRwxQratdCCQVF3b1ZBQh+oHu8nQK6ngype14Y=
X-Received: by 2002:a05:6512:33cb:b0:5bf:d60a:5c60 with SMTP id
 2adb3069b0e04-5c1bc872b01mr12385228e87.55.1796134445531; 
 Tue, 01 Dec 2026 06:14:05 -0800 (PST)
Received: from precision7530-arch-roy.taild6993c.ts.net
 (12.79-161-109.customer.lyse.net. [79.161.109.12])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c1bd017803sm8833069e87.38.2026.12.01.06.14.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 06:14:04 -0800 (PST)
From: Roy Kollen Svendsen <roykollensvendsen@gmail.com>
To: buildroot@buildroot.org
Date: Tue,  1 Dec 2026 15:13:38 +0100
Message-ID: <20261201141345.546588-8-roykollensvendsen@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261201141345.546588-1-roykollensvendsen@gmail.com>
References: <20261201141345.546588-1-roykollensvendsen@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v3 7/7] support/testing: add Qt6 runtime tests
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
