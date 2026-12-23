Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ED20606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 11:17:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=HuTyPnyj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Kvxu5KlM
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DD7F340B45;
	Wed, 23 Dec 2026 11:17:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id n6f5YdlagUDg; Wed, 23 Dec 2026 11:17:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0913D40AA9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798024642;
	b=DmpjoLEI7UhdwbMwj2azBZeRSxyqLHOwQ27bwCx2J4JIF3gRu6YqTEyDLjRayD6qsk94
	 Nkz29c32YavjiSiBNn+ioST7wK7VMLO+pt7aKQDGwYydAQtvBjZ7GjBE6kHMZoNP8HsXc
	 OsDiKq8w1JeMIiLsQkT3O5CS5tD/gL3aQXeBIZ1e0bzgPxssNjkvL77d72y8G9RTr9Yw4
	 OhsF0ws5RrFzay/C4YOc0uK+LHHp7d0G7G6RVnKd9DOHUbvsEIPr5Q16dygJLM806aZsQ
	 VCMCsmbd7LKE4czDFguq+U86YqecOarZQbwSi22Dvpd7I0xaqTiqHY8CKSDZWzO08Nw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798024642;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=uuDkmplPvTDHKVr8xFvifkH9Phcm+kB9KSdb8gH5Jn0=;
	b=c0bE5OtHhXLP2/z+ji0DzGxLa5pSqWnUuy+oLeae+JoCsm7opiULyNjcOzn/VUtEgMjv
	 SYybyzoya2pfuc5uq9sq8iY611kq42GaCk/VhshAhfBNngm2ughCjMeT/hbzRCn9cfcQe
	 HjUhOPIWiNUbGYALZNB/XjZ4F0NdpA48P/2N5/dm21uu09EMO/zauMqKx4kKce8qamlKA
	 ck79bd0cq3ID4B6EGF3M9MLYPnNCw3Q0jGxBdifsUVzggaa7IJe9F4kJHdfgfxOE6l6Of
	 bn90b/ypMGyE3Fo4yQCc9kMXgOTe4hue9bbMgG0x7SkImYl/kInakAYj5rz9GN5s11Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798024642;
	bh=uuDkmplPvTDHKVr8xFvifkH9Phcm+kB9KSdb8gH5Jn0=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=HuTyPnyjzJPZI33qpJM8Jp3IhVKoIGAFxpctzIfV4hHiYxb7Ul6kYimqEvqyYCgKd
	 nyIsr54ZfDFTRk4+AGC2blcYwxvFPoDoYsWVd0+G9Fe9x0eEC7IrYzi/4ZQHrHQ0sx
	 VDWKolfF+k0XV6RIKCRxhLPyEu2DozOUSxKDGCnedAhl37n2/uIIel3F0/y6kVQX12
	 /mt5R8ufU3Ff7CJL1PV+mPk2SP7PSJisrMYpko2cN8MWaqXjAkOEJ6x0MeF/gjIIuS
	 sEjr8qCZqTTGhZV0CNsUxCf6usEDqBTed4Jufy+mhCB4ZHgm7oRGvTXeKy3yAFfxIZ
	 5ryxs3nzsgkPg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0913D40AA9;
	Wed, 23 Dec 2026 11:17:22 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id C91FB352
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:17:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id AE88D401B9
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:17:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F1Vosj7NY6_m for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 11:17:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 71F8A40120
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.116;
 helo=smtpcmd11116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=Kvxu5KlM
