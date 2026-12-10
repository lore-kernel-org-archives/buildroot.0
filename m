Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90BC7606A31A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 19:54:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=mrivf7sw
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 66138820B0;
	Thu, 10 Dec 2026 19:54:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tXGYBtMzLkMA; Thu, 10 Dec 2026 19:54:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 10B7382011
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796932494;
	b=Yqa8/5XZ2XU+HylPYMh7B+iohxUVo9pksKJvbDtXinYt8LG8yZcTCEikF64QQmuq1v88
	 IDXtxoQoU8aa5AvcUeEIMYp4QA0E0xrpqR4w8oP+wGGComVrlcWZUNxdJ068rNefl4LEw
	 umO4mTQQw3vTAN7tMX3Ff2G89ekSnnhKXUTBPuDi4wH9Df8V3bXsoRJM5nb5LDNxGZHKO
	 uKYj7RzS+lTYFe4LCI5VnYCegbbG+2ed4aty7uxRa3+yCihnnYKugOZmunbTOPJvEdAor
	 gn2qVxryMSzZhzaNEIFMs/iBy/aUfP88UNFCt1z3SumbAdl2xUddIUWb3J5SrkxTKGg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796932494;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:MIME-Version:Message-Id:References:In-Reply-To:
	 To:X-Mailer:X-Last-TLS-Session-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=mmzxqFtmAr71ISfXK7TupZGgwVvuaBf/0d9hmU4V4pQ=;
	b=QuVyOnhcrxJI3slSzsDs2t54J+3MUNhSDx/457HoBNBp+skoJIVW9R/2Lmc8k3thJ3iq
	 Mwg+YlQgjaVaA0l0qDpCd1mGv10ORTQnIeagVBDeYr62qGK9aJ370s/XqTlQE+RH9c8BX
	 wTR8zLxbyAC3tGwyrkdFn4ReyKykGAgD0DoJxczc70oEFUB4Z0ceWWaPcS3EdH/+kRdPw
	 X20Cqt8xPQtyTqeUX/3QlGvBe487J3gL6Gq6O1VO7qShQnGpKTDPDl08F8Co6/GeFr3VB
	 rXmsFLiHsHgxPFNDycgXlupX9+H8FwPIEQvDmFO9glULWM4XugoV3we9evmh9XW5/aw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796932494;
	bh=mmzxqFtmAr71ISfXK7TupZGgwVvuaBf/0d9hmU4V4pQ=;
	h=Date:References:In-Reply-To:To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=mrivf7swv5wK6QHjZbtSHgwIscbEw7AWJVOhCx3jQzesaXDjt1uLk6cuvHHfB173m
	 y++8akUtMocD3o5CdDq4ajYvgHJScquNlqe84OwoeWfM9XINwt0ArJNU3Pez36K8Il
	 EbHJg7CaS7nuf5ot7UpK8+8KiMueALnHEPGmHEENyNngyVmDOq47buqg9xgw22l+a0
	 cPVZjZtHR93HZzx33ZdrnliPS67DlLb4twsKq0WVqMOdm2wg8EKNSm6//yJxJMT1Zd
	 pO+YIph8wIdL34q3hbwBBu9Blp/s5RB0/rpL7KPdIlI2/SySCOM8fP00bMLdkUEYaL
	 nwUB4DylltqZA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 10B7382011;
	Thu, 10 Dec 2026 19:54:54 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id C75C436A
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 19:54:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id C4ACC4018C
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 19:54:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oaAacPXxoHN6 for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 19:54:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 391D240105
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=luca.ceresoli@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 391D240105
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 19:54:46 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id C3B0EC026E9;
 Thu, 10 Dec 2026 19:54:58 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 248E060861;
 Thu, 10 Dec 2026 19:54:44 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 768C811ED1371; Thu, 10 Dec 2026 20:54:38 +0100 (CET)
Date: Thu, 10 Dec 2026 20:54:10 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261210-ti-sgx-updates-bbb-v1-2-9fa12ce11d8d@bootlin.com>
References: <20261210-ti-sgx-updates-bbb-v1-0-9fa12ce11d8d@bootlin.com>
In-Reply-To: <20261210-ti-sgx-updates-bbb-v1-0-9fa12ce11d8d@bootlin.com>
To: buildroot@buildroot.org
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3
Subject: [Buildroot] [PATCH 2/5] package/mesa3d-pvr: new package
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Luca Ceresoli via buildroot <buildroot@buildroot.org>
Reply-To: Luca Ceresoli <luca.ceresoli@bootlin.com>
Cc: Eric Le Bihan <eric.le.bihan.dev@free.fr>,
 =?utf-8?q?K=C3=B6ry_Maincent?= <kory.maincent@bootlin.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Lothar Felten <lothar.felten@gmail.com>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

