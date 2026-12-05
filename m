Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F6FA606A322
	for <buildroot@archiver.kernel.org>; Sat,  5 Dec 2026 09:17:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=p1wSsYp1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=Aq16NafK
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 785FA60661;
	Sat,  5 Dec 2026 09:17:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nTCFTwD0Gy86; Sat,  5 Dec 2026 09:17:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1DE4060665
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796462246;
	b=hbcAKaEf09AYjc98Vw3PaU/AI9Z3l9jpJuCuR2WjJzs7hc/GJfcdJlKvKLy7lT1vP4AK
	 IkUwbs05xaoW8BryI3n8VF9AuYTVGE8Ky1A5mPnVPdolMQUR3Z4p8d5MQYr+Dr8JUuIoj
	 bIxWi/12UfFBO9krSa+sIo98wIldsaHHyJ1EK+t50K+SoCuCEUUPqsqm9FbPGW+Bx6Oib
	 xElmlfYMvJnr5yiY6/QfIhLeGixlT1equJ4zIchvXh1wmL8Sia0Ipo8qbn+yTlh6y99Sh
	 fSeHL0HGkKwZIlpjTwUSGo5br+o4Q1+VKVoRcHRVkhPAWAl/dzcneceX4tnyBtYAXDw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796462246;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Cc:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=LlChbtiMp6XvyjSnJ6N5eUTUWtqlByxEHgQNTmCUGRg=;
	b=LTgip23DmDSglIvHSbP9Qroe51ePtwQJciomLjTaT3hOy3yP9mLslQX6JUSRtphEQ9+o
	 J4EzGqynT3iPnLVZyFczIPvdKIXrmod22p2zf7WcqWD/h6yglaIno/g5l1hAjyaqJk5X5
	 /yi1LOUj3UU30XAX00Mv98jJUUz7W0ZIoKMK5644QXFnccqIugF5TR1Dr634gzUnmqsDX
	 XPMZPtAQ8eLiJKeLqkoPCHJnaM0zMd4845FtzBapL35a8LGJzZk0AfNX7kZPpMfJBxC2Y
	 uF6uHX15xhrIypn7jnSj9vZ6wmN97XeUo8UID+UtUBBj5Kf7xM32Bw+x6ihcFWzpJYA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796462246;
	bh=LlChbtiMp6XvyjSnJ6N5eUTUWtqlByxEHgQNTmCUGRg=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=p1wSsYp1pZnMNF7iB6ARbw7SHMmGzr4hPs6mfb7BzcU2fOoVDQFyUaLzofTdi095E
	 pi2L7qltx3UAtY3lEexOATuw02x0yIcnG1QPjvo5FpjOkAW1JYiDL62ozcVI7So/o/
	 l37cTVFd2JZHqhMEEtUBDKPfuJPXGbLzY9F7gQw63cc8aIijKRTdsiX4iaxl76spQE
	 zAHIbI2C3Bz5duLQYds9220Gl+63VgbR3VS9AQTf6PpQbvlydU5awVM6bP9Mcxpr92
	 HVBvaHcuxU4z5TUHsjI/Vn9H1FpSy6gn2AM/tlnEZATZAfSFcTycyr8gDdGbg8qJxv
	 5krzjLAqY14ag==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1DE4060665;
	Sat,  5 Dec 2026 09:17:26 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 063DE158
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 09:17:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 00B6E40D90
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 09:17:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id umPcD9nweYfX for <buildroot@buildroot.org>;
 Sat,  5 Dec 2026 09:17:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EF1A740AC2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256
 header.s=kas202611250045 header.b=Aq16NafK
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp4.osuosl.org (Postfix) with ESMTPS id EF1A740AC2
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 09:17:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1796462240;
 bh=i02W1QQpR8B1hH+W9MLj9GYEpx5crrSNSOQ4qgi9/ak=;
 h=From:To:Cc:Subject:Date:From;
 b=Aq16NafKzf6C2VjTrbLUbaCM+OYfU2d+nPTbz983j2mW06JhC2KvTuZfpS+BnUIpe
 8yN0Jy87dOzM66mKPngky9hJS8wxO+uXzJlhiGd7sW1N2jjxAseu/9T7z8WEWwnGLO
 R1Vujj/TDSpsgf2dVPaZsf56HI+f1GNysYfUgPHZnTM7L+JIksoZ16Pv1GjmKF4uTr
 UEE8U6ojqlebusyGT2WvYwV47M7dH/KIczb01XFIwFmDFPyDYCff+ht7KGVBMRc5yH
 GqmSvdTGV6fITg9ZVe4QmC5F9BOlKur4GP/E+LdHteCJvZ8K0emSazOotLBmd+CEEk
 6b5PqfIy0phmQ==
