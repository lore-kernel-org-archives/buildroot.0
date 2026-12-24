Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81948606A31F
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 18:00:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=UzuFoKUd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=VmWxrIto
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9EE0260868;
	Thu, 24 Dec 2026 18:00:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id a-85VVuKcSZs; Thu, 24 Dec 2026 18:00:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 5877960816
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798135250;
	b=Yq83iPtk0f6my1IF4Eqn7nsqjRbuh2/I+ArQF+2ySRiukpVC6vhDhjgU6lPg3IxB4LTU
	 vsRsvNQG1Jirnq0syi6KRrhKnq0/4/GenQL/5OKD3m2Rrd2GW1RL4JnaHEHlXR7WZHSG6
	 jG/J+xAfUFzi/JfF2ajPubNi+Z97uwqGz29d0Y414AlGfNsfUPESKA0tW59xIGMclYVav
	 N6hNRg3xq8oFKhXMYfSEYKAL3n5YNGOl+J7i8pXWn0fWZbRIkGZkhRCv+E6mOrDvX+mdp
	 tfJMC3iyMHyvr6FTgNh5vLH45VZbN3OM+GdJEkzD0HtRADRDjfhYCaq030RJNGWo7Sw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798135250;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=WHESUIBj12v/Xu+AEgfYnyMWb6HAHQAtzF6p5qFUPZ4=;
	b=mjlCjoN22FcaueY0IaWP+PBB8eDghbhWQJjbENuN/G0HOrPkNMOmqAO9ePR4Ellq8Fxs
	 qdGTvYurgK5/27DGD+3jxT0nLBis5DzlETZoDgDwg/Ny3Eni28v8vskWTT60JpAryQqr0
	 iYr2O+UhFF/OrWspx4GLUYemaRCrGz3IBkmSzwcdTZG8PonTLGtFeDOEjnbEgDxDoousc
	 FtxAjyych3P61l0vKMzmL3b/8ZeI4w6WSfAhs8Toosqlk+UBWVo3KNI1D6LaC+OKRyXV3
	 oa8UsYrIyQtgcwXK1ZjO4Pyovty93OoSBOmY2HtTaMLD+sx0Ysl2wlM5dFYnzUZv3Rg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798135250;
	bh=WHESUIBj12v/Xu+AEgfYnyMWb6HAHQAtzF6p5qFUPZ4=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=UzuFoKUd9zNGJLY8gjXpVNFPvslSpLnSQbvnlTpyIOS8o36Cd1UYNw54PD/c0z4Ml
	 GVTbqfdZ2QPPsDLHtc/fI6v1vB3W9tu2LpA8r5egyMgl08hl0FzbN+Q54DZeWIjXrs
	 I5CDa2PgqkKxjI9VcMtJrUO1PFAN/MVQ7IhIExOkguATw5v2WtbaPeIIv8vkuzjOv3
	 6uy4DM8jFSDsCwv1+23YPuNQnbKaUd+T2nCPlRSapx3AeRccw2v6GRaT8KfFOtPHyf
	 h4qReR2iOyBlpmp/8tLeM0IS+D/u0UFjXbXbLcOLYb/TbtXJGvQB43nZk7K0Dv8N34
	 M++D7DglEKpCQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5877960816;
	Thu, 24 Dec 2026 18:00:50 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7C34A2F5
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:00:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6D841408B4
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:00:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id n-yWyoeitCF7 for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 18:00:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 3E3AD4074A
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.101;
 helo=smtpdh16-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=VmWxrIto
Received: from smtpdh16-2.aruba.it (smtpdh16-2.aruba.it [62.149.155.101])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3E3AD4074A
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 18:00:44 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gn7KxReZyFTWRgn7LxBSLa; Thu, 24 Dec 2026 19:00:43 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798135243; bh=BJHGvje3aaSeLNXC9Py9uolLcEHBNIUYTaFt+tyLpDg=;
 h=From:To:Subject:Date:MIME-Version:Content-Type;
 b=VmWxrItoZrndDNG0Lzc0WeRc9xaAzZRZfH/kx5RJop34nxpweQ7YAccmBayd3z8b5
 FkbZu0fcodGKPi920f4rsW1DM9FgvZkZKWSJoFc9br5RcHYxbDxCkoZSrNuhTfWwLP
 4yTe1Cb7DXFdzHzWUiTs00NjAS233Qa85OCVuqgc6MMI5A5FgMDTBAhxfheq7+fTlO
 0Ax4is23RvT0WgAgqeG6C/qX//nhZEXGWxcjmQA4DOUvZI7cCFahLyEZAmXKo+0Fh2
 m5Llb1K3q5ixATPDNsL5uIGR0Yb1DteMytvL0PHKTz3N0T9wAa+UUt1ivFb+7DL1xl
 3Gl7/HFvUD27Q==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Bernd Kuhls <bernd@kuhls.net>
