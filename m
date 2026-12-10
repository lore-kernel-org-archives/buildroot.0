Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28897606A31A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 15:11:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=lXqML/4+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uZbXmgCv
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 05C54406B2;
	Thu, 10 Dec 2026 15:11:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id O8yZoKLSiPj3; Thu, 10 Dec 2026 15:11:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AED5740B46
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796915480;
	b=ezCMr20o85QYbBnwUaVZ99gyMA5hEwvkTBFfmUwvMYVr33/gD799wRc+nLLRrAQ2tFbd
	 RNxvu2oMpy8DMkyRuzAmZ0hGv1pvOsl+vzeBUByKbLv+riN+QhwHcRsotWoQP5Kt0+hvV
	 +rYzUCwGv5wkh+O64ZKjJ1D6Fw73aoX67d+N1Btp7HaNqmrED+1ky3a3+Z/yix28fbsqs
	 UzidIBib5+UFAcdiOhJDpJm6SBPlelV/f08a1RG2Xmj9YvJNCdiD040F8p0EJiXDOI/lO
	 n7taOD7r9ocBieud3IKQbJACKwTcEbolEmMfD6Bh41A6LsHtx/b5YYZkaI2/MQtkf9g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796915480;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=su9rInLdSRbbo8Nwsvi6wpsAEp41mzLMiNAWfve+/CU=;
	b=GhP2qpt0DeaGxNAHMlLIUtf2qAuyqk3dJzPK2tt22MA7VTEh6LljA857v1FiCq4rYnQM
	 LjGlJLV+mjwx+couTE38FN8KfdC9eGqS/lUvBsp2CYlZBpIjNcoQZ17wjQkrAZn2eRy8e
	 2axYxBohd345vVh8H8VF/nk7aDKX0F4aQ1XcxuAWyHeymB2+UATRaMYvHucsmh/W+8uGX
	 iOjEhItJaYc3azi2qdrqu5t/D4BRUAc6xZbCt7WgumuMXE0Jv7HsT/ILGugWg6mPX95Ix
	 z5EsmUSIuLXk/XvjIesFH+r5ijTOTKmBWauHWnb46WbPblVMO471cyzQxuVJ9dVRWIA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uZbXmgCv;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796915480;
	bh=su9rInLdSRbbo8Nwsvi6wpsAEp41mzLMiNAWfve+/CU=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=lXqML/4+QTmsaiCgS6Eov/3ol+50oOMipTkDKKqVKnBccsmdp96YQEZNT6mz8A2Ln
	 m96Xg/WhToNTBkbWSn6t0TlhDfg7ujp/seEe1qwqnCFz8yJaRE2bbNIkPy1LjMlX7I
	 Tr0MVvdA82feQtlTazu9pLh2ZdWU1ossCimqtb1FQ5ogPWqqtLLwoBzzK4/V3vEkFC
	 zhAyIK+5s6ilhR38hHnxn7WH6L5WVE1hk2zNLQSut6fBf5vHPLTXXY+mTKWLvNdwNm
	 QgzOczuHCCQrjTv6ihTXeZJGEbxLNPVkdoR2ZRNkg4biZOmOyWpiFJE0xhxJVWyIUn
	 g7ONMb4iv3jIw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AED5740B46;
	Thu, 10 Dec 2026 15:11:20 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 3C7D4478
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 15:11:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2EDE440B46
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 15:11:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BYyISUIs3csS for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 15:11:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DE590406B2
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32c; helo=mail-wm1-x32c.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=uZbXmgCv
Received: from mail-wm1-x32c.google.com (mail-wm1-x32c.google.com
 [IPv6:2a00:1450:4864:20::32c])
 by smtp4.osuosl.org (Postfix) with ESMTPS id DE590406B2
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 15:11:17 +0000 (UTC)
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4bc2532ec42so1934225e9.1
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 07:11:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796915476; x=1797520276; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=drnmOtxF7hzLbW0i5MgTxgCd2CAofD5jlnBoQYAmD/U=;
 b=uZbXmgCvYfFDLq7z1n0APS+N38GYxyEzxBU8MBKX0oKulufpiMJWIYF9QnyBAYQNeB
 9XzbX3O9LS1Oa+7tLiaUIMPOmjcvkh61pR4hnyoMiqvc8Ew+/3s0SksU1qs5lzOOG1AD
 WbMOenotl509ichz6SIb2S/xuLEsurM/sc0UvMc566+paqCyeYTmOcfP/FWlDDEsg56R
 R7WPSNCqKTLmxWd6UjZkw+8nJv1xXfYY29LKKpB9xEG+QYu6sDuHlTK0MhTvP2xqWFpl
 /EmD8+FVLce0Jxq4TD99YplcWNDdY6GjWmmXf+o39Sn98kP+T4GeRLzWmoc0nCMxBWwq
 Th4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796915476; x=1797520276;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=drnmOtxF7hzLbW0i5MgTxgCd2CAofD5jlnBoQYAmD/U=;
 b=x4rUOqGPkjBaPkwiORF3WGdPntc+jzVF6ku1LCHZv3JuJVBWQI8C8MwqgDOfX37oUY
 msX0JX3TdPx57JgjVUz+6jCgNxn4lHlQ/C4wu0Jz2pDpJDUYHzxQxBLnZiMd4rMau+5n
 GB5wa0qQL6iJrLHQfE9C+mJi/AbxTX3KL1PDZGjIGBrT69ootGWMrMBa83J6Hh2unSY1
 GNuB1SdIF6Nem7GJQSSBufvDt8U3PjiehPlV3lvXBhIpZPl/AmAjnJMtx9yC1EA0jf//
 hjUz+7ywt8Ow4bdh6W5bGf2CFpgTcMMPdoJHdO46gTOs3sS9UO3VsY6COBORcfafTjyA
 f4uA==