mesa3d-pvr is a mesa fork providing libraries for the PowerVR SGX found on
the TI AM335x (e.g. Beaglebone Black). Package it as an adapted and reduced
version of the mesa3d package.

Context: the PowerVR SGX GPU used to work with ti-sgx-km and ti-sgx-um
alone with their 06.01.00.08 versions (as well as with the 08.x.y.z
versions). The current versions as of the TI SDK 11.02.05.02 do not ship
the graphics libraries anymore: they are supposed to be provided by mesa on
top of ti-sgx-um. But upstream mesa does not implement the SGX, and TI
published this fork for that.

Use the latest commit on the powervr/24.0.1. The 25.x branch removed
support for the SGX.

Given the obscurity of binary blobs and in lack of good documentation, this
package is heavily based on:
 - the existing mesa3d Buildroot package
 - the mesa-pvr recipe from meta-ti-bsp [0] from which it carries the exact
   same patches

Implement only minimal features: the sgx driver of course, but also swrast,
and only GBM, OpenGL ES, OpenGL EGL, and the wayland[-protocols] dependency
as wayland compositors stacking on top will need wayland support for buffer
management at least.

[0] https://git.yoctoproject.org/meta-ti/tree/meta-ti-bsp/recipes-graphics/mesa/mesa-pvr_24.0.1.bb

Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
---
 package/Config.in                                  |   1 +
 ...Update-lp_bld_misc.cpp-to-support-llvm-19.patch |  39 ++++++++
 .../0001-drisw-fix-build-without-dri3.patch        |  58 ++++++++++++
 .../0001-gallium-Fix-build-with-llvm-17.patch      |  41 +++++++++
 ...vm-Call-StringMapIterator-from-llvm-scope.patch |  32 +++++++
 ...on-misdetects-64bit-atomics-on-mips-clang.patch |  26 ++++++
 ...-check-for-all-linux-host_os-combinations.patch |  44 +++++++++
 ...ext-don-t-try-zink-if-not-enabled-in-mesa.patch |  42 +++++++++
 package/mesa3d-pvr/Config.in                       |  88 ++++++++++++++++++
 package/mesa3d-pvr/mesa3d-pvr.hash                 |   4 +
 package/mesa3d-pvr/mesa3d-pvr.mk                   | 100 +++++++++++++++++++++
 package/mesa3d-pvr/series                          |   7 ++
 12 files changed, 482 insertions(+)

diff --git a/package/Config.in b/package/Config.in
index ba36f00707a3..27343bcf9134 100644
--- a/package/Config.in
+++ b/package/Config.in
@@ -349,6 +349,7 @@ comment "Graphic libraries"
 	source "package/libglvnd/Config.in"
 	source "package/mesa3d/Config.in"
 	source "package/mesa3d-headers/Config.in"
+	source "package/mesa3d-pvr/Config.in"
 	source "package/ocrad/Config.in"
 	source "package/ogre/Config.in"
 	source "package/plutovg/Config.in"
