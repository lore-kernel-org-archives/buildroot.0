Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A875606A31A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 17:10:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=VQqwe+St;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=upISfxtL
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6D213812F5;
	Thu, 10 Dec 2026 17:10:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aNVg6-PykwpM; Thu, 10 Dec 2026 17:10:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 69DFB812FA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796922640;
	b=LsgjID2Onqo5NQBd0IA9qIb9uIGltn9QCA5axhlY8kos2wa88loe7N0MGiWFkUBeqrjX
	 47SqmZBdoPKRP/15LNH+W9RHK4xxDBqXx2DHN+rcD83Kf5Oja1RsMTTB5IRX40MHTl8XU
	 coQ5o0/TAZDnHEmHCVRrPVGtYlOFmTFPHSZF5bs5GzzK27vf6sZX8WRubIZh0+fAOmk6S
	 UVJpV9G9c0K601FFHb/vNuGw+bqIdsxDRnXiL9ov1/Iw+oJs1JFH5lf3q7cwFceF1r3b0
	 tjbgAx1e1yO7BQv/MfLv+RG2oWYKGidf0gV5hhfCmW3lxLSH4alWezSvzeTNg552iiw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796922640;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=eBrWVWQ/F8Mae70UgqAFEpW9lUAzk5eO8M0gkwEkCzo=;
	b=aLFRgKmrlBZuGfDMNvnmWvLzhU15PCOycvk6fJvXw70NVat1zHZX6skFPQbZ8DiXWwDF
	 m+HW/SQBX3MFzgnG7fE0EBdrC4XfWdB/k3EZzqv8bAEJ0fBYP/04qaiiBY8Mv5lMalDKb
	 ADDN2NjcIRwKbATGquHCAwDK6jaoSG3Mi0QAuRQT7V8KPUXVQsrFFmJk2IkoDpqJWjZ5f
	 cc2uU25nnbJ8YU1aszTD8YlA9ag6nHOj6tbXC0AHzTl8xyD1R/uUIcjrqjtszVahygfHL
	 2whDJ2Fip87s2tS10Tht/uPN5LR2YHBnri1cuxcDbibRrL/BnvAyNDQRJ72/7M/GdWA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796922640;
	bh=eBrWVWQ/F8Mae70UgqAFEpW9lUAzk5eO8M0gkwEkCzo=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=VQqwe+StuOuB5gz2Okzb3ckl1NLPqJHZy58mdNnP631lZ1mdUb2EsIFq3Ydjr2yZy
	 RVu4oO0kPYx0NHJMySSg1LTbL8+mCBId3Otfuuek52PEr2iWPIpcw38qkwkOkCUK8n
	 kcphrWuePv5rOfvikMt686Q31JeglRM1yI0Q004n0T4CkJ8gx1+9f5u1pRV45L8WRm
	 bylR9iyUnjUjDutvmuuPr6RgmA2MbVs8dGJKugjsB8KR8wB51goEoebOUmgY08XXVj
	 FcfE4cdk7cjT02QG7+arberMNUvfh8fgBRl0nf/9FHhg+iXEenInu3Mm86CPJ8Tbjp
	 tl5tRkwFHXyhg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 69DFB812FA;
	Thu, 10 Dec 2026 17:10:40 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 58DD2372
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 17:10:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3E8E3400E3
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 17:10:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xFRB1Zf1Xlln for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 17:10:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 4EB8A400D8
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2e; helo=mail-oo1-xc2e.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=upISfxtL
Received: from mail-oo1-xc2e.google.com (mail-oo1-xc2e.google.com
 [IPv6:2607:f8b0:4864:20::c2e])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4EB8A400D8
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 17:10:37 +0000 (UTC)
Received: by mail-oo1-xc2e.google.com with SMTP id
 006d021491bc7-70b875f6f13so57653eaf.0
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 09:10:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796922637; x=1797527437; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=n2q5/fgNpfGhtzCmxVEFude1khGAFCSPnX0yBlnKhVk=;
 b=upISfxtLy7RyEjIMBcB/rrWWZBxtiTzA3qWgdhUBurfH9tVCr2MSDBEGKqDonoo9U6
 IQrY0F1ZCYUqh1KJT4uHubHC7+TfA16bdOHABz/f2L4AmavC8pu63x9F9HSk4lwMaTYr
 /KCo862q+ILIlBSlnLqNAoPyGcCWKt4FVv/kcrrAWjYV/nSdfmCcJy7bp2pZl8zA0XvP
 BCeIwnJQP6lAMDcRYXLE+LYHpjJr4LTmNuB6XhYI6C9vIeZPie8Zxr2vRbWODyWq6nJm
 lRJ/13Y25NNEPzIdk5IwXBaVWhyKgR91+ii8tG47u0JlJfNVA02ZOukNr1lTUqQEmgY8
 yX/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796922637; x=1797527437;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=n2q5/fgNpfGhtzCmxVEFude1khGAFCSPnX0yBlnKhVk=;
 b=e5aj/UAxlld3VudBJ8XuIVl3hDJnZL+nmsgfZ73fKGXnzfl+e4bwUbbh2+GVyyE9/h
 Gg+I+oCvAWFdQIMbdwCS4Xvx80rfI2nZoSADoM26c2hMVR+THCl+mB9T6Q4dzazdYrxh
 /g8F5qJjuWWEJpYrTakzR3LHsFA1D8tFV3AyzNxHnDNnWZ4U9yGx7F39CwX5SQJan+S5
 hio2ko8avBtvWeCk1patpzfiYXTCK6+cajeBhLTBGdDkGKSFotG8s/QqbinFg5ODM+AT
 AJbIdu/Df6/arF+9IjSmA0qIrcEMalmLTYFi1hg7PUmfnJyAMMCqQvgOI2L0Cyrr1wRF
 mWzg==
