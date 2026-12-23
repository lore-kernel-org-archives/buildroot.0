Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F1D0606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 13:22:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=C2V+BUrT
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0A4EC6070D;
	Wed, 23 Dec 2026 13:22:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lvlszQR84RqD; Wed, 23 Dec 2026 13:22:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0FCFF60ADF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798032175;
	b=SrYyB2uet/u52+XycdY3tGFSGWIytWFh5et0JP5jq0fpXSSP4FxFbqbEPlYv+OBTZ81K
	 gAkF6rzrmgC2LoWReYmTSm9PNnsA4DAntlOOTCSYXw6yulLTjSnTVR1NQ8zy+PO55vW/x
	 43uvW0y74ir8rIYUAfrjC4aH0dp8FkvT+HgmtEkQp+Jg/njO0yywZ+BSNIU5hV86pa0VC
	 EfAYHKXGK69bzwg1073ERS1gGQFNnCdmay1zdShrfut5QPRq8b+9EW0FkSBkDcWFgvue3
	 fs56xaDAsv3mp1AyZqNcTIopwyjbW/rxtpuHFZ51ASl2wGDj5lnkuni3uaSrRe6b1hg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798032175;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=g4+YSo/tVwgNR4431nC4FHXs7fza0A3TIzED5Rsj4Ho=;
	b=P3Fiwbw5W9vAyD5WA2QJbl1qKK0c/eMhac2bWhQ90HzPKwNXVG82yN1kgioUnz3LDvP6
	 0ubVvyEpfxShThOZ4tz74wU5hBsB27UGsVu8ez+2eUMSSqFDO9uROHX9somaEk/EkBDuI
	 zFkhkXbHdy3SFKl23Obd1ZahaGpRMaEkmTijVxiBYbOAQjntnDFt8bXz4qPvnZvMwUqIS
	 5XqXJMbHVdH9x5iuXSM/PDjdMra6RsXK87fJrZxMbe2QcodFA4mecNKLr1IDuciMCUf3C
	 QRU1kVZvHtOnuU9Nh3MCUHAjhyv/L6vSHr/5CimG6EnJWyqSLaOnQJdeg934qYOJqww==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798032175;
	bh=g4+YSo/tVwgNR4431nC4FHXs7fza0A3TIzED5Rsj4Ho=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=C2V+BUrTb5gA3o4vF2ebh5gLr/IQHO2Kn84eahOsXw4CaFqBuj1Zm2q1yYLeEgqev
	 Dc2HKprurTC5pUiHPEcCrOvy70ojF8+gW5htnxUUtNdWliHIe5EFLI+JZf52/wBOog
	 4YljkAfcKITi1Fg7rlL/bia+N/deeI6XJksr5tHzha3DI6C2fZkJsObAxIar6dF+A1
	 VqsdWMMWNMn0KbACyG4Ruhmw/6TwkYciSKEXyB0SnpyG/s9Mfu+rsjgsQUv53Qt7tY
	 xL60+zdmM/RvicROGCOs2Df3r6Y2AgWJ3E69a8g9uQhyFTK8S9AEJJou01KgZ4fged
	 lycuzqBBcWdTw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0FCFF60ADF;
	Wed, 23 Dec 2026 13:22:55 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 91254D3
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 13:22:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 82A0440B3B
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 13:22:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LrmCPC-6c6So for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 13:22:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org CFE3240AFD
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp4.osuosl.org (Postfix) with ESMTPS id CFE3240AFD
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 13:22:51 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 9B3934E41A1A;
 Wed, 23 Dec 2026 13:22:49 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 623836088F;
 Wed, 23 Dec 2026 13:22:49 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id BC3B5103C1A9F; Wed, 23 Dec 2026 14:22:47 +0100 (CET)
Date: Wed, 23 Dec 2026 14:22:46 +0100
To: Josef Schlehofer <pepe.schlehofer@gmail.com>
Cc: buildroot@buildroot.org, "bastien.curutchet@bootlin.com Giulio Benetti"
 <giulio.benetti@benettiengineering.com>, Romain Naour <romain.naour@gmail.com>
Message-ID: <ayvKfYhqHzVckFyG@windsurf>
References: <20261223101351.7934-1-pepe.schlehofer@gmail.com>
 <ayuo0tsGOPKHX5G0@windsurf>
 <20261223124042.69645-1-pepe.schlehofer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261223124042.69645-1-pepe.schlehofer@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 0/3] musl on PowerPC SPE
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Petazzoni via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

On Wed, Dec 23, 2026 at 01:40:42PM +0100, Josef Schlehofer wrote:

> I have to admit that maintaining SPE support on the P2020 is quite
> time-consuming, and very few people benefit from it, since not many
> of these devices are still around.

Indeed.

> AFAIK, John Paul Adrian Glaubitz was one of the most active people
> working on the powerpcspe port in Debian. Back in the day, CZ.NIC
> even hosted two Turris 1.x routers as build machines for that port [1].
> I'm not sure if that's still the case, though.
> 
> I can certainly understand why upstream developers want to move on
> and take advantage of newer compilers and language features,
> especially given the number of security vulnerabilities discovered
> almost every day.
> 
> While AI tools can help with preparing patches for various upstream
> projects, getting those patches accepted and maintaining them in the
> long run is still very time-consuming. I don't think that's a
> sustainable approach, unfortunately.
> 
> In theory, LLVM/Clang could be a way forward for SPE. As far as Rust
> is concerned, I added the powerpc-unknown-linux-muslspe target back
> in 2024 [2], but I haven't tried building an entire system with Clang
> yet.

In the context of Buildroot, we're clearly not there yet for a full
userspace built exclusively with LLVM/Clang though.

> For now, as much as some people might not like to hear it, I think
> the most practical way forward is to switch to soft-float, which is
> what OpenWrt does with GCC 15 and musl.
> 
> That said, as long as Buildroot still supports GCC 8.x, I see no
> reason why we shouldn't make musl available to SPE users as well.
> 
> Out of curiosity, how did you deal with this at Bootlin? Did you
> also end up switching to soft-float?

We use gcc 8.4.0 for now, as hard-float is quite important in the
particular context where PowerPC SPE is being used. The thing that
saves us is that the user-land on this particular project is
relatively simple, so we don't have to build much modern or
C++-written software that would typically need a very recent
compiler. The question is of course for how long this will be true
(even the Linux kernel sometimes bumps its gcc version requirement).

Best regards,

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
