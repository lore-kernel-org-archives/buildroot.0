Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 300C7606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 22:10:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=fyREkbc8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GP4kgqbN
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0ED2081096;
	Wed, 23 Dec 2026 22:10:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xXy8dWzfALpU; Wed, 23 Dec 2026 22:10:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 6BCDB80FFA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798063814;
	b=QGMUsVwcj/B3lJoRai3smwEHibkx0gDe42A75qTxMD7vTLUs+fvJpnyhX691QHH50phj
	 LtNTluFDjdEW5n9gHFTsz4j2AzgjFycVHuLXpomC3pSWy7teSkWWhbu0qAfDN9P/9O+06
	 qzBSVPQOq7SzsHqtY90URxPQvTvJBRli7Ce00uaxHzyir1zBY2GdgweQv3jvKVvy7L4OG
	 LZaYRFLGYgx4xrENDzycpl5xk7EIgwAMbyBQ+Cve4hsXtidPg9GnrrP+OSB3MmGr0QV+Z
	 sjiJ2CchpI5O23ZONpKBDzQ8w6F89bxetQUN8XhhnLYw2a+tpkqOb2uC80peBJhYaFg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798063814;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=vY3R7cSkdFT/UamZq0O8WL4FEAbIg6x4msHZ0RrOYeM=;
	b=a7/gVImKHOKSZysn0QLs+3dwCkgEZECV5MobpTukJr4EG+G9EafcQABMNf9zNBqI1azM
	 iAXtJ96Jz8PXift03niXmWYkW/axpbP9Swwn2WTmyse527mNLfqjW+W5Fp5Bgux42WObK
	 SUexlrHyGG6evigf2Wo/LBlm0+G8cvnfoOrNmFgCwGisvgL7a952R6DHIZ0uKYGhQqsPj
	 XV0btjxQj5KBdX1Czscak3agPeCtcUsyxxz6MJ4Q3gZ7ZQvyO4yzmHjDww5mXAnqYtLzo
	 WwfHKWd+KAy9nnkzdPJZvkPjT92+SZlN/Pl53bDCfep8D0UN8DA75SyEKTNL/rrdJnQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GP4kgqbN;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798063814;
	bh=vY3R7cSkdFT/UamZq0O8WL4FEAbIg6x4msHZ0RrOYeM=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=fyREkbc8uydbZTXedY051389prGrb6KymrYEgeu+VGTl8UKGDWsKwSH120EvUYFch
	 QHfeUX8Yu1dzIYj9XkFtMescMjAO5sLq7U87wfoRuAQhCn5PX7Kdgl3x8iea/NUVaE
	 ZpgM7lssxatUgmm2AaSa2cbgRXzF715oYEKZPHZwPNgXRTxtQ1Csz7t2LkReQTzpy/
	 hmUPA5JJ8u2Ixrj0gbz5gE2ySQdCvobq00s08sTzMBX9ZD1HbGh0acRc1Frrnmvy8D
	 inMTAJKUMVTDF0RvQdgsWSSx6GwvCmbJsKvNOZqUomMEgeSmACCXkYTPwmwVlzIK7t
	 /V6NliqVmu5Fg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6BCDB80FFA;
	Wed, 23 Dec 2026 22:10:14 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8463E2A8
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:10:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 74A4C80FBC
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:10:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cdYrl3viNvPK for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 22:10:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 8A70E80FA2
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2d; helo=mail-oo1-xc2d.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=GP4kgqbN
Received: from mail-oo1-xc2d.google.com (mail-oo1-xc2d.google.com
 [IPv6:2607:f8b0:4864:20::c2d])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8A70E80FA2
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:10:07 +0000 (UTC)
Received: by mail-oo1-xc2d.google.com with SMTP id
 006d021491bc7-702fd86d674so2277491eaf.2
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 14:10:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798063806; x=1798668606; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=n8m56NwJi65JbZzPFPt+wHLHPcmZ/iv6zKzFUk0M+aI=;
 b=GP4kgqbNPLcOiCNk94zJItbXWohnJnZf0e/OYTQ5mscBNhGYbnSjrp7RtXTIolGV5I
 x3cx5KgRDWhy8TrTG57KboAWSFH+4TL3f6Gyx4gSiVTXRRayLiBqiIhrCgX0X6uSrzq2
 eJosh72wCAZF0/yW8Hc3UwNR161oDH/ulUUDTIBBCzEou/D7Q1TbN99vMZEnPR62HWn7
 UROt6JLDbAMgS8WtFf03oO7h5Q8fvvcuXsj1zEIIb49JTe55Ihv/s/BV+IxuIg26oRIG
 SO5BbdosPpOYkd9M61HcLUwiHWgrU0fvMVVS4e7Zx2LQ98eyjJpXhCt+DQzTPpEoGIGl
 MzXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798063806; x=1798668606;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=n8m56NwJi65JbZzPFPt+wHLHPcmZ/iv6zKzFUk0M+aI=;
 b=DePbwiKgHnZ3Wdc6dO1Gjcr7JNyeLBuxyKb6ycRVc22n+O3IswzeNesQgvX5XYyq24
 UrOO9WzHv722rcbJoCHuHzVbvrPl+eHRAWlCJ2EzeYUHeU3RevCr8fi+PDvr/0I0NGBV
 jH6lncKaW3LU+4ExUdiu8uASJo6SG7c8NRh5meDy8gBsD7z8FQDVnkdcBjvYSEx3sSiu
 QbbdqRG2InLvWgqhdAzjkGG9zvtoqI+NepCeyI/FHDlAHPTafrtLjjnjuo67vPQqoRsx
 gIgb84LPbyFyBpm0bEdWMqugDaiYUS6ggjgU0VqtXw1CVVQ1Uq8P/C6608TF6fO4b4Pd
 BAZA==
