Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F753606A321
	for <buildroot@archiver.kernel.org>; Tue, 15 Dec 2026 13:21:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=sUuW2c/+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=O8cLxq4q
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4EF3080F4E;
	Tue, 15 Dec 2026 13:21:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id f24YP4YKYA4L; Tue, 15 Dec 2026 13:21:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4057680F9F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797340889;
	b=YfTDVPwdLRsnqmkZderWCjWZefmJpW4n0Ji2nLizR/msuJ8M76QOnMufFGIxrlGZuSn3
	 nVkC8ZN8bd9anuifNnJyorLsSz8jNkAre/Hy1luEo+uVxcRlVfq/cf3mWNhHpaYLik84n
	 R2Un+WPfvyKpuIg6xpPVOMLkpk417sm7r9uf2AUTSYG11tQcVtcuaagECJl4YVVq72G0L
	 ctfVtP6B/QZdHR54DItt7SoyT1Y1V1VDf186nPl0YFcY7cpMkgWbaPL76L7CjdjqhGIXv
	 apW+xSga4rFobwZfGs6zakhigVL/h8RQFIpakyZ5Tj/RuYcyUL2snYVcOSwnx58phxA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797340889;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-Id:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=AsCwBiHL+XlheHn85wAdVE3/GG0F5TNp6q7re7f+TYw=;
	b=gM4A6EHOyI53U8aXJouPgbrgNvdK+5WrwXy2snrA6obPj0nXL45Zx5kowuRdh5zPMm0t
	 VulhXl5bDrQbiSuidNxcoNIm9EjZxTangXZnYvKL0nOINOOTQKOLk7yUQx8nak7lMDee7
	 lr/qsWP+LAwQDso6BZlS5TH8z+k4W418hqMPPneE6INMj9K34+3djdiLRrxm96tWhaUjv
	 VcLTjIDGFuh17TsIokyyzINRl3amEDyxqN5weUmJwlNzlHKPEcaS7oRKt24emh6D+Jtlu
	 AZkgpUiula4yTeClPJC5gPp8ZECfrfkUSRGE+RY1XxXjHCc/wyCPs4cRMtOdTIaprng==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797340889;
	bh=AsCwBiHL+XlheHn85wAdVE3/GG0F5TNp6q7re7f+TYw=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=sUuW2c/+zzEvwJF7WvBY4fwbgzLNeRib4wLqoN5NkLTw9Lv6dHjlcqQeUyywPAF4t
	 rq0JbpvJ4C4lP+noak25c61x3voa+jEDbjqxcLD6ToSlOPJjGJdHS0YEiYhyHRnixE
	 SPQUaxVmo1E1vzddNSYy7OvvrNrl1+6iAdN3l3rRtoLgMOottv1YrQ/X7PJL4PO8jI
	 AsHilnuh1xGg1hJD6x9QxjiHc6iT+H3gvA60fN3QkMXJuG2GFne04i/cFv2N97b3d4
	 5VdPCdkyxvC0lE4toGOUvcaDkOYPD9WYgvXBNWn1p9qUwe/5uD9zCIXH6Go5lhPSQF
	 CQzE66UYeo12A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4057680F9F;
	Tue, 15 Dec 2026 13:21:29 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 5875F13C
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 13:21:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3E75660ACF
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 13:21:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uIEtVbX9dt2H for <buildroot@buildroot.org>;
 Tue, 15 Dec 2026 13:21:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4D63A608AE
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::52f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::52f; helo=mail-ed1-x52f.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=googlemail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com
 header.a=rsa-sha256 header.s=20260707 header.b=O8cLxq4q
Received: from mail-ed1-x52f.google.com (mail-ed1-x52f.google.com
 [IPv6:2a00:1450:4864:20::52f])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4D63A608AE
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 13:21:26 +0000 (UTC)
Received: by mail-ed1-x52f.google.com with SMTP id
 4fb4d7f45d1cf-6c2a323e1f1so778298a12.1
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 05:21:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20260707; t=1797340885; x=1797945685; darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=moZeb9UGVJEerf8c65t1QRFl7RvAiBlywhb1hWnGDig=;
 b=O8cLxq4qV4Cimuk+9d8ufZ/RxqEvuu0ZGAO8temHGKzQl2z1hGErNlEjePvxeEZIRd
 tHao9pWeroJbBiEzzbD4yzIlYDxDJ8WpKNejxK59Dv9K3BqGZP0l05kzmzel5dhC/RxM
 h6S0Dv4saus0APjSHo4PwiqLQiaLytW4K7xexmYU26MnceZcSZL3O9xj4ivv+SRQdnql
 If7nujY/8PtIeBIJvrObfLZXP3C9Gk2lXOgl5UvNI39w8N4GURbvPcD7CVP3i96nTpZU
 qAh+j/oOZ49IpH3z9AcKD28TH/54vgJXsLILY/weLCSGM1AwMpthhL73YxQfqLSsrV4w
 /mZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797340885; x=1797945685;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=moZeb9UGVJEerf8c65t1QRFl7RvAiBlywhb1hWnGDig=;
 b=xny501V1bnuIp0dlCDCd2i1dMKnqZS7mPQxHHswfqyaI43MGq+SrjHhWiGNQeceCkL
 g17L27BMP++2+92FPl7ZciuvWkhs8XWOiYK7+CL1Bmd7CqMt+qcDr9TDzXSkD3yxwujv
 Ky02v2sJJmj85HyYdY0BJmcjRaIWfyH88ZAK4xssZXz+plH3GuavtEx+Xu/wNfeUY7oR
 jMpg7eNAPSP9aCS5rcSOCU+YfgbJHavNBtbECzG28DgL0ce79xVBrr9CU1W9siNAKIeD
 taEo/OdUboGYA8TltN26gobW+QnSnEvkD8jF7KI+E4O49Bga8wtyVcz4fMl0COJB/mnc
 V/5w==