X-Gm-Message-State: APuU4Z/hkcVWpkGsKSiUnHnTzU4TH/geYRQc3P6noKJQA6Q9Oci2fKpe
 xNv1PL2TvWO62g4uAEAZwSevNyGsOTunR3tAss35feTmm8FH0PvPsvSJSlMp4r3Lgu0=
X-Gm-Gg: AZFdTZfyprtIT5nZt64+gQIMWHtbtASQXZ9Ir7eO7o4fIn/Ihr3QiRViOL2km5jy9ON
 XWcYtC0iFdDARi0oekUMXyrKP09hlvyDvhZyMUaIxbxW3lrvqExiqUgiWNtJ+OE9JHOIU70/n6l
 ZIvRXudFxfwfC7wcUTM6L20DzmeiKob9iMK1GNrNAoN6GZE1s++mC9hia3YI2B4ZIC+zjBNeRzZ
 WeM+vJfXpRpgijxMApPZVWEeWhfbHktHVatWv3W/0SjCx15WNXk1vTCVfv94dvmKiLsGBKYd9jI
 rlS37xPsMGJxlY6s0uIgft8ailkhpG4Haubcl9ghxbWA9hu+xo3nCTYDnNbGcQGTR8360yjwOXv
 l76hp6Ts3uiNFBXy28V5WxIF/u8F1UbeP4QFsQZbHavuMtsEvmJ2u51m4Ew5RJQRL8e9pfmqPhd
 FgMGc1KA4OFjd9UbibgPBG94GHdNaka0kXRDWchXMeir7wzhSy4OkdkF/LvExKGMsBBrkaf7EI5
 q2ze+8+qitM6A+W2UBUrHwB2REpuFb4lug0lVig1mK8hAzTAbgKuT8ZUPSYS7V42ivz6lXBK+tx
 xQQc277nqAmuuwJK4KjJlvUGNtJqIO3pSryKchgn3BKQWy2ntUA=
X-Received: by 2002:a05:600c:3507:b0:4bc:1cb3:ce9d with SMTP id
 5b1f17b1804b1-4bc1cb3cf17mr40453185e9.35.1796915475507; 
 Thu, 10 Dec 2026 07:11:15 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc1b4d6e31sm63857315e9.14.2026.12.10.07.11.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 07:11:15 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 16:11:08 +0100
