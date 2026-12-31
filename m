Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34B03606A683
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 08:51:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=RXhPxnTw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=j-ernberg-se.20260707.gappssmtp.com header.i=@j-ernberg-se.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Q4K92TSu
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B8AD660727;
	Thu, 31 Dec 2026 08:51:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nXxy8_rt7mYO; Thu, 31 Dec 2026 08:51:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 18F326071B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798707071;
	b=B0f1FV3dmKtdIKt2fmrvE1V0lf2HWC8x+IwXCGtLnQJxrZ8NB90hm3wszrRRzfN6nqva
	 n3xO7hYMzTOcSB+pbG+UaYcvMz/a93gj7p2RKwreHls9zhDL71ZsHsZLp58wm/V/+CdqR
	 QiCEmw5q3qYZKjnLhEmcDZtPqs3L4X2u82LQANnBEDOFEmztVF5qxHnEORU6rOO//IVx0
	 RGex0UwKfHiVDhXD2GYcqWy4uapHgbWxvMRCV2F3hPvsDP+IsnkU4yHFRH3ctU7x9wqno
	 U4quqmOIR7cNCZRGa8qtIRoDVeSzjNKo04rUZk/Eu1uo+9IfvXI2Ham1cSOzDtxJ16A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798707071;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=YpUoWVRQAiWL8TvN34m4+jqqJQs/zamTYZCefAvniRg=;
	b=CHgUZ3H9hq2UsRmYDM2b19WsDHABn6dMb5zaBU0Wx1vsAEnoAycFOT1kFGO0PqZllN+X
	 tMxT2/WWV/fKPesNmXvd0bKK1ARFR+2bhuWIq6SVJ7ETyYyA+46/XfyW/Vg4q7djZtxc6
	 tUOMXqMW/wY7sKMFDHW+JRHyptnoSf/5n9qmsdgnFHBrvERdJ1wkHwU9+MJ34MvPxXRt4
	 ARC2YIYRIH9ouraHdd52qyE/bERupiIw1MM9Bi0ocqHvfJcsGpCZq3pYJsoNDpKx/Pl2U
	 ouqdF2K7lbvOYnhyxj4tWArGWln12eRtNMzucULePbBuQG5pb6q60C8L7QwVlwgZgkA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798707071;
	bh=YpUoWVRQAiWL8TvN34m4+jqqJQs/zamTYZCefAvniRg=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=RXhPxnTwZ+BHl6XyxX+dJZEdjy5c8adMyZfUNrU3NbvqZRUCjAQsrtt5smLVcj6kU
	 31zsAqw8t6M5jushuB6OrNG/IcM6VVs0ew+1G07XbmQArTBeh2pJ4bNsxh8fh0upae
	 7jRhmuRF8VnjC06fcUb9ZE7iLA+nRDzHrOCOZCrgQ46Vxk8Ewk6+dQKw65yqzdxAu2
	 1kCDJiexcx37/5oD/vbwnjX47HBXAWbCsfwc5Q2aGEQwBq//D9BGKjApoTdZbTqqRi
	 5tfnd8WEHf97k2vPmZ3E+WgHKgnYCS8H9GJohQ40D4XeHjcgvQeN+RdPRx2d5MpxpF
	 OnxTL+JUHpx5A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 18F326071B;
	Thu, 31 Dec 2026 08:51:11 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id C5F831A6
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 08:51:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id AB94D400A7
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 08:51:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RP0cOaNox3Tx for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 08:51:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 30F8A40042
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::22a"
Received-SPF: None (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::22a; helo=mail-lj1-x22a.google.com;
 envelope-from=j@j-ernberg.se; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=none (p=none dis=none) header.from=j-ernberg.se
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=j-ernberg-se.20260707.gappssmtp.com
 header.i=@j-ernberg-se.20260707.gappssmtp.com header.a=rsa-sha256
 header.s=20260707 header.b=Q4K92TSu
Received: from mail-lj1-x22a.google.com (mail-lj1-x22a.google.com
 [IPv6:2a00:1450:4864:20::22a])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 30F8A40042
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 08:51:03 +0000 (UTC)
Received: by mail-lj1-x22a.google.com with SMTP id
 38308e7fff4ca-3c3a4fd22deso60106701fa.3
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 00:51:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=j-ernberg-se.20260707.gappssmtp.com; s=20260707; t=1798707062; x=1799311862;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FkA95TujJsX4R9Qd8cVmLfFq9o6CMEbMZXog2tOzbso=;
 b=Q4K92TSudO4kjIn8FzeDp+csJ+dRrrsIETReni7F469ezewqEZ3uqi7+HrCoq+LFPJ
 N5gkh6spTRhNYu1SZybBuiW6AFQELrL/caieZzAVWCoo5N7mAnw5UZpgmHUI6o0zrilA
 4UxzF0nPq0Ysls+y8VCF//hdawclD6N6N/ZlvQ/uTuSYSow7cjwEhCX51Bh7XIIH1o+g
 tDEhUk3vyHkcdq0yZUP6tUagpXeRc4ISyWKT00g5JO7MOTkmafipVblxMnRzoHCQ4KM1
 MZIa9POmH7HLwWbYauAH0KR8JToJSHPrbHoSuDmSyPIn+vDwcqL3s00VUeFxUtP6Vjdi
 6WgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798707062; x=1799311862;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=FkA95TujJsX4R9Qd8cVmLfFq9o6CMEbMZXog2tOzbso=;
 b=XR7qAuW4awHYKSj/hqnLCPpS1KgOKhWJljcEtdrlIU5CslKLmECxDlgrBP2ohTDlbm
 CCCWf3eVgjDS72j1rJNYVeElsSRZ60lFilArtBoc0pffrqmvsz3FyfD/vPdVdBZIxA5s
 LjsPx9onfqE3OpG5BxqE4untZZPk1GvbzfaDakiN3MIwHSkQweXA9ovyCBEdXVm6qM4+
 uUISqdTSUHYkiwAltD7sIA5rz9hzVtRdw+p1bRni70UNXNhUsXg2plnklgM2NXuoazJF
 LWlYUjlGrTidzaPIwi4dUUElsPgnN4AxgrVa26B82FS8bZgbNg2tbQlEUOEFEEEbbu0J
 Esvg==
X-Gm-Message-State: AB4q+uFIt3gtII1faI1KpqKpXUpH6oziqa5djNp5QbnRIG8ncpTWMG0x
 87veXRohxHGA60C1ZVWQ/fkMPjfchY3P0FHO2R/wlYx6tDsTBsohZVj+mOL2UVzZHwKTscM8y/C
 KI4oV190=
X-Gm-Gg: AZFdTZcn/1tYQN2wOplzawmfNbbFxGF48lQ35FuySsFfubIe/eFgLt2bi7w4LVDZ7pl
 /dw2mbVAVpUeNWlb0N9kybFfjM0+lViel/SXKw/kmx/h+1O1IYDWyqSZE6Y4gJGFGXCsPOxnbmp
 NtjmsxbNA/28l+QFplckrn7ftrvPbmwUrE6nMGU2Dsoxd3199lF/IAw0vWiYxmrYJuK9HHi7eYa
 922wyShU0B3VrrSS9HZBmaqW0MyvEAlO42EiPDVwkxz6xYDZcUPMRuWWphJDOcr49wKvbpYCovu
 Hy/o8bkAGU2NPRLZLNatRx/PIPNVSW3gCyItUIz4bZXKgreINQf1uYA1Of4HNwd+iAXgB/9zPDY
 TmQwrE0F3y5i2C2P4zd388eb0oE/4CW/xjYYMsViol70mzawhIvM0bZgK6hTpvO6rMkMtLIeg3F
 WWAlaPkmLhGQ8054hl4XVA6OUX+G0PmopMnVMP1aAr36uE/R5SonvY+DbsxDA8Q28DMeTmlSIR1
 1+xvnXArJiCsAKz4saEQoe+IFo/wIHyrpBuw0Je4QI8KX/nYwFD/mDL5Jn+o157gchtftga9hRz
 B1UpCViwN9XSojBT4U6hz9IYnx3ji14+HBgmAf34ZUcDoPSqKEG8k4g34TK6vARZQ5Q2ACI9LVv
 +g0fn0NCtXNr5lGhiQ2kYfRj3zvd8O9Bivy1twh+nmJJH62PW9gdL5dJC2g3mTOpzOOhzshwx8R
 P1s8CMjVxwNlH72vXVS/CJjDTOfiU=
X-Received: by 2002:a05:651c:a1a6:b0:3cb:81c1:4f55 with SMTP id
 38308e7fff4ca-3cb81c17741mr26774021fa.13.1798707061795; 
 Thu, 31 Dec 2026 00:51:01 -0800 (PST)
Received: from localhost (81-230-186-228-no2360.tbcn.telia.com.
 [81.230.186.228]) by smtp.gmail.com with UTF8SMTPSA id
 38308e7fff4ca-3c8e503d7b8sm32135011fa.10.2026.12.31.00.50.59
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 31 Dec 2026 00:51:00 -0800 (PST)
From: John Ernberg <j@j-ernberg.se>
To: buildroot@buildroot.org
Cc: Bernd Kuhls <bernd@kuhls.net>, Joseph Kogut <joseph.kogut@gmail.com>,
 Romain Naour <romain.naour@gmail.com>, John Ernberg <j@j-ernberg.se>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Adam Ford <aford173@gmail.com>
Date: Thu, 31 Dec 2026 09:50:45 +0100
Message-ID: <20261231085045.847188-3-j@j-ernberg.se>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261231085045.847188-1-j@j-ernberg.se>
References: <20261231085045.847188-1-j@j-ernberg.se>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH v2 2/2] package/libglvnd: Drop the package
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_NONE,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enabling the package as a LIBGL source will cause build failures in
xserver and xwayland, with the following errors:

    configure: error: Package requirements (fixesproto >= 6.0
    damageproto >= 1.1 xcmiscproto >= 1.2.0 xtrans >= 1.3.5 bigreqsproto
    >= 1.1.0 xproto >= 7.0.31 randrproto >= 1.6.0 renderproto >= 0.11
    xextproto >= 7.2.99.901 inputproto >= 2.3.99.1 kbproto >= 1.0.3
    fontsproto >= 2.1.3 pixman-1 >= 0.27.2 videoproto recordproto >=
    1.13.99.1 resourceproto >= 1.2.0 xf86driproto >= 2.1.0 glproto >=
    1.4.17 dri >= 7.8.0 dri3proto presentproto >= 1.2 xineramaproto
    xkbfile  pixman-1 >= 0.27.2 xfont2 >= 2.0.0 xau xshmfence >= 1.1
    xdmcp) were not met:

    Package 'dri' not found

    Consider adjusting the PKG_CONFIG_PATH environment variable if you
    installed software in a non-standard prefix.