X-KAS-Sym: v3:f51bdf72230551df:g2jM7hdByDYPaNm3hOpFkHRCbLoLo98GvV31sHmfHG3iP
 nS3sP1MYwRHbXkNxk6RSHSYXIiVByttc/tAoJ9DjWmHamfGHBOdAesTTgnUrBo9XU36JQgaO5mM
 Xf1zy+gwaXpPpEe76nWv+1DQgK0OO1h1RNjiOSE7VbR3Bj5GIbk/fJk5kG59Ctt5A7gANTgXSlE
 ywCpCuAbjWF7/4P0MXMXNwOiwY+UvB6xQnW6UJk9q06x9W+agC8sljPkjYBVhzXTtnbzmSwfC8F
 SEnq5+yhNL2mDUP7lwKj9MlzzGtfRmxY5VMWZtXqefPHXjcovcb2mCPuHmbR8TmGoCz4wzxw==:
 PYV2WA0QRSUpKqijifmOSmgLzTAARRvWa/0KogqnyNlGU49V5EVdgjKgYIZMirQtdJLdSUCDhsd
 qDH7W5W2KxTf7cQoYgYRL0UrjGQl0L4U6fI+WxAL4S+Mc/lo2m/7tZaM44XEOzoV6LNRr6uY5rm
 icRDS0W5FtVpidW7yLowjzSqTClGfl43G5ov5xqAXCQzwNarJbz2IjPfQvo+ADrGrS9esVosWer
 0QgzFhVYuOTCa9Pzr6Q9iJ031Vio56iDR6dE9jJOtTRjodiXd/qhzWiJ/zz39Cdz1T0BfevV+LT
 AOUlT1Py0sE2lKKF05uYvpreJHkzdVTmvbCSsvyEGg7PPHgsb8k7CSkj9be/KXQVWJnV3bJleNb
 LjPnbcQA0fp0fT66n5+CN0J9zIppGX8XJtbTITiPiXGQhjIQXt0DwHm71W3gFcQY+r91ZQeJnBO
 ymiMo/ztFXF0XuC0QbNqZf8xePeX08cuSb4XiiM88oy0wd7/3SAygsWFh130g5xN4de+NfX3h+S
 8xPHDNhREOhmCroo7/MWRvEoSDVtIKUSc3E4SLQcrNIxFE1dPlRy0ssXOVXvp+KSNu/qHKf/ZTA
 R6ZUNZJhPDURANrm/EV5FckPmszsXbWpM7KxkvCILA==
Received: from fli4l.lan.fli4l (p54a1b636.dip0.t-ipconnect.de [84.161.182.54])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id D5696A4C53AD;
 Sat,  5 Dec 2026 10:17:19 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:57398)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.3)
 (envelope-from <bernd@kuhls.net>) id 1xZltP-000000003yU-0anr;
 Sat, 05 Dec 2026 09:17:19 +0000
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Cc: Eric Le Bihan <eric.le.bihan.dev@free.fr>
Date: Sat,  5 Dec 2026 10:17:18 +0100
Message-ID: <20261205091719.26486-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: --
Subject: [Buildroot] [PATCH 1/2] package/libopenh264: switch to meson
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

