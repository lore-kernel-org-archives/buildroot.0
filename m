Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAEE2606A337
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 10:15:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=TKSn9ax2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c1X9tRTo
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7EA3640B22;
	Wed, 23 Dec 2026 10:15:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UykLVmO7r3N2; Wed, 23 Dec 2026 10:15:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 486BE40B1E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798020911;
	b=s5H4UHgIfk0F3JpfgJ8eGiDkrniGKy6ooDrvwjWdeE1WrU1tUXBid0wZ3sjruI8jrs0N
	 Of8i5t4yrwLqs6yZYkWlrekSypEcqQbLxdb5SWSUP8bnsv+QRhe+Bez616sBVraiydKEu
	 dfe9pxQ6dZKD1s2C/gfyvHyQGdoCYnW1fopNd0TcFjL52PjzntV4otauMoOWBJVKwkORb
	 NIMCV1z++R+CBeMoWgKWMxQVcvLrtlDFYue/5psJOXJEUsDzfzP9Gun62yNXuYkFusIpD
	 gTZ883aRfuL0LkrrpX2aZUW/cau6XsGuQKdux6iNZtqtN3wTMaI2fA4GHp+ycWBKGYg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798020911;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=k810jvYVsX+wbgnWvdDnoK7d2UGgXaAKyyIqZhGuW/w=;
	b=FvVy1qzj+8uRSbd8cUG51RE6RFWi3Y1TGisgMYVyf1sTAANiC7QEQ2ryfrttUPGULkLO
	 Bc6BVlOevbyB2K69pY/Y5Z/Iqy7g9k7Gsj3wQyVBV0jUM2QgRVjyg62mkjVhnuptnOgzf
	 CObDyyB5Um5o+Ro8BdB8eib/MafXD7qEg+KahUcy32ulV5vgt9OCfz7l2+1MpsW4fb4FM
	 FZ/+m3mUHLcG8lePaLGrx+U3SAvXqSXCsnfvAaI0Z+DTAl/Ham1GEXfs6vMTmll/oiI2m
	 tCAKdebVtGhlxv0Fowk6L9LKyZ4DxZu/7DT9iQoOOWHN74P1r3o5zb08tyac32PTKbw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c1X9tRTo;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798020911;
	bh=k810jvYVsX+wbgnWvdDnoK7d2UGgXaAKyyIqZhGuW/w=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=TKSn9ax2dijTWyaZTNEOkxsjRFRsAYW+/ZPCkqhWeBYRPHk1DWthWpdbHfiB1flRJ
	 RF1fxkngjefzROK8JTnZAdOTkEryKMjgjGzJpmxuvQhJq+IZ6E+hrnmLKswizf7PlO
	 rt/pb9Y4N0GCZTks4Xl6fnrw12MmP+pYh4LR0kOZio0EmMReNgkiId4ipAY26Wv4Up
	 MN0S1BUzg5ikVAT3NXoo5akikNmgTODJWltHKFnckppVUhiMNblIKggMHfO6kmIxNB
	 4MN74BQGA+l4n9q4Xhm+pbD6/wBcgNvRU21SBYeIEWjPiwWFuOWiGbaU1dfBTg3B+B
	 fPwwBLFXK1ANw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 486BE40B1E;
	Wed, 23 Dec 2026 10:15:11 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 559B3105
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 10:15:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9CBA940B1B
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 10:15:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lfUy7jXFgkql for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 10:15:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6581C40B08
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::832"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::832; helo=mail-qt1-x832.google.com;
 envelope-from=pavelboshko@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=c1X9tRTo
