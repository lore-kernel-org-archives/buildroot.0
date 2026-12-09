Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 429D1606A336
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 15:00:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=scOrHMLw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=NxtLwJJr
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1CB5181022;
	Wed,  9 Dec 2026 15:00:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sEdCk6ZCXE_B; Wed,  9 Dec 2026 15:00:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CAD2480FB1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796828414;
	b=dTnP8n+w7ctv2nWUpRJlizGnSYlYyldbGyOLjxUHYkYmJP8zR7DZ13oRNL1VaUPd8hSf
	 wL4Oipnv9RVLjsVdQ0ItKTcTgtMVOaXNzJu1omk0DAQ3TzhBFwZBQXoPA7v6HZMz0hMgz
	 AdICou29XwUKqUSpU8I0v0lAnjelMmFPZf6JJYHFH7KPh1I3251XEP7gmdRFovq0A1c1z
	 rkNYSB1YswEbqz7F5fHWYYKH6WXee+0TawabhZt7l/LghMFmlebY2Rit2fui3eEMUZRiy
	 97h0bN7N+A32bIBSxyjDjT82QqmMD08x53SmI3kjjTrxtLalFTuMaJjgD9rjPpxAr1g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796828414;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-Id:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=I0AeCtd/DhlXfBkQyRzoTP6UZ7lmxC8CAFxAJf5jCA4=;
	b=esMep0oECCkNzFgy05GBo89FsyVjXsE2FLCJwImSbOxYznkpZ8vkcLe5O2j8ji7x7o65
	 ve6BMYcOrKKvp8o+AtKIBpsceR7YTRGVqIWiUlb9FxFn5cNViF3hDlaXiJfTUMKD7LyVO
	 EpCgpBroT7SK5HfXi2f8+40/JftyZSU67V4R70EssTcTL0MPqmC+jLkejYZ3rUoW1Tyvm
	 Lg9AqwWtgBwz5+PttORaU7Kh1krpnxAFZyD7fEhqhI0gE6yEKj5xhcP5RkIL2OqoUjmbH
	 j2o9+VoqyVZNS1Aoee0+vgmpt/k5uuYi7kIbnJAIS+430Bl5fPjqvwHx9VPb+V1Zj5Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796828414;
	bh=I0AeCtd/DhlXfBkQyRzoTP6UZ7lmxC8CAFxAJf5jCA4=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=scOrHMLw/YDcm4X+xFEjGd4DtNPPWIYAyKWW0zHhoopkZns28TRIlAuYxRHQntJWe
	 L5yv3zOJzrR+Wuzo0RYCUn4Tw5tu3Sm3P8lQbRvwrz3uST4Lv+wTyp1XpjZN4sWbD5
	 Vwcua8xoTpKD3Cabm9YLdZU+jqEiiiU2DPbhTTWbtznhsT0n73GP/VjNQwOvN8Z/KB
	 x5goTfJfNRnuvzUa0QLElo0Ow6S5Q76yxHZTqDuYkHgyvHx4hmUxQ93ozdRw9LdJLi
	 tWDKQnMFlBM6mO9OGUbex9dNDl2bDCBeiSHjLvvnwRUCue2XC1P9k9rLZEnQQsjXRW
	 11YRWYX+4cz5Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CAD2480FB1;
	Wed,  9 Dec 2026 15:00:14 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0DEA1372
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 15:00:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id F3A3D60877
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 15:00:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KEyfmh7mW39C for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 15:00:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BC35B6085A
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::533"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::533; helo=mail-ed1-x533.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=googlemail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com
 header.a=rsa-sha256 header.s=20260707 header.b=NxtLwJJr