Meson support is available since version 1.8.0, added in 2018:
https://github.com/cisco/openh264/commit/bb896dbb268b32c060480d25722c5f0c3f08e9ba

Added patch to add mips arch to meson build system, in contrast to the
previously used build system the meson files lacked mips support.

Meson needs host-nasm also for i386:
https://github.com/cisco/openh264/blob/v2.7.0/meson.build#L151

Fixes build error:

/builds/bkuhls/buildroot/br-test-pkg/bootlin-x86-i686-musl/host/opt/ext-toolchain/bin/../lib/gcc/i686-buildroot-linux-musl/15.3.0/../../../../i686-buildroot-linux-musl/bin/ld:
 codec/encoder/core/x86/coeff.o:
 warning: relocation in read-only section `.text'
/builds/bkuhls/buildroot/br-test-pkg/bootlin-x86-i686-musl/host/opt/ext-toolchain/bin/../lib/gcc/i686-buildroot-linux-musl/15.3.0/../../../../i686-buildroot-linux-musl/bin/ld:
 read-only segment has dynamic relocations
collect2: error: ld returned 1 exit status

For details see:
https://bugzilla.redhat.com/show_bug.cgi?id=2428281

Fixes:
https://autobuild.buildroot.net/results/7c2/7c2232664031cfc441b8615f36bc0ebe3be9c29f/

The oldest build error of this kind dates back to 2024:
https://autobuild.buildroot.net/results/e9d/e9df2fe3d7f044c539a775bf41a02e96e01a1d8d/
so a backport to LTS branches should be considered.

The switch to meson also fixes a build error detected by the Gitlab
pipelines for target
bootlin-aarch64-glibc-old/build/libopenh264-2.6.0/.stamp_built:

/builds/bkuhls/buildroot/br-test-pkg/bootlin-aarch64-glibc-old/host/bin/aarch64-linux-g++
 -o h264dec codec/console/dec/src/d3d9_utils.o codec/console/dec/src/h264dec.o
 -L. -ldecoder -lcommon -lconsole_common

./libdecoder.a(wels_decoder_thread.o): In function `SemWait':
wels_decoder_thread.cpp:(.text+0x3f0): undefined reference to `sem_timedwait'
wels_decoder_thread.cpp:(.text+0x454): undefined reference to `sem_wait'
./libdecoder.a(wels_decoder_thread.o): In function `SemRelease':
wels_decoder_thread.cpp:(.text+0x4b0): undefined reference to `sem_post'
./libcommon.a(WelsThreadLib.o): In function `WelsThreadCreate':
WelsThreadLib.cpp:(.text+0xd0): undefined reference to `pthread_create'
./libcommon.a(WelsThreadLib.o): In function `WelsThreadJoin':
WelsThreadLib.cpp:(.text+0xf4): undefined reference to `pthread_join'
./libcommon.a(WelsThreadLib.o): In function `WelsEventOpen':
WelsThreadLib.cpp:(.text+0x12c): undefined reference to `sem_init'
./libcommon.a(WelsThreadLib.o): In function `WelsEventClose':
WelsThreadLib.cpp:(.text+0x194): undefined reference to `sem_destroy'
./libcommon.a(WelsThreadLib.o): In function `WelsEventSignal':
WelsThreadLib.cpp:(.text+0x1e4): undefined reference to `sem_post'
./libcommon.a(WelsThreadLib.o): In function `WelsEventWait':
WelsThreadLib.cpp:(.text+0x1f4): undefined reference to `sem_wait'
./libcommon.a(WelsThreadLib.o): In function `WelsEventWaitWithTimeOut':
WelsThreadLib.cpp:(.text+0x228): undefined reference to `sem_wait'
WelsThreadLib.cpp:(.text+0x2b0): undefined reference to `sem_timedwait'
./libcommon.a(WelsThreadLib.o): In function `WelsMultipleEventsWaitSingleBlocking':
WelsThreadLib.cpp:(.text+0x2f4): undefined reference to `sem_wait'
WelsThreadLib.cpp:(.text+0x334): undefined reference to `sem_trywait'
collect2: error: ld returned 1 exit status

