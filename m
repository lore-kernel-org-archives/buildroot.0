Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9958D606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 22:10:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=LlQUknmg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ny+zCUVT
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7241440BF8;
	Wed, 23 Dec 2026 22:10:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id heegjIHteXqU; Wed, 23 Dec 2026 22:10:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 4DDBF40BEF
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798063810;
	b=q4Cvf9QunbcpVprrKBbFZqtWAxEyTkwYiHkcQs8pzIwPJAmC6QhfJSrciVbbioW2fncZ
	 49+lQJj7pVAqS6GBd73u/3uHTEhY2bASdYKN9w+Af8OOLOJsntP7TuTRr/UweIVHpvQ46
	 aLH99rS5eZXoJDe35XBHzlC+bkgaV0tdcyHRAsGq/+nSMcHZdnbOVXVeBxYAqaJyQ41sA
	 0QMtGxCsALBq4AN720ErN5R1W7sh0jnJ/Jf2jp1i9ITYPTekB6gKbjQWWrynpgLGyd43R
	 4DTsHawf04+xyEAlgyfp5FocnvG4D7AiWeIbJ0dvP/aNeDS4DCmvA0PHqsxNaQFAmBQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798063810;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=ZYBKjx5kIoB0Rvi0/KA3t7jmU7ZcNmxIX4TO5imGxOQ=;
	b=HSoes/7FovN3uZB9LERMsk8/CiuVx04JnGfsmyx3fMWHQBn7aESYsbDmyw9nQwMQ4Dti
	 f0VctBraCn20NeS279xAkm6PYVdMp8ZXDJ703zz0b/zQBkMY6qYaU2aD8wDTCGDI5GpAn
	 UMrS0H1j7HAtnZX9I547AM+jb1PHycRucT2Tyf2ySokMeyOpn3FxOPXnY6Wd23Bf9pLBL
	 1aYuEJBoSxvlHphf1sji1xlnR4J0DjNhhD8xYy3qqLPioeHLcuMIzraUbfK6GTl9FFjR/
	 y0dxnx0whLKjiRw0JQi7mFi7qpMv5oCi7ot+n8XmdEIvO+3XzbzMepvUm8znQJ6ADgA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798063810;
	bh=ZYBKjx5kIoB0Rvi0/KA3t7jmU7ZcNmxIX4TO5imGxOQ=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=LlQUknmgt0C3IYX6MwEm5+QWYnC0acMLlX/DQDhTs7g9pHWUsTwPs4KlgEwiI7f/V
	 9prC8VD6ndC/Nw+hQXdrt3bBENkvQzRRX7KH/dTFwSfm/T4j/lL04ncDJtjir/zeAF
	 Xf2rn+Ose8UjaNLVyfVKH47etojUz3pt0zWIMxwvDtHPVBXMtwlhFJLPXKfZKuE8GF
	 W1TPusm5Z758h80Vc8Ocqu+xtikAPNsqalWYQL9VbvHRPdIsZvARa/C8pldsq81Cj3
	 YRcog0OOo7WtJLQ8CxhSKGGfuplxvz5hqM2WGdEWnGKGl2/m5ZvKmKrxRO9XlwQhwb
	 VxStFRczK9CDw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4DDBF40BEF;
	Wed, 23 Dec 2026 22:10:10 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 1BCC12A8
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:10:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0D37B400E5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:10:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Tq5ekIsXtpGe for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 22:10:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 350324008F
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::2e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::2e; helo=mail-oa1-x2e.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=Ny+zCUVT
Received: from mail-oa1-x2e.google.com (mail-oa1-x2e.google.com
 [IPv6:2001:4860:4864:20::2e])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 350324008F
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:10:05 +0000 (UTC)
Received: by mail-oa1-x2e.google.com with SMTP id
 586e51a60fabf-512d76806a8so1348621fac.2
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:10:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798063805; x=1798668605; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=AS5nPpiyMMNdwMY4J4sUyBMlI89nQdrHAIaikgu54Wk=;
 b=Ny+zCUVTw87L3uAh81J0vj521IW1PbxgLdRzhq0fyO6jI3k6FiwKS9h4L0UGPGj8SG
 Rc0/7zsoPOUIuzHv5uBzkjWLWzzuzrALimmc8cGt3dLStV/oi51hj52bi8JV8p0co3pB
 H8Xfq3ygnPvus0z40DwV6XRc5e9TZ9shPsAci1EBzuXHb6hId8wM1cbChSHLR/8fug3w
 MRAbdkwAXX9Ojsq7B4wq5FcsMp4sqjZQ0i2OIUdfpRWX4WOeNieHRIAem/SxdFBHnDVb
 QqiZnz9q36TcUaM5kfVzHLBCEnGSkLPHyJgebayIiadELvbxnl407GCzzeU9JGcB2dRc
 CvSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798063805; x=1798668605;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=AS5nPpiyMMNdwMY4J4sUyBMlI89nQdrHAIaikgu54Wk=;
 b=MjJDfmlaQiMmCKheK7bIcMpmfQ7UdJS2QMHIpJLTls8KK4txN7trin+MWZ3yoeErMQ
 /cYTBeGPm6HRrfyToQXEvtia23pBcPh1nOlTGWiVqCuWuAUPg0f9RVHpCz7OTz6hOAcM
 IW2jpU0KUZC7mcNmsMnqDNhdkd/1H3bjLb1ich9TmBM5283tq6q6o/LFKmlDkDk/mx7s
 hvFNKC9CAKFvuZyPIcBxdolzLE1gOrRiN5sMpk+Z8fg4osu6B133LJd7JDS7UZglld1b
 4BT1okk9gQxYNQrMgneMGC2JdAMALKKnU56Zb6LkUYh0K/zKGmCPwu6AiWkI5sjk71yl
 eJMg==