X-Gm-Message-State: APuU4Z8/GHD9DcQ7hGcatQehepwAm6ot+pGdlouQYj4R9pTVGQIdiQip
 9RjK0o+8Bpv/GAmj3Maq8EYFhrwmFj5s/HbZKg8zhk7MC3ac4qFo7cEofwkiGjoN
X-Gm-Gg: AZFdTZcnQHWaay8RqJ/XHwJvegJS6adjgiTPxHeH4m6YHz2aXC0rKVaCbpbqA1hNVdl
 24l4jACgD3zL7aBnPMeYH6yAVaw6GWnY3fD9n6EBjSS/TajkVySlNxjVWYIX4FVd/R+hASyzAt8
 X1HNx2XsQkU4ZPIPKwagdKEPpAyBumjAInuKuBgX0v6AgjZ4l7nR1QKcPgYh/PHlzPx63nxtwVy
 OdjAmP3hwi+bTCGV5iPKfdDbxmfiA2jDZa51cQvEYfQ89NrbjbcyFkxrShkCmABoRQyuZpY1LE3
 LVNCHeF1BW54y5MwF8MTtDCMNx/wXXwqzgz8wKLH95UFRwv5sjRo7E8iMdHm2Rt0yg5T5KP9lfJ
 qMnYhNdKvB3LIvywCzjpQsaHs14nIUbcrq5xZFRj5X8WKYy8cJEyS+CEo3kgcvJdcaF1EQaca1P
 00n7/moO0xaIaoXnYqs5txF/tCzRC9C0V7xECpFk00OxAWAoQfhb/RP5qcc0ZiLJkO2WhEn7TCd
 SZWZqY9lrjRmZwbJivTpF42lkv9fc6ISmmog4cKKUjEhIqXcMncm8hMPp4vS7plCrc7UmfyeImN
 t8yBj3b37uIZ5WQie/VA5/w3qe0fKjO5ffLYhtG7BIPia370PYG/WBZuKGHCrk7NfftgnOFtoqv
 5/QZX3dkV8Jwud1Pne4gFc6o18LIka4cQZwsf5ODv9HfZsnxnS5vgRtUM6Yg4u3EpAHrxZxKq43
 b9whpkOna0rftiBDt8pYa5iDXK9b/OTSsg/ceJrf2tUSITYGdptFjW95spgqc5noyTkLT0jr/j/
 wl2u1Vju2KjqQEvE1WEdcQSIw==