caused by not linking against libpthread.
In glibc versions < 2.34 this was necessary:
https://sourceware.org/git/?p=glibc.git;a=blob;f=NEWS;h=da4b2223e946368018dfb5ad73532ebf7dd84181;hb=HEAD#l1048

Meson takes care of this dependency.

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
Gitlab pipelines passed:
https://gitlab.com/bkuhls/buildroot/-/commits/782c64fe4da6ac6dea013c6ed53fe6b5ac143a5a

 .../0001-meson.build-add-mips-arch.patch      | 96 +++++++++++++++++++
 package/libopenh264/libopenh264.mk            | 40 +-------
 2 files changed, 98 insertions(+), 38 deletions(-)
 create mode 100644 package/libopenh264/0001-meson.build-add-mips-arch.patch

diff --git a/package/libopenh264/0001-meson.build-add-mips-arch.patch b/package/libopenh264/0001-meson.build-add-mips-arch.patch
new file mode 100644
index 0000000000..6a9bfc87bc
--- /dev/null
+++ b/package/libopenh264/0001-meson.build-add-mips-arch.patch
@@ -0,0 +1,96 @@
+From b6b77205cc4bf25fd4df2aa82c20014994709656 Mon Sep 17 00:00:00 2001
+From: Bernd Kuhls <bernd@kuhls.net>
+Date: Wed, 28 Oct 2026 20:44:49 +0100
+Subject: [PATCH] meson.build: add mips arch
+
+Upstream: https://github.com/cisco/openh264/pull/4068
+
+Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
+---
+ codec/common/meson.build     | 4 ++++
+ codec/decoder/meson.build    | 4 ++++
+ codec/encoder/meson.build    | 4 ++++
+ codec/processing/meson.build | 4 ++++
+ meson.build                  | 6 ++++++
+ 5 files changed, 22 insertions(+)
+
+diff --git a/codec/common/meson.build b/codec/common/meson.build
+index 963da74b..0c63d445 100644
+--- a/codec/common/meson.build
++++ b/codec/common/meson.build
+@@ -75,6 +75,10 @@ elif cpu_family == 'ppc'
+   asm_sources = []
+ elif cpu_family == 'ppc64'
+   asm_sources = []
++elif cpu_family == 'mips'
++  asm_sources = []
++elif cpu_family == 'mips64'
++  asm_sources = []
+ else
+   error('Unsupported cpu_family @0@'.format(cpu_family))
+ endif
+diff --git a/codec/decoder/meson.build b/codec/decoder/meson.build
+index 23352ff8..ece28542 100644
+--- a/codec/decoder/meson.build
++++ b/codec/decoder/meson.build
+@@ -60,6 +60,10 @@ elif cpu_family == 'ppc'
+   asm_sources = []
+ elif cpu_family == 'ppc64'
+   asm_sources = []
++elif cpu_family == 'mips'
++  asm_sources = []
++elif cpu_family == 'mips64'
++  asm_sources = []
+ else
+   error('Unsupported cpu family @0@'.format(cpu_family))
+ endif
+diff --git a/codec/encoder/meson.build b/codec/encoder/meson.build
+index bebb74c2..f2648211 100644
+--- a/codec/encoder/meson.build
++++ b/codec/encoder/meson.build
+@@ -89,6 +89,10 @@ elif cpu_family == 'ppc'
+   asm_sources = []
+ elif cpu_family == 'ppc64'
+   asm_sources = []
++elif cpu_family == 'mips'
++  asm_sources = []
++elif cpu_family == 'mips64'
++  asm_sources = []
+ else
+   error('Unsupported cpu family @0@'.format(cpu_family))
+ endif
+diff --git a/codec/processing/meson.build b/codec/processing/meson.build
+index 1c56eb57..a7203646 100644
+--- a/codec/processing/meson.build
++++ b/codec/processing/meson.build
+@@ -62,6 +62,10 @@ elif cpu_family == 'ppc'
+   asm_sources = []
+ elif cpu_family == 'ppc64'
+   asm_sources = []
++elif cpu_family == 'mips'
++  asm_sources = []
++elif cpu_family == 'mips64'
++  asm_sources = []
+ else
+   error('Unsupported cpu family @0@'.format(cpu_family))
+ endif
+diff --git a/meson.build b/meson.build
+index 0a9f3d0d..c9d74713 100644
+--- a/meson.build
++++ b/meson.build
+@@ -105,6 +105,12 @@ if ['linux', 'freebsd', 'android', 'ios', 'darwin'].contains(system)
+   elif cpu_family == 'ppc64'
+     # We don't have powerpc64-specific optimization for now.
+     asm_format = asm_format64
++  elif cpu_family == 'mips'
++    # We don't have mips-specific optimization for now.
++    asm_format = asm_format32
++  elif cpu_family == 'mips64'
++    # We don't have mips-specific optimization for now.
++    asm_format = asm_format64
+   else
+     error('FIXME: unhandled CPU family @0@ for @1@'.format(cpu_family, system))
+   endif
+-- 
+2.47.3
+
diff --git a/package/libopenh264/libopenh264.mk b/package/libopenh264/libopenh264.mk
index c9584b4ebe..b3745669bb 100644
--- a/package/libopenh264/libopenh264.mk
+++ b/package/libopenh264/libopenh264.mk
@@ -12,44 +12,8 @@ LIBOPENH264_CPE_ID_VENDOR = cisco
 LIBOPENH264_CPE_ID_PRODUCT = openh264
 LIBOPENH264_INSTALL_STAGING = YES
 
