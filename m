Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD014606A336
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 10:58:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=mzc7goDZ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 91EDA6063E;
	Wed, 23 Dec 2026 10:58:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gFsVrvxpjZAS; Wed, 23 Dec 2026 10:58:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3039F606A8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798023518;
	b=cqyxQprGkUvSaoEjt4VlcgTsq04eMgTi4VYNk2fCPEbNCwFxQQH9QY3Ac681qO9PFGql
	 QBif1bD+h7ATHHy7Ep9RQ/EMJxIii78Qz4xruo+d1RluiuSV+N0aVdAWq18iA9SRHgNBm
	 lSqTChVR80dYY0pKbFt4UpiFexvGxCc3xAFc2C4mQtw0B6RGFaBLqgDDZrypTvDcYmQZR
	 +mRqSoQUBjIqhT4G+FChjn62c3KZ8R5IYTHPY3zt3IS6mjw9AAML0tgNumiEF/ddYoz0i
	 T0KSMoOrLJUdgA4mv8JkyV5BDLnK8gMgiW0QyY9KEdDKpXXGW6/4+ufCCg8qmYZNUIw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798023518;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Byfpm4VOwWRUTZEcMV6AqfW4Pk9W78/64d7dkygGFms=;
	b=FA/q/PetECFdJ0G3J5THtSOvLL5B7RZDTXDpgi3TUVKRPEYQ+ttXy8t3iSESDTFW6y5a
	 LK+m93julh9OZalt3mUVXsXyc6uwv3QVmI1Bp7Y+pWoJMy9r0364YXs/v1W42s6cCHQ8x
	 cEloZbdOyIRfhQ2Vd1LX0z7U3wonhDr5CA0Ph/NYiB9QN9OFGSamZ6jUqBVVrcf2KzRv2
	 0gC++DiTdsoMTxiMjlwswZGi25jcKpuKRQ8e1tjnH6+hvQw2O6e0+BDbAoZIgXiAiHtbi
	 ZJtEzo5kRoM85m6D1/tFg/j0sGG17Iw3k7vgafyrvyrS2cYc1VI/q/lAEkn1bn1OXTw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798023518;
	bh=Byfpm4VOwWRUTZEcMV6AqfW4Pk9W78/64d7dkygGFms=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=mzc7goDZIMXSvUaKoeMiLINup0Z+SKicVfX7WFCj5IJ2imjglcIBJYJMhBhln9ZJt
	 ruzBSVat8NJfghG4mQpSLRR1Z8oaQgTJN++nYzNTu8MkKsVU9dRyC/Cvr7K1MyigXb
	 7Zu1lxKfFoTjSfyiMQCFJ1AYWoK9hztYcJHlViFHD+KknMqy4YT3DgMbrZcGUv9pQD
	 P1Bg7YFgaEoO5M6Vx9n/0NBpSQtCNJZ0q1mV4Z320CO+5enWUY5/lUu/zbZN/USOYR
	 g8ElgcPuz1xQ970GnJao56FIHBza+FF0CGXLmNxSr895B2PfXMlC1YSps1TWcuzPXY
	 XRe5o01hXRTtA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3039F606A8;
	Wed, 23 Dec 2026 10:58:38 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id B05A02F5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 10:58:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 99C244046A
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 10:58:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XXdDm1kIKaYF for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 10:58:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0B29340450
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0B29340450
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 10:58:33 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id C397AC0D605
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 10:58:30 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 7F9B46088F;
 Wed, 23 Dec 2026 10:58:31 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 1AB57103C100A; Wed, 23 Dec 2026 11:58:29 +0100 (CET)
Date: Wed, 23 Dec 2026 11:58:28 +0100
To: Josef Schlehofer <pepe.schlehofer@gmail.com>
Cc: buildroot@buildroot.org, bastien.curutchet@bootlin.com, 
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Romain Naour <romain.naour@gmail.com>
Message-ID: <ayuo0tsGOPKHX5G0@windsurf>
References: <20261223101351.7934-1-pepe.schlehofer@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261223101351.7934-1-pepe.schlehofer@gmail.com>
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
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Josef,

On Wed, Dec 23, 2026 at 11:19:05AM +0100, Josef Schlehofer wrote:
> musl has been disabled for PowerPC SPE since 2014. It supports these
> CPUs since version 1.2.3, so this series enables it.
> 
> The first patch fixes an older bug on the 8540 that I found while
> testing. It affects uClibc-ng as well and can be applied on its own.
> 
> gcc 8 ignores --enable-secureplt for SPE. The second patch only enables
> the secure PLT for musl, which does not work without it, so nothing
> changes for uClibc-ng.

Thanks for your patches!

Interesting to hear that you're using PowerPC SPE on P2020. Turns out
that we (Bootlin) have also worked on the same platform. How are you
dealing with the fact that SPE support was dropped after gcc 8.x? I
see you're patch gcc 8.x, so I assume this is what you're using, but
with software evolving, there's more and more stuff that does not
build with gcc 8.x and it will get worse and worse as things move
forward. Do you have any idea/plan on how to continue to maintain
support for PowerPC SPE platforms with an aging gcc support?

Thanks a lot for your feedback!

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