Message-ID: <20261210151112.2421995-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210151112.2421995-1-angelo.compagnucci@gmail.com>
References: <20261209105712.154171-1-angelo.compagnucci@gmail.com>
 <20261210151112.2421995-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v7 1/5] package/python-shiboken6: new package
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

There are actually three projects combined in the PySide6 repo:
  - Shiboken6 (package/python-shiboken6): A C++/Python Binding Generator
  - PySide6 (package/python-pyside6): A C++/Python binding of Qt6
  - pyside-tools (Not Included): which contains pyside6-uic/pyside6-rcc

This package builds Shiboken6 from the release tarball:

- The host package builds the binding generator. The generator uses
  libclang, from host-clang, to read the C++ headers of the target.
- The target package builds the shiboken6 library and its Python
  module. The generated bindings need them at run time.

Qt for Python has the same version as Qt6. So the package is in
package/qt6/ and follows QT6_VERSION, like the other Qt6 modules.

Signed-off-by: Dylan Bespalko <dylan.bespalko@gmail.com>
Co-developed-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes v6 -> v7:
  - No change

Changes v5 -> v6:
  - Bump to 6.12.1, to follow Qt6. The license files are unchanged

Changes v4 -> v5:
  - No change

Changes v3 -> v4:
  - Split the patch in three: python-shiboken6, python-pyside6 and the
    runtime test
  - Bump to 6.11.3. The package moves to package/qt6/ and follows
    QT6_VERSION, like the other Qt6 modules
  - Download the release tarball from download.qt.io, not the git
    repository. It has an upstream hash, and python-pyside6 uses the
    same file
  - In 6.11 the generator is in sources/shiboken6_generator. The host
    package builds it. The target package builds only the library and
    the Python module
  - Drop the selects of host packages: a host package cannot be
    selected. Drop the select of BR2_PACKAGE_QT6_GL_SUPPORTS: it is a
    blind option
  - Depend on BR2_PACKAGE_LLVM_ARCH_SUPPORTS, for host-clang
  - DEVELOPERS: v3 added an entry for Dylan. v4 does not: the packages
    are now in package/qt6/, which already has maintainers. Dylan, tell
    me if you want to be listed

 package/qt6/Config.in                         |  1 +
 package/qt6/python-shiboken6/Config.in        | 12 ++++
 .../python-shiboken6/python-shiboken6.hash    |  9 +++
 .../qt6/python-shiboken6/python-shiboken6.mk  | 57 +++++++++++++++++++
 4 files changed, 79 insertions(+)
 create mode 100644 package/qt6/python-shiboken6/Config.in
 create mode 100644 package/qt6/python-shiboken6/python-shiboken6.hash
 create mode 100644 package/qt6/python-shiboken6/python-shiboken6.mk

diff --git a/package/qt6/Config.in b/package/qt6/Config.in
index 3117443af0..ee8863cf1f 100644
--- a/package/qt6/Config.in
+++ b/package/qt6/Config.in
@@ -44,6 +44,7 @@ menuconfig BR2_PACKAGE_QT6
 
 if BR2_PACKAGE_QT6
 
+source "package/qt6/python-shiboken6/Config.in"
 source "package/qt6/qt6base/Config.in"
 source "package/qt6/qt6charts/Config.in"
 source "package/qt6/qt6coap/Config.in"