Date: Thu, 24 Dec 2026 19:00:43 +0100
Message-ID: <179813524303.2708924.8100759686846425909.br-v2-3@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfEIB6NZQ3EXHCQI2sEwNq6Qy1ygkDk9BzqcO14upRyxnj+f60BqDqbj9WWncsq4jbn8256eNWaDKWN8wlPC6ALR8bTKsJomcmp1bbyPpGnr8zfA+Hbfq
 kC+vxKHoAw/7PpJ0lQ5cOcv8vK8pINN6EF7PnWkLkWkg8J5ZQoitwKJAj12AnqGlVdPjktY9In/92+Dcy6uWRVTXefAPKp/Paond2bgVsM5qM9nlRSQRBsc5
 wfa5DLYbTxGwOZ8IF/tgLtuPR58nwMvIrmjbD5gFkkOTr6pM3lk0EBpfNbGpGNFSZOHqEFFgivpth9AgEuUiaw==
Subject: [Buildroot] [PATCH v2] package/libyuv: probe for Neon before
 enabling dispatch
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

GCC accepts -mfpu=neon with -mfloat-abi=soft but leaves __ARM_NEON__
undefined. The Neon sources then omit functions that yuvconvert
references. Check the macro with the flags used for the Neon objects
before building them and enabling dispatch.

Fixes: https://autobuild.buildroot.org/results/00859e5634aea34ac7affa4604833faa0b7df99f
Fixes: 92e1a1552234 ("package/libyuv: bump version")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Changes v1 -> v2:
- Replace the Buildroot soft-float workaround with a CMake probe.
  Both ARM soft-float and hard-float builds linked yuvconvert.

https://patchwork.buildroot.org/project/buildroot/patch/0fe82e631a26c5fc4e8402c65e96f52fc5a790ef.1798102464.git.giulio.benetti@benettiengineering.com/

 ...002-cmake-check-for-Arm-Neon-support.patch | 56 +++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 package/libyuv/0002-cmake-check-for-Arm-Neon-support.patch

diff --git a/package/libyuv/0002-cmake-check-for-Arm-Neon-support.patch b/package/libyuv/0002-cmake-check-for-Arm-Neon-support.patch
new file mode 100644
index 0000000000..6305a8db7e
--- /dev/null
+++ b/package/libyuv/0002-cmake-check-for-Arm-Neon-support.patch
@@ -0,0 +1,56 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Thu, 24 Dec 2026 15:30:00 +0100
+Subject: [PATCH] CMake: check for Arm Neon support before enabling dispatch
+
+GCC accepts -mfpu=neon with -mfloat-abi=soft without defining
+__ARM_NEON__. The Neon sources then omit their implementations,
+leaving unresolved references in the dispatcher. Test the same
+macro with the flags used to build the Neon objects.
+
+Upstream: Sent to Frank Barchard <fbarchard@chromium.org> on 2026-12-24
+    Message-ID: <179812561821.2374092.851250604277778962.libyuv@benettiengineering.com>
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -90,15 +90,29 @@
+   string(TOLOWER "${CMAKE_SYSTEM_PROCESSOR}" arch_lowercase)
+ 
+   if(arch_lowercase MATCHES "^arm" AND NOT arch_lowercase STREQUAL "arm64")
+-    # Enable Arm Neon kernels.
+-    add_definitions(-DLIBYUV_NEON=1)
+-    add_library(${ly_lib_name}_neon OBJECT
+-      ${ly_src_dir}/compare_neon.cc
+-      ${ly_src_dir}/rotate_neon.cc
+-      ${ly_src_dir}/row_neon.cc
+-      ${ly_src_dir}/scale_neon.cc)
+-    target_compile_options(${ly_lib_name}_neon PRIVATE -mfpu=neon)
+-    list(APPEND ly_lib_parts $<TARGET_OBJECTS:${ly_lib_name}_neon>)
++    include(CheckCXXSourceCompiles)
++    include(CMakePushCheckState)
++    cmake_push_check_state()
++    set(CMAKE_REQUIRED_FLAGS "${CMAKE_REQUIRED_FLAGS} -mfpu=neon")
++    check_cxx_source_compiles("
++#ifndef __ARM_NEON__
++#error Neon is unavailable
++#endif
++int main() { return 0; }
++    " CAN_COMPILE_NEON)
++    cmake_pop_check_state()
++
++    if(CAN_COMPILE_NEON)
++      # Enable Arm Neon kernels.
++      add_definitions(-DLIBYUV_NEON=1)
++      add_library(${ly_lib_name}_neon OBJECT
++        ${ly_src_dir}/compare_neon.cc
++        ${ly_src_dir}/rotate_neon.cc
++        ${ly_src_dir}/row_neon.cc
++        ${ly_src_dir}/scale_neon.cc)
++      target_compile_options(${ly_lib_name}_neon PRIVATE -mfpu=neon)
++      list(APPEND ly_lib_parts $<TARGET_OBJECTS:${ly_lib_name}_neon>)
++    endif()
+   endif()
+ 
+   if(arch_lowercase STREQUAL "aarch64" OR arch_lowercase STREQUAL "arm64")
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
