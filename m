Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D19CA606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 15:16:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=YtpjGeom
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id BD40E6060E;
	Sat, 26 Dec 2026 15:16:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id a9I9QhdQf8M2; Sat, 26 Dec 2026 15:16:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 7E0BE605FD
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798298200;
	b=OAdN1bPu66EmC4bGa94lh68FfMggkp/LMpiw8sscFBVCtGZg2Syw+X/66KecgXJLLyUy
	 Be0VuKn1YreTBpDlLRCY6sTq8IYpm9cqr2V7Atmm9xTeTmccBug5a3zvv6fA5oa9LLvBI
	 j4sKLVLjPcfMIt2sFm/SoHfR6BGgNSgPN160uZYOiIbEIwlYGvhFpkqNLwIVwJEY0BlAr
	 rwvRCuvqN1dLfG5g2rGoaaa4OZBSuzywBQyM+42mnuFZi3dZI7bgCPF0BShqboPxCOtEC
	 v2upl1d4drZEcDLjOuhvZgjbxarHJDvFzV6iqmRee+MyFtlKkwU1pXUSzK7OwKn6zRw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798298200;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=chL2WL5TictkrYwmKXbebqH5yJD/kYH9vU8pRE2bjFk=;
	b=ar7Rk6BxqUcenBdOp18fLMDd+UmKuDmERD0cqyJ/SGb+RTcv6bxYhUlQ9sLkF940RTn4
	 pwkZ2vYlSZtX+ffXj6iEmJ6m/zYcwELNVXw7X2+0SGr7VPcErb/j52e/dRTcUXOeLuLqp
	 CPORPYzwsYVuzk0EFWJeRmj115zoLhQQqHXJ/gz0mZEmRiSjAVwn6AnzasxhOYOZrGQhm
	 MySYf4NbuIiWYW+5P/sjKOiHQxdlYdgEsAADFZHMh7v4Y1Qb78SewIQlPXOAZZQeNVub0
	 JckV7VuiA6nWx2kETzV9Rs31AZI7T7HLpvUtTjeMoDlS01fB22n6CJb9FbHLUYB5RiA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798298200;
	bh=chL2WL5TictkrYwmKXbebqH5yJD/kYH9vU8pRE2bjFk=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=YtpjGeomW1q7erlCoMkMcBAkgUeXnQhk7jHck+XhGIfd2Jxye4rMuLEszyzIdHPKJ
	 Ht1jmTq4u1HvmovWtve3mE5KU+OXpz2WpMUqScJo131G2rdk7X3Y8RX/HBk79v0Jrf
	 vbz7jLXurEQzflXM2NXxZdBWN4bh+VTw27wEbSlMagq/SXKYQjZHE5qvrhhZy6p1th
	 fRVenyZR+GuHSmB4mCdrDQGxMbR+M2vzYvq/H3EJXyvS7C6DHWOvHnlT3aOJTLua6e
	 Ng3GCvbAQTjAmYxmuKC5yv+MNstyKaofEe0jcHznHvbwm29maaDQI40sOilnGhP78C
	 WRgPbrwDcGajw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7E0BE605FD;
	Sat, 26 Dec 2026 15:16:40 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 18C2C266
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:16:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 15F5980A8C
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:16:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Qq2vdNSIo9SO for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 15:16:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org A256380956
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp1.osuosl.org (Postfix) with ESMTPS id A256380956
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:16:36 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 17E9C4E41AD1
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:16:34 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id BD884608A6;
 Sat, 26 Dec 2026 15:16:33 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 0C5EC11550051; Sat, 26 Dec 2026 16:16:30 +0100 (CET)
Date: Sat, 26 Dec 2026 16:16:29 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org, RJ Ascani <rj.ascani@gmail.com>
Message-ID: <ay_aSXuRYw6PZ-9O@windsurf>
References: <20261201112236.1388853-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261201112236.1388853-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/azmq: fix build with BR2_STATIC_LIBS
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 12:22:36PM +0100, Yegor Yefremov wrote:
> In static-only builds, Boost is built with link=static
> runtime-link=static. The CMake config files installed by Boost then mark
> the libraries as using a static runtime, and BoostConfig.cmake rejects
> them unless Boost_USE_STATIC_RUNTIME is ON, so azmq fails to configure:
> 
>   CMake Error at .../lib/cmake/Boost-1.83.0/BoostConfig.cmake:141 (find_package):
>     Found package configuration file:
>       .../lib/cmake/boost_date_time-1.83.0/boost_date_time-config.cmake
>     but it set boost_date_time_FOUND to FALSE so package "boost_date_time" is
>     considered to be NOT FOUND.  Reason given by package:
>     No suitable build variant has been found.
>     The following variants have been tried and rejected:
>     * libboost_date_time.a (static runtime, Boost_USE_STATIC_RUNTIME not ON)
> 
> Pass -DBoost_USE_STATIC_RUNTIME=ON in that case. Building Boost with
> runtime-link=shared instead is not an option: b2 then links its own
> configure checks with -Wl,-Bdynamic, which fails with -static.
> 
> Once configure succeeds, the build fails linking the documentation
> examples, which are enabled by default through AZMQ_BUILD_DOC (the
> generic BUILD_DOC=OFF passed by the cmake infrastructure doesn't apply).
> azmq is a header-only library, so disable them.
> 
> This issue has been present since commit 96f10934763e ("package/boost:
> install cmake files"): before it, FindBoost searched for the libraries
> itself and didn't care about the runtime variant. It therefore affects
> 2024.11 and later, and 2025.02.x since 2025.02.
> 
> Fixes:
> https://autobuild.buildroot.org/results/976c3f01b83ca9167e2a67d2bb6f073ca0ccfaa8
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