X-Gm-Message-State: AB4q+uGcqaweSb23o4hCg92UFxLy9F5zWryvylZPKZ6x66TquBne9zER
 7stF4mBH0aRzfSefG905DtbuvSYiQWA16XYsLaPVk8klSucBzoneOOP+lpsvCYHK
X-Gm-Gg: AZFdTZdtI1KiJr1Jp+jpPKWmgF4IRoE1QrPgbFVKA95+So99hCl0ZLTux8wzwyKDva+
 40q0E66DE0Ii/R5w+qnG4PdGeAwGM7zL+aJQyKRB0OVYjJiEHD+XGUCVPNwWrgqBQlYhe9PbyJq
 XcT8D1LY5/YmghMFiF0Hj4UKThWRmUZ5zHjg8VMCZEYpdfV0kkFblE4/s0v/F/uqw9ww6xglZor
 wPUomDoMKUECS2jNXHsfQsoA/YpZachepiRnmq08W/PioyZ9OKDP6XmLchD8C1LIYHI4AYNYPgN
 +6lINYP08VCypnBdZhWFK+0m2k+PGoI3OmwJesWqfLlY9cIDrAVSoFMqV1bWgxmTzxmFOjxoNuz
 6DRD6+GoenbYj7fTHQoLW65PqzJVWEdGRB+HSpXuRYgRES4BsXEZM+Jt+EABFKtE90pQoggWAl4
 56NQGI11TY5ddurkS20BZKNr2Mt8SibJUS94AI5efkSBCYpWGlVnXgq3av5SeV8YPkeBNXd/ec/
 nwFNyWFznwLXFDGm4GkAR7xyxxtyT3JZHoG9cAaexy/VSRQUTVt0JshT+3c4VefFODQTCHIFPeE
 zAmWnBxrzs7ZJ5FJzM52gfZhO0YibEV1+03bKHNEEvrh82d1D7WvcUF0/WcBkiymDtGLphYw6nx
 p/tGLSkf+VLK7KtSxsWsP+Ei/fKd4Ocx86UNAfP03FKWSaZMT9LZ5KKTSDlSpQWJLIFbbJpLKeJ
 qIwPqLNiuKXXe+Crr1zcyN/c0GxEB4xxa3yDJ7IqTQu2U/04A2hxr/wd0U+9mCNdH8ZqHegJSrk
 DhqN+NomAMolavjaAG64ORZ
X-Received: by 2002:a05:6820:c91:b0:71d:804:2aa4 with SMTP id
 006d021491bc7-73abcd62a90mr6072415eaf.7.1798063806012; 
 Wed, 23 Dec 2026 14:10:06 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-5227b135d87sm1611579fac.10.2026.12.23.14.10.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 14:10:05 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 15:09:58 -0700
Message-ID: <20261223220959.552929-4-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223220959.552929-1-james.hilliard1@gmail.com>
References: <20261223220959.552929-1-james.hilliard1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 4/5] package/python-numpy: bump to version
 2.5.3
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
 Xukai Wang <kingxukai@zohomail.com>, Julien Olivain <ju.o@free.fr>,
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use the meson setup type for both host and target builds. Let
meson-python invoke the vendored Meson and install the generated wheels.
Use the none value to disable BLAS and LAPACK when unavailable.

Raise the GCC requirement to version 10 and propagate the target and
host compiler requirements to dependent packages.

Use the standalone Dragon4 license file and add the bundled 0BSD and
CC0-1.0 licenses to match the upstream licensing metadata:
https://github.com/numpy/numpy/commit/0f39fd27ff149b25f74fc58d589c92b4fd881226

Install numpy.pc in the standard pkg-config directory for host and
staging builds. Keep its prefix relative so dependent packages can find
NumPy through pkg-config after per-package copying or SDK relocation.

Drop the obsolete npymath.ini staging fixup.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
Changes v1 -> v2:
  - Rebase the Kismet changes and keep the wchar requirement for
    protobuf (Giulio Benetti).
---
 package/gnuradio/Config.in             |  8 +--
 package/kismet/Config.in               |  6 +--
 package/opencv4/Config.in              |  6 +--
 package/piglit/Config.in               | 10 ++--
 package/python-gymnasium/Config.in     |  6 +--
 package/python-matplotlib/Config.in    | 10 ++--
 package/python-ml-dtypes/Config.in     |  8 +--
 package/python-numpy/Config.in         |  6 +--
 package/python-numpy/python-numpy.hash |  8 +--
 package/python-numpy/python-numpy.mk   | 70 ++++++++++++--------------
 package/python-scipy/Config.in         | 10 ++--
 package/python-zlmdb/Config.in         |  6 +--
 package/uhd/Config.in                  | 10 ++--
 13 files changed, 80 insertions(+), 84 deletions(-)

