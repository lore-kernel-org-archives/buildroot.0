Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2D67606A333
	for <buildroot@archiver.kernel.org>; Mon, 21 Dec 2026 17:06:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ccAsRHOL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=FF8qLmks
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9DF9780D7F;
	Mon, 21 Dec 2026 17:06:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UcnS1htyyE_M; Mon, 21 Dec 2026 17:06:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BC83180D82
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797872766;
	b=E/8o6jHF3B7gcpXBriq+stX4la1V0kQK0Z1GWPmmF2aRYGRh0boZ4ZC4y7NPKOX8eXOY
	 Nz3viDMcd/l6PWZXTC2SxZrLjYjh3hxBJma6TWZuyyCghYSgjZvySLYkBUWEmK3v9w062
	 PyhJe0UomDwHvkoGIt1zYyzMDoEdetZLFTs7GU5KeXzvSNWo5gI/DomG382O5lpbV2X/u
	 uqfHahx+CUjCc9tA1MeTvO9i4+XJW0uvXFAY+R2YyTeCYsc4sSaVv2iFIN7g6bjWsESHL
	 hsVLSG+9w/PyVm7LlWs3CHlQHxNGuxjQrwDeK/CjcVIz5ZNJvh2MeLHInkCYxeqGUNw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797872766;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=hzMfIKPOb495knI7/YKPkQjvBRdUkxhZ0R5aU9f7TNI=;
	b=UGJ5qoY/WpsUjwcUg1gl6Y2ToMPsdNlZuVxbDAvtk/zPILasGefDkhmxd11DglKmU1Bq
	 90QHHzCuZuv9xYFVdhalzNSMR5FRyj9dA7QyyL9xnHEgb8o3EXr4d76qrJtxww2TwbD02
	 ZN8Weq/lv9rfqBpR5TMD4e6BUi9Abj8V4tPj5Hu/XpU0E0T7v3a3wfvzcaa9Cc3l59wVp
	 c/+BWnCYiqd9+F1w43ospU7KVizljwhsQmIljvF0SPe3iNRYQAdknMYuZBikXmB6CeiMx
	 0iUvL212xBp9Gpr2FNfYCXWAvDTPFklmowPZKH76Xea/y6x7j4VQGb/LMHnMj3HNFdg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797872766;
	bh=hzMfIKPOb495knI7/YKPkQjvBRdUkxhZ0R5aU9f7TNI=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=ccAsRHOLWpopWw4zS+dyHO2fQ1Ll+pcwIbUN1zb83DbSwOV4A/hnFCY89BpEuZE2j
	 8O0ltGPctam0J71fEREQPRbzNJRWJ2LdHN0pm4j8EoCtd4TE0gxHFm09c+otcpJIvM
	 A8NCnIkk52JWGqWm7xQvW/+c3KIcsV04Tgo6rRxgnNBcAC/yYIAZeigpQsuYPxnvfb
	 K59nEt6Rw6EcNBaheUwxGj5yiiB+H3Nt6FlflMVJ+oVH8+Xb6bmdKBytSw9J7pIjqA
	 nm+V+JBUiOmq6ycV95cODgOVzNNhB9xFMu9ubiyhXByH6qeQPMjlCEYbLo5R54ocOZ
	 RAPKF0k5/RFXA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BC83180D82;
	Mon, 21 Dec 2026 17:06:06 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 367462A8
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 17:06:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1C5CD40153
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 17:06:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bJyX6353kt8o for <buildroot@buildroot.org>;
 Mon, 21 Dec 2026 17:06:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 0DFB140145
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=62.149.156.87
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.87;
 helo=smtpcmd0987.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=FF8qLmks
Received: from smtpcmd0987.aruba.it (smtpcmd0987.aruba.it [62.149.156.87])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 0DFB140145
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 17:06:02 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id fgpjxLG2O2DgZfgpkxNZcI; Mon, 21 Dec 2026 18:06:00 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797872760; bh=rv3SAhcfnpDQzQir/X63l/lRf/nYCRDaH8c5YV1ji+0=;
 h=From:To:Subject:Date:MIME-Version;
 b=FF8qLmksWi6nIJfbQGVXMRQHJ2Z3vr+/MsUcy2SkdK8hx2OLAYKX/eWXIMgLUCYiW
 QO1F41mQxfk2d/mywKvKZHFKBnYONf0Ue+nz/5+cqXiQO742K3UrRDS87F4lqrLC8T
 8YbANYBREeEzLT8xuDPFlTh4yWOM8o+zdgdTJmTxvqyPFOnbJMoiHQBSssWs5Qivud
 ceMKkjo1fLNf3z9q0QtC0I4cKLEv1bUozlnFWWdIHuNVVYqzopjKvEnGRVElWstddj
 hl0pdDLT9ZN90szggYYCnaFaH01Evvm07KMULuoJuvyj/xlbzgAgT9BJFrWJTH37El
 dNKh4oswqEuVg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Christian Stewart <christian@aperture.us>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Mon, 21 Dec 2026 18:05:59 +0100