X-Gm-Message-State: AB4q+uHWxqDsuWfB0bJdBC/jh1rA6vpwyJGGnlZwphTKRQyq6SUEB7Cv
 tYhgiuS4wdmJ9U1NFegEbcDY4uEQa5MLlVkKxTTRA3QeoOd2KlpLoHpdVi6BeiQK
X-Gm-Gg: AZFdTZc4pTqJcYprLVPW9aabxma04YtVAlfHNMdu4IVd51Wl6ZKENts2bvdkYPJ8tq6
 Hz/OGzpBY+w0TkLlu2K4k6RJiC7g4PV9NCkYO3yadtqtM0QZ6aDSy6KpxD2HsEB34wDZYPeTLp2
 IuiwRekW8emIY+bMeel4T3SMFezdCT/qhSh25lRvB6Eq7IQ91nXh61zPIDR46Kn3//xBe+bLtUA
 ToX39kFWGZ7mS4wNs32G3yiInC5lVhZIxiwedPJzbVCXEmzLaNEHdhNlng8ZUZPbA/yMiwz7cip
 1SuwqVtbzo6vggbKW8D3gIJaYdWlDyrmH573uY0rzRXNOZkyiKEWAlvCW9hutahnQzVUP5y2fkr
 nT1SB1H3mS+yITctXR3yc69/sw6Ui+rj1PsONPw0pG6+p2hYYub47O8k9y3CXOJ01phdbB5tEPN
 jYuephEa6qeBoBW+jnvsY+2ZAIJ+ypgNCxRaEmYr0uBQNR98ICyhDtsDY1g8Ebgf7+qBRLW5i8y
 +hXKiFxSBOSRWeBn64RG+z9lHUqCi1fpnoqCUZOPlNI/sPq1kQtE5hQpXBmXqgN2k9YD8HdhWnC
 3Q6G5hU7a3bwCd0fMu7mmvSYzSrfTSoWDMidawkzqhlGfefBbo+qt/+3FIznamtvmIzv5FpXvrS
 CDCTy90x1Y9qBgNB2PSLaI5j+7XvTcae3BQEF1MZJaQZs3oOZEJ9p2mDZdxvIOYH/6nfo3f1SBE
 II7w2yJCoBQGf8jCe5jaoht3NV/TkU9xZVTAJEqlPunDXTBo6wq1uRLWg9Jy53QECFd2m8q+SOR
 HPU+yie5fHjhjNqlALz+AUX
X-Received: by 2002:a05:6808:470b:b0:582:5eb0:324c with SMTP id
 5614622812f47-589a31499b8mr6254835b6e.34.1798063804915; 
 Wed, 23 Dec 2026 14:10:04 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-5227b135d87sm1611579fac.10.2026.12.23.14.10.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 14:10:04 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 15:09:57 -0700
Message-ID: <20261223220959.552929-3-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223220959.552929-1-james.hilliard1@gmail.com>
References: <20261223220959.552929-1-james.hilliard1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 3/5] package/pkg-python: add meson setup type
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Eric Le Bihan <eric.le.bihan.dev@free.fr>,
 Xukai Wang <kingxukai@zohomail.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Julien Olivain <ju.o@free.fr>,
 Gwenhael Goavec-Merou <gwenhael.goavec-merou@trabucayre.com>,
 Guillaume William Brs <guillaume.bressaix@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>,
 Woodrow Douglass <wdouglass@carnegierobotics.com>,
 Jagan Teki <jagan@amarulasolutions.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Romain Naour <romain.naour@gmail.com>,
 Fabrice Fontaine <fontaine.fabrice@gmail.com>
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