-ifeq ($(BR2_aarch64),y)
-LIBOPENH264_ARCH = aarch64
-else ifeq ($(BR2_arm)$(BR2_armeb),y)
-LIBOPENH264_ARCH = arm
-else ifeq ($(BR2_i386),y)
-LIBOPENH264_ARCH = x86
-LIBOPENH264_DEPENDENCIES += host-nasm
-else ifeq ($(BR2_mips)$(BR2_mipsel),y)
-LIBOPENH264_ARCH = mips
-else ifeq ($(BR2_mips64)$(BR2_mips64el),y)
-LIBOPENH264_ARCH = mips64
-else ifeq ($(BR2_x86_64),y)
-LIBOPENH264_ARCH = x86_64
+ifeq ($(BR2_i386)$(BR2_x86_64),y)
 LIBOPENH264_DEPENDENCIES += host-nasm
 endif
 
-# ENABLE64BIT is really only used for x86-64, other 64 bits
-# architecture don't need it.
-LIBOPENH264_MAKE_OPTS = \
-	ARCH=$(LIBOPENH264_ARCH) \
-	ENABLE64BIT=$(if $(BR2_x86_64),Yes,No) \
-	USE_STACK_PROTECTOR=No
-
-define LIBOPENH264_BUILD_CMDS
-	$(TARGET_MAKE_ENV) $(TARGET_CONFIGURE_OPTS) $(MAKE) -C $(@D) \
-		$(LIBOPENH264_MAKE_OPTS)
-endef
-
-define LIBOPENH264_INSTALL_STAGING_CMDS
-	$(TARGET_MAKE_ENV) $(TARGET_CONFIGURE_OPTS) $(MAKE) -C $(@D) \
-		$(LIBOPENH264_MAKE_OPTS) \
-		DESTDIR=$(STAGING_DIR) PREFIX=/usr install
-endef
-
-define LIBOPENH264_INSTALL_TARGET_CMDS
-	$(TARGET_MAKE_ENV) $(TARGET_CONFIGURE_OPTS) $(MAKE) -C $(@D) \
-		$(LIBOPENH264_MAKE_OPTS) \
-		DESTDIR=$(TARGET_DIR) PREFIX=/usr install
-endef
-
-$(eval $(generic-package))
+$(eval $(meson-package))
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
