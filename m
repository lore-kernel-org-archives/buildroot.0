Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67FF8606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 14:23:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=o8HbRm85;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wkqNqb91
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C3FA080BF5;
	Tue, 29 Dec 2026 14:23:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tZK0Ux8EmHGH; Tue, 29 Dec 2026 14:23:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 84BEA80C09
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798554185;
	b=WfL0REMyntPh+eHYjMreZCm9Io2sa87VyvLpdU5QPkZjPZO1HYh9lQmgpLc9ez9eJMOx
	 rWZOGAE3wGHsZPMWhfnx21tWSYvy3Xmy91Ou4MkYIJhQw8WGyTiI/1cIGojYRZ755VDFl
	 2kl/7OkAYCZDfItqcSZgR0Tfuu5JONU9Dy0qNZijvtsX0inIC3CQJmG7ZzJ4tBCbWDsqV
	 SjOWqygwQE7d42NTGML/MiXZRKHV+c7xb2esRCjl97L7nRiKM8HmcHhm2Q+7mFDB4irSS
	 Wb3EQf+9Iu3bJRSa6qVHPXWy8mRXP9tgWypVGHf6ThtqunKIyMzDjxzJFqSh+a4E38w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798554185;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=tJf5TGrXMmz3Lqh8pPvt6/Bxm1rbnMxKVppjfxeCIUs=;
	b=fd5qbzusrtp0SWIbFlrizQrCf9QydclrYokhNPS9/j0YBE6fmRJUwtChQP25qqo/e5jL
	 kn4gl/MMCIEKlC2u58p65MsJF+pf1+vyEa0x4tjJwDJ3emfe3K0tgg4+MWe5bxng7Qoec
	 1AQqcZ22lLK6KA3fmXjxupJgyrVG48+aR1m4Z6yn0CEDgSmJdhpiDpGRrg9QDTaJEwEkD
	 lZBYRzACyS7ESItjwlk8QHK8FFJyJare72eSVd2oOGZkNAQNmgrA+mhL7u6RiaNPFUQn1
	 S3/Is9BwVmOiusIPGXgeC+Nup9Jr1SKWA74NlS8+yCvbSW3K2CdNx0/ptuQ/oFRvqUA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798554185;
	bh=tJf5TGrXMmz3Lqh8pPvt6/Bxm1rbnMxKVppjfxeCIUs=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=o8HbRm8563yqJThS8UnyKD+OSwtcnenVh2izmUXM14yXS6smUGjDLoOYMXpKcaH9b
	 hkKWkUmio26fyU7nIl5IJKiUbZH0axJ9OfylQ/EGjWqKT584Q9cp1SIg/JDRwTUmR5
	 EDJMnZMu7nD8l2Ot5XivTWjJA5kZ/Bp4n05zGY/0J3ngxoexyMPz50cQlZGbUw+0rh
	 9L9/5XheaL8wvSknadnvoKXx5zpBO2CiIXLhR0wAw20/5PE0VGRoOozHo4FFFyDbZj
	 +X5BeU2ifjEY7tS+5UIHnyo4LuaiQE9y3xnS4sY0L/i4JDNIz6RS4iyjpPpwem8Kml
	 HxdhkEFn6nLmA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 84BEA80C09;
	Tue, 29 Dec 2026 14:23:05 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 30C37296
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:23:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 2E00F4008F
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:23:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EirQLFeX_0Q6 for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 14:23:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org B01D04006F
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::335"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::335; helo=mail-wm1-x335.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=wkqNqb91
Received: from mail-wm1-x335.google.com (mail-wm1-x335.google.com
 [IPv6:2a00:1450:4864:20::335])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B01D04006F
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:23:00 +0000 (UTC)
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4bdb24bdafbso44622705e9.0
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 06:23:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798554179; x=1799158979; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dQBA4m8Geb8g9cpPewBJyoaA3Lu+ALBXUrh/LdPcHhk=;
 b=wkqNqb912fc8zgEVeRJ/P/aRu/iua4T6EZoxksjdBlapmPKq1qVz3BF3AohmuO8EPc
 rEWkcUj/gJQeptqe7B0ByYa3GwY0+f48YkfG1nuifG/RypCGeOUFRp0YxwWWJg2rKIwL
 HCiASBnBBigW78k/rSsFM03mSe3XG6jTVGQtPSnO80ELxhTlGyWz56Rcdc1GKTJMnI9s
 jMbY9+8D8KYynlLUQWkr5tphiybdDHBstbE2awCi11v67xqk9RtFy7fkVayJ040QWnL1
 YgpVOrqxbpRuTlO2AiLfybElSnvs+yHvWXt571SXIa/zTYFv5pDS6tG8NShCmksPFrFb
 aYVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798554179; x=1799158979;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=dQBA4m8Geb8g9cpPewBJyoaA3Lu+ALBXUrh/LdPcHhk=;
 b=vfs3lryfZOk3DmeXZOlaHTIJcB/WNPqCH9MPQxCM9YKv5OytqByQIoroUi0KgQ5EGd
 wwV/Yd2aGdbtRnx3JzGBNgLb7jZpFb7iNtVUTGEkMuC3sAtehz20W/pTrq0IEhmAfGot
 grxsRcbUq7DJj+qkCyqlr0+VNKw9L1a1RDiXZZQ7jNQcEE4HORV85G6TxzJECtNNewd5
 CdelTX12LEqBhjXV92fSKzjjdkwhCgApWns1CsNcN981tyFIAFyrS8PHXKBxX6TBG5Ci
 PYBixneUceS0Hs2e1w3YapNURMYKxRn1MltNVn6g8MR9Rp46pZEWwZQdckvvRWtfdieh
 hTDw==
