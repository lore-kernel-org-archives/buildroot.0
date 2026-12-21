Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39773606A31A
	for <buildroot@archiver.kernel.org>; Mon, 21 Dec 2026 10:52:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=GC2zzaha;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=bis.org.pl header.i=@bis.org.pl header.a=rsa-sha256 header.s=g header.b=MY+fwiqH
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 093C680C2D;
	Mon, 21 Dec 2026 10:52:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2x7YtRl9cjNp; Mon, 21 Dec 2026 10:52:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org EB8AB80C38
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797850376;
	b=c32jnprkDNiStbcnS/YbVdEkopv3u8RVQnu+SKW9ixzMPWJ5XnjGYzGpwLSthgec3fbR
	 9FMFVhlqaiMrA2nFAzgrOmf2+hyszGcLC5r01DrUSBH+HLC2CxjFNKF3ke7i2TEx3EaVv
	 IWTKRprqAINR1l5+so/vZyFeo+tKfw1EooE9nTTDXDGxznsjvzQuJxS/49aNioRG3+lBG
	 MUPpfkB1TwhxKRqQsdg3tvjyaGL/2Ne4F2vjwGE+gMo/7VUe/aLBKBvZQY1ELc9Nj/xq3
	 7mvsmZvTjJEE5DLx6Kl7BTZ5euVNcctImdlgZwZEE9kksfdsWznm8UAIIEMCdRmKVRQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797850376;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=nZvZNApNyMiPiPnnGiQk2Um4jF/++IFk6VglDL0GkHI=;
	b=oOLCkUCCRzAaBtTmJ/9guTkxxY44TTAbzIpXjMc3J1Yvf/xRPbd38BUEd5yBaCSj8PVb
	 5QJ22GKIsZ/TOBIc8Shqsmab133LlqvOdezWeLdvJ9jIxhJokcLGAWvUll98WszzlAqS2
	 XWi0zp3SCi22x1KGlzwAK53T/v36wZ6J+j7Qt6rL8fSUx+M834Sny1ITyWTA0i7UzI5GZ
	 hZwTVzAWHLFfSUAPjfThHJ9LVxa8bSz53neEFBCYWNhlF68T2JtLWT8yZTzWdhBtXjine
	 pOgRS+LH6L+4YgF6f24zVjw/9WQ5k8c1OtuHUe2qBwcPwqFYwnaDpwGNba51YBp74yg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=bis.org.pl;
	dkim=pass header.d=bis.org.pl header.i=@bis.org.pl header.a=rsa-sha256 header.s=g header.b=MY+fwiqH;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797850376;
	bh=nZvZNApNyMiPiPnnGiQk2Um4jF/++IFk6VglDL0GkHI=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=GC2zzahabpEgFFHYgicTDdGZDyz6W9Wbw4cgJNZzVE6wpOVbwoY2lh5yK908oJlgv
	 vvoH1sN513a2juXcx4i0IoVt5+UwhGbSy9q7JfHjLp0AcdaJ/UF/nsO0cqD2s+5+2/
	 it9JJSFh6LS1+hK2NwutjMtaLOa9vNfVqTRFfEI4QvIuVh/wN8/sKzZCii9WrIUP5b
	 DgLDP5BNZ8zLFpV18rCqHo9ZQFt8nOiU+HyitcUvMOT6CVGlBrQZ/b1D20FMhMjgmI
	 v7IYmLROv5scOEZ2mHLeBiqsPz5HJCiohFuccjfn/T7somHjUlGme4ixgqjdeY++cp
	 xTuDnJa3MbJng==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id EB8AB80C38;
	Mon, 21 Dec 2026 10:52:55 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 43699105
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 10:52:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2969780C38
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 10:52:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ugfowu7O9yu5 for <buildroot@buildroot.org>;
 Mon, 21 Dec 2026 10:52:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 832CD80C2D
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::330"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::330; helo=mail-wm1-x330.google.com;
 envelope-from=marcin@bis.org.pl; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=bis.org.pl
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=bis.org.pl header.i=@bis.org.pl header.a=rsa-sha256
 header.s=g header.b=MY+fwiqH
