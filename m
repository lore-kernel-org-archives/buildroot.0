Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86BF9606A31A
	for <buildroot@archiver.kernel.org>; Fri, 11 Dec 2026 07:18:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=B/ePkr59
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 71F744072E;
	Fri, 11 Dec 2026 07:18:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fb2mWbTlI4dq; Fri, 11 Dec 2026 07:18:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 32C94403B3
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796973506;
	b=Js9oOV+P01Twhx6/LLpTFomuco4oiAux+Y748WVaCT3xeLFskW/68H1Kbu9FqrdCYqd+
	 UfRJfo/ph8UaUTSjybSXj1pRYm+H14KsHv/BFG4+dufZBq06xUwIXJJbTqQuw9UPnHHYj
	 qci4fHHeuEyzwYhkmB5GdlWXBZDgbp79oclflGJm5kjP8e7GHul2KjDDiYhjJDoPoe+U0
	 lH6cDoz8lFJM86nTT76038tnqNwxpNjcjSTcd457J2tyKk3Lnu8HtV7d3O3bi9cj7MVk3
	 BEIwyKg5fsBGxZeUPjI7KYU60rfxzHeKpwEuPlRltGsQeFmAZwD4FOWRe9q9UBM0j+A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796973506;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=YlOLQCNlFn+PPWIaXc7QMeh7DqFMxNkykJ4S5xuc988=;
	b=EdShBm7aMr17sJst86++n5Uf4tE3P9pzybVvp2G0MOLjHDoVCIHvPx0EQ6eDInk/XzH+
	 hIylT05qEVWYPum3zLFIcNtkCLCtS076meGmXvfyv5A6o4ePp4VZF7OZJ2QyJ+Et31mGg
	 Sr37AlRTwTADs/f8MSsHpGMfRRUpha3bAEKnmB03SLMW8Cj7FYVGB3jL6X9gVOSyelWYL
	 x4ljr4mXMc+sz5hqd9Rls5igrWLHoVzS8hK0bwbJU1FxghBiVSVIkVPoIn6aiK8sR9m0C
	 NokBxS17cC2R8zawdLzoUrrSoOZM3YuggSeIU8ZhCw9WnRk/zp9I1xzXuXspb8O/uUQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796973506;
	bh=YlOLQCNlFn+PPWIaXc7QMeh7DqFMxNkykJ4S5xuc988=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=B/ePkr59OJgIJQHNkUzxUy/whcfTVzlg+z+Pv+WPUNYaigoibJnPY1eHQ+c74H3Cf
	 NJ7LIfCvXE/gI1vP/ePoI2XH+jBK3XZEbKVFwS/0yNv/VEUjfhdK2Nh6PAxw5K5AaZ
	 Bx8q4Sv7KK8YY4ofekYmHFeX7VIdPQQ+VKeWA78uQLt4pvN6QF6Ag4Cvf61f1F/bnU
	 P8Vz0IQYUoOKvB3nlYsipjLnRdqqKRSCy5KkTHiRM7RZDAJdTHhACsdnCWgLZQzKgj
	 TM9KzzI5B4KhHYHavNapZEwCZ586bNNxazW9b5pemhtF/1L0gpbVYnr896YRFBSMWN
	 haInrVQYOxvsQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 32C94403B3;
	Fri, 11 Dec 2026 07:18:26 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2E47A426
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 07:18:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1F90A40187
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 07:18:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id i98Zle3h44lz for <buildroot@buildroot.org>;
 Fri, 11 Dec 2026 07:18:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 1C8E740099
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::629; helo=mail-ej1-x629.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Received: from mail-ej1-x629.google.com (mail-ej1-x629.google.com
 [IPv6:2a00:1450:4864:20::629])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1C8E740099
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 07:18:22 +0000 (UTC)
Received: by mail-ej1-x629.google.com with SMTP id
 a640c23a62f3a-c55ae474103so96190766b.3
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 23:18:22 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796973500; x=1797578300;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=jfnaYY5OnfnARmSA3CosiiCM9fbsTk1oOtYCJnXMB0Y=;
 b=Esnh/U7DBlI38Lxcr3wOdSJNSiXDA/ubxgIIF/yxZSWncdL5ISXtWZq8gE3UK59viC
 nPNs2oIVej9Yb9/zClC9cuEc8jKcnEoW8G9WKOJUa/yzpSY4cuh86cxdOk8g8VvbX3ER
 ShXpPp++DAoyTCJTVx60XmIhQNEW7F13SutwAcaYKRTgXeC5f200aQC3ibdqctwsHKIg
 dCm7kC+aXKM5Zd7SDVDSLvEabyOLTFvXr2mr0haIfM8kaeFqELgWvaGq8h0pjNgsNUVs
 WtUdTJRwAWE05rwQBlIzR2VZlxWIajI59JF2pPWl37Lhj2yNE+kDwQ9rmAA4wb3E89xW
 l8fw==
X-Gm-Message-State: AB4q+uHeYPhLPaXTIawvFsLjxx/QYwxbEbdZVefg6fo21u3CzerDw3HV
 xp6HCI0N4e0ET5VAuTNFYeOUIxzb3n0hC2nSGaK7EpP5C9KNRIH0AL4x
