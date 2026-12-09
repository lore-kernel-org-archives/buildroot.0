Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7FCE606A31D
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 10:57:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=sueF9Rr9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gNN8Gksd
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 79FDC80748;
	Wed,  9 Dec 2026 10:57:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2owp2WVX_X7I; Wed,  9 Dec 2026 10:57:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0A2CB80618
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796813841;
	b=O+QgZwj+/oKPrnS15gvFixadPxpxczxymUDSwo4DGzLaSI/6wtc2Iw6w6pPIkkCF5j5Q
	 quTcg2Ykd2F8QbLadDOOJ4C1RmlHg9Xx4+FBJdz3KjaJGvKnQWomPyqlulygTOUx/1qii
	 8Smqy8z1bHYVHj5fFsKhdRzmM5SEosfW6i+ewcqVD/eJaddemfwjquCPcACIq9vVZFXPM
	 PFWeFrxroj4+0a81HAuZbvfMipc9ncSlrxN+NOrZYSS8zaaaoNf5+1C3Gw08ARd4zAjVI
	 mfF4NIr4catvo2etTgfGbnNMMg96g7x9zjOeABU7i5AV+SKq3w5ITTnG8bzJNNzMuVA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796813841;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=xPKTRcup0/wqmEj6B4R94VBtOj285+c9dQICX1uEeJE=;
	b=QKMpqmxfLcnw96A+Mj5399mrTk4qRiptmXZy9iQOoaSVP6xndTM7x8Mm1ELwUy2nzfmk
	 ekgRV9MBqfVXnQVr263/jAZD+V08Cqq9Wm6OkPRPVk+I9TtNC6sPwm3aB9EzmQ4371DTi
	 n7CZOow78ZrCgS2xSb0WTWhlWeWFl6D+pQruFzDRk/a6G9VwukcBD9RsAX/aTHfEa30yZ
	 AMSjaxU05KoHXPlG881ncfB5KqqvpMVyZb5CfM/EXUJB/opBbZOdsH03hAs8I0PQeSvrO
	 R28hnjForLhH0/6Fufh0uvWxuykJstjiEkAdSFW9tU/awhhNEEa6nQr3ujTfrGG10Tw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796813841;
	bh=xPKTRcup0/wqmEj6B4R94VBtOj285+c9dQICX1uEeJE=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=sueF9Rr9LhoRQIgdKdXZfpArOSf8ubaY4Dd3fljXZzJKOyNzUo5RtQY+h7BwMkmOL
	 YINKhNVGEB++Rf7ZzJ63EFrZqlOgH74pIfgKLE9st1I1/NjSZxt0wCJZFoZ1kVv3e2
	 p3bbDq8XmzXxoS3ktOAJVJYeHwWcNMtapGOXwyJCcWNopTyPmrHdTsRALP6EsIpP7Y
	 ZqJS0u1dwLAJbtWnTFs/48HOxUvCK91wyD0Kp0zqU6y8VIWBv3L4CrBJNkt+/EHElY
	 t/8RivA+77Cyi1DYXd41qkmF+ZTI4BFuYvKaL+VOsEoJ+yN7a1J5W303BrzQtyU9CJ
	 g1Y+OhvWEl4rw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0A2CB80618;
	Wed,  9 Dec 2026 10:57:21 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id F15581C6
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 10:57:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D714C40105
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 10:57:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id j1q0gT-SNT_k for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 10:57:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 8F3B240076
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32f; helo=mail-wm1-x32f.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=gNN8Gksd
Received: from mail-wm1-x32f.google.com (mail-wm1-x32f.google.com
 [IPv6:2a00:1450:4864:20::32f])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8F3B240076
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 10:57:17 +0000 (UTC)
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4a1fbd52ab6so4052795e9.0
 for <buildroot@buildroot.org>; Wed, 09 Dec 2026 02:57:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796813835; x=1797418635; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tAWQExgmPvAQgO9sjwdZC1yhehassjCP5JET+8x6KT4=;
 b=gNN8GksdpMYCTdZXShqbMFyUfqvpYXiatMcTnRAwHd6JFLqGESO5LuK1CovqyuKMUa
 2274eb5pRWLm9hjwpRQN6CrPR6WfyCux2jlyy1OhWQSTQwe6mJbxk9PN0eY/+nONsjoy
 s3qRkYLLogFhIGqNouDKo7H+lBHymiOfZUAlNeKuTbtTJbRE8eIMJEqV1EbV8+VkC7+H
 o34GZPUTwzHJNtcNir3qUwwThUUR7uYgu5dPtHhoFP7iYXpTKbXTnpdqDdkg7SLK0l59
 Di+icpW5AbGMTWhH5iqiwMtQ0em+xQOIzbTgJxAfeUCIzR91K0QcE89i35ln2ZBU+Ux4
 EX/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796813835; x=1797418635;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=tAWQExgmPvAQgO9sjwdZC1yhehassjCP5JET+8x6KT4=;
 b=AxDpqaQiH2smy6bsrEfWYSnUQjZ+5VvSDjoWu0rCd8/lSOXGGNVtQRC9cxY8ziWnYY
 iXoLQRByn9LyzBuVFK1mD9fTciPI1mmp3C7WDmtt9O/uLAOOLeQQl6Y79tC+ou8Yx/f1
 XSMvBprTyX5CxDsGXtR23uCvDTjt+D44ViCLsUr4BItMGYZW4/qtajWuEsTYNeShgltB
 VQCjNHv/G2UvnrzeuC7YNPIJO3lfxDqPxDIT8Hs+LCQwYpmjGU24kskafHuWt/XgN/l5
 co5kEIoeaLC7p2yUWE+8a0bCq/5MpN8MQ9XisYNHcNlDp1vnfm9XTd7KJlbK2GDltuR6
 t/Yg==
