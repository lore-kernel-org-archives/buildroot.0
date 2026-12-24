Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D916606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 08:56:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=bTLq/FT5
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1930040D40;
	Thu, 24 Dec 2026 08:56:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ukP68TJ3Ir9t; Thu, 24 Dec 2026 08:56:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 33B2440B2C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798102577;
	b=e1oe7w/hq40YkJjhrMYqIH5+bINUrMGmHXrx478+X1GgmMBtaYjVAMVhUfPqZTBdZH9s
	 cH1HPyVTZs6YBuNRD9HChRMvG4p58n6XsWHU4UXvlqivNHoe23109B3OP05pB2iXvXRH8
	 h0AMi248vOrcJnt43l1uY7jRbfJE+RuUjISQ8m9pbeNh7PIx67bdKQG8JAdQg5c3sZvpQ
	 q678mi/eq9Ddm/LwSkgYOPUEFHyHlTS/2tJGm47aovuoVzJPPbqT3ZArd6GeRTJwWTPD6
	 W3tOdnYVUnxcxSCByDIW2T6x7oEXAnc1Zwk1NXQWdT/VzUIY3c38CiSV57ypgQnC9JQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798102577;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=hR6jMd/doROdeX8EWcingVhfT34Xd7PAg3C+5uuYnDU=;
	b=n2ZqQs1L5OxwlStboin/2jGXGzZq5ubs6diDv+UFT83frIp6pS3yI+019PxoNEfiAWfZ
	 EmB8CuRJo+vf8kOLUvI93BFF8dSB/gIaxPks6WLaqifJnggsaLYrATmpYFrrfAfZQ5GvE
	 0lOaGM6NM8MgXQe7yKTTwTi3f0GXF48Hy4JKGKGgrFJwIMS7KFKCiykCjdr8N1dWXCx7v
	 UrlQPIl78MiHNWQHleO1StJMcGVlVIlBCjnrZ/5opBUWfBvez8Ft+/l/e0b9pr3J9PJwR
	 YIT8j3lPm5TADtjFYJ3FCr0uqtwdvKMc6jl5Og1Rk7FzlLKvAsKH1M4pEosVjvtNR3g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798102577;
	bh=hR6jMd/doROdeX8EWcingVhfT34Xd7PAg3C+5uuYnDU=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=bTLq/FT5hao98O8ZbMHjNp0m5yzCt0aGCRfJGCW+RNyzYK4RGgmEE/UcchX+5uOM4
	 4GYi/j5H6iNUBzgNxV9edvA4QREzaVzbcOsKn2s0fy2LYWnBHHEoBsJUgXnJYBTgcL
	 F6XfyGqZN/gdSClEXRCVO2+PKoA62oPqy5jlv6r1QUiUrCkPnAWATjNwgXjRp5dNHB
	 kTm9N+J9Ye28+wa9UN13M3eAlcQ8OMqxoHfswMtHoh6dh86/j8yKrP6P8+T0p9GCNV
	 y7sWXwfzqNuwGgZE3ltJhn+uWVHW6zbvoJUYRmsbPpg2h/iXrZtRWMDI+dMNDNQeVl
	 MUHvdfJ2WfBlQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 33B2440B2C;
	Thu, 24 Dec 2026 08:56:17 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id C50EB1A6
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 08:56:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A9F3860B59
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 08:56:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MJWJTVR65BP8 for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 08:56:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 2449760B16
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2449760B16
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 08:56:13 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id B9BE34E4194F;
 Thu, 24 Dec 2026 08:56:11 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 901CA604ED;
 Thu, 24 Dec 2026 08:56:11 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 0E068103C0F9C; Thu, 24 Dec 2026 09:56:09 +0100 (CET)
Date: Thu, 24 Dec 2026 09:56:09 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Alexander Egorenkov <egorenar-dev@posteo.net>
Message-ID: <ayzd-cYTd556HQlw@windsurf>
References: <b1b07d25df0bbd4c0ad6d46f9f162bbf20d4d350.1798058051.git.giulio.benetti@benettiengineering.com>
 <75bcc3e0e82eb7f161d2513f73024f0ef8664a9c.1798058051.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <75bcc3e0e82eb7f161d2513f73024f0ef8664a9c.1798058051.git.giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 05/10] package/makedumpfile: fix build with
 musl and zlib-ng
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

On Wed, Dec 23, 2026 at 09:34:40PM +0100, Giulio Benetti wrote:
> musl defines PAGESIZE in limits.h. With zlib-ng, zlib.h no longer
> includes limits.h before makedumpfile defines its own PAGESIZE()
> macro. The later include in makedumpfile.c overrides that macro,
> so the compiler tries to call an integer.
> 
> Include limits.h first and undefine PAGESIZE before defining the
> macro for the dump page size.
> 
> Fixes:
> https://autobuild.buildroot.org/results/df234d6c61e4a7c841a894455f06f90be39245f6
> 
> Fixes: 6a1c376492d6 ("package/makedumpfile: enable build with musl libc")
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

I've applied to master, even though I believe this is still quite
fragile, with both musl and makedumpfile defining PAGESIZE. But oh
well, let's see what upstream has to say. In the mean time, your fix
is simple enough.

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