X-Gm-Message-State: AB4q+uGQVOyr5YZ2HHc0c+f0RAfrUfk4cg/SoyX/JVZfhaIqn32u+bAH
 gb0idR+BmHIfVwIgAtdeh7bJE+4fdoS8ad4napff2zdU6BL2QlrphECbVcufQjnR
X-Gm-Gg: AZFdTZfJoLFgtTWSaYSQFpOdCWmV+3arf9YTSwvZv4GIMvKFx+Mp56/5I7wO7ifm6Bm
 wYnBzxwTzas55ReMhQO7do2nLAEpBzJwsiMjW1SUvTCP81Gq0aAGjctll50pM/S9ykBJn8iqSpL
 k3AQgp842Vr/QB6tW/t+Ys6mcDBlmrpU9JXsMHnBJ//AKUjPJihMIlyuFuqXLxooRTR/oYXfJr3
 F+oovbbdPsmGoVqiAQscgwjO2aQxz/xzZ7vdGRXELXp7rYUCDD2HEgijK7kqZcifRVqqzV4DrvC
 hWtvgYOFXOJFR05kBo+AwcaEmynYCh5kYwp5GpBd0nAHCF9xT9VuDYqf08B6zk5/jGsofPYmDrb
 7H7RVgzjcNOCJguiFBlIdWQwvQp5Zff78i/Axfq6NSiK6a7gATEohlJhSQiZkDHjdftJ1GyZSok
 3wIbJO2do8KJw67Vzfvbc6gIL61krG03IrAdq8MUgoGP9McwVcbepdNGqP0LMOMZ5Uy+an7HJdv
 YcHmuahuqPRQggPjieKjBYEZMs8jzfLVwxraSJN/43zFaK0zrbaXwCJdTcYK6M3mpZEEKmoH1V3
 Rt9MFtudhVvMy9dXFrehxw7bogHl/nxlbGEM2Y09/3dwEem/RNV6v9UJw/f905XHRvUAQF9r
X-Received: by 2002:a05:600c:3ba9:b0:4bd:d2be:c89c with SMTP id
 5b1f17b1804b1-4bdd2beca89mr314637915e9.0.1798554178528; 
 Tue, 29 Dec 2026 06:22:58 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bddfe1fc2fsm303734665e9.0.2026.12.29.06.22.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 06:22:58 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Tue, 29 Dec 2026 15:22:46 +0100
Message-ID: <20261229142250.562226-3-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229142250.562226-1-angelo.compagnucci@gmail.com>
References: <20261210151112.2421995-1-angelo.compagnucci@gmail.com>
 <20261229142250.562226-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v8 2/6] package/python-pyside6: new package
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

PySide6 is the official Python binding of Qt6, from the Qt for Python
project. It is built with the Shiboken6 generator, from the same
release tarball.

It is a separate package from python-shiboken6, because the tarball
holds separate CMake projects: the generator, built for the host, the
Shiboken6 library and PySide6, built for the target. PySide6 needs the
other two installed before it is configured.

The bindings are built only for the Qt6 modules that are enabled in
the configuration. QtGui is the exception: the build system of PySide6
always requires it. OpenGL and QtWidgets are optional.

A PySide6 program with a GUI needs a Qt platform plugin. Select one
with BR2_PACKAGE_QT6BASE_DEFAULT_QPA at build time, or with the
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
Changes v7 -> v8:
  - OpenGL is no longer required [Thomas Petazzoni]
  - QtWidgets is optional too. It is selected only for QtSql and QtTest,
    whose bindings need it
  - Select the network module with qt6declarative: the QtQml bindings
    need it
  - Drop the CPE variables: NVD has no entry for PySide6
    [Thomas Petazzoni]
  - Drop "depends on BR2_PACKAGE_QT6" [Thomas Petazzoni]
  - Rewrite the comment about the order of the modules
    [Thomas Petazzoni]
  - Commit message: explain why this is a separate package from
    python-shiboken6 [Thomas Petazzoni]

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

Superseded: https://patchwork.buildroot.org/project/buildroot/patch/20261210151112.2421995-3-angelo.compagnucci@gmail.com/

 package/qt6/Config.in                          |  1 +
 package/qt6/python-pyside6/Config.in           | 25 ++++++++
 package/qt6/python-pyside6/python-pyside6.hash |  9 +++
 package/qt6/python-pyside6/python-pyside6.mk   | 88 ++++++++++++++++++++++++++
 4 files changed, 123 insertions(+)

