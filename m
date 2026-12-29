Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6128D606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 21:00:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=kSyLYYWY
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3655D80AA0;
	Tue, 29 Dec 2026 21:00:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F5gHQhkcX8zJ; Tue, 29 Dec 2026 21:00:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 5012E809A7
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798578053;
	b=NdTCQ1oEUsSgztYyUlooiAu4Et01ZIO6oyX5Gf2jxhzBGMS9CcxhPMOYiDR2zqt8+v/0
	 ethrP5KwmdANlQi6VwaIuIuHr+BBh5TV2DpAUH5dOxHvra1L3x3n7cdfClAEKI82sunIY
	 hGbrn9oI5tdwBZaMQMBzyquTmRH85GhtjpcFI43z14Ap321WhhwqHLgCrprQv5E4nalsn
	 fSOwuURrIIw1923wDvNB3z88wv1XsZgCTa7Hc1MdSfOXnvApfKA877n04rrASNR/40VYN
	 vtMMMSj6rSFP7Dv0wMrHt0qbtIy64uFdhH035IY2mOBnswVkmEoghs8rX1KEEShMKJg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798578053;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=IwZP3jY44XRlTbyuTmn7usks/qPRzbwD78ebBDYNm8I=;
	b=VY8dMeh6l/97aM0z8FwXfANzG/OdY5ho1yon4Pdhh97ZYLlb1n3h/pS37HZJrxpKgEOP
	 cQy1E+B9mBdN9Y9AQcRr2Z5y0tT6HegtZUuz/3NbF7AoGYNwSPyJP+Vffaagh2KEAOYXW
	 2mH7Owln7CYmtjcrPPQ/nEMMr9G83Ju0Vnt+Qu2Wm2GPQG9tK+r9hpM6YQogI1h2U5Vx2
	 8P76Woi7FsgC92mt8BoSIq2rVo6GIziGTG7pGA8/3uuSBlNFLn/bExExoH9LmHydDOGdV
	 WsGo1Ff4OvppM/521M4CcJhV7zt9tvYySntH5vczkyTnCCtc6G6tyXOY3hYnLITydgw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798578053;
	bh=IwZP3jY44XRlTbyuTmn7usks/qPRzbwD78ebBDYNm8I=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=kSyLYYWYj/cv2pTU6jRc/FmRlcfNtNUnXeX+d98MIjzF6+VIY8aweXDfsGbvasz/K
	 MahdM7AkGSnhssKMUWUlAMxRPFg6g/FDkkK+RzxUiGuiQk22Mt/Gbj9vTVSRRo1vFT
	 bI8QtRfjF/a3JpYntlyPZgQ1uxM3KGTgnc9RYOUXlRBk126CQxqH5oRQ84rDaOYjQr
	 MCOHmwAGOShYtzdmERV18DSE/dV7rG1WPwClTZQI4j/Cc/KJoCF6a1FN6gSiRPSTH9
	 cwr3rCWNyHjfJfBibWHme73zT7Lw83GlcFTfkA58RVQHGo8BUx1PDA5DsHCrI9Hkyo
	 ylyPyrSXNETaA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5012E809A7;
	Tue, 29 Dec 2026 21:00:53 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id BAA5E3E9
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 21:00:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 9FBB8401D4
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 21:00:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uI7IrhuPL3fl for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 21:00:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 8E6F940127
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 8E6F940127
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 21:00:50 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 9C2474E41B30;
 Tue, 29 Dec 2026 21:00:48 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 6BCCB604CB;
 Tue, 29 Dec 2026 21:00:48 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 2DDB51155006D; Tue, 29 Dec 2026 22:00:41 +0100 (CET)
Date: Tue, 29 Dec 2026 22:00:41 +0100
To: Thomas Devoogdt <thomas@devoogdt.com>
Cc: buildroot@buildroot.org, aperez@igalia.com, fontaine.fabrice@gmail.com, 
 gregd72002@gmail.com, joseph.kogut@gmail.com, ju.o@free.fr,
 judge.packham@gmail.com
Message-ID: <azQfXCEbmHzMZr-x@windsurf>
References: <85f2856a44d51d39836c38b1b475affd@free.fr>
 <20261205140310.2400263-1-thomas@devoogdt.com>
 <20261205140310.2400263-6-thomas@devoogdt.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261205140310.2400263-6-thomas@devoogdt.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2 06/11] package/libsrtp: bump to version
 2.8.1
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 05, 2026 at 03:03:04PM +0100, Thomas Devoogdt wrote:
> Release:
> https://github.com/cisco/libsrtp/releases/tag/v2.8.1
> 
> Signed-off-by: Thomas Devoogdt <thomas@devoogdt.com>

Sorry for the delay, it was separately bumped to 2.8.3 in the mean
time, by commit dc4e9a6040494996fc85adeef7a933d55bc41380.

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
