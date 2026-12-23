Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD769606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 12:31:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=AqqYk/Mx
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 97AE480F5D;
	Wed, 23 Dec 2026 12:31:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id frPW5BZN2any; Wed, 23 Dec 2026 12:31:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A532580F4D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798029076;
	b=qvbMMhZLAjBWBv9rw1LGqALUBSHH+77sEM3wrVdtX3cSW/y2zS3KCBiB1BF1RT3I8Qix
	 4dNF1x/iGl3uCm8ekfxkL17fjPOHd8BA1Tmpsy85xqwVpaJuJ6jD30uNe925pdNB5cBdd
	 4Gmyyj7wmTPeOdYSnd0vKBFwb/gVz9NhbXNsjFcwFbwf24yYhsIw03kmzNwYEXxjW1SRL
	 BCGmGlNW/tT+4yu73KacrPU65IktYyo/FiDESAH0t3n1pQKlqzRZ2g/HaTlyOJg4RPXum
	 xcTOxdOx+W9ucZw49RtkvyEj0NvTFAoWVnJ1K3DErknleNmvbRHKjInySfXZI9VoPYw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798029076;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:To:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Th1DB5lAwZwxBJG96LdkpZCYtLfaO6U+puJdh6X47Ko=;
	b=U6RJnEa8KSdzAk28VX2IsGEIgsvpt/7zwrHc2cRSKmobegkv89DVNtV0bq5dNSag0m7A
	 Gp/oqmEBn5N9LiLhJ/OfP2IbJbbNFrFjuhIslFF+v8G29v3KIaz+O3oswq6NPyCq0gHZF
	 oPI8by+HOk8nx4YMfkwmE9uKIcSYq4g/kWQOGJvXTjt/FiIXpnDf5gPALg6LOiZHLtqJU
	 R5CDT4MKo0qQ9v82tk9X2+n9978LNHRWo5KUFQkz32ej7qnMhAVLwensTjgmq8bO9VyVf
	 ESyo4jN/2XtNSXn+0OmsgHVDT0/mmecdfDgGFH0owbPP/lpwaybCl7Ws2GC2Rg6nirA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798029076;
	bh=Th1DB5lAwZwxBJG96LdkpZCYtLfaO6U+puJdh6X47Ko=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=AqqYk/MxUDF+hN09sHwM3pNgSaQXYvW8p+F6wbVJTtck+Lp31l1WN1tiwrSCg1e8C
	 hDDrSmR30z/vkfcu/GqXHwXQHPrdWkvdM0HWq/k/MUooM0vzTv2Cw46xYiQFn7cnXC
	 WM3TcWoVo33DeZIQEfqZeZjy95q8NMci21028ofVWCKJ908JUFtkyr56qaMRmE+POZ
	 HZwn5mcpZPRQ4DbTQ5k5juqG/a/4mg4S6H8/Bat5G3bXnaahf9rm2TFx5wYwBvseTu
	 /+KgGoecGqWgbiOF9NyT1lvjJd7+Ie9RBZAS/YOMh70GbG/6jn46iXakDMtOeVY3vk
	 Bo0BqcaaFXChA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A532580F4D;
	Wed, 23 Dec 2026 12:31:16 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 27327105
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 12:31:14 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 191A440B05
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 12:31:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QzL7GaLJvxQI for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 12:31:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 736B640AFE
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 736B640AFE
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 12:31:11 +0000 (UTC)
Received: from bubutux.fritz.box (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 8B4912C821AB;
 Wed, 23 Dec 2026 13:31:09 +0100 (CET)
To: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 13:31:03 +0100
Message-ID: <20261223123105.616337-3-buildroot@bubu1.eu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223123105.616337-1-buildroot@bubu1.eu>
References: <20261223123105.616337-1-buildroot@bubu1.eu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 3/3] package/python-dateutil: bump to version
 4.0.0
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Marcus Hoffmann via buildroot <buildroot@buildroot.org>
Reply-To: Marcus Hoffmann <buildroot@bubu1.eu>
Cc: James Hilliard <james.hilliard1@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dateutil 4.0.0 requires Python >= 3.11, drops the six dependency and
switches to hatchling, taking time zone data from the system instead
of bundling its own copy. It no longer requires wheel, so drop the
local pyproject.toml patch.

Signed-off-by: Marcus Hoffmann <buildroot@bubu1.eu>
---
 ...-pyproject.toml-do-not-require-wheel.patch | 36 -------------------
 package/python-dateutil/Config.in             |  1 -
 package/python-dateutil/python-dateutil.hash  |  6 ++--
 package/python-dateutil/python-dateutil.mk    |  9 ++---
 4 files changed, 8 insertions(+), 44 deletions(-)
 delete mode 100644 package/python-dateutil/0001-pyproject.toml-do-not-require-wheel.patch