Received: from mail-qt1-x832.google.com (mail-qt1-x832.google.com
 [IPv6:2607:f8b0:4864:20::832])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 6581C40B08
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 10:15:06 +0000 (UTC)
Received: by mail-qt1-x832.google.com with SMTP id
 d75a77b69052e-55eafee7931so22545621cf.3
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 02:15:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798020906; x=1798625706; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4hFPfgZnz4i28CtAJTc5XkG3eaIoH69Wa2jZs/fHAKI=;
 b=c1X9tRTo06qLpUQ9ofvfBYJ1e3dGfgit/lp6Qmsxejt9mNQGH2O+nGJygrEPdVK/76
 IHPEG/ThfsUV8rxwAaEMmhYbgKqWN68juXOjDzNDbQcnsd1qDFd9mRx594bjoDCiBuyQ
 3VpJtiuijw2+cV5CWpa/8NjcVZ6cuXaPXBAafrnLq+kZRgbHm8RvUgnDvEXfcuxkCJDQ
 OHR6diTS8LWDiPIKBidB7qo8V/gZOk5CVz/SClPP4lrHFKeMorfCbiLUo5Q7kGrzuKE3
 5zwsYG19Mvdz3ka/m4UsggIt39xLuyMzpxpaEDIClm4jeGUviUxVfOIpcwz8ghmQYJpI
 710Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798020906; x=1798625706;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=4hFPfgZnz4i28CtAJTc5XkG3eaIoH69Wa2jZs/fHAKI=;
 b=RZo1K0LhZ2LJPeaRTYAIYMZGlnG54kHFZAUp+oDWwkJyCYSI0raLDqmbHtO6Mq8dft
 NdSfQTGRsMa8b9KjsXrl6A1zjT+jFA15pXPfle+MvvT/wyLsjNEZ6JsSAeM8l6Kx4lUu
 0yazFK1VSMLudbgU4r4Izj7Y4eW3bfdY/Q6Qy369y7oABqKZiqoXjHdK6Dm5g0YhlPYE
 Ad9W3XDqEY6AmjUQlGbqgzKwY1SaX7z8+BsSq3ZXmnwqxfrc8rOocRZOUfSLFAWV/Vsz
 QmXj0dl5LgYXSB0t7rDOERgQXkPiKkG3UNtUgxYijcN5h+grY32PSDgT9U8U9Q2C14sF
 kI0Q==
X-Gm-Message-State: AB4q+uHLC+LH+LbToNpp/QX3h0IU3LkBx//dZ83co8jslFKF4lrTAD/1
 pUq4LWNa+zq1JFMOHmHtI3pWQpuDW6GskIAU6s2lQshaYV3DMgEAWd3XQH2Q7CIG
X-Gm-Gg: AZFdTZdU4BQsEAP9InYJrDIpeKuzuXAnQtk16w3lgMI+S+1IVl2GnYJyvvRV/vMR0oU
 OEJSOK87BtL00LwxKQgvzblbmI75INZUm19NnEIGPCxidnW9GHAZBznLNoKv3YdIz2ud2CAp20J
 d2Pp4KuQPc0a70XiWcdNTwymUrBypkgPzJpcHn9Nqkil7P9SPpCe0TI/IjG5ZYw3B/z7xNIqBbz
 uX/D7mAI1N6cKvbV2y4btELvyH6a/6vujbFqmvnPLS2y9uaBpfIZ+hY9Up1rASvL1KeYqsnBl0+
 W+4IEKklaI9bkuieHgKi4nTfuNu5qRexZGO7lDg4+A1aD28og6nGNqLClQOX+hQz5pWURSjIoLe
 pu5Hbtwl59ke+kInvrlCm73qFXyLazplrZqHnq6/Frq/Nu5ZXDPcDfHR8QehlItim7bdOPyxiRV
 4zL/NDKgsIe+uE2MQy8f2wOqb6K1US0btWDkRrfEeCaHpNFX57qizz2url98k8Q63i5j3OrIlCv
 Jm1gCKopOxcX73mptNlkV+Stx5bPsb0g+7TxU3k68mWCEmhmNJEdjWx7tOh1JRdb+VR+aJ6qHqN
 IZPoVLeOvYi+BZRf3KjXHT4ROGwdAMwkXBDaSosnI1QcMQmj3TlPtXQrNA2WVDZuFIjSAYZTszX
 3Kziu18lgTvg=
X-Received: by 2002:a05:622a:1391:b0:560:8297:1845 with SMTP id
 d75a77b69052e-5608f503332mr97159841cf.63.1798020905721; 
 Wed, 23 Dec 2026 02:15:05 -0800 (PST)