diff --git a/package/gnuradio/Config.in b/package/gnuradio/Config.in
index 0e8dc66dc4..cc0d4bed19 100644
--- a/package/gnuradio/Config.in
+++ b/package/gnuradio/Config.in
@@ -79,8 +79,8 @@ config BR2_PACKAGE_GNURADIO_PYTHON
 	depends on BR2_PACKAGE_PYTHON3
 	depends on BR2_PACKAGE_PYTHON_NUMPY_ARCH_SUPPORTS
 	depends on BR2_TOOLCHAIN_USES_GLIBC || BR2_TOOLCHAIN_USES_MUSL # python-numpy
-	depends on BR2_HOST_GCC_AT_LEAST_9 # host-python-numpy
-	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_9 # python-numpy
+	depends on BR2_HOST_GCC_AT_LEAST_10 # host-python-numpy
+	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_10 # python-numpy
 	select BR2_PACKAGE_BOOST_PYTHON
 	select BR2_PACKAGE_PYTHON_NUMPY # runtime
 	select BR2_PACKAGE_PYTHON_PYBIND
@@ -88,10 +88,10 @@ config BR2_PACKAGE_GNURADIO_PYTHON
 	help
 	  Enable python component
 
-comment "python support needs a glibc or musl toolchain w/ gcc >= 9, host gcc >= 9"
+comment "python support needs a glibc or musl toolchain w/ gcc >= 10, host gcc >= 10"
 	depends on BR2_PACKAGE_PYTHON3
 	depends on BR2_PACKAGE_PYTHON_NUMPY_ARCH_SUPPORTS
-	depends on !BR2_TOOLCHAIN_GCC_AT_LEAST_9 || !BR2_HOST_GCC_AT_LEAST_9 || \
+	depends on !BR2_TOOLCHAIN_GCC_AT_LEAST_10 || !BR2_HOST_GCC_AT_LEAST_10 || \
 		!(BR2_TOOLCHAIN_USES_GLIBC || BR2_TOOLCHAIN_USES_MUSL)
 
 config BR2_PACKAGE_GNURADIO_SOAPY
diff --git a/package/kismet/Config.in b/package/kismet/Config.in
index d03bf199f4..032a207af9 100644
--- a/package/kismet/Config.in
+++ b/package/kismet/Config.in
@@ -36,7 +36,7 @@ config BR2_PACKAGE_KISMET_PYTHON_TOOLS
 	depends on BR2_PACKAGE_PROTOBUF_ARCH_SUPPORTS # protobuf
 	depends on BR2_USE_WCHAR # protobuf
 	depends on BR2_PACKAGE_PYTHON_NUMPY_ARCH_SUPPORTS # python-numpy
-	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_8 # protobuf
+	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_10 # python-numpy
 	depends on BR2_PACKAGE_PYTHON3
 	depends on !BR2_STATIC_LIBS # protobuf
 	depends on BR2_TOOLCHAIN_USES_GLIBC || BR2_TOOLCHAIN_USES_MUSL # python-numpy
@@ -53,12 +53,12 @@ comment "python tools needs python3"
 	depends on BR2_PACKAGE_PROTOBUF_ARCH_SUPPORTS
 	depends on BR2_PACKAGE_PYTHON_NUMPY_ARCH_SUPPORTS
 
-comment "python tools needs a glibc or musl toolchain w/ wchar, dynamic library, gcc >= 8"
+comment "python tools needs a glibc or musl toolchain w/ wchar, dynamic library, gcc >= 10"
 	depends on BR2_STATIC_LIBS
 	depends on BR2_PACKAGE_PROTOBUF_ARCH_SUPPORTS
 	depends on BR2_PACKAGE_PYTHON_NUMPY_ARCH_SUPPORTS
 	depends on !(BR2_TOOLCHAIN_USES_GLIBC || BR2_TOOLCHAIN_USES_MUSL) || \
-		!BR2_TOOLCHAIN_GCC_AT_LEAST_8 || !BR2_USE_WCHAR
+		!BR2_TOOLCHAIN_GCC_AT_LEAST_10 || !BR2_USE_WCHAR
 
 config BR2_PACKAGE_KISMET_SERVER
 	bool "Install server"
diff --git a/package/opencv4/Config.in b/package/opencv4/Config.in
index 05d1109d9a..969a1158a1 100644
--- a/package/opencv4/Config.in
+++ b/package/opencv4/Config.in
@@ -174,16 +174,16 @@ config BR2_PACKAGE_OPENCV4_LIB_PYTHON
 	depends on BR2_PACKAGE_PYTHON3
 	depends on BR2_PACKAGE_PYTHON_NUMPY_ARCH_SUPPORTS
 	depends on BR2_TOOLCHAIN_USES_GLIBC || BR2_TOOLCHAIN_USES_MUSL # python-numpy
-	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_9 # python-numpy
+	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_10 # python-numpy
 	select BR2_PACKAGE_PYTHON_NUMPY
 	help
 	  Include opencv_python module into the OpenCV build.  No
 	  python example is installed.
 