Received: from mail-ed1-x533.google.com (mail-ed1-x533.google.com
 [IPv6:2a00:1450:4864:20::533])
 by smtp3.osuosl.org (Postfix) with ESMTPS id BC35B6085A
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 15:00:11 +0000 (UTC)
Received: by mail-ed1-x533.google.com with SMTP id
 4fb4d7f45d1cf-6bb06dc1fd5so1253106a12.1
 for <buildroot@buildroot.org>; Wed, 09 Dec 2026 07:00:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20260707; t=1796828409; x=1797433209; darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=w0skvmpkun/JFGFw9LUJt3VEjgGjgE8u4JX6axBApNA=;
 b=NxtLwJJrDYFeB+IOKF3/I152pAtqy1uYoe6JLKp7HmlSn3eIObfCLhbN+pulK47koa
 gFPObbYnQ7QNShwztYaZifGm/IToq0HXPrm7Ut0Y/XbRTcyYNMdCcnn9bttB03PVhxBs
 dJL+7+Q0Bv7kcCtyZb7ChgwCY1dTI5rGAwHfV3tm/YcpBP6QvoBJyzMJalf57uuCnOiT
 viR6z2dopkWkYl1GEGYX86GpCZANQmiDpNXAEeD7FzyMJBIXekX7NMGRbyjGq0wXxcVq
 JC+Xn6k2cb+Snj108QLvrffYZ2OL0xaiBZ7CIMM1OxbGc7thXU0PK58PiyxHyiUKPuuq
 6DHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796828409; x=1797433209;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=w0skvmpkun/JFGFw9LUJt3VEjgGjgE8u4JX6axBApNA=;
 b=b6NSdIadEhiOr+q4toauZ0yKWgy9UxBds2D0adw9ZIDKVc83YVpUvCTVPcmNEIU/OV
 Qkgdbx+IHqc6s2D0Uz52mHzUSi8Vha2mlDx1mwBlOT3vmACjbnzNAxLIjZ7Wj+JV8v3e
 c/dmR7NwGYnLW66Vww5wlVdJwVmR+kgPpZ2M0hVV77u2UJZTX4gmAFEHoHI+Qws9dmwq
 K9UPUuNxmugtvCV6n6JU8EDu9M5LpQ+x+wkyejTgvTmBsBEz85KzZp4uq+32n0MsX1py
 lrUBg8VH8OrPJFOvQvOHYgFzGYS1YAowgRD9RcC2hLc91p9HltPMZ68/t8hASTzuu75L
 xniA==
X-Gm-Message-State: AB4q+uHoRaya5chu/dveLzXlQ5rAF7Ald+xfV9acoQTfcO3GLyHqmgbO
 gN8mufeHYil9LCWBh+RZLa5KUjaGqlS7cnhJGpuvCa8Bo4JPLdGLvArbpdDlXQ==
X-Gm-Gg: AZFdTZdvdPSTzHjDBfrnFhgd8rpRjJsaEcJiK2Gio0SCrAhFIdkurPpmNZXsZdwWmwn
 SOkeTMaAtfWdQ+3ckwK+qzEMJqB+c7bOzq5VWLxQkOH1qnlViaRjga+4s13luoG6Wl9OSSWI1hk
 Ck9aukblr2A4I2FLSlPLT7qJ6HblXq5GDD5Qg6YFMvzQt5W0IqnBfK51oPex5vOAPrii1QsVcGq
 1cjCXwtHoFu/uXIdXeVpERhMOVMs3xMfqQmXTbCCsPk+3PlnyZ4xgP4qT4rI1Ck8Uo5wTeaP+k0
 0iAQiG6hYmuvEL1NvxAd1GpAoljwgV3RS05zI8Ut4lLWSHa9DIdMm/9zAoCOSm91vO/BaeIzm29
 hV51W8PVU8PfdXiEyYEgrXFDgky8x/5QSyNxokJ0usgCoDFhFTNtEO7gTe7LzdrZrRAa/ns5qre
 6/pq3Lc1hqTg8Oa3YsFH1YoS7OT9gATqpOT4idiKZwzz0ocW9IcdP+WsAGvhTPwVwvb6rHijTg0
 5TRPG+VmAJ5Qkd/kdFCT1GRjlbZ1m2WTOpuNklMZLwvfp0sIW+yJcmiJ+Ks7fVC7rN+2lXErABl
 36iTMntNhCQiathVGZqX21ZKEg8XXkVkm/EORiKAxUbJC8szdyPcqW8lf75/o7gCghf3Sp1wtIW
 uzah9Cnah
X-Received: by 2002:a05:6402:1f47:b0:6bb:33c1:ccee with SMTP id
 4fb4d7f45d1cf-6be65e1a6a8mr1949244a12.14.1796828408919; 
 Wed, 09 Dec 2026 07:00:08 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6be65e24d18sm784496a12.3.2026.12.09.07.00.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 07:00:08 -0800 (PST)
From: Yegor Yefremov <yegorslists@googlemail.com>
To: buildroot@buildroot.org
Date: Wed,  9 Dec 2026 16:00:07 +0100
Message-Id: <20261209150007.153924-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2] package/libmodbus: bump version to 3.2.0
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Julien Boibessot <julien.boibessot@armadeus.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Julien BOIBESSOT <julien.boibessot@armadeus.com>

https://github.com/stephane/libmodbus/blob/v3.2.0/NEWS.md

libmodbus 3.2.0 adds termios2 support to allow custom baud rates (RTU),
but the TCGETS2/TCSETS2 ioctl constants are not exposed by musl through
<sys/ioctl.h>. Add a patch, submitted upstream, that includes
<asm/ioctls.h> when TCGETS2 is not defined, fixing the build with musl.

musl intentionally doesn't provide termios2 or TCGETS2:
https://www.openwall.com/lists/musl/2024/04/11/5
https://www.openwall.com/lists/musl/2026/02/12/2

Added tarball hash provided by upstream.

Bump requested by Buildroot's autobuilder.