X-Gm-Message-State: AB4q+uHpkK7O+3ZeOVKgt9Ztl6hLNr+kss93hPy9XUqmy2LhwoFSKSxy
 zZJssHKhEzVDXVHEfwCRF5/IkHo/vdh+7+ebZlm3sCylytc+LFarp5cMh2rJsg==
X-Gm-Gg: AZFdTZcmfth9yif1dW4LvWhypSMOYskHLnInRvojUE5R0tDg5T40NXGY0Nn4ZQTpXXD
 kn0hhSYXlaRiWyTeVrVd4Kb7M3T5KXY3TZnWi+aXelO8MPh9cl9aonJS1mAGYE7OrklEm1x22Mq
 SfOjtz4XF7Uc4+OAY46q+KzdsEqDJ/fSqEMW5St1IsFa3e7h5lyCKg5G9r1dYWHtPIOIfXO0IeV
 /1VbTap+iW5Wi2gHRYGrpndPmHdzxB0+BVrWozqN2+glCvmDVmQWm6rJFi+ERGDZGLuQ0QinvW8
 UzAc6ibAExa1O/H6Hi/zZ9XEtAffEq3UqxvRAFL8B5DbZR+Vn0xmYYj2fL3/jPfXD2k7PmoM0EN
 it4P9oOXVJARRuMQfe/dVvEF0sl8NDsHK3mCVTEZobA55nEkWUB8/Ly/axvcDrQPVDsuKSxrqGz
 SB9mLG1zplf0II64pqAaj8786EKxZZ/bNA6jE3ZOYMVsDgjyTbF3V/CsBgf8qHpnGMA7KG19if0
 0OYP1XK4uQim1UyZBtKXq44jbrOGxp2lElamT2yk3oNDryElUxYwjkM2lMjpLBBSECiC4RI1S6a
 EARXwPl0MNHTHpvckcgRZX4Q0TfAfhJIHoYM4aGdZuVAIsbJ5TEzJedCTZSF4ClmyfrD1wggerl
 FVM03qX4qeWtKNE0pC5yM6ZzM4soOmg==
X-Received: by 2002:a05:6402:42ce:b0:6c6:fc88:7613 with SMTP id
 4fb4d7f45d1cf-6c6fc8878b2mr3093732a12.42.1797340884867; 
 Tue, 15 Dec 2026 05:21:24 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6c8036260e9sm666308a12.4.2026.12.15.05.21.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 05:21:24 -0800 (PST)
From: Yegor Yefremov <yegorslists@googlemail.com>
To: Jun Yan <jerrysteve1101@gmail.com>
Cc: buildroot@buildroot.org
Date: Tue, 15 Dec 2026 14:21:24 +0100
Message-Id: <20261215132124.3660889-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214133352.420489-1-jerrysteve1101@gmail.com>
References: <20261214133352.420489-1-jerrysteve1101@gmail.com>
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jun,

On Mon, Dec 14, 2026 at 2:34 PM Jun Yan <jerrysteve1101@gmail.com> wrote:
>
> Fastfetch is a neofetch-like tool for displaying system information,
> written in C, making it much faster than neofetch.

Thanks for addressing the v1 comments. For the next version, please
use -v3 in the subject and add the changelog after the "---".

I ran utils/test-pkg with the default toolchains: armv5-uclibc,
armv7-glibc and x86-64-musl build fine now (the first and last have
5.10 headers, so the nouveau patch works). The backported patch
matches upstream commit 2f14d371d9a6 apart from the CHANGELOG hunk.

I also built it for x86_64 glibc with dbus, sqlite, zlib, libdrm,
elfutils, lua, libglib2, freetype, wayland, libxcb, libXrandr and
libva enabled. All of them are detected ("Library: found ..."), so the
explicit enable/disable approach works. A few remarks on the details:

> +ifeq ($(BR2_PACKAGE_FREETYPE),y)
> +FASTFETCH_DEPENDENCIES += freetype
> +FASTFETCH_CONF_OPTS += -DENABLE_FREETYPE=ON

ENABLE_FREETYPE is a cmake_dependent_option() that is only available
on Android:

cmake_dependent_option(ENABLE_FREETYPE "Enable freetype" ON "ANDROID" OFF)

so on Linux it is forced to OFF whatever we pass, and freetype was not
used in my build. Please drop this block and just add
-DENABLE_FREETYPE=OFF to the list at the end (or leave it out).

> +ifeq ($(BR2_PACKAGE_LUA),y)
> +FASTFETCH_DEPENDENCIES += lua
> +FASTFETCH_CONF_OPTS += -DENABLE_LUA=ON

fastfetch only accepts Lua 5.3 - 5.5. With BR2_PACKAGE_LUA_5_1=y, lua
is built first but then rejected:

-- Library: Lua version 5.1.5 is not supported, requires 5.3-5.5

So I'd make this:

ifeq ($(BR2_PACKAGE_LUA_5_4)$(BR2_PACKAGE_LUA_5_5),y)

> +ifeq ($(BR2_PACKAGE_ZFS),y)
> +FASTFETCH_DEPENDENCIES += zfs
> +FASTFETCH_CONF_OPTS += -DENABLE_LIBZFS=ON

ENABLE_LIBZFS doesn't look for anything at build time. On Linux,
zpool.c uses the bundled libzfs_simplified.h and dlopen()s libzfs at
runtime. So the zfs build dependency isn't needed. You can drop the
block and keep the default (ON), or pass -DENABLE_LIBZFS=OFF
unconditionally if you'd rather not have it.

Regards,
Yegor

(Review drafted with help from Claude.)
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
