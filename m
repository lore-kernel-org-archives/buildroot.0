Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29512606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 23:29:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=KTnMdMvu
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id EFD9A60618;
	Fri,  1 Jan 2027 23:29:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id y2DtBqoNM7AB; Fri,  1 Jan 2027 23:29:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 174C460626
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798846180;
	b=tFRU4knMiygU8VBDA5vMrbhnA8WPqcnM/gpO9rq31aZmBXl03I+l64PsQvZFsWNhIKUO
	 hbWYJwTJkgUbyaxLMbMGW4koA1vrCvMfxVeqWsEU6F7nH1GV+kid6vmurLRhkCfN2aNXG
	 tbKoeuvLhd1CRBImE+KEWSiKTfMDDdAHC6yRMNtsU2piGv01ZcSjF5eas+Otzqkmr70sy
	 AV9xHQaWwWcs4VsSkoaPsLUiQbDnkd6yjOzknJ3qTcA5Lat/g595dlj3o9pw0Hq+Q3ykG
	 54E9yJb8LZF+Wqu7HgMtanNISzZ7gcjz6jgO6Q3MorjmEqo4sTdFLMUSrTSF+s9akwA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798846180;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=noO2UtoPfTRqvhr/a6gM7XjlbcRI0fFBq9KeozUZJI8=;
	b=o83coZD2tu1+RDbNuxOICm0us1T9ktx+v7YDzzM+vXiMh/lA0gfvHwJWpXETYRdHSQv7
	 Bia/QjpF4Lq7+8rs2Qmec1yt9zgSpAJ228231FmMcTXJCvLE3CIegi1+6fGFON8QP/1tA
	 xfdaM2SutAnYh4OhQYEtA9KklJuA8OuHsje4ij+999KFr3nGB8aaSgoHJVpw5uL8L8WtM
	 lAVkjD+pTE7+lLgNKjQmybRfZEguQnddMzmgE0SSKdNbmj2Ild8g9YZk26zNvpnMnIjgG
	 CULN0A1ZK1riwAB5uANQGAAmeThel89hOrRb6UagKwC+7WL8ndpT8yqprBPGS/2muGg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798846180;
	bh=noO2UtoPfTRqvhr/a6gM7XjlbcRI0fFBq9KeozUZJI8=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=KTnMdMvuL+vxqw00S1dSVoirJRfu/joI9uRPCbR59BxhC0Q8wdElMckM2uYL33uHI
	 vcDahBm3GYUUaAnJLWrSJIztJfLeupcY/WVFL8YSmMUxY3o2en1PTzKc0EqICTV/AJ
	 jHMziyxwGdk8p/cHtSBeeex4mvxYgMcd9qCDW8u94ucR0xA6XRAz1Njf3/NRMjZVLS
	 JyBsMUH5p7H4Kp4ZrgdP4Ia75nqyDdT+gxBHhwmJ9xDhI6YwgRLlIDWNH4GJwIEtcD
	 n1tQpvCM1BIkwDxDPXLJ/r4xYvYEecDl6kXHbWcC85i/LOxFMPWRxoayrlWhmwB5cB
	 A1tVXxrMTkCQQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 174C460626;
	Fri,  1 Jan 2027 23:29:40 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 13AFC960
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 23:29:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 05199400F1
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 23:29:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id X0Di7k7gvyYL for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 23:29:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org EFB1B40071
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp2.osuosl.org (Postfix) with ESMTPS id EFB1B40071
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 23:29:37 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 0D7681A0185;
 Fri,  1 Jan 2027 23:29:36 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id D7748608D0;
 Fri,  1 Jan 2027 23:29:35 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 828B011550051; Sat, 02 Jan 2027 00:29:34 +0100 (CET)
Date: Sat, 2 Jan 2027 00:29:33 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org, 
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Romain Naour <romain.naour@gmail.com>
Message-ID: <azg21jIjBu3cCqyZ@windsurf>
References: <20261106152052.3856860-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261106152052.3856860-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 1/2] toolchain: add
 BR2_TOOLCHAIN_HAS_GCC_BUG_127142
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 06, 2026 at 04:20:51PM +0100, Yegor Yefremov wrote:
> GCC 16 switched hppa from reload to LRA by default (upstream commit
> 389a023fd416 "hppa: Enable LRA as default"). LRA is unable to handle
> overlapping live ranges of the %r1 register, used by addil to load the
> high part of symbolic operands in non-PIC code, and fails with:
> 
>   error: unable to find a register to spill
> 
> This is GCC PR rtl-optimization/127142. It is still open: the first
> fix was partially reverted as GNU ld cannot fix up the replacement
> ldil/addl sequence, and the subsequent proposals were abandoned.
> 
> Going back to reload with -mno-lra is not an option, as reload is no
> longer working on hppa with GCC 16 (e.g. glibc fails with "internal
> compiler error: in gen_reg_rtx, at emit-rtl.cc:1193").
> 
> This issue has been present since commit 1b290781cf37 ("package/gcc:
> add version 16.1.0"), as GCC 16 was the first version to use LRA by
> default on hppa. It therefore affects 2026.08 and later.
> 
> Fixes: 1b290781cf3782576091dbeacdd7d1a30b051856 ("package/gcc: add version 16.1.0")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>

Series applied to master, thanks!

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
