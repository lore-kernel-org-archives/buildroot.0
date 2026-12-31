Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6888606A31F
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 11:36:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=g6WmUNKI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=KKWtXV+1
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 80425605E4;
	Thu, 31 Dec 2026 11:36:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id I2f271axTLUk; Thu, 31 Dec 2026 11:36:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 25889606EC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798716980;
	b=TnnMYz9KiEc9kkxUgIjKtLBXRkqXyE0Piv9nt++yQRJogftyJcLlI0+mMbxwnafbyefz
	 J8FAcG8erezByX4jIKjGSnEoPBlhAmKur9MJMp7IwutXQzUbf0/yiSEQTY37aXSXxtt9x
	 miUwafsTMT+y9hmdQY7XM2l1VFNcPzOhFZnvxytAFdEnQrMWKVwebNhItm1qIXCyGt4mv
	 CWnYQWSXbcA/6ZruETusDukEnqVET/h/mze+pZnaIR9r6PAe/NGJUf0mJp0kCBCZ0toCF
	 Byxq217bI1zZoHmACjTNdPoDJLsSGFytJ3mM292KD3hFdhS+Yhq0G5nPflO9Lu+dFJw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798716980;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=W/Mw1i5GskMuMAYprF+47F+jYpvfjINCeITmTZs5Kqo=;
	b=kjJ3hDns0HwTOGqYKiNy9UaY7QdgoJWD7ktg4iayUhOy59swG3g+CPD6t1CmeIh+pnX5
	 7COPxM4LZxOh4F7EKCn11hyoX5MwQIoPJMbrg/KmFQL2fDN8tEdMN/ny1AgHPpsseVESX
	 nKMHaUrP6kjxPPU++Mh4Kw52ABcG//S3/K2hSC9WUQvl5dqEFyvMYh4oWm4NXpCOHUjdv
	 kmeV0uzjzohZ76pry9c2qox97l/JDo4FjCDJtvzuP6GiPkcXLbeU8OMs+Pb5g/1tFLjm4
	 eKdPcm0xSvoE7+QVfMU112DI4nZdPmzpCx3pdnDkcLHz4jWggZr7F5S7AlxRn5KUh1Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kuhls.net;
	dkim=pass header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=KKWtXV+1;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798716980;
	bh=W/Mw1i5GskMuMAYprF+47F+jYpvfjINCeITmTZs5Kqo=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=g6WmUNKIb4g9gTkihEwjfdown7Wq+LNrY4cR/ZiVZRH5DhNEouLfEeUtay9PJcKr0
	 EPkR9PktuFqhI70DEzpFIt2LF6LuwyrMI0YkMV+c7Ip24JYRoByHIRULyzsrjp8kuJ
	 nuAe86Oz0QPuRvwtlLTh53GbN5ji4ADKPHdRFfydJNq610PnimbPvZLmTQt79dY92T
	 Hzh5bHvjKgnwTnEQwVg7Rb/p2IUPG0Q68oUpjO9PICb6pS4o/4wqpOMCosmDZsh/MB
	 6wg6oVbcCZmfi+SAkpfb5ixChIoLZ2h5fcOhHk+AKhmvoHLgxK60VvbsgB74K+4ulo
	 1EhIGVmheu0HA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 25889606EC;
	Thu, 31 Dec 2026 11:36:20 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 6267B43
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 11:36:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 523F5605E4
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 11:36:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Vx13YsiUs5O2 for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 11:36:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 133716071B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256
 header.s=kas202611250045 header.b=KKWtXV+1
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 133716071B
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 11:36:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1798716974;
 bh=yOR3w1S84Rp/M1IJYhyWuQVgnGTCxkfJrTHKDzBblOw=;
 h=From:To:Subject:Date:From;
 b=KKWtXV+13+QDtqWF6AXao41nkNTyInVsAodIrULCoHYQgjvDQQV9wlJiAffxbVOnE
 SJ2OXn6Q7K/eZ1t11hGFKy5vqDZoU3LxrywSxFzxuxf7x+UNeY+ar/plc3kSmJJVnP
 yp28KPgohNsWFmqtQaOxJ3eMhNyoS6x7ENhjwoVzR21N6PlRM9ClKZO4uy6hov0qJd
 E3agNKdp9V1Xee14zAx4Fa5QDL8FR3YXAgvHb/R7V9Jh5WuUpMe3++NAXE3bY34Y+j
 0ct32/PQBEWgtAEPhMrFkL5F2aWQVjMCLIKfaNnfe5mLUj9MigApVXcKFDP4f5G9pf
 C+KJfHs4RG2KA==