Received: from sdnb-mac-00314 ([208.69.79.127])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-5606a63cc66sm115999001cf.8.2026.12.23.02.15.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 02:15:05 -0800 (PST)
From: Pavel Bozhko <pavelboshko@gmail.com>
To: buildroot@buildroot.org
Date: Wed, 23 Dec 2026 13:14:45 +0300
Message-ID: <20261223101445.87611-1-pavelboshko@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261209081431.10540-1-pavelboshko@gmail.com>
References: <20261209081431.10540-1-pavelboshko@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2] package/cpcd: new package
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Pavel Bozhko <pavelboshko@gmail.com>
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

CPCd is the Silicon Labs co-processor communication daemon. It lets
several protocol stacks share one UART, SPI or SDIO link to a
secondary processor, and installs the cpcd daemon together with
libcpc.

Signed-off-by: Pavel Bozhko <pavelboshko@gmail.com>
---
Changes v1 -> v2 (suggested by Yegor Yefremov):
 - add a patch dropping the hard-coded -fstack-protector-strong in
   CMakeLists.txt, fixing link failures (__stack_chk_fail,
   __stack_chk_fail_local) and letting BR2_SSP_* apply
 - make mbedtls optional instead of select'ing it, driving the upstream
   ENABLE_ENCRYPTION option accordingly (fixes build against mbedtls 4.x)
 - move the shared-library / missing ARCHIVE comment next to the
   !BR2_STATIC_LIBS dependency in Config.in
---
 DEVELOPERS                                    |  3 ++
 package/Config.in                             |  1 +
 ...do-not-force-fstack-protector-strong.patch | 34 +++++++++++++++++++
 package/cpcd/Config.in                        | 17 ++++++++++
 package/cpcd/cpcd.hash                        |  3 ++
 package/cpcd/cpcd.mk                          | 25 ++++++++++++++
 6 files changed, 83 insertions(+)
 create mode 100644 package/cpcd/0001-cmake-do-not-force-fstack-protector-strong.patch
 create mode 100644 package/cpcd/Config.in
 create mode 100644 package/cpcd/cpcd.hash
 create mode 100644 package/cpcd/cpcd.mk

diff --git a/DEVELOPERS b/DEVELOPERS
index 4dad46012e..725eb4d88a 100644
--- a/DEVELOPERS
+++ b/DEVELOPERS
@@ -2723,6 +2723,9 @@ F:	package/umtprd/
 N:	Paul Elder <paul.elder@ideasonboard.com>
 F:	package/raw2rgbpnm/
 
+N:	Pavel Bozhko <pavelboshko@gmail.com>
+F:	package/cpcd/
+
 N:	Pedro Aguilar <paguilar@paguilar.org>
 F:	package/bdwgc/
 F:	package/guile/
diff --git a/package/Config.in b/package/Config.in
index 143b0f318f..1c4c4dcc59 100644
--- a/package/Config.in
+++ b/package/Config.in
@@ -480,6 +480,7 @@ endmenu
 	source "package/cbootimage/Config.in"
 	source "package/cc-tool/Config.in"
 	source "package/cdrkit/Config.in"
+	source "package/cpcd/Config.in"
 	source "package/cpuburn-arm/Config.in"
 	source "package/crucible/Config.in"
 	source "package/cryptsetup/Config.in"
