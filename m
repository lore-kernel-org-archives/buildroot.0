Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03DA9606A323
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 10:43:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Df97z0/W;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OrM87WFi
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D523F40BE9;
	Thu, 10 Dec 2026 10:43:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hpyyngM5sfCl; Thu, 10 Dec 2026 10:43:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0DB3140BE2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796899387;
	b=UDfvYdNqQ9ldJXtX89YT4xzE4qvukGaahknyfZefBCUeBDvz03n/SmOKZQ/lBXc33jjN
	 Jh9+eVcYLIVtIXEQRFbB7KeVcjAGQkGDNm+ORJ5kdgd8i1cDDxUnfkUJmIOYuc5HkbQ53
	 6McYQeBXkbUuN8ULZPUT11Ez8HOisctZ5s3FpjNha6TOkYxbxkzRdoTzKOk5LMci1nVzV
	 GCIUaYVa/2JBYvO8RhlWwLkp8Qhq9XsfdbtAG9S8zH1g4WEg7dZfPgU7OSYi5KWGxqm91
	 WAqXtmg41Xo5SGLrTBPJB7rJexWckYV4ODlGD4Y5OZfxCt/eWlcfEiz+oj/l2QrhYKg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796899387;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Message-ID:MIME-Version:
	 Content-Disposition:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=+3/7RUpLUwtEYshkdKRBrUSn/RpqDw/xKPhbEwCVGAg=;
	b=pCt4onEa2ujcs1Ot7KXLAxeEgglSJXl2oKj9QhRB94GfO9kUveghRdaq1B8vAZ4QvUtW
	 9aOlOMB54tDpQ1ONMPN5lTSa4KTHopGdPnSOtl56PSXVk5CxAl0gSv/gGZe1V6olAP7CK
	 RYXq5fSJ+6fBn7Asb7qGAlKQw71MsjoTdDQXVlE5bPhud5bxmzgZPUhCEH6gGQF+ez2/G
	 jBOBAlHRWA+cVlFT31GYv1Had7yuWhUvoAyradoLSABRegDkO/AXeaLS55fpUOmjlTTjX
	 xrzcEq2b+HaCd1fpmLuyZjoUgAL23Mx9cQRDShIonoFoe5p30Bfm7Mg2hSkTiSxURZg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796899387;
	bh=+3/7RUpLUwtEYshkdKRBrUSn/RpqDw/xKPhbEwCVGAg=;
	h=Date:From:To:Cc:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=Df97z0/WzSJuGPmI9S2yp5cmj/Z4JV2SlfO0B28A4Ch0Xn57SPTvSlj0xXZpT7zwM
	 3lccn2nX5Baya4aqW3uZKZxq5XJ7aRify3r1LjO/nix/MGvvG3HcsnZyTvjZyYc42H
	 /CsNDiEcxtSk5Jlw0a9Mxj4iXxgO3buKOJVxkhJNrHDpQacLbMTk4ck7kuvNDlKdFL
	 WzizFqlUegNwDRQ7pEHVF8YGpEgq5lXy+qfycUbcZ4eqrwm7C4XcAIUswVJ1nZ+lQu
	 D6OMrlWVolm/fUOLAAXwGfOA9ZaiEByxkummQTJM50ft8crGB32q8h+c8QlDwWIsJl
	 kl452oWfs2Kaw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0DB3140BE2;
	Thu, 10 Dec 2026 10:43:07 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id E3BF747A
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 10:43:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E11E981F25
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 10:43:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BT3SGpmVcrSe for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 10:43:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C260D81F23
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::333"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::333; helo=mail-wm1-x333.google.com;
 envelope-from=leo.denieul.yoshino@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=OrM87WFi
Received: from mail-wm1-x333.google.com (mail-wm1-x333.google.com
 [IPv6:2a00:1450:4864:20::333])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C260D81F23
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 10:43:02 +0000 (UTC)
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4bb64c99d2fso5462445e9.3
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 02:43:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796899381; x=1797504181; darn=buildroot.org;
 h=content-disposition:content-type:mime-version:message-id:subject:cc
 :to:from:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=ROPidkfho6zQwFHA5jb3Epq5xwzUTNMnxzj7LL9K9jw=;
 b=OrM87WFiuzhSLvK/R+eL1XPBD2IjSy6Nv6CiTBVugU/sqmOeEpYazBI8w9UmB4xSYP
 cI+zij7MuJwclmstGv9V7ErPmptpvpLICwGJq6H+7WlePzyLw2mRuwRhwHI7ex8X4ibc
 zY350zBIMHRSJ7QRuJlMnEdvImCRULpsBCz4VK4SKaa24ZvNRhoHopZIvuS+ChyHlY1h
 vAvIZs20k6yu1ItByd7yYFEIFYwgEhkXpfkOPk+nZcMHLAux4kPabewVrbypkb7n9fxP
 y1gSikDzoJeSnwKISzpAWLj8jAmr01jEIWqAWOXaD1a4I65ycXTgvGSwqA/7h2zKLKay
 VT3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796899381; x=1797504181;
 h=content-disposition:content-type:mime-version:message-id:subject:cc
 :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ROPidkfho6zQwFHA5jb3Epq5xwzUTNMnxzj7LL9K9jw=;
 b=AiqTusM390r4pjBNmP9GVrNKvZkLN1LHZEzaWvUOGxeI5hP9ywXT5wCzoIseh6TsE9
 UgPQdmCsk+P0Bv6l3oG4Ztc3cKu4xLLXDDi8rTXZspSHZZkvwho0TueW81ybcDOg50yI
 xoJUuImbfy0XbPbCuHTolanVSB8GI5YkJ/6R2Ios+ZeUO64/tj+nR+KQcEG/L8cnqqPB
 g12qtUtT3rIRdkfFj/+O8ffbah+NrHQdbxBT6Zaw1WoHIDErXiMK1ArmN9E5mLcO4fcu
 qnv9sZtOQ15SjDUfBE3ulpF1lzBtp058McFCHfd9dGOD/GxdVXeASLXE9LyPYpZhKgu+
 DzfQ==
