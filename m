Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B8CE606A322
	for <buildroot@archiver.kernel.org>; Sat,  5 Dec 2026 09:13:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=IVTmS+dZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=bjqhprzI
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E25FD6063A;
	Sat,  5 Dec 2026 09:13:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5daeNDEgZSGC; Sat,  5 Dec 2026 09:13:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D57E36065A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796462016;
	b=BAErv2ny4o53G3x1xYuB7aZiWZlCeSOwZ/2AWkndow/O8IPkM8aV4q+ysZAL2gMFt66x
	 3kdi17UKP7BagFhhyRSekDrcHj2IZzYxk9UOFbPOJzjhsjmPjXKnl8zAGbuxlxM80jsLC
	 QL/6u8NWVTgfZnalWLLxHXrOLdtZSkEjt6g5Qyub5YPcgrQ/8YpWnyEVlwpfvzPDsPQkv
	 83r672yVE96yCPhrOQkWGNlE9cbEu3WaNSsrn1HhQNIGTlZzqmqQnmT+CY8rjoQ3XPAnf
	 6d53K29Dy/WeNJocZthjMo8azGRkTGj/Rc4IZvWSL8ZAevTTALbiUtlz/qwc0gRPfbg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796462016;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Cc:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=NWeUDD3k4iww1QLMuy434nMfPIDKSI0uYZArNqgNh4M=;
	b=jsE2OtIosT4OezSjuzCl13OPdJDDln+VB6ICeKQV0OvAyv7KmW8Z53xI+RSYIg0NMe6S
	 BJv6XsHyUj3l1fqDQN2g/2ieUcZLpWQ2v3T73JQfJb4xQv8NV9tY1qbJvvxGc5tz9dP6O
	 aekHKUQx2+dC81ghKDLj81FsrGI5Pu2aNJAVsO5WQEuu85hBUykoSm10A7fe6GXTKRpGD
	 GLIi0y65PilEznfZQe29Nd4c9qZQT1KayTo9U1ojn3/OrBSmpXgcUCxuz+yF95QfkcVyb
	 FvVDyd/fFDodSLQGV/2ueapvtah2D/qkkKv6MMaLf+rOCmuPeO2eofH6cEXIGqIiqmg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796462015;
	bh=NWeUDD3k4iww1QLMuy434nMfPIDKSI0uYZArNqgNh4M=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=IVTmS+dZ4jGjfNs2Qtmr9xDrn9b2haSx3bncBBmi8qmsM4vEWcjkTHFqBccVWiuVQ
	 U2daT+pVQgyw2WO5pGqlEArgDt9Fa92H6kH585kEgeGSmyRODsrM5iKdAXrJ3q+d8Y
	 AZC+tAkdBiG8u9d6W4+NXPCOZxpe2ZY1X8VNBwXiKq3A9jpdhry7huWv6WF2soJGI4
	 LgMxZnDG2FljotUukeuupV47/Mtb7Af9uV0otgrSGQ6/5ox2te7H81ZKc5APisy1/l
	 veaKxyCdwHbVIjk/U2BsEEmjsV5VuEn666DLv+lW5Y3+mW/EiwdFQ1f6HuJZnTx3y+
	 SKcthsiFlr7fw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D57E36065A;
	Sat,  5 Dec 2026 09:13:35 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2CD1F158
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 09:13:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1E48981E95
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 09:13:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Fgz8N1upTRES for <buildroot@buildroot.org>;
 Sat,  5 Dec 2026 09:13:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 215ED81E91
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=kuhls.net header.i=@kuhls.net
 header.a=rsa-sha256 header.s=kas202611250045 header.b=bjqhprzI
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 215ED81E91
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 09:13:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1796462011;
 bh=c50pjw/Zc2WijkcYdZNGIqd2XLkKWUP4n1PLk/f/Mb8=;
 h=From:To:Cc:Subject:Date:From;
 b=bjqhprzI/ouYLMjGBPGEtMPX9jOCOeCTxq9FZizavH0tbhELGTaBqbjl241aao4we
 U2w+oWCm6HTk/lasb9CaO9IQM6XzDKNMEeD658BWMUd0a0snzcYhc62A9vF3ivTtwH
 BnIMIR6d/o7oAiIZcssC5oxrc5/3xzp2beBjWiMF3C+vdGSX0xbBkI1c7m5uejpTNW
 Qn0XJrh6EcHp5mlXTueflKA9Rx3KiIsS8lflf/9MtUu3Zwc7Ce1/OoNWVHyn5tz1vf
 nZ0nVHnjIt7mFclos339r2dl2cnxqhNHimfot9yCZ7iHopprbD/rRM+17lB92bPchm
 2AuZ2r0bD0V4w==