diff --git a/package/cpcd/0001-cmake-do-not-force-fstack-protector-strong.patch b/package/cpcd/0001-cmake-do-not-force-fstack-protector-strong.patch
new file mode 100644
index 0000000000..68b20f57ec
--- /dev/null
+++ b/package/cpcd/0001-cmake-do-not-force-fstack-protector-strong.patch
@@ -0,0 +1,34 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Pavel Bozhko <pavelboshko@gmail.com>
+Date: Mon, 22 Dec 2026 16:00:00 +0300
+Subject: [PATCH] cmake: do not force -fstack-protector-strong
+
+The build unconditionally appends -fstack-protector-strong to the
+compiler flags. On toolchains whose C library does not provide the
+stack-smashing protection helpers this leads to link failures with
+undefined references to __stack_chk_fail and __stack_chk_fail_local.
+
+Drop the hard-coded flag so that the stack-protector policy is left to
+the build environment (in Buildroot this is controlled by the BR2_SSP_*
+options).
+
+Upstream: https://github.com/SiliconLabsSoftware/cpc-daemon
+
+Signed-off-by: Pavel Bozhko <pavelboshko@gmail.com>
+---
+ CMakeLists.txt | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 26a7b2b..28519df 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -72,7 +72,7 @@ endif()
+
+ ###
+
+-add_compile_options(-fno-omit-frame-pointer -fstack-protector-strong)
++add_compile_options(-fno-omit-frame-pointer)
+ if(TARGET LTTng::UST)
+   link_libraries(LTTng::UST)
+ endif()
diff --git a/package/cpcd/Config.in b/package/cpcd/Config.in
new file mode 100644
index 0000000000..49cc83052a
--- /dev/null
+++ b/package/cpcd/Config.in
@@ -0,0 +1,17 @@
+config BR2_PACKAGE_CPCD
+	bool "cpcd"
+	depends on BR2_TOOLCHAIN_HAS_THREADS
+	depends on BR2_TOOLCHAIN_HEADERS_AT_LEAST_4_8 # linux/gpio.h
+	# libcpc is installed as a shared library: the upstream install()
+	# rule has no ARCHIVE destination.
+	depends on !BR2_STATIC_LIBS
+	help
+	  Co-Processor Communication Daemon (CPCd) lets several
+	  protocol stacks share one physical link (UART, SPI or
+	  SDIO) to a Silicon Labs secondary processor.
+
+	  https://github.com/SiliconLabsSoftware/cpc-daemon
+
+comment "cpcd needs a toolchain w/ threads, headers >= 4.8, dynamic library"
+	depends on !BR2_TOOLCHAIN_HAS_THREADS || \
+		!BR2_TOOLCHAIN_HEADERS_AT_LEAST_4_8 || BR2_STATIC_LIBS
diff --git a/package/cpcd/cpcd.hash b/package/cpcd/cpcd.hash
new file mode 100644
index 0000000000..acf1d63e6b
--- /dev/null
+++ b/package/cpcd/cpcd.hash
@@ -0,0 +1,3 @@
+# Locally calculated
+sha256  70bb3be6a7e05a447d0827813b238905de3f639547a9a3b2f82be9dd01c29129  cpcd-4.9.1.tar.gz
+sha256  09e876c51563cc0a8c046ad468aeb7c2950a2e63c67466980c6fae3acbd131e8  LICENSE
diff --git a/package/cpcd/cpcd.mk b/package/cpcd/cpcd.mk
new file mode 100644
index 0000000000..abd9353e4c
--- /dev/null
+++ b/package/cpcd/cpcd.mk
@@ -0,0 +1,25 @@
+################################################################################
+#
+# cpcd
+#
+################################################################################
+
+CPCD_VERSION = 4.9.1
+CPCD_SITE = $(call github,SiliconLabsSoftware,cpc-daemon,v$(CPCD_VERSION))
+CPCD_LICENSE = Silicon Labs Master Software License Agreement (MSLA)
+CPCD_LICENSE_FILES = LICENSE
+CPCD_INSTALL_STAGING = YES
+
+ifeq ($(BR2_PACKAGE_MBEDTLS),y)
+CPCD_DEPENDENCIES += mbedtls
+CPCD_CONF_OPTS += -DENABLE_ENCRYPTION=ON
+else
+CPCD_CONF_OPTS += -DENABLE_ENCRYPTION=OFF
+endif
+
+define CPCD_INSTALL_INIT_SYSTEMD
+	$(INSTALL) -D -m 0644 $(@D)/cpcd.service \
+		$(TARGET_DIR)/usr/lib/systemd/system/cpcd.service
+endef
+
+$(eval $(cmake-package))
-- 
2.50.1 (Apple Git-155)

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
