Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 664C7606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 10:39:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=KVC3iffP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gt7et9CQ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C98D180BF5;
	Fri,  1 Jan 2027 10:39:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id P-mm4FLWt6n9; Fri,  1 Jan 2027 10:39:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 498FF80BE5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798799970;
	b=FDg1w+nn9dMdwdlrk7qwKZPslM6mKOcpERwazhDrHxrLF3n2VdgWXlHFhrHYqJornobA
	 BExlI+L4ZaoQWxJcjtnhZPC01vs8bg6zWEdZ7hxkRH6bWA6TrcjZ8JtjA5yWymjHSCv7V
	 LIWlcOrB7p9Be5bti1nF1DbJEBYgfjwrSg6lsR6DjPg9epnNoPFDK2o0OmqX1rW/bSJsM
	 EJWbe7+sjPNxZH/0mBPzEb+GcPLu81khvwE8XCW0exb5S2vqOuVx+1MhA6czx176nB5p9
	 WQN8QY6C8Jci86HvrgBOCsYeYs9hBfyd6V2LVHOBcqgzJAb59r+aRMxz1dLoZ44PYlQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798799970;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=2+RKk+FHocDQC2SojidVpXCKiUBdquGOvaA5AzORUJs=;
	b=B40UthQYZ44EN2iwyYKk0fbR1zChkhX3iLRLjzLIdF4XD8oJDbTTApD2c4GM+M58jMl1
	 bNSYVmUwF/zwjw6OjR2nW8UFwAYQTsttbkVy8JwOJ5GKQ1khp7beqKq2dkKvQlRnELoqF
	 o6nOR2beRIQwvZKd+vFLfiAQwNt7XObjRIiHVLRqtQ6CQZfDsXZGrxUzFvkdTIyownyKf
	 8YVZAtGvNOgJYg6FjKrhrJtcnjhn2jJUKtNGxyvQi17elktKy0S8XXxueu9xSIgFJUmRF
	 Pj0/RU4JwERYwfFMDvLEe9SORMewjT9Wq5S4di2ZDM1/4L9KuKFQDpKBXxHh6MVDyLA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gt7et9CQ;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798799970;
	bh=2+RKk+FHocDQC2SojidVpXCKiUBdquGOvaA5AzORUJs=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=KVC3iffPahn1nx/H9gp91HQO4yuBg1AF1SZ27/Be3a3G2TWwVw35Xz4uacrr65M/e
	 Uo3Pen/bYR7qIji9xT9bhud9aolF7tnqaoCXHUe1vA6DsGmTcte7XUs3YRLwKbowUZ
	 DisBrmDnRO2k19Ey7ODrl6b864dqmbq9MfV2stWknhmZPDwek5xduIDoDWWv3108sP
	 P5/3cvp9miqbzXftChTKCDA9gl5GjYEgxSRG3YIFkZ53gikQ/YX4yOyFIVBUKdvtce
	 VMCf4n8l6xIR4QkI/GVxb7FbXbKHJ9Zkf5aCSVe3czK/wRVi90BbOM8uAJpUpA6Wf4
	 poAUWlbPZEuuQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 498FF80BE5;
	Fri,  1 Jan 2027 10:39:30 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 78EC0E2E
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 10:39:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 69CA380BE5
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 10:39:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OSK4vQMqbRFT for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 10:39:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 46B1380BDB
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::432"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::432; helo=mail-wr1-x432.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=Gt7et9CQ
Received: from mail-wr1-x432.google.com (mail-wr1-x432.google.com
 [IPv6:2a00:1450:4864:20::432])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 46B1380BDB
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 10:39:27 +0000 (UTC)
Received: by mail-wr1-x432.google.com with SMTP id
 ffacd0b85a97d-4eff2ca98bdso5310555f8f.2
 for <buildroot@buildroot.org>; Fri, 01 Jan 2027 02:39:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798799966; x=1799404766; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=L6sUh4qRKA0SlWzRbHFHasyhlQLnk/CXUkZIj+FEeME=;
 b=Gt7et9CQVk0KGuPMWzizaikoVXSlJeIlTxgXEH3MsTgorvD7wowaLgMMQD5bgA1cIv
 UqSFIGHjuS7i+V/Aya0z03XOULiN8ft5KPTqq14uFB+eQhUDMBM9yoYRm3NNhc4yMQFS
 Pd/WRhx2RUHTtRx+s0MWbXjeHC0Yw5oI2PR2FD6cfd0Ydn0eLrGU6RhyQloAbK0VogWB
 EBhpwiLIKK7tFw3ciesW2J0KvPzRlEk+j/6M9b3WPvF/mc3ALvArSgcP0qdKdZVqhQxI
 jUbefH9+fsnpgvlVzO07JQa6I/9ZMMBNRY37AxgthNK8UE0S6H6pk/D/Ohc7xJZunbKz
 +TfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798799966; x=1799404766;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=L6sUh4qRKA0SlWzRbHFHasyhlQLnk/CXUkZIj+FEeME=;
 b=MaHMDCqBXnBeteOIMbOy8hRvdnTSuDnMMzTLj+fl/RTSWPwOJfXs7C5Iob+gjFcCDE
 di1a98IKtvlpmQyCw3ErK93y7Yusy9mWU/FeTBEyX/qMMsgJUpbBKmQbCQOKh4OXFWb+
 Ky1nJaLy4JUOR54cSfAU6/pJRRds0A3faP3iJ17jRBh0y/MxuiPr1MGkysN5HLcrtFsD
 HoxDnNMGMucpaMu1VDOtxgwFZ2hthtgWQHfu9LM9T8Jdf8Y1cq/L4OEvyasxvSOoLumx
 Gr4Bnm2aZb0AG68xT5hqpCe4Th3Dtz/FkUYZ4TkPQJ1LtWRvubuMZTgntSThS0fo41wW
 UHhw==