-comment "python support needs a glibc or musl toolchain w/ gcc >= 9"
+comment "python support needs a glibc or musl toolchain w/ gcc >= 10"
 	depends on BR2_PACKAGE_PYTHON3
 	depends on BR2_PACKAGE_PYTHON_NUMPY_ARCH_SUPPORTS
-	depends on !BR2_TOOLCHAIN_GCC_AT_LEAST_9 ||\
+	depends on !BR2_TOOLCHAIN_GCC_AT_LEAST_10 ||\
 		!(BR2_TOOLCHAIN_USES_GLIBC || BR2_TOOLCHAIN_USES_MUSL)
 
 config BR2_PACKAGE_OPENCV4_LIB_SHAPE
diff --git a/package/piglit/Config.in b/package/piglit/Config.in
index 48b7641909..a3dbd49efd 100644
--- a/package/piglit/Config.in
+++ b/package/piglit/Config.in
@@ -8,8 +8,8 @@ config BR2_PACKAGE_PIGLIT
 		BR2_PACKAGE_WAFFLE_SUPPORTS_GBM
 	depends on BR2_INSTALL_LIBSTDCPP # mesa3d-demos, python-numpy
 	depends on BR2_TOOLCHAIN_USES_GLIBC || BR2_TOOLCHAIN_USES_MUSL # python-numpy
-	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_9 # python-numpy
-	depends on BR2_HOST_GCC_AT_LEAST_9 # host-python-numpy
+	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_10 # python-numpy
+	depends on BR2_HOST_GCC_AT_LEAST_10 # host-python-numpy
 	select BR2_PACKAGE_LIBDRM if BR2_PACKAGE_HAS_LIBGL
 	select BR2_PACKAGE_LIBPNG
 	select BR2_PACKAGE_LIBXKBCOMMON if BR2_PACKAGE_WAYLAND
@@ -34,8 +34,8 @@ config BR2_PACKAGE_PIGLIT
 
 	  https://piglit.freedesktop.org
 
-comment "piglit needs a glibc or musl toolchain w/ C++, gcc >= 9, host gcc >= 9"
+comment "piglit needs a glibc or musl toolchain w/ C++, gcc >= 10, host gcc >= 10"
 	depends on !BR2_INSTALL_LIBSTDCPP || \
-		!BR2_TOOLCHAIN_GCC_AT_LEAST_9 || \
-		!BR2_HOST_GCC_AT_LEAST_9 || \
+		!BR2_TOOLCHAIN_GCC_AT_LEAST_10 || \
+		!BR2_HOST_GCC_AT_LEAST_10 || \
 		!(BR2_TOOLCHAIN_USES_GLIBC || BR2_TOOLCHAIN_USES_MUSL)
diff --git a/package/python-gymnasium/Config.in b/package/python-gymnasium/Config.in
index 3fc9df5a1c..155d73c3a5 100644
--- a/package/python-gymnasium/Config.in
+++ b/package/python-gymnasium/Config.in
@@ -3,7 +3,7 @@ config BR2_PACKAGE_PYTHON_GYMNASIUM
 	depends on BR2_PACKAGE_PYTHON_NUMPY_ARCH_SUPPORTS # python-numpy
 	depends on BR2_INSTALL_LIBSTDCPP # python-numpy
 	depends on BR2_TOOLCHAIN_USES_GLIBC || BR2_TOOLCHAIN_USES_MUSL # python-numpy
-	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_9 # python-numpy
+	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_10 # python-numpy
 	depends on BR2_HOST_GCC_AT_LEAST_9  # host-python-numpy
 	select BR2_PACKAGE_PYTHON_CLOUDPICKLE # runtime
 	select BR2_PACKAGE_PYTHON_FARAMA_NOTIFICATIONS # runtime
@@ -15,8 +15,8 @@ config BR2_PACKAGE_PYTHON_GYMNASIUM
 
 	  https://gymnasium.farama.org
 
-comment "python-gymnasium needs a glibc or musl toolchain w/ C++, gcc >= 9"
+comment "python-gymnasium needs a glibc or musl toolchain w/ C++, gcc >= 10"
 	depends on BR2_PACKAGE_PYTHON_NUMPY_ARCH_SUPPORTS
 	depends on !BR2_INSTALL_LIBSTDCPP || \
-		!BR2_TOOLCHAIN_GCC_AT_LEAST_9 || \
+		!BR2_TOOLCHAIN_GCC_AT_LEAST_10 || \
 		!(BR2_TOOLCHAIN_USES_GLIBC || BR2_TOOLCHAIN_USES_MUSL)
diff --git a/package/python-matplotlib/Config.in b/package/python-matplotlib/Config.in
index 13894004aa..0e9e14ddbe 100644
--- a/package/python-matplotlib/Config.in
+++ b/package/python-matplotlib/Config.in
@@ -3,8 +3,8 @@ config BR2_PACKAGE_PYTHON_MATPLOTLIB
 	depends on BR2_INSTALL_LIBSTDCPP
 	depends on BR2_PACKAGE_PYTHON_NUMPY_ARCH_SUPPORTS
 	depends on BR2_TOOLCHAIN_USES_GLIBC || BR2_TOOLCHAIN_USES_MUSL # python-numpy
