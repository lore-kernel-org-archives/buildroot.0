Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB457606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 15:16:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=IJ3KlIX2
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id AAE4040586;
	Sat, 26 Dec 2026 15:16:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rRGcCcUENG_r; Sat, 26 Dec 2026 15:16:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org B7ED840578
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798298211;
	b=HUlApKStBY3acU+Yyc8URLckys6TWpR5DMAUzS1Ln6ixm0qaXKR5ntNYyHZ15xmReVuY
	 ZW4EddkX9HAgDF0PYs+siplQTTiFyT/7i+Kgl3BhEZBSBb2SnLuWXsuiBJx59ZmpSi+Hl
	 77LVUtqFZw0IiO18OToJ2txIXdkQK0gIjQ1qTbXqajB6mCyDKqQWTDlWuYbI9HIloQums
	 pA1q/zUEOQ6fl8C+pRWq+F7GsvEYEB2Hlm/QthX0ys6XdZMceTuLDsxGFsu27MRNO90qK
	 0rkIJITtw+5gcbtG6ka5oGFevdHL1hVlTZBqmB1+fAP1Mal/VzvDMy/Tc+AmVxe57yQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798298211;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=LPDz20WGTgB75pJPa+fHxFbRh/lIt/8AZS0TWtLL0dY=;
	b=rNjRlGbM+JXfO0PC6On70pCLPfkS1rgTQ7aXFPEsVj/oISWbatgSukgqggSrh88xUL6P
	 uX69K0RPtMcUg8Wb9NMcSgh1z/vizyv9StGLX150q9pUjt6PdLbs6aQ0Si0iZl0U0aJyR
	 DoTCIXyRXLR3wX3z28wRbbH/LJusPSFMlX/w/mYcbB5YAohF7gaNRZpyVZyPVGrAy0fcB
	 Pl/tEgCaTtyPDY3NRjC11pqNLfWAq9TVog0MAk50Dgn8n1oKSQu2c3eVNe9KWJcPA21ZK
	 Gn0wdKNbLBdaocIlzRIjUb6F5UNOw8I6Wx03xotVeQZNoey5fr5Ppw9OBioBfHq9jBg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798298211;
	bh=LPDz20WGTgB75pJPa+fHxFbRh/lIt/8AZS0TWtLL0dY=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=IJ3KlIX2uafwI1P0lQRAQs5oPtyL6NdRJSuK1TBci2/cvTxdP7Im0PNAFSFh/o17G
	 C9JJBJAYnhxvJ3AZRhlrt+puynfvc5kLAqFp+S5OOhKk4DuaV/dejCcs0gSOpACfVP
	 kErM5RFj1xybBQFP1r1m+1+DfCLZteXMaqRpoIMSFk1ecE1Yso080II7Tt+aTjj1+C
	 Cygbnd5MLFhA/Kn+au5tiNfJt8fMS6O1SaGNygPILfE1Y84ehVGHQyshi6shhtRz1C
	 4dzBwxdyGCYJVt5n7DJza4EJHMcKS76L4oRuNQPT4Hfha2aPpi0ZWH/XZjAqftoxW8
	 yIsEALox8kzpA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B7ED840578;
	Sat, 26 Dec 2026 15:16:51 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 62E4275
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:16:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5487740578
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:16:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TwUycQOwE4RU for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 15:16:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org EE4C740577
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp4.osuosl.org (Postfix) with ESMTPS id EE4C740577
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:16:48 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 8BAF04E41AD1;
 Sat, 26 Dec 2026 15:16:46 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 60FAA608A6;
 Sat, 26 Dec 2026 15:16:46 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 4D25411550051; Sat, 26 Dec 2026 16:16:45 +0100 (CET)
Date: Sat, 26 Dec 2026 16:16:44 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org, Fabrice Fontaine <fontaine.fabrice@gmail.com>
Message-ID: <ay_aV_qOfN1of7Bz@windsurf>
References: <20261201133147.1851009-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261201133147.1851009-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/i2pd: fix build with BR2_STATIC_LIBS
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

On Tue, Dec 01, 2026 at 02:31:47PM +0100, Yegor Yefremov via buildroot wrote:
> In static-only builds, Boost is built with link=static
> runtime-link=static. The CMake config files installed by Boost then mark
> the libraries as using a static runtime, and BoostConfig.cmake rejects
> them unless Boost_USE_STATIC_RUNTIME is ON. i2pd forces it to OFF on
> non-MSVC platforms when WITH_STATIC is set, so it fails to configure:
> 
>   CMake Error at .../lib/cmake/Boost-1.83.0/BoostConfig.cmake:141 (find_package):
>     Found package configuration file:
>       .../lib/cmake/boost_filesystem-1.83.0/boost_filesystem-config.cmake
>     but it set boost_filesystem_FOUND to FALSE so package "boost_filesystem" is
>     considered to be NOT FOUND.  Reason given by package:
>     No suitable build variant has been found.
>     The following variants have been tried and rejected:
>     * libboost_filesystem.a (static runtime, Boost_USE_STATIC_RUNTIME not ON)
> 
> Add a patch that only sets the default when Boost_USE_STATIC_RUNTIME
> isn't defined yet, and pass -DBoost_USE_STATIC_RUNTIME=ON in static
> builds.
> 
> This issue has been present since commit 96f10934763e ("package/boost:
> install cmake files"): before it, FindBoost searched for the libraries
> itself and found them regardless of the runtime variant. It therefore
> affects 2024.11 and later, and 2025.02.x since 2025.02.
> 
> Fixes: 96f10934763edd7ca781de44c6a7cc9e915e4cff ("package/boost: install cmake files")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>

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