Received: from mail-wm1-x330.google.com (mail-wm1-x330.google.com
 [IPv6:2a00:1450:4864:20::330])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 832CD80C2D
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 10:52:51 +0000 (UTC)
Received: by mail-wm1-x330.google.com with SMTP id
 5b1f17b1804b1-4bd92ae9808so31103695e9.0
 for <buildroot@buildroot.org>; Mon, 21 Dec 2026 02:52:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=bis.org.pl; s=g; t=1797850370; x=1798455170; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=lF3xDtlruu+DMhPGONNDKvgIo2ANsazZcJKmEE62Zu4=;
 b=MY+fwiqHeEwUWQKDhYIMMQA8EdArkw8PjNdRfd2e2ShL8Gyz6DHH74LGL8dAMhEpMy
 A4MRnN5F5yuF8Xhgb6P2TwMzk+xIhOC8VpNGsC+EzZEXL5V8s0zvBt2Xa/YF9cFLFOCy
 EwrAEVwDqovEdySv2JRgJw0Gd/TJHGEvuXt2ZIaX5YP4pzdglFgvdeAN6b5ibqo3/xWG
 aPCHWhWEYQAT7EGsxXGC/PVWZ4QDw8ARFVJ35PpTNvrY7h6mumF284oYDxhB6CoW5ebW
 nc3DjIbjXWcMNmu02B70pkJOu9AkwVaWP7VG38d7GYYEzUEkXQUlvTocqwhLlV7pQNmK
 jfeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797850370; x=1798455170;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lF3xDtlruu+DMhPGONNDKvgIo2ANsazZcJKmEE62Zu4=;
 b=kLJlW58gHzhy/t6C8FVO7FEkgCwwl5D8ha6RsvNXfWUwwtf2JEzfleCpCcTrKY/GO0
 zYvcy4YNhrgOD3rwfMNUzxhGFqnV5PKKpFM3Ne70DEMUoI1IxoyKBSwvWyZdztQAQRL9
 acQW5gIAd7PA2jqmAlrT6JFHYyMsHiv69ioVqO7FAixWFFuvaLsoZVlWeVnUiL5jzGr6
 zuqlsIlDrS25XJu/9/d1jFH6XIS/HqIBnY5ue2UjJKnhL6fOhjfaPGuNg9LfI1nq6AwK
 irV9ac6fGjOIwVvEAh0fLCHoWlapJMEQlFLPHFmR5qYwVDzPMvktjAGPhuCQ7Yfk8yX0
 RDJQ==
X-Gm-Message-State: AB4q+uHLmXSXbVQRrVp5yIxcXLTnn8CjLFl32rgjl6y0vxW8zwuRQmUO
 m0aWXU/ykTwthD87AASXYJT7IH+b4aECgzXn7mV5Wm2GsjjtJ3gws0gQIeodZym1o7asYDsa7rg
 ocetOqg==
X-Gm-Gg: AZFdTZf2STm9A8cK9tGalVno92ruIAWvaYgBrOU9+XQx3DBcfaXayURtQZlLEegymuJ
 zI98z7yPF5EkgiuYBxnOd3EU1D1n4MC3RfozEM6bojC5tCbtwueQonmLScOscMGTennwtA7WNrh
 mDq35dOW5Mvm6PWuw4n5TsMdCJN29MA1obKNmcV8/3/bYPG1WLMt3tAjR+tTXAiv9SzK3f+BXrc
 rFkG7teFsha4Hg0wjh/NJjpPP9wGUzGE2YV04gLy42Ai0YKe2iN80x9BK3cRDfW/j+GWVXa60Hr
 tnHGY8jDEBA9JsnE5//XXAalx98SpHYM3xyGgjat+92YlAWt+uEIkdb3rWbjZZdAchaWm6RC0mp
 ZANMEuD2LlUTK3XvHmLWmulTnjskkMjGck0e0ygwNJpxLVjyPoGAozeebgf1DHE7XxkBrVFm9Qz
 1oeABH7rzffIO+PZyLP93HYdC8WbkYrQUP2P8RHFMwQOccJk/6fLeF/k36shWZ+TIMBudTF3HRn
 WSYZSQNL49BiF3jjpvsXFoy5bfSxnTwlcHrbgR0WSji3z72pPgbY5VZ/Onj3SjJn8wiXYXmXojf
 QrQrECaPWt1y30ZJSLm/CqNkExvbVtCZ38gcg1UoZAlACxRrsg==
