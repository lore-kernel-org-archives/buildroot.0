Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2D1F606A31F
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 08:57:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=X6uBI3N8
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7ECCD40B1C;
	Thu, 24 Dec 2026 08:57:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xWik7dTvgxOH; Thu, 24 Dec 2026 08:57:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org B0DEC40B2C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798102624;
	b=HnWjTcJ2JIKHrnHAMV7BsCbY5f/EAH8kAFFYq6WlOoD1yPmjqEzjk3pR4LJDzvo2GhXP
	 ZzjyXhTZNr5nXS2kYE5z+5zSJ6sx+0yqcvLOazYPrl041DPxkjJu+QRngA3gfdocwS6z7
	 lBzOdhZrlklSN/Z3WFXPs3j2vRzTB+2b8gFe5klXq9JGse3mcYj6GXYy2TWZTmxSylEen
	 ikIfVENF9dfwTh/IJmFTmfwOdIaeaH8nAA4lsK8Cs77rSbEZxywLk60otXZoiPO+DwnLy
	 IyWpSEpqgyit1qgLBWyzDlIXH075Y31knwGHAQIbM+dZ38hJWtBM8GKrD8niCHfxerQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798102624;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=pJsPGhOlOTvUS3d3uw/Gro+EtJXbeKBQ/jxZ4Ckz9/s=;
	b=dARKAIjurcOw2K8ldipFSkkfGYdOiJ51IxFngDhwDbkJ5oYWEESsBqY93wCBn8ytymNy
	 2zc93m3l4kABzAabNjp0WOu+E7s32KBIaVJdnOY1vNGH2CuD9RFEXm1pBa1YjHg4+Oj21
	 7EnnBajzQvFigwmVXTvCnXfs6SH3b+NYbhoWD2S0j6jyZctMMMRxnCzD7GJtfD4rqMAuP
	 GkADnCoyOuDMGx9Oo/iEArEEEzZgG5lBCvIdcH9MU40vdKOs/h9c2Nt4TdEHLENygz0D4
	 qXdmuoIqImWt19U8ota0N05fAnckVoatp9GYnTlou8as3y6GSKzjVzZIwfw19bMk6+g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798102624;
	bh=pJsPGhOlOTvUS3d3uw/Gro+EtJXbeKBQ/jxZ4Ckz9/s=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=X6uBI3N8+fgeitK5GT87Fy3UwESOZfCwsJ+rZZ7lTaeSaaKW1sXlxKQt1EKqh0GyE
	 OKc1t0gN6axZbwCio2rfKD6G8f0VTR5njbph03Sua94W5zjbg2Db5ZyvpLtvoaprbH
	 g4U27LmTooDppm5wn+d6BQ/9lh+Hjc/e4UH7tljWCNDNCELiMINvPiSfTyWyr8WWfu
	 ck/8WOlvogeW1tjqvYY1UJJ4+jZDCVK5gbs5YEn0NOgr3k6iTQbKzyLt21fsTqZRG3
	 XMqEHSLwhi+cLHlx3/OJ1eKJqYvobeU32MOw72UCOtueXHVP6BSgTfn0vXdiDnM2N7
	 DmK52pMO9j1Yw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B0DEC40B2C;
	Thu, 24 Dec 2026 08:57:04 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 98B102F5
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 08:57:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7DE6A40C42
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 08:57:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id K-7iS5oVxLEh for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 08:57:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 9A79B40B2C
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 9A79B40B2C
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 08:57:00 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id A8A851A1B49
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 08:56:58 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 76684604ED;
 Thu, 24 Dec 2026 08:56:58 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 59126103C0F9C; Thu, 24 Dec 2026 09:56:57 +0100 (CET)
Date: Thu, 24 Dec 2026 09:56:56 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Laurent Vivier <laurent@vivier.eu>
Message-ID: <ayzeVcXpO9mEzKSL@windsurf>
References: <b1b07d25df0bbd4c0ad6d46f9f162bbf20d4d350.1798058051.git.giulio.benetti@benettiengineering.com>
 <7579810b2897c145f4e39c2160d12a48b8bb36ba.1798058051.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <7579810b2897c145f4e39c2160d12a48b8bb36ba.1798058051.git.giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 06/10] package/petitboot: fix build with
 musl and GCC 14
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

On Wed, Dec 23, 2026 at 09:34:50PM +0100, Giulio Benetti wrote:
> GCC 14 treats implicit function declarations as errors. On musl,
> basename() is declared in libgen.h. Backport the upstream fix to
> include it in the GRUB parser and the ncurses plugin UI.
> 
> Fixes:
> https://autobuild.buildroot.org/results/8b171881665a786260c3860f18a717e9fc4b92a4
> 
> Fixes: 5eb0203cb05c ("package/gcc: add version 14.x")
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
