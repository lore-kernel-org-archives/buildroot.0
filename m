Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54D54606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 15:25:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=IYFoQsOe
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2E6FD406CB;
	Fri, 25 Dec 2026 15:25:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lC2LQtt_AQhr; Fri, 25 Dec 2026 15:25:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 42DB940525
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798212352;
	b=WmMm/Vu/0/GCUZTGai6ZXF2f6+wGHM1fbzyXjMWFB/hl8aOGdzCnZe7pFj4pkODX6zn/
	 Gv6UOS5PB4Pd5xV26xR3frg5/4nAopck1Q33312cc6muDjC+bq2E7U3ILvtwWFp89YxBV
	 mtkOB8gfigsCORmj7vqLyrlF4KLaNXlFiZa0xGKKjmTEGs81v4qeaFvKblEGSXxcKsyLX
	 AsjLum8NZxssXrYSJNCwSsV+/wAvMP4HfLa02lP9BxeKM5vzi53wyF8xz78vVvyJjgX18
	 c9VQzeDe7HaDW2BySbDDbT3RzoObD8Aic3wUi1VpSIfvLhXXYPiAX6eq5E+a3MsrH/w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798212352;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=QOUCX3AcbGvmmSiUeJaBNlWkCemyPjx2PCfbZSun5aE=;
	b=pRAQ/oRk+660jEsCHlBVfghHTBdSSkdoEbYjhMpTQkth/Zrr/gjXDHXRCyqP/pR8c+Yb
	 XDS/Ul6kVCrsNaie897QalMvgFvP70I1uuqyz0I6vF4t0SKMnpslMCqsLXRJUOi1mmgvr
	 lisYZLLHSBIQWDCOHlGy1yl3UuRrgIfznUQer1U/NtrdLJofshbX49ZvNu0pxpGTc9q9V
	 GXsfP3lHI/OZOr4FJhu+fhjnHzy7AoEECAnNn8oLfTiRz5CDSBnDNL0HJFc4ivpNAji0o
	 qmNt5RMPp+jTfdjtBpxgPn/7RH+q7R4WTtaPs9bLTy25Qpz9U12K7Fn/AmnAllyLpow==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798212352;
	bh=QOUCX3AcbGvmmSiUeJaBNlWkCemyPjx2PCfbZSun5aE=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=IYFoQsOeqpY4ND5QQLe1ifAvj6x+n0U1uW/fc+ZSxaHLeCBVxH3zdrn5BaFA7ZGUk
	 0zg1y2ElIKm8cnnZBiZ0dxf+Ib2JZiMmTqtI/0ApuLHWi5UlwzPdtZL9c7Ib/XIfa0
	 34a7/kvF8Rtz4Rho5RidDu2+fQVKXWWslpPGT35osBN+ft8xgTVBQp9mA02w51HeZL
	 yRd0cNqVMvRLsHnRz6MY/uOB21WquN8FHtNM/X89eNZyFPU7O7fHQEDbO/tIsvELz4
	 LB1hZaQDVdFUZZbU+YNaaEbmARYVf12IEfZPRHwq47fzWq+5TSAVjciiDzlqxgIp04
	 mqQUNdIOhM9Sg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 42DB940525;
	Fri, 25 Dec 2026 15:25:52 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id C020B22B
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:25:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A5F5E80CB1
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:25:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AAb6JT4qN5vn for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 15:25:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org BEFB780A55
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id BEFB780A55
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:25:49 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 2FC89C0D634;
 Fri, 25 Dec 2026 15:25:46 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 0B739602EC;
 Fri, 25 Dec 2026 15:25:47 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id CD69611550051; Fri, 25 Dec 2026 16:25:45 +0100 (CET)
Date: Fri, 25 Dec 2026 16:25:45 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Adrian Perez de Castro <aperez@igalia.com>
Message-ID: <ay6K6IHoOL_CbTwV@windsurf>
References: <20261225102048.829656-1-giulio.benetti@benettiengineering.com>
 <20261225102048.829656-9-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261225102048.829656-9-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 09/10] package/wpebackend-fdo: fix build
 with Rockchip Mali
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

On Fri, Dec 25, 2026 at 11:20:43AM +0100, Giulio Benetti wrote:
> The EGL client refactoring dropped the explicit conversion of the
> Wayland display to EGLNativeDisplayType. Rockchip Mali supports Wayland
> and GBM but its headers define the native display as a gbm_device
> pointer. Restore the cast to fix the C++ build.
> 
> Fixes:
> https://autobuild.buildroot.org/results/201c42dbf09f35b4b89e9221f94e0e7f54db1d25
> 
> Fixes: 994633108c62 ("package/wpebackend-fdo: bump to version 1.9.92")
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

I'd like to wait a bit on feedback from upstream on this one. Adrian?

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
