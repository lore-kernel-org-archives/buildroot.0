Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9362B606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 13:51:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=rFr1eDrT
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 69B7580848;
	Sat, 26 Dec 2026 13:51:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rHTMk3NUEojT; Sat, 26 Dec 2026 13:51:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 89EBA8084F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798293114;
	b=E29ULzbonr+XtfL4iNRfA/0rwg3I8YqlM3U0tFOVLYr2U12vTPhkXxp5ZRbpAPyVvhim
	 /hV0RK5qQ1QtQBOTNPzUaYb3cDHwoReHy91vlGhIoSuDz21wM5A1BUAWXHnAxSYyTy0h9
	 bXtuNlJV8yPID1Ltzk9JJCHtZ0Nrn3zuwtDfdDRCf/VmtuZsHU+DlI0NSQwzcHQVPs1f5
	 IGBjQdWhB6706kiOmnhIQA8pWWd4SG9lvpHgw+6XwEs9PL85+38EoyUjFeyPl8cHNG24g
	 fiIG5GbTfLE6OepwCQ5+DEkyKJf7xII+rMvnjGxN+Y791ZXhzZzuVyfVwDbN4AwJLLg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798293114;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=szF7X1WCFaFBcyIJ6EavzJsDUtU8S0hO4H8QWchHzB4=;
	b=XK8lnhu9LtWdeVq0VChL+9N1LAgayCSXrE0Z/f9eOoTEnKe9mOTQf5AAvCWBmKTpbRpv
	 CXUV2yogQS+QKMl4WzzUXej6OApwID/Yr1JixmhWgXMRm8kbmy3BkPX8FTYyeE0qjMpfx
	 hw4LC/5TSubWTLUI2E1jWfK3Kuvb2zUnqhA3CxdBQ2wk7OmklRDSGnznNXXWaTz0X1akS
	 hztZeWbkwOa1V1kvA2Q7R6AsismMnYtIVE2No6G+ogt/GbGrQynAji3Fjl18ULS/CfKeK
	 c7+WTaT6PqRJAeRXc3xPr9SRgicwB7BqBi05yyyIeBK7Omb/jqnD+yCOyOOc+avjKZg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798293114;
	bh=szF7X1WCFaFBcyIJ6EavzJsDUtU8S0hO4H8QWchHzB4=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=rFr1eDrTBAu0omA8P07ufltmTKsFNp9QPJX8HmGKKiMBO4IYVafkqNnUgtNM5AXgY
	 H/7mp+njiw56Hzy2Lg/sNwAPUJ1nSmv3790mWUqjNbTMNIK/+5x6EWFqwtS1dW/5Jw
	 nj0iAgGMshFMKtX1TE18xTkMweQlyc3sHYx6NLZouHC8lP8+wg67ZT9KrvYKYbbVnK
	 GMKq581AySpFkoRFlrJFyxL82gzSBeZzju36tGF2Ngm4cRiNWHD3HvOXbSGuZGS6lg
	 2MhYNVI7pVkLGnisRcvxZLIUnD4+KMRBg1xMmkLorM32KfwMOQQYy5CJpVnBgLmBqs
	 JxzPQQugzJ0XA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 89EBA8084F;
	Sat, 26 Dec 2026 13:51:54 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 972D122B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 13:51:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8901F4062C
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 13:51:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ahc_m9N834Rf for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 13:51:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org DA9E2402C4
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp4.osuosl.org (Postfix) with ESMTPS id DA9E2402C4
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 13:51:50 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 8826B4E41AB0
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 13:51:48 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 47CF1608A6;
 Sat, 26 Dec 2026 13:51:48 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 22CB111550051; Sat, 26 Dec 2026 14:51:46 +0100 (CET)
Date: Sat, 26 Dec 2026 14:51:45 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org
Message-ID: <ay_GV6BETPpSDefE@windsurf>
References: <20261214105537.2797136-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261214105537.2797136-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/netsurf: pass CFLAGS/LDFLAGS to the
 install step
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

On Mon, Dec 14, 2026 at 11:55:37AM +0100, Yegor Yefremov wrote:
> netsurf builds its internal libraries into $(@D)/tmpusr and finds
> their headers and libraries through the -I/-L options in
> NETSURF_MAKE_ENV, which is only used for the build step.
> 
> The install step runs make again, and git-testament.pl regenerates
> testament.h if its content changed. It contains the compile date
> (WT_COMPILEDATE, dd.mm.yyyy), so when the build step and the install
> step run on different days, e.g. when the build crosses local
> midnight, testament.h changes, content/fetchers/about.c is recompiled
> during the install step without the tmpusr include path, and the
> build fails:

Wooooooooow crazy stuff!

>  TESTMENT: build/Linux-framebuffer/testament.h
>  COMPILE: content/fetchers/about.c
> In file included from content/fetchers/about.c:35:
> include/netsurf/plot_style.h:29:10: fatal error: libwapcaplet/libwapcaplet.h: No such file or directory
> 
> In the autobuilder failure, the netsurf build step ran from 06:55 to
> 07:01 UTC, i.e. across midnight for a builder at UTC-7. Earlier
> failures of the same kind also finished shortly after 07:00 (winter)
> or 06:00 UTC (summer).
> 
> Use NETSURF_MAKE_ENV for the install step as well, so that anything
> rebuilt there is built with the same flags as during the build step.
> 
> This issue has been present since commit 1da0a84f788c
> ("package/netsurf: change how CFLAGS/LDFLAGS are passed"), which moved
> the -I/-L options from CC, passed to both steps through
> NETSURF_MAKE_OPTS, to NETSURF_MAKE_ENV, which is only used for the
> build step. It therefore affects 2019.05 and later, including all
> maintained branches.
> 
> Fixes:
> https://autobuild.buildroot.org/results/cfc5fbe441c66ea7c4c629f1eef5ee29805d02e0
> 
> Fixes: 1da0a84f788c637b6a2ce4eda5bb77b7ce7abe06 ("package/netsurf: change how CFLAGS/LDFLAGS are passed")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>

Applied, thanks!

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
