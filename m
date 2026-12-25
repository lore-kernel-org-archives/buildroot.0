Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 017C9606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 13:37:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=FYkLJw42
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 32E3A80D66;
	Fri, 25 Dec 2026 13:37:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id j_DwY0WKPWF5; Fri, 25 Dec 2026 13:37:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org CD9A180CB1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798205868;
	b=Kw+ILIPEVuxRzePVdtbqoNWOx+hRLCWYrAH0BVVpGdwYXmiV5jo2o9A6KIWyqtlZPrgf
	 1iePzHO1y2r3/ac7v76SIUIRDTCkeZn86alZZOCO85igg/305h8Pq6fwHFvIlFiWKG2YY
	 G7RVdynuBNEPv3Ve7fFNN1Q9tDhR0vUey91oJUE8nOBlVk7A/nAEcauWW3TCKmjFpFmi+
	 GxHOSevIUtkBw5ciHfXqILcOYiQGAgEkRc1YdT/rr/7uKl4RF0TUw9G5KJjbORW2mEXA3
	 YD8RFYLvx2dx1pa00d75qFtO2SPewQl9xYCu4N+lIJCVRpkBt1QOA5K3+U6egaelH+Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798205868;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Tl0xyU4qzsKKRGn4LmoBhIz1NKeokxVqi9ZG49cOjNo=;
	b=sCll5kLx1Xi/THGWMCiF26BfBTF2rSmONwwydBel+nnqs6gviRiH0/PY3ZbBxoWLCPdr
	 /2hbjz+5FfXs+P3JSsj3zURiSdM5vwo6KteN24xZDNs80rrD7Fvsp51yokKSdU1UlgboU
	 T53QcMOL5lz/NzI0lUE1tP7gZ66ke8fz3vRsyhAaIQsTwti0W0nlZRDiPPFsLzQWgjz7r
	 o4/eo/k0LB3JTyv+bX1V0RQDq6Bm7yT7JB7ckJwKr8UGcCb0SBuDtThu3bUmrXHuCnJhq
	 g546cU1T4MIqTDqePJdi9rR+yoX4unW3WfEjhNdAxNlSgjN7OvAkDsoy4mFOCRHMS6g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798205868;
	bh=Tl0xyU4qzsKKRGn4LmoBhIz1NKeokxVqi9ZG49cOjNo=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=FYkLJw42ATMF7T+xhexi/flhh0YKAqKpcR6DlFIcUCP8+KBm1V8Y8nc9t+WmIIJqa
	 l8fOruBbo77oI3xIJebgq5aYj39iDdzXEvuK4kPxaJCz3y4iOQmiCB8NBGAMxBQ/+f
	 XnJ4uawFSsICiSlO+8e8q9BjQjhkbzm03rTVQU4UrjkbM9FcRfQ09ZX1IOBpClACRA
	 AcLtBUZ7LX7bhsWGoku31xj8OfSvbQJwrU20059UotaCgKhn1Idb404XXbwLpx+A3R
	 rL76xWmcBKSBkbOFBMFxY659Xt4+kcz23AmFCJqToUt2qtpyjwUsHrzmvaiZbXXLLE
	 CzSWJQAxPFHAA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CD9A180CB1;
	Fri, 25 Dec 2026 13:37:48 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4D8F76C
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 13:37:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 3CCCF400E0
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 13:37:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rywFaDhbNNTc for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 13:37:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org C20A640079
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C20A640079
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 13:37:45 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 9C6E01A1C08
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 13:37:43 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 5A70A602EC;
 Fri, 25 Dec 2026 13:37:43 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 838F811550051; Fri, 25 Dec 2026 14:37:40 +0100 (CET)
Date: Fri, 25 Dec 2026 14:37:39 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Eric Le Bihan <eric.le.bihan.dev@free.fr>
Message-ID: <ay5xjdUTksfW2aBh@windsurf>
References: <e2512ae62fc83debfd579c0e4e2e7ffff18be23f.1798024579.git.giulio.benetti@benettiengineering.com>
 <5239eeb1fa4d7a312a8c732f967bb632cb279449.1798024579.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <5239eeb1fa4d7a312a8c732f967bb632cb279449.1798024579.git.giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 8/9] package/xvisor: fix AArch64 build with
 binutils 2.46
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

On Wed, Dec 23, 2026 at 12:17:28PM +0100, Giulio Benetti wrote:
> The assembler no longer accepts the ThumbEE register names teecr32_el1
> and teehbr32_el1. Use the equivalent generic system register encodings
> for both assembly and inline assembly accesses.
> 
> Fixes:
> https://autobuild.buildroot.org/results/2a77bc3c7d628c697e16d6ce8a323b2c21076226
> 
> Fixes: 101997e334ef ("package/binutils: add support for binutils 2.46.0")
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Applied to master. I assume the generic system register encoding works
fine including with old binutils versions?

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