X-Gm-Gg: AZFdTZdTCoHHdvj96ZG8b2tXptdDFo1vOMxG1CuwFK+SFzTSrZ3eNcNUZ2HD/KSqQGD
 nFfIY96c14fldVAx853g6asuRPKf8p0obMuR6lH83YARiGJPMQYdVg6s1H8pL+kfBm2Wh0P2SyL
 pTZncqjVJ5LzFYwd7Uf72vjFjJD75nfKf6nP5TfNVe2vjmr6L2pbXzVQp9CShW09Vl6AyOcCHBf
 7eFWO5SGYVjlBbAHCRcp7qM3prTWG3b4NI3voZwG2JUQg3JZEVDa1rpyxTpLzHhDUhS4+ucXaZk
 s+qo+OfyMVWPr/oryY/xXqzsd+dHByXceOU9dZUg2myCGRGmsrJv06T/X4nmnrPrJ/pG8jkrOd/
 HK/5AlVRCQKtMO0HV1VpqRGQ2FcpvfSvP1OLbXkdj/17Gm10zm8dbzCjPCAAP0IfN/TuYchv8f3
 +K+qQduGSr2ixumW/LJvu37htM4KZgkz+qg6WoIlJF7TFVbnj3zkzbbqbzxQm3oVheYRxA4aA1D
 19bGbyYVgj1Vze+SPrCfWoXjQ6hieG5Msly/Xmm8zEymao/U0waJX8LMY7Attwmy+JRUf3R6X9y
 dI9zZR+gQRzL2ysT/vJantRTzaM+zLx5XAOPkP8a52mJIJA8PzhoScYQmE2tIbmPsCwNwou4FPR
 NwVQ255AwfQ4/YAonRZ1RbADfyE2r1w==
X-Received: by 2002:a17:906:ee8d:b0:c52:7613:9b3e with SMTP id
 a640c23a62f3a-c55d1111177mr92762466b.18.1796973500201; 
 Thu, 10 Dec 2026 23:18:20 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c55d0bca720sm50641866b.78.2026.12.10.23.18.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 23:18:19 -0800 (PST)
To: Jun Yan <jerrysteve1101@gmail.com>
Date: Fri, 11 Dec 2026 08:18:18 +0100
Message-Id: <20261211071818.3628433-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211052803.62722-1-jerrysteve1101@gmail.com>
References: <20261211052803.62722-1-jerrysteve1101@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/fastfetch: new package
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Yegor Yefremov via buildroot <buildroot@buildroot.org>
Reply-To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jun,

On Fri, Dec 11, 2026 at 6:28 AM Jun Yan <jerrysteve1101@gmail.com> wrote:
>
> All feature libraries (Vulkan, Wayland, X11, DBus, sqlite3, ...) are
> optional and dlopen()-ed at runtime, so no additional build or runtime
> dependencies are needed.

They are dlopen()-ed at runtime, but they are detected at build time:
ff_lib_enable() in CMakeLists.txt does pkg_search_module() /
find_package() for each of them and only defines FF_HAVE_<LIB> (and
adds the include directories) if the headers are found in staging.
So the resulting binary depends on which packages happen to be built
before fastfetch. With a config that also enables dbus, sqlite, zlib,
libdrm, elfutils and lua, fastfetch was configured before all of them
and reported "Library: missing: ..." for every one.

Please either add the optional dependencies and pass the matching
-DENABLE_<LIB>=ON/OFF, or explicitly disable the ones you don't want
to support, e.g.:

ifeq ($(BR2_PACKAGE_DBUS),y)
FASTFETCH_DEPENDENCIES += dbus
FASTFETCH_CONF_OPTS += -DENABLE_DBUS=ON
else
FASTFETCH_CONF_OPTS += -DENABLE_DBUS=OFF
endif

The same applies to Lua (find_package(Lua), 5.3 - 5.5), which is not
part of the ff_lib_enable() list.

> +config BR2_PACKAGE_FASTFETCH
> +       bool "fastfetch"
> +       depends on BR2_USE_MMU
> +       depends on BR2_TOOLCHAIN_HAS_THREADS
> +       depends on BR2_TOOLCHAIN_GCC_AT_LEAST_13

I ran utils/test-pkg with the default toolchain list. It builds fine
on bootlin-armv7-glibc, but fails on bootlin-armv5-uclibc and
bootlin-x86-64-musl:

src/detection/gpu/gpu_drm.c:348:12: error: variable 'getparam' has initializer but incomplete type
src/detection/gpu/gpu_drm.c:350:22: error: 'NOUVEAU_GETPARAM_FB_SIZE' undeclared (first use in this function)

Both toolchains have 5.10 kernel headers. struct drm_nouveau_getparam
and NOUVEAU_GETPARAM_* were only added to the uapi <drm/nouveau_drm.h>
in Linux 6.6 (commit 7a5d5f9c0587 "drm/nouveau: fixup the uapi header
file."). gpu_drm.c only checks __has_include(<drm/drm.h>), so it
should be fixed upstream (e.g. guard the nouveau code with #ifdef
NOUVEAU_GETPARAM_FB_SIZE). Until then, the package needs
BR2_TOOLCHAIN_HEADERS_AT_LEAST_6_6 (also in the comment).

> +FASTFETCH_CONF_OPTS = -DINSTALL_LICENSE=OFF

ENABLE_LTO defaults to ON, and -flto ends up in the compile flags
regardless of BR2_ENABLE_LTO. Please add:

-DENABLE_LTO=$(if $(BR2_ENABLE_LTO),ON,OFF)

BUILD_FLASHFETCH also defaults to ON and installs a second ~1 MB
binary, /usr/bin/flashfetch (on armv7). Is that intended? If not,
-DBUILD_FLASHFETCH=OFF.

Regards,
Yegor

(Review drafted with help from Claude.)
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
