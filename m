Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 007D3606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 23:15:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=TQLDZYLe
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C468360660;
	Fri, 25 Dec 2026 23:15:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kjGUzwimaNqa; Fri, 25 Dec 2026 23:15:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org E912560652
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798240552;
	b=bG1ICm5D4Vglx8MZa/wIWuqwv9PjONti65TflUFYJYIjZpDkzGbZ4AJy2SUwjuRDTnpa
	 H/pd3TlSKX19YJFGAPUlM1zGE4HiU20i2drn8Ii4BByGpW7o21GH/XfECTXWnAAmJGVtb
	 rlYSF0JHGcpu9uXoB9pnmZWre9q6ePJPnB0rWmmxlHBwK6vi+vOIamaZO+0dpQ/lzuJkU
	 UpqdqE46IVscF5zJJJIioh6Z3lbhu2uz8RXXU8cJAIp/0cVQAg8h9i8Rkupe4DKuND9on
	 U/NyWtWwISZrm0CjadQpS5E/mY1vnzKDIm0EAIAyFVUoqemLMsHeoFvyoylA2y3GZ1w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798240552;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=YwEV2o+ag1XAZWfIEglI8NXwL67UD8wwmO5MDTn/36s=;
	b=KHLPil3jRrFy08RbNfR0q+mPSR1yhRf2QCumBJnh/aI7b+uS4X3oFWDSPT8yYZBBCFJv
	 zjj4o9mf13nFF1YKScDIPtyvx3wTT2pL80OSxl8uccOyyuqEqWt3QHYxkihGrzZyHzWbn
	 F3Ld05A1zAdyUFcsuCYHL68R7UOEY0FLw1Na+9L3EZSRQVZEhf1BP12GCN1ShM+pnxh04
	 Dst4Qg7Mfu0hbg17BAicO0Q2mHW6SNZ+Um9uXwyilh7IfdrnsBjP9SiH0WGDBhySLypzM
	 EW6jn1qe2bDw9jUyNbq39wWrox9kyEYNmStZURinqSCjRL+V7KKIrrb52DqGkC16dAQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798240552;
	bh=YwEV2o+ag1XAZWfIEglI8NXwL67UD8wwmO5MDTn/36s=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=TQLDZYLerF+hWaPljDu0Ka5dMYQTE3KQU4t1TaAxu4WETMNZYl3dfw0ZO78ENaEDf
	 vHvMjUmA9nRa0E4VvilBT4VwJJDv3cb9YoOMfSOFcWHuzFzC/CEH7WZADOmUddwFOA
	 IXElW1zKC1MyfGNLUzJpuoNbBrP93Vl0/FlSOB5jQOgCXLbJak9Gbyx7gSjLgsOtS0
	 h1L47zMcVgdOEIZ537ZKRBGnpDJALG1+NUzLlyHadymbJpRaLKAsTVe4Ld/QszM9yz
	 a47pA8P/EXgLC62FPvUDliRKw2Jcd+Zs3BCyUbwH+nFtwaenAPwW4iAYFTzo7FxOfE
	 PGt62qMpYpPUQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E912560652;
	Fri, 25 Dec 2026 23:15:51 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id B7967266
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 23:15:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A973180CB6
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 23:15:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aEEFxin_q0b2 for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 23:15:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org C48CB80C88
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C48CB80C88
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 23:15:47 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 06F651A1C27;
 Fri, 25 Dec 2026 23:15:46 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id BDBB4602EC;
 Fri, 25 Dec 2026 23:15:45 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 7DC8911550051; Sat, 26 Dec 2026 00:15:44 +0100 (CET)
Date: Sat, 26 Dec 2026 00:15:44 +0100
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org
Message-ID: <ay75GqzV4WU9t_XA@windsurf>
References: <20250820163921.1968030-1-angelo.compagnucci@gmail.com>
 <20261030091538.1773417-1-angelo.compagnucci@gmail.com>
 <20261030091538.1773417-6-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261030091538.1773417-6-angelo.compagnucci@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v3 5/5] package/cups-filters: bump to
 version 2.0.1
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Oct 30, 2026 at 10:15:38AM +0100, Angelo Compagnucci wrote:
> Changelog:
> https://github.com/OpenPrinting/cups-filters/releases/tag/2.0.1
> 
> Since version 2.0, cups-filters has been split into several projects:
> - libcupsfilters, the filter functions library
> - libppd, the legacy PPD support library
> - cups-browsed, the browsing daemon
> - cups-filters, the remaining filters and backends, now thin wrappers
>   around the libcupsfilters and libppd filter functions
> 
> Most of the dependencies and options moved to libcupsfilters and libppd,
> which are now selected. cups is now selected instead of being a
> dependency, as libcupsfilters and libppd select it. wchar is no longer
> needed, as glib is not used anymore. The cups-browsed init script moved
> to the cups-browsed package.
> 
> foomatic-rip stays disabled, as before: it is only needed by Foomatic
> printer drivers, which are not packaged.
> 
> The license changed to Apache-2.0 with an exception allowing linking
> with GPL-2.0 and LGPL-2.0 code, see LICENSE and NOTICE.
> 
> Patches:
> - 0001 (CVE-2023-24805) is merged upstream
> - 0002 (CVE-2025-64524) is not in a release yet, renamed to 0001 and
>   refreshed with the upstream commit
> - 0003 and 0004 (qpdf 11.x and 12.x) are obsolete, qpdf is not used
>   anymore
> - 0005 (CVE-2025-64503) is merged upstream, in libcupsfilters, where
>   the pdftoraster code now lives
> 
> AUTORECONF is no longer needed: it was only there to update
> ax_cxx_compile_stdcxx.m4 for gcc 16.x, and cups-filters 2.0.1 contains
> only C code and no longer uses it.
> 
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>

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
