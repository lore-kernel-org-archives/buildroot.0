Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E825F606A31F
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 22:40:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=a46D0VNl
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C261D404FF;
	Sun, 27 Dec 2026 22:40:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id D-iNxgtJYyQe; Sun, 27 Dec 2026 22:40:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org E68A140525
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798411215;
	b=HnXr7j+1Q2hb71zg0UlZ8bhPW5ccKnB0c7gT3JuZziFD4zuiJqeUcq9O3IKskGV5NHOD
	 oafUEZrKuEl3dGqtTFO4/GnII43QUle6mC5o7XivLZbZioLpdO+eyKSZPbKiB9hpXet8W
	 03yzzfze5SxkPEvPOrHZKpRJr4omVY2uZ2QXE3/uuUJvfKRocYZ/mCSkFMGbIummOt+5p
	 5fWOI6x80HGZ+FOu52o104dKTBS9uAb+FfKGPE2hyFJ5m2G3Sg3vDAu+TVJK0vH+W7C1m
	 TQ1B6jve3MiS+Pq/Ye+jPU+0Z4k915ndiY/NuHPckRZAiiFGfAPdNSApgVRw44yOLRQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798411215;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=6t+naFsFirUa64fVtXSy0/cFLvGWCKtio/VJ2cp93eM=;
	b=AwO+5f3oi/Bh4ezm/pLYQ+zsF2FjzJBNI2lkrZ3GOYVxxiBxgkYMWRbomFBN8oUtrXjs
	 nXQG+V+IVwPL71kne4KnsOrU4pxnp2x2wyBkxjyJSyJUJ36lguPp6v9CfvKcvFZ3Ma0hi
	 vMl2HdQ/gUOEibHb208kXzqNHn+FaDm5cYESM5tf70Ne8xLkjn28kEpBNOSIwF8199JDu
	 h9ADI1n0nuP93a+6ZCJUaIyLgOySt9bn5j1RPvuxPZUfXLQlWb1PxfttoeJL/uktjwHOY
	 3PCKb8FRPRrGiA2dDdr7YVqbVvcB6Xb7mXtz2Grf2fecwfySb0Oc/V6KCbrSYVsQMmg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798411215;
	bh=6t+naFsFirUa64fVtXSy0/cFLvGWCKtio/VJ2cp93eM=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=a46D0VNlH9sbX+gBUvMtb6VaoCJOCjUiqlXeRqTOtROUs2dQbuflkYd2zrB0jgH7B
	 B3QjrC2MLvjQxjgogQJRzzLXFl3vwqGfdr+tAgX6vY22dqao22302M+TZFI/HoNOap
	 /fL7GPE2XvPRV0Q+miNDx9Wt/+lY7RlVnmtI009PMGoqCn3dyVjvH7Z5+45L+ePs0b
	 qoHe30nAGQAlBNXovQEJFFTN1q3tjW3SOZyL774h/qnxcoZsT4Z7qk2b8x9Nw9RXFB
	 T413mcbmqe5JivTVMIbaIlqZmowacdMKc+VKXRWLtiwPrqICWmxAgi+S9IiGLCCVeW
	 ol/UOhO/Tq3TA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E68A140525;
	Sun, 27 Dec 2026 22:40:14 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 8D3EF7AA
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 22:40:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7EBE1605D9
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 22:40:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Fxi0ZyEu_niU for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 22:40:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 89306605D8
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 89306605D8
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 22:40:11 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 4DDFF1A1C66;
 Sun, 27 Dec 2026 22:40:10 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 14531604C9;
 Sun, 27 Dec 2026 22:40:10 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 755AF11550051; Sun, 27 Dec 2026 23:40:08 +0100 (CET)
Date: Sun, 27 Dec 2026 23:40:07 +0100
To: Fiona Klute <fiona.klute@gmx.de>
Cc: buildroot@buildroot.org, 
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Romain Naour <romain.naour@gmail.com>
Message-ID: <azGTNgA7Zknu7Ope@windsurf>
References: <20261215135247.1198535-1-fiona.klute@gmx.de>
 <20261215135247.1198535-4-fiona.klute@gmx.de>
 <azFXcS1T86wW-8Br@windsurf>
 <41f76555-48a4-41dd-8855-215096874e1a@gmx.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <41f76555-48a4-41dd-8855-215096874e1a@gmx.de>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 3/3] package/binutils: configure with
 --enable-deterministic-archives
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

On Sun, Dec 27, 2026 at 09:37:14PM +0200, Fiona Klute wrote:

> I did look at flags for autotools etc. Some might listen to ARFLAGS, others
> AR_FLAGS, but it'd be a mess to support all build systems and custom hacks.

Yes, manually passing the flag is not going to work reliably.

> A wrapper would be even more intrusive. Setting the default is the nice,
> simple solution.

We already do have a wrapper for gcc, g++ and a bunch of other
toolchain tools, so it wouldn't be really any more intrusive.

> Anyway, what's the issue with external toolchains that we don't control?
> Those who provide them make their own choices on whether they want to do and
> support reproducible builds or not. Buildroot users who don't use
> reproducible builds won't care, those who do should go complain to their
> toolchain vendors to do what's been best practice for years (as without this
> patch). :-)

That is a good argument that I'm willing to buy :)

> Yes, and for two reasons:
> 
> 1. The same one as for everything else: Reproducible build proves that the
> binaries are exactly what they are supposed to be, and nothing else. If
> anything that's more important for toolchains (because they could attack the
> host system *and* sneak something into the finished firmware).
> 
> 2. So it's possible to reproduce an SDK that matches an existing hash file
> (given the same config & commit). If I build my own SDK I don't want to have
> to update the hash file for a no-change rebuild.

OK, good points.

I'll apply your patch then :-)

Thanks!

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
