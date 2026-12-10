Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99798606A31A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 15:11:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jLCOqoET;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jMnQTJ02
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 761D640B9E;
	Thu, 10 Dec 2026 15:11:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id C5oOZHN9Xm_2; Thu, 10 Dec 2026 15:11:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0C6DA40BA7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796915483;
	b=NxSrSUJ0M08zN0nnyQrDcHYMwCU2P0FE5uaHQKIAbN1t5pY7YqEAlQLXhMpHJIFwrDbv
	 I8IGqyr+b3Va7UHS/qvoQIfXjePvyCu17izQuvMx4x69wBHrzR8W84B7FnWx2QW557Ba+
	 OL6mdH8VJRVjzXohFOuwVPuU8xt+u7dvl5D3m21iIwwfOmiGyGHfecHxX/cT3B/VqR7dc
	 LGbEaEOrS5aQQU08uOGfhGCF0MnxTcslvi8YFN5AFGlMKCubaJmnfceMP/qUixf/lNWHu
	 TsoLe9pxrf7SuSfGeIgXX2Hmhyi3xhSuvXm+vs7ewFlvmc3hkGOhYDGkKpWX59+Su+A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796915483;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=+D4bPrwnzNme/vLjiVpCnQFR7/+Kv8OtykJQaHaeJiM=;
	b=N1xxRl5eMb1ztMV0Alc1rGDovwh9jCnfoTn1dmWAgvGNdvFrB2rQeNewrZ+fAGFo9egu
	 2GUZtP+VdKd746tjhJhBSazPAelid97885t+GE1vFbfVpvXdhWylP+9WbOq0GO7DdBlzo
	 GY6G2g+QhzRZ4/UPlFyWmcnmOacuNITlksajlVShg/csG6ZuVsp7F+aCS6SHY6jFtgm97
	 hpm2jBbousJACcpVNNmEHDzj1R1lh/Cg1Pc7cLQB3/uDLCRKk4Qfq5w+9vYjJSSCxBFj9
	 PQ0glqEwdnZvJaQ80yAafij55gI6xlWr+rQVf1D5E2SuEqj2/cZE0QGeH2m9V23FjZw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796915483;
	bh=+D4bPrwnzNme/vLjiVpCnQFR7/+Kv8OtykJQaHaeJiM=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=jLCOqoETgHU3DYUj+2mP/8OQqwTRS3tbS9SORF2Ci8m+uCmpy1aDRgvADfQXCTZlK
	 zAlnUgnnUVAsCtOvFc0FYMd3zkmoTPKBd0QTR6sTsrf9n48wi+p8gvEDzotRx+u2f1
	 6Lo4U1AAG0gNxDq4JS8uLZjttdLWdY0dbYKoCSMW+PK0Dn81ej5pse8pJu8S39/6nk
	 W3PSqo1ldTEKxcQQlnncWAeXQQ1dQ9lu47StbN4/RtGAfObJH4dCF7fquFpVSt61TW
	 4ZNNUfL0XYdHQaz47Jdx2sbQMF7HyMeHRix0ZuRH4o46QbqWg5WZK6Z6i97VD70aHx
	 UpTUeLPFuXjiw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0C6DA40BA7;
	Thu, 10 Dec 2026 15:11:23 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id E961B426
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 15:11:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id DB2D682020
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 15:11:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PnQf4HR1xkNa for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 15:11:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6BEDD8201E
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32d; helo=mail-wm1-x32d.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=jMnQTJ02
Received: from mail-wm1-x32d.google.com (mail-wm1-x32d.google.com
 [IPv6:2a00:1450:4864:20::32d])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6BEDD8201E
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 15:11:18 +0000 (UTC)
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-4bc1e2f1123so8816865e9.3
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 07:11:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796915477; x=1797520277; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qoZiXzL92Ayejahb8PI3jvnYdVZ78k237tOjP/baBDk=;
 b=jMnQTJ02rNkizWriRMuW14kZ15Ptp059vc+48tAyLNMIf0lMEz96JB8UA9uny9R0Gu
 zoqXnI5LrR5NXQXX2pwPHwI+MkAXLFYewpLGnANT6wxmB7kpH70H/XDqkt876P1vSoQe
 MxR/ULyig/jH0S7pApBq4KlnsRHxnTaJjetyhwrjI9Kr1QfBeaBTTMe61XuFuZkj6HB7
 CKSxBWm00mUZnTVOYYP7FSOfiDv9ol96QlIgfSuBPFvbzbB4e/dwtEZMJbFkG6nKJlz6
 bFnFXmOLxbO5+rGlMbO7CrfqvqdVl+4KJ25x4bhldbxcPY/StE8zr42WUm3r3LIudY7n
 kvbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796915477; x=1797520277;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=qoZiXzL92Ayejahb8PI3jvnYdVZ78k237tOjP/baBDk=;
 b=RqLxdTZi2NvV357LBM16ViTRLDgYkqpVfzz+YHkqOEWSAiUgj/Dr0UUorkmAv6Yd5A
 YD8jM9EpiVBTW3ANy50vnamU00eczBHmnq/TKXN0eA6aIEd97OaOXle8lB/MN9rPcLXY
 TedohMV0PhEfx/tu164l2oiOyH0pF7x5h7r7bFnZk34aqiui7alyyktXpYPwAQACcFMQ
 1C4sfPG7JGhVZslpMUUTDRk9p1oLkDqwK9UFlea9GwH3sJupgn2cAF/AvlBKfqRzafOh
 KonmQuAHaRuSiVKWVh5o5W+u/FPBMvIdd3OAd8VDZTFfTDcoD1v4RdLbt6v69HqtTy+C
 tLyA==