diff --git a/package/qt6/Config.in b/package/qt6/Config.in
index 1c2991e776..c20b889da6 100644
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
index 0000000000..3fe4bad8fb
--- /dev/null
+++ b/package/qt6/python-pyside6/Config.in
@@ -0,0 +1,25 @@
+config BR2_PACKAGE_PYTHON_PYSIDE6
+	bool "python-pyside6"
+	depends on BR2_PACKAGE_PYTHON3
+	depends on BR2_PACKAGE_LLVM_ARCH_SUPPORTS # python-shiboken6
+	select BR2_PACKAGE_PYTHON_SHIBOKEN6
+	select BR2_PACKAGE_QT6BASE_GUI # required by the build system
+	select BR2_PACKAGE_QT6BASE_NETWORK if BR2_PACKAGE_QT6DECLARATIVE # QtQml
+	select BR2_PACKAGE_QT6BASE_WIDGETS if BR2_PACKAGE_QT6BASE_SQL # QtSql
+	select BR2_PACKAGE_QT6BASE_WIDGETS if BR2_PACKAGE_QT6BASE_TEST # QtTest
+	select BR2_PACKAGE_OPENSSL if BR2_PACKAGE_QT6BASE_NETWORK # QtNetwork SSL classes
+	help
+	  Qt for Python: the official Python bindings of Qt6.
+
+	  The bindings cover the Qt6 modules that are enabled.
+
+	  A GUI program needs a Qt platform plugin. Select one
+	  with BR2_PACKAGE_QT6BASE_DEFAULT_QPA at build time, or with
+	  the QT_QPA_PLATFORM environment variable at run time.
+
+	  pyside6-uic and pyside6-rcc are not installed. To convert
+	  .ui and .qrc files to Python, use the Qt tools:
+	  "$(HOST_DIR)/libexec/uic -g python" and
+	  "$(HOST_DIR)/libexec/rcc -g python".
+
+	  https://doc.qt.io/qtforpython-6/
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
index 0000000000..f2f09c6045
--- /dev/null
+++ b/package/qt6/python-pyside6/python-pyside6.mk
@@ -0,0 +1,88 @@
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
+PYTHON_PYSIDE6_SUPPORTS_IN_SOURCE_BUILD = NO
+PYTHON_PYSIDE6_INSTALL_STAGING = YES
+
+PYTHON_PYSIDE6_DEPENDENCIES = \
+	host-python-shiboken6 \
+	python-shiboken6 \
+	qt6base
+
+# The order of this list matters. CMake processes the modules in this
+# order, and a module must come after the modules that it uses: it needs
+# the path of their generated headers. When adding a module, follow the
+# order of ALL_ESSENTIAL_MODULES and ALL_OPTIONAL_MODULES in
+# sources/pyside6/cmake/PySideHelpers.cmake.
+PYTHON_PYSIDE6_MODULES = \
+	Core \
+	Gui \
+	$(if $(BR2_PACKAGE_QT6BASE_WIDGETS),Widgets) \
+	$(if $(BR2_PACKAGE_QT6BASE_PRINTSUPPORT),PrintSupport) \
+	$(if $(BR2_PACKAGE_QT6BASE_SQL),Sql) \
+	$(if $(BR2_PACKAGE_QT6BASE_NETWORK),Network) \
+	$(if $(BR2_PACKAGE_QT6BASE_TEST),Test) \
+	$(if $(BR2_PACKAGE_QT6BASE_CONCURRENT),Concurrent) \
+	$(if $(BR2_PACKAGE_QT6BASE_DBUS),DBus) \
+	$(if $(BR2_PACKAGE_QT6BASE_XML),Xml) \
+	$(if $(BR2_PACKAGE_QT6BASE_OPENGL),OpenGL) \
+	$(if $(and $(BR2_PACKAGE_QT6BASE_OPENGL),$(BR2_PACKAGE_QT6BASE_WIDGETS)),OpenGLWidgets)
+
+ifeq ($(BR2_PACKAGE_QT6DECLARATIVE),y)
+PYTHON_PYSIDE6_DEPENDENCIES += qt6declarative
+PYTHON_PYSIDE6_MODULES += Qml
+ifeq ($(BR2_PACKAGE_QT6DECLARATIVE_QUICK),y)
+PYTHON_PYSIDE6_MODULES += \
+	Quick \
+	QuickControls2 \
+	$(if $(BR2_PACKAGE_QT6BASE_TEST),QuickTest) \
+	$(if $(BR2_PACKAGE_QT6BASE_WIDGETS),QuickWidgets)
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
+PYTHON_PYSIDE6_MODULES += \
+	Svg \
+	$(if $(BR2_PACKAGE_QT6BASE_WIDGETS),SvgWidgets)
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
