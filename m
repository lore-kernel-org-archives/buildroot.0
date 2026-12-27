Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4279C606A31F
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 22:37:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=FKHR/qaJ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 155DD605D9;
	Sun, 27 Dec 2026 22:37:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id e0ohHPJ5JwVl; Sun, 27 Dec 2026 22:37:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org F28BB605F9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798411036;
	b=FbWkYY/MsHiX9f2m+vOnvCMMHhRDxJKI/3I5bsZo7Q7bNzATudKeS53HspWBl8VxAQlJ
	 lGKo9Y/c0nXMgplwCUHhCv83TshhkfDcnZMwRhxOEEkqwmvh7Vm3dWfhCaSSWOsaquVok
	 axnm7VyMMww4mtTWFm4FAcnhxpIcLKajB8UxNMFH+Yvhjc2Gn4TSpD/zztGGioDI8arPu
	 pSsxtbAELXo+7ccSmosBwgx7TnSSb3ltcUCTld5cp3z6PytZSBATT6AHtrxCK+JNvgRaf
	 vq8Dlm7e/Qvi6V6kt8yaWmDFd0FUMF96UDm47kMYQdacFG1zslw5hmhla5eZAIWsbhA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798411036;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=4RtZL3fszCasB0y7jrXykwDKliA/a6dMoQXWZTcWh2c=;
	b=bpd0va0e5HXcjKnPa7c9vGejQrViLXLW2QQUYbil2c6/UMtFe5+hQmyQDA0bu8NVw31S
	 qTDadml9eBs82EbnhqOXZwna4SFjTCnigouPKqrvdL8J6LQtMkVOQcP5QAfF+mWnLxVGx
	 mJpX3lNZBX0PtiGo2rE1QEaGEiIXcSdjeXrPfVRn/xpQCXSUokXAUwfdfeuFJgSJx94Bb
	 FfLtjYzBkZALZ4kYaMCLmT720v5MmL2eWrMnKTgOXU4VrZrNxQTwy/o5YM18v7U6sMuSE
	 bAVFn5d7A8CE6itu752hXQZTm+nbQmfhJDQNcHtstd1k6ya2hLWDJsFCaW/dR892Sxw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798411036;
	bh=4RtZL3fszCasB0y7jrXykwDKliA/a6dMoQXWZTcWh2c=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=FKHR/qaJB1wUwPh4dNA4X1Rx40vQNUiqYJ4MDigROt1aTRoBFL4QzgGqiU5/aSHkE
	 fR7m+SRKTF/RplIPzYRM7Z0DxiAyxiFMibzz6adiK5NX528vaKnNq+booiGXCoWJfu
	 wom5jvdy3r5rM9J9hjUr/7206GdqrF1vl6+QHmPoBHnlH+nbDOFdVmHmoGXaVXgZq0
	 1fsSjsxV9XQtAzLvfXfiiGzex3gcJkSgleotmNaAKvATJYb+5IAUuMqHuUSRGagPw4
	 uxkEthLbJl4RfjmGcBIzsMDgRQgwjjO4MtyFxtAes0v8AxHpJj5nk/R7Itu5V73yEA
	 J97nVgyypXcbA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id F28BB605F9;
	Sun, 27 Dec 2026 22:37:15 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id D9E74D3
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 22:37:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id BF90680835
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 22:37:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IYQLIGw4G7NY for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 22:37:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 7FFDA80805
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::533; helo=mail-ed1-x533.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Received: from mail-ed1-x533.google.com (mail-ed1-x533.google.com
 [IPv6:2a00:1450:4864:20::533])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7FFDA80805
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 22:37:12 +0000 (UTC)
Received: by mail-ed1-x533.google.com with SMTP id
 4fb4d7f45d1cf-6d3b66201ceso4103798a12.1
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 14:37:11 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798411030; x=1799015830;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=zRU0QyYCHkj3YS7rTZ5GhsQQHJj0sC7J7ttdUyhtMwQ=;
 b=LjJM9m2mIVqll5/WqB8lfiB000n5gPGutmyIu1L67kOCNlaEC5HijoCiOv0OCsQG5y
 8y7dNEQWDziIKgHP9xmo/VKbFaYsIjT3fpMW+5J2h2NkZStQ+QEnZAkMWtsQUx7PcGAW
 qrA6WfMPQBHscFxvhDRIgAg9KE5DeviWuPJ6cRrMVsO8pscCIcoxXb1fFT4fGxuqZkIT
 kGbANiPokaQW6EsNOlz0avF/WFSpOYCbG39JG13Nol8N/LQ//6ArI7DeI887dAFuMCNo
 A5CkA7abfgFN4D0W3vCSuEvKbEgzeFLQEVjTjnsmn6izLusSgX4zkRasqTdAOe0jzkQX
 eBAA==