and for xwayland:

    ERROR: Dependency "dri" not found

Since the package is not integrated correctly and doesn't have any real
use in buildroot due to mesa3d being the only provider, the package is
removed.

Suggested-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com> [1]
Cc: Adam Ford <aford173@gmail.com>
Link: https://lore.kernel.org/buildroot/atYLM_NKiCwSpJSU@windsurf/ [1]
Signed-off-by: John Ernberg <j@j-ernberg.se>
Reviewed-by: Joseph Kogut <joseph.kogut@gmail.com>

---

v2:
 - Fix incorrect inversion of the Gallium VAAPI comment logic (Joseph Kogut)
 - Pick up Joseph's review tag
---
 Config.in.legacy               |  7 ++++
 package/Config.in              |  1 -
 package/libglvnd/Config.in     | 51 ------------------------------
 package/libglvnd/libglvnd.hash |  7 ----
 package/libglvnd/libglvnd.mk   | 58 ----------------------------------
 package/mesa3d/Config.in       | 21 ++++++------
 package/mesa3d/mesa3d.mk       | 24 ++++----------
 7 files changed, 23 insertions(+), 146 deletions(-)
 delete mode 100644 package/libglvnd/Config.in
 delete mode 100644 package/libglvnd/libglvnd.hash
 delete mode 100644 package/libglvnd/libglvnd.mk

