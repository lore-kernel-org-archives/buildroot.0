Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B117606A684
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 23:00:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=GWFabUEW
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 53E9660618;
	Fri,  1 Jan 2027 23:00:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yIX_K6B8FBFP; Fri,  1 Jan 2027 23:00:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 62D9560626
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798844442;
	b=atuqZjyevIilN/xhr7QJyHzMxqiVQFcmrQN76UwM8WLVvSVOa0eUGKZ8KiW66ETag31A
	 xjQaT0Qh7R7mfYk+aFpnNn59Yc/B0rdq3ikjP1e4JhGuy9GOOM1yN06ajzXoZPjEsEgLo
	 OourZjBoFWMuDFvatdUxO3PxZMnBQ1W4vKu9FZUs8Npi5mRmCzLMCueoN9wL89Eyvl2/T
	 MdThHvrEER3eUz52b/giYF+q1qJ6ly2l1bDDlEWIz4NKIb+OX3SsNfKuouayXMyWTjb9i
	 rZ/O7wjeYDqNcZnNPrXVJ/1MRp0JnKyaA4ItRzPv/F7jWWWNHT9SD18gDICDLrGQFWQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798844442;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=bFXfcVS5FpMkcCgIAFrw8qrDv0CdsPyGvuPp23rOjvg=;
	b=WXXuQ7LhqPf8tui0EcNyVtFXd3tmwt1ziBdiONJTAB1XsMo3rJee8nyZWOvugk+208lt
	 DffV9nj35wCiF66AjA+jtM1UIlOkuKWDneOHEAYXlC8jbN6LQth4qIqDPdkgdzVLRkQyq
	 zkJ5oKqeeo8SVF1tCALaXBScj4GwR5GHb0ElOFRbVOmDEUBoAVh13j242HF3fAQpuQNbl
	 3k+Bn98hsRpo/7V41JY7lyjQIfFxS5TFY8FHDe5eIuT7Z5XE6xLZlXnvXReZE/Z7/IyOu
	 3tBnLe0v7zeTBpElu7DKiCcZC80xH2hUPLNq9Ilw0CGe1gqSfP5Sn9krFrlGK79mHfg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798844442;
	bh=bFXfcVS5FpMkcCgIAFrw8qrDv0CdsPyGvuPp23rOjvg=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=GWFabUEWBjKocdvMCYBBHFoazyTA4ojdYZSzcj65nb3Kr5+IP1qYyjmAeR3UfyXna
	 c1Xqwh0Vy0AQY+JYCmLQBHBrBRksLz5/Gl4kcoM0HpK44UFTbQjaVDI4p7Jy2Lu1cU
	 3JPJAWdO3cHKRrLBwC6RrlsgXCZnfLV+maHbgswEizTwvNUd276xuXpmuFEhgro/vC
	 Zc41tWI2l3kRq7aDpsByzGw+CP25kq2441+Pxa6R4rlrrAoegzvGJBuU9TpE4qpgfq
	 NhB5X9+hzLN7Uos7aUnGylk2/ra2WQ2aJLN94i/yLiwNjxAp6BQUiYn1Zzr+mnItVv
	 BI5y51bRkzW0Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 62D9560626;
	Fri,  1 Jan 2027 23:00:42 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 3EB43D2
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 23:00:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 1D497407B3
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 23:00:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AhXV4iYnjJvI for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 23:00:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org DAB56406BA
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::529; helo=mail-ed1-x529.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Received: from mail-ed1-x529.google.com (mail-ed1-x529.google.com
 [IPv6:2a00:1450:4864:20::529])
 by smtp4.osuosl.org (Postfix) with ESMTPS id DAB56406BA
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 23:00:39 +0000 (UTC)
Received: by mail-ed1-x529.google.com with SMTP id
 4fb4d7f45d1cf-6e445bea486so610825a12.1
 for <buildroot@buildroot.org>; Fri, 01 Jan 2027 15:00:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798844437; x=1799449237;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=6FbEISqaN6NYQFq3UCjQGfNYj7e0x/deXXFuv4hlCIc=;
 b=FkApKasotCSYwzczN/jVR6HWcardLWuuhbAWy/ttIrOwDAFdDMfXeuVwT3nidHsT7l
 F3BbVJ2WdLHLoWvaZVjSBnFujerzAwvQw/lFZm6/DaVqfRd1V1kCTqx2FmJiJ4q8jp9z
 MrVVM0ka79NsVGId6vmgNJZJVU8e3ruK0WGm1uhopDahRAPHF8A2NtGclBoNCMGqMXoG
 o36WvQAjPX6c3ICZqPxuanJvn1nmqSwAj2+OHiirUA3whLzmVCiQgXOFjh73JoVHHFu5
 rztDVPbgo7+ETH0Q/aMAwIjG4wto2t8bKBI07jwUF8eL6h7Pku7thXw3iSgqw3rkXlp0
 omrQ==
