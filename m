Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBEEC606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 16:44:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=JfvKtumP
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 956AA40A74;
	Fri, 25 Dec 2026 16:44:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4PuqJF1bRQnB; Fri, 25 Dec 2026 16:44:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org B677740483
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798217055;
	b=CtNLVlO8J8wlenVufErJ/gG898Fx1khIsAGuJ4UqUse7L7+PpjdqfOhtWibYGUTAesKy
	 rFNtQlDeGZi+1hKp3ndKhLINrLUUy7pOvIyCv6phyuwmTYgDIF3D4l0EMLz4/0aRPrz9m
	 leCjGYd+VptEP0bqvjjsdl/ofqq5qNek/LzWlBLzIIMAj91nmrAuwhtsTrO0sYqs9cMV0
	 BXxRutGXCEDXabBF5l3NZBJHQ8O+YKLBidjVOoitlpv7C0VEOoWjVtbnIBNnYUqkYRIKM
	 hkOzE1/qlszyb5qA5TJsOHMryZaPSgn5eNJ6P0vavxJmG5egUaoyIFuvXVzFo6lZKNg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798217055;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=VFK7quIaDx9288EIROoelt3XqfqOjRnpxVfQ9U+uBak=;
	b=gkX2Q9YpePplhKcefi1eF98JngbL4dnbyjI+J2XqB8zm6cdaH/2rn20QOqOjG5bZaO62
	 b82BzB6RVdXYmvquXYmBfYP2JrZmHlW1GdjBgTOEUhuI/ZyhjA3OTmsngYHAK2wN+gZRI
	 g8+XLKGV9t5vnv/2asaMi1NhUOA2EpyHja03QRO8+x7spmer3in+zh+nFM7HeAmSpEJkk
	 vBB5QYf8G8jcBjT4G2yakqL/O+y8b/Lpc3XfzelOYg10mSoJJJTlK0ENLZEJbYvnFQMHd
	 7LT/pbOwbchlN1altcAN11RTU2JzD3szwWUzmDmwxl9a05xu7HGqtvMxZgby3v8t2LQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798217055;
	bh=VFK7quIaDx9288EIROoelt3XqfqOjRnpxVfQ9U+uBak=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=JfvKtumPqVCCOUwUiJjgb9+z5p5PAgsonKjPDraEbomOqNpKemRwjtPpxPVtRNI8D
	 npsrvMgiSwAqrbKOltZMKMvmxtp4LRJ4DhpmKEWy+YRTWoEBhH8KP5KowaD6ZUz6ie
	 Zhge+3ABdUxxk/DNvECaAnMLNZDTKuNoMde3FDH4gEmir4flEVe2zd0rednwMu5Js0
	 l9vgQEqoPWsJlfo6HR/6g2LBB7smTIBK+91jMZTdS7LO8eMm/tSndcJ0tdJITlSZJY
	 twFWijl8+RmblaWwd367gMVVvaaREfehx6xh+1ll2BzH0W1sdf6HdBMZHdw+cxXB+a
	 OryRXMP8FfHtg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B677740483;
	Fri, 25 Dec 2026 16:44:15 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 006762FE
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:44:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E6F886064D
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:44:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kgtjISEZ25hP for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 16:44:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 16A3A6060B
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 16A3A6060B
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:44:12 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id EDCDFC0D635;
 Fri, 25 Dec 2026 16:44:09 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id E31BD602EC;
 Fri, 25 Dec 2026 16:44:10 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 9F62311550051; Fri, 25 Dec 2026 17:44:09 +0100 (CET)
Date: Fri, 25 Dec 2026 17:44:09 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Christian Stewart <christian@aperture.us>
Message-ID: <ay6dSuP2hmeyaqdC@windsurf>
References: <cover.1797161636.git.giulio.benetti@benettiengineering.com>
 <f99405048e2d4b985a64dd91ec02f4c8ad1b0331.1797161636.git.giulio.benetti@benettiengineering.com>
 <ay6AFtX5KXHxqxps@windsurf>
 <179821579165.2548516.10492939204516067476.br-4745@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <179821579165.2548516.10492939204516067476.br-4745@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 1/4] package/rtl8821au: conflict with
 rtl8812au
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

On Fri, Dec 25, 2026 at 05:23:11PM +0100, Giulio Benetti wrote:

> Neither driver covers all the USB IDs of the other. I built both on
> Linux 6.12.123 and compared the aliases in the two 8812au.ko files.
> They share 27 IDs. Only rtl8821au matches 0bda:a811 and 2357:011e,
> and only rtl8812au matches seven others, including 0846:9051.
> 
> I tried CONFIG_RTL8821A=y in rtl8812au too. That tree is missing
> rtl8821a/halhwimg8821a_mac.h, and 2357:011e isn't in its USB table.
> 
> I'd keep both for now. I haven't tested the adapters themselves.

ACK, thanks for the addition research.

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