X-Received: by 2002:a05:600c:1d01:b0:4bd:b9c9:557 with SMTP id
 5b1f17b1804b1-4bdb9c90922mr64657675e9.23.1797850369704; 
 Mon, 21 Dec 2026 02:52:49 -0800 (PST)
Received: from mbtp.lan (nat.piap.pl. [195.187.100.13])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdcc57fe06sm1117075e9.1.2026.12.21.02.52.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 02:52:49 -0800 (PST)
From: Marcin Bis <marcin@bis.org.pl>
To: buildroot@buildroot.org
Cc: Grzegorz Blach <grzegorz@blach.pl>,
	Marcin Bis <marcin@bis.org.pl>
Date: Mon, 21 Dec 2026 11:52:46 +0100
Message-ID: <20261221105246.942970-1-marcin@bis.org.pl>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 1/1] package/bluez5_utils{,
 -headers}: bump to version 5.88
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

Notable changes in 5.88:
- Remove deprecated gatttool utility
- Add Channel Sounding (CS) support to bluetoothctl
- Fix out-of-bounds read in btmon (CVE-2026-105460)
- Line-buffer stdout in mpris-proxy
- Expose LE connection parameters and stabilize bearer interfaces

ChangeLog:
https://git.kernel.org/pub/scm/bluetooth/bluez.git/tree/ChangeLog?h=5.88

Signed-off-by: Marcin Bis <marcin@bis.org.pl>
---
 Config.in.legacy                                     |  7 ++-----
 package/bluez5_utils-headers/bluez5_utils-headers.mk |  2 +-
 package/bluez5_utils/Config.in                       |  8 ++------
 package/bluez5_utils/bluez5_utils.hash               |  2 +-
 package/bluez5_utils/bluez5_utils.mk                 | 11 +----------
 5 files changed, 7 insertions(+), 23 deletions(-)

diff --git a/Config.in.legacy b/Config.in.legacy
index d3182328b0..5cf3587211 100644
--- a/Config.in.legacy
+++ b/Config.in.legacy
@@ -6181,12 +6181,9 @@ config BR2_PACKAGE_NODEJS_MODULES_EXPRESS
 
 config BR2_PACKAGE_BLUEZ5_UTILS_GATTTOOL
 	bool "bluez5_utils gatttool install option removed"
-	select BR2_PACKAGE_BLUEZ5_UTILS_DEPRECATED
+	select BR2_LEGACY
 	help
-	  The option to install gatttool specifically has been removed.
-	  Since version 5.44 gatttool is in the list of deprecated
-	  tools. The option to build and install deprecated tools has
-	  been automatically enabled.
+	  The gattool was removed in bluez5_utils 5.88.
 
 config BR2_PACKAGE_OPENOCD_FT2XXX
 	bool "openocd ft2232 support has been removed"
diff --git a/package/bluez5_utils-headers/bluez5_utils-headers.mk b/package/bluez5_utils-headers/bluez5_utils-headers.mk
index c4b230f367..32a1809aad 100644
--- a/package/bluez5_utils-headers/bluez5_utils-headers.mk
+++ b/package/bluez5_utils-headers/bluez5_utils-headers.mk
@@ -5,7 +5,7 @@
 ################################################################################
 
 # Keep the version and patches in sync with bluez5_utils
-BLUEZ5_UTILS_HEADERS_VERSION = 5.87
+BLUEZ5_UTILS_HEADERS_VERSION = 5.88
 BLUEZ5_UTILS_HEADERS_SOURCE = bluez-$(BLUEZ5_UTILS_VERSION).tar.xz
 BLUEZ5_UTILS_HEADERS_SITE = $(BR2_KERNEL_MIRROR)/linux/bluetooth
 BLUEZ5_UTILS_HEADERS_DL_SUBDIR = bluez5_utils
