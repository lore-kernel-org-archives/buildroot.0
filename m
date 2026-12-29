Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4ABC606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 21:48:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=h/RaBUdr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=j-ernberg-se.20260707.gappssmtp.com header.i=@j-ernberg-se.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=VqSUcQ6U
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DCBE84057E;
	Tue, 29 Dec 2026 21:48:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5_y4pHlG46-D; Tue, 29 Dec 2026 21:48:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 5259440555
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798580921;
	b=f2VhGev8RJcr5qGERPesPwMV/NPn1sqT1WMBCc+/PxzUofvrig/py0hXFgOsKsJ/yxmh
	 CH7Ix7W5rsCsAXHlvq4rsuLr+JqoPLCjG1oiTOMxbE5SQvy899r0Hm58oVPmu4aM2G8sW
	 7CtxAXyCVHFRsne7C67mvBB5lWJSBHPK79ASefyyQ9s+q++dlXazJ8lk9WC9pTO+1wcf7
	 nAZRqzuuymZNagdm0ir+qk19fB5daifx8w05RAxdOZctf8pcsxHifXHFUr3TXZLmXUBf9
	 x6BWiSIF1ZoIkix+OXv3to4+ZnUepWFVyylS1fU5NLxd0iy2YDezj8WMv+oA3dU9vjw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798580921;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=p8Yz6LbBZ4QYJzSKz1GjAIUjb/QY6lGsM+XkH3Il5X8=;
	b=OooW4MZObcQXVVd9nO5WXFRlkGQlfSnlsvBbuMj3rybRG/rhdzT/XpvGboQSvcep1dMt
	 NQ57UF3MJwV0iUdzLRh46kO/MdtfDpAmL/m6q1P3SkIGmZu9tWrPkAeWhPxjB9w9MkVjP
	 bwTPWgveZ3NpuZsFz3RTJ0twMHTp0ip62f0pbxQAGJMud1HJ06wgrADbUHkH7V/ayA0+m
	 y5Tpj+TQwup1xcRxd72h16y+HpzTlhXgfZaZ9jQ7i7Tzc8QOh98BSGIqwE/a4JXMjEdBC
	 PSk83/hNnOjUywt7/TbF/wtTAuompvKKA77NkLJw45XU1SQleHsjPBPfiMrBWwPUugw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=none header.from=j-ernberg.se;
	dkim=pass header.d=j-ernberg-se.20260707.gappssmtp.com header.i=@j-ernberg-se.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=VqSUcQ6U;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798580921;
	bh=p8Yz6LbBZ4QYJzSKz1GjAIUjb/QY6lGsM+XkH3Il5X8=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=h/RaBUdrXaxyITA+nIGtoim1CAZzZavE9iwX6kKRMZupEYJIZPBuht8uqspoYmtlb
	 QykI1+wnsxQSbLUswW9mQ9k4TlIxeL6oIf574XIYl5hjUYHkP/AkmuVJ7CRdylKBMy
	 AwWTo1PKUHaHZz4FCtZx6/xkIXfdCD6d5cter++Mqj/7hVcmxg0GiWoJ81hr7Lt1jd
	 Epdz8hOViYYBgSd31E3dh5TL29Z3Y9A3B3+wFlUwlbfMV7Zrot6ZPiGg9m7hihnHHx
	 fiaP9VoBChxsqtEuil38pOYwxnKdA+SxuRkVseTNCZy191HSvUSmUQGbDiBvouyJZD
	 0NaBVz1H+6YSw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5259440555;
	Tue, 29 Dec 2026 21:48:41 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 80E2AD7
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 21:48:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6E350403B2
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 21:48:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xUGhKoXZcAYP for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 21:48:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org D8E7B402F8
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::230"
Received-SPF: None (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::230; helo=mail-lj1-x230.google.com;
 envelope-from=j@j-ernberg.se; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=j-ernberg.se
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=j-ernberg-se.20260707.gappssmtp.com
 header.i=@j-ernberg-se.20260707.gappssmtp.com header.a=rsa-sha256
 header.s=20260707 header.b=VqSUcQ6U
Received: from mail-lj1-x230.google.com (mail-lj1-x230.google.com
 [IPv6:2a00:1450:4864:20::230])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D8E7B402F8
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 21:48:35 +0000 (UTC)
Received: by mail-lj1-x230.google.com with SMTP id
 38308e7fff4ca-3c50f9a4c51so28334751fa.0
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 13:48:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=j-ernberg-se.20260707.gappssmtp.com; s=20260707; t=1798580913; x=1799185713;
 darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=TkP9MmLqPJ3A2bklqMdXfntJE4yOCMI66ZsV7pk64uE=;
 b=VqSUcQ6U7yw37tHbduBWbYPu+T+51cN0/NgNC2HbU1LjkH9W/pGirx8gjWegPE8piH
 vuXq8kKHOnZ2b7VDpWhKYqWzYIwXbgNkSEjpu3w2wquHhrc8gnc+5F0d1zMlC+8DLBBL
 octbXGQxKhBzNkK7TCFHw9gvBzD8gL9ecKUDyQod0GOXFy2KzYfuyaUp709S7TztEucQ
 pHsNSYSos9MuKadDBjCsiAwMiKJy/FtKH5hYNqUzI7TdOLT4j5OjFraRMHJk3ex53pk9
 SJriK3Flj3UD/jmxlgcnQIBlbR3RzsC1RQPMW+KZpfrl3q2k4AAdq2dGG/Tk3OUIyt8D
 0QUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798580913; x=1799185713;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=TkP9MmLqPJ3A2bklqMdXfntJE4yOCMI66ZsV7pk64uE=;
 b=mlm3AQu9HPPhgn/FUWQyRUzB+qzcovCuMF/ulhxPp4NH9hCPcgkLkCAiP5hfULHFSI
 7eX2Ak3GGYNEC3UqFxwGKJx3bZZmUcW1TVA7/8ZaSYeeVitLQJpHhg0j3QqZcKc9q0Ha
 n1xX2SYgm85SYG622u7xwpsqliqGxlVNQ5vhWEI2Y0jvRe4WAHzNFTOshOi7fVy3NPSa
 AeNgGHHnI8Mk2gC/32RqBlDthlVtEwc2HsqPwOdYHqix3D7UUY63mABPC1qORXIkiStD
 DlhWJseDPBfz+LEWZf9o4vTm9g1m+KEa1P0rWRgiWZzw1aA7doFQDSANrwfljnkwChRv
 oM7A==
X-Gm-Message-State: AB4q+uEXGvsTM3cws+nUUOB3Q3rmabhPN+oIoNfDnVpwCvCcvRrm0Lo6
 cgO20oihxL7OgPw33nvUaRAU0HS3DqgLeJJmWRRwUufRhyv7QHn4U6RLRZhCbFM8qIr389nnWmH
 Y7ivRGKU=
X-Gm-Gg: AZFdTZdoWlxoe6qPBBqpWHndeKiM4Are073VSQ1q85N4GdshL3PvAjjEeyjFT2UPcgL
 HCwnIV8BASJ5W8gC2f6220mVtaIG0cvyGsNzyVcnWkcbGWs2hlAsR/kEPeLAiRXMBi5qN7EucsJ
 x0YLi/x90y3wqYBGfRC1CpJt8p2MydQsvwfU8Du/nEjJbnczyW+dH7W/Z0ut6bl6IgYUXO8lE4e
 3ciOhapeZUxAVgRZB9QLBB94AGbQcVxiVABIG8cnNv2m27sjzQz0C6hWAwYtHD2ytLAYfc8Xdmj
 1Iertg7IyMbREJpuVqSKUefvoKG6fy90f+Nouovuu+tqZJT4Rhfyht9bfj0az6eGezIMDBFS4i+
 DCP/W6SCdp9NbXuxbhaXzzI2f4/0yAggkSVZprizGE/9zUsOKurvXLG2qG0V18nfMNLnR5S7DnF
 mosn/fFvZRVKaNwWeJ07daH834fVrxBdFQZPJtpY9o4RVD/SppSn7ncUYY585eCoMEXrm64DbYc
 dCGxD9YbSbIViiN926/JP8M7D5lAqNESwQnLkVvvl1/kVvizGT8wcSdbZz1qlCarWiQZUpMP4uR
 fgm1bRHVoUOX0jOc4W6PVWJ33j9xfM31vglX5uLC/64X4jVioUz9HeYhtKmgav/ARfedxhrSj+J
 WUkxXkr0MTV0tsupiCKetapTmDOMoE0jGzsNgFnCsHR0r7g2/9YpEWoIICXFx1kFyVNzgKsE6xb
 6l4fY+N+nr/vE0wk3qa+S3ykW48So=
X-Received: by 2002:a05:651c:a336:b0:3c0:d19e:a12c with SMTP id
 38308e7fff4ca-3c25367e765mr54800351fa.5.1798580913123; 
 Tue, 29 Dec 2026 13:48:33 -0800 (PST)
Received: from localhost (81-230-186-228-no2360.tbcn.telia.com.
 [81.230.186.228]) by smtp.gmail.com with UTF8SMTPSA id
 38308e7fff4ca-3be4b27baf0sm76599031fa.16.2026.12.29.13.48.32
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 29 Dec 2026 13:48:32 -0800 (PST)
From: John Ernberg <j@j-ernberg.se>
To: buildroot@buildroot.org
Cc: Bernd Kuhls <bernd@kuhls.net>, Joseph Kogut <joseph.kogut@gmail.com>,
 Romain Naour <romain.naour@gmail.com>, John Ernberg <j@j-ernberg.se>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Adam Ford <aford173@gmail.com>
Date: Tue, 29 Dec 2026 22:48:16 +0100
Message-ID: <20261229214816.576530-3-j@j-ernberg.se>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261229214816.576530-1-j@j-ernberg.se>
References: <20261229214816.576530-1-j@j-ernberg.se>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH 2/2] package/libglvnd: Drop the package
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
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
---
 Config.in.legacy               |  7 ++++
 package/Config.in              |  1 -
 package/libglvnd/Config.in     | 51 ------------------------------
 package/libglvnd/libglvnd.hash |  7 ----
 package/libglvnd/libglvnd.mk   | 58 ----------------------------------
 package/mesa3d/Config.in       | 23 ++++++--------
 package/mesa3d/mesa3d.mk       | 24 ++++----------
 7 files changed, 24 insertions(+), 147 deletions(-)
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
index a1a5db232d..74b36225e3 100644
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
-	depends on !BR2_PACKAGE_MESA3D_GALLIUM_VA_SUPPORTED_DRIVER || \
-		(BR2_PACKAGE_MESA3D_OPENGL_GLX && !BR2_PACKAGE_LIBGLVND)
+comment "Gallium VA-API needs a supported gallium driver, incompatible with GLX"
+	depends on !BR2_PACKAGE_MESA3D_GALLIUM_VA_SUPPORTED_DRIVER && \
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