diff --git a/Config.in.legacy b/Config.in.legacy
index 98a0a54d88..ea4579b88c 100644
--- a/Config.in.legacy
+++ b/Config.in.legacy
@@ -146,6 +146,13 @@ endif
 
 comment "Legacy options removed in 2027.02"
 
+config BR2_PACKAGE_LIBGLVND
+	bool "libglvnd has been removed"
+	select BR2_LEGACY
+	help
+	  libglvnd was removed because it was not properly integrated
+	  and for being unused. The only backend provided was mesa3d.
+
 config BR2_PACKAGE_LIBEST
 	bool "libest has been removed"
 	select BR2_LEGACY
diff --git a/package/Config.in b/package/Config.in
index d4a19a5f16..00e617acd0 100644
--- a/package/Config.in
+++ b/package/Config.in
@@ -346,7 +346,6 @@ comment "Graphic libraries"
 	source "package/graphicsmagick/Config.in"
 	source "package/imagemagick/Config.in"
 	source "package/libcupsfilters/Config.in"
-	source "package/libglvnd/Config.in"
 	source "package/libppd/Config.in"
 	source "package/mesa3d/Config.in"
 	source "package/mesa3d-headers/Config.in"
diff --git a/package/libglvnd/Config.in b/package/libglvnd/Config.in
deleted file mode 100644
index f471e289bd..0000000000
--- a/package/libglvnd/Config.in
+++ /dev/null
@@ -1,51 +0,0 @@
-config BR2_PACKAGE_LIBGLVND
-	bool "libglvnd"
-	depends on BR2_TOOLCHAIN_HAS_SYNC_4 # __sync_*_4 intrisics
-	depends on !BR2_STATIC_LIBS # dlfcn.h
-	depends on BR2_TOOLCHAIN_HAS_THREADS
-	help
-	  The GL Vendor-Neutral Dispatch library
-
-	  libglvnd is a vendor-neutral dispatch layer for arbitrating
-	  OpenGL API calls between multiple vendors. It allows multiple
-	  drivers from different vendors to coexist on the same
-	  filesystem, and determines which vendor to dispatch each API
-	  call to at runtime.
-
-	  Both GLX and EGL are supported, in any combination with OpenGL
-	  and OpenGL ES.
-
-if BR2_PACKAGE_LIBGLVND
-
-# The following symbols should be selected by the libglvnd-aware
-# GL/EGL/GLES providers.
-config BR2_PACKAGE_LIBGLVND_DISPATCH_GL
-	bool
-	depends on BR2_PACKAGE_XORG7 # libx11, libXext, xorgproto
-	select BR2_PACKAGE_XLIB_LIBX11
-	select BR2_PACKAGE_XLIB_LIBXEXT
-	select BR2_PACKAGE_XORGPROTO
-	select BR2_PACKAGE_HAS_LIBGL
-
-config BR2_PACKAGE_LIBGLVND_DISPATCH_EGL
-	bool
-	select BR2_PACKAGE_HAS_LIBEGL
-
-config BR2_PACKAGE_LIBGLVND_DISPATCH_GLES
-	bool
-	select BR2_PACKAGE_HAS_LIBGLES
-
-config BR2_PACKAGE_PROVIDES_LIBGL
-	default "libglvnd" if BR2_PACKAGE_LIBGLVND_DISPATCH_GL
-
-config BR2_PACKAGE_PROVIDES_LIBEGL
-	default "libglvnd" if BR2_PACKAGE_LIBGLVND_DISPATCH_EGL
-
-config BR2_PACKAGE_PROVIDES_LIBGLES
-	default "libglvnd" if BR2_PACKAGE_LIBGLVND_DISPATCH_GLES
-
-endif
-
-comment "libglvnd needs a toolchain w/ dynamic library, threads"
-	depends on BR2_TOOLCHAIN_HAS_SYNC_4
-	depends on BR2_STATIC_LIBS || !BR2_TOOLCHAIN_HAS_THREADS
diff --git a/package/libglvnd/libglvnd.hash b/package/libglvnd/libglvnd.hash
deleted file mode 100644
index a1a3f2614a..0000000000
--- a/package/libglvnd/libglvnd.hash
+++ /dev/null
@@ -1,7 +0,0 @@
-# Locally computed
-sha256  13ae5bb99a5a2869fbe00aadb49b21fd9c13dfbf59844b0f88d521098094d44a  libglvnd-1.7.0.tar.gz
-
-# Locally computed hashes for license files
-sha256  f84a3eca98cc5bdf5318741124c38c5e877f856df8c7e229ee5065e5c61038c2  README.md
-sha256  e9b9aac8421b6d29176c6f23f6f7a907194245e35ef99ace10839734961cfaa2  src/util/uthash/LICENSE
-sha256  f6f207863675ca5a5128fd120b9aef4f4bbab73ffa57e5f771ccffc8e3cc56b7  src/util/cJSON/LICENSE
diff --git a/package/libglvnd/libglvnd.mk b/package/libglvnd/libglvnd.mk
deleted file mode 100644
index 413f8c3061..0000000000
--- a/package/libglvnd/libglvnd.mk
+++ /dev/null
@@ -1,58 +0,0 @@
-################################################################################
-#
-# libglvnd
-#
-################################################################################
-
-LIBGLVND_VERSION = 1.7.0
-LIBGLVND_SITE = https://gitlab.freedesktop.org/glvnd/libglvnd/uploads/c24806c283070dc70700234ca8ffacf8
-
-LIBGLVND_LICENSE = \
-	libglvnd license, \
-	Apache-2.0 (Khronos headers), \
-	MIT (Xorg; mesa; cJSON), \
-	BSD-1=Clause (uthash)
-
-LIBGLVND_LICENSE_FILES = \
-	README.md \
-	src/util/uthash/LICENSE \
-	src/util/cJSON/LICENSE
-
-LIBGLVND_INSTALL_STAGING = YES
-
-# LinuxThreads uses emulated TLS. The assembly dispatch stubs need
-# native TLS, so use the pthread_getspecific() stubs instead.
-ifeq ($(BR2_TOOLCHAIN_HAS_THREADS_NPTL),)
-LIBGLVND_CONF_OPTS += -Ddispatch-tls=false
-endif
-
-ifeq ($(BR2_PACKAGE_XLIB_LIBX11),y)
-LIBGLVND_DEPENDENCIES += xlib_libX11
-LIBGLVND_CONF_OPTS += -Dx11=enabled
-else
-LIBGLVND_CONF_OPTS += -Dx11=disabled
-endif
-
-ifeq ($(BR2_PACKAGE_LIBGLVND_DISPATCH_GL),y)
-LIBGLVND_DEPENDENCIES += xlib_libXext xorgproto
-LIBGLVND_CONF_OPTS += -Dglx=enabled
-LIBGLVND_PROVIDES += libgl
-else
-LIBGLVND_CONF_OPTS += -Dglx=disabled
-endif
-
-ifeq ($(BR2_PACKAGE_LIBGLVND_DISPATCH_EGL),y)
-LIBGLVND_CONF_OPTS += -Degl=true
-LIBGLVND_PROVIDES += libegl
-else
-LIBGLVND_CONF_OPTS += -Degl=false
-endif
-
-ifeq ($(BR2_PACKAGE_LIBGLVND_DISPATCH_GLES),y)
-LIBGLVND_CONF_OPTS += -Dgles1=true -Dgles2=true
-LIBGLVND_PROVIDES += libgles
-else
-LIBGLVND_CONF_OPTS += -Dgles1=false -Dgles2=false
-endif
-
-$(eval $(meson-package))
diff --git a/package/mesa3d/Config.in b/package/mesa3d/Config.in
index a1a5db232d..46fc651f18 100644
--- a/package/mesa3d/Config.in
+++ b/package/mesa3d/Config.in
@@ -490,8 +490,7 @@ comment "gbm support needs a gallium driver w/ EGL support."
 config BR2_PACKAGE_MESA3D_OPENGL_GLX
 	bool "OpenGL GLX"
 	depends on BR2_PACKAGE_XORG7