diff --git a/package/bluez5_utils/Config.in b/package/bluez5_utils/Config.in
index 58c6213364..5e6aeecc62 100644
--- a/package/bluez5_utils/Config.in
+++ b/package/bluez5_utils/Config.in
@@ -50,16 +50,12 @@ config BR2_PACKAGE_BLUEZ5_UTILS_TOOLS
 
 config BR2_PACKAGE_BLUEZ5_UTILS_DEPRECATED
 	bool "install deprecated tools"
-	depends on BR2_PACKAGE_BLUEZ5_UTILS_CLIENT || BR2_PACKAGE_BLUEZ5_UTILS_TOOLS
+	depends on BR2_PACKAGE_BLUEZ5_UTILS_TOOLS
 	help
-	  Build deprecated tools.
-
-	  When "build tools" is selected these tools are installed:
+	  Build and install deprecated tools:
 	  hciattach, hciconfig, hcitool, hcidump, rfcomm, sdptool,
 	  ciptool.
 
-	  When CLI client is enabled "gatttool" is installed.
-
 config BR2_PACKAGE_BLUEZ5_UTILS_EXPERIMENTAL
 	bool "build experimental tools"
 	help
diff --git a/package/bluez5_utils/bluez5_utils.hash b/package/bluez5_utils/bluez5_utils.hash
index ca00a01207..efd3104c2c 100644
--- a/package/bluez5_utils/bluez5_utils.hash
+++ b/package/bluez5_utils/bluez5_utils.hash
@@ -1,5 +1,5 @@
 # From https://www.kernel.org/pub/linux/bluetooth/sha256sums.asc:
-sha256  26bdcf2cebd7310c6f598850606b037ef0c515fe6608ebc54d22c50c4c32b35f  bluez-5.87.tar.xz
+sha256  6952c39eb5f8b0ee712cc50ab3bcff03be17c410dd97ca640f4849d9a1653ba3  bluez-5.88.tar.xz
 # Locally computed
 sha256  b499eddebda05a8859e32b820a64577d91f1de2b52efa2a1575a2cb4000bc259  COPYING
 sha256  ec60b993835e2c6b79e6d9226345f4e614e686eb57dc13b6420c15a33a8996e5  COPYING.LIB
diff --git a/package/bluez5_utils/bluez5_utils.mk b/package/bluez5_utils/bluez5_utils.mk
index 0d86fd1dcd..06a6783d48 100644
--- a/package/bluez5_utils/bluez5_utils.mk
+++ b/package/bluez5_utils/bluez5_utils.mk
@@ -5,7 +5,7 @@
 ################################################################################
 
 # Keep the version and patches in sync with bluez5_utils-headers
-BLUEZ5_UTILS_VERSION = 5.87
+BLUEZ5_UTILS_VERSION = 5.88
 BLUEZ5_UTILS_SOURCE = bluez-$(BLUEZ5_UTILS_VERSION).tar.xz
 BLUEZ5_UTILS_SITE = $(BR2_KERNEL_MIRROR)/linux/bluetooth
 BLUEZ5_UTILS_INSTALL_STAGING = YES
@@ -138,15 +138,6 @@ BLUEZ5_UTILS_CONF_OPTS += --disable-sixaxis
 endif
 
 ifeq ($(BR2_PACKAGE_BLUEZ5_UTILS_DEPRECATED),y)
-# install gatttool (For some reason upstream choose not to do it by default)
-# gattool depends on the client for readline
-ifeq ($(BR2_PACKAGE_BLUEZ5_UTILS_CLIENT),y)
-define BLUEZ5_UTILS_INSTALL_GATTTOOL
-	$(INSTALL) -D -m 0755 $(@D)/attrib/gatttool $(TARGET_DIR)/usr/bin/gatttool
-endef
-BLUEZ5_UTILS_POST_INSTALL_TARGET_HOOKS += BLUEZ5_UTILS_INSTALL_GATTTOOL
-endif
-
 # hciattach_bcm43xx defines default firmware path in `/etc/firmware`, but
 # Broadcom firmware blobs are usually located in `/lib/firmware`.
 BLUEZ5_UTILS_CONF_ENV += \
-- 
2.43.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