X-Gm-Message-State: AB4q+uHqR+1fayT75pXwKUR6PQOI+dWixceCUbvmon1Q16sVJiyxAfrA
 g7BWOxLM3PML5dGvfxc9iwOmBeaDOqhPcpowpUgQCHCZGSCUuH+W6DUgwvT8GQ==
X-Gm-Gg: AZFdTZdnwImklaOsrdM9j8lvr3CHPozQD8Jy6w2obkBbjZXV9xhAsyrEGJMrkY2+L+Z
 gMKJLGgUntdtIhnwzJZ++OPZ0NERwA4O8nIllOM/MvUZzv/oPeAmX12lfIoSfAOt5aHYnWypCqw
 Y6/Szk082mgteI4MeU9MkyDoohzR1hFR5SPVdcQ2F5Ca0C81B6b0ycxhnFEG0tyUtY4lp8c1oMr
 SZ4utHVmberTyoNf922Stgo6zJQDQkVJrDfqE0Z0Rh23EPpnMf2vQjAGDGjvkkITCzPD8PVx+pt
 XO0Ve/iPgjyuIcp2tuooa4FSuNRP9kq6K/FyOXwzCa8ZUzJzzccxy8y1KSvUsXmaBZIO0at7PA7
 wnS/EKuMJhUVlP5HZUsfPIYSxd2o2hBxsIY/2TpuB+SzUzlT+/ooTlkxyljsluDf97DCLRfBE2W
 rFzT2kPwaT7q6b/6pL+f62SVCi+txvspKHsWZN+JeZTgbAf2zP/50kiUY5l/n1NDZsdtl4fWEu9
 4/scZa84+kCdXchRh4OXaXYjs+tVJh9l51VY4WP4L++9UryO3JR7sJ81javV0kJOoABLmw+UlAY
 kJibkV4qcLOqDuDfC71WigboZp2aEB2IXXLEwg7lOjBIbGCN0Oim2nvnIjprIoj1pK80N24d
X-Received: by 2002:a5d:5f92:0:b0:4f1:6d66:1e53 with SMTP id
 ffacd0b85a97d-4f16d661f83mr22290526f8f.42.1798799965830; 
 Fri, 01 Jan 2027 02:39:25 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f16cdb738dsm29244588f8f.22.2027.01.01.02.39.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 02:39:25 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Cc: Roy Kollen Svendsen <roykollensvendsen@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Date: Fri,  1 Jan 2027 11:39:23 +0100
Message-ID: <20270101103923.1939604-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-pyside6: make QtGui optional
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PySide6 looks for QtGui in every build, even when only the QtCore
bindings are built. Because of this, the package always selected QtGui.
A system without a display had to build and install it for nothing.

Add a patch that looks for QtGui only when its bindings
are built. Build the QtGui bindings only when
BR2_PACKAGE_QT6BASE_GUI is enabled.

The QtSql and QtTest bindings need QtWidgets, and QtWidgets needs QtGui.
Select QtGui for these two.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 ...Gui-only-when-its-bindings-are-built.patch | 60 +++++++++++++++++++
 package/qt6/python-pyside6/Config.in          |  3 +-
 package/qt6/python-pyside6/python-pyside6.mk  |  2 +-
 3 files changed, 63 insertions(+), 2 deletions(-)
 create mode 100644 package/qt6/python-pyside6/0001-CMake-Require-QtGui-only-when-its-bindings-are-built.patch

