Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2867606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 21:16:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=FK6rE/GD
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7F320405C4;
	Sat, 26 Dec 2026 21:16:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0RlNa99ojMdO; Sat, 26 Dec 2026 21:16:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 9F2A0405CD
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798319813;
	b=RhKcZvdLQ0kdJQxSHohJUQNI2gBwY6eFPQV4Dw3CMBuC3s+vJSnMnQMCvbwfD4Yrhbki
	 ij7Ik2s1SuuEXICgPd30ktsuM/ybtEZjGC5TUh6fc5E0C5lfvy7JdakCTOo3ZVBuS5Y4W
	 G3JuKuGMHLWi07rZXahJZKKIi+ln+X2LevTVFslB7gJvIVSINTxMmCp2tiCpl4XCQC8K5
	 FCeZ8DbiS4WfjFi4Iv1BKbCfI22tfxo+rjrDvW3ZZaNLNtuU0Mwl1hutphDS9l2/DqnA/
	 H5ln3fXxBipYoCvNSEA6jezthOSbUBIHKIKQfgWMkxYVv91UQ9a+WNbcPVjtYVADIHA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798319813;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=jsS7xBdZvoDf9YgKQR4fRAXIUqWquvK2BUOPPvui0Tw=;
	b=SBgsUxW8cYtoC9IQ6CstH6mbLOh8ZZZ2cDE78L7jSUNql/Wn9osKFVipWAkhXIb4iN6i
	 g13b+CSHIGx1y/KUj/kRsJZuDwIJFiC7K90P3zm2dZRLhITz/LYPXdd16SZLe+xscvuy9
	 NLBhB9A1QAoeF4LzLIMqLUT1WDHbMDbPYaU9QkvPlWUUM6U2vMK6yYP8GHKDCb4LYKfhp
	 c1fRDAQYYj+ahnq5rZLVdYdsQDxJ83vmK+Z8rBOLsjVEFR9wWhElAo8qH1IPqP9quUGcH
	 ebMxAFEz+tLqJlfphh9UgYoQ+EASGCjT5JcKp52SVdXy0CO460M/098kJY2tzChJSSg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798319813;
	bh=jsS7xBdZvoDf9YgKQR4fRAXIUqWquvK2BUOPPvui0Tw=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=FK6rE/GDTTNnTefmm+JP7b3sYk6hwyCxX8A3OZAcz+iXeNBsojKQsroCSVa/L/WOR
	 zDQUu5h9px1qu4rellQ9hSIihnaAf7O6kxT8LsDvbUQlslic2b0WwWZlwxfqXXhygB
	 EaOXNl0MgVvlMC4W9Jfhyh37Q/TTRS148uHc9s4HIaPIEfumI2BXMZzCGZ899Hvrm8
	 PpCn623GX3iRs+v/Cm3f+JTAH5G4cJVZjaKGPoZNg7GcLJWnwhOHaIg8xEgsV4d+16
	 hkXz2EtFfpCQVKabx3EtNeHtBgKlDsH5N6nUGaQDa4UTmdjrAnRtC+cO1cma9qpUCX
	 EDfFTAKi0qQ1g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9F2A0405CD;
	Sat, 26 Dec 2026 21:16:53 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6B39775
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:16:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5BF54405CD
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:16:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IleQntjXUoiJ for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 21:16:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 682DA405C4
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 682DA405C4
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:16:50 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 732B74E41AD5;
 Sat, 26 Dec 2026 21:16:49 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 42AD7608A6;
 Sat, 26 Dec 2026 21:16:49 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 9597E11550051; Sat, 26 Dec 2026 22:16:48 +0100 (CET)
Date: Sat, 26 Dec 2026 22:16:48 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org
Message-ID: <azAuvUVS1FkgbdAI@windsurf>
References: <20261029110111.560829-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261029110111.560829-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/madplay: remove package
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

On Thu, Oct 29, 2026 at 12:01:11PM +0100, Yegor Yefremov wrote:
> madplay has not seen a release since 0.15.2b in 2004, and the MAD
> project is no longer maintained upstream.
> 
> It now fails to build with musl toolchains, as its bundled getopt
> implementation uses old-style declarations that are rejected with the
> C23 default of recent compilers:
> 
>   getopt.c:400:21: error: too many arguments to function 'getenv'; expected 0, have 1
>   .../sysroot/usr/include/unistd.h:127:5: error: conflicting types for 'getopt'; have 'int(int,  char * const*, const char *)'
> 
> Rather than carrying more patches for a dead package, remove it. mpg123
> is a maintained alternative to play MPEG audio from the command line.
> 
> The libmad and libid3tag libraries are still used by other packages and
> are kept.
> 
> Fixes:
> https://autobuild.buildroot.org/results/89e78429da964c08c91f51d3df5a477746649cc7
> 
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