X-Gm-Message-State: AB4q+uHY394cWPmPkfb2hl2bKxsOaXSuyJJTfmV/8heyV28289eLMWCf
 DI/vVIg4l7XB7R5XRvfXGjPfp4VwJiPVuJ2hPHq+Bh/Vvt4NuG8HxUoMEsfzPQ==
X-Gm-Gg: AZFdTZePrIaDTyZ51si8HCGYSijC9G/iBxSp1Ge8IsMMymSfG3FVCf/WBCA2hFOSClG
 NJsuD1qQPyKntNq7dpQiV09U1rOJy69dmZo7ENzVSuvC3QEa4Z61/RHJ4prtsDxj6T0YC+88565
 1ba5zFfqvkra2SwJd8iXHsUWuafKebXMu+IMMDq76eejVygdGZf68Z9gMpRIUATORmxSyBiSTkf
 Gq+q80SSGGhTSbfHqmcBMkKJ98YgRmEkTHqY+YyNusTq17BSFAg6NyNCrklLwdiqUFey1PABCxM
 yfwp6E+V8xeZYL2Mh3WRCM6MHqJE90UgZIZfn4Ba14x76pQ0FtwZl+eldXFyzUw+iu+ijTFkGuD
 XMNL0HsxuBBPdf8MiQZ66LRuHVhX7PCEVOj0IdfMWs7mZS+8SXFtKs9jzr4Fz7I+DWVfZOWkkkq
 opFSoqmR+DIkiHq7Vk42j3quwK+pyBHCwMAdHQdYAzTEpqEcfNJA3ys5Dzbg2j2WHg9laHkaAAe
 kSLg5mWXZxn8LrNMChbj8B/E1PxVkjBlGo2A0crMGfredSynW2cLTmwUTA3gLLrYDkQXT5A/Jy9
 nXzSZX2coIArz8EtrQk7XOsrswr67lhjRB4GmktVDov7QIazcZCj6VS+o8ehIOliZ+o+8KWztPZ
 p3e0wCiXI54G75xuif+a9h5loxCHga7KqM+z43Xs0QcLsJJvikx0=
X-Received: by 2002:a05:6402:280d:b0:6bd:37e2:d0f9 with SMTP id
 4fb4d7f45d1cf-6d2fcc615f8mr8935544a12.1.1798411030000; 
 Sun, 27 Dec 2026 14:37:10 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6ce4453c4acsm7198725a12.19.2026.12.27.14.37.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 14:37:09 -0800 (PST)
To: buildroot@buildroot.org
Date: Sun, 27 Dec 2026 23:37:08 +0100
Message-Id: <20261227223708.2207390-2-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261227223708.2207390-1-yegorslists@googlemail.com>
References: <20261227223708.2207390-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 2/2] package/openmpi: bump to version 5.0.11
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Yegor Yefremov via buildroot <buildroot@buildroot.org>
Reply-To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: Julien Olivain <ju.o@free.fr>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://docs.open-mpi.org/en/v5.0.x/release-notes/changelog/v5.0.x.html

- Use the hwloc and libevent packages. PMIx and PRRTE are not
  packaged, so use the bundled copies explicitly.
- Drop --without-ime: the IME check no longer adds
  -I/usr/local/include to CPPFLAGS when IME is not found.
- LICENSE hash changed due to updated copyright years and holders, and
  the addition of the MPICH copyright notice for ROMIO.

Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
Changes v1 -> v2:
  - use the hwloc and libevent packages instead of the bundled copies
    (suggested by Thomas)
  - 64-bit dependency moved to a separate patch

 package/openmpi/Config.in    |  2 ++
 package/openmpi/openmpi.hash | 10 +++++-----
 package/openmpi/openmpi.mk   | 18 ++++++++++--------
 3 files changed, 17 insertions(+), 13 deletions(-)

