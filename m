Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 665B3606A31D
	for <buildroot@archiver.kernel.org>; Mon,  7 Dec 2026 13:29:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=hirfld6k;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=lk4Z8SLQ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4B8A440417;
	Mon,  7 Dec 2026 13:29:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6hMGYe3cClSS; Mon,  7 Dec 2026 13:29:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8E9A24043B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796650151;
	b=AXLgArpCA3zCCormcqEu1xRco4y27Tmjf3PNuV/Dq3HQ8F5jYBEDmYxXq/72OsyevTWl
	 s8uBbaN8brvvwu5rVh5LWwbouLIGNa+Jcri1KQqE7X+bvY4mOOYQuzf6szLkH3D8PZ2Io
	 vGKJm/9EjW+i4S+I+3N2Q8XOXd7nTw+DVkkA9rFTt4jRX5Qgv3ghNHS6eTlQoNWfz2+JS
	 SaAEU5BiVpgjLzIL4ZO/BjDG5s0n4QbPisXm2GRKrO1x3r876yyGXNcE393zHNHHFoJCn
	 RW4aBDkCAdYuTqdAhELF7CyaPw5XDvnrBZANa6jo3eOkZpzI/wu1tOIbP+MFhWLST8A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796650151;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=x/TEC36qDMazp2smvYIG2ci6bvXAjlOoidHF7f0bECQ=;
	b=SDzPBZ3XqK6A9vgR3FKOX/iTqhx6Zt2AWQc8j6eLCEgIzTasELy4hndOD1lbtdBZbOtZ
	 4ltcGjqrQhUbZyDRSvoQW3aPWUn3FsN/a+NoZd+Q2VeNfPVmmPAqb66Fwrb+2/usTpb+P
	 QCwA9aFsO8/mWpV7I/gzX+KGFs73NsxzgrFmfUXvRZTkK9F98dBPnSRkad+AvqVEUCD8r
	 BP2hskW45W7U8mft4It1bniC1Aj+OmZ7l6xw2hMmzdvI9T4HBKrEXavUGknozJz8Xr6V7
	 Q0NVNssRgRMT4R1dyljuUpE8IYPbpSZ0dDX60DUS9Dz+zUCJlSflSOKc5iYhbJwk+5A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796650151;
	bh=x/TEC36qDMazp2smvYIG2ci6bvXAjlOoidHF7f0bECQ=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=hirfld6kqTPORxA6QMrkf1VZO4YgA+g5pq2GpgTQDkSMZsPPLw3u2NHbTsRKAlYdA
	 TLHGqY3D2G61gbvQH41qBHpyg8uc8F4dOTi5zSQgyEWvl1Y6c3VAwuMpBvTi5wW9JI
	 Pag/NZEEbi+sTXFipjEHLlAkw/isJgYIQ7zZZcDANb/1g5H05Uw0IxtElkZ1RtP4PO
	 0Nut6+mnwV6mpGl4cQLCTh8U3snST7ZDTPCoY5nha5mobvZ+OAE6GqOFMra8PjdOLR
	 roAnmgKWDILCn6HW69/UDWyAZo0NBu0bi1RfnAB6s2seDjFk8fNrdS2R7zCz76iH4K
	 7RaBbkOvnR9lA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8E9A24043B;
	Mon,  7 Dec 2026 13:29:11 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 68F92158
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 13:29:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4B0F660619
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 13:29:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 18IIzviAjiED for <buildroot@buildroot.org>;
 Mon,  7 Dec 2026 13:29:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 039BB60622
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.117;
 helo=smtpcmd11117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=lk4Z8SLQ
Received: from smtpcmd11117.aruba.it (smtpcmd11117.aruba.it [62.149.156.117])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 039BB60622
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 13:29:06 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id aYm6xzAdg6VShaYm6xD4Mz; Mon, 07 Dec 2026 14:29:04 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796650144; bh=2jzomNDbOb0LjzntMqeOPK58S5t8ENEslBJJwhtL6wU=;
 h=From:To:Subject:Date:MIME-Version;
 b=lk4Z8SLQWQf3YFpgYnXaTzh7n/lL7U7fIq0fZNc6JNXojxCzl+5bxdAOofsQKZFdQ
 CV1d4CXm1QxT19eGz+ULjlmQVSe4s+h1UVzF6qVtCL3slZOpu05N+ACua0XAmhE/Uy
 m/Spjk/BewKWqOr33m90Cc8a45yVR2gJheHN0qwSN6N3OabrI4j0DoNYwtaWwrjc2B
 ysHw9PVpIOfoZmtYxCbnHAcmPMbw80rDnPzcY01cqyWkhlV2sV5ei6XUDA+qop2V15
 neESxWDF2fHeDhixe5ZSm6nuU1aPLuuk6sz5p7QoAAsJYvsApHCJSXX9/KTGAzuQ94
 TmaU5sYGDAFCw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: James Hilliard <james.hilliard1@gmail.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Mon,  7 Dec 2026 14:29:01 +0100