-	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_9 # python-numpy
-	depends on BR2_HOST_GCC_AT_LEAST_9 # host-python-numpy
+	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_10 # python-numpy
+	depends on BR2_HOST_GCC_AT_LEAST_10 # host-python-numpy
 	select BR2_PACKAGE_FREETYPE # runtime
 	select BR2_PACKAGE_LIBPNG # runtime
 	select BR2_PACKAGE_PYTHON_CERTIFI # runtime
@@ -42,7 +42,7 @@ config BR2_PACKAGE_PYTHON_MATPLOTLIB_QT
 
 endif
 
-comment "python-matplotlib needs a glibc or musl toolchain w/ C++, gcc >= 9, host gcc >= 9"
+comment "python-matplotlib needs a glibc or musl toolchain w/ C++, gcc >= 10, host gcc >= 10"
 	depends on !(BR2_TOOLCHAIN_USES_GLIBC || BR2_TOOLCHAIN_USES_MUSL) || \
-		!BR2_INSTALL_LIBSTDCPP || !BR2_HOST_GCC_AT_LEAST_9 || \
-		!BR2_TOOLCHAIN_GCC_AT_LEAST_9
+		!BR2_INSTALL_LIBSTDCPP || !BR2_HOST_GCC_AT_LEAST_10 || \
+		!BR2_TOOLCHAIN_GCC_AT_LEAST_10
diff --git a/package/python-ml-dtypes/Config.in b/package/python-ml-dtypes/Config.in
index a8b351d2e3..c5bd70fb2c 100644
--- a/package/python-ml-dtypes/Config.in
+++ b/package/python-ml-dtypes/Config.in
@@ -3,8 +3,8 @@ config BR2_PACKAGE_PYTHON_ML_DTYPES
 	depends on BR2_PACKAGE_PYTHON_NUMPY_ARCH_SUPPORTS
 	depends on BR2_INSTALL_LIBSTDCPP # python-numpy
 	depends on BR2_TOOLCHAIN_USES_GLIBC || BR2_TOOLCHAIN_USES_MUSL # python-numpy
-	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_9 # python-numpy
-	depends on BR2_HOST_GCC_AT_LEAST_9 # host-python-numpy
+	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_10 # python-numpy
+	depends on BR2_HOST_GCC_AT_LEAST_10 # host-python-numpy
 	select BR2_PACKAGE_PYTHON_NUMPY # runtime
 	help
 	  ml_dtypes is a stand-alone implementation of several NumPy
@@ -12,8 +12,8 @@ config BR2_PACKAGE_PYTHON_ML_DTYPES
 
 	  https://github.com/jax-ml/ml_dtypes
 
-comment "python-ml-dtypes needs a glibc or musl toolchain w/ C++, gcc >= 9"
+comment "python-ml-dtypes needs a glibc or musl toolchain w/ C++, gcc >= 10"
 	depends on BR2_PACKAGE_PYTHON_NUMPY_ARCH_SUPPORTS
 	depends on !BR2_INSTALL_LIBSTDCPP || \
-		!BR2_TOOLCHAIN_GCC_AT_LEAST_9 || \
+		!BR2_TOOLCHAIN_GCC_AT_LEAST_10 || \
 		!(BR2_TOOLCHAIN_USES_GLIBC || BR2_TOOLCHAIN_USES_MUSL)
diff --git a/package/python-numpy/Config.in b/package/python-numpy/Config.in
index f8c71274cd..51e22b015d 100644
--- a/package/python-numpy/Config.in
+++ b/package/python-numpy/Config.in
@@ -26,7 +26,7 @@ config BR2_PACKAGE_PYTHON_NUMPY
 	depends on BR2_INSTALL_LIBSTDCPP
 	# python-numpy needs fenv.h which is not provided by uclibc
 	depends on BR2_TOOLCHAIN_USES_GLIBC || BR2_TOOLCHAIN_USES_MUSL
-	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_9
+	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_10
 	help
 	  NumPy is the fundamental package for scientific computing
 	  with Python.
@@ -36,8 +36,8 @@ config BR2_PACKAGE_PYTHON_NUMPY
 
 	  http://www.numpy.org/
 
-comment "python-numpy needs a glibc or musl toolchain w/ C++, gcc >= 9"
+comment "python-numpy needs a glibc or musl toolchain w/ C++, gcc >= 10"
 	depends on BR2_PACKAGE_PYTHON_NUMPY_ARCH_SUPPORTS
 	depends on !BR2_INSTALL_LIBSTDCPP || \
-		!BR2_TOOLCHAIN_GCC_AT_LEAST_9 || \
+		!BR2_TOOLCHAIN_GCC_AT_LEAST_10 || \
 		!(BR2_TOOLCHAIN_USES_GLIBC || BR2_TOOLCHAIN_USES_MUSL)
diff --git a/package/python-numpy/python-numpy.hash b/package/python-numpy/python-numpy.hash
index 6dca37294a..5b60e82ecc 100644
--- a/package/python-numpy/python-numpy.hash
+++ b/package/python-numpy/python-numpy.hash
@@ -1,9 +1,11 @@
 # md5, sha256 from https://pypi.org/pypi/numpy/json
