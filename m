Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C077606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 06:56:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ciWtahWk;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=cgby2AYZ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6C5CD8071B;
	Thu, 24 Dec 2026 06:56:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OhOmh_KGvt50; Thu, 24 Dec 2026 06:56:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 750688053A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798095394;
	b=JXAQBjHlGXNSOuLnegH5bgQ+kpZY7od6EVqQnnUejOYBEi0PF3Fd/VHi0szUoAGlkf/0
	 RkycaYDo/GfvBhdAQUM2VC2CVPVj0uoofl1PurFZxtX/fAAQl3trzCVcc6Z2ebccWCWP3
	 t97dUY6o5tzsjE0+gv0LIdBimJWomRaKtO3XDx0/taBSRLq7MxayANm5qyClWNoB+y0Hk
	 9uN+VdcwY/vaswqbh4q5vnLYh1VNuGjGYEhFFG5os5F3AyooQt17xDUVaBvJpaSwE5Ql5
	 9Rd05/tNT5Q12qypavrR4Qn1miK10rQYZ3OmGZe7bMJCr6x7OagGWr2grhfDHb4druQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798095394;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=dTVpyfknpJzeAE4MZCPKCz5hsHSTEP17rADaD3GIQTU=;
	b=jOS/W1Tdu2i3+14FpxDau3XcWbt9XskGM5Key4A8FvoSDPsickwqBxet4k5Bay5oEftO
	 oYb+/C7BabON39cKtbXMhjk43EwahIdnAKMA8BDeB8ihhH2hBDb9P6AjuOi0bA69FRvI5
	 xgmNfgPMCocrMnsSysJieJ0SL0zoyIQNu1eHnxc3epz6jPrW4XMycZz+pJiDw+oJkOvs5
	 pFZRXiTK+r9P38ivxpmb4jKpbI8fWiMtdaSE4MG5l1HXhpeTkJmZya1/RuENfclg5/+Hr
	 1vGBJFia1ywoKQiV7AufIi87WEYixrd6cYpo4rA0VMAdYx9tsHHFFUA0Imb5rwFCrDA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798095394;
	bh=dTVpyfknpJzeAE4MZCPKCz5hsHSTEP17rADaD3GIQTU=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=ciWtahWkhCz568gecyvpz/rvPdgvYMDoCwCQSRx6JCfpe3Je64YkNwszLtKjPtWkk
	 Cz+FXRWisOy544m+iefbzWLBdXAcdO2NkUGXGJXqM1xnqpFd5BUbBDz+S2mKje7g/Z
	 nz1E0tB7HLBVPkTp4NUl7fFlEyyoeH3N6T86jRYUJdMCmXw11C06M88iiTqULTIUA1
	 By0Ix4rTIhKH7ApvpvfyWFPBrDRTVP9JEdyn2FNbPuc5tWVN4xcFlgK34apMVCNlJ8
	 apBvfYpYo3WGtE8/YPXJZG/UnzzbXbLvDhiHD2XQnZiB/ElYO0VMQdW64pnIS5b6G9
	 VqBGUnH1LWx0g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 750688053A;
	Thu, 24 Dec 2026 06:56:34 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id E4D3B2A8
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:56:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C997060BA6
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:56:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id D0NisEipCb9G for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 06:56:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org AD3BF60B8D
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=62.149.156.56
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.56;
 helo=smtpcmd0756.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=cgby2AYZ
Received: from smtpcmd0756.aruba.it (smtpcmd0756.aruba.it [62.149.156.56])
 by smtp3.osuosl.org (Postfix) with ESMTPS id AD3BF60B8D
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 06:56:30 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gckVxINK7iOfWgckWx6LPN; Thu, 24 Dec 2026 07:56:28 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798095388; bh=LuBsgfkwdw9ySiSct1pH9W3kJIzK7BodTYE+AnWPiqY=;
 h=From:To:Subject:Date:MIME-Version;
 b=cgby2AYZpEghICR/mRuc6DMpfI2w61QIW5XeR2wlsztZQRjM4JhUV7O4NhB/upVbN
 n4rt4IYxeoUhoVUprOJWS2ZXe08t9cAMwQNvgD1t4xP762aJqkCMI3+tOocMqEvOJ7
 /SHhyHtjYm5Bqq4RTB0XWyynYEluvVfuVGERmU3xO0FlWJUs17osWJ7bEDJVru65iQ
 s3j/rjx2fMj7EVRqnwegBye9hIKhz4mZKb+YIqD+AqEwpE19VkjaQc3hD4NLEPLJy2
 3cx5pEO4lfrpO/Aqumzld8x5iMsvRMNnGLNwSjSLtxTrm3UscBY2XQEBmoATtXeZsn
 pYDlHR53Bmdqg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Thu, 24 Dec 2026 07:56:21 +0100
