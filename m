Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E06F2606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 16:04:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Zf88fS+3
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 376FE40668;
	Sat, 26 Dec 2026 16:04:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id M_kuJnMsJ4BR; Sat, 26 Dec 2026 16:04:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org BBC8D405B7
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798301045;
	b=jDyGIdlQM59uGIibIl1Qm689hTLhTNsB+BOXfJKCCobFlahV9DxExKIcg0lfuFKyJ0jQ
	 VrrQ7fRDPwTE6NMaw6zCU9Ryq4rWU2SGJNyBsDvJ4nawBUH33DuNNo00MPv7Aha0u+Q9J
	 3HuLjkMkulOAl9LZxLcm3yFvCmCuS9vXu36dnMYUS2dKmOgLBBTzARozW1UluLh2jauYT
	 mYYrAJh7IVCYnszV37jiydYd5onlWHCVTPyZtPafKYSOi/vlbc8COwaLUG4J4OTODw1G0
	 DvAq1phY/iYK/Nobwca/ZVSGoCNbdxRo7opWqHnWHjWGIcWstZ5SuxjHF9BgRBBdqzg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798301045;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=qizw8nmFKKUA2qn7UPh1JW6ThLDPz3M6qjObUP6oTcE=;
	b=EB7Eb/JxJ0vM4gXFzMspvuJzxyBvHOJHynIBQrBaiQ207uHuZ9siGgaX9W+uQ4miQ0DD
	 K7C0wHltDJSbPEIGD54086y7Ze7q07uKCGi6A3ejwjLAS4+R6gRBjajJZrF4WGgJNWTfx
	 zQMKZVM1g/5hOAEIWQuq8sgzOCbwjn0aru/N+kjEoA6OoPVeuaD6dct3tyUO4wqE1hulW
	 AzpQJVmmCc/9HqvmFgFMtTVAzPU2RUin3ETq+gzpaPfG3zL6SCAR8YnkZBkmYw/2v2W9v
	 InQ4WykvICvLxN0B/hqAFf8wHwHbl9pIijuDL0Dndj4HkKXOS+Dv0xNEQufDn2jVYQg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798301045;
	bh=qizw8nmFKKUA2qn7UPh1JW6ThLDPz3M6qjObUP6oTcE=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Zf88fS+3hSTb2TBsdG62hUA2zPiwjTw1mBhUPococ2PmhpHzo267GfUOxLkA8kZsL
	 Ok8frMEReWA7kNSn8CrKxiRBeMbL7UpgBA7Mqgc5J3hS7aKM66tzOpRu/9lJR+42fF
	 L5kTMYoYC5ybhRrPVUlNMqK2RckpcsH8oaf9r0mZEoEGE5wzjDOKp7IIwv5t1QbQzv
	 N6JNatp3idM9yj6gHxrgkjqfA/onPPpsNQejJDOBQD7v3Aq40e0dShPLS2DJEH8jO1
	 GSnxdoWYOI/VSPnFrEarrngTAVIZa9eGh0IKFPmre4cpKDpMYXhJq07pooRBHl22hd
	 d0G1tijehzuCw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id BBC8D405B7;
	Sat, 26 Dec 2026 16:04:05 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id A55D275
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:04:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 968EC400BC
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:04:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tkhV5jjt9rBG for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 16:04:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 87A0E40082
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 87A0E40082
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:04:02 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 6311F4E41AD1
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 16:04:01 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 2F782608A6;
 Sat, 26 Dec 2026 16:04:01 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 01FBB11550051; Sat, 26 Dec 2026 17:03:59 +0100 (CET)
Date: Sat, 26 Dec 2026 17:03:58 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org, Andy Shevchenko <andy.shevchenko@gmail.com>
Message-ID: <ay_i-r4Kdh103DMy@windsurf>
References: <20261119073315.2434687-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261119073315.2434687-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/iotools: fix build with musl on
 PowerPC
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

On Thu, Nov 19, 2026 at 08:33:15AM +0100, Yegor Yefremov via buildroot wrote:
> The SCOM code, which is only compiled on PowerPC, fails to build with
> musl:
> 
>   scom.c:38:8: error: unknown type name 'off64_t'; did you mean 'off_t'?
>   scom.c:68:13: error: implicit declaration of function 'lseek64'; did you mean 'lseek'? [-Wimplicit-function-declaration]
> 
> scom.c defines _FILE_OFFSET_BITS to 64 but uses the explicit 64-bit API
> (off64_t, lseek64()), which musl only declares with
> _LARGEFILE64_SOURCE.
> 
> Backport the upstream fix, which defines _LARGEFILE64_SOURCE instead.
> 
> This issue has been present since commit aa7217276d0d ("package/iotools:
> new package"), as scom.c already used this API in version 1.7. It
> therefore affects 2024.11 and later, and all maintenance branches.
> 
> Fixes:
> https://autobuild.buildroot.org/results/a20267e877a5365ff58a890b25ce591e6a9c0a93
> 
> Fixes: aa7217276d0da805229739b1ede8eb3a1fe365aa ("package/iotools: new package")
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
