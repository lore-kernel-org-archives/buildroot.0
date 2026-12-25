Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE680606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 22:19:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=QI+mGMID
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8FD0380DA6;
	Fri, 25 Dec 2026 22:19:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ML2ZGPGHPAnb; Fri, 25 Dec 2026 22:19:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org C149E80D48
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798237159;
	b=FsDoBlZ9NePAUWaGrzRvQXZUW0xKtHGIZcnKmRXIe/RreeF/3odacGgdYuSFUQq/uIAe
	 RputS+DVL2deQM9w3Ikzb4Zk+F4C1yP/JoM1AMCJU5rCU7yhhgj6/4W1ShH6IAAoELzyX
	 U6GUR0B10fPJptJdVqF6eC4mYiRVmDC6dLw9p+Re6YO0DOPxe8SN1QEoauou6ZyUaLzhr
	 VP++k468TDrz9R1d6v+cwp36oiFSFC8e+iybOCCEFztxpOowexgmGUabnwkIRChTuTdAX
	 uJeq+rNt1RciuUFMwTu714rzC1cra/WaPR1rmwj8Fxn4mcN8QS6PRQG8220fzFa9CKA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798237159;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=KAWN6kAb9tSXOPbD/aTPGuLvjMrbgFxZM4mMEXM+L8M=;
	b=Ub9vOXWVrkizUtVmqEMEILhbQGDBc/Xw6uIjZWjXextZhMuCGY9iDxjqtXBqFGqLrtYn
	 an45tAyV0Up8BHl1aPa+HGdLdGyVUFsoxrYiFROGhtBJy3wVs6eji88fgM8H1VxbiRaRU
	 9Xdid9onD7WsKaqk95fWy9UQiQT20QJ2FEVdY/g7VqhWIqeacRsv9VeWDT40GKJYCwRwc
	 cjDr24XX3GQJ0pevqZiakoFojzh26f2MF5Y0dkyK4K9AVqshfkxBuR3FZhX0h+OXBV0qP
	 FHWD7mZxi5V1ftnmSWsgryoa6qrpzFmAKHwBVEHd2VXNF5IUzzGMuroeX4VmCEZSnNg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798237159;
	bh=KAWN6kAb9tSXOPbD/aTPGuLvjMrbgFxZM4mMEXM+L8M=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=QI+mGMIDKuBm5yDIq/Ea8a2xBNzT0ojgHddgHRZsO+KrMB4qNu+HirVaRlwugpvZr
	 IZZd4PQeiMYILwbZhAAqvo2TX6DotcPM7e+5QNUs6MX/mnTV3PluT2bLMtQaw3naNN
	 9JhoQtHleao6DGeeeis7/v9tC+/RrKwR0uDnWhGwc//WaxVfLrhxLYwjZEUt4GU+qv
	 x+Ow7gQggeObQ6fUHLkaP+4Gaw021HJvNMLZL0QCqR8lrP1f5m1SiCtBt6pQ4xMu5h
	 7tCepgethxk0REcoa2S280wWsfduTCTxGGvRKOb1Pv3s+N8ST7DxRHoI2G7JUzUOO5
	 0R3bVzjbDPqBQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C149E80D48;
	Fri, 25 Dec 2026 22:19:19 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 727BD6C
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:19:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 64303400A9
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:19:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MswCsJCpyGIj for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 22:19:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 6021740042
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 6021740042
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:19:17 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id D776F1A1B4F
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:19:15 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 96496602EC;
 Fri, 25 Dec 2026 22:19:15 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 6345A11550051; Fri, 25 Dec 2026 23:19:14 +0100 (CET)
Date: Fri, 25 Dec 2026 23:19:13 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: James Hilliard <james.hilliard1@gmail.com>, buildroot@buildroot.org
Message-ID: <ay7ryT1VePivCMaP@windsurf>
References: <20230919042236.557974-1-james.hilliard1@gmail.com>
 <179809812344.598798.11719343331508286128@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <179809812344.598798.11719343331508286128@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2 1/1] package/swupdate: add embedded lua
 handler config option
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

Hello Giulio,

You replied to the v2, but Angelo has posted a v3 of this patch. Could
you send your feedback to Angelo?

Thomas

On Thu, Dec 24, 2026 at 08:42:03AM +0100, Giulio Benetti wrote:
> Hi James,
> 
> > +config BR2_PACKAGE_SWUPDATE_EMBEDDED_LUA_HANDLER_SOURCE
> > +	string "swupdate embedded lua handler source"
> > +	depends on BR2_PACKAGE_SWUPDATE_EMBEDDED_LUA_HANDLER
> > +	help
> 
> With Lua and embedded handlers enabled, leaving this string empty causes
> SWUpdate 2026.12 to fail at link time. I got undefined references to
> EMBEDDED_LUA_SRC_START and EMBEDDED_LUA_SRC_END on x86-64 glibc.
> 
> > +SWUPDATE_MAKE_OPTS += CONFIG_EMBEDDED_LUA_HANDLER_SOURCE=$(BR2_PACKAGE_SWUPDATE_EMBEDDED_LUA_HANDLER_SOURCE)
> 
> The empty assignment overrides SWUpdate's default swupdate_handlers.lua.
> Please either omit the override when empty or report a clear
> configuration error. I repeated the build with an absolute path to a
> small Lua file and SWUpdate built and installed.
> 
> Best regards
> Giulio
> _______________________________________________
> buildroot mailing list
> buildroot@buildroot.org
> https://lists.buildroot.org/mailman/listinfo/buildroot

-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
