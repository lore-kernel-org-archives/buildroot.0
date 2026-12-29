Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF846606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 14:57:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=JqgqkXiZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D2mUEs4T
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9787D80D63;
	Tue, 29 Dec 2026 14:57:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oyb-AiW1iawS; Tue, 29 Dec 2026 14:57:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 92BDA80D96
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798556269;
	b=sdW4+cgsg+9FnXPT9MZki2e4bh1b2q41e55iRMx9LNh1J3ZrlAQO7cq6BqOfTV4JvYY9
	 kQU1ZSFXPmB/B/8z7mAYd84H7QraSxCOlXm5OmwLE91FWuRxBpKSEzZ0kgR01Rd4AKqK7
	 bGn4aJ0yKreQhhxGT0AVKpVyl6E+rTZyQavnyHOAeoGbMCaIjz6RG6nFj7n+Yh3N8yiFa
	 Ca13xTA1ujWhN8cuLSHfyAENUpHjBt6BshMlyctzPNITCgaBM01+6SbrxNjS+B8BH700x
	 jZtMyRZhUs3rbOImFMKCy00QJYTiVfq2Y7bok34uuPlMvo17X2g98BoaLEJslaGnDUA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798556269;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=8HhaMkQQHUxDgdZjVJAdBbmwSi5ol1+RVOzbYuvuU1s=;
	b=AKYXX8yySL7MA3tzC9NKDJbOJJOiXUy1ebx21qyaYEZa60QOspouHMiUmqTSGUk+gxbj
	 KLQFk+Gb9HZmLdwojsU8FreLiXdbGbQHABhiX5qac5hSXZ454X2efYC2WIz4UwUJq9hP1
	 xuzpeHgYFJ+NInpGFOpzPjAv4G22OY+xtMUBy3K6ixr0i+hTxG+FVEHTalo+y5a5WhJIs
	 KWSKF4mmBKeOH2zgMNNCeNtMTnJJhBgJFrBpMXHAXu+LX3WSVa9jBy41i8Hr3GEYvNdv6
	 jQLwV1SDuiApp3Jgj0drUPad4HRrzcYov+0wudWomdSwhZAFjds/KTV/0v5jfz5Hweg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798556269;
	bh=8HhaMkQQHUxDgdZjVJAdBbmwSi5ol1+RVOzbYuvuU1s=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=JqgqkXiZguBwHh1qLaxlVukXWlNxqWmShvcWDqq0Yc2NlMbA0YVDSc+mKjD9UMo5N
	 LCRO5n29ii6eV5GAB0IPc950dpb2eAygX46AVvg/Y2bGAeWdm2I6bD8VvMF8jYpsDO
	 gzYuD7Z1tFn5QaT6yWEN/B4LXVuCBTDYLljhQI+J/efq5VG0OFnOCU79qZIosfn7SH
	 9gi+qdlWbNayIrLdHVjp38G42IEcX/JhH8QZBEt+8ZcKGabDnyZBSVCqaDex0K058k
	 mczCFh9yaC+zg6qmTOrmTbwVPn01t93v7TaRnSAThfHq/C2cz9qwZVnGN6N/PGo3j5
	 Rw9klQFgpv/vg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 92BDA80D96;
	Tue, 29 Dec 2026 14:57:49 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id C6FB02A8
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:57:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id ACCF94034F
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:57:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EgemEkGyFtXA for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 14:57:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 62A0340352
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::335"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::335; helo=mail-wm1-x335.google.com;
 envelope-from=mr.zoltan.gyarmati@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=D2mUEs4T
Received: from mail-wm1-x335.google.com (mail-wm1-x335.google.com
 [IPv6:2a00:1450:4864:20::335])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 62A0340352
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:57:45 +0000 (UTC)
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4bf3f0d44e6so3907155e9.1
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 06:57:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798556264; x=1799161064; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=TJnKdbi8RTml/RqWj2gfmT3hzmFKdP9rxqpO0cL8WTE=;
 b=D2mUEs4T2bOMQD0YVLyOkfLf4hpqVC0RJBYjThW8/3KFd4ckYuS76Q+TRVRygCNxGn
 rhnbgN6K+A+8GMJrvxkqzRpQojttbpxp9mAVbpBPDrpSl5MdvckqGptT0n0AII9tpF5f
 VmyNgv7UXcFtCkl14jbJaUjrTITPOFrjiiRwSxYl0BJTVbBgaE62rBZdUgb+K6oxe302
 u9v15fyFzFiIvSwEFqelF1JXA6lPl3EpLTAbemU/ESD3iPbgsIvU0vH3Os0YxA07/Bg2
 eqRCBBzJjTc5ucvtv5enoAPD0EoiPrR5avT+eUiqYf4eXQWBI4DvkyIgt7DqH1c5v2aN
 PejA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798556264; x=1799161064;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=TJnKdbi8RTml/RqWj2gfmT3hzmFKdP9rxqpO0cL8WTE=;
 b=uJIXdkCiPk+mdxnbeBXB8cD/Rw17CyA78rCX0lmRvGFEdIwAJPHfhe24Fw57OLfKB6
 RTotmAP8oNI+MEwCGAYuQjc32OBfjGdt/RJtpTHwiAMNT+CVAdcsVpRowNOIWXfVMQOc
 0QfnDEI+y1HtPPDMozVt9HvgwpdVJiMEevT7lmNWtCU+a5nnr52aBIehozvpbnY4gnF4
 5cn/4oLGguC7rueJz6Wu/vCuk8Omn/S292PEIz5ESb4vhsak8YW6z0sXBMJu3utoOpby
 jdaCdfJe/ukJSl3I+heWhLK41s9GsBbQvzqLEBbne7mqM4y3nMZ5lkD3iY4IqETM407L
 H5Yw==