-	select BR2_PACKAGE_HAS_LIBGL if !BR2_PACKAGE_LIBGLVND
-	select BR2_PACKAGE_LIBGLVND_DISPATCH_GL if BR2_PACKAGE_LIBGLVND
+	select BR2_PACKAGE_HAS_LIBGL
 	select BR2_PACKAGE_MESA3D_NEEDS_X11
 	help
 	  Enable GLX graphic acceleration (OpenGL + X11).
@@ -502,8 +501,7 @@ comment "OpenGL GLX support needs X11"
 config BR2_PACKAGE_MESA3D_OPENGL_EGL
 	bool "OpenGL EGL"
 	depends on BR2_PACKAGE_MESA3D_GALLIUM_DRIVER
-	select BR2_PACKAGE_HAS_LIBEGL if !BR2_PACKAGE_LIBGLVND
-	select BR2_PACKAGE_LIBGLVND_DISPATCH_EGL if BR2_PACKAGE_LIBGLVND
+	select BR2_PACKAGE_HAS_LIBEGL
 	select BR2_PACKAGE_MESA3D_GBM
 	help
 	  Use the Khronos EGL APIs. EGL is a window manager for OpenGL
@@ -511,8 +509,7 @@ config BR2_PACKAGE_MESA3D_OPENGL_EGL
 
 config BR2_PACKAGE_MESA3D_OPENGL_ES
 	bool "OpenGL ES"
