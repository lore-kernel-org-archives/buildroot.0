Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63AE0606A31A
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 18:26:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=dvCGF4oU
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 33BE54059B;
	Sun, 27 Dec 2026 18:26:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mz-MWKMiJipz; Sun, 27 Dec 2026 18:26:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 527B4405AE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798395963;
	b=XBw5h2beZVrSfMFLT1pdN7Xuc9Oj7bH7HOpgoULwT7UolfDBu6q3/Rh4qG6Shcqx5dRs
	 t9fuo4e2EC6Mxol8coKioGA7zf55PkzyE9FbNE4lIOSdNVdpbQUy9vfbxeqjHOos+ILQj
	 zYsvQwF3gh8xyQ+iGbI5bhiwlLgE8DwWIyc9edOqetAtrKWMHq3CnpE2CX9aBZoSu0Yb7
	 +JxXEVz1nR1Je4rQlG4D3qmnycbJuZCCGKhwONIHql/X9Z6Qw0blDAR1CjIw8+B2C8LbY
	 e6BffPEfMYBlmmdG1iwVYopq1LSnVuaAQmUJAbIWuX+GOIPi9il91Lizeyy3YBjg3Xg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798395963;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=zBDgNeX5UP3jCfH6AEvrxEUozk0Ip+btmsEN7m1zHgs=;
	b=Yr0oLjYkhOxepm4Bxk/yI8NYJObV5HHI0L5LAwMWNvASejKCduz6r5aVDZUqOCYLQzPW
	 giMrnit8Mxkhu2ZdK/0sR2vW61okAOxfBfUi4Q3rXPQuhoSfztUHzaV4lT7JGXcamK4O2
	 fRLOSbDYADwj5sW9fwgxkxY9vF+rJ43cApjqQL8hBV3M6WO5nTNdM0glM/Ei4LkehV6kJ
	 F0ocOBov+j6SJ7yPFxHDXITd8LBkmEOb35R4bMZMd+cOLa2Phl0gwjCAXcZvf4dGpD+3T
	 zffEpWbRRJecEXca7BbuB1RCY0fTPTLHS0T2gcPUmBs5m1es5jpIxXqdJ5BM6FmCCWQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798395963;
	bh=zBDgNeX5UP3jCfH6AEvrxEUozk0Ip+btmsEN7m1zHgs=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=dvCGF4oUte2Ve5jvIdAI8H67hqP0Ma2Q3FOMzPNf26ChV041qyHmy580VtjtJ+9fa
	 UgH9d0q+lmUx1aM0U3xtMC2/77EwWh8wwXAxd2eHhNCet4vynbex9UEi3D/5ki3U3y
	 uMrdV7LlGCYUUAdcZOIZ3WAkoIj55Jc9Qk9mbxgX/BhQYPi+E4zlIOtnzs2snKy9h/
	 N3D53VhDwV409F+eAGqlkxWeedWZtsZlzx18wcqL1TRBct9ouAVKL6mV9cEngkLISc
	 HaXVbQky6zCcR4tWS9UT3pfq/x3EUaR7i1clYP8sflGINOS92qv4IlZ4M+Q/iOkaYE
	 5+1QzD+tzPJcw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 527B4405AE;
	Sun, 27 Dec 2026 18:26:03 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 3BE4B345
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 18:26:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 21B794009B
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 18:26:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZOC_el4zai-S for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 18:26:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 4FB814007B
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4FB814007B
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 18:26:00 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 11F66C12D45;
 Sun, 27 Dec 2026 18:25:57 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 19237604C9;
 Sun, 27 Dec 2026 18:25:58 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id AA06911550051; Sun, 27 Dec 2026 19:25:56 +0100 (CET)
Date: Sun, 27 Dec 2026 19:25:56 +0100
To: Fiona Klute <fiona.klute@gmx.de>
Cc: buildroot@buildroot.org, 
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Romain Naour <romain.naour@gmail.com>
Message-ID: <azFXcS1T86wW-8Br@windsurf>
References: <20261215135247.1198535-1-fiona.klute@gmx.de>
 <20261215135247.1198535-4-fiona.klute@gmx.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261215135247.1198535-4-fiona.klute@gmx.de>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 3/3] package/binutils: configure with
 --enable-deterministic-archives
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

Hello,

On Tue, Dec 15, 2026 at 02:52:47PM +0100, Fiona Klute via buildroot wrote:
> The effect as described in the "ar" manpage:
> 
>   When adding files and the archive index use zero for UIDs, GIDs,
>   timestamps, and use consistent file modes for all files. When this
>   option is used, if ar is used with identical options and identical
>   input files, multiple runs will create identical output files
>   regardless of the input files' owners, groups, file modes, or
>   modification times.
> 
> The description is slightly different for other tools because they
> have different operations, but the effect on archive members is the
> same.
> 
> Building deterministic archives is required to have reproducible
> builds with static libraries. Configuring binutils to produce them by
> default avoids having to configure individual packages to use the
> relevant flags.
> 
> Signed-off-by: Fiona Klute <fiona.klute@gmx.de>
> ---
> This is not going to fix reproducible builds with external toolchains
> built without --enable-deterministic-archives, but it works when
> building the toolchain in the build, and for building toolchains using
> "make sdk". The option was introduced in 2011, so all supported
> binutils versions should have it.

I had applied this locally, but then had some second thoughts about
external toolchains. Initially I thought "no big deal, next time we
rebuild the Bootlin toolchains, their binutils will be built with
--enable-deterministic-archives, solving the problem". However, we
also have other external toolchains that we don't control.

And it turns out that this can also be passed at runtime to "ar", by
passing the -D option. Would it make more sense to pass it to "ar"?
Maybe it can be done through a wrapper, like we do for gcc/g++/etc.?

Note: I'm really thinking out loud here, not sure if this is worth it.

Also: is achieving a reproducible SDK really a goal that we want to
achieve? Is that important?

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