X-Gm-Message-State: APuU4Z9NVBuMhuf5EyxwQSUle81m5pwHavJV1r93dOuFL4oK6/eiuI+S
 CysVoXfmvGtCLXL/aA9WoqjZCRhipErLXL/uW3qFvgNWy9HcqW06Jx5rUAJQJ+dxWcI=
X-Gm-Gg: AZFdTZf5alge/ZhpbFUtD2qf+lV8QdVNDLhEJ2Dmbl1zwq7akOHGu7FTY8PiZZZf0fX
 pqOnsUR6MZCJOzU6YSQz7XjOu9kKtDjXXs6gJnGRlyPZw6AfPjFwf6TVdzoMHPH+TsTWhtHEcD+
 Te+3l7KLz01L1ydZHcnrdJvtnDiWMSYXnltwonX6sauXSqHleTSQC2QVXrkdG1dGJef43Hal1/c
 nvkNPJNbOA9kLE1witdwdxAwnXQB37asoQhcybFRXboxtW2jffKCjdavKnnGK9oXjxOfNSc5x8r
 rd47/5pG42F3TWZGlhXAKdFEZnhLB/nbNUhDxQ9ShXrTggHrAD171FFYxpVmtPPV04D81YB7TPh
 g4YIkojPpjidoT7503FbBAb7JiYbUsIeIcGfZPU1ShLzKgiO4vj4TCEoI+5A1hMzCyCpYjXWKnc
 yeCmV6ce+kSpRpdFgZpEonnNms2njflO6ACVsJRYDCnkMkR2eW5lMM/glnNQCyxMoE77zeec53X
 V0tRIUPbpwAC6rXTjK9FQVZk2lA8SqNtj4eu2bA52l922HdQbQxMWjtga0ENrS3w+tco5aMGOgQ
 tKd+oHjK1F+NN58+NGegmLGJow2+MnnlUxu62kN0nAWMFhCrvgI=
X-Received: by 2002:a05:600c:3545:b0:4a1:da58:1ee with SMTP id
 5b1f17b1804b1-4bc0ed341a9mr44429825e9.31.1796813835320; 
 Wed, 09 Dec 2026 02:57:15 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc0f2468cfsm42066875e9.5.2026.12.09.02.57.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 02:57:14 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Wed,  9 Dec 2026 11:57:07 +0100
Message-ID: <20261209105712.154171-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209105712.154171-1-angelo.compagnucci@gmail.com>
References: <20261116213612.873856-1-angelo.compagnucci@gmail.com>
 <20261209105712.154171-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v6 1/5] package/python-shiboken6: new package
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
