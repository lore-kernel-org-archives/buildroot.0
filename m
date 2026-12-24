Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 047FC606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 11:06:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=X34hkk9n
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CE92F811C5;
	Thu, 24 Dec 2026 11:06:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id b_2hZxIVyjz9; Thu, 24 Dec 2026 11:06:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org F178D81182
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798110362;
	b=spW+6JiqWCsVhE0hOht9oEDSNnkkQFyTbV8uG2JcRA1zh+0wgC+IybT5GiENW4wchuCc
	 V16kFcFQCu1Rfpx3cI2DoFrkYTVxoPGqgfTwHkSFsfyaVh1wJjdiqhk4XdChoT0S238h8
	 8j2iVu7fp7bx/Wm6yC9WEsW/P+S8axF/muNdna9Y/h3w0Y1i9m9OcpZZXoOtAoSozMGcI
	 Npw6UFkxC+iBLxRZSlF0SVOhCHM5kv0FzTj77kHftH5K2V0ABQz4bBrgbyzpWXML7bhAS
	 0upduxb/WHjbH1+F5IaA3udq4bcf7U3THPKlnTGMTZX2RU7cHaKZeI4T8vA+0bfzvWQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798110362;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=EOA3HtIO6Kxdh3tVL2Ik90GDrzCz5O247GttiaAGpFc=;
	b=CnKX/i7SZlS77FqUh8TvmDiF2siQH0B+TplEYvnv/G51D/YPsV37/w/RvYiwo4e3Ur0W
	 tNOskUnNX/fwM37eaeRwtUQoFNMiktSLRL/EQJL2GRXn5u205246Fjo/VzuZCDlFkmSyz
	 pjy6BEqzd9FYLpvlgciYAkV7gSDsgG9/hMubAjpwP1oaZHCS0zkk256UA92RfEfU+ZqaE
	 hntoKNOgS//k8DOxfh7PYSho0zUv6w+Tl8+ArjVOqNz6D6Oy+L2Q4Snca9bkJIu5dxtB+
	 LYPsrg4IPRdElgjg+tLrSmCfXwTej2flm3mk8MbOGya0U19AEdlAg8PWaPuMIXd2y8Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798110362;
	bh=EOA3HtIO6Kxdh3tVL2Ik90GDrzCz5O247GttiaAGpFc=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=X34hkk9nr0ReJRpOevgnoRMPmfolxm9roVNubg45xc8v5HOABzye/dFpSb6zVth0s
	 SK2nMkGGdFm2x56oSkxSdru4es2twg0LOPEpN/IRVzPUUIo27F5GDlbEgFkA86Q4UM
	 R/nZ563AtufyyVUEkgrIZKQX5FqXkGG2kJU2HmnJfkVRAkgAFqiK15USZkQZhruQtu
	 WTbKHGD89piNbc8Et/uBvvarKYEGyt+Aw2KUmmKK/LtmxwygeUYf4E9k+VJp8IysEY
	 coRN6rGNQ6KpKm1+tHpQikC/BngtekVFvrvDaqNlhlcuteOWr2Nag0fOiIIw4L2PYL
	 7We3tptX+uanQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id F178D81182;
	Thu, 24 Dec 2026 11:06:01 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3F112330
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 11:06:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 3CE56811A4
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 11:06:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3-Wd4c95HbXf for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 11:05:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 67C6D81182
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 67C6D81182
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 11:05:57 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 750B11A1BAC;
 Thu, 24 Dec 2026 11:05:56 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 3B602604ED;
 Thu, 24 Dec 2026 11:05:56 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id E0C55103C0F75; Thu, 24 Dec 2026 12:05:54 +0100 (CET)
Date: Thu, 24 Dec 2026 12:05:53 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
Message-ID: <ayz8g3DR2cSm_m-K@windsurf>
References: <20261224080630.1883925-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261224080630.1883925-1-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 0/3] Disable the open source Mali drivers
 when using the Arm ones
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

On Thu, Dec 24, 2026 at 09:06:25AM +0100, Giulio Benetti wrote:

> Giulio Benetti (3):
>   package/mali-driver: disable panfrost in the kernel
>   package/sunxi-mali-utgard-driver: disable lima in the kernel
>   configs/olimex_a20_olinuxino_lime{,2}: drop the lima fragment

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
