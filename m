Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E892B606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 16:35:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=EvB/f43d
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id BE1DC40A76;
	Fri, 25 Dec 2026 16:35:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JQHIC-OTjr8Z; Fri, 25 Dec 2026 16:35:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org E0266408E3
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798216541;
	b=nIQZbmZmWOKiBJ4Ee3YYXq+mgKxkRcB+pB92aiIHMpyU+a1Rm6+Dp5QhNLoRuHDc9W4w
	 2zy2FBNQDo2CUZxspqLY2eWQHPMkNnktd0LwcyWAApD7UZaC4V/dAfKVlTzA4bauIYrvM
	 KCbLOpgr49DPpN0HZ40AgoqilMgNm86Tr05yKiTP+tAanoeEOlH5dUcNY0izWCa0nhxQQ
	 IaYIJ8e9mH3TjO7WxxnbSNozc6yCsTItzy13MHq6YQpHC0fHwQm9vr56JH/D8ozRJKgCA
	 FAM+Yyop1L1O5Rkdg97p8VgKSzuOGE4nLjbOL9WYiyfjZqylg4f3pnwSUxG2+Z2DJPw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798216541;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=vrJTb2ERpx462ruIgM3OmHMkRjdmVJuyIYPdbFSqi1Q=;
	b=LjgOGkSRGtBjIeBOdhWgEkjzuHnxnKwagMiZ6591HGkUC0zJp1iqc+gBjl8RwobBEGny
	 IYf4Q/xHAI580jzzUrlmMnSIaZb+tmuRU5cTOg9BuwwBP2BeEDnI1Qo1od0c11DRZhLUp
	 VqpyMWSi1DjHvVxoNRK54OU+Q012RtbRigrEWt+AwjTsIZN4yDBoZ8ZKqVbW17XkMD9vS
	 ilh0P+0+zvp8+cVyq49eU8MsSZBmTzY/hP+qag5aJYbICtnds3LjKivG1iqVWH5j7S+eZ
	 2n4mRgnlxGG6smAb8vWzZ3mvPXFySl555t5wFq+UN3P/KEH8kFd3QupIjOITNqThd0g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798216541;
	bh=vrJTb2ERpx462ruIgM3OmHMkRjdmVJuyIYPdbFSqi1Q=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=EvB/f43dLeEQESYSk3k+owYU3UceYmWwuUs8OYHsjhtuBM9jmow9FPmP84pv4iqCE
	 D8mWXWS+ewBu0tr8+uJgreH4m/Mc9btGj4Xkj++nO0UHb7QGtEbUZ0BsB6PDHWK5gL
	 DYENtEG50vk7a+Sj+6ym4ef450Yo33mVxL3GhZwGRVnHigtBFHkY4iYrKnd2+dcUUa
	 oQPxUHuwOdXv9VVmDFMXwz6MqDfeBWY4b0UEbgOBeqh4Hja9qTn5ejIpCZ1TqY97ER
	 Xczy90XZ6XPyN1331cSxAShCLwfkm9QP+kvZQolDK8av/F0sCaI+paCun/2vAGYexM
	 HsT8JM/lRhGdA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E0266408E3;
	Fri, 25 Dec 2026 16:35:40 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0A73922B
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:35:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id F019E80AD0
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:35:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IJoaPFzMeMgB for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 16:35:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 1284980A8C
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1284980A8C
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:35:37 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id ADAF24E41ABA;
 Fri, 25 Dec 2026 16:35:35 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 79CA2602EC;
 Fri, 25 Dec 2026 16:35:35 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 09ADA11550051; Fri, 25 Dec 2026 17:35:32 +0100 (CET)
Date: Fri, 25 Dec 2026 17:35:32 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: Adam Michaelis <adam.michaelis@collins.com>, buildroot@buildroot.org
Message-ID: <ay6bKHj8XtEXQ53I@windsurf>
References: <20241104-feature-linux-kmod-build-from-staging-sdk-v4-1-69dd47edc4ab@collins.com>
 <ay0wNqDxVNPlO32z@windsurf>
 <179815464567.3095649.128723400452733201@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <179815464567.3095649.128723400452733201@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH RESEND v4] linux: Install artifacts to
 staging for kmod build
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

On Fri, Dec 25, 2026 at 12:24:05AM +0100, Giulio Benetti wrote:
> > what about contributing to upstream Linux a proper make target that
> > installs what is needed to build out of tree modules, which we could
> > then use in Buildroot?
> 
> I agree. Linux already has scripts/package/install-extmod-build, which
> its Debian, RPM and Arch packaging uses. A make target around that
> script could be a good start.

If the kernel already has a script, then why don't we use it? I was
talking about a make target, but if there's an existing utility script
that does it and that we can call, why don't we do that?

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