X-Gm-Message-State: APuU4Z/hrpEDhDfmdhZ0stdqw1MoDUYeOju7zF8pmM2+Y47AWsSl7PML
 x2o6RkYh6hpp/jnbIJ8N9amm31AAAF6UdMg3Jvy1/BL27mlKghDCI6kx9VU+GfNFABw=
X-Gm-Gg: AZFdTZeS98xK6TWB2J7UStwt6q0yEhqMS9RwwcaLrMbBPIW2zOYUpn4XblED3zmRSRg
 qfhneQClQpmDlW8MRzg/jPnIvZCAYdut8sCkaKjksQXPkXy6Zb3m6CzbWk2td2jfipbzu4z0ScQ
 x56YlU5wK8v7bm4SRrQnQc6lRah9Md7cEw5Y3kjK3V5xv1ZPKc3+fuP7+OwNqqa72XS5JBwAGav
 xATtQHbeEFekcOZ6vDm+2WX15Uh9lysHsNkZjz6LHD9s+EmlU+GuNsJcOWnSC4I2WJvHESW9lXc
 vNtSdkLbBXfFcswTHbsiccxr2rX69YiHn99/6uBo2PMwqwJW6MeX1e5J6Oa9/ql3F23ygOzpb3X
 EB4Sopsy0zgSE34/KIZtRLBR1aQPZvF4D+RAZvoFN9nc4x6y6KZfm8cGQ2WdBO6zSJi3kp7n49H
 gR3B2tBk6LtvN6SkewBstY69ToSmu8U+85feCkW/nn35Qr7671nFWNAK9Zi7F3S/iEBxkhE1u1G
 VnzJPf0WTsH2+GS1ednRzrgs+NoMRldOGHTQNQQsPwHRRkdBZIocTV8lYz7LJ98R7dg2GkcgZx3
 A7zZqeREZfCOzB44TxoeuAUKTVh//66LDs0KRxyDTji5tP+hNKk=
X-Received: by 2002:a05:600c:3f19:b0:4bb:a60e:a316 with SMTP id
 5b1f17b1804b1-4bc0ed18613mr115160525e9.12.1796915476716; 
 Thu, 10 Dec 2026 07:11:16 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc1b4d6e31sm63857315e9.14.2026.12.10.07.11.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 07:11:16 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 16:11:09 +0100
Message-ID: <20261210151112.2421995-3-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210151112.2421995-1-angelo.compagnucci@gmail.com>
References: <20261209105712.154171-1-angelo.compagnucci@gmail.com>
 <20261210151112.2421995-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v7 2/5] package/python-pyside6: new package
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>,
 Roy Kollen Svendsen <roykollensvendsen@gmail.com>,
 Dylan Bespalko <dylan.bespalko@gmail.com>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Dylan Bespalko <dylan.bespalko@gmail.com>