Use the Meson infrastructure's setup options, compiler flag defaults
and cross-file generator when building Python wheels with meson-python.
Install the resulting wheels through the existing Python infrastructure.

Pass package CONF_OPTS as individual setup-args settings while
preserving quoted and empty values. Retain the Meson build directory
for incremental builds and diagnostics.

Document the new setup type.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 docs/manual/adding-packages-python.adoc | 31 +++++++++++---
 package/pkg-python.mk                   | 54 ++++++++++++++++++++++++-
 2 files changed, 77 insertions(+), 8 deletions(-)

diff --git a/docs/manual/adding-packages-python.adoc b/docs/manual/adding-packages-python.adoc
index d6bae299a0..2dc773545c 100644
--- a/docs/manual/adding-packages-python.adoc
+++ b/docs/manual/adding-packages-python.adoc
@@ -4,7 +4,7 @@
 === Infrastructure for Python packages
 
 This infrastructure applies to Python packages that use the standard
-Python setuptools, pep517, flit or maturin mechanisms as their build
+Python setuptools, pep517, flit, maturin or meson mechanisms as their build
 system, generally recognizable by the usage of a +setup.py+ script or
 +pyproject.toml+ file.
 
@@ -51,9 +51,9 @@ On line 13, we declare our dependencies, so that they are built
 before the build process of our package starts.
 
 On line 14, we declare the specific Python build system being used. In
-this case the +setuptools+ Python build system is used. The seven
+this case the +setuptools+ Python build system is used. The eight
 supported ones are +flit+, +hatch+, +pep517+, +poetry+, +setuptools+,
-+setuptools-rust+ and +maturin+.
++setuptools-rust+, +maturin+ and +meson+.
 
 Finally, on line 16, we invoke the +python-package+ macro that
 generates all the Makefile rules that actually allow the package to be
@@ -96,14 +96,16 @@ Note that:
 One variable specific to the Python infrastructure is mandatory:
 
 * +PYTHON_FOO_SETUP_TYPE+, to define which Python build system is used
-  by the package. The seven supported values are +flit+, +hatch+,
-  +pep517+, +poetry+, +setuptools+, +setuptools-rust+ and +maturin+.
+  by the package. The eight supported values are +flit+, +hatch+,
+  +pep517+, +poetry+, +setuptools+, +setuptools-rust+, +maturin+
+  and +meson+.
   If you don't know which one is used in your package, look at the
   +setup.py+ or +pyproject.toml+ file in your package source code,
   and see whether it imports things from the +flit+ module or the
   +setuptools+ module. If the package is using a +pyproject.toml+
   file without any build-system requires and with a local in-tree
-  backend-path one should use +pep517+.
+  backend-path one should use +pep517+. Packages using the +mesonpy+
+  build backend should use +meson+.
 
 A few additional variables, specific to the Python infrastructure, can
 optionally be defined, depending on the package's needs. Many of them
@@ -132,6 +134,23 @@ therefore only use a few of them, or none.
   build backend use the +--config-setting=+ (+-C+) flag of the +build+
   module.
 
+* +PYTHON_FOO_CONF_OPTS+, for +meson+ packages, to specify
+  additional options to pass to +meson setup+. These options follow the
+  default options shared with the xref:meson-package-reference[Meson infrastructure].
+  Quote arguments containing spaces as for +FOO_CONF_OPTS+ in that
+  infrastructure. The host variant uses +HOST_PYTHON_FOO_CONF_OPTS+.
+
+* +PYTHON_FOO_CFLAGS+, +PYTHON_FOO_CXXFLAGS+, +PYTHON_FOO_FCFLAGS+ and
+  +PYTHON_FOO_LDFLAGS+, for +meson+ target packages, to override
+  the compiler and linker flags in the generated Meson cross file.
+  They default to +TARGET_CFLAGS+, +TARGET_CXXFLAGS+, +TARGET_FCFLAGS+
+  and +TARGET_LDFLAGS+, respectively.
+
+* +PYTHON_FOO_MESON_EXTRA_BINARIES+ and
+  +PYTHON_FOO_MESON_EXTRA_PROPERTIES+, for +meson+ target
+  packages, to add entries to the Meson cross file. They have the same
+  format as the corresponding variables in the Meson infrastructure.
+
 * +PYTHON_FOO_INSTALL_TARGET_OPTS+, +PYTHON_FOO_INSTALL_STAGING_OPTS+,
   +HOST_PYTHON_FOO_INSTALL_OPTS+ to specify additional options to pass
   to the Python +setup.py+ script (for setuptools packages) or