diff --git a/package/qt6/python-shiboken6/Config.in b/package/qt6/python-shiboken6/Config.in
new file mode 100644
index 0000000000..6ded490baf
--- /dev/null
+++ b/package/qt6/python-shiboken6/Config.in
@@ -0,0 +1,12 @@
+config BR2_PACKAGE_PYTHON_SHIBOKEN6
+	bool "python-shiboken6"
+	depends on BR2_PACKAGE_PYTHON3
+	depends on BR2_PACKAGE_QT6
+	depends on BR2_PACKAGE_LLVM_ARCH_SUPPORTS # host-clang
+	select BR2_PACKAGE_PYTHON3_ZLIB # embedded signature support
+	help
+	  Shiboken6 generates the Python bindings of PySide6. This
+	  package installs its library and its Python module, which
+	  the bindings need at run time.
+
+	  https://doc.qt.io/qtforpython-6/shiboken6/index.html
diff --git a/package/qt6/python-shiboken6/python-shiboken6.hash b/package/qt6/python-shiboken6/python-shiboken6.hash
new file mode 100644
index 0000000000..c0d1217246
--- /dev/null
+++ b/package/qt6/python-shiboken6/python-shiboken6.hash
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
diff --git a/package/qt6/python-shiboken6/python-shiboken6.mk b/package/qt6/python-shiboken6/python-shiboken6.mk
new file mode 100644
index 0000000000..6433678d71
--- /dev/null
+++ b/package/qt6/python-shiboken6/python-shiboken6.mk
@@ -0,0 +1,57 @@
+################################################################################
+#
+# python-shiboken6
+#
+################################################################################
+
+# Qt for Python must have the same version as Qt6
+PYTHON_SHIBOKEN6_VERSION = $(QT6_VERSION)
+PYTHON_SHIBOKEN6_SITE = https://download.qt.io/official_releases/QtForPython/pyside6/PySide6-$(PYTHON_SHIBOKEN6_VERSION)-src
+PYTHON_SHIBOKEN6_SOURCE = pyside-setup-everywhere-src-$(PYTHON_SHIBOKEN6_VERSION).tar.xz
+PYTHON_SHIBOKEN6_LICENSE = \
+	LGPL-3.0 or GPL-2.0 or GPL-3.0 (library, module), \
+	GPL-3.0 with Qt-GPL-exception-1.0 (generator), \
+	BSD-3-Clause (cmake)
+PYTHON_SHIBOKEN6_LICENSE_FILES = \
+	LICENSES/BSD-3-Clause.txt \
+	LICENSES/GPL-2.0-only.txt \
+	LICENSES/GPL-3.0-only.txt \
+	LICENSES/LGPL-3.0-only.txt \
+	LICENSES/Qt-GPL-exception-1.0.txt
+PYTHON_SHIBOKEN6_CPE_ID_VENDOR = qt
+PYTHON_SHIBOKEN6_CPE_ID_PRODUCT = shiboken
+PYTHON_SHIBOKEN6_SUPPORTS_IN_SOURCE_BUILD = NO
+PYTHON_SHIBOKEN6_INSTALL_STAGING = YES
+
+# The target package builds the shiboken6 library and its Python
+# module. The host package builds the binding generator, which the
+# target package and python-pyside6 need at build time.
+PYTHON_SHIBOKEN6_SUBDIR = sources/shiboken6
+HOST_PYTHON_SHIBOKEN6_SUBDIR = sources/shiboken6_generator
+
+PYTHON_SHIBOKEN6_DEPENDENCIES = \
+	host-python-shiboken6 \
+	python3 \
+	qt6base
+
+PYTHON_SHIBOKEN6_CONF_OPTS = \
+	-DBUILD_TESTS=OFF \
+	-DQFP_SHIBOKEN_HOST_PATH=$(HOST_DIR) \
+	-DQFP_PYTHON_HOST_PATH=$(HOST_DIR)/bin/python3
+
+HOST_PYTHON_SHIBOKEN6_DEPENDENCIES = \
+	host-clang \
+	host-llvm \
+	host-python3 \
+	host-qt6base
+
+HOST_PYTHON_SHIBOKEN6_CONF_ENV = \
+	LLVM_INSTALL_DIR=$(HOST_DIR)
+
+# libxslt is only used to extract the documentation
+HOST_PYTHON_SHIBOKEN6_CONF_OPTS = \
+	-DBUILD_TESTS=OFF \
+	-DCMAKE_DISABLE_FIND_PACKAGE_LibXslt=ON
+
+$(eval $(cmake-package))
+$(eval $(host-cmake-package))
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