PySide6 is the official Python binding of Qt6, from the Qt for Python
project. It is built with the Shiboken6 generator, from the same
release tarball.

The bindings are built only for the Qt6 modules that are enabled in
the configuration.

A PySide6 program needs a Qt platform plugin. Select one with
BR2_PACKAGE_QT6BASE_DEFAULT_QPA at build time, or with the
QT_QPA_PLATFORM environment variable at run time.

pyside-tools is not packaged. It holds pyside6-uic and pyside6-rcc,
but the Qt host tools do the same job and write Python code:

  $(HOST_DIR)/libexec/uic -g python
  $(HOST_DIR)/libexec/rcc -g python

Buildroot has Python bindings for Qt5 only, in python-pyqt5. This
package adds the bindings for Qt6.

Signed-off-by: Dylan Bespalko <dylan.bespalko@gmail.com>
Co-developed-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes v6 -> v7:
  - No change

Changes v5 -> v6:
  - Bump to 6.12.1, like python-shiboken6
  - Fix the license string: GPL-3.0 with the Qt exception covers
    a QtOpenGL header, not tools; the BSD-3-Clause files are cmake
    files, the examples are not built

Changes v4 -> v5:
  - No change

Changes v3 -> v4:
  - Split from the python-shiboken6 patch
  - Bump to 6.11.3. The package moves to package/qt6/, follows
    QT6_VERSION and uses the tarball of python-shiboken6
  - Depend on BR2_PACKAGE_QT6_GL_SUPPORTS instead of selecting it: it
    is a blind option. Depend on BR2_PACKAGE_LLVM_ARCH_SUPPORTS too
  - Drop --compiler-path=$(HOST_DIR)/bin/clang: shiboken already uses
    the cross compiler in a cross build. Drop STANDALONE=ON: it is for
    wheels that bundle Qt
  - Fix the condition of OpenGLWidgets. Add the Quick modules only when
    qt6declarative has Quick support
  - Keep the upstream order of the modules in MODULES: they are built
    in that order
  - Help text: point to "uic -g python" and "rcc -g python" instead of
    pyside-tools [Dylan Bespalko]
  - DEVELOPERS: v3 added an entry for Dylan. v4 does not: the packages
    are now in package/qt6/, which already has maintainers. Dylan, tell
    me if you want to be listed

 package/qt6/Config.in                         |  1 +
 package/qt6/python-pyside6/Config.in          | 32 +++++++
 .../qt6/python-pyside6/python-pyside6.hash    |  9 ++
 package/qt6/python-pyside6/python-pyside6.mk  | 86 +++++++++++++++++++
 4 files changed, 128 insertions(+)
 create mode 100644 package/qt6/python-pyside6/Config.in
 create mode 100644 package/qt6/python-pyside6/python-pyside6.hash
 create mode 100644 package/qt6/python-pyside6/python-pyside6.mk

diff --git a/package/qt6/Config.in b/package/qt6/Config.in
index ee8863cf1f..25a3b3f234 100644
--- a/package/qt6/Config.in
+++ b/package/qt6/Config.in
@@ -44,6 +44,7 @@ menuconfig BR2_PACKAGE_QT6
 
 if BR2_PACKAGE_QT6
 
+source "package/qt6/python-pyside6/Config.in"
 source "package/qt6/python-shiboken6/Config.in"
 source "package/qt6/qt6base/Config.in"
 source "package/qt6/qt6charts/Config.in"
