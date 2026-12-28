Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B51C606A689
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 09:41:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=n/zYTs/s
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5814380B97;
	Mon, 28 Dec 2026 09:41:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LJV2xtVPV7TY; Mon, 28 Dec 2026 09:41:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 7B09980B84
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798450877;
	b=OcKU5vQLa3cti5qi9lYxyv6ays9CNe9PjHd6tb14A7UzMcyswQxITpDF+RFi5YoK02WS
	 ymeu16VScV9Y57QVCdMvUYuqzJ2XzIdjgUl+oWA2/AzfaSVq/DflscwFtHjaVRqJ6iZex
	 83XbTAniDIBvWGDbN14/TTcNlhasw9wx3sOulA7Nq69HvRl04V2WsHx8qUB/85vYl0DmE
	 uMt74KzJcXQnTgqQUnKYp2MY/LtjaR3lRH1a1qahh1h8hWL1uYr2mFRCmgMPdwFvK5o89
	 sGo40wu7TyjvgwMCSlp43yWGuQNTKx4CEuqzA8mORAm0ZOgode+kc+WgqM5etr2CXMQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798450877;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=exhX/B7V1cdYc8L3TLdGW7me7usnDNy01GsoCnNFqhk=;
	b=GINMnHrXcZgFeqKrNukBd4nkTwWxDUTvuPB+y10/yyXUTI1M4BKUgYCJ0g1ifklqfxUZ
	 +v3gek+Lzgc71PBahcS1ik1VaZyqrBbdUlXwKbzTyoxw8R/tDO7KvnzkofVPSX01lYtNd
	 Ox2oDAa9HqhiMgnK2HIA7hEyD6cFeESj6oWBb1l5L8JsZEQfVH4rgRMAcoVFHpvynT4SL
	 IWIYW9bp1W7iU+VOANxkwlP45AzXm3iPkVBPop5Rnp0YzHJWkQKufm0yWKEP90LYARqyJ
	 lWl++3+ijhkcmRR2Wxm8eC3+BX4bTFCa3BXmnoyxIVnpJKjffeB/SzzVP7msMF+VOJA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798450877;
	bh=exhX/B7V1cdYc8L3TLdGW7me7usnDNy01GsoCnNFqhk=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=n/zYTs/sv6vPLgsMBSNuUCEH5NuIyn5DdlerAUANJfh11GQyzERFYrk0tvUeHI1sM
	 NQNH/K3Zosb/KNIA4puGBaW/+ckQ1RXGZlArzEJGLIkGmNd0oHyz5Sw1I26R6jQ5TE
	 tlm67hg4p5KkPY/egdc/APBEL3vCW1ODdTafqEgVibkep2le6G87OVcTW9kYIjrjmp
	 l1x4H3EfkaAK/Fasj+Gc8ga7oLLBUHsJ95lQPz4lBSnoGYxQ808d1YYY9w4c9BQ+FV
	 9dJgVojb3jH26K/hNZVSBSUkcje3Kt7DnVXI2pyKpCNyBWyClQRNsc1vOrZOyobbYs
	 0ydUcr2qAehgQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7B09980B84;
	Mon, 28 Dec 2026 09:41:17 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id E1F3E2A8
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:41:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D3F03605EC
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:41:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XxnWU2HdZEr3 for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 09:41:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org E10D3605E4
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E10D3605E4
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:41:14 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 914C1C12D59;
 Mon, 28 Dec 2026 09:41:11 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id C585260776;
 Mon, 28 Dec 2026 09:41:12 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 6241E11550051; Mon, 28 Dec 2026 10:41:11 +0100 (CET)
Date: Mon, 28 Dec 2026 10:41:10 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Jorik Devreese <jorik.devreese@barco.com>, 
 Thomas Devoogdt <thomas@devoogdt.com>
Message-ID: <azIushuFF66V6Toj@windsurf>
References: <6a4cf38cedcfdcce654ac19581917a11a8a31ca2.1798024579.git.giulio.benetti@benettiengineering.com>
 <f3fd0f6a5b006e02e53b16b3cf4f7ecd2866e6c5.1798024579.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <f3fd0f6a5b006e02e53b16b3cf4f7ecd2866e6c5.1798024579.git.giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2 6/9] package/sema-linux: enable the MFD
 core in the kernel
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

On Wed, Dec 23, 2026 at 12:18:09PM +0100, Giulio Benetti wrote:
> The driver needs CONFIG_MFD_CORE, otherwise the build fails:
> 
> ERROR: modpost: "mfd_add_devices" [driver/adl-bmc.ko] undefined!
> ERROR: modpost: "mfd_remove_devices" [driver/adl-bmc.ko] undefined!
> 
> This option has no prompt, so it can only be enabled through another one
> that selects it. Use CONFIG_MFD_SI476X_CORE, because it's available on
> all architectures and only depends on CONFIG_I2C, which is already
> enabled.
> 
> Fixes:
> https://autobuild.buildroot.org/results/39a/39ab5eb337540a0616a8ff9b254d520c6bb26355/
> https://autobuild.buildroot.org/results/31b/31b500c9bae5c38ea73f2030417d4ce3fe02019d/
> 
> Fixes: 562171bf8560 ("package/sema-linux: new package")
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