-md5  828b6c6df0b6f89b5cf799314d4ee2b6  numpy-2.4.0.tar.gz
-sha256  6e504f7b16118198f138ef31ba24d985b124c2c469fe8467007cf30fd992f934  numpy-2.4.0.tar.gz
+md5  76f5b588f47e6d62fb066b69787b7796  numpy-2.5.3.tar.gz
+sha256  df2d5874ff183595a4ba404edd04f6bd9b5505c1d7708573f6a6c17489a67563  numpy-2.5.3.tar.gz
 # License files, locally calculated
 sha256  1be1df33863f97a7bc1c4d67980bd6c69c9a6fef0a5ee76e6ad6cb91e56e8491  LICENSE.txt
 sha256  743b0f4a0087fe3607167113fffab6f2ca069c8da321763697ab5d0d8411634a  numpy/_build_utils/tempita/LICENSE.txt
-sha256  e09cfef237f1c47fec6c11926e23ed2222404d1e4357b5d65e65a2daf9d83949  numpy/_core/src/multiarray/dragon4.c
+sha256  f7b14309e5f54e5022b26448eefd419988ada2aec01d3c1162d84a0ea8f21f2c  numpy/_core/src/multiarray/dragon4_LICENSE.txt
+sha256  3f2c1ffa76383a55ae0aac01c9737cd70050dff63e1f026694fbe9d662573c98  numpy/_core/src/common/pythoncapi-compat/COPYING
 sha256  fbc539f47d0cf83bc61378080fb873d5c14630126cacbfe754035c3926daa5ec  numpy/_core/include/numpy/libdivide/LICENSE.txt
 sha256  a14cc25e10d40a3aa705b7de2fb764a6535d8ee9b2db4e1724900585457dfd55  numpy/linalg/lapack_lite/LICENSE.txt
+sha256  268b0ca06759d31ea3ca68dd35f20e877916e927b1c2a835e4592a3c4354b1f9  numpy/random/src/splitmix64/LICENSE.md
diff --git a/package/python-numpy/python-numpy.mk b/package/python-numpy/python-numpy.mk
index 6b052569fe..ad0d108860 100644
--- a/package/python-numpy/python-numpy.mk
+++ b/package/python-numpy/python-numpy.mk
@@ -4,41 +4,37 @@
 #
 ################################################################################
 
-PYTHON_NUMPY_VERSION = 2.4.0
+PYTHON_NUMPY_VERSION = 2.5.3
 PYTHON_NUMPY_SOURCE = numpy-$(PYTHON_NUMPY_VERSION).tar.gz
-PYTHON_NUMPY_SITE = https://files.pythonhosted.org/packages/a4/7a/6a3d14e205d292b738db449d0de649b373a59edb0d0b4493821d0a3e8718
-PYTHON_NUMPY_LICENSE = BSD-3-Clause, MIT, Zlib
+PYTHON_NUMPY_SITE = https://files.pythonhosted.org/packages/13/01/11703282db468b85f6f7b8c7f22d058de5970d5c7e60a3a8aaa313c3de36
+PYTHON_NUMPY_SETUP_TYPE = meson
+PYTHON_NUMPY_LICENSE = BSD-3-Clause, MIT, Zlib, 0BSD, CC0-1.0
 PYTHON_NUMPY_LICENSE_FILES = \
 	LICENSE.txt \
 	numpy/_build_utils/tempita/LICENSE.txt \
-	numpy/_core/src/multiarray/dragon4.c \
+	numpy/_core/src/multiarray/dragon4_LICENSE.txt \
+	numpy/_core/src/common/pythoncapi-compat/COPYING \
 	numpy/_core/include/numpy/libdivide/LICENSE.txt \
-	numpy/linalg/lapack_lite/LICENSE.txt
+	numpy/linalg/lapack_lite/LICENSE.txt \
+	numpy/random/src/splitmix64/LICENSE.md
 PYTHON_NUMPY_CPE_ID_VENDOR = numpy
 PYTHON_NUMPY_CPE_ID_PRODUCT = numpy
 
-PYTHON_NUMPY_DEPENDENCIES = host-python-cython python3
-HOST_PYTHON_NUMPY_DEPENDENCIES = host-python-cython host-python-meson-python
-
-PYTHON_NUMPY_CONF_ENV += \
-	_PYTHON_SYSCONFIGDATA_NAME=$(PKG_PYTHON_SYSCONFIGDATA_NAME) \
-	PYTHONPATH="$(@D)/vendored-meson/meson:$(PYTHON3_PATH)"
-
-PYTHON_NUMPY_NINJA_ENV += \
-	PYTHONPATH="$(@D)/vendored-meson/meson:$(PYTHON3_PATH)"
+PYTHON_NUMPY_DEPENDENCIES = host-python-cython
+HOST_PYTHON_NUMPY_DEPENDENCIES = host-python-cython
 
 ifeq ($(BR2_PACKAGE_LAPACK),y)
 PYTHON_NUMPY_DEPENDENCIES += lapack
 PYTHON_NUMPY_CONF_OPTS += -Dlapack=lapack
 else