-	select BR2_PACKAGE_HAS_LIBGLES if !BR2_PACKAGE_LIBGLVND
-	select BR2_PACKAGE_LIBGLVND_DISPATCH_GLES if BR2_PACKAGE_LIBGLVND
+	select BR2_PACKAGE_HAS_LIBGLES
 	help
 	  Use the Khronos OpenGL ES APIs. This is commonly used on
 	  embedded systems and represents a subset of the OpenGL API.
@@ -526,14 +523,14 @@ config BR2_PACKAGE_MESA3D_GALLIUM_VA
 	bool "Gallium VA-API"
 	depends on BR2_PACKAGE_MESA3D_GALLIUM_VA_SUPPORTED_DRIVER
 	# circular dependency: mesa3d -> libva -> libgl -> mesa3d
-	depends on !BR2_PACKAGE_MESA3D_OPENGL_GLX || BR2_PACKAGE_LIBGLVND
+	depends on !BR2_PACKAGE_MESA3D_OPENGL_GLX
 	select BR2_PACKAGE_LIBVA
 	help
 	  Enable VA-API video acceleration support in Gallium drivers.
 
-comment "Gallium VA-API needs a supported gallium driver, incompatible with GLX w/o libglvnd"
+comment "Gallium VA-API needs a supported gallium driver, incompatible with GLX"
 	depends on !BR2_PACKAGE_MESA3D_GALLIUM_VA_SUPPORTED_DRIVER || \