diff --git a/package/python-dateutil/0001-pyproject.toml-do-not-require-wheel.patch b/package/python-dateutil/0001-pyproject.toml-do-not-require-wheel.patch
deleted file mode 100644
index 42b4d57a47..0000000000
--- a/package/python-dateutil/0001-pyproject.toml-do-not-require-wheel.patch
+++ /dev/null
@@ -1,36 +0,0 @@
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
-From: Giulio Benetti <giulio.benetti@benettiengineering.com>
-Date: Mon, 21 Dec 2026 00:36:29 +0100
-Subject: [PATCH] pyproject.toml: do not require wheel
-
-setuptools >= 70.1 builds wheels without the wheel package, so listing
-wheel in the build-system requirements is not needed.
-
-With it, PEP 517 builds without build isolation, e.g. in Buildroot,
-fail unless wheel happens to be installed:
-
-  ERROR Unmet dependencies (checked against .../host/bin/python3):
-          wheel
-                  wanted: any
-                  found: not installed
-
-Upstream: N/A, fixed differently by moving to hatchling in
-https://github.com/dateutil/dateutil/commit/71a0ec8af6
-Assisted-by: Claude Code
-Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
----
- pyproject.toml | 1 -
- 1 file changed, 1 deletion(-)
-
-diff --git a/pyproject.toml b/pyproject.toml
-index 67ad619..ad96ff3 100644
---- a/pyproject.toml
-+++ b/pyproject.toml
-@@ -2,7 +2,6 @@
- requires = [
-     "setuptools; python_version != '3.3'",
-     "setuptools<40.0; python_version == '3.3'",
--    "wheel",
-     "setuptools_scm"
- ]
- build-backend = "setuptools.build_meta"
diff --git a/package/python-dateutil/Config.in b/package/python-dateutil/Config.in
index 1a36a150b1..5fb74acf04 100644
--- a/package/python-dateutil/Config.in
+++ b/package/python-dateutil/Config.in
@@ -1,6 +1,5 @@
 config BR2_PACKAGE_PYTHON_DATEUTIL
 	bool "python-dateutil"
-	select BR2_PACKAGE_PYTHON_SIX
 	help
 	  Extensions to the standard Python datetime module.
 
diff --git a/package/python-dateutil/python-dateutil.hash b/package/python-dateutil/python-dateutil.hash
index 3a406fd9b5..700a0e4ec0 100644
--- a/package/python-dateutil/python-dateutil.hash
+++ b/package/python-dateutil/python-dateutil.hash
@@ -1,6 +1,6 @@
 # md5, sha256 from https://pypi.org/pypi/python-dateutil/json
-md5  f4888298c0f2d5239c85c6457455a975  python-dateutil-2.9.0.tar.gz
-sha256  78e73e19c63f5b20ffa567001531680d939dc042bf7850431877645523c66709  python-dateutil-2.9.0.tar.gz
+md5  402c495072d1d3a34ad4bde93e773892  python_dateutil-4.0.0.tar.gz
+sha256  d7295ff14fdc0f92f662100bfb6c551d160ca090f2939f1ec5b9794265c03f06  python_dateutil-4.0.0.tar.gz
 # Locally computed sha256 checksums
-sha256  8747ac728d6aa5d1f66949b9f57513f0be05080c8ff0d3be26ffb94ebb4d437d  AUTHORS.md
+sha256  56004c45a95e9ee5582ea60f9a7ee42179c8594c7b9c245bbfb4a3445b4af640  AUTHORS.md
 sha256  ba00f51a0d92823b5a1cde27d8b5b9d2321e67ed8da9bc163eff96d5e17e577e  LICENSE
diff --git a/package/python-dateutil/python-dateutil.mk b/package/python-dateutil/python-dateutil.mk
index 9135f884ee..c9e108c9a2 100644
--- a/package/python-dateutil/python-dateutil.mk
+++ b/package/python-dateutil/python-dateutil.mk
@@ -4,11 +4,12 @@
 #
 ################################################################################
 
-PYTHON_DATEUTIL_VERSION = 2.9.0
-PYTHON_DATEUTIL_SITE = https://files.pythonhosted.org/packages/d9/77/bd458a2e387e98f71de86dcc2ca2cab64489736004c80bc12b70da8b5488
-PYTHON_DATEUTIL_SETUP_TYPE = setuptools
+PYTHON_DATEUTIL_VERSION = 4.0.0
+PYTHON_DATEUTIL_SOURCE = python_dateutil-$(PYTHON_DATEUTIL_VERSION).tar.gz
+PYTHON_DATEUTIL_SITE = https://files.pythonhosted.org/packages/18/39/b3927f3616f6223832f9b760e4208e8a7c7e1dea2b4d9ad7d32a5d214c3a
+PYTHON_DATEUTIL_SETUP_TYPE = hatch
 PYTHON_DATEUTIL_LICENSE = Apache-2.0 BSD-3-Clause
 PYTHON_DATEUTIL_LICENSE_FILES = AUTHORS.md LICENSE
-PYTHON_DATEUTIL_DEPENDENCIES = host-python-setuptools-scm
+PYTHON_DATEUTIL_DEPENDENCIES = host-python-hatch-fancy-pypi-readme host-python-hatch-vcs
 
 $(eval $(python-package))
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