X-KAS-Sym: v3:f51bdf72230551df:g2jM7hdByDYPaNm3hOpFkHRCbLoLo98GvV31sHmfHG3iP
 nS3sP1MYwRHbXkNxk6RSHSYXIiVByttc/tAoJ9DjWmHamfGHBOdAesTTgnUrBo9XU36JQgaO5mM
 Xf1zy+gwaXpPpEe76nWv+1DQgK0OO1h1RNjiOSE7VbR3Bj5GIbk/fJk5kG59Ctt5A7gANTgXSlE
 ywCpCuAbjWF7/4P0MXMXNwOiwY+UvB6xQnW6UJk9q06x9W+agC8sljPkjYBVhzXTtnbzmSwfC8F
 SEnq5+yhNL2mDUP7lwKj9MlzzGtfRmxY5VMWZtXqefPHXjcovcb2mCPuHmbR8TmGoCz4wzxw==:
 CCr3GCSFpzZzV8tT4n0Ww3Jul8W8aWm4KtEpbkXs0+U+RhlEovzGpPh4tuFchevXxRmGQJThtJO
 d5Or44bBE/7zlGNq4XpsTUZ2eVIT7O6WYwJrDV7yACP0/i0Ym8LZGdCa1HDDRp51c6MwU6wXVAN
 o8L8ypNL7Ey0MIMBpVIyQclwi4W/tKdpqOESU+fzWqrwwG3sx8/BHuPtjkyvAX8Aj99ELF7gEg8
 WAxHgjjsHupSgVW34wgDY6DiUSBJfwkYStS6Fbw4/IDC1b/qTyGfr/9SZYsxKIdMYq/OHn8DnoI
 KiEE7SZuhPY2dvjzgHGkndXzYch84/EtmkyIcVSznBd3XIcH6cvcKergY9InXbTbpHfHho6EaC+
 dbhC043VQ9pdrC4TYYMW+/Bbxt0K+K3KQkzYqtcuzl/DsAfUdy2Y4Re4xuZ7XXnpB9O6lHQe4P7
 dbqV881L2bxSSS425DD4OGMJVAmBB7dwBprZkGBS0b1r4ILdsAFlWWpry1JmvrqFkMcaXBGhaKX
 ZxYX8ENGdCWqq/4enyneyw8O8N6X6F3D4Tu1S/a9bXoPoAJ9TiSiMla77TW0AJGusRirByS2GJg
 Gyj+klXJuOWpYErqdkfpWE6mLFRO9hxgOBwPN702GLk1YCj+NL3kXtYdIdD7
Received: from fli4l.lan.fli4l (p54a1b636.dip0.t-ipconnect.de [84.161.182.54])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 69F12A4C304D;
 Sat,  5 Dec 2026 10:13:31 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:45318)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xZlpi-000000003Hw-3AJS;
 Sat, 05 Dec 2026 09:13:31 +0000
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Cc: =?UTF-8?q?Jos=C3=A9=20Luis=20Salvador=20Rufo?=
 <salvador.joseluis@gmail.com>, Kilian Zinnecker <kilian.zinnecker@mail.de>
Date: Sat,  5 Dec 2026 10:13:31 +0100
Message-ID: <20261205091331.25532-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: --
Subject: [Buildroot] [PATCH 1/1] package/linux-headers: drop 5.10.x & 5.15.x
 options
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The 5.10.x & 5.15.x series are now EOL upstream [1], so drop the
linux-headers options and add legacy handling for them.