-		(BR2_PACKAGE_MESA3D_OPENGL_GLX && !BR2_PACKAGE_LIBGLVND)
+		BR2_PACKAGE_MESA3D_OPENGL_GLX
 
 config BR2_PACKAGE_MESA3D_PATENTED_VIDEO_CODECS
 	bool "patented video codecs (H.264, H.265)"
@@ -553,13 +550,13 @@ config BR2_PACKAGE_PROVIDES_LIBGBM
 	default "mesa3d" if BR2_PACKAGE_MESA3D_GBM
 
 config BR2_PACKAGE_PROVIDES_LIBGL
-	default "mesa3d" if BR2_PACKAGE_MESA3D_OPENGL_GLX && !BR2_PACKAGE_LIBGLVND
+	default "mesa3d" if BR2_PACKAGE_MESA3D_OPENGL_GLX
 
 config BR2_PACKAGE_PROVIDES_LIBEGL
-	default "mesa3d" if BR2_PACKAGE_MESA3D_OPENGL_EGL && !BR2_PACKAGE_LIBGLVND
+	default "mesa3d" if BR2_PACKAGE_MESA3D_OPENGL_EGL
 
 config BR2_PACKAGE_PROVIDES_LIBGLES
-	default "mesa3d" if BR2_PACKAGE_MESA3D_OPENGL_ES && !BR2_PACKAGE_LIBGLVND
+	default "mesa3d" if BR2_PACKAGE_MESA3D_OPENGL_ES
 
 config BR2_PACKAGE_PROVIDES_LIBOPENCL
 	default "mesa3d" if BR2_PACKAGE_MESA3D_RUSTICL
