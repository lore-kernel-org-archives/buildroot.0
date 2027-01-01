Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9884606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 17:59:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=OiuzOkDA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nmRu4R9Q
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A8D7140872;
	Fri,  1 Jan 2027 17:59:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id L2HcYS1vKQQa; Fri,  1 Jan 2027 17:59:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 6B4E1405D7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798826342;
	b=kjVA7vIlVJpKFMayvXoSFzer1lsT5KWAHFNaGsZ4xuAwzKAOo17TTMBY98qOSNzMph3C
	 VE4YHEs73tHYK5/pWAvhHFZm9hQq7IqRkMfyoaFU6KSVAoBrED3a+UKjz7LbBXvvRuoX0
	 zKkmJHNeFGfFKJUZI/GwfMr4fTIgRWsoD+vwA15bemAUxbbZzBs1HhZfP4pifil02B+ow
	 9tCLulQRN54YtmlQPgu/APL6LyFNWynf3cPF3xDhFiUsBDvYJNpKHcs6gY0J5OKXjsthE
	 N8z4P9QIlJ8I2rEa09NqIzys5fwAZBgnDuybNtQHIJa7bZ6AvyobnFVuVg7fW8eJ9Ew==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798826342;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=0n2IIgAw9VY0TfC7Q7BmVHqghexkxA1PcEJtgWOhMWc=;
	b=kn7BfpK380ygbSY3Lfmcx+n6jhybNHK6gh0kBOvukOp3JXcy2cfIuASZR181Trw3hJQI
	 egkAWvTzLv++7n6MHvy9mc5Fk8+9uvARgnRUWVJTnJqZ3byRkA+0EZV/i6oTebrRP598l
	 seFf1ys8cCkYI166UpjPrPjRyis0pb7cUtPAcP1NJ3JW9KVyIndu0BsG9Cl4VjwOU5KXj
	 ujHM1w3q1OTGlCvWXrSg6gwgnNeMigMax9hL2/IMFij8bzPR/az/BjQSfrai9ToJDW4xt
	 TZahAi0hQGL+lEF8R1COiuW/k2RgUDQ9Y4v3Z1K8ky16TOwMHean9DjKexviRWjmcPQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798826342;
	bh=0n2IIgAw9VY0TfC7Q7BmVHqghexkxA1PcEJtgWOhMWc=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=OiuzOkDA/yvMqfbItiaHimv6otc6iZay60quWX79TOapaBW7LQ9nMoZ6eVphng5Gp
	 DExozteZ2IsziTVj3B8NYb4WdQlDVC8t3k0w8Q9OpPpxKKkS+cwJOD+DuXOqsSOfjS
	 eR3NSydGiAQHwIqfgmcw89uEQTJ5Otmhi7lngUJXNkj+96aJSrxVYLUI8IgQNAqomU
	 cGVZMjcn/uAK2tLx1bn5x3jdAX2TbIJVZcXUk9qCT/U1bRdw5CfjmW3tQHe+GXyjA4
	 OWPO/Ptl4jEUCipFCru1NAnuyAyNnNABUgoYvG2oAiLaypo9u8kbFAbM4n+p1wG761
	 dMRa4GtRQnR2g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6B4E1405D7;
	Fri,  1 Jan 2027 17:59:02 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 94B5C106
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 17:59:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8676B400DB
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 17:59:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Hs53v7IgqZtv for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 17:58:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 4B9B540076
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42a; helo=mail-wr1-x42a.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=nmRu4R9Q
Received: from mail-wr1-x42a.google.com (mail-wr1-x42a.google.com
 [IPv6:2a00:1450:4864:20::42a])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4B9B540076
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 17:58:58 +0000 (UTC)
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-4eff2ca98bdso5451267f8f.2
 for <buildroot@buildroot.org>; Fri, 01 Jan 2027 09:58:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798826337; x=1799431137; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0rdNwziYcwT1pxLxLyO1/B7AFJSAf1lJw+60cClOUj0=;
 b=nmRu4R9QlyMvaJCQbm3QH0OD4QquydQfDSqmTulYxQSEdh1xHtbsjT7PngUdIt9C7v
 G3eDOp4mmBXhqyzyhH7Wbr2qXvBK8XJUj1LwHHrtWcQ8+5o8k7tUD41ui+cw1cSJq5nh
 OHFAXTurneMKVNS48VgXeUvjo/Zd9YvnVX8HpLNTWgH5dGSQ9gRPqLPuVLKh1ivMYsip
 jAcDIb260/bMBA1wZSnTTo+3ESTh+odtaA3ch8ac95YkpL+g6Ci0YNKi+5Q1nU4BmGu4
 iPe6gtvtwlcff7jX77jCajW78cQOgATu9Bp+Jm2dihtYAqCL06Zr0fcW0fY07Sqwhtf0
 uJGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798826337; x=1799431137;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=0rdNwziYcwT1pxLxLyO1/B7AFJSAf1lJw+60cClOUj0=;
 b=GKdS8jHk4tRMQuMmyav9xD1HF0cTCBsHiPwQYlDjTcxk8Zu2HMqq6xsHpfFvsURisn
 +ClHsGF4e6aOQ0EI1+yeOoJTITXpAzcqkbqqZmL6Wwebxt9Zcn5hbrte2TEpyVcOOOhP
 gDy667ChQrrvPiR1omOkaY4SCfXevYGkcNx7yLMwgguSB1ZT/SXja/iTZAvFIF9sC8Pr
 68bhVn/pbDyRTURCX4dKunehiKyhxKYCsGR3A2Iqze5Jr7gNxs9Hg7EfU9SgBD/rNV3+
 tVMTke3mw7vt6bAE/12aw0JaqBA+aH8eczvuJ3DBlMFA8jxfdKHdHyX2RCTo71CD4J3R
 vNPA==