diff --git a/package/mesa3d-pvr/0001-Update-lp_bld_misc.cpp-to-support-llvm-19.patch b/package/mesa3d-pvr/0001-Update-lp_bld_misc.cpp-to-support-llvm-19.patch
new file mode 100644
index 000000000000..421f7bf48a5d
--- /dev/null
+++ b/package/mesa3d-pvr/0001-Update-lp_bld_misc.cpp-to-support-llvm-19.patch
@@ -0,0 +1,39 @@
+From fa9cd89a85b904615ebc11da609445b5b751e68d Mon Sep 17 00:00:00 2001
+From: Satadru Pramanik <satadru@umich.edu>
+Date: Sat, 5 Oct 2024 13:35:52 +0000
+Subject: [PATCH] Update lp_bld_misc.cpp to support llvm-19+.
+
+Fixes #11896.
+cc: mesa-stable
+
+Upstream: https://git.yoctoproject.org/meta-ti/tree/meta-ti-bsp/recipes-graphics/mesa/mesa-pvr-24.0.1/0001-Update-lp_bld_misc.cpp-to-support-llvm-19.patch?id=9fe43f87384afdcc10004e264302d1fe9f4f208d
+Part-of: <https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/31533>
+Upstream-Status: Backport [https://gitlab.freedesktop.org/mesa/mesa/-/commit/fa9cd89a85b904615ebc11da609445b5b751e68d]
+Signed-off-by: Randolph Sapp <rs@ti.com>
+---
+ src/gallium/auxiliary/gallivm/lp_bld_misc.cpp | 10 ++++++++--
+ 1 file changed, 8 insertions(+), 2 deletions(-)
+
+diff --git a/src/gallium/auxiliary/gallivm/lp_bld_misc.cpp b/src/gallium/auxiliary/gallivm/lp_bld_misc.cpp
+index 7975fcf1ac9..5b615d627ff 100644
+--- a/src/gallium/auxiliary/gallivm/lp_bld_misc.cpp
++++ b/src/gallium/auxiliary/gallivm/lp_bld_misc.cpp
+@@ -329,8 +329,14 @@ lp_build_fill_mattrs(std::vector<std::string> &MAttrs)
+     * which allows us to enable/disable code generation based
+     * on the results of cpuid on these architectures.
+     */
+-   llvm::StringMap<bool> features;
+-   llvm::sys::getHostCPUFeatures(features);
++   #if LLVM_VERSION_MAJOR >= 19
++      /* llvm-19+ returns StringMap from getHostCPUFeatures.
++      */
++      auto features = llvm::sys::getHostCPUFeatures();
++   #else
++      llvm::StringMap<bool> features;
++      llvm::sys::getHostCPUFeatures(features);
++   #endif
+
+    for (llvm::StringMapIterator<bool> f = features.begin();
+         f != features.end();
+--
+2.47.1
diff --git a/package/mesa3d-pvr/0001-drisw-fix-build-without-dri3.patch b/package/mesa3d-pvr/0001-drisw-fix-build-without-dri3.patch
new file mode 100644
index 000000000000..a498118a370f
--- /dev/null
+++ b/package/mesa3d-pvr/0001-drisw-fix-build-without-dri3.patch
@@ -0,0 +1,58 @@
+From 4bd15a419e892da843489c374c58c5b29c40b5d6 Mon Sep 17 00:00:00 2001
+From: Romain Naour <romain.naour@smile.fr>
+Date: Tue, 6 Feb 2024 09:47:09 +0100
+Subject: [PATCH] drisw: fix build without dri3
+
+commit 1887368df41 ("glx/sw: check for modifier support in the kopper path")
+added dri3_priv.h header and dri3_check_multibuffer() function in drisw that
+can be build without dri3.
+
+  i686-buildroot-linux-gnu/bin/ld: src/glx/libglx.a.p/drisw_glx.c.o: in function `driswCreateScreenDriver':
+  drisw_glx.c:(.text.driswCreateScreenDriver+0x3a0): undefined reference to `dri3_check_multibuffer'
+  collect2: error: ld returned 1 exit status
+
+Add HAVE_DRI3 guard around dri3_priv.h header and the zink code using
+dri3_check_multibuffer().
+
+Fixes: 1887368df41 ("glx/sw: check for modifier support in the kopper path")
+
+Upstream: https://git.yoctoproject.org/meta-ti/tree/meta-ti-bsp/recipes-graphics/mesa/mesa-pvr-24.0.1/0001-drisw-fix-build-without-dri3.patch?id=9fe43f87384afdcc10004e264302d1fe9f4f208d
+Upstream-Status: Submitted [https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/27478]
+Signed-off-by: Romain Naour <romain.naour@smile.fr>
+Signed-off-by: Khem Raj <raj.khem@gmail.com>
+---
+ src/glx/drisw_glx.c | 4 ++++
+ 1 file changed, 4 insertions(+)
+
+diff --git a/src/glx/drisw_glx.c b/src/glx/drisw_glx.c
+index 3d3f752..4b19e2d 100644
+--- a/src/glx/drisw_glx.c
++++ b/src/glx/drisw_glx.c
+@@ -32,7 +32,9 @@
+ #include <dlfcn.h>
+ #include "dri_common.h"
+ #include "drisw_priv.h"
++#ifdef HAVE_DRI3
+ #include "dri3_priv.h"
++#endif
+ #include <X11/extensions/shmproto.h>
+ #include <assert.h>
+ #include <vulkan/vulkan_core.h>
+@@ -995,6 +997,7 @@ driswCreateScreenDriver(int screen, struct glx_display *priv,
+        goto handle_error;
+    }
+
++#ifdef HAVE_DRI3
+    if (pdpyp->zink) {
+       bool err;
+       psc->has_multibuffer = dri3_check_multibuffer(priv->dpy, &err);
+@@ -1005,6 +1008,7 @@ driswCreateScreenDriver(int screen, struct glx_display *priv,
+          goto handle_error;
+       }
+    }
++#endif
+
+    glx_config_destroy_list(psc->base.configs);
+    psc->base.configs = configs;
+--
+2.44.0
diff --git a/package/mesa3d-pvr/0001-gallium-Fix-build-with-llvm-17.patch b/package/mesa3d-pvr/0001-gallium-Fix-build-with-llvm-17.patch
new file mode 100644
index 000000000000..cf28be7a2736
--- /dev/null
+++ b/package/mesa3d-pvr/0001-gallium-Fix-build-with-llvm-17.patch
@@ -0,0 +1,41 @@
+From 6d07f6aa7f92f40d78a2db645f16f0f3e7d3c2e8 Mon Sep 17 00:00:00 2001
+From: Khem Raj <raj.khem@gmail.com>
+Date: Fri, 23 Jun 2023 01:20:38 -0700
+Subject: [PATCH] gallium: Fix build with llvm 17
+
+These headers are not available for C files in llvm 17+
+and they seem to be not needed to compile after all with llvm 17
+so add conditions to exclude them for llvm >= 17
+
+Upstream: https://git.yoctoproject.org/meta-ti/tree/meta-ti-bsp/recipes-graphics/mesa/mesa-pvr-24.0.1/0001-gallium-Fix-build-with-llvm-17.patch?id=9fe43f87384afdcc10004e264302d1fe9f4f208d
+Upstream-Status: Submitted [https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/23827]
+Signed-off-by: Khem Raj <raj.khem@gmail.com>
+
+---
+ src/gallium/auxiliary/gallivm/lp_bld_init.c | 6 +++++-
+ 1 file changed, 5 insertions(+), 1 deletion(-)
+
+diff --git a/src/gallium/auxiliary/gallivm/lp_bld_init.c b/src/gallium/auxiliary/gallivm/lp_bld_init.c
+index cd2108f..b1a4d03 100644
+--- a/src/gallium/auxiliary/gallivm/lp_bld_init.c
++++ b/src/gallium/auxiliary/gallivm/lp_bld_init.c
+@@ -46,15 +46,19 @@
+ #if GALLIVM_USE_NEW_PASS == 1
+ #include <llvm-c/Transforms/PassBuilder.h>
+ #elif GALLIVM_HAVE_CORO == 1
++#if LLVM_VERSION_MAJOR < 17
+ #include <llvm-c/Transforms/Scalar.h>
+-#if LLVM_VERSION_MAJOR >= 7
++#endif
++#if LLVM_VERSION_MAJOR >= 7 && LLVM_VERSION_MAJOR < 17
+ #include <llvm-c/Transforms/Utils.h>
+ #endif
+ #if LLVM_VERSION_MAJOR <= 8 && (DETECT_ARCH_AARCH64 || DETECT_ARCH_ARM || DETECT_ARCH_S390 || DETECT_ARCH_MIPS64)
+ #include <llvm-c/Transforms/IPO.h>
+ #endif
++#if LLVM_VERSION_MAJOR < 17
+ #include <llvm-c/Transforms/Coroutines.h>
+ #endif
++#endif
+
+ unsigned gallivm_perf = 0;
diff --git a/package/mesa3d-pvr/0001-gallivm-Call-StringMapIterator-from-llvm-scope.patch b/package/mesa3d-pvr/0001-gallivm-Call-StringMapIterator-from-llvm-scope.patch
new file mode 100644
index 000000000000..76d76355c366
--- /dev/null
+++ b/package/mesa3d-pvr/0001-gallivm-Call-StringMapIterator-from-llvm-scope.patch
@@ -0,0 +1,32 @@
+From d17338d403980e1932a42f5d11c2a1fb7b25127b Mon Sep 17 00:00:00 2001
+From: MastaG <mastag@gmail.com>
+Date: Wed, 3 Jul 2024 21:00:42 +0200
+Subject: [PATCH] gallivm: Call StringMapIterator from llvm:: scope
+
+Upstream: https://git.yoctoproject.org/meta-ti/tree/meta-ti-bsp/recipes-graphics/mesa/mesa-pvr-24.0.1/0001-gallivm-Call-StringMapIterator-from-llvm-scope.patch?id=9fe43f87384afdcc10004e264302d1fe9f4f208d
+Closes: https://gitlab.freedesktop.org/mesa/mesa/-/issues/11392
+Fixes: b035d9cab5a4 ("gallivm: use getHostCPUFeatures on x86/llvm-4.0+.")
+Reviewed-by: David Heidelberg <david@ixit.cz>
+Signed-off-by: David Heidelberg <david@ixit.cz>
+Part-of: <https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/30009>
+Upstream-Status: Backport [https://gitlab.freedesktop.org/mesa/mesa/-/commit/d17338d403980e1932a42f5d11c2a1fb7b25127b]
+Signed-off-by: Randolph Sapp <rs@ti.com>
+---
+ src/gallium/auxiliary/gallivm/lp_bld_misc.cpp | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/src/gallium/auxiliary/gallivm/lp_bld_misc.cpp b/src/gallium/auxiliary/gallivm/lp_bld_misc.cpp
+index 95a8a6c6a08..f3c10652ed6 100644
+--- a/src/gallium/auxiliary/gallivm/lp_bld_misc.cpp
++++ b/src/gallium/auxiliary/gallivm/lp_bld_misc.cpp
+@@ -332,7 +332,7 @@ lp_build_fill_mattrs(std::vector<std::string> &MAttrs)
+    llvm::StringMap<bool> features;
+    llvm::sys::getHostCPUFeatures(features);
+
+-   for (StringMapIterator<bool> f = features.begin();
++   for (llvm::StringMapIterator<bool> f = features.begin();
+         f != features.end();
+         ++f) {
+       MAttrs.push_back(((*f).second ? "+" : "-") + (*f).first().str());
+--
+2.47.1
diff --git a/package/mesa3d-pvr/0001-meson-misdetects-64bit-atomics-on-mips-clang.patch b/package/mesa3d-pvr/0001-meson-misdetects-64bit-atomics-on-mips-clang.patch
new file mode 100644
index 000000000000..4ce70995c0f7
--- /dev/null
+++ b/package/mesa3d-pvr/0001-meson-misdetects-64bit-atomics-on-mips-clang.patch
@@ -0,0 +1,26 @@
+From 3ef37c63f03ad6f2af407de350486fdd25e9132a Mon Sep 17 00:00:00 2001
+From: Khem Raj <raj.khem@gmail.com>
+Date: Mon, 13 Jan 2020 15:23:47 -0800
+Subject: [PATCH] meson misdetects 64bit atomics on mips/clang
+
+Upstream: https://git.yoctoproject.org/meta-ti/tree/meta-ti-bsp/recipes-graphics/mesa/mesa-pvr-24.0.1/0001-meson-misdetects-64bit-atomics-on-mips-clang.patch?id=9fe43f87384afdcc10004e264302d1fe9f4f208d
+Upstream-Status: Pending
+Signed-off-by: Khem Raj <raj.khem@gmail.com>
+
+---
+ src/util/u_atomic.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/src/util/u_atomic.c b/src/util/u_atomic.c
+index 5a5eab4..e499516 100644
+--- a/src/util/u_atomic.c
++++ b/src/util/u_atomic.c
+@@ -21,7 +21,7 @@
+  * IN THE SOFTWARE.
+  */
+
+-#if defined(MISSING_64BIT_ATOMICS) && defined(HAVE_PTHREAD)
++#if !defined(__clang__) && defined(MISSING_64BIT_ATOMICS) && defined(HAVE_PTHREAD)
+
+ #include <stdint.h>
+ #include <pthread.h>
diff --git a/package/mesa3d-pvr/0001-meson.build-check-for-all-linux-host_os-combinations.patch b/package/mesa3d-pvr/0001-meson.build-check-for-all-linux-host_os-combinations.patch
new file mode 100644
index 000000000000..a31c85c940af
--- /dev/null
+++ b/package/mesa3d-pvr/0001-meson.build-check-for-all-linux-host_os-combinations.patch
@@ -0,0 +1,44 @@
+From f2fe76d506f356de055b8eca83a7c9d0744a40af Mon Sep 17 00:00:00 2001
+From: Alistair Francis <alistair@alistair23.me>
+Date: Thu, 14 Nov 2019 13:04:49 -0800
+Subject: [PATCH] meson.build: check for all linux host_os combinations
+
+Make sure that we are also looking for our host_os combinations like
+linux-musl etc. when assuming support for DRM/KMS.
+
+Also delete a duplicate line.
+
+Upstream: https://git.yoctoproject.org/meta-ti/tree/meta-ti-bsp/recipes-graphics/mesa/mesa-pvr-24.0.1/0001-meson.build-check-for-all-linux-host_os-combinations.patch?id=9fe43f87384afdcc10004e264302d1fe9f4f208d
+Upstream-Status: Pending
+
+Signed-off-by: Anuj Mittal <anuj.mittal@intel.com>
+Signed-off-by: Fabio Berton <fabio.berton@ossystems.com.br>
+Signed-off-by: Otavio Salvador <otavio@ossystems.com.br>
+Signed-off-by: Alistair Francis <alistair@alistair23.me>
+
+---
+ meson.build | 4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/meson.build b/meson.build
+index 35cc5f1..9a49c0d 100644
+--- a/meson.build
++++ b/meson.build
+@@ -128,7 +128,7 @@
+ # Only build shared_glapi if at least one OpenGL API is enabled
+ with_shared_glapi = with_shared_glapi and with_any_opengl
+
+-system_has_kms_drm = ['openbsd', 'netbsd', 'freebsd', 'gnu/kfreebsd', 'dragonfly', 'linux', 'sunos', 'android', 'managarm'].contains(host_machine.system())
++system_has_kms_drm = ['openbsd', 'netbsd', 'freebsd', 'gnu/kfreebsd', 'dragonfly', 'linux', 'sunos', 'android', 'managarm'].contains(host_machine.system()) or host_machine.system().startswith('linux')
+
+ gallium_drivers = get_option('gallium-drivers')
+ if gallium_drivers.contains('auto')
+@@ -998,7 +998,7 @@
+ endif
+
+ # TODO: this is very incomplete
+-if ['linux', 'cygwin', 'gnu', 'freebsd', 'gnu/kfreebsd', 'haiku', 'android', 'managarm'].contains(host_machine.system())
++if ['linux', 'cygwin', 'gnu', 'freebsd', 'gnu/kfreebsd', 'haiku', 'android', 'managarm'].contains(host_machine.system()) or host_machine.system().startswith('linux')
+   pre_args += '-D_GNU_SOURCE'
+ elif host_machine.system() == 'sunos'
+   pre_args += '-D__EXTENSIONS__'
diff --git a/package/mesa3d-pvr/0002-glxext-don-t-try-zink-if-not-enabled-in-mesa.patch b/package/mesa3d-pvr/0002-glxext-don-t-try-zink-if-not-enabled-in-mesa.patch
new file mode 100644
index 000000000000..c7612513ea48
--- /dev/null
+++ b/package/mesa3d-pvr/0002-glxext-don-t-try-zink-if-not-enabled-in-mesa.patch
@@ -0,0 +1,42 @@
+From 62495ebb977866c52d5bed8499a547c49f0d9bc1 Mon Sep 17 00:00:00 2001
+From: Romain Naour <romain.naour@smile.fr>
+Date: Tue, 6 Feb 2024 09:47:10 +0100
+Subject: [PATCH] glxext: don't try zink if not enabled in mesa
+
+Commit 7d9ea77b459 ("glx: add automatic zink fallback loading between hw and sw drivers")
+added an automatic zink fallback even when the zink gallium is not
+enabled at build time.
+
+It leads to unexpected error log while loading drisw driver and
+zink is not installed on the rootfs:
+
+  MESA-LOADER: failed to open zink: /usr/lib/dri/zink_dri.so
+
+Fixes: 7d9ea77b459 ("glx: add automatic zink fallback loading between hw and sw drivers")
+
+Upstream: https://git.yoctoproject.org/meta-ti/tree/meta-ti-bsp/recipes-graphics/mesa/mesa-pvr-24.0.1/0002-glxext-don-t-try-zink-if-not-enabled-in-mesa.patch?id=9fe43f87384afdcc10004e264302d1fe9f4f208d
+Upstream-Status: Submitted [https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/27478]
+Signed-off-by: Romain Naour <romain.naour@smile.fr>
+Signed-off-by: Khem Raj <raj.khem@gmail.com>
+---
+ src/glx/glxext.c | 2 ++
+ 1 file changed, 2 insertions(+)
+
+diff --git a/src/glx/glxext.c b/src/glx/glxext.c
+index 05c825a..7a06aa9 100644
+--- a/src/glx/glxext.c
++++ b/src/glx/glxext.c
+@@ -908,9 +908,11 @@ __glXInitialize(Display * dpy)
+ #endif /* HAVE_DRI3 */
+       if (!debug_get_bool_option("LIBGL_DRI2_DISABLE", false))
+          dpyPriv->dri2Display = dri2CreateDisplay(dpy);
++#if defined(HAVE_ZINK)
+       if (!dpyPriv->dri3Display && !dpyPriv->dri2Display)
+          try_zink = !debug_get_bool_option("LIBGL_KOPPER_DISABLE", false) &&
+                     !getenv("GALLIUM_DRIVER");
++#endif /* HAVE_ZINK */
+    }
+ #endif /* GLX_USE_DRM */
+    if (glx_direct)
+--
+2.44.0
diff --git a/package/mesa3d-pvr/Config.in b/package/mesa3d-pvr/Config.in
new file mode 100644
index 000000000000..8066dc4d9d79
--- /dev/null
+++ b/package/mesa3d-pvr/Config.in
@@ -0,0 +1,88 @@
+menuconfig BR2_PACKAGE_MESA3D_PVR
+	bool "mesa3d-pvr"
+	depends on BR2_INSTALL_LIBSTDCPP
+	depends on !BR2_STATIC_LIBS
+	depends on BR2_TOOLCHAIN_HAS_SYNC_1
+	depends on BR2_TOOLCHAIN_HAS_THREADS_NPTL
+	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_8
+	depends on !BR2_PACKAGE_MESA3D
+	select BR2_PACKAGE_EXPAT
+	select BR2_PACKAGE_LIBDRM
+	select BR2_PACKAGE_WAYLAND_PROTOCOLS if BR2_PACKAGE_WAYLAND
+	select BR2_PACKAGE_ZLIB
+	help
+	  A TI fork of Mesa 3D providing the PowerVR gallium driver
+	  for SGX (AM335x) on top of the SGX DDK user modules.
+
+	  https://github.com/TexasInstruments/mesa
+
+if BR2_PACKAGE_MESA3D_PVR
+
+# inform the .mk file of gallium driver selection
+config BR2_PACKAGE_MESA3D_PVR_GALLIUM_DRIVER
+	bool
+	select BR2_PACKAGE_MESA3D_PVR_DRIVER
+
+config BR2_PACKAGE_MESA3D_PVR_DRIVER
+	bool
+
+comment "Gallium drivers"
+
+config BR2_PACKAGE_MESA3D_PVR_GALLIUM_DRIVER_SGX
+	bool "Gallium SGX driver"
+	default y if BR2_PACKAGE_TI_SGX_UM
+	select BR2_PACKAGE_MESA3D_PVR_GALLIUM_DRIVER
+	help
+	  Mesa driver for the PoverVR SGX (found on the AM335x SoC).
+
+config BR2_PACKAGE_MESA3D_PVR_GALLIUM_DRIVER_SWRAST
+	bool "Gallium swrast driver"
+	select BR2_PACKAGE_MESA3D_PVR_GALLIUM_DRIVER
+	help
+	  This is a software opengl implementation using the Gallium3D
+	  infrastructure.
+
+if BR2_PACKAGE_MESA3D_PVR_DRIVER
+
+comment "OpenGL API Support"
+
+config BR2_PACKAGE_MESA3D_PVR_GBM
+	bool "gbm"
+	select BR2_PACKAGE_HAS_LIBGBM
+	select BR2_PACKAGE_LIBGBM_HAS_FEATURE_FORMAT_MODIFIER_PLANE_COUNT
+	select BR2_PACKAGE_LIBGBM_HAS_FEATURE_DMA_BUF
+	help
+	  Enable Generic Buffer Management (gbm)
+
+config BR2_PACKAGE_MESA3D_PVR_EGL
+	bool "OpenGL EGL"
+	select BR2_PACKAGE_HAS_LIBEGL
+	help
+	  Enable Khronos EGL APIs. EGL is a window manager for OpenGL
+	  applications similar to GLX, for X, and WGL, for Windows.
+	  Required by WPE WebKit and other EGL consumers.
+
+config BR2_PACKAGE_MESA3D_PVR_GLES
+	bool "OpenGL ES"
+	select BR2_PACKAGE_HAS_LIBGLES
+	help
+	  Use the Khronos OpenGL ES APIs. This is commonly used on
+	  embedded systems and represents a subset of the OpenGL API.
+
+endif # BR2_PACKAGE_MESA3D_PVR_DRIVER
+
+config BR2_PACKAGE_PROVIDES_LIBGBM
+	default "mesa3d-pvr" if BR2_PACKAGE_MESA3D_PVR_GBM
+
+config BR2_PACKAGE_PROVIDES_LIBEGL
+	default "mesa3d-pvr" if BR2_PACKAGE_MESA3D_PVR_EGL
+
+config BR2_PACKAGE_PROVIDES_LIBGLES
+	default "mesa3d-pvr" if BR2_PACKAGE_MESA3D_PVR_GLES
+
+endif # BR2_PACKAGE_MESA3D_PVR
+
+comment "mesa3d-pvr needs a toolchain w/ gcc >=8, C++, NPTL, dynamic library"
+	depends on !BR2_INSTALL_LIBSTDCPP || !BR2_TOOLCHAIN_HAS_THREADS_NPTL || \
+		BR2_STATIC_LIBS || !BR2_TOOLCHAIN_GCC_AT_LEAST_8
+	depends on BR2_TOOLCHAIN_HAS_SYNC_1
diff --git a/package/mesa3d-pvr/mesa3d-pvr.hash b/package/mesa3d-pvr/mesa3d-pvr.hash
new file mode 100644
index 000000000000..bc312138af5c
--- /dev/null
+++ b/package/mesa3d-pvr/mesa3d-pvr.hash
@@ -0,0 +1,4 @@
+# Locally computed
+sha256  5a307c1082ac8e99bee3c102c642ce3ff3e5abb22f058eab70322987d3e386ff  mesa3d-pvr-7c82c1eebc67f5a62a347a84d42fe795cf7f523b-git4.tar.gz
+# License
+sha256  a00275a53178e2645fb65be99a785c110513446a5071ff2c698ed260ad917d75  docs/license.rst
diff --git a/package/mesa3d-pvr/mesa3d-pvr.mk b/package/mesa3d-pvr/mesa3d-pvr.mk
new file mode 100644
index 000000000000..bc83c907cd2c
--- /dev/null
+++ b/package/mesa3d-pvr/mesa3d-pvr.mk
@@ -0,0 +1,100 @@
+################################################################################
+#
+# mesa3d-pvr
+#
+################################################################################
+
+# powervr/24.0.1 branch
+MESA3D_PVR_VERSION = 7c82c1eebc67f5a62a347a84d42fe795cf7f523b
+MESA3D_PVR_SITE = https://github.com/TexasInstruments/mesa.git
+MESA3D_PVR_SITE_METHOD = git
+MESA3D_PVR_LICENSE = MIT
+MESA3D_PVR_LICENSE_FILES = docs/license.rst
+
+MESA3D_PVR_INSTALL_STAGING = YES
+
+MESA3D_PVR_PROVIDES =
+
+MESA3D_PVR_DEPENDENCIES = \
+	host-bison \
+	host-flex \
+	host-python-mako \
+	host-python-pyyaml \
+	expat \
+	libdrm \
+	zlib
+
+MESA3D_PVR_CONF_OPTS = \
+	-Dshared-glapi=enabled \
+	-Dglx-read-only-text=true \
+	-Ddri3=disabled \
+	-Dllvm=disabled \
+	-Dshared-llvm=disabled \
+	-Dglvnd=false \
+	-Dimagination-srv=false \
+	-Dlmsensors=disabled \
+	-Dgallium-opencl=disabled \
+	-Dopencl-spirv=false \
+	-Dosmesa=false \
+	-Dperfetto=false \
+	-Dtools= \
+	-Dlibunwind=disabled \
+	-Dgallium-vdpau=disabled \
+	-Dvideo-codecs=all_free \
+	-Dvulkan-drivers= \
+	-Dvulkan-beta=false \
+	-Dglx=disabled \
+	-Dgallium-xa=disabled
+
+ifeq ($(BR2_PACKAGE_WAYLAND),y)
+MESA3D_PVR_DEPENDENCIES += wayland wayland-protocols
+MESA3D_PVR_PLATFORMS += wayland
+endif
+
+MESA3D_PVR_CONF_OPTS += \
+	-Dplatforms=$(subst $(space),$(comma),$(MESA3D_PVR_PLATFORMS))
+
+ifeq ($(BR2_PACKAGE_MESA3D_PVR_GBM),y)
+MESA3D_PVR_CONF_OPTS += -Dgbm=enabled
+else
+MESA3D_PVR_CONF_OPTS += -Dgbm=disabled
+endif
+
+ifeq ($(BR2_PACKAGE_MESA3D_PVR_EGL),y)
+MESA3D_PVR_PROVIDES += libegl
+MESA3D_PVR_CONF_OPTS += -Degl=enabled
+else
+MESA3D_PVR_CONF_OPTS += -Degl=disabled
+endif
+
+ifeq ($(BR2_PACKAGE_MESA3D_PVR_GLES),y)
+MESA3D_PVR_PROVIDES += libgles
+MESA3D_PVR_CONF_OPTS += -Dgles1=enabled -Dgles2=enabled
+else
+MESA3D_PVR_CONF_OPTS += -Dgles1=disabled -Dgles2=disabled
+endif
+
+# Drivers
+
+#Gallium Drivers
+MESA3D_PVR_GALLIUM_DRIVERS-$(BR2_PACKAGE_MESA3D_PVR_GALLIUM_DRIVER_SWRAST)   += swrast
+MESA3D_PVR_GALLIUM_DRIVERS-$(BR2_PACKAGE_MESA3D_PVR_GALLIUM_DRIVER_SGX)      += sgx
+
+ifeq ($(BR2_PACKAGE_MESA3D_PVR_GALLIUM_DRIVER),)
+MESA3D_PVR_CONF_OPTS += -Dgallium-drivers=
+else
+MESA3D_PVR_CONF_OPTS += \
+	-Dgallium-drivers=$(subst $(space),$(comma),$(MESA3D_PVR_GALLIUM_DRIVERS-y))
+endif
+
+# APIs
+
+# Always enable OpenGL:
+#   - Building OpenGL ES without OpenGL is not supported, so always keep opengl enabled.
+MESA3D_PVR_CONF_OPTS += -Dopengl=true
+
+# libva and mesa3d have a circular dependency
+# we do not need libva support in mesa3d, therefore disable this option
+MESA3D_PVR_CONF_OPTS += -Dgallium-va=disabled
+
+$(eval $(meson-package))
diff --git a/package/mesa3d-pvr/series b/package/mesa3d-pvr/series
new file mode 100644
index 000000000000..54d59f258515
--- /dev/null
+++ b/package/mesa3d-pvr/series
@@ -0,0 +1,7 @@
+0001-meson.build-check-for-all-linux-host_os-combinations.patch
+0001-meson-misdetects-64bit-atomics-on-mips-clang.patch
+0001-gallium-Fix-build-with-llvm-17.patch
+0001-drisw-fix-build-without-dri3.patch
+0002-glxext-don-t-try-zink-if-not-enabled-in-mesa.patch
+0001-gallivm-Call-StringMapIterator-from-llvm-scope.patch
+0001-Update-lp_bld_misc.cpp-to-support-llvm-19.patch

-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