diff --git a/package/mesa3d/mesa3d.mk b/package/mesa3d/mesa3d.mk
index 7858922979..bcc9080c95 100644
--- a/package/mesa3d/mesa3d.mk
+++ b/package/mesa3d/mesa3d.mk
@@ -30,7 +30,8 @@ MESA3D_DEPENDENCIES = \
 	zlib
 
 MESA3D_CONF_OPTS = \
-	-Dmicrosoft-clc=disabled
+	-Dmicrosoft-clc=disabled \
+	-Dglvnd=disabled
 
 ifeq ($(BR2_PACKAGE_MESA3D_DRIVER)$(BR2_PACKAGE_XORG7),yy)
 MESA3D_DEPENDENCIES += xlib_libxshmfence
@@ -216,12 +217,12 @@ else
 MESA3D_CONF_OPTS += -Dvideo-codecs=all_free
 endif
 
-# libGL is only provided for a full xorg stack, without libglvnd
+# libGL is only provided for a full xorg stack
 ifeq ($(BR2_PACKAGE_MESA3D_OPENGL_GLX),y)
-MESA3D_PROVIDES += $(if $(BR2_PACKAGE_LIBGLVND),,libgl)
+MESA3D_PROVIDES += libgl
 else
 define MESA3D_REMOVE_OPENGL_HEADERS
-	rm -rf $(STAGING_DIR)/usr/include/GL/
+       rm -rf $(STAGING_DIR)/usr/include/GL/
 endef
 
 MESA3D_POST_INSTALL_STAGING_HOOKS += MESA3D_REMOVE_OPENGL_HEADERS
@@ -259,7 +260,7 @@ MESA3D_CONF_OPTS += \
 endif
 
 ifeq ($(BR2_PACKAGE_MESA3D_OPENGL_EGL),y)
-MESA3D_PROVIDES += $(if $(BR2_PACKAGE_LIBGLVND),,libegl)
+MESA3D_PROVIDES += libegl
 MESA3D_CONF_OPTS += \
 	-Degl=enabled
 else
@@ -268,7 +269,7 @@ MESA3D_CONF_OPTS += \
 endif
 
 ifeq ($(BR2_PACKAGE_MESA3D_OPENGL_ES),y)
-MESA3D_PROVIDES += $(if $(BR2_PACKAGE_LIBGLVND),,libgles)
+MESA3D_PROVIDES += libgles
 MESA3D_CONF_OPTS += -Dgles1=enabled -Dgles2=enabled
 else
 MESA3D_CONF_OPTS += -Dgles1=disabled -Dgles2=disabled
@@ -313,17 +314,6 @@ ifeq ($(BR2_m68k),y)
 MESA3D_CFLAGS += -mlong-jump-table-offsets
 endif
 
-ifeq ($(BR2_PACKAGE_LIBGLVND),y)
-ifneq ($(BR2_PACKAGE_MESA3D_OPENGL_GLX)$(BR2_PACKAGE_MESA3D_OPENGL_EGL),)
-MESA3D_DEPENDENCIES += libglvnd
-MESA3D_CONF_OPTS += -Dglvnd=enabled
-else
-MESA3D_CONF_OPTS += -Dglvnd=disabled
-endif
-else
-MESA3D_CONF_OPTS += -Dglvnd=disabled
-endif
-
 ifneq ($(BR2_PACKAGE_MESA3D_GALLIUM_DRIVER_PANFROST)$(BR2_PACKAGE_MESA3D_VULKAN_DRIVER_PANFROST),)
 HOST_MESA3D_TOOLS += panfrost
 endif
-- 
2.56.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