X-Gm-Message-State: AB4q+uEzNf74FP+a8i424nHfpWQ2eaeCzY8k1QWVcyOvLHZ//COC95rL
 /BrVnLWvVXQzamMXxwB4YqEni4dwmhiaslSyPfEXSBuyQZfWLSVARYL7AeJ1bw==
X-Gm-Gg: AZFdTZcaH+d3LmCdatsEcrxIdTNGej+yoYsAd9MHaS1r9wSzrHJ+25AWwDsa+61TY7O
 3XTJz4joLb4rr3+JzLyJfcw3IXWzVgGZy9kyaTXbNqiHq7r9eilwLEv/+3LZg3TTluTBwTMf4lm
 btUNe/5jOUWOQCn/WY5i84EFN8LlF9Af6E7VePkqoK8imvQwvP+kut1cY3Mr/e/bMBHiM0GgrtC
 UC7PF7nO9vP0hM1d/FA8pY+huOjeGJCVG+KdNPg/CV7fR52Mold5ROjRFj4M9HyAyAEmB5M6LgN
 t52KHL5erGif2HPaP8YVKDaF7R2jllKnKcs4QS0ZYz2dhksnQbeGrHWytTBQKMphCIIN0Upmvm+
 RON6+1UHcA7W/NcHrAApeQRNczfEWHI0wKN/Ke6AZVQcyEYbBZ9zAi4VwarDD4lnTZts7Y1Btad
 IXv9X91CK9QvLxOaa1IwWIVMfp9k41/MaqzuTmlAOJMZbDZURmEwcxsVlXwqiE70a4sFjM8U0os
 GK10Vru3DI2JW2lDr/CLx9onPGFf8jld5RsI4vqzt7F/FqlR9qlJ0KZZ7n/1Ma4Vz3bR8v3cL3E
 c1QNGj/sGM2YAk+49RqrI2YFWTaGinMlwXKEjpxARi4aNSGR6AvrROF+1K1WDuKhJ1b+kz9tsi1
 zC4Sce3AEAQ7pUSIbdQ==
X-Received: by 2002:a5d:5d09:0:b0:4f1:4e7d:410f with SMTP id
 ffacd0b85a97d-4f14e7d424dmr44290311f8f.46.1798826337020; 
 Fri, 01 Jan 2027 09:58:57 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f13ea99db3sm60557272f8f.45.2027.01.01.09.58.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 09:58:56 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: buildroot@buildroot.org