Message-ID: <ce78917748227706438baeee0f3d5030e9c05865.1798074661.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1798074661.git.giulio.benetti@benettiengineering.com>
References: <cover.1798074661.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfGjb/Vm9Uj6j9U4bku7N6kS1Qzn/AyMOBmOClsXmdSfjszCFJS3t5LxxplJqYPOa9KnVjXzj+trIsv7nOkUFXb/ealq1bR8AL8VDaESH9VaO85CdcTJB
 qE0G2EotDQypW2q4G3lJQWAywqBAmhOkPkpk2brnIBSUjD0PX4TILfJ/eIn7ct9oL3XpdSg3zTm+PzfEUpXrPKwNUHj9+Ln8CqUiZ48fcHGKeZt2l8Amx5I5
 ZLQ8ytpAJmzd4j+g64fQaZSOYcpYbXB4CcD3u0Xu7WzjX1GV9lRiWxCQePe2OS0Vr/quljzwKhCEV5i64JiJ0P7Fo64dcPOy3CZ4RoE1xvsKMA/4eUG9SMm6
 cASnR+/mo+uwqqRkuEDkCNlZR7hh4Y1mp+MIUhP7z0+ZJVYOVdlMkh16p8H56Is+m1sincSTn8pPz0JZyQWrlyEKte/tXeSqUujJwTi+5NnMQMA9IdESuXFO
 MwUHAfvwodLLaBoV9V/1yeOUJqWakW4uz/uhOO+9Yd+gOi1STNj6FAdIT/c=
Subject: [Buildroot] [PATCH 02/21] package/opengl/libgbm: add the
 FD_FOR_PLANE feature
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Joseph Kogut <joseph.kogut@gmail.com>, Gary Bisson <bisson.gary@gmail.com>,
 Bernd Kuhls <bernd@kuhls.net>, Refik Tuzakli <tuzakli.refik@gmail.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Jens Kleintje <scooby22@web.de>, Romain Naour <romain.naour@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Weston checks for gbm >= 21.1.1, the mesa3d version that introduced
gbm_bo_get_fd_for_plane(), to use its GL renderer, but some gbm
implementations provide an older API (and declare it in their gbm.pc),
like the ti-sgx-um (13.0) or the older rockchip-mali libraries (10.4
or 17.1), or provide no gbm.pc at all, like sunxi-mali-utgard.

Add a feature for it, and select it in the gbm implementations that
declare a recent enough version: mesa3d, gcnano-binaries (24.0.7),
mali-imx (22.3.5) and imx-gpu-viv on aarch64 (21.3.5).

Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/freescale-imx/imx-gpu-viv/Config.in |  1 +
 package/freescale-imx/mali-imx/Config.in    |  1 +
 package/gcnano-binaries/Config.in           |  1 +
 package/mesa3d/Config.in                    |  1 +
 package/opengl/libgbm/Config.in             | 10 ++++++++++
 5 files changed, 14 insertions(+)

diff --git a/package/freescale-imx/imx-gpu-viv/Config.in b/package/freescale-imx/imx-gpu-viv/Config.in
index 392f004787..daef66bf2a 100644
--- a/package/freescale-imx/imx-gpu-viv/Config.in
+++ b/package/freescale-imx/imx-gpu-viv/Config.in
@@ -18,6 +18,7 @@ config BR2_PACKAGE_IMX_GPU_VIV
 	select BR2_PACKAGE_HAS_LIBGBM if BR2_aarch64
 	select BR2_PACKAGE_LIBGBM_HAS_FEATURE_DMA_BUF if BR2_aarch64
 	select BR2_PACKAGE_LIBGBM_HAS_FEATURE_FORMAT_MODIFIER_PLANE_COUNT if BR2_aarch64