diff --git a/package/qt6/python-pyside6/Config.in b/package/qt6/python-pyside6/Config.in
new file mode 100644
index 0000000000..1b1a2ecc04
--- /dev/null
+++ b/package/qt6/python-pyside6/Config.in
@@ -0,0 +1,32 @@
+config BR2_PACKAGE_PYTHON_PYSIDE6
+	bool "python-pyside6"
+	depends on BR2_PACKAGE_PYTHON3
+	depends on BR2_PACKAGE_QT6
+	depends on BR2_PACKAGE_QT6_GL_SUPPORTS # QtGui OpenGL classes
+	depends on BR2_PACKAGE_LLVM_ARCH_SUPPORTS # python-shiboken6
+	select BR2_PACKAGE_PYTHON_SHIBOKEN6
+	select BR2_PACKAGE_QT6BASE_GUI
+	select BR2_PACKAGE_QT6BASE_OPENGL
+	select BR2_PACKAGE_QT6BASE_WIDGETS
+	select BR2_PACKAGE_OPENSSL if BR2_PACKAGE_QT6BASE_NETWORK # QtNetwork SSL classes
+	help
+	  Qt for Python: the official Python bindings of Qt6.
+
+	  The bindings cover the Qt6 modules that are enabled.
+
+	  A PySide6 program needs a Qt platform plugin. Select one
+	  with BR2_PACKAGE_QT6BASE_DEFAULT_QPA at build time, or with
+	  the QT_QPA_PLATFORM environment variable at run time.
+
+	  pyside6-uic and pyside6-rcc are not installed. To convert
+	  .ui and .qrc files to Python, use the Qt tools:
+	  "$(HOST_DIR)/libexec/uic -g python" and
+	  "$(HOST_DIR)/libexec/rcc -g python".
+
+	  https://doc.qt.io/qtforpython-6/
+
+comment "python-pyside6 needs an OpenGL-capable backend"
+	depends on BR2_PACKAGE_PYTHON3
+	depends on BR2_PACKAGE_QT6
+	depends on BR2_PACKAGE_LLVM_ARCH_SUPPORTS
+	depends on !BR2_PACKAGE_QT6_GL_SUPPORTS
diff --git a/package/qt6/python-pyside6/python-pyside6.hash b/package/qt6/python-pyside6/python-pyside6.hash
new file mode 100644
index 0000000000..c0d1217246
--- /dev/null
+++ b/package/qt6/python-pyside6/python-pyside6.hash
@@ -0,0 +1,9 @@
+# From https://download.qt.io/official_releases/QtForPython/pyside6/PySide6-6.12.1-src/pyside-setup-everywhere-src-6.12.1.tar.xz.sha256
+sha256  0aa1cc6fccad1a3d326c01a793597d2c7cc9c81a9da2c2dd37e5d0bab04f2300  pyside-setup-everywhere-src-6.12.1.tar.xz
+
+# Hash for license files
+sha256  62803a6fcceef9091a129d7293d2469ea332b35d30f5e1bc4c628a9f35f3d29c  LICENSES/BSD-3-Clause.txt
+sha256  8177f97513213526df2cf6184d8ff986c675afb514d4e68a404010521b880643  LICENSES/GPL-2.0-only.txt
+sha256  8ceb4b9ee5adedde47b31e975c1d90c73ad27b6b165a1dcd80c7c545eb65b903  LICENSES/GPL-3.0-only.txt
+sha256  da7eabb7bafdf7d3ae5e9f223aa5bdc1eece45ac569dc21b3b037520b4464768  LICENSES/LGPL-3.0-only.txt
+sha256  40678d338ce53cd93f8b22b281a2ecbcaa3ee65ce60b25ffb0c462b0530846b2  LICENSES/Qt-GPL-exception-1.0.txt
diff --git a/package/qt6/python-pyside6/python-pyside6.mk b/package/qt6/python-pyside6/python-pyside6.mk
new file mode 100644
index 0000000000..05120940d3
--- /dev/null
+++ b/package/qt6/python-pyside6/python-pyside6.mk
@@ -0,0 +1,86 @@
+################################################################################
+#
+# python-pyside6
+#
+################################################################################
+
+# Qt for Python must have the same version as Qt6
+PYTHON_PYSIDE6_VERSION = $(QT6_VERSION)
+PYTHON_PYSIDE6_SITE = https://download.qt.io/official_releases/QtForPython/pyside6/PySide6-$(PYTHON_PYSIDE6_VERSION)-src
+PYTHON_PYSIDE6_SOURCE = pyside-setup-everywhere-src-$(PYTHON_PYSIDE6_VERSION).tar.xz
+PYTHON_PYSIDE6_DL_SUBDIR = python-shiboken6
+PYTHON_PYSIDE6_SUBDIR = sources/pyside6
+PYTHON_PYSIDE6_LICENSE = \
+	LGPL-3.0 or GPL-2.0 or GPL-3.0 (bindings), \
+	GPL-3.0 with Qt-GPL-exception-1.0 (QtOpenGL header), \
+	BSD-3-Clause (cmake)
+PYTHON_PYSIDE6_LICENSE_FILES = \
+	LICENSES/BSD-3-Clause.txt \
+	LICENSES/GPL-2.0-only.txt \
+	LICENSES/GPL-3.0-only.txt \
+	LICENSES/LGPL-3.0-only.txt \
+	LICENSES/Qt-GPL-exception-1.0.txt
+PYTHON_PYSIDE6_CPE_ID_VENDOR = qt
+PYTHON_PYSIDE6_CPE_ID_PRODUCT = pyside
+PYTHON_PYSIDE6_SUPPORTS_IN_SOURCE_BUILD = NO
+PYTHON_PYSIDE6_INSTALL_STAGING = YES
+
+PYTHON_PYSIDE6_DEPENDENCIES = \
+	host-python-shiboken6 \
+	python-shiboken6 \
+	qt6base
+
+# The modules are built in the order of this list, and a module needs
+# the ones before it. Keep the order of ALL_ESSENTIAL_MODULES and
+# ALL_OPTIONAL_MODULES in sources/pyside6/cmake/PySideHelpers.cmake.
+PYTHON_PYSIDE6_MODULES = \
+	Core \
+	Gui \
+	Widgets \
+	$(if $(BR2_PACKAGE_QT6BASE_PRINTSUPPORT),PrintSupport) \
+	$(if $(BR2_PACKAGE_QT6BASE_SQL),Sql) \
+	$(if $(BR2_PACKAGE_QT6BASE_NETWORK),Network) \
+	$(if $(BR2_PACKAGE_QT6BASE_TEST),Test) \
+	$(if $(BR2_PACKAGE_QT6BASE_CONCURRENT),Concurrent) \
+	$(if $(BR2_PACKAGE_QT6BASE_DBUS),DBus) \
+	$(if $(BR2_PACKAGE_QT6BASE_XML),Xml) \
+	OpenGL \
+	OpenGLWidgets
+
+ifeq ($(BR2_PACKAGE_QT6DECLARATIVE),y)
+PYTHON_PYSIDE6_DEPENDENCIES += qt6declarative
+PYTHON_PYSIDE6_MODULES += Qml
+ifeq ($(BR2_PACKAGE_QT6DECLARATIVE_QUICK),y)
+PYTHON_PYSIDE6_MODULES += \
+	Quick \
+	QuickControls2 \
+	$(if $(BR2_PACKAGE_QT6BASE_TEST),QuickTest) \
+	QuickWidgets
+endif
+endif
+
+ifeq ($(BR2_PACKAGE_QT6SERIALPORT),y)
+PYTHON_PYSIDE6_DEPENDENCIES += qt6serialport
+PYTHON_PYSIDE6_MODULES += SerialPort
+ifeq ($(BR2_PACKAGE_QT6SERIALBUS),y)
+PYTHON_PYSIDE6_DEPENDENCIES += qt6serialbus
+PYTHON_PYSIDE6_MODULES += SerialBus
+endif
+endif
+
+ifeq ($(BR2_PACKAGE_QT6SVG),y)
+PYTHON_PYSIDE6_DEPENDENCIES += qt6svg
+PYTHON_PYSIDE6_MODULES += Svg SvgWidgets
+endif
+
+# The Qt headers are in the sysroot, so shiboken takes them for system
+# headers and skips them. PYSIDE_TREAT_QT_INCLUDE_DIRS_AS_NON_SYSTEM
+# makes it process them.
+PYTHON_PYSIDE6_CONF_OPTS = \
+	-DBUILD_TESTS=OFF \
+	-DMODULES="$(subst $(space),;,$(strip $(PYTHON_PYSIDE6_MODULES)))" \
+	-DPYSIDE_TREAT_QT_INCLUDE_DIRS_AS_NON_SYSTEM=ON \
+	-DQFP_SHIBOKEN_HOST_PATH=$(HOST_DIR) \
+	-DQFP_PYTHON_HOST_PATH=$(HOST_DIR)/bin/python3
+
+$(eval $(cmake-package))
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