-PYTHON_NUMPY_CONF_OPTS += -Dlapack=""
+PYTHON_NUMPY_CONF_OPTS += -Dlapack=none
 endif
 
 ifeq ($(BR2_PACKAGE_OPENBLAS),y)
 PYTHON_NUMPY_DEPENDENCIES += openblas
 PYTHON_NUMPY_CONF_OPTS += -Dblas=openblas
 else
-PYTHON_NUMPY_CONF_OPTS += -Dblas=""
+PYTHON_NUMPY_CONF_OPTS += -Dblas=none
 endif
 
 # Generated by running this test program under QEMU:
@@ -86,33 +82,31 @@ endif
 PYTHON_NUMPY_MESON_EXTRA_PROPERTIES = \
 	longdouble_format='$(PYTHON_NUMPY_LONGDOUBLE_FORMAT)'
 
-HOST_PYTHON_NUMPY_SETUP_TYPE = setuptools
-
-HOST_PYTHON_NUMPY_CONF_ENV += \
-	PYTHONPATH="$(@D)/vendored-meson/meson:$(HOST_DIR)/lib/python$(PYTHON3_VERSION_MAJOR)"
-
-HOST_PYTHON_NUMPY_NINJA_ENV += \
-	PYTHONPATH="$(@D)/vendored-meson/meson:$(HOST_DIR)/lib/python$(PYTHON3_VERSION_MAJOR)"
-
 # Rather than add a host-blas or host-lapack dependencies, just use unoptimized,
 # in-tree code.
-HOST_PYTHON_NUMPY_CONF_OPTS = -Dblas="" -Dlapack=""
-
-# Fixup the npymath.ini prefix path with actual target staging area where
-# numpy core was built. Without this, target builds using numpy distutils
-# extensions like python-scipy, python-numba cannot find -lnpymath since
-# it uses host libraries (like libnpymath.a).
-# So, the numpy distutils extension packages would explicitly link this
-# config path for their package environment.
-define PYTHON_NUMPY_FIXUP_NPY_PKG_CONFIG_FILES
-	$(SED) '/^pkgdir=/d;/^prefix=/i pkgdir=$(PYTHON3_PATH)/site-packages/numpy/core' \
-		$(PYTHON3_PATH)/site-packages/numpy/_core/lib/npy-pkg-config/npymath.ini
-endef
-PYTHON_NUMPY_POST_INSTALL_STAGING_HOOKS += PYTHON_NUMPY_FIXUP_NPY_PKG_CONFIG_FILES
+HOST_PYTHON_NUMPY_CONF_OPTS = -Dblas=none -Dlapack=none
 
 # Some package may include few headers from NumPy, so let's install it
 # in the staging area.
 PYTHON_NUMPY_INSTALL_STAGING = YES
 
-$(eval $(meson-package))
+define PYTHON_NUMPY_INSTALL_PKGCONFIG
+	$(INSTALL) -D -m 0644 \
+		$(1)/lib/python$(PYTHON3_VERSION_MAJOR)/site-packages/numpy/_core/lib/pkgconfig/numpy.pc \
+		$(1)/lib/pkgconfig/numpy.pc
+	$(SED) 's:^prefix=.*:prefix=$${pcfiledir}/../python$(PYTHON3_VERSION_MAJOR)/site-packages/numpy/_core:' \
+		$(1)/lib/pkgconfig/numpy.pc
+endef
+
+define PYTHON_NUMPY_INSTALL_STAGING_PKGCONFIG
+	$(call PYTHON_NUMPY_INSTALL_PKGCONFIG,$(STAGING_DIR)/usr)
+endef
+PYTHON_NUMPY_POST_INSTALL_STAGING_HOOKS += PYTHON_NUMPY_INSTALL_STAGING_PKGCONFIG
+
+define HOST_PYTHON_NUMPY_INSTALL_PKGCONFIG
+	$(call PYTHON_NUMPY_INSTALL_PKGCONFIG,$(HOST_DIR))
+endef
+HOST_PYTHON_NUMPY_POST_INSTALL_HOOKS += HOST_PYTHON_NUMPY_INSTALL_PKGCONFIG
+
+$(eval $(python-package))
 $(eval $(host-python-package))
diff --git a/package/python-scipy/Config.in b/package/python-scipy/Config.in
index aa7eefd44d..691a63dc2c 100644
--- a/package/python-scipy/Config.in
+++ b/package/python-scipy/Config.in
@@ -4,8 +4,8 @@ config BR2_PACKAGE_PYTHON_SCIPY
 	depends on BR2_PACKAGE_LAPACK_ARCH_SUPPORTS # lapack
 	depends on BR2_PACKAGE_OPENBLAS_ARCH_SUPPORTS # openblas
 	depends on BR2_TOOLCHAIN_USES_GLIBC || BR2_TOOLCHAIN_USES_MUSL # python-numpy
-	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_9 # python-numpy
-	depends on BR2_HOST_GCC_AT_LEAST_9 # host-python-numpy
+	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_10 # python-numpy
+	depends on BR2_HOST_GCC_AT_LEAST_10 # host-python-numpy
 	depends on BR2_TOOLCHAIN_HAS_FORTRAN # lapack
 	depends on BR2_INSTALL_LIBSTDCPP
 	select BR2_PACKAGE_LAPACK
@@ -21,11 +21,11 @@ config BR2_PACKAGE_PYTHON_SCIPY
 
 	  https://www.scipy.org/scipylib/
 