diff --git a/package/pkg-python.mk b/package/pkg-python.mk
index 32ace4aac1..f040f53bdb 100644
--- a/package/pkg-python.mk
+++ b/package/pkg-python.mk
@@ -285,6 +285,27 @@ HOST_PKG_PYTHON_POETRY_BUILD_CMD = \
 HOST_PKG_PYTHON_POETRY_INSTALL_CMD = \
 	$(HOST_PKG_PYTHON_PEP517_INSTALL_CMD)
 
+# Target meson packages
+PKG_PYTHON_MESON_ENV = \
+	$(PKG_PYTHON_PEP517_ENV)
+
+PKG_PYTHON_MESON_INSTALL_TARGET_CMD = \
+	$(PKG_PYTHON_PEP517_INSTALL_TARGET_CMD)
+
+PKG_PYTHON_MESON_INSTALL_STAGING_CMD = \
+	$(PKG_PYTHON_PEP517_INSTALL_STAGING_CMD)
+
+PKG_PYTHON_MESON_DEPENDENCIES = \
+	$(PKG_PYTHON_PEP517_DEPENDENCIES) \
+	host-python-meson-python
+
+# Host meson packages
+HOST_PKG_PYTHON_MESON_ENV = \
+	$(HOST_PKG_PYTHON_PEP517_ENV)
+
+HOST_PKG_PYTHON_MESON_INSTALL_CMD = \
+	$(HOST_PKG_PYTHON_PEP517_INSTALL_CMD)
+
 ################################################################################
 # inner-python-package -- defines how the configuration, compilation
 # and installation of a Python package should be done, implements a
@@ -311,8 +332,8 @@ endif
 
 $(2)_SETUP_TYPE_UPPER = $$(call UPPERCASE,$$($(2)_SETUP_TYPE))
 
-ifneq ($$(filter-out setuptools setuptools-rust pep517 flit flit-bootstrap hatch maturin poetry,$$($(2)_SETUP_TYPE)),)
-$$(error "Invalid $(2)_SETUP_TYPE. Valid options are 'maturin', 'setuptools', 'setuptools-rust', 'pep517', 'flit', 'hatch' or 'poetry'.")
+ifneq ($$(filter-out setuptools setuptools-rust pep517 flit flit-bootstrap hatch maturin poetry meson,$$($(2)_SETUP_TYPE)),)
+$$(error "Invalid $(2)_SETUP_TYPE. Valid options are 'maturin', 'setuptools', 'setuptools-rust', 'pep517', 'flit', 'hatch', 'poetry' or 'meson'.")
 endif
 ifeq ($(4)-$$($(2)_SETUP_TYPE),target-flit-bootstrap)
 $$(error flit-bootstrap setup type only supported for host packages)
@@ -374,6 +395,35 @@ $(2)_DOWNLOAD_POST_PROCESS = cargo
 $(2)_DOWNLOAD_DEPENDENCIES = host-rustc
 endif # SETUP_TYPE
 
+ifeq ($$($(2)_SETUP_TYPE),meson)
+ifeq ($(4),target)
+$(call PKG_MESON_SET_TARGET_FLAGS,$(2))
+
+ifndef $(2)_CONFIGURE_CMDS
+define $(2)_CONFIGURE_CMDS
+	$$(PKG_MESON_GENERATE_CROSS_FILE)
+endef
+endif
+endif
+
+ifndef $(2)_BUILD_CMDS
+define $(2)_BUILD_CMDS
+	(cd $$($$(PKG)_BUILDDIR)/; \
+		set --; \
+		for arg in $$(PKG_MESON_$(call UPPERCASE,$(4))_OPTS) $$($$(PKG)_CONF_OPTS); do \
+			set -- "$$$$@" "-Csetup-args=$$$$arg"; \
+		done; \
+		$$($(if $(filter host,$(4)),HOST_)PKG_PYTHON_MESON_ENV) \
+		$$($$(PKG)_ENV) \
+		$$(HOST_DIR)/bin/python3 \
+		$$($(if $(filter host,$(4)),HOST_)PKG_PYTHON_PEP517_BUILD_CMD) \
+		-Cbuild-dir=$$($$(PKG)_SRCDIR)/buildroot-build \
+		$$(addprefix -Ccompile-args=,$$(NINJA_OPTS)) \
+		"$$$$@" $$($$(PKG)_BUILD_OPTS))
+endef
+endif
+endif
+
 ifeq ($(4),target)
 #
 # Build step. Only define it if not already defined by the package .mk
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
