Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5985606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 15:00:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=M+FCamse
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id BD93860A4D;
	Thu, 24 Dec 2026 15:00:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mPu5f1_pLGec; Thu, 24 Dec 2026 15:00:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org D6850606D5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798124456;
	b=M5gyyb4tEU2RM8ilZYJwLpPncea5NJ77fFQ+qT97hozHJoLJVXKJO3B0M+FO6cF6sUuj
	 f8/t6nKYHEhxPdU2PYkgySfZxF1qI2zNUGAwpt68xlyrD6o1F8VRg3PgDhIAr4Tc/3E3b
	 OTNalpVsljLSlgL/0fQLQejFRq0+5TWab0I2PfLtt36FvfbQ5MfNcll7e5GeM/aRUUy5g
	 Pxa+t0/v4wKhqcmOm6TFp2R2rn2kVS/kMpKQt9ZLzGWNoU0N6VMnJw/V9hMOgyRsaD3xJ
	 0JoubrdgXtWt/aHdA6LgX2vSJJlRGM2nO9vyVtSW+P0FCU6t+rAGNOM8jJEaC+MNdNA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798124456;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=2xSw4v6zaFEl4Xmjt1keMkKWWyuVCwjt2mdqn4iGzzg=;
	b=pOxI4EQ1U6Ho70H+y80/RCDQAFMw562CKmtJoOHIA/MpjN+WpkaQumU5Tt2868rgHf1a
	 v6NJGujetiyZukBdjTA1eidk0lYStjBAdNzlnBByL8cUGifBdz2u5Gcj0ME5uORcYN5lD
	 W4qEJOfax481zK4Lsh4InxiELwMIGIDdSOAScDozR4WOdxMtV/foNMY6bMbiIEitqnikF
	 YtxETcRoo28LPda4FdMM0wInctBb3tQKEuQe7OVBr6/jiqsdyLmwFQPvhmPZScWZhqdsA
	 6oD1vx2BKP/dOQRujFXnOF6pGKOzorTURl7mb9n9/ZVvZjrXiUX5ogMSADJL41/xICw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798124455;
	bh=2xSw4v6zaFEl4Xmjt1keMkKWWyuVCwjt2mdqn4iGzzg=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=M+FCamsewzQ9eRBNvV5MoIQc2QiaxaEVDi+047kZzNatufz/+qLVjoAAxVnhn2Hu2
	 tHIKqM+VezH9zVZNj9MmXirSPkN3pRfQoccCQ6Uq/l/8QjGP1FACNORbTrnyI1OMbV
	 xHZJ3nEVBGYYb69diT70OZm2QSt9wq/a/32gntZuCSEzOAc3nPqIbfo9R+1zxVTHYF
	 qBHDiKKZq3GiiQ6qN0lWKj8ltl+RNlGGSirYWgXK4XlQr84c5gdXFB9VWEI1T/HKnl
	 CkTUrt/uuAhaPyR5qQ4oG8/gaJmPM2DYIqApU8w41LoMThp83rV1g1+VOrkUww5icf
	 Su6T2C4d2Fd9w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D6850606D5;
	Thu, 24 Dec 2026 15:00:55 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 0E4612A8
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 15:00:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0B948405F2
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 15:00:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sj5RLETQ2PVV for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 15:00:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 26A0E403FB
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 26A0E403FB
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 15:00:52 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 4E1691A1BE7;
 Thu, 24 Dec 2026 15:00:51 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 1DA485FB45;
 Thu, 24 Dec 2026 15:00:51 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 03CFF115500D4; Thu, 24 Dec 2026 16:00:49 +0100 (CET)
Date: Thu, 24 Dec 2026 16:00:49 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
Message-ID: <ay0znfsvcZbiqJ7F@windsurf>
References: <e2512ae62fc83debfd579c0e4e2e7ffff18be23f.1798024579.git.giulio.benetti@benettiengineering.com>
 <5f25ef6ecec612a4befc3a091b49474d7a3b2209.1798024579.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <5f25ef6ecec612a4befc3a091b49474d7a3b2209.1798024579.git.giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 3/9] package/olsr: fix build with GCC 14 on
 64-bit musl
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

On Wed, Dec 23, 2026 at 12:17:04PM +0100, Giulio Benetti wrote:
> The positional initializer for struct msghdr assigns NULL to an integer
> padding member on 64-bit musl. Backport the upstream switch to
> designated initializers.
> 
> Fixes:
> https://autobuild.buildroot.org/results/01db8aed382ef9fbed10766b3d44f723c3745ef4
> 
> Fixes: 5eb0203cb05c ("package/gcc: add version 14.x")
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