diff --git a/package/openmpi/Config.in b/package/openmpi/Config.in
index 7e7fe66a4c..0ab0712efc 100644
--- a/package/openmpi/Config.in
+++ b/package/openmpi/Config.in
@@ -18,6 +18,8 @@ config BR2_PACKAGE_OPENMPI
 	depends on BR2_TOOLCHAIN_HAS_THREADS_NPTL
 	depends on BR2_INSTALL_LIBSTDCPP
 	depends on !BR2_STATIC_LIBS # dlfcn.h
+	select BR2_PACKAGE_HWLOC
+	select BR2_PACKAGE_LIBEVENT
 	help
 	  A High Performance Message Passing Library.
 
diff --git a/package/openmpi/openmpi.hash b/package/openmpi/openmpi.hash
index 78c60b2bf1..3207316ae7 100644
--- a/package/openmpi/openmpi.hash
+++ b/package/openmpi/openmpi.hash
@@ -1,6 +1,6 @@
-# From: https://www.open-mpi.org/software/ompi/v4.1/
-md5  72e95168a62a5b951da9afe4f48b0be9  openmpi-4.1.8.tar.bz2
-sha1  821df691e2c37ecc40b2784237cfdfda734bf13a  openmpi-4.1.8.tar.bz2
-sha256  466f68e3132a1dc02710cc2011fafced8336d98359fa2dae4dddcfd5719f12a9  openmpi-4.1.8.tar.bz2
+# From: https://www.open-mpi.org/software/ompi/v5.0/
+md5  284035e88115c3da0f9812ce1141232f  openmpi-5.0.11.tar.bz2
+sha1  02fa478148ebe764013bcc118930681952b89a31  openmpi-5.0.11.tar.bz2
+sha256  e668a3c4acd50c41dc204c8a6dd98a611e0f26af89cf677577fa9be8a2698003  openmpi-5.0.11.tar.bz2
 # Locally computed
-sha256  2db71de9577ebfe15c186605844c470dcecd3717f4ef0118c9440d801c0f58f8  LICENSE
+sha256  634751c4e5423ed5de79e3bff2782c79292c6987ad6d9b72e1f7ad05f05bb16f  LICENSE
diff --git a/package/openmpi/openmpi.mk b/package/openmpi/openmpi.mk
index fcb19fefbc..2033930e0e 100644
--- a/package/openmpi/openmpi.mk
+++ b/package/openmpi/openmpi.mk
@@ -4,20 +4,22 @@
 #
 ################################################################################
 
-OPENMPI_VERSION_MAJOR = 4.1
-OPENMPI_VERSION = $(OPENMPI_VERSION_MAJOR).8
+OPENMPI_VERSION_MAJOR = 5.0
+OPENMPI_VERSION = $(OPENMPI_VERSION_MAJOR).11
 OPENMPI_SITE = https://www.open-mpi.org/software/ompi/v$(OPENMPI_VERSION_MAJOR)/downloads
 OPENMPI_SOURCE = openmpi-$(OPENMPI_VERSION).tar.bz2
 OPENMPI_LICENSE = BSD-3-Clause
 OPENMPI_LICENSE_FILES = LICENSE
 OPENMPI_INSTALL_STAGING = YES
 
-# The macro searching for IME (Infinite Memory Engine) filesystem
-# brings "-I/usr/local/include" in the CPPFLAGS, even if not
-# found. This makes the configuration fail. See:
-# https://github.com/open-mpi/ompi/blob/v4.1.5/config/ompi_check_ime.m4#L35
-# Disable explicitly to avoid the issue.
-OPENMPI_CONF_OPTS = --without-ime
+OPENMPI_DEPENDENCIES = hwloc libevent
+
+# PMIx and PRRTE are not packaged in Buildroot, use the bundled copies
+OPENMPI_CONF_OPTS = \
+	--with-hwloc=external \
+	--with-libevent=external \
+	--with-pmix=internal \
+	--with-prrte=internal
 
 # Enabling Fortran support requires pre-seeding the configure script
 # with various values that cannot be guessed, so we provide cache
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
