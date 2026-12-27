Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A065606A31F
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 21:00:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=hvxo/KTo
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 76FAD80863;
	Sun, 27 Dec 2026 21:00:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1QRSjFes9py1; Sun, 27 Dec 2026 21:00:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org A99B180868
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798405219;
	b=OOmPiuXhwqMIVROeuvyymQyfzWaukcFwpjNrGI9nuc9ijlcQqE1syq1D7tDSmMInrTUy
	 JnWcJP2JWcqyJaHhDv7SLpD2OkM88XQC1KSOiX8yJSLNocbfsdOl1TDtn+yBV0O21tEEm
	 bPLj299x1opY7xZKQ7CEoMgCn+vHbZdvWCb0nn6+PYq47D9IUqqmImTOntyk4o/sa0HRC
	 5Z7iy+gDd4w4AHzAFqdrt9vP0qLC10lJMGRfrCC3PYRVF4Uumn9v0hcdh1j9qYRrk5HlI
	 fTygJplS9E/dBBuELvk4r4pTdvcxfZoGnKjfYFIPbyDneDvToo2xMcI8p4Y7K/anBpQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798405219;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=4rvC2gIQvNXDGdq9KGr/bfJsCMiKpOEGV3sfn9If+gc=;
	b=HdrSL0Fkvds7JN0LLpeIMnGdmgTGbnj4uCxh3DzvdIzqdVG7gXzRc6QbkurziHtRZOvZ
	 rNF+ZsE4/PKVXTrJ3UEYT4x/pjLhrbqyrssgnKkMITZrl59IMakvSwTDmoNozuEyjW6Rz
	 Q/XKMJtwuXH0tl4rtFl2I2zAZnJw7d17tZB2LqYdxhbDFZP9J2hmQtT868cLjkPwCvbdh
	 ol0idhMR/l4a2trqF92cDFsWc2n8z/7G5UD2HeLhuzOj3uyedf+xid/MzbLmXeKoaFx5K
	 l9+MgdDqs7Sdo32rfyurjfh9sxdBTaFTwf27MfHqZnL6dLiwKBaawY2BnG89i2mV0tw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798405219;
	bh=4rvC2gIQvNXDGdq9KGr/bfJsCMiKpOEGV3sfn9If+gc=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=hvxo/KToWjMDeM8lkIb9dmiyu3iGvLRoCW/FbjZUhVoleZIv/CQ+1ucsU5lRr8pu4
	 d8HuWtGqRPLN1FxiULTTbPa+QPO3TgsrHSklRpeqplBxj4Bh3ndlIFippEpcsJRHAG
	 fO53W94zSCo7M3slQtwDwoArRwkenpiccAhwFK8tXkOhwa0M0vUwTOjzqYGMBDJlGH
	 1EPbWu3ATqqFv+VgLYhNARN0eRZpdOL1C9bAxp6RA74KMaeRTVkZglezzlq74FdCbu
	 ET0bLrc3v8pTAVZvbeh2okpRtovq6ycxBEPlCMbKPSDRk7JgTFh8IJ3Y9+dsnWw9Xi
	 a+7nDMgnbTw/A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A99B180868;
	Sun, 27 Dec 2026 21:00:19 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 91E2643
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 21:00:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 77BFA605D4
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 21:00:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9i7SIrrV_I0c for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 21:00:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 6B022605B1
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6B022605B1
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 21:00:16 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 5F5791A1C64;
 Sun, 27 Dec 2026 21:00:15 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id F3898604C9;
 Sun, 27 Dec 2026 21:00:14 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 1B04A11550051; Sun, 27 Dec 2026 22:00:03 +0100 (CET)
Date: Sun, 27 Dec 2026 22:00:03 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Bernd Kuhls <bernd@kuhls.net>
Message-ID: <azF8RxfrrHru-rxw@windsurf>
References: <20261209214312.3307129-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261209214312.3307129-1-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/wireless_tools: fix build with musl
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 10:43:11PM +0100, Giulio Benetti wrote:
> ifrename.c uses basename() without including <libgen.h>. Recent musl
> versions no longer declare it in <string.h>, so the build fails with
> GCC >= 14:
> 
> ifrename.c:1816:15: error: implicit declaration of function 'basename' [-Wimplicit-function-declaration]
> 
> Add a patch including <libgen.h>. The upstream repository is archived.

Should we drop this package, then?

> 
> Fixes:
> https://autobuild.buildroot.org/results/c5c/c5cbfe5392ca03fda6d0957c29864d6a2b84e0b0
> 
> Assisted-By: Claude Opus 5.5
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Applied to master, thanks!

Best regards,

Thomas Petazzoni
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