X-Gm-Message-State: AB4q+uGWrzIE4HzLrNnWhwUqqOSBHuMbPZW8Z0FRcJ+5bxoTSnXEUFgy
 w3BUu+kXPUeuUcAAzBLeM1pxwslUnLDOAuz0q3TEkBd68+7qszokD6AkLvaKPybBAbM=
X-Gm-Gg: AZFdTZdFKCgx/KX4PV8LwYePBwTEkb6SBafXPMfD6ZNKT0TLeFJvhtyEe/grQ0fKVNz
 fm1GVXTy+jYxbbv+LI+dyAKp95h6y+wBXHJOoYgB1Yyd8xHjaMObbI0YfoLb2vZ8FZ37woYEgC7
 +cnT1jopkXp1ZZQqdGb5Pgju4/NUdnc4etuW7vpAp7btPSah9MAvpurqDQcmtLQXwPFokv1tAXG
 kyeBoYlUFYPyzkOgjq7gCV4U10zxBrESvGgVu7uRGbw0XYeL7p1rrQAExGcpCJy3i0QvDNcXML0
 EYORigPWw/gMqEy73ie12w5LWYi1u5/sT1qarwvcnFZ/EqWm+7/y0aXzhcpi5zHOdBtSZoyzaEW
 cB7DymRv71Y/WZaZPx8CbQbYmjHkfpVeMqqbNKlZlwvu2+1mhekgqJHOjWZoX/z+X+gK+VJWvD0
 llEYv+Wz1aWybmdkvJaXBk7CCu3DR/CvFm5o7Jh6WtgEHHVKvzg1AAcGEPEWzV2vwKx7PkJ6yKQ
 uUQEsdu/cDzHHhhldE4scwhJKNWowrgfuYDTfoMsNdGAGBYG7+HXoDo4Dks+bdA5TpC2s7SLdVD
 DH/RLNpaqIUUTzr2+jgHVvGKvVXtiEdj0RYTB2HDdIwMuwzXg5paRtyuR8KZmvs5KA==
X-Received: by 2002:a05:600c:4897:b0:4bd:8199:61f2 with SMTP id
 5b1f17b1804b1-4bdccf636c6mr275214085e9.16.1798556263936; 
 Tue, 29 Dec 2026 06:57:43 -0800 (PST)
Received: from localhost ([2a02:2c60:ec62:10d0:794e:3133:719d:c625])
 by smtp.gmail.com with UTF8SMTPSA id
 ffacd0b85a97d-4f134463fdesm42635779f8f.18.2026.12.29.06.57.42
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 29 Dec 2026 06:57:43 -0800 (PST)
From: Zoltan Gyarmati <mr.zoltan.gyarmati@gmail.com>
To: buildroot@buildroot.org
Cc: Zoltan Gyarmati <mr.zoltan.gyarmati@gmail.com>
Date: Tue, 29 Dec 2026 15:57:36 +0100
Message-ID: <20261229145736.578062-2-mr.zoltan.gyarmati@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229145736.578062-1-mr.zoltan.gyarmati@gmail.com>
References: <20261229145736.578062-1-mr.zoltan.gyarmati@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 2/2] package/proj: needs gcc >= 7
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

proj requires C++17, and unconditionally passes the
-Wimplicit-fallthrough and -Wduplicated-branches warning options, so
we update the gcc dependency accordingly and propagate it to the packages
selecting proj: gdal, libgeotiff and python-pyproj (postgis already
needs gcc >= 7).

Signed-off-by: Zoltan Gyarmati <mr.zoltan.gyarmati@gmail.com>
---
 package/gdal/Config.in          | 6 +++---
 package/libgeotiff/Config.in    | 6 +++---
 package/proj/Config.in          | 6 +++---
 package/python-pyproj/Config.in | 6 +++---
 4 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/package/gdal/Config.in b/package/gdal/Config.in
index c1bbf58fc7..d3e3e32eed 100644
--- a/package/gdal/Config.in
+++ b/package/gdal/Config.in
@@ -4,7 +4,7 @@ config BR2_PACKAGE_GDAL
 	depends on BR2_INSTALL_LIBSTDCPP # proj, qhull
 	# configure can't find proj, when linking statically
 	depends on !BR2_STATIC_LIBS
-	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_4_7 # C++11, proj
+	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_7 # C++11, proj
 	depends on BR2_TOOLCHAIN_HAS_THREADS_NPTL # proj
 	depends on BR2_USE_WCHAR # proj
 	select BR2_PACKAGE_GIFLIB
