Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 972AF606A32C
	for <buildroot@archiver.kernel.org>; Fri,  4 Dec 2026 13:02:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=BpExgPqk
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7639961C14;
	Fri,  4 Dec 2026 13:02:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CAukwvrbINxu; Fri,  4 Dec 2026 13:02:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A20B0616B0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796389328;
	b=qEmA8FB6wnkykfBtntuwANcjAMu5bh8MqtlW/am6IXefFzDjM/kEgjJTr1GTlWR7FUOX
	 Yahg/5R/vCkD0Ft2BWjAZ82lQ4eQuEsfWhYIZXCjbTXbSVI+SxIHL7MCP/sw2sJ9kg+Y9
	 TAWxZK6O4frIbYbxk52XiVgq2l88/0p6E80WXdSb+GfCO+5EjYaKjZLGyg1gcJw2C+miF
	 zdVdUyyy1eUDPvEyZyNQLx1On4U64s0VcF2qfUgnlHAjmyMlzj2vb6rF5VIJzGAVgGiYh
	 8F87inma2Zn93RWWHc8D5N+xUfznkI39Hwtpejkq397hmcFb2dB67VfFRfiu0u/licA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796389328;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=rKM0M5JSShOlNwUhcUq2UpKNdwo5tDJeb7Det427bzE=;
	b=IFYYy0jRjGg48KkZed4THvnUcnjrI6y/UdWHgcAhrVZcEWBtjO6EL6uMapeMk0emaCQh
	 Brcyi2oRTahrC8YItblDGCSo2tfU++TKLwgVZLkYjgycmmkRamclPWinGT4B+rJkDVeNd
	 SfGRK22I1tXte814JTNJ2TtsGb398hGTkayizYVDivqElTuTXfK2yX/g21ZXfX1tuOjTP
	 CcdcNfAGIcFq52nfkb6TvsyRecuRjKeKHsTPz/o+2jiDTbff0p4iaiYgbyaFU4gZJEnLC
	 h6h7uXKpMtn7b5nbOGPsiUf9B+kcsYuG+xV9b4Xz0ThJsJft4ZBuYzPoob4y/61qlKg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796389328;
	bh=rKM0M5JSShOlNwUhcUq2UpKNdwo5tDJeb7Det427bzE=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=BpExgPqklhFXlvspvH2MxpCzO0OR8meV6AmcmTy8PWiYZvXhay4PXcIru/zwwHVNR
	 65o1JdOm1f+PKTI2GX7ImKo9s3KDsXmOpBMWm4l6cyOE0iMQO2EXSmTvuSiM3JDCaP
	 iinHSSTZMKyStPHTfx2NIrlyY0ygMc4M60NEPNkcals/z75TSba+uxK6EglYGTWRhp
	 eHIN6aXNY+5qW0c/jgS+alC1IibPPnYFn6XmaLnrV9GpaiUTrKs13ttG86JDOPf5zs
	 uPFnT2VSiIvZFRPTWN99Qnjz6y1ruMqPNCley1SM9SjVwhhQiX4mWByjka6rf4ishu
	 Y4DfdxiFirjZg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id A20B0616B0;
	Fri,  4 Dec 2026 13:02:08 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0A991E0
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:02:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id F0CA9608B1
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:02:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tDVL8McSGCrG for <buildroot@buildroot.org>;
 Fri,  4 Dec 2026 13:02:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B7D88616B0
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::429; helo=mail-wr1-x429.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wr1-x429.google.com (mail-wr1-x429.google.com
 [IPv6:2a00:1450:4864:20::429])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B7D88616B0
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:02:03 +0000 (UTC)
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-498f5fa4f70so830122f8f.0
 for <buildroot@buildroot.org>; Fri, 04 Dec 2026 05:02:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796389322; x=1796994122;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=h+0tSGKpDR3xRlQLDlqWhsulwESJoHUNhBNbNOPJUac=;
 b=JyWwZ1uLHQsIkmQ5YNe5r0bck9sLq0R7wo/Po9Xw9oKgdj/mvqYvDN8ucHyGcwDqCD
 MP27YBSeMOH74gRU5SzzGLOEsMqV9RIGJxE19/BuDrVrL5LBE7/MkEtHYLYvF4wq/Z3X
 wyL7mDI/EaowR2tZwoEGbI+NjB2YZC3X62BP65uNekTtS+feuuMJV5V57GiMQCw+yu7D
 S9+Oa8Fhy6moeYboPb0oCl7tYH5gXqShuYOWvjE1i2P9Ujz59SkRd4E8EQNGHl07+Lpy
 aZauQpRiReQzgEjLQdZzJy0PpkQxHIfqiYMZpP0Ev/LvAtbr82dEFhmQH+dIdCMiOJmH
 YXvA==
X-Gm-Message-State: APuU4Z9ZVOxLs8U01/rMrZ7J6p+iGOoFCqfuSQxhyNbga7wPgUMica0t
 G92c1Z8vmQAMivk7BQkATSXTrqAWQ0cjYCRumNemRmR/OuBOs4aHXNRLlWujONFe39xQAUf8lx5
 dsEc/zE8=