[1] https://git.kernel.org/pub/scm/docs/kernel/website.git/commit/?id=88ab2aae5c0a747cc7cc5277466a24a99368e3d1

Bump kernel version in test_zfs.py & configs/avnet_rzboard_v2l.

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
Gitlab pipelines passed test_zfs test:
https://gitlab.com/bkuhls/buildroot/-/commits/36d845b6cd4088039fd70894eb652adf74f7d95a

 Config.in.legacy                          | 14 ++++++++++++++
 configs/avnet_rzboard_v2l_defconfig       |  2 +-
 linux/5.10.276                            |  1 -
 linux/5.15.227                            |  1 -
 linux/before-6.17/linux.hash              |  3 ---
 package/linux-headers/5.10.276            |  1 -
 package/linux-headers/5.15.227            |  1 -
 package/linux-headers/Config.in.host      | 14 --------------
 support/testing/tests/package/test_zfs.py |  2 +-
 9 files changed, 16 insertions(+), 23 deletions(-)
 delete mode 120000 linux/5.10.276
 delete mode 120000 linux/5.15.227
 delete mode 120000 package/linux-headers/5.10.276
 delete mode 120000 package/linux-headers/5.15.227

diff --git a/Config.in.legacy b/Config.in.legacy
index b3d384ea01..195c26ecc3 100644
--- a/Config.in.legacy
+++ b/Config.in.legacy
@@ -146,6 +146,20 @@ endif
 
 comment "Legacy options removed in 2027.02"
 
+config BR2_KERNEL_HEADERS_5_15
+	bool "kernel headers version 5.15.x are no longer supported"
+	select BR2_LEGACY
+	help
+	  Version 5.15.x of the Linux kernel headers are no longer
+	  maintained upstream and are now removed.
+
+config BR2_KERNEL_HEADERS_5_10
+	bool "kernel headers version 5.10.x are no longer supported"
+	select BR2_LEGACY
+	help
+	  Version 5.10.x of the Linux kernel headers are no longer
+	  maintained upstream and are now removed.
+
 config BR2_PACKAGE_GST1_VAAPI
 	bool "gst1-vaapi has been removed"
 	select BR2_LEGACY
diff --git a/configs/avnet_rzboard_v2l_defconfig b/configs/avnet_rzboard_v2l_defconfig
index 69c5ebf293..cb7cdcef1d 100644
--- a/configs/avnet_rzboard_v2l_defconfig
+++ b/configs/avnet_rzboard_v2l_defconfig
@@ -1,5 +1,5 @@
 BR2_cortex_a55=y
-BR2_KERNEL_HEADERS_5_10=y
+BR2_KERNEL_HEADERS_6_1=y
 BR2_TARGET_GENERIC_HOSTNAME="rzboard_v2l"
 BR2_TARGET_GENERIC_ISSUE="Welcome to the AVNET RZBoard V2L"
 BR2_ROOTFS_POST_IMAGE_SCRIPT="board/avnet/rzboard_v2l/post-image.sh"
diff --git a/linux/5.10.276 b/linux/5.10.276
deleted file mode 120000
index 108006b730..0000000000
--- a/linux/5.10.276
+++ /dev/null
@@ -1 +0,0 @@
-before-6.17
\ No newline at end of file
diff --git a/linux/5.15.227 b/linux/5.15.227
deleted file mode 120000
index 108006b730..0000000000
--- a/linux/5.15.227
+++ /dev/null
@@ -1 +0,0 @@
-before-6.17
\ No newline at end of file
diff --git a/linux/before-6.17/linux.hash b/linux/before-6.17/linux.hash
index 900904e916..452493471c 100644
--- a/linux/before-6.17/linux.hash
+++ b/linux/before-6.17/linux.hash
@@ -2,9 +2,6 @@
 sha256  00cef364529fbbb19aa0b69b28292af615d60d395caff411c76c753e3292ac24  linux-6.12.120.tar.xz
 sha256  08ca57ee614714958ffc6aa6451e34fb96fc398001e7e16ff7fc6dbfccb94688  linux-6.6.163.tar.xz
 sha256  e47276bbbc8aa191c5421ff2f6e0da87e25073042bc242e4afb1e53ab4ddcd80  linux-6.1.193.tar.xz