@@ -26,8 +26,8 @@ config BR2_PACKAGE_GDAL
 
 	  https://gdal.org/
 
-comment "gdal needs a toolchain w/ C++, dynamic library, gcc >= 4.7, NPTL, wchar"
+comment "gdal needs a toolchain w/ C++, dynamic library, gcc >= 7, NPTL, wchar"
 	depends on BR2_TOOLCHAIN_HAS_SYNC_4
 	depends on !BR2_INSTALL_LIBSTDCPP || BR2_STATIC_LIBS || \
-		!BR2_TOOLCHAIN_GCC_AT_LEAST_4_7 || \
+		!BR2_TOOLCHAIN_GCC_AT_LEAST_7 || \
 		!BR2_TOOLCHAIN_HAS_THREADS_NPTL || !BR2_USE_WCHAR
diff --git a/package/libgeotiff/Config.in b/package/libgeotiff/Config.in
index f07c994361..418444926b 100644
--- a/package/libgeotiff/Config.in
+++ b/package/libgeotiff/Config.in
@@ -1,7 +1,7 @@
 config BR2_PACKAGE_LIBGEOTIFF
 	bool "libgeotiff"
 	depends on BR2_INSTALL_LIBSTDCPP # proj
-	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_4_7 # proj
+	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_7 # proj
 	depends on BR2_TOOLCHAIN_HAS_THREADS_NPTL # proj
 	depends on BR2_USE_WCHAR # proj
 	select BR2_PACKAGE_PROJ
@@ -12,7 +12,7 @@ config BR2_PACKAGE_LIBGEOTIFF
 
 	  https://github.com/OSGeo/libgeotiff
 
-comment "libgeotiff needs a toolchain w/ C++, gcc >= 4.7, NPTL, wchar"
+comment "libgeotiff needs a toolchain w/ C++, gcc >= 7, NPTL, wchar"
 	depends on !BR2_INSTALL_LIBSTDCPP || \
-		!BR2_TOOLCHAIN_GCC_AT_LEAST_4_7 || \
+		!BR2_TOOLCHAIN_GCC_AT_LEAST_7 || \
 		!BR2_TOOLCHAIN_HAS_THREADS_NPTL || !BR2_USE_WCHAR
diff --git a/package/proj/Config.in b/package/proj/Config.in
index 063383f1e0..f55e336cb9 100644
--- a/package/proj/Config.in
+++ b/package/proj/Config.in
@@ -1,7 +1,7 @@
 config BR2_PACKAGE_PROJ
 	bool "proj"
 	depends on BR2_INSTALL_LIBSTDCPP
-	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_4_7 # C++11
+	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_7 # C++17
 	depends on BR2_TOOLCHAIN_HAS_THREADS_NPTL
 	depends on BR2_USE_WCHAR
 	select BR2_HOST_CMAKE_AT_LEAST_3_22
@@ -27,7 +27,7 @@ config BR2_PACKAGE_PROJ_APPS
 
 endif
 
-comment "proj needs a toolchain w/ C++, gcc >= 4.7, NPTL, wchar"
+comment "proj needs a toolchain w/ C++, gcc >= 7, NPTL, wchar"
 	depends on !BR2_INSTALL_LIBSTDCPP || \
-		!BR2_TOOLCHAIN_GCC_AT_LEAST_4_7 || \
+		!BR2_TOOLCHAIN_GCC_AT_LEAST_7 || \
 		!BR2_TOOLCHAIN_HAS_THREADS_NPTL || !BR2_USE_WCHAR
diff --git a/package/python-pyproj/Config.in b/package/python-pyproj/Config.in
index 19bdd82d43..80e59cbbaa 100644
--- a/package/python-pyproj/Config.in
+++ b/package/python-pyproj/Config.in
@@ -1,7 +1,7 @@
 config BR2_PACKAGE_PYTHON_PYPROJ
 	bool "python-pyproj"
 	depends on BR2_INSTALL_LIBSTDCPP # proj
-	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_4_7 # proj
+	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_7 # proj
 	depends on BR2_TOOLCHAIN_HAS_THREADS_NPTL # proj
 	depends on BR2_USE_WCHAR # proj
 	select BR2_PACKAGE_PYTHON_CERTIFI # runtime
@@ -12,7 +12,7 @@ config BR2_PACKAGE_PYTHON_PYPROJ
 
 	  https://github.com/pyproj4/pyproj
 
-comment "python-pyproj needs a toolchain w/ C++, gcc >= 4.7, NPTL, wchar"
+comment "python-pyproj needs a toolchain w/ C++, gcc >= 7, NPTL, wchar"
 	depends on !BR2_INSTALL_LIBSTDCPP || \
-		!BR2_TOOLCHAIN_GCC_AT_LEAST_4_7 || \
+		!BR2_TOOLCHAIN_GCC_AT_LEAST_7 || \
 		!BR2_TOOLCHAIN_HAS_THREADS_NPTL || !BR2_USE_WCHAR
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