Message-ID: <20261221170559.2162681-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfIoBrI2laZLaaJX0FQRZi+S5oQzcNV7Y0zr/qLvKEnYwxtIbz6OGHifcwUKhLG0g0KjLQCjZaEK129IuFD3npI7gETi+C2nDmmfI6CY29RfNEHyDjpMs
 T9iNIgI5ekVU9V5VM8HU0urrlZ7CVYBkW89lhCLqgrPklGVNx1vTHFrpZZz5LvKWHruZVQPDJKDuBpJ47NKJ9VqygqNbrHIm5mIuCO19+MpN196Aldo4JzAS
 rpsS1f1/rBx51VfgXGwk4Cg+i6QcmwfiAX4zJUtARfgIAI0zIpkr6FR878GY9/9u8WIcgHDXYifRseXlSNo+XQ==
Subject: [Buildroot] [PATCH] package/rtl8821cu: fix build with Linux
 6.6.157+ and 6.1.188+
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
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Linux commit 49a78b05d5ca ("USB: core: Use device_driver directly in
struct usb_driver and usb_device_driver"), included since Linux 6.8,
removed drvwrap from struct usb_driver, and it has been backported to
Linux 6.6.157 and 6.1.188. The driver only checks for Linux 6.8, so the
build fails with:

os_dep/linux/usb_intf.c:340:17: error: 'struct usb_driver' has no member
named 'drvwrap'

Add the upstream pending patch that also excludes the 6.6.157+ and
6.1.188+ ranges.

Fixes:
https://autobuild.buildroot.org/results/6c7a2e9374fcb85a01e45625c0e7927ba3fc8c9c

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...57-6.6-series-and-6.1.188-6.1-series.patch | 33 +++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 package/rtl8821cu/0001-Fix-build-on-6.6.157-6.6-series-and-6.1.188-6.1-series.patch

diff --git a/package/rtl8821cu/0001-Fix-build-on-6.6.157-6.6-series-and-6.1.188-6.1-series.patch b/package/rtl8821cu/0001-Fix-build-on-6.6.157-6.6-series-and-6.1.188-6.1-series.patch
new file mode 100644
index 0000000000..05e8937d66
--- /dev/null
+++ b/package/rtl8821cu/0001-Fix-build-on-6.6.157-6.6-series-and-6.1.188-6.1-series.patch
@@ -0,0 +1,33 @@
+From 1f7dd45d3f7189e05f50842baae278bbe938dcf5 Mon Sep 17 00:00:00 2001
+From: Mikhail Novosyolov <m.novosyolov@rosa.ru>
+Date: Mon, 19 Oct 2026 12:48:45 +0300
+Subject: [PATCH] Fix build on 6.6.157+ (6.6 series) and 6.1.188+ (6.1 series)
+
+drvwrap was removed from struct usb_driver in 49a78b05d5ca (6.8) and
+backported to the stable trees as 85c8cb5c0be4 (6.6.157) and 8b7648962d41
+(6.1.188). The 6.8.0 gate therefore misses the tail of those series; earlier
+point releases still have drvwrap and are unaffected. 5.10 and 5.15 were
+checked (through 5.10.272 and 5.15.223) and do not carry the backport.
+
+Assisted-by: Z.AI GLM
+Upstream: https://github.com/morrownr/8821cu-20210916/pull/215
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ os_dep/linux/usb_intf.c | 4 +++-
+ 1 file changed, 3 insertions(+), 1 deletion(-)
+
+diff --git a/os_dep/linux/usb_intf.c b/os_dep/linux/usb_intf.c
+index 2cb028c..33fa4b6 100644
+--- a/os_dep/linux/usb_intf.c
++++ b/os_dep/linux/usb_intf.c
+@@ -336,7 +336,9 @@ struct rtw_usb_drv usb_drv = {
+ 	.usbdrv.reset_resume   = rtw_resume,
+ #endif
+ 
+-#if (LINUX_VERSION_CODE >= KERNEL_VERSION(2, 6, 19)) && (LINUX_VERSION_CODE < KERNEL_VERSION(6, 8, 0))
++#if (LINUX_VERSION_CODE >= KERNEL_VERSION(2, 6, 19)) && (LINUX_VERSION_CODE < KERNEL_VERSION(6, 8, 0)) \
++	&& !(LINUX_VERSION_CODE >= KERNEL_VERSION(6, 1, 188) && LINUX_VERSION_CODE < KERNEL_VERSION(6, 2, 0)) \
++	&& !(LINUX_VERSION_CODE >= KERNEL_VERSION(6, 6, 157) && LINUX_VERSION_CODE < KERNEL_VERSION(6, 7, 0))
+ 	.usbdrv.drvwrap.driver.shutdown = rtw_dev_shutdown,
+ #else
+ 	.usbdrv.driver.shutdown = rtw_dev_shutdown,
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
