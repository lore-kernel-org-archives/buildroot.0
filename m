Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A477606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 10:30:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=NrOh26ir
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0B25E80AC4;
	Mon, 28 Dec 2026 10:30:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LIWUiT1Pa3qa; Mon, 28 Dec 2026 10:30:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 2310980A9B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798453822;
	b=NbillXh6nmf67VW0Ao+q8c/tMOk1ubLrVlKsjgyN41u/04tIjqAZt8LhxZ6uWdvRiM2x
	 DUOD/XY+nP4XzPUbMqmMv7dghCi0K5EUQaDAAgOhRgIPCSO998wwwFW45Xu/3M9drai7E
	 1/Ha/R/bu3w6mZyAKitJbOAT62E23HSXtdiyMOrEB6K6UU1h1XEX+uh4D40yOBJds2PTp
	 pv/B2zmQC8DK1sBBa7gH1sI4ZnFQ2cBrHIZKzth3+oDDBAOqseqDWKV5154JLkMtLyMiv
	 uTEL6jP2CtbaaSs3IBhtUE5BiBKSolM6D8BnzMMnzqoDRFt8Sy1M6THHryGuwR38IOw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798453822;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=tXq+TTMx40DSl5aeAHLmmfvzytQulpEqnKm/tlYrcEM=;
	b=W/LOeWA4xlqhah3N+rtjKojhNNM+LMj8CJuLHdyou0NhGKGJ/BKdTb6IRTsQkERYTzwb
	 0dR4UetZwWs1n4SyNt39BtBjU5Ln0227D1RuBlUef4jSYFnUsDxhND4nH4m17O2gIdHyB
	 LO7li4LShFaeJeAhipYTkjNG4knD7oWoGesrB85Pjvng2va5d3M7pzgV5HNytNy6/sbrE
	 wuqlDKukChXUtdIGIbmDFN30ngeAibLuttoma9a7gYOXySv4GHIHq6JpquxuEEHK/EaAP
	 Zf5k2u4dM4eKBThuszkfyHyXEj005mne5n9FaTTwkGSCIaSNQsa1pjIoLC83CU9cIDA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798453822;
	bh=tXq+TTMx40DSl5aeAHLmmfvzytQulpEqnKm/tlYrcEM=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=NrOh26irB24swCGU28JvhPJtQe+W9Ih2JXZGx/Lj1w/bZqgygOfQJAfwpseX/cjqa
	 aUaiZgCKAROcLhhkGU7rELLGq2lQecOX3oY1CtO+0j+BGnRIdGcpRuyrsEgKRK4kQT
	 H+r8+eXQlYTk2IsiDBFch3dzKtmseoArLq64CiwvISxFGfyqKChgeKtr3CpDOQ67if
	 M0Oyi7wd1MXeTUY2Pwz9bbGTApBCHvRH8w2cmipnPGmMGO03vbhn3MGROXZRWFryiW
	 0L36hx/1fs0V+XNUxtah9f3jup3NlM9+Wyo5qTv6vs6MKjd9w7KJmd8Gqu99cHrmHP
	 UPOZ5LMYyX5qQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2310980A9B;
	Mon, 28 Dec 2026 10:30:22 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 62062D1
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 10:30:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 475E180A9B
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 10:30:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Y1YZHGA0ltHJ for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 10:30:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 4588380348
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 4588380348
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 10:30:19 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 6393C4E41B04;
 Mon, 28 Dec 2026 10:30:17 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 26990608D0;
 Mon, 28 Dec 2026 10:30:17 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 623EA11550051; Mon, 28 Dec 2026 11:30:14 +0100 (CET)
Date: Mon, 28 Dec 2026 11:30:12 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org, Julian Scheel <julian@jusst.de>, 
 Bernd Kuhls <bernd@kuhls.net>, Simon Dawson <spdawson@gmail.com>
Message-ID: <azI6JzpJoSlLff9S@windsurf>
References: <20261105132258.1868556-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261105132258.1868556-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 0/5] package: download VideoLAN packages
 from download.videolan.org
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
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 05, 2026 at 02:22:53PM +0100, Yegor Yefremov wrote:

> Yegor Yefremov (5):
>   package/multicat: download from download.videolan.org
>   package/libdvbcsa: download from download.videolan.org
>   package/bitstream: download from download.videolan.org
>   package/dvblast: download from download.videolan.org
>   package/vlc: download from download.videolan.org

Thanks, series applied!

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