-# From https://www.kernel.org/pub/linux/kernel/v5.x/sha256sums.asc
-sha256  e866c524090e8d268eb49431f747ed561ef7fa27030073f40c4bf2e6bc9bd5fe  linux-5.15.227.tar.xz
-sha256  88e0af5eeeec234f53cb45f61fa61e2592f8224be8cdf919ec8cc6b53068e10a  linux-5.10.276.tar.xz
 # Locally computed
 sha256  c4c21ee6722dd5d6a199099e5e68e2f0ef002c34e6e23ac0aa7ce92ba7710a8d  linux-cip-6.12.114-cip34.tar.gz
 
diff --git a/package/linux-headers/5.10.276 b/package/linux-headers/5.10.276
deleted file mode 120000
index 6bdea03c2e..0000000000
--- a/package/linux-headers/5.10.276
+++ /dev/null
@@ -1 +0,0 @@
-../../linux/before-6.17
\ No newline at end of file
diff --git a/package/linux-headers/5.15.227 b/package/linux-headers/5.15.227
deleted file mode 120000
index 6bdea03c2e..0000000000
--- a/package/linux-headers/5.15.227
+++ /dev/null
@@ -1 +0,0 @@
-../../linux/before-6.17
\ No newline at end of file
diff --git a/package/linux-headers/Config.in.host b/package/linux-headers/Config.in.host
index e8cfd7b188..ee40c95208 100644
--- a/package/linux-headers/Config.in.host
+++ b/package/linux-headers/Config.in.host
@@ -24,18 +24,6 @@ config BR2_KERNEL_HEADERS_AS_KERNEL
 	depends on BR2_LINUX_KERNEL
 	select BR2_KERNEL_HEADERS_LATEST if BR2_LINUX_KERNEL_LATEST_VERSION
 
-config BR2_KERNEL_HEADERS_5_10
-	bool "Linux 5.10.x kernel headers"
-	# Support was introduced in Linux 5.19
-	depends on !BR2_loongarch64
-	select BR2_TOOLCHAIN_HEADERS_AT_LEAST_5_10
-
-config BR2_KERNEL_HEADERS_5_15
-	bool "Linux 5.15.x kernel headers"
-	# Support was introduced in Linux 5.19
-	depends on !BR2_loongarch64
-	select BR2_TOOLCHAIN_HEADERS_AT_LEAST_5_15
-
 config BR2_KERNEL_HEADERS_6_1
 	bool "Linux 6.1.x kernel headers"
 	select BR2_TOOLCHAIN_HEADERS_AT_LEAST_6_1
@@ -478,8 +466,6 @@ endchoice
 
 config BR2_DEFAULT_KERNEL_HEADERS
 	string
-	default "5.10.276"	if BR2_KERNEL_HEADERS_5_10
-	default "5.15.227"	if BR2_KERNEL_HEADERS_5_15
 	default "6.1.193"	if BR2_KERNEL_HEADERS_6_1
 	default "6.6.163"	if BR2_KERNEL_HEADERS_6_6
 	default "6.12.120"	if BR2_KERNEL_HEADERS_6_12
diff --git a/support/testing/tests/package/test_zfs.py b/support/testing/tests/package/test_zfs.py
index ba9c8d3e90..678eea12f7 100644
--- a/support/testing/tests/package/test_zfs.py
+++ b/support/testing/tests/package/test_zfs.py
@@ -83,7 +83,7 @@ class TestZfsUclibc(TestZfsBase):
     config = config.replace('BR2_TOOLCHAIN_EXTERNAL_BOOTLIN=y\n', '') + \
         """
         BR2_TOOLCHAIN_BUILDROOT_UCLIBC=y
-        BR2_KERNEL_HEADERS_5_10=y
+        BR2_KERNEL_HEADERS_6_1=y
         BR2_TOOLCHAIN_BUILDROOT_LOCALE=y
         BR2_PTHREAD_DEBUG=y
         BR2_TOOLCHAIN_BUILDROOT_CXX=y
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
