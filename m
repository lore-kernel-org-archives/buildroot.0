Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 806FE606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 23:07:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ExihNls/
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 57B23406BF;
	Fri,  1 Jan 2027 23:07:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1SzPdJ-IGU_t; Fri,  1 Jan 2027 23:07:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 7A946406C4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798844853;
	b=AGqh24eHHJg2rEvHGfO20OUl48IP1u6rcabcENgmebTJ/dYFEcXTHMJL/rhsTsjE07xJ
	 JFW3kiit9jgdSjj+/5MII3UbL/idBJkcpvA/VdFdddtHvRZ5zQG1p4iKhKJ0z89MhtQuP
	 N+QbPXL2aVcDANXjNXH/2D2TwKuLCTpzkUY456JcTast4gIido5f7Xrz01OEiMVztvL6e
	 cx+egv986uOAXm6P1c1cmIEOKqlg6TvSO7zbNWEtBwTLdc9QJNRLkmrqG2wyAMmFQZks4
	 nUzzjHkxq758yVCCEmmdUWLTSLat2QboaKWtuA0bZRyQ0n+DGs94IQDqu0s9+qQCUaA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798844853;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=qPxM6VGX1cZsQeqm+IxI+H4/zgKMRmilqjwaCD35IaY=;
	b=TWmxMP30dEcODoxZX4BsPan4vvGXuuB3XND9vf56hq/NIPxjHzdMxMQ/brIDaSFC/bYj
	 ah+0zwJWOpDHDI9C+gonIIG78Fx0W6WwRJzPcO+vu3Ht5VlwYFHD025OyDduyO3vlIftS
	 16WOd7GVNqp0ukZ/drCldvfY2sSisB3byUhWyPHdsMav97Yjj3HixpkEZuK9iZkCz+NPU
	 +oi3zMjf857/ip22s69zbxA5An7KpvzBAo6MPT5HNsmobmIeq/muTS4oqFFqYLDXGi74A
	 ANoW2DQXPHS8+WAlxpCj8NlktRZ7kErr/U1Fxu+yXGV3IQOvXLIuiRZkj7P6Kn50C0g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798844853;
	bh=qPxM6VGX1cZsQeqm+IxI+H4/zgKMRmilqjwaCD35IaY=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=ExihNls/iMRZhHRQgnyp0Mltiu/gi7lTcUMNKp++tIPeUyL4Y3HCb8b+G6P3u26F/
	 Ex8jbEKwyc0SvJzt4R5qdKMVee6fwfDLeyDjwjWu3xNP+PnDa3GgpJZMz91xEMyurD
	 6bOzDQOEr3a1U0j0N1pLYMFupG75WcveElWy53o/DLz0yaRRJxGPCN1KEH6Hga+C6r
	 EN6ZllG1mIHoWaNHCqwWtt9sortu6FYK9VWjuD7QrCf3Kz5r29uAjGjYYHwY/4mJ5q
	 MaaOU4erSCpE5tFtdWaXASWcgmBPBBJ0TFZ7ldl2I15h824DOzUgZwlhPir19DT5r/
	 XExDnemv1DfcQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7A946406C4;
	Fri,  1 Jan 2027 23:07:33 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id A4F1F960
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 23:07:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8AE7E406C4
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 23:07:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wP1Gi2KHKcvq for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 23:07:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org B3281406BF
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B3281406BF
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 23:07:30 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id B6C574E4059C
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 23:07:28 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 8903B608D0;
 Fri,  1 Jan 2027 23:07:28 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 4BF2C11550051; Sat, 02 Jan 2027 00:07:26 +0100 (CET)
Date: Sat, 2 Jan 2027 00:07:26 +0100
To: Alexander Sverdlin <alexander.sverdlin@gmail.com>
Cc: buildroot@buildroot.org, Andreas Ziegler <br025@umbiko.net>
Message-ID: <azgxk06Ag5pAXB1M@windsurf>
References: <20261124225613.4085109-1-alexander.sverdlin@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261124225613.4085109-1-alexander.sverdlin@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2] boot/syslinux: Don't delete host
 syslinux installer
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

On Tue, Nov 24, 2026 at 11:56:07PM +0100, Alexander Sverdlin wrote:
> Build the installer properly with host toolchain so that it can be used to
> install BIOS bootloader into the target image.
> 
> Signed-off-by: Alexander Sverdlin <alexander.sverdlin@gmail.com>

Could this be sent in a series together with the syslinux version
bump, so that I know which one to apply first?

Thanks a lot!

Thomas Petazzoni
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