Build tested with test-pkg (6 toolchains : uclibc, glibc, noMMU, musl, static, old glibc).

Signed-off-by: Julien BOIBESSOT <julien.boibessot@armadeus.com>
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
Changes v1 -> v2:
  - replace the patch with the one submitted upstream, which includes
    <asm/ioctls.h> only when TCGETS2 is missing, and add its Upstream:
    tag (suggested by Thomas Petazzoni)
  - mention why musl doesn't provide TCGETS2

 ...ude-asm-ioctls.h-for-TCGETS2-on-musl.patch | 43 +++++++++++++++++++
 package/libmodbus/libmodbus.hash              |  4 +-
 package/libmodbus/libmodbus.mk                |  2 +-
 3 files changed, 46 insertions(+), 3 deletions(-)
 create mode 100644 package/libmodbus/0001-modbus-rtu-include-asm-ioctls.h-for-TCGETS2-on-musl.patch

diff --git a/package/libmodbus/0001-modbus-rtu-include-asm-ioctls.h-for-TCGETS2-on-musl.patch b/package/libmodbus/0001-modbus-rtu-include-asm-ioctls.h-for-TCGETS2-on-musl.patch
new file mode 100644
index 0000000000..abee069198
--- /dev/null
+++ b/package/libmodbus/0001-modbus-rtu-include-asm-ioctls.h-for-TCGETS2-on-musl.patch
@@ -0,0 +1,43 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Yegor Yefremov <yegorslists@googlemail.com>
+Date: Wed, 9 Dec 2026 10:17:06 +0100
+Subject: [PATCH] modbus-rtu: include <asm/ioctls.h> for TCGETS2 on musl
+
+The termios2 support takes struct termios2 from <asm/termbits.h> and
+relies on <sys/ioctl.h> for TCGETS2/TCSETS2. glibc and uClibc-ng get
+them from the kernel's <asm/ioctls.h>, but musl's <sys/ioctl.h> uses
+its own definitions without them, so the build fails:
+
+  modbus-rtu.c:695:23: error: 'TCGETS2' undeclared
+  modbus-rtu.c:911:23: error: 'TCSETS2' undeclared
+
+Include <asm/ioctls.h> when TCGETS2 is missing, so other C libraries
+are unaffected.
+
+Fixes #898
+
+Assisted-by: Claude:claude-opus-5-5
+Upstream: https://github.com/stephane/libmodbus/pull/899
+Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
+---
+ src/modbus-rtu.c | 4 ++++
+ 1 file changed, 4 insertions(+)
+
+diff --git a/src/modbus-rtu.c b/src/modbus-rtu.c
+index 87e0887..58f4974 100644
+--- a/src/modbus-rtu.c
++++ b/src/modbus-rtu.c
+@@ -14,6 +14,10 @@
+ #endif
+ #if defined(HAVE_STRUCT_TERMIOS2)
+ #include <sys/ioctl.h>
++/* musl's <sys/ioctl.h> does not define TCGETS2/TCSETS2 */
++#ifndef TCGETS2
++#include <asm/ioctls.h>
++#endif
+ #endif
+ #include "modbus-private.h"
+ #include <assert.h>
+-- 
+2.34.1
+
diff --git a/package/libmodbus/libmodbus.hash b/package/libmodbus/libmodbus.hash
index ddca835f34..dc5674f308 100644
--- a/package/libmodbus/libmodbus.hash
+++ b/package/libmodbus/libmodbus.hash
@@ -1,4 +1,4 @@
-# From https://github.com/stephane/libmodbus/releases/tag/v3.1.12
-sha256  2f4d4191cd196c1fba131daec03b621db75129d8255c832fc66b259d9fc46e7b  libmodbus-3.1.12.tar.gz
+# From https://github.com/stephane/libmodbus/releases/tag/v3.2.0
+sha256  72239f319b9b8483e3d393c5a60865d734fcff18a8abbb2486e389834a2f6ef1  libmodbus-3.2.0.tar.gz
 # Locally computed
 sha256  dc626520dcd53a22f727af3ee42c770e56c97a64fe3adb063799d8ab032fe551  COPYING.LESSER
diff --git a/package/libmodbus/libmodbus.mk b/package/libmodbus/libmodbus.mk
index 5d20aef35c..36e32fe5d4 100644
--- a/package/libmodbus/libmodbus.mk
+++ b/package/libmodbus/libmodbus.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-LIBMODBUS_VERSION = 3.1.12
+LIBMODBUS_VERSION = 3.2.0
 LIBMODBUS_SITE = https://github.com/stephane/libmodbus/releases/download/v$(LIBMODBUS_VERSION)
 LIBMODBUS_LICENSE = LGPL-2.1+
 LIBMODBUS_LICENSE_FILES = COPYING.LESSER
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
