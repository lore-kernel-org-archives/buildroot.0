Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0539606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 18:25:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=dsbfNB5F
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 89E8E6062C;
	Fri, 25 Dec 2026 18:25:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tq29P_yEueOk; Fri, 25 Dec 2026 18:25:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org AC26D60639
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798223140;
	b=SdQ6omipkw1uGoLn2GsjzA+xjJ6gzEpF6s7Q6WGCnw9qNl5YuwlqBQ1FCfdJG9VsZXc8
	 A96ftahQ8JtgZN9eFLhk8zNPDBiX4g7+qvEn9S0Ny5nl5ZSiT5e/T4wU9lhc63aggsKrr
	 I08Ze6a6PX0qcmaCjbIFtA5LItFMoTIvcy0MXxhImgOGU8tBJIpWZAMvspNZC8Rwg7A3M
	 iiUNzWs+xDIdLTQ3TrVX8daMz1O/o7E8jBRgGwTQFz9KasLO6f76g4WBx7W4d/lTbAr3d
	 dgUpAu+F1E1AwS4szKnj8y0GfGYhThJVxMsY4H3i3DaHaBfz9jG/7XGbaUaimE3wLPw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798223140;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=3Y8lvyYuut0y2R3Ja7JsDgsI1AhGlSktNc1wPbflvAk=;
	b=VgT7kBIQPGkkGGXBHl3TqzqyF1pTaeAbCd8/VtvR2l2Uwc+D4+BFiYig/MmJ0WihTY7R
	 SlJ5kHumHNGqeFgI9jhauSSh6Fdl5V7UvpzDopMo3X3ebZfb0svP6LC385QCVV7RZFiBP
	 haFRrDHir5+nT8lBNcn4Pjx6+bMOF8/YQHLR+GjFcsVP4TKkQ2DoXcZWnloHxDajZ+lnh
	 P8HMTXaDrvDr4gPu9Pi+GAv8rLVzmsQhCHJyMFhX3bUH9DulaGiHX77k7okZMB3L17/Ph
	 aO6rvqLx09DuOr0Ebnob4hwasry9BfaHEF0ajEWhTaCCTF+CbFLRVtzcKobRG0d3Y0g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798223140;
	bh=3Y8lvyYuut0y2R3Ja7JsDgsI1AhGlSktNc1wPbflvAk=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=dsbfNB5F4N4bF0JRl3PpnnYJEW046qDBMwlqKQXS7x1Xk8Yy+bXFsLozcpYWl18gG
	 1hFDtD1oT5FKgMHEg6zV1/7nQkK4x+m/ZK5xl+aJqiiVtxkKAF330jy5TEGlftdmbL
	 xJBBExvM/Jm1tUhziNnb8fgmS+C34WLTmhZgr9ZnVJMutUeK7wgNM3Ho2kJgXShuZW
	 jPL2bHAj1gaDpDyVQCf7vEuU86IaWBVgLSluiQXkLr2DBn0L/aPeRrQaz7gd5JLkH4
	 g53C3l3CllcBfm4o76MFl1CpEdorLup+S4psIlj5LlZemzR1X3/dhvQ6NYYjuTDmMP
	 Gsy7VNASAUrlQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id AC26D60639;
	Fri, 25 Dec 2026 18:25:40 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id D252D266
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 18:25:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C32C980CED
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 18:25:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8SohjgmbqOjz for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 18:25:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 06B5780AD0
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 06B5780AD0
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 18:25:37 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 7CA434E41ABC
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 18:25:35 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 40B9C602EC;
 Fri, 25 Dec 2026 18:25:35 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 0FCD31155006C; Fri, 25 Dec 2026 19:25:33 +0100 (CET)
Date: Fri, 25 Dec 2026 19:25:33 +0100
To: =?utf-8?Q?L=C3=A9o?= DENIEUL <leo.denieul.yoshino@gmail.com>
Cc: buildroot@buildroot.org, Vladimir Oltean <olteanv@gmail.com>, 
 Maxime Leroy <maxime@leroys.fr>, Vincent Jardin <vjardin@free.fr>
Message-ID: <ay60shw_bS-JVwlk@windsurf>
References: <auIW8EW-9Qo0NFXv@skbuf>
 <auyinlA6m22X6x6P@leo-ThinkPad-P16s-Gen-4-AMD>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <auyinlA6m22X6x6P@leo-ThinkPad-P16s-Gen-4-AMD>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v8 2/2] configs/lx2160a-rdb: new defconfig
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
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 05, 2026 at 04:37:02PM +0100, L=E9o DENIEUL wrote:
>  DEVELOPERS                                    |  2 +
>  board/freescale/lx2160a-rdb/extlinux.conf     |  1 +
>  board/freescale/lx2160a-rdb/genimage.cfg      | 40 +++++++++++++

I really makes no sense to have board/freescale/lx2160ardb and
board/freescale/lx2160a-rdb side by side, it's impossible to
understand whether those are different boards or not.

I assume that if you did that, it's because you really cannot use the
same extlinux.conf and genimage.cfg between upstream and vendor BSPs?

If so, then perhaps board/freescale/lx2160ardb-upstream/ or something
like this, which at least makes sense. Right now have just lx2160ardb
vs lx2160a-rdb is super unclear.

Also, while at it, could you migrate both defconfigs to use Bootlin
external toolchains? This is the new "standard" for Buildroot
defconfigs.

Thanks a lot!

Thomas
-- =

Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