diff --git a/package/qt6/python-pyside6/0001-CMake-Require-QtGui-only-when-its-bindings-are-built.patch b/package/qt6/python-pyside6/0001-CMake-Require-QtGui-only-when-its-bindings-are-built.patch
new file mode 100644
index 0000000000..b75778b9ac
--- /dev/null
+++ b/package/qt6/python-pyside6/0001-CMake-Require-QtGui-only-when-its-bindings-are-built.patch
@@ -0,0 +1,60 @@
+From 55cb3e22be9ea54ad2ff55b4291d7b6a794f5229 Mon Sep 17 00:00:00 2001
+From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
+Date: Tue, 29 Dec 2026 22:29:35 +0100
+Subject: [PATCH] CMake: Require QtGui only when its bindings are built
+
+Building only QtCore failed when Qt was configured without QtGui:
+
+  cmake -DMODULES=Core ...
+  Failed to find required Qt component "Gui".
+
+QtCore does not need QtGui. PySideSetup.cmake looked for Gui and
+GuiPrivate in every build, but only the bindings that use the private
+headers of QtGui need them.
+
+Look for GuiPrivate where its include directories are read, when the
+Gui module is collected. Gui itself is already found together with the
+other modules.
+
+Amends e5b3dcfe685bf250d25f48111db289c175b112cc.
+
+Pick-to: 6.12
+Change-Id: I6dda91f2ac5a42b5c684c52ba968d5a2ca9098b1
+
+Upstream: https://codereview.qt-project.org/c/pyside/pyside-setup/+/803450
+
+Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
+---
+ sources/pyside6/cmake/PySideHelpers.cmake | 1 +
+ sources/pyside6/cmake/PySideSetup.cmake   | 3 +--
+ 2 files changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/sources/pyside6/cmake/PySideHelpers.cmake b/sources/pyside6/cmake/PySideHelpers.cmake
+index f5b11195a..eca4212ab 100644
+--- a/sources/pyside6/cmake/PySideHelpers.cmake
++++ b/sources/pyside6/cmake/PySideHelpers.cmake
+@@ -259,6 +259,7 @@ macro(collect_module_if_found shortname)
+                             INTERFACE_INCLUDE_DIRECTORIES)
+         # Find QtGui private headers for exposing some QPA classes
+         if("${shortname}" STREQUAL "Gui")
++            find_package(Qt6 REQUIRED COMPONENTS GuiPrivate)
+             get_target_property(Qt6${shortname}_PRIVATE_INCLUDE_DIRS
+                                 Qt6::${shortname}Private
+                                 INTERFACE_INCLUDE_DIRECTORIES)
+diff --git a/sources/pyside6/cmake/PySideSetup.cmake b/sources/pyside6/cmake/PySideSetup.cmake
+index 00707f883..7bde2d6be 100644
+--- a/sources/pyside6/cmake/PySideSetup.cmake
++++ b/sources/pyside6/cmake/PySideSetup.cmake
+@@ -109,8 +109,7 @@ if(QFP_QT_HOST_PATH)
+         endif()
+     endif()
+ endif()
+-# Find QtGui private headers for exposing some QPA classes
+-find_package(Qt6 REQUIRED COMPONENTS Core CorePrivate Gui GuiPrivate)
++find_package(Qt6 REQUIRED COMPONENTS Core CorePrivate)
+ 
+ add_definitions(${Qt${QT_MAJOR_VERSION}Core_DEFINITIONS})
+ 
+-- 
+2.53.0
+
diff --git a/package/qt6/python-pyside6/Config.in b/package/qt6/python-pyside6/Config.in
index 3fe4bad8fb..8131d5b321 100644
--- a/package/qt6/python-pyside6/Config.in
+++ b/package/qt6/python-pyside6/Config.in
@@ -3,7 +3,8 @@ config BR2_PACKAGE_PYTHON_PYSIDE6
 	depends on BR2_PACKAGE_PYTHON3
 	depends on BR2_PACKAGE_LLVM_ARCH_SUPPORTS # python-shiboken6
 	select BR2_PACKAGE_PYTHON_SHIBOKEN6
-	select BR2_PACKAGE_QT6BASE_GUI # required by the build system
+	select BR2_PACKAGE_QT6BASE_GUI if BR2_PACKAGE_QT6BASE_SQL # QtWidgets
+	select BR2_PACKAGE_QT6BASE_GUI if BR2_PACKAGE_QT6BASE_TEST # QtWidgets
 	select BR2_PACKAGE_QT6BASE_NETWORK if BR2_PACKAGE_QT6DECLARATIVE # QtQml
 	select BR2_PACKAGE_QT6BASE_WIDGETS if BR2_PACKAGE_QT6BASE_SQL # QtSql
 	select BR2_PACKAGE_QT6BASE_WIDGETS if BR2_PACKAGE_QT6BASE_TEST # QtTest
diff --git a/package/qt6/python-pyside6/python-pyside6.mk b/package/qt6/python-pyside6/python-pyside6.mk
index f2f09c6045..6d685a1ab3 100644
--- a/package/qt6/python-pyside6/python-pyside6.mk
+++ b/package/qt6/python-pyside6/python-pyside6.mk
@@ -35,7 +35,7 @@ PYTHON_PYSIDE6_DEPENDENCIES = \
 # sources/pyside6/cmake/PySideHelpers.cmake.
 PYTHON_PYSIDE6_MODULES = \
 	Core \
-	Gui \
+	$(if $(BR2_PACKAGE_QT6BASE_GUI),Gui) \
 	$(if $(BR2_PACKAGE_QT6BASE_WIDGETS),Widgets) \
 	$(if $(BR2_PACKAGE_QT6BASE_PRINTSUPPORT),PrintSupport) \
 	$(if $(BR2_PACKAGE_QT6BASE_SQL),Sql) \
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
