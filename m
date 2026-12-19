Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3377060A380E
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 22:42:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=WVyhUzcU
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 033F04069A;
	Sat, 19 Dec 2026 22:42:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id o625q5id7ULc; Sat, 19 Dec 2026 22:42:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2133F40A5B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797720135;
	b=SIWKegF7lM82/cHTdIZsjH1syFiK4+F9/NWcbdy2FWZG2+01wRYcukH0HBy+C5f9FYtQ
	 1abZx4PSsYm2LIRa1q51xsHUnquYFrediNNB0dzytYCzelr3b6ldPdGdy3aj4h1VawZgS
	 l+mdcqj+jS4cFbuH9TuqDIZSTzF9LvhLiaxp3NBXwTsO7s67FP1bccQrsbRL3CWAKiV60
	 80+9zZmoAzpu363teSC46NRKFvLITsHXDkypBGE1hcuEwb2LwGMjieT8CZg4PAaFYQRwu
	 OjVexluDRFawQGDVUk7eiaofX5JSvIlSv2ifA9GCYMgBVHBldkOND7rIU4k84CLRaPg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797720135;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=fA5+Bwhr43eSjnwDM8VEOlIMhLIM0sPFnxPEweUlSbI=;
	b=XljXIMoCWQjhiugP+C0PxjXGA0AdAWea3fw0peoRQlNwJ/6LZ3P5X9xJ864lXief0bS7
	 KmrN7bEKfIqpwp5dl8KHNo2dAdVbjbqXZPVYTgCEk7o6PY/JluSepJ81G3Hk+fO0JeTmQ
	 CwUfKA/a0TUIxKfPMQ/mVgV7GMlNdvwdJFAffOmN1ylMrGlaiTg0CwggVwtk3MTmeB8NR
	 WyXY8h23JWobclMjN+dQu4sZCp1uJrsO97TVLzQBSnGnVtoOJ49O3BPIlIhDCOQ0/Ddhr
	 Uij25emeGgWf8Dwn1qf2K8UtvCAh+Hh8T7WT7xqXHUZ0SWqfqlfH/j+vCTwF1ElFfhQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797720135;
	bh=fA5+Bwhr43eSjnwDM8VEOlIMhLIM0sPFnxPEweUlSbI=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=WVyhUzcUs+7PPU+Bz8LN1I28q2AhmmlAXcjXTQ61b2Z4NWzHNbg5DjN8zdE2pAdWP
	 V49w7jYr2Ex32+CWIqe16Osr1UZBj3ARNXj9KlLtu1MchEf/ewfaisZjD+TDzDJjwm
	 l82lcb0ohdgeWVkU5+up9ko+f08cnW/fJOJEIp7ObAs4qV/0UyVKaL+bPzfT1KQ6wF
	 CL3hh02G5uCKNUJDbrtV6SliM4/DQr5/+9zfVsGzlGqYAcCECznZjpkbuXG4kI51WJ
	 bC93CLgJX11JDyaNh271HsSdqCItDI90lDtg3nBruaSN5iE5qVeeZfDW6q/6ySsEHJ
	 e5bM04sgZ74iw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2133F40A5B;
	Sat, 19 Dec 2026 22:42:15 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 7F059105
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 22:42:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6339D812C3
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 22:42:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XBkFeh3FxsDX for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 22:42:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org F313C812B9
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.1;
 helo=smtp1-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp1-g21.free.fr (smtp1-g21.free.fr [212.27.42.1])
 by smtp1.osuosl.org (Postfix) with ESMTPS id F313C812B9
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 22:42:11 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.1])
 (Authenticated sender: ju.o@free.fr)
 by smtp1-g21.free.fr (Postfix) with ESMTPA id 0BEABB00535;
 Sat, 19 Dec 2026 23:42:08 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sat, 19 Dec 2026 23:42:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 23:42:08 +0100
To: Alexander Shiyan <eagle.alexander923@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261213185427.3241073-1-eagle.alexander923@gmail.com>
References: <20261213185427.3241073-1-eagle.alexander923@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <583d09b0f437471ec5bbb0f570b1d689@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] boot/barebox: bump version to 2026.11.0
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Julien Olivain via buildroot <buildroot@buildroot.org>
Reply-To: Julien Olivain <ju.o@free.fr>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 13/12/2026 19:54, Alexander Shiyan wrote:
> Release announcement:
> https://lists.infradead.org/pipermail/barebox/2026-November/058143.html
> 
> Besides the version and its hashes, the way the architecture name is
> passed to barebox is updated. Buildroot still translates two names the
> way barebox expected them years ago:
> 
>  - arm64 was mapped to ARCH=arm, because barebox kept both instruction
>    sets in arch/arm. barebox accepts ARCH=arm64 since v2020.05.0, and
>    since v2026.08.0 ARCH=arm for a 64-bit build only produces a
>    deprecation warning, which becomes an error with a clang toolchain.
> 
>  - powerpc was mapped to ARCH=ppc, because the directory was once 
> called
>    arch/ppc. It was renamed to arch/powerpc in v2020.06.0 and ppc is
>    kept only as a backwards compatibility alias.
> 
> Both translations produce byte-identical images to the names they map 
> to
> (verified by building p2020rdb_defconfig and multi_v8_defconfig with 
> both
> spellings), so pass the canonical names and keep a special case only 
> for
> x86, where the kernel-style i386/x86_64 names need to become x86.
> 
> The rest of the integration is unchanged in the new release:
> 
>  - barebox-flash-images and barebox-flash-image are still produced, so
>    the default image installation path keeps working;
>  - scripts/bareboxenv is still built unconditionally and
>    CONFIG_BAREBOXENV_TARGET still gates bareboxenv-target;
>  - CONFIG_DEFAULT_ENVIRONMENT and CONFIG_DEFAULT_ENVIRONMENT_PATH are
>    unchanged, so the custom environment support keeps working.
> 
> Note that barebox merged socfpga-xload-2_defconfig into
> socfpga-xload_defconfig in 2024, so a configuration pairing
> BR2_TARGET_BAREBOX_AUX with BR2_TARGET_BAREBOX_AUX_BOARD_DEFCONFIG =
> "socfpga-xload-2" has to switch to "socfpga-xload" when using the 
> latest
> version. The only in-tree user of that defconfig,
> terasic_de10nano_cyclone5_defconfig, pins an older release and is
> unaffected.
> 
> Custom versions older than v2020.05.0 do not understand ARCH=arm64, but
> they cannot be built with a current toolchain anyway.
> 
> Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