X-Gm-Message-State: APuU4Z85q5i+/xS9AIkylv1tbLJSh9DCijAosRKaNEM2Cu6boh50ZcEy
 RfoYUSe1m+frXSJ7XkIsVa9DUABTtyuGY+MwTFA3xiHkTkvAaiXuVI6cLW1nW2xt
X-Gm-Gg: AZFdTZfPxIeujdyFHpv75ouP728bkoJ7hBgEhCrYGq/5nh1Wxo0RBxk59wz14BSKjFG
 /UPF1luNJI0ZiWynnZ+YMoVCZhoojcLprFNaq5vOzdIYg7Ht+FHYdP6zSGsy0rqXZxW8ygJfwXY
 b4bIXbggVG+Z6PKFCtLbp/gTOJ5YQiOFts/ORKGJwl2GBQ9thiCXDTQ5cbvKqE7Ke8Pom2brlDE
 PzUskD6CndNno8Sb51KRninMjRmDKl5tOD5IN+NvkLDy6YPb3eHPP121RFptndhGZg0Eejw3v2I
 c7+iAccAPHEU/GfWZ+TnKVCbWDgAMrqe4h8oufTrhARNkhI0qxBQhpQUXPKoXbNInu2jEMZnXQM
 yK94c9X36kMePPeA7BXeI9zJD2KdPsZ5Ah75BsBcbBvB9JEJni/QsUGG8OuvUjN3sqEUDPdPzUv
 cGRm8qvEoiu1E5niOxk7+Kt+uUpbYixZtHU88Cx3MPvP6uVzjNjidSbtPVc5NNJCXaP/rfnbrQa
 8HNiY3bks9edjBQA76GUoAIyfuG4zHR0A4g7bBz2jVTlKBnyVH+IauV25a3JKHcDNKkAjt30R4W
 wjgay59lnM8zdLhaHoX5s+iwUI5/0ldgNmBOqsE3Il5PKAM+7XMdOvjQqTRdwj8uHLnLjARTz/C
 xyCU3YdkI9uu5sy7c4b2HSSY7EUJ609sg6Y9FspL/ZkE=
X-Received: by 2002:a05:600c:4453:b0:4bc:231e:bfa3 with SMTP id
 5b1f17b1804b1-4bc231ec09cmr9898955e9.21.1796899380420; 
 Thu, 10 Dec 2026 02:43:00 -0800 (PST)
Received: from leo-ThinkPad-P16s-Gen-4-AMD (free-mobile.vlq16.iliad.fr.
 [213.36.7.11]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc1b4d6e31sm45939475e9.14.2026.12.10.02.42.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 02:43:00 -0800 (PST)
Date: Thu, 10 Dec 2026 11:42:58 +0100
From: Leo Denieul <leo.denieul.yoshino@gmail.com>
To: buildroot@buildroot.org
Cc: Dick Olsson <hi@senzilla.io>, Sergey Matyukevich <geomatsi@gmail.com>,
 Vincent Jardin <vjardin@free.fr>
Message-ID: <cover.1796899283.git.leo.denieul.yoshino@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
Subject: [Buildroot] [PATCH 0/2] NXP Layerscape fuse provisioning support
 for TF-A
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds fuse provisioning support to arm-trusted-firmware for
NXP Layerscape, and uses it on the LX2160A-RDB. BL2 programs the SFP
fuses from a fuse FIP, built from a CST input_fuse_file.

It applies on top of:
- configs/lx2160a-rdb: new defconfig (v8)
  https://lists.buildroot.org/pipermail/buildroot/2026-November/816061.html
- package/qoriq-cst: new package (v6)
  https://lists.buildroot.org/pipermail/buildroot/2026-November/815882.html

It is independent of the secure boot series:
https://lists.buildroot.org/pipermail/buildroot/2026-December/817687.html

The TF-A patch is under review upstream:
https://review.trustedfirmware.org/c/TF-A/trusted-firmware-a/+/56788

Leo Denieul (2):
  boot/arm-trusted-firmware: add NXP Layerscape fuse provisioning
    support
  board/freescale/lx2160a-rdb: add fuse provisioning support

 ...p-allow-OTPMK-programming-on-LX2160A.patch | 163 ++++++++++++++++++
 board/freescale/lx2160a-rdb/post-build.sh     |  11 ++
 boot/arm-trusted-firmware/Config.in           |  29 ++++
 .../arm-trusted-firmware.mk                   |  23 ++-
 4 files changed, 225 insertions(+), 1 deletion(-)
 create mode 100644 board/freescale/lx2160a-rdb/patches/arm-trusted-firmware/0001-fix-nxp-sfp-allow-OTPMK-programming-on-LX2160A.patch

-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