Date: Fri,  1 Jan 2027 18:58:45 +0100
Message-ID: <20270101175848.3860286-4-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270101175848.3860286-1-angelo.compagnucci@gmail.com>
References: <20261119095629.1990220-1-angelo.compagnucci@gmail.com>
 <20270101175848.3860286-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v4 4/6] package/python-web2py: security bump to
 version 3.4.8
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>, Julien Olivain <ju.o@free.fr>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Fiona Klute <fiona.klute@gmx.de>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fixes the following security issues:

- CVE-2026-79318: directory traversal in read_file() and write_file()
  of the admin webservices
- GHSA-2vvc-854p-r9jv: reflected XSS via the Host header in the admin
  edit view

Upstream also fixed other security issues that have no advisory ID.
Among them:

- code execution through eval() in appadmin
- a flaw in the session_id handling
- an open redirect
- XSS in the XML() sanitizer and in Markmin
- two CSRF bypasses in forms
- LDAP injection in the LDAP authentication
- directory traversal when the admin application unpacks an application

web2py 3.4.8 imports pydal.backend_base, so it needs commit
"package/python-pydal: security bump to version 20270101.2".

web2py stores binaries/*.zip with Git LFS, so the archive generated
from the git repository depends on git-lfs being installed on the build
host: it contains either the zip files or their LFS pointers, with
different hashes.

So download the release tag archive with the github helper instead,
which doesn't include the git submodules (pydal, yatl and rocket3): in
that case, gluon imports the installed modules, provided by
python-pydal, python-yatl and the new python-rocket3 package.
host-python-rocket3 is needed to generate the admin panel password.

Update the list of files not installed on the target, as some of them
were renamed, removed or added in the new version, and also exclude the
Buildroot stamp and file list files.

Changes:
https://github.com/web2py/web2py/compare/v3.1.1...v3.4.8

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes v3 -> v4:
  - bump to 3.4.8 instead of 3.4.1: it fixes one more CSRF bypass

Changes v2 -> v3:
  - bump to 3.4.1 instead of 3.3.3: it fixes several security issues.
    3.4.1 needs pydal 20261107.0, bumped in the new patch 3/6.
  - .travis.yml is gone in 3.4.1: drop it from the files not installed

Changes v1 -> v2:
  - use the comparison between the tags as changelog [Julien Olivain]
  - download the release tag archive with the github helper and use the
    python-pydal, python-yatl and new python-rocket3 packages instead of
    the git submodules, as the git archive hash depended on git-lfs
    being installed [Julien Olivain]
  - update the list of files not installed on the target

Superseded: https://patchwork.buildroot.org/project/buildroot/patch/20261119095629.1990220-4-angelo.compagnucci@gmail.com/

 package/python-web2py/Config.in          |  1 +
 package/python-web2py/python-web2py.hash |  2 +-
 package/python-web2py/python-web2py.mk   | 39 +++++++++++++++++-------
 3 files changed, 30 insertions(+), 12 deletions(-)

diff --git a/package/python-web2py/Config.in b/package/python-web2py/Config.in
index 0c141d9fc5..83ce4b3e74 100644
--- a/package/python-web2py/Config.in
+++ b/package/python-web2py/Config.in
@@ -1,6 +1,7 @@
 config BR2_PACKAGE_PYTHON_WEB2PY
 	bool "python-web2py"
 	select BR2_PACKAGE_PYTHON_PYDAL # runtime
+	select BR2_PACKAGE_PYTHON_ROCKET3 # runtime
 	select BR2_PACKAGE_PYTHON3_ZLIB # runtime
 	select BR2_PACKAGE_PYTHON3_PYEXPAT # runtime
 	select BR2_PACKAGE_PYTHON3_SQLITE # runtime
diff --git a/package/python-web2py/python-web2py.hash b/package/python-web2py/python-web2py.hash
index b100a1fec8..11ddcc3286 100644
--- a/package/python-web2py/python-web2py.hash
+++ b/package/python-web2py/python-web2py.hash
@@ -1,3 +1,3 @@
 # sha256 locally computed
-sha256  b22b5c2db862cdef9e0feace1c8841741a14eb5e735b674d6ce2bd5c7f4cac64  python-web2py-v3.1.1-git4.tar.gz
+sha256  ff54ea7e42cf2749dc4de3080e7379dce37ea2a75fea0d652096f6e5c8f3da0c  python-web2py-v3.4.8.tar.gz
 sha256  2aae96826184a492bc799add49aed7b29036e7aba2d2294fb65053bd30fe55fe  LICENSE.web2py.txt
diff --git a/package/python-web2py/python-web2py.mk b/package/python-web2py/python-web2py.mk
index 68847a2385..aec507882e 100644
--- a/package/python-web2py/python-web2py.mk
+++ b/package/python-web2py/python-web2py.mk
@@ -4,11 +4,9 @@
 #
 ################################################################################
 
-PYTHON_WEB2PY_VERSION_UPSTREAM = 3.1.1
+PYTHON_WEB2PY_VERSION_UPSTREAM = 3.4.8
 PYTHON_WEB2PY_VERSION = v$(PYTHON_WEB2PY_VERSION_UPSTREAM)
-PYTHON_WEB2PY_SITE = https://github.com/web2py/web2py.git
-PYTHON_WEB2PY_SITE_METHOD = git
-PYTHON_WEB2PY_GIT_SUBMODULES = YES
+PYTHON_WEB2PY_SITE = $(call github,web2py,web2py,$(PYTHON_WEB2PY_VERSION))
 PYTHON_WEB2PY_LICENSE = LGPL-3.0
 PYTHON_WEB2PY_LICENSE_FILES = LICENSE.web2py.txt
 PYTHON_WEB2PY_CPE_ID_VENDOR = web2py
@@ -21,20 +19,32 @@ PYTHON_WEB2PY_EXCLUSIONS = \
 	welcome.w2p \
 	applications/examples \
 	applications/welcome \
+	binaries \
 	deposit \
+	docker \
 	docs \
 	examples \
 	extras \
 	handlers \
 	scripts \
-	ABOUT \
+	.codecov.yml \
+	.gitattributes \
+	.github \
+	.gitignore \
+	.gitmodules \
+	ABOUT.web2py.txt \
 	anyserver.py \
-	CHANGELOG \
+	app.yaml \
+	appveyor.yml \
+	CHANGELOG.md \
+	gae.nix \
 	Makefile \
-	MANIFEST.in \
-	README.markdown \
-	setup.py \
-	tox.ini
+	README.md \
+	requirements.gae.txt \
+	requirements.txt \
+	SECURITY.md \
+	tox.ini \
+	versioning-and-support-policy.md
 
 define PYTHON_WEB2PY_GENERATE_PASSWORD
 	$(HOST_DIR)/bin/python -c 'import os; \
@@ -44,15 +54,22 @@ define PYTHON_WEB2PY_GENERATE_PASSWORD
 endef
 
 ifeq ($(BR2_PACKAGE_PYTHON_WEB2PY_INSTALL_ADMIN),y)
+# gluon imports rocket3 to generate the password
+PYTHON_WEB2PY_DEPENDENCIES += host-python-rocket3
 PYTHON_WEB2PY_POST_BUILD_HOOKS += PYTHON_WEB2PY_GENERATE_PASSWORD
 else
 PYTHON_WEB2PY_EXCLUSIONS += applications/admin
 endif
 
+# The build directory also contains the Buildroot stamp and file list
+# files, which must not be installed.
 define PYTHON_WEB2PY_INSTALL_TARGET_CMDS
 	mkdir -p $(TARGET_DIR)/var/www/web2py
 	rsync -a $(@D)/ $(TARGET_DIR)/var/www/web2py/ \
-		$(addprefix --exclude=,$(PYTHON_WEB2PY_EXCLUSIONS))
+		$(addprefix --exclude=,$(PYTHON_WEB2PY_EXCLUSIONS)) \
+		--exclude='.stamp_*' \
+		--exclude='.files-list*' \
+		--exclude=.applied_patches_list
 endef
 
 define PYTHON_WEB2PY_INSTALL_INIT_SYSV
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
