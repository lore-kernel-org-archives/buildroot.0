Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DCF6606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 11:27:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=qRH1G4d5
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7FC7F606E2;
	Tue, 29 Dec 2026 11:26:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HoSrHDRsdtmX; Tue, 29 Dec 2026 11:26:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org CD9C8606B0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798543617;
	b=ev+Bvr5Z14cmmqh3CUfc+PcPD4YCKYJtWyUhFfIKNjQBerqeFHKiWjFvFvPNr33tLmTq
	 8al5Ebebh/JB78F1SZqUXXeMjaugeX1l/k6HysBAGDY0dL7tYy/ja1wpnwouIXCGYQu3o
	 TBATkt5rrm5C7MyD4vgfkvkjFrxQQbyrAVRyxUroSagF1CVuTEk7/KfiSFqUjvaqleyI/
	 FHwIWJcB1H4cIARkr6QzTBFq+04WFqz5BgCaqeg9YOaEkBMHlvXO9mMOhvE+A9+Q8XZmF
	 M87R6K/kqcrldOxSEjQRk5NYF1Pf0cXMfGJQ70y86AWntmSXkGGO/QEsQ4PZdo+LtCA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798543617;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=G9nCj/Z2dOa1oDyD6sSMdBAXigJ5nMYgm84D/4losDs=;
	b=hs7qeRD4cqAnGAtpPpxDFP6QBS6t2V4U/V9wzjFHMR/2w3i5Afiokeq+vXcxYBb26+yv
	 WX266hOJpeWcOwfsTaV68+uVA8Hc3kkqMONJxnN+FtL4iIxPgW3Neosrf66S7E+O0Dg6Q
	 cYjt7yFc8+QfbEeSrotvhC5ljr6+reyWQbCzsrUJK9dh6NgIjBCKxgTgzO48HzStVQ9r0
	 7Lvkqp0KSHvi38Mjn3rllSXcgShTcaC7hiN5ArWM8ZCAlvnHRQMPo2pLPveSNOm+9cuAm
	 EQIplGPjgsnc9AkzTDC4D0E/98PKfrRUlYG8/mkZQoqqLAPheQlh7X5ySFuafJvHWOA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798543617;
	bh=G9nCj/Z2dOa1oDyD6sSMdBAXigJ5nMYgm84D/4losDs=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=qRH1G4d5AkW17R2bi8kkbvnJG4i2cWkEzyreqmZ/ZhzAZMER3S0lVnN+s4GjHx1wy
	 buSXu3YXiwK0QnFTgHLPkih3TBZkoLAgfzPt3TE338Idt7gTytrg5eWuxGF9idrjA2
	 FiXElM7d6NCnEc7VCM6Mdk+X8X8yYhlquGSnBGKH8T4xZrahBddSsUewd/uI3gkSv3
	 KfuRGA0E4y+5/q9nzHP9zPETsG5+0NDEZ6NI4R4uEKOKXkI/eHvp24d+C5dHkJjC9M
	 j1ts/JaA9AKiDFk5s1PUHTSEWPVRo6aQTUz0YN7bGdZgppAkiDPJHO0cetYtAgfnk/
	 5KKeisedtagSQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id CD9C8606B0;
	Tue, 29 Dec 2026 11:26:57 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 04B771A6
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 11:26:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 024188065C
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 11:26:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EGT-FzygfyGS for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 11:26:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 76D7180649
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 76D7180649
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 11:26:51 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 27AF2C16036
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 11:26:49 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id B56FF60772;
 Tue, 29 Dec 2026 11:26:49 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 45EE111550075; Tue, 29 Dec 2026 12:26:47 +0100 (CET)
Date: Tue, 29 Dec 2026 12:26:46 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, 
	Francois Perrad <francois.perrad.86@gmail.com>
Message-ID: <azOYkL7dFMec93of@windsurf>
References: <20261222083950.198742-1-giulio.benetti@benettiengineering.com>
 <20261222083950.198742-16-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261222083950.198742-16-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 16/16] package/moarvm: fix build on mips
 with GCC >= 14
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
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 09:39:45AM +0100, Giulio Benetti wrote:
> The dyncall library bundled with MoarVM defines two helpers of its mips
> callback thunks without a parameter type, which GCC >= 14 rejects:
> 
>   dyncall_thunk_mips.c:28:23: error: type of 'x' defaults to 'int' [-Wimplicit-int]
> 
> Add a patch, submitted upstream, that turns them into macros.
> dyncall upstream still has this code.
> 
> Fixes:
> https://autobuild.buildroot.org/results/a8b244d6621fca32558e46a68e16048d7655dc2e
> 
> Assisted-by: Claude Code
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Thanks, applied!

> diff --git a/package/moarvm/0001-dyncallback-fix-mips-thunk-build-with-GCC-14.patch b/package/moarvm/0001-dyncallback-fix-mips-thunk-build-with-GCC-14.patch
> new file mode 100644
> index 0000000000..279eb30900
> --- /dev/null
> +++ b/package/moarvm/0001-dyncallback-fix-mips-thunk-build-with-GCC-14.patch
> @@ -0,0 +1,35 @@
> +From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
> +From: Giulio Benetti <giulio.benetti@benettiengineering.com>
> +Date: Tue, 22 Dec 2026 09:33:51 +0100
> +Subject: [PATCH] dyncallback: fix mips thunk build with GCC >= 14
> +
> +hi16() and lo16() are old-style definitions whose parameter type
> +defaults to int, which GCC >= 14 rejects:
> +
> +  dyncall_thunk_mips.c:28:23: error: type of 'x' defaults to 'int' [-Wimplicit-int]
> +
> +They are called with pointers, so turn them into macros that cast their
> +argument to an integer explicitly.
> +
> +Upstream: https://github.com/MoarVM/dyncall/pull/11

This repo doesn't seem to be the actual upstream repo for this project
(no commits in the past 6 years). The official website has a Mercurial
repo, with some commit from 8 months ago.

Since someone replied to you on the PR, perhaps you can ask whether
this is the right place to get code merged upstream into dyncall?

Thanks,

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
