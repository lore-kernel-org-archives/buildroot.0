Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2D56606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 14:23:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=mVgHr1VZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s8VMfFEu
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 75F2F80C36;
	Tue, 29 Dec 2026 14:23:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9LE-jeP8z4xP; Tue, 29 Dec 2026 14:23:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 539D380C09
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798554184;
	b=loVJyaDFsXIbjKDXLDWhiO3x/2jdJAmSMaD4XKFgx+JKaE3NHSoLOfs+Ki9FQt+Tt4TE
	 OwwYc1Gj8G3WbXjg1PFfX0qPjp3w828lwT4b+1IVqbboqhMWzCycftQ3nyanc2dPDxL1c
	 DltKhG0iOuyQPg2Iw0Epphfy+3O+9oSiOax7AyFYGjFrZVDbaVEAef5eOdaaadqnETczx
	 /+rvO+zzFwjr7WzgyGNRG6uUoM5TyoqxOB/Wyo31NrWH/XQiix5o2ogQjYfZef1ihhFb4
	 P0zQoQNbaAcMJkJXH2w+u1pFLLaObbnwKwsZnPGlbIL9lTZmprFLGKLmHdbiHQNMdpA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798554184;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=VJSVSml4yCg197EJhBaUO35eKNyH9NbTXJWMTl3+8z8=;
	b=Y84KWZjbFkow+Bnals/Y1DT2D+PfRusg0aN0/IImMmjmeDbPLMANHd96dGCVznkU7IKw
	 cKalPRq6G8miv9kWtuWZ+ohBNY9MZ778AITEI7nqSmf6ivsFUId0FO3H1Ls5phrkcouoc
	 7xGaJHb/d9VX0AZBl+omkIlVJlgqbEb+GNJIAJifpVy4aDIQ1QETsk85/PMazNktqzPyY
	 J4aaJ29r15XTU/LFLz4/JpnFXdsLtZ4Yg+3AK/lWmmi+jkWZQu19NvqUBwEcQOsOOC8tG
	 k3hRPhtqA6GDLgZcl/dBjzBiYs5+hv34YdeEXe296rwrZP6wWBTejNnN39CGvqHRWbQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798554184;
	bh=VJSVSml4yCg197EJhBaUO35eKNyH9NbTXJWMTl3+8z8=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=mVgHr1VZ7sNeLjLR0H2wxOyNEboIoc9bKf6UOYl1LWMhpsxEXVrseaoFlxGoioi/d
	 Pi4RnoBqt3NoOkuJyCeXQ/9lgP9BHh+UQPZkwMISGG5D3AEr0ab+hUoNyvMiYd7a5S
	 yyEXd4do28PgVMLKUVE9LAmHGzufjNzxqKeNrlenCq+XfWXvPeRzdaPwUK3/bjDclk
	 TN1f7hpFudovmp/+uPw41KfOQM/bQjntiiJ4GpqG+0ZqqlgyhZ1YqKjKPI9cwV/UA4
	 qj9dfTPxKrz2LoD90XVpyAFGe0IyRojRne5x3BSOwBaxr+NAK4o+nLZUVYGQXTNNsO
	 XhpZC+dw4HU2g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 539D380C09;
	Tue, 29 Dec 2026 14:23:04 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9E5EE296
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:23:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 840594008F
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:23:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Yzo3sbNIza7v for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 14:22:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 2E1BD4006F
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::331"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::331; helo=mail-wm1-x331.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=s8VMfFEu
Received: from mail-wm1-x331.google.com (mail-wm1-x331.google.com
 [IPv6:2a00:1450:4864:20::331])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 2E1BD4006F
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:22:58 +0000 (UTC)
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-4bd85564de9so43723745e9.2
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 06:22:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798554177; x=1799158977; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Z/otQWbqx2x1i0O6Uo2uwfff0grI4dGpCxHjPZbIO6Y=;
 b=s8VMfFEuE0XzO6aUDETwCLrYVfPI9cOhXnViDZouuxp8Ot/4InmR1j80LhbOH/cGy5
 hAB7zBOBP5GFaZNKkV0xkpXLlA2+FM0hMeOrMdCF1Jh9gegMJ8a6KAQk5k+VIQmyzlFa
 5Q1BRmJJHXXCzVuzOjOyQQ3gd8mIVuQnccjQSFxv665V0MOqLfA+hK3IM13QJ2Us4JcI
 aDHtFBythM83c41kpgDaATB5rpxRoYNG3p0BU2usNX1xtsZAcqE88RC0OMDyWr4ibWAZ
 fTnApNzVzV0TreMyDCDgjbQXLYnrqB0mQVyZfqTk63mizyJepjm1zuoq+DwItRuAFhvQ
 HunA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798554177; x=1799158977;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Z/otQWbqx2x1i0O6Uo2uwfff0grI4dGpCxHjPZbIO6Y=;
 b=UcUyym8Lzv3KLgNFe0MEQmggpgdM3OCSS9QAMZ3ErNFzpx/z9hC4i49k2Byb7GBXzt
 sv6GcpbI0QHUQ6T6LlrIHm/rFAh9vf0HLw3FyvBCqFilE814qdUpr7CjScbbcsGfx1/k
 07kL5p5WChP37eIB6cVxbV31lXaSzuS8FZoH7U7InWMwGF9LwMACEUc9nqVy5cwGcuGn
 AINViyOGdH+Jswxw++FT1Xqd+dFcKfGzhBaWupdzz1X7UPkxDOmNWDd7zIadxgRs+016
 fIOYgVnxRYSQE3JgLb/Z33LtXgyg1ABbR0zZZYmBtec8L4eMNGQmtlbJMCbDsvU5XM/I
 I9Vg==
