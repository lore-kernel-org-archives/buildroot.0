Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 273C2606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 15:54:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=M/NLYpQ+
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 034BE40624;
	Fri, 25 Dec 2026 15:54:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tCg7ezDIpGnB; Fri, 25 Dec 2026 15:54:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 1D7894062A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798214092;
	b=QoyyZBfhl/NqIEh1OPdRPusaZnsGYRBkZL1f3ahRoYq1iWTOFvaMabyeg7v1IqQkYka9
	 ITBo4AeHb91mKDXrjKCaTsqNuoh+US/XxVynUDlpGOk8DjGF0auiz9O2UL7M02iDqGlG9
	 OcMyRbbMyDLMDziHQ9nYDr2SIbyHabd0IKM/h39jNPVJFmr2yeFuDGbAs8zTXZsmk45r1
	 xufiUAzmxW2yxUjqFCMONManQBG13TRo2mGw+WV/5CpJc+fAInnNGxxNrjTplXwVFmsbR
	 p0yh5aAwl1YeZf7S+Un3h2RN/WMIP10txbSdH6X/e50AOsnvrqXeOOXJGf5BfusNpOQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798214092;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=fHxVdVBKdd98CeKbtbgqPnWz0NbZeODqj80+IepoPoc=;
	b=o1jBu3FzsAEyZK5e45G4kAZ60p2CpzZ6TSJfvW0b0N26IATGAUs2CS8+pDe5TFUtL90T
	 bRfb4Qz1Ecn4ClV0MpmwxNqZe/Rtx51NGNIfxwdtzWDYKjkbBBKPT9BQLJPaLTxAXI2Y2
	 8rOVHPgPu35EStBmlKCVthotlS6X9APBsb60vOiOqhjYLrDNvc9BR0w3PAKbjsgYHTL4E
	 D7gqsRtUl6C3CsHzCixdZ3YCY2J2txk/ouX93FwkV67sTj/hZcbJjx5OpXF3oS1ToaClb
	 bYJFw6i0t5nc3qEsWWsbeSA84C8dR/4eiuRANTtGuQw4BnNxGz3eYvV9BjyPWTJRm1w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798214092;
	bh=fHxVdVBKdd98CeKbtbgqPnWz0NbZeODqj80+IepoPoc=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=M/NLYpQ+/LU4XyKJXj2TtIvxRsKGTkJPdV5pkIx64aBYW5XtjvybJpf58xSe+LxWB
	 1o3tdKsfVhpHyeFun11Xm8zfu5o+P/Q7Pg5NGmr8WQWHeitX+Q2+Ilpi+vau7YC1/z
	 hCMXgBGqlDQV3bz6Ck/GzKMoSyQL6VsEUkSeCnz26kTeC6KmlFURf3yQHswhZr1vtp
	 3x0mnMRfJqZbWLe7068Lymw/OKqEdsPKBNGcKy6mNCWIBauRigbM591PeGMGLnOPTJ
	 ZVQokzeqHzxBHwwAMEpizD05AAsBnl1hkCMzHle9kcYhYpuYhvUX/hec3/zmxTd95K
	 KM2fz1TtIulVw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1D7894062A;
	Fri, 25 Dec 2026 15:54:52 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 257A622B
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:54:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 171A94062A
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:54:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kqDoWnuKdtSL for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 15:54:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 4047140624
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4047140624
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:54:48 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 4FAF94E41ABA
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:54:47 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 1B968602EC;
 Fri, 25 Dec 2026 15:54:47 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id EBB051155006C; Fri, 25 Dec 2026 16:54:45 +0100 (CET)
Date: Fri, 25 Dec 2026 16:54:45 +0100
To: Vladimir Savelev <anykey196@gmail.com>
Cc: buildroot@buildroot.org, Sergey Matyukevich <geomatsi@t-online.de>
Message-ID: <ay6Rl93Wgin9xSuJ@windsurf>
References: <20261219172508.2533307-1-anykey196@gmail.com>
 <20261219172508.2533307-2-anykey196@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261219172508.2533307-2-anykey196@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2 1/3] board/orangepi/orangepi-zero2w: add
 Linux patches for Ethernet support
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

On Sat, Dec 19, 2026 at 10:25:06PM +0500, Vladimir Savelev wrote:
> The OrangePi Zero 2W has no on-board Ethernet; a 100 Mbit port is
> available on the optional 24-pin expansion board, whose X-Powers
> AC200/AC300 EPHY is connected to EMAC1 in RMII mode.
> 
> Support for the H616 EMAC1, the AC200 MFD, the AC200/AC300 EPHY PHY
> driver and the H616 PWM controller (providing the 24 MHz PHY reference
> clock through PWM5) has been merged for Linux v7.4, except for the
> H616 PWM driver and the DT enablement which are still under review.
> Backport them to the 6.12 kernel used by this defconfig, with the
> 6.12 API adaptations and the fixes required to make the link come up
> on the expansion board.
> 
> The expansion board is optional. When it is not fitted, the AC200 MFD
> probe is skipped based on the SID variant selection (avoiding an I2C
> timeout) and the PHY driver verifies the link PHY ID after powering the
> control block, so probing fails cleanly instead of creating a phantom
> Ethernet interface.
> 
> Signed-off-by: Vladimir Savelev <anykey196@gmail.com>

Thanks for the patch. However, this is unfortunately too large to have
in Buildroot as board-specific patches. If we start having such large
board-specific patches, it's a never ending game. I suggest to focus
on getting them accepted upstream instead.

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
