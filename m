Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B3E0606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 20:57:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=XsTz/83p
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id D25714058C;
	Sat, 26 Dec 2026 20:57:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XC5W1iN0uSEv; Sat, 26 Dec 2026 20:57:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org EB1FB405A1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798318659;
	b=LBjEueHcDC5dThmqZpnTGHBD6L/QeRvUAWWOW0EeB+qg2iwAs4zw5MTCFNLVIQ4tiLKk
	 dGes5cB9tpSxKvjMw4S4vJX4/bNtK6g05VP7TVnY2UuFMdYwmdFpyDPqiCvD1fo4JW016
	 qu/lKJMJgN8SeSvjyQx68pToe9NeygpKyMvBWjYy/LB3rZmn6AIc3+r1qwr2mSu8Srq1K
	 DZoi7guZEqpYkBSnN4OLCzDAN2FsXfZqu6aHcX+KV0WTob1gfNnLyFhoow6KSxrzs2JFW
	 yf2+Y6ZNGNvF8UeP11+sNYHZNq9sY1JgVaJjxaKZkHnraYkrwlQ69b6kQS7y6oJAvNw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798318659;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=vgUOLJrTVElrp5MVIDgKY19lfx0ADsyQ3002AeHDKHQ=;
	b=VZQqW+eVMMGL9juF1/TkuD2PmYq6KDjezi+fIKFWCkOKiXBbz9AdVcg8UH41xAJfDCuo
	 XGpgJdDinJLsRNDYkmcdNm1gLEpOm77QKQdLbmoyc4s7r/Ib/At68FwmFln0u80NbiGYn
	 xXFyc0wl1qwJp5sZ/RFqPWaJIn4pEYg4UG8dugi7ReuQm8glKbH05O4MHWM8SfYUGU56s
	 ivlyqu4k6QzyTwlVNgq5rfZo4dbT3YdxwIEWSeclEa51ZE94exx6gBWGJ3ODMeu8ewqdL
	 LXMvw4m07PPKcpH+R8GZD42VB9SDukXP6ulGcmXFMrcfe8XGR1FF4QNRGTWjp070Wmw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798318659;
	bh=vgUOLJrTVElrp5MVIDgKY19lfx0ADsyQ3002AeHDKHQ=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=XsTz/83p8MfCPR2WOtzWJdLcSvsQMb6KsFjvEC1SSuRalYDMbcjq8rcvlUBJ4zj32
	 B4qCD0sNm+1WXn1PBx+1QEXswRxiSQf8uivSX+xsoYOu0BErRbFnVbk43sgB9M4xXv
	 Pv3d5Efd0yKodF3lUmsFQgnV5HXgH/hkI2XpeWbGMiRElmyOfDQ4Kydttg7tn5e9ru
	 uk8Oeh9LYbtxPZsZZJw3tqnaOtu8vzALMLLnQepWsDWnYavNYpemC8wEykJzuoh6mD
	 ZBh41GAGwt5GFJaROSewrpGpqwagGwFIis9mKO19X1LZqy3WlLxcSsXBVDJMwFsyqt
	 asE6vJYmQ3ooA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id EB1FB405A1;
	Sat, 26 Dec 2026 20:57:38 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id EA79D2F5
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:57:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D0345605F5
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:57:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zExL8_WUUZFK for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 20:57:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 4E3DB605E7
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 4E3DB605E7
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 20:57:35 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id EFC1E1A1C4C;
 Sat, 26 Dec 2026 20:57:33 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id BC16C608A6;
 Sat, 26 Dec 2026 20:57:33 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 6625B11550051; Sat, 26 Dec 2026 21:57:32 +0100 (CET)
Date: Sat, 26 Dec 2026 21:57:31 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org, Pieterjan Camerlynck <pieterjanca@gmail.com>, 
 =?utf-8?B?UmFwaGHDq2wgTcOpbG90dGU=?= <raphael.melotte@mind.be>
Message-ID: <azAqN3WqdXZbcqLt@windsurf>
References: <20261118154103.1925436-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261118154103.1925436-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/linux-tools: perf: fix BPF
 skeletons disabling for kernels <= 6.6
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

On Wed, Nov 18, 2026 at 04:41:03PM +0100, Yegor Yefremov via buildroot wrote:
> Commit d2f3cd8cbe33 ("package/linux-tools: perf: explicitly disable
> BPF skeletons") passes BUILD_BPF_SKEL=0 to perf. That only disables
> the BPF skeletons since linux 6.7, where they are built by default
> unless BUILD_BPF_SKEL is set to something else than 1. Up to 6.6, which
> includes the 5.10, 5.15, 6.1 and 6.6 LTS series, perf tests
> "ifdef BUILD_BPF_SKEL", so any non-empty value, including 0, enables
> them. Without clang on the host, the build then fails:
> 
>   Makefile.config:671: *** Error: clang too old/not installed. Please install recent clang to build with BUILD_BPF_SKEL.  Stop.
> 
> and with clang, the host's clang is used, which is what the commit
> above meant to avoid.
> 
> As no single value disables the skeletons on all versions, look at
> perf's Makefile.config at build time: pass BUILD_BPF_SKEL=0 when it
> uses "ifndef BUILD_BPF_SKEL" (6.7 and later), and an empty value
> otherwise, which "ifdef" treats as undefined.
> 
> This issue has been present since commit d2f3cd8cbe33 ("package/linux-tools:
> perf: explicitly disable BPF skeletons"). It therefore affects
> 2026.11-rc1, 2025.02.x since 2025.02.20 and 2026.08.x since 2026.08.2.
> 
> Fixes: d2f3cd8cbe3316484d6953f73db4a31277adcf7d ("package/linux-tools: perf: explicitly disable BPF skeletons")
> Reported-by: Pieterjan Camerlynck <pieterjanca@gmail.com>
> Suggested-by: Pieterjan Camerlynck <pieterjanca@gmail.com>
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