Message-ID: <20261207132902.215401-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfP5Euc/oiDSsolrPhiM/dmPry6nzVOoKJzfirBriizcTXz0BofWj3XHDijI5eIX5qz7OfKRhOV8GmDB5skWuA/14dnfb01H5SJBw5vIEh8w6igFPEr4y
 EAvijB71jrrkIUD3v/TC82QQQF2EMFbYdkc86xepkesEZWYGAWyjgdL3EIEYDRoVo8+kk8+Hm1IuXTvlORGDox+7b4lH7MO9/jgItbpMGLcF/MBMn922ijaz
 gE5tXbZLBnFFXOdyvnLQZJrrgFEtKffbCxfHpsxUMVhP+Tu6zGwe3lDvtLxaA6/bo3ywrnXG7Z2CzS+6uEfsag==
Subject: [Buildroot] [PATCH] package/rtl8192eu: fix build with Linux
 6.1.y/6.6.y stable kernels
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

The removal of struct usb_driver's drvwrap member, introduced in Linux
6.8, has been backported to the 6.1.y and 6.6.y stable branches, so the
driver fails to build against e.g. Linux 6.6.163 with:

os_dep/linux/usb_intf.c:309:17: error: 'struct usb_driver' has no member named 'drvwrap'

Let's add a local patch, pending upstream, that checks the kernel
headers for drvwrap instead of relying on the kernel version.

Fixes:
https://autobuild.buildroot.net/results/d01/d01cbf9b68c74fc72ad5939c4dd8724982c35073/

Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...ernels-backporting-usb_driver-drvwra.patch | 59 +++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 package/rtl8192eu/0001-Fix-build-with-kernels-backporting-usb_driver-drvwra.patch

diff --git a/package/rtl8192eu/0001-Fix-build-with-kernels-backporting-usb_driver-drvwra.patch b/package/rtl8192eu/0001-Fix-build-with-kernels-backporting-usb_driver-drvwra.patch
new file mode 100644
index 0000000000..dcd5e440ae
--- /dev/null
+++ b/package/rtl8192eu/0001-Fix-build-with-kernels-backporting-usb_driver-drvwra.patch
@@ -0,0 +1,59 @@
+From b1242937a0af63bb55cb03b02ae477bd4dfa8a13 Mon Sep 17 00:00:00 2001
+From: Giulio Benetti <giulio.benetti@benettiengineering.com>
+Date: Mon, 7 Dec 2026 14:21:21 +0100
+Subject: [PATCH] Fix build with kernels backporting usb_driver drvwrap removal
+
+Linux 6.8 removed struct usb_driver's drvwrap member with commit:
+49a78b05d5ca ("USB: core: Use device_driver directly in struct usb_driver
+and usb_device_driver")
+but that change has also been backported to the 6.1.y and 6.6.y stable
+branches, so building against e.g. Linux 6.6.163 fails with:
+
+os_dep/linux/usb_intf.c:309:17: error: 'struct usb_driver' has no member named 'drvwrap'
+
+Since a kernel version check can't catch backports, let's check in the
+kernel headers if struct usbdrv_wrap still exists and only use drvwrap
+in that case.
+
+Upstream: https://github.com/clnhub/rtl8192eu-linux/pull/137
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ Makefile                | 10 ++++++++++
+ os_dep/linux/usb_intf.c |  3 ++-
+ 2 files changed, 12 insertions(+), 1 deletion(-)
+
+diff --git a/Makefile b/Makefile
+index a347926..954456c 100755
+--- a/Makefile
++++ b/Makefile
+@@ -24,6 +24,16 @@ endif
+ 
+ ccflags-y += -I$(src)/include
+ 
++# struct usb_driver's drvwrap member has been removed in Linux 6.8, but
++# the change has also been backported to stable branches (i.e. 6.1.y and
++# 6.6.y), so a kernel version check is not enough: look for it in the
++# kernel headers instead.
++ifneq ($(wildcard $(srctree)/include/linux/usb.h),)
++ifeq ($(shell grep -s 'struct usbdrv_wrap' $(srctree)/include/linux/usb.h),)
++ccflags-y += -DRTW_USB_NO_DRVWRAP
++endif
++endif
++
+ ldflags-y += --strip-debug
+ 
+ CONFIG_AUTOCFG_CP = n
+diff --git a/os_dep/linux/usb_intf.c b/os_dep/linux/usb_intf.c
+index e9357c4..a00bfcd 100755
+--- a/os_dep/linux/usb_intf.c
++++ b/os_dep/linux/usb_intf.c
+@@ -305,7 +305,8 @@ struct rtw_usb_drv usb_drv = {
+ 	.usbdrv.reset_resume   = rtw_resume,
+ #endif
+ 
+-#if (LINUX_VERSION_CODE >= KERNEL_VERSION(2, 6, 19) && LINUX_VERSION_CODE < KERNEL_VERSION(6, 8, 0))
++#if (LINUX_VERSION_CODE >= KERNEL_VERSION(2, 6, 19) && LINUX_VERSION_CODE < KERNEL_VERSION(6, 8, 0)) && \
++    !defined(RTW_USB_NO_DRVWRAP)
+ 	.usbdrv.drvwrap.driver.shutdown = rtw_dev_shutdown,
+ #else
+ 	.usbdrv.driver.shutdown = rtw_dev_shutdown,
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