Received: from smtpcmd11116.aruba.it (smtpcmd11116.aruba.it [62.149.156.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 71F8A40120
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:17:16 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gKLJx6LLE6VShgKLLxiPoR; Wed, 23 Dec 2026 12:17:15 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798024635; bh=lQLLzVvzQ8npbXwgW9RJF5lzuKpQzVmGu0H27NfQPp4=;
 h=From:To:Subject:Date:MIME-Version;
 b=Kvxu5KlMHuNkaK8k6bVOy1Zxua5KBHEHx6Bu0ZdD5VeL66Xx08YbBLAGb7bj5/vfs
 4jsiUJqqlt3uCBBQfbfTg8LZDJCcyA9RohJXs4JzPc2PDBLZKdrlh57PRpTDrKiDka
 E1VZd+kqG2FDm1XacKvZhyh8LpxCzrVjyOEO2kwFfO2jfDafMVcCNKxk/ltj0czN07
 9YM8B6E/DBzfMnSP9FC8yndnwXW6jcFspwNLS040vhU/LbOJWmvc6ugUGSWt48HR3R
 E2CFmDdQ/b7WPugBkuh1ixL4MiK5yV6jK3BJ3Dd2CBehc0AJbkY36KYfH2sOq3R6cT
 jGotlXmSBdSAw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Gary Bisson <bisson.gary@gmail.com>,
 Refik Tuzakli <tuzakli.refik@gmail.com>
Date: Wed, 23 Dec 2026 12:17:03 +0100
Message-ID: <497f1261e0dbb89084ab9af0f9a96f82db1c0b45.1798024579.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <e2512ae62fc83debfd579c0e4e2e7ffff18be23f.1798024579.git.giulio.benetti@benettiengineering.com>
References: <e2512ae62fc83debfd579c0e4e2e7ffff18be23f.1798024579.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfNdJ2TIEsHralb0Py1Vt+uUGeEuoqVyYWQ/kZWdcyC5Xsu/NRmXhR2gUGXS+l6iqVj7D6dRyhy2Gv4tmfaie854UzyRpR9yxt5TMBDfJfAlVDuDAMtuP
 qYhJCG4yKNfBKjDvffQ26dgh4NcA9zx+iuvl1dR1uZN9ycNgeJ6JzUK8Ji7cG0ax53hKY53McJsJcHZ1o/W3i0eqisByi6y2RPSuNJvFby7/HbnRWA60B5ZF
 fUoLHxFdwAJ503R8yJqikfehRgVp7ypvLmBODtjHpARbk+HBMlpYzYJJyQ48xLmw
Subject: [Buildroot] [PATCH 2/9] package/freescale-imx/imx-vpu: require
 threads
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

vpu_io.c includes pthread.h and uses POSIX mutexes. Require thread
support and propagate the dependency to both reverse dependencies. Keep
imx-vpuwrap available on Hantro platforms where it does not select
imx-vpu.

Fixes:
https://autobuild.buildroot.org/results/62bcd9b1db3b8c7cb523d58375664cac740a0fe7

Fixes: b701f89eb89e ("freescale-imx: add imx-vpu package")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/freescale-imx/imx-vpu/Config.in     | 5 +++++
 package/freescale-imx/imx-vpuwrap/Config.in | 5 +++++
 package/libimxvpuapi/Config.in              | 5 +++++
 3 files changed, 15 insertions(+)

diff --git a/package/freescale-imx/imx-vpu/Config.in b/package/freescale-imx/imx-vpu/Config.in
index dd3507eb96..fdd4c9c1bf 100644
--- a/package/freescale-imx/imx-vpu/Config.in
+++ b/package/freescale-imx/imx-vpu/Config.in
@@ -1,9 +1,14 @@
 comment "imx-vpu needs an i.MX platform with VPU support"
 	depends on !BR2_PACKAGE_FREESCALE_IMX_HAS_VPU
 
+comment "imx-vpu needs a toolchain w/ threads"
+	depends on BR2_PACKAGE_FREESCALE_IMX_HAS_VPU
+	depends on !BR2_TOOLCHAIN_HAS_THREADS
+
 config BR2_PACKAGE_IMX_VPU
 	bool "imx-vpu"
 	depends on BR2_PACKAGE_FREESCALE_IMX_HAS_VPU
+	depends on BR2_TOOLCHAIN_HAS_THREADS
 	select BR2_PACKAGE_FIRMWARE_IMX
 	help
 	  Library of userspace helpers specific for the NXP i.MX SoC
diff --git a/package/freescale-imx/imx-vpuwrap/Config.in b/package/freescale-imx/imx-vpuwrap/Config.in
index 8a9bf0e32d..197c48c164 100644
--- a/package/freescale-imx/imx-vpuwrap/Config.in
+++ b/package/freescale-imx/imx-vpuwrap/Config.in
@@ -5,10 +5,15 @@ comment "imx-vpuwrap needs an i.MX platform with VPU support"
 	depends on BR2_LINUX_KERNEL
 	depends on !BR2_PACKAGE_FREESCALE_IMX_HAS_VPU && !BR2_PACKAGE_FREESCALE_IMX_HAS_VPU_HANTRO
 
+comment "imx-vpuwrap needs a toolchain w/ threads"
+	depends on BR2_LINUX_KERNEL && BR2_PACKAGE_FREESCALE_IMX_HAS_VPU
+	depends on !BR2_TOOLCHAIN_HAS_THREADS
+
 config BR2_PACKAGE_IMX_VPUWRAP
 	bool "imx-vpuwrap"
 	depends on BR2_LINUX_KERNEL
 	depends on BR2_PACKAGE_FREESCALE_IMX_HAS_VPU || BR2_PACKAGE_FREESCALE_IMX_HAS_VPU_HANTRO
+	depends on !BR2_PACKAGE_FREESCALE_IMX_HAS_VPU || BR2_TOOLCHAIN_HAS_THREADS # imx-vpu
 	select BR2_PACKAGE_IMX_VPU if BR2_PACKAGE_FREESCALE_IMX_HAS_VPU
 	select BR2_PACKAGE_IMX_VPU_HANTRO if BR2_PACKAGE_FREESCALE_IMX_HAS_VPU_HANTRO
 	help
diff --git a/package/libimxvpuapi/Config.in b/package/libimxvpuapi/Config.in
index 8b8b839ce8..902133c7a4 100644
--- a/package/libimxvpuapi/Config.in
+++ b/package/libimxvpuapi/Config.in
@@ -2,10 +2,15 @@ comment "libimxvpuapi needs an i.MX platform with VPU support"
 	depends on BR2_arm
 	depends on !BR2_PACKAGE_FREESCALE_IMX_HAS_VPU
 
+comment "libimxvpuapi needs a toolchain w/ threads"
+	depends on BR2_PACKAGE_FREESCALE_IMX_HAS_VPU
+	depends on !BR2_TOOLCHAIN_HAS_THREADS
+
 config BR2_PACKAGE_LIBIMXVPUAPI
 	bool "libimxvpuapi"
 	depends on BR2_arm # Only relevant for i.MX
 	depends on BR2_PACKAGE_FREESCALE_IMX_HAS_VPU
+	depends on BR2_TOOLCHAIN_HAS_THREADS # imx-vpu
 	select BR2_PACKAGE_IMX_VPU
 	help
 	  This library provides an API for using the iMX6 VPU video
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