X-Gm-Message-State: AB4q+uHMZiaHKsTg5HCKtiqDqoi0QqjPvKjHC/XG0kgOryHYJFJuMDYF
 lCWWOtoFytI5BwLvP3LPrzTWRQlEPNqeOUuhVRPGcNIyXo1SA/ZAGgLdT4/WISW3
X-Gm-Gg: AZFdTZeNrSH6Lrzju+QMjfBCnmYv/EirDKcCu5qMhPsryUYg2cEzdYL+3VdzEPiclfK
 CT6tAGJNWLt2rfGKNVkVycjLqleaMDQ3kaO4h0IFqhBbUe4bcQ8jyK1oM4w9eRYi4e/VoQyjDcF
 GmkXOe1PX0jwjv9wdF1/pcjV1IYA/0zCkLobHYo9LvlmEkcaTSBbwxCMMnKsKu7Km/utrv8jCkL
 kcoEBizJ3DSerRqflKHsZLww4ENrg3hGq3rwe4tMdvnaU/8Elg1dGZ60iurEEwpciUY54K3C+ng
 IGI4NysRlsZesgLp9YKmWSxzsV3b/cNY+IaqQinU1Z+zLJJS2MItwKopHw+k8kcu8TEFk6IuC4I
 AOSSkOew/s9L2GFXH0JQL9ex38WoogQInwzf2fCPDacNh1EXfKDRSWcfDRco5MR1kcYR/z+CCcw
 yL6bphMnoQyq3fZ1C867NjxKJ78RvsoAY0m6tEjJ11akXaA/+TxddSCgP7Nq9PDBTpbV40qzXHO
 FKrmnmbtd+y+KDwZmPdnZYlj2LkuKemWI6ZitlSWpwvVJ3SDiDNft+7t3C7wBk35AIlvGtXbyRp
 QW2gijE8ywx5qGoHKYdP8EaR14PR0FnP4fEQAN6QyG4A8cJUgq4her9sJMVfsIVcM0tPEPcw
X-Received: by 2002:a05:600c:468a:b0:4bd:c197:b827 with SMTP id
 5b1f17b1804b1-4bdcf8b7635mr387916965e9.25.1798554176609; 
 Tue, 29 Dec 2026 06:22:56 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bddfe1fc2fsm303734665e9.0.2026.12.29.06.22.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 06:22:55 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Tue, 29 Dec 2026 15:22:45 +0100
Message-ID: <20261229142250.562226-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229142250.562226-1-angelo.compagnucci@gmail.com>
References: <20261210151112.2421995-1-angelo.compagnucci@gmail.com>
 <20261229142250.562226-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v8 1/6] package/python-shiboken6: new package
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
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

Shiboken6 has two parts, and this package builds both from the
release tarball:

- The host package builds the binding generator. The generator uses
  libclang, from host-clang, to read the C++ headers of the target.
- The target package builds libshiboken6 and the shiboken6 Python
  module. This is the common code that every generated binding needs
  at run time, for example to convert types and to track the C++
  objects. It has no Qt bindings: these are in python-pyside6.

libshiboken6 does not link with Qt, but its CMake project looks for
QtCore. So the target package depends on qt6base.

Qt for Python has the same version as Qt6. So the package is in
package/qt6/ and follows QT6_VERSION, like the other Qt6 modules.

Signed-off-by: Dylan Bespalko <dylan.bespalko@gmail.com>
Co-developed-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes v7 -> v8:
  - Drop the CPE variables: NVD has no entry for Shiboken6
    [Thomas Petazzoni]
  - Drop "depends on BR2_PACKAGE_QT6": the package is already inside
    "if BR2_PACKAGE_QT6" [Thomas Petazzoni]
  - Commit message: explain what the target package is for
    [Thomas Petazzoni]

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

Superseded: https://patchwork.buildroot.org/project/buildroot/patch/20261210151112.2421995-2-angelo.compagnucci@gmail.com/
Superseded: https://patchwork.buildroot.org/project/buildroot/patch/20240812080307.553359-1-dylan.bespalko@gmail.com/

 package/qt6/Config.in                              |  1 +
 package/qt6/python-shiboken6/Config.in             | 11 +++++
 package/qt6/python-shiboken6/python-shiboken6.hash |  9 ++++
 package/qt6/python-shiboken6/python-shiboken6.mk   | 55 ++++++++++++++++++++++
 4 files changed, 76 insertions(+)

diff --git a/package/qt6/Config.in b/package/qt6/Config.in
index 144f965e5c..1c2991e776 100644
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
index 0000000000..d589ec4bc4
--- /dev/null
+++ b/package/qt6/python-shiboken6/Config.in
@@ -0,0 +1,11 @@
+config BR2_PACKAGE_PYTHON_SHIBOKEN6
+	bool "python-shiboken6"
+	depends on BR2_PACKAGE_PYTHON3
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
index 0000000000..759f26f021
--- /dev/null
+++ b/package/qt6/python-shiboken6/python-shiboken6.mk
@@ -0,0 +1,55 @@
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