+	select BR2_PACKAGE_LIBGBM_HAS_FEATURE_FD_FOR_PLANE if BR2_aarch64
 	select BR2_PACKAGE_HAS_LIBOPENCL
 	select BR2_PACKAGE_HAS_LIBOPENVG
 	help
diff --git a/package/freescale-imx/mali-imx/Config.in b/package/freescale-imx/mali-imx/Config.in
index c276f1c37d..20f43b3d49 100644
--- a/package/freescale-imx/mali-imx/Config.in
+++ b/package/freescale-imx/mali-imx/Config.in
@@ -20,6 +20,7 @@ config BR2_PACKAGE_MALI_IMX
 	select BR2_PACKAGE_HAS_LIBGBM
 	select BR2_PACKAGE_LIBGBM_HAS_FEATURE_DMA_BUF
 	select BR2_PACKAGE_LIBGBM_HAS_FEATURE_FORMAT_MODIFIER_PLANE_COUNT
+	select BR2_PACKAGE_LIBGBM_HAS_FEATURE_FD_FOR_PLANE
 	select BR2_PACKAGE_LIBDRM
 	select BR2_PACKAGE_WAYLAND
 	help
diff --git a/package/gcnano-binaries/Config.in b/package/gcnano-binaries/Config.in
index f01468f09f..e62fcc4121 100644
--- a/package/gcnano-binaries/Config.in
+++ b/package/gcnano-binaries/Config.in
@@ -18,6 +18,7 @@ config BR2_PACKAGE_GCNANO_BINARIES
 	select BR2_PACKAGE_HAS_LIBGBM
 	select BR2_PACKAGE_LIBGBM_HAS_FEATURE_FORMAT_MODIFIER_PLANE_COUNT
 	select BR2_PACKAGE_LIBGBM_HAS_FEATURE_DMA_BUF
+	select BR2_PACKAGE_LIBGBM_HAS_FEATURE_FD_FOR_PLANE
 	select BR2_PACKAGE_HAS_LIBGLES
 	select BR2_PACKAGE_LIBDRM
 	select BR2_PACKAGE_WAYLAND
diff --git a/package/mesa3d/Config.in b/package/mesa3d/Config.in
index a1a5db232d..0ac432e6c7 100644
--- a/package/mesa3d/Config.in
+++ b/package/mesa3d/Config.in
@@ -481,6 +481,7 @@ config BR2_PACKAGE_MESA3D_GBM
 	select BR2_PACKAGE_HAS_LIBGBM
 	select BR2_PACKAGE_LIBGBM_HAS_FEATURE_FORMAT_MODIFIER_PLANE_COUNT
 	select BR2_PACKAGE_LIBGBM_HAS_FEATURE_DMA_BUF
+	select BR2_PACKAGE_LIBGBM_HAS_FEATURE_FD_FOR_PLANE
 	help
 	  Enable Generic Buffer Management (gbm)
 
diff --git a/package/opengl/libgbm/Config.in b/package/opengl/libgbm/Config.in
index 6eb39761c4..b331a5bf96 100644
--- a/package/opengl/libgbm/Config.in
+++ b/package/opengl/libgbm/Config.in
@@ -23,3 +23,13 @@ config BR2_PACKAGE_LIBGBM_HAS_FEATURE_FORMAT_MODIFIER_PLANE_COUNT
 config BR2_PACKAGE_LIBGBM_HAS_FEATURE_DMA_BUF
 	bool
 	depends on BR2_PACKAGE_HAS_LIBGBM
+
+# gbm implementations should select
+# BR2_PACKAGE_LIBGBM_HAS_FEATURE_FD_FOR_PLANE if they provide the
+# per-plane dma buffer feature. This API was initially introduced in
+# mesa3d version 21.1. A gbm implementation provides this feature if
+# it implements function gbm_bo_get_fd_for_plane, and its gbm.pc has
+# a version of at least 21.1.1, as checked by its users.
+config BR2_PACKAGE_LIBGBM_HAS_FEATURE_FD_FOR_PLANE
+	bool
+	depends on BR2_PACKAGE_HAS_LIBGBM
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