X-Gm-Gg: AZFdTZcCIX/HAzU1HPvpx6j2+IC3LFJC3+KdoueU47pmx1hSJ5tFqZCyMKXJ8vCjRwt
 xlp+w9Y8yP2DHuAphUUBYh7rkO/YnQpz9FTwD8fhUDKjIz4xOGELOqXs9kplqUg3dvfui05xVGm
 bvPqIRgjufgVKGNVp8Qk6DLZE3MGIPp8W57nyHTgXShs5PKs5kXrOGfC/oTC1HV1qHuviIq0Dbh
 VPc+kWbKQTE4lhSLRkd5sDl9uVK80Psi3p9i2/JfdjkbunY6URaM6EVm1gGH/dbFX9DOflkDL31
 ah6JzttWOS6eTuVZVcMz6LCl6OXfBqwN28biLUlp6p3To8GgWQOBlYyAgCTmucwcx7YtQfqnuTT
 BYd0KPZM/2hBWAgapc/hgRjz6SYHeHvTIfLGLqqC+A4Zy6MO/6IaDd4yPqrvxJEpGvHj41wcbGA
 oO1rxVMknMi3ku4wPFJyZIoysYBjia8dK5VnOOL/cYaH+EvQ5xc/2LBRfxt+IkMs9tnu78rkt60
 KeUgVAdpehUgpmI6I9iV0LFUz61URj5sqKh7ZRM6kDSm6qx0oXdi7WY+JtQjn8Drymqvfh68sFY
 0cVNywagm9iX0keL8qKeMynrBURE0CQ=
X-Received: by 2002:a05:600c:4f8c:b0:4a4:4d57:8487 with SMTP id
 5b1f17b1804b1-4bbeb84cc4amr37703055e9.5.1796389322080; 
 Fri, 04 Dec 2026 05:02:02 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea285924sm57026175e9.6.2026.12.04.05.02.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 05:02:01 -0800 (PST)
To: buildroot@buildroot.org,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Fri,  4 Dec 2026 14:01:58 +0100
Message-ID: <20261204130200.1525521-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20260908075427.3729011-1-giulio.benetti@benettiengineering.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/cryptsetup: bump version to 2.8.8
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: =?utf-8?q?Rapha=C3=ABl_M=C3=A9lotte_via_buildroot?=
 <buildroot@buildroot.org>
Reply-To: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In reply of:
> For release note, see:
> https://gitlab.com/cryptsetup/cryptsetup/-/blob/v2.8.8/docs/v2.8.8-ReleaseNotes
> 
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Applied to 2025.02.x, 2026.08.x. Thanks

> ---
>  package/cryptsetup/cryptsetup.hash | 2 +-
>  package/cryptsetup/cryptsetup.mk   | 2 +-
>  2 files changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/package/cryptsetup/cryptsetup.hash b/package/cryptsetup/cryptsetup.hash
> index c6ce35a52b..a0ef7aea9b 100644
> --- a/package/cryptsetup/cryptsetup.hash
> +++ b/package/cryptsetup/cryptsetup.hash
> @@ -1,5 +1,5 @@
>  # From https://www.kernel.org/pub/linux/utils/cryptsetup/v2.8/sha256sums.asc
> -sha256  e776f0d381e86ca61042c457069491fe8e0ac286780c7c3b1e4f9921abc961da  cryptsetup-2.8.7.tar.xz
> +sha256  3acfa685f2dd7fcc832e0b77bc7093aa7da554a51ce8dafbb4138eaa854eee35  cryptsetup-2.8.8.tar.xz
>  sha256  45670cce8b6a0ddd66c8016cd8ccef6cd71f35717cbacc7f1e895b3855207b33  COPYING
>  sha256  cfc7749b96f63bd31c3c42b5c471bf756814053e847c10f3eb003417bc523d30  docs/licenses/COPYING.Apache-2.0
>  sha256  28a9529c7d0bb4dc51f4bf5c116a3d16ef247a052f7591466768ddf563fd1cf5  docs/licenses/COPYING.CC-BY-SA-4.0
> diff --git a/package/cryptsetup/cryptsetup.mk b/package/cryptsetup/cryptsetup.mk
> index 28b9927e4a..643a2b3f59 100644
> --- a/package/cryptsetup/cryptsetup.mk
> +++ b/package/cryptsetup/cryptsetup.mk
> @@ -5,7 +5,7 @@
>  ################################################################################
>  
>  CRYPTSETUP_VERSION_MAJOR = 2.8
> -CRYPTSETUP_VERSION = $(CRYPTSETUP_VERSION_MAJOR).7
> +CRYPTSETUP_VERSION = $(CRYPTSETUP_VERSION_MAJOR).8
>  CRYPTSETUP_SOURCE = cryptsetup-$(CRYPTSETUP_VERSION).tar.xz
>  CRYPTSETUP_SITE = $(BR2_KERNEL_MIRROR)/linux/utils/cryptsetup/v$(CRYPTSETUP_VERSION_MAJOR)
>  CRYPTSETUP_DEPENDENCIES = \
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