X-KAS-Sym: v3:f51bdf72230551df:km5m+fVBbatA6QBb9bdjT+dRD2FJ5OLuKEMmw2ECKOnEn
 bzOW/vpFAZxEeICVhW5Hwv9rd4yB+1CtREjno3HBEm1WU7vhm5xc+LvqR8R+18U3uaeL4PcI9oA
 dyDiXer83FiF7nEyb/Jlkj/sAxinYvKkOVoBWB/hivrMHhHIBN2Tkdl0Q+10LmFngkXQBIHnkS/
 39jkhoZNx2/+B6TCxDWfpV+/S8hy+Xp8kyj/9xdPgCGdb1QmlIRZqW1f5iqOzHs6rYQMq3i+bEm
 m9VpQtIYem7LVi7iEyBItyAvIbci5ZHePXPW7WRmnMHypNKUEiA7bBkiRg7XwYZDfp/Hyd6g==:
 zEv3c9KUruP80pF2dm7JDJxWgi7K15xsujTYaD8+Od3WvPPoM61WBBf2iHBI8HRDdJCOtFUbbzx
 FV1qdgvmY/ld2hVIswMMWxZbkeNz4D2pQkUnsKUTop4uoPRfnR6bEJMJyfyNcHRzWWX2gcLXdEl
 dhsjyn6zAojHFso4c295VIMe+1Q+KcHOOseOUgy6JtchKzN5xKdrgog8qo0+0XNNbdK/wHz4PuN
 90VYLjpcZtkeXXuK/tRtlk0AU+q3q6oKwJpM7YTc8BF/fXr5t1nx+V2K0o5JoeUFEHpRgZJlkQR
 d/7awdXUy1yRlWd0E1JWvAs+IVG9R4jY34Lw4WDZrfEp5gMfyWNgVcUk4L243rxBbnduDYPaxwX
 SQtpPVZAh70VBZ/XyZ0Yarc/agfBnk6RX2ksEtuZXxQn8UM4qweY1R9f9w+9rkatJ+FmnenHLD7
 nyS2ce9A29wrGAvV9OIAALrEHtzeDaICpOgv7mIEPgHRrN3iVf5ZEZHiIdiHYBpUvak7XQWrvV6
 y/EkDi1xd/qRIEzRx/d1nS5pspIooBHn8u3nHpTon/o5wZDHs0tQHXnOaHa10QU64wF57Y=
Received: from fli4l.lan.fli4l (p5b3a0e37.dip0.t-ipconnect.de [91.58.14.55])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 979FCA4C1756
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 12:36:14 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:41752)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.4)
 (envelope-from <bernd@kuhls.net>) id 1xjES6-000000001Fe-0AY6
 for buildroot@buildroot.org; Thu, 31 Dec 2026 12:36:14 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Thu, 31 Dec 2026 12:36:14 +0100
Message-ID: <20261231113614.386794-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: +
Subject: [Buildroot] [PATCH 1/1] package/kodi: wayland support needs
 wayland-protocols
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
X-Spam-Status: No, score=-22.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

-- Checking for module 'wayland-protocols'
--   Package 'wayland-protocols' not found
CMake Error at /home/thomas/autobuild/instance-0/output-1/host/share/cmake-4.4/Modules/FindPackageHandleStandardArgs.cmake:290 (message):
  Could NOT find WaylandProtocols: (Required is at least version "1.7")

The bug occurs when mesa3d, which selects wayland-protocols, is not the
libgles provider:

$ grep PROVIDES_LIBGL .config
BR2_PACKAGE_PROVIDES_LIBGLES="rockchip-mali"

wayland-protocols is needed since 2018:
https://github.com/xbmc/xbmc/commit/839b55092bd9dd955db9e3bbd3e647b3452f5dd8

so a backport to LTS branches should be considered.

Fixes:
https://autobuild.buildroot.net/results/88e/88e6a554837fc54623ca1eec531c518233d6b233/

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
 package/kodi/Config.in | 1 +
 package/kodi/kodi.mk   | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/package/kodi/Config.in b/package/kodi/Config.in
index 3676b4a0d0..57aa36fa32 100644
--- a/package/kodi/Config.in
+++ b/package/kodi/Config.in
@@ -112,6 +112,7 @@ menuconfig BR2_PACKAGE_KODI
 	select BR2_PACKAGE_LIBINPUT if BR2_PACKAGE_KODI_PLATFORM_SUPPORTS_GBM
 	select BR2_PACKAGE_LIBXKBCOMMON if BR2_PACKAGE_KODI_PLATFORM_SUPPORTS_GBM
 	select BR2_PACKAGE_LIBXKBCOMMON if BR2_PACKAGE_KODI_PLATFORM_SUPPORTS_WAYLAND
+	select BR2_PACKAGE_WAYLAND_PROTOCOLS if BR2_PACKAGE_KODI_PLATFORM_SUPPORTS_WAYLAND
 	select BR2_PACKAGE_WAYLANDPP if BR2_PACKAGE_KODI_PLATFORM_SUPPORTS_WAYLAND
 	select BR2_PACKAGE_XLIB_LIBXRANDR if BR2_PACKAGE_KODI_PLATFORM_SUPPORTS_X11
 	help
diff --git a/package/kodi/kodi.mk b/package/kodi/kodi.mk
index a0175c942a..af7ee10b6b 100644
--- a/package/kodi/kodi.mk
+++ b/package/kodi/kodi.mk
@@ -110,7 +110,7 @@ ifeq ($(BR2_PACKAGE_KODI_PLATFORM_SUPPORTS_WAYLAND),y)
 KODI_CONF_OPTS += \
 	-DWAYLANDPP_PROTOCOLS_DIR=$(STAGING_DIR)/usr/share/waylandpp/protocols
 KODI_CORE_PLATFORM_NAME += wayland
-KODI_DEPENDENCIES += libxkbcommon waylandpp
+KODI_DEPENDENCIES += libxkbcommon wayland-protocols waylandpp
 endif
 
 ifeq ($(BR2_PACKAGE_KODI_PLATFORM_SUPPORTS_X11),y)
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