X-Gm-Message-State: AB4q+uGt6FqqfS5GV4JfQTgxrHR/hJx70jZCXMZzsj98FusnwArjJt6A
 t4WzO+udJBsIQ4vykSS60yReUkJN8yJtqbIfruVC0RNI6rExOswVWwDi7KEDBA==
X-Gm-Gg: AZFdTZdAnWu8YBhoq17v+BMw0In7qhQez9P0b/UforxtmHrHKfDuJDFdHbWYBE0nkRC
 2+BNllAH4gk/FGoLb5o39Aos5CT5BqyL4hrJBqx1oDa4hhcHMeEJ+T7rJyT9ylJXgax8a/Xu6lW
 7HXF7i+ujJjXzBLXTO4hfQzBtdcGiAz5B3QJd+jayn/U/2ANE9smnFN5X+vxndYI2U0NvhvSNWE
 /HhEx24jmndEFWxpkpdrTEPnkxtC2Si6WHkeSLoW+TgHVyGHyFNeGlFVLWbO/WPSNFwniQ8zb/b
 WFgbvRgvN0anXlHO98YDe9+wFKbApHAF9ZOrRxgcpdhF9qEWIGKBGwX+fvu/LUUSy5391DwpBMx
 ymJZxZRLmGSvPBt8J50IEZG9irwho5Fz2vwE94tN2lFx1Rkw9VuBNFuU9hdWV/3ef7JwMii+Mxe
 d6YOoHAnbVuNA9CdvCYx3QYNNSWisKeAr9k58/x2ZN+uRFkTVWEaGYx+t5DM5HMC2rnl6E2LsdS
 7/+OsIsYycIU5E5pmxg/ypiu+h1EmLNyQFvwDjF1u8MhwSLDrqucB/i+ZiOFRF3A1RlmlHGfE+q
 VJO4IFor9bGM9gpzjUNIQSXIcCaG9zlwF8VH8Xenuf2zsPpZMe84V1h4mLiFVRK0L8Bsh0OV++0
 3ccmsze7nX/AnyoPQrp7gE5tjU7egFA==
X-Received: by 2002:a05:6402:4591:b0:6ba:38c1:57ea with SMTP id
 4fb4d7f45d1cf-6d2ff4f0202mr17197626a12.13.1798844437376; 
 Fri, 01 Jan 2027 15:00:37 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6cfeee4f53bsm10997981a12.35.2027.01.01.15.00.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 15:00:36 -0800 (PST)
To: buildroot@buildroot.org
Date: Sat,  2 Jan 2027 00:00:35 +0100
Message-Id: <20270101230035.3008382-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <azf0IzRy7Sgc0wFL@windsurf>
References: <20261117140934.2701307-1-yegorslists@googlemail.com>
 <azf0IzRy7Sgc0wFL@windsurf>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/ncurses: fix shared library build
 on FDPIC toolchains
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
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Thomas,

On Fri, Jan 1, 2027 at 7:47 PM Thomas Petazzoni
<thomas.petazzoni@bootlin.com> wrote:
>
> But this new uclinux* will match for both noMMU FLAT configurations
> (that don't support shared libraries) and for noMMU FDPIC
> configurations (that do support shared libraries). Is this a problem?

No. CF_SHARED_OPTS only computes the compiler/linker flags for
shared libraries. configure only uses them, and errors out when they
are unknown, if the "shared" model was requested with --with-shared.

In Buildroot, FLAT doesn't select BR2_BINFMT_SUPPORTS_SHARED, so
BR2_STATIC_LIBS=y is forced and ncurses.mk passes --without-shared.
The uclinux* case is never used for FLAT.

Outside Buildroot, someone forcing --with-shared on a FLAT toolchain
would get a link failure instead of the configure error. The script
doesn't test whether shared libraries can actually be built.

uclinuxfdpic* would also work for ARM, but upstream has meanwhile
applied the same uclinux* change to CF_SHARED_OPTS in the 20261121
snapshot ("add uclinux to CF_SHARED_OPTS"), so I'd rather keep it
identical. I can send a v2 that only updates the Upstream: tag to:

https://github.com/ThomasDickey/ncurses-snapshots/commit/9880187faeae0ce1fbcac694f744a2959b1a9af4

Regards,
Yegor

(Drafted with Claude, reviewed and sent by me.)
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
