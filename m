Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 656CF606A31F
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 12:34:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=kLH2xX67
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3C02B60786;
	Thu, 31 Dec 2026 12:34:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pnzLDUgTKTUJ; Thu, 31 Dec 2026 12:34:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 60008607D5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798720441;
	b=UFAx+cj8fSoX/CcfZD0zdN6o9+WWVVpNN8UjyNgZpYRZB2n3FeOdADbTthnsd3sJgH3I
	 p3rQ0YIxPb/iEZtmNy7S2friObReKt8s4zm2J6UaPJoy/wevEOaeF1wcPC8M5OuHwjhZx
	 Jzkg3YLmNBY1Gxw6vM5hxaskTWEt6h6oOhjNpmDQQvpo94JTY2a8Hq9VBJzm1oDtTQTxE
	 1ayJHqc+LKgj3MZn1xjXGvo/L90o87gzUEgpD3ujBWzDFfT3xQ2+T2lBCalpHRI2M2vWq
	 DxXwoS48srLgd76ZuqIOjnDvxxNjqd0QHoaW1iu1lixp2pS0xKCQQaGPU3au9VXWlwg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798720441;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=T1GyXW1yQNtjl1aWcdzQm76KolDPKqKJFg5RLkC7kas=;
	b=C4Va5xyeS7Q7IOhEt5AlJ0I5GasZGNIE6pPjE/Qwde3J8Et9ysgwj/LrSGsPBqRbYI6U
	 Nekh5AxfjhcojqeKHh7bcj6k36yY+7rQxUTTkcVq00pOZ28d6Xco7VeU+FAE0/Q6gWAxy
	 7u5EaJOBwd+fdSP72thy04mTlY7/6HIXStrCAMmgpcOqhOwy9fFmGwvnbH49rS6h0Qtnn
	 PjsWrghKnMOOI+E+ZKAF8mCroo0vUiYh1sl3agnvvjLv/sYG2WEmuo1iZ2LOJyyWZENM2
	 +UkPfG+rtg6KI+X4PRvNbSd5aXPM+e+bNzqRvjVj/9LF3QRGBjyacFGgf0ElmJjesVA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798720441;
	bh=T1GyXW1yQNtjl1aWcdzQm76KolDPKqKJFg5RLkC7kas=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=kLH2xX67SVysS48Y9XjofSNRAsKQycY6aZCEWFKMOFLaNmsHMj+B3LpkfZgpnc8dt
	 mathyc4g+2mV/KwDNPC1N5YpP+/EHH6JPSPKmtK5u1Q39lciNTilbwJvnlrbGyxVdu
	 jf5QAZU59PWZELOZ/9SmzWqGJPEdzLIvxBKKfPXXUtoQn7RTIIg8LyvRwtwU8dYTx1
	 K7YC2tVv/tJcirB87F9pYvu/+PK1nMvCyhlctxgWgkBbBy10vT26OfoGpObKlMLv2/
	 XWOTrAUB9fk1YrCVjM93CpjHt0SYmgTmBXb/bsey0T3Jho4Uvrp9Q59TCD7pDdMNMC
	 EadvS1ZNp33vQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 60008607D5;
	Thu, 31 Dec 2026 12:34:01 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id A412A2F5
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 12:33:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8A46F80BA8
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 12:33:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Bq-8wT648WLc for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 12:33:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 4DC8180BA6
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 4DC8180BA6
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 12:33:57 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 5D3C0C653E5
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 12:33:54 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 25CAD5FB45;
 Thu, 31 Dec 2026 12:33:55 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 25AFE1155006C; Thu, 31 Dec 2026 13:33:52 +0100 (CET)
Date: Thu, 31 Dec 2026 13:33:51 +0100
To: Michael Nazzareno Trimarchi <michael@amarulasolutions.com>
Cc: buildroot@buildroot.org, linux-amarula@amarulasolutions.com, 
 giulio.benetti@benettiengineering.com
Message-ID: <azZLgkEirnNzc7g5@windsurf>
References: <20261230124832.885341-1-michael@amarulasolutions.com>
 <20261230124832.885341-3-michael@amarulasolutions.com>
 <azY4LrH3eSJNxnVw@windsurf>
 <CAOf5uwn_hgaNS4tEfH1J_TAsd6WZ9d2wdHWEu6rX8yzCToN_2g@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAOf5uwn_hgaNS4tEfH1J_TAsd6WZ9d2wdHWEu6rX8yzCToN_2g@mail.gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v3 02/29] sstate-cache: add deterministic
 package state signature script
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

On Thu, Dec 31, 2026 at 12:19:50PM +0100, Michael Nazzareno Trimarchi wrote:

> I'm collecting the concern in all the patches to address by the end.
> If you want I can start already
> on v4 and prepare a new series. Some of your suggestion was already
> integrated. I was wondring to keep
> my number of round short. Every time I have a patch series a need to
> re-run all full test and regression test.
> Are you ok with it? or you prefer to seen more revision?

Definitely do not "spam" us with too many revisions too often. What
you can also do is push somewhere a Git branch with the latest version
of your work.

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