X-Received: by 2002:a05:6820:3510:10b0:71a:df61:2f8 with SMTP id
 006d021491bc7-71c29bd1c33mr3688785eaf.85.1796922636476; 
 Thu, 10 Dec 2026 09:10:36 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71c4affab27sm118385eaf.3.2026.12.10.09.10.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 09:10:36 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 10:10:33 -0700
Message-ID: <20261210171035.2548147-1-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2] package/python-versioneer: bump to version
 0.30
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: ju.o@free.fr, James Hilliard <james.hilliard1@gmail.com>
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

python-constantly pins versioneer[toml]==0.29 in its pyproject.toml.
Skip the build dependency check for python-constantly, which also builds
with 0.30 and generates the same package version.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes v1 -> v2:
  - Fix the python-constantly build with versioneer 0.30 (Julien Olivain).
---
 package/python-constantly/python-constantly.mk   | 2 ++
 package/python-versioneer/python-versioneer.hash | 4 ++--
 package/python-versioneer/python-versioneer.mk   | 4 ++--
 3 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/package/python-constantly/python-constantly.mk b/package/python-constantly/python-constantly.mk
index 466c9bf455..9303f3fc16 100644
--- a/package/python-constantly/python-constantly.mk
+++ b/package/python-constantly/python-constantly.mk
@@ -11,5 +11,7 @@ PYTHON_CONSTANTLY_SETUP_TYPE = setuptools
 PYTHON_CONSTANTLY_LICENSE = MIT
 PYTHON_CONSTANTLY_LICENSE_FILES = LICENSE
 PYTHON_CONSTANTLY_DEPENDENCIES = host-python-versioneer
+# pyproject.toml pins versioneer[toml]==0.29.
+PYTHON_CONSTANTLY_BUILD_OPTS = --skip-dependency-check
 
 $(eval $(python-package))
diff --git a/package/python-versioneer/python-versioneer.hash b/package/python-versioneer/python-versioneer.hash
index 44cbeb1593..4693fe9fab 100644
--- a/package/python-versioneer/python-versioneer.hash
+++ b/package/python-versioneer/python-versioneer.hash
@@ -1,5 +1,5 @@
 # md5, sha256 from https://pypi.org/pypi/versioneer/json
-md5  1703d6ced3656553066fa71e42c5eee6  versioneer-0.29.tar.gz
-sha256  5ab283b9857211d61b53318b7c792cf68e798e765ee17c27ade9f6c924235731  versioneer-0.29.tar.gz
+md5  d4259c263e8cfd1f0465c3d2bb7e2d9c  versioneer-0.30.tar.gz
+sha256  697506f246140c80859e5ea4b1433fd80eff649a806e7cfc853f64fb3fc056a8  versioneer-0.30.tar.gz
 # Locally computed sha256 checksums
 sha256  b5065838cbac452dfc855ba6e6e031481ad2c68406f70d21ead9321374653e6c  LICENSE
diff --git a/package/python-versioneer/python-versioneer.mk b/package/python-versioneer/python-versioneer.mk
index 5dbf0dd1c2..1492e5575d 100644
--- a/package/python-versioneer/python-versioneer.mk
+++ b/package/python-versioneer/python-versioneer.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_VERSIONEER_VERSION = 0.29
+PYTHON_VERSIONEER_VERSION = 0.30
 PYTHON_VERSIONEER_SOURCE = versioneer-$(PYTHON_VERSIONEER_VERSION).tar.gz
-PYTHON_VERSIONEER_SITE = https://files.pythonhosted.org/packages/32/d7/854e45d2b03e1a8ee2aa6429dd396d002ce71e5d88b77551b2fb249cb382
+PYTHON_VERSIONEER_SITE = https://files.pythonhosted.org/packages/72/74/a699f62f1d63d47e375987205bd63f02524b06447337d7443ff9cbeeff5e
 PYTHON_VERSIONEER_SETUP_TYPE = setuptools
 PYTHON_VERSIONEER_LICENSE = Unlicense
 PYTHON_VERSIONEER_LICENSE_FILES = LICENSE
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