-comment "python-scipy needs glibc or musl toolchain w/ fortran, c++, gcc >= 9, host gcc >= 9"
+comment "python-scipy needs glibc or musl toolchain w/ fortran, c++, gcc >= 10, host gcc >= 10"
 	depends on BR2_PACKAGE_PYTHON_NUMPY_ARCH_SUPPORTS
 	depends on BR2_PACKAGE_LAPACK_ARCH_SUPPORTS
 	depends on BR2_PACKAGE_OPENBLAS_ARCH_SUPPORTS
 	depends on !BR2_TOOLCHAIN_HAS_FORTRAN || \
-		!BR2_INSTALL_LIBSTDCPP || !BR2_HOST_GCC_AT_LEAST_9 || \
-		!BR2_TOOLCHAIN_GCC_AT_LEAST_9 || \
+		!BR2_INSTALL_LIBSTDCPP || !BR2_HOST_GCC_AT_LEAST_10 || \
+		!BR2_TOOLCHAIN_GCC_AT_LEAST_10 || \
 		(!BR2_TOOLCHAIN_USES_GLIBC && !BR2_TOOLCHAIN_USES_MUSL)
diff --git a/package/python-zlmdb/Config.in b/package/python-zlmdb/Config.in
index 884cfff182..c3e01b825c 100644
--- a/package/python-zlmdb/Config.in
+++ b/package/python-zlmdb/Config.in
@@ -4,7 +4,7 @@ config BR2_PACKAGE_PYTHON_ZLMDB
 	depends on BR2_PACKAGE_HOST_RUSTC_TARGET_ARCH_SUPPORTS # python-cbor2
 	depends on BR2_INSTALL_LIBSTDCPP # python-numpy
 	depends on BR2_TOOLCHAIN_USES_GLIBC || BR2_TOOLCHAIN_USES_MUSL # python-numpy
-	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_9 # python-numpy
+	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_10 # python-numpy
 	select BR2_PACKAGE_PYTHON_CBOR2 # runtime
 	select BR2_PACKAGE_PYTHON_CFFI # runtime
 	select BR2_PACKAGE_PYTHON_CLICK # runtime
@@ -20,9 +20,9 @@ config BR2_PACKAGE_PYTHON_ZLMDB
 
 	  https://github.com/crossbario/zlmdb
 
-comment "python-zlmdb needs a glibc or musl toolchain w/ C++, gcc >= 9"
+comment "python-zlmdb needs a glibc or musl toolchain w/ C++, gcc >= 10"
 	depends on BR2_PACKAGE_HOST_RUSTC_TARGET_ARCH_SUPPORTS
 	depends on BR2_PACKAGE_PYTHON_NUMPY_ARCH_SUPPORTS
 	depends on !BR2_INSTALL_LIBSTDCPP || \
-		!BR2_TOOLCHAIN_GCC_AT_LEAST_9 || \
+		!BR2_TOOLCHAIN_GCC_AT_LEAST_10 || \
 		!(BR2_TOOLCHAIN_USES_GLIBC || BR2_TOOLCHAIN_USES_MUSL)
diff --git a/package/uhd/Config.in b/package/uhd/Config.in
index 4eb5ae3e8f..d98d487a87 100644
--- a/package/uhd/Config.in
+++ b/package/uhd/Config.in
@@ -85,11 +85,11 @@ config BR2_PACKAGE_UHD_OCTOCLOCK
 	help
 	  enable OctoClock support
 
-comment "uhd python API needs python3 and a glibc or musl toolchain w/ gcc >= 9, host gcc >= 9"
+comment "uhd python API needs python3 and a glibc or musl toolchain w/ gcc >= 10, host gcc >= 10"
 	depends on !BR2_PACKAGE_PYTHON3
 	depends on !BR2_PACKAGE_PYTHON_NUMPY_ARCH_SUPPORTS
-	depends on !BR2_HOST_GCC_AT_LEAST_9 || \
-		!BR2_TOOLCHAIN_GCC_AT_LEAST_9 || \
+	depends on !BR2_HOST_GCC_AT_LEAST_10 || \
+		!BR2_TOOLCHAIN_GCC_AT_LEAST_10 || \
 		!(BR2_TOOLCHAIN_USES_GLIBC && BR2_TOOLCHAIN_USES_MUSL) # python-numpy
 
 config BR2_PACKAGE_UHD_PYTHON
@@ -97,8 +97,8 @@ config BR2_PACKAGE_UHD_PYTHON
 	depends on BR2_PACKAGE_PYTHON3
 	depends on BR2_PACKAGE_PYTHON_NUMPY_ARCH_SUPPORTS
 	depends on BR2_TOOLCHAIN_USES_GLIBC || BR2_TOOLCHAIN_USES_MUSL # python-numpy
-	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_9 # python-numpy
-	depends on BR2_HOST_GCC_AT_LEAST_9 # host-python-numpy
+	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_10 # python-numpy
+	depends on BR2_HOST_GCC_AT_LEAST_10 # host-python-numpy
 	select BR2_PACKAGE_PYTHON_NUMPY
 	select BR2_PACKAGE_PYTHON_REQUESTS
 	help
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
