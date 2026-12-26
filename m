Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28B30606A31F
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 15:43:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=CQ5sG5tv
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 01F7E60606;
	Sat, 26 Dec 2026 15:43:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id G-LEpaud3DR8; Sat, 26 Dec 2026 15:43:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 285E460607
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798299835;
	b=LIKZ8mEtCmfyqTWbs1sfglo6LijsvAGSfDDFepmEha4zTFP79v6QaKgSdSeAETGjc/JK
	 TrCTR8CQLibY9YHfeWX8gyWUVvGNKG+AW+Z8+co0sCtLFPSSVxxHTvMYi8qgwTMy1uBbC
	 tnbg2Yx5cwwhjkyj9jYlclLtBR6JrOAIWs9AMQE/R9y23lp1M+VrLe2Cn4et4zRM3roty
	 L1oEurLw1Df8d/TBQTQ64aJbMCDR3Td4Vsi+6L2XWhvYqgG7zCB7cpD3i+NHCuo6pozvE
	 EV4FC0DRpPZbVVo4chjox1bdHadjdR6xnEW+nVZF3eZ9pFCAdy683eVkw9lVfepw5Sw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798299835;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=f5cGBV88oSFze5tFvE1+lM7DKwfDx+mozUy/zitC2Bw=;
	b=H7aG1c1F9HDinpnthMuwzL5fS6ck+IKsLx9RZ3NbeaR2LC50dSum7NOhSUZhfFTZc2zV
	 /dwQIkywrpgo/XjFDhpk/yLJhH5zTjwV3i5YxNreacCWZ6/ISTVZbs6AgAk23xQSo5TPG
	 jFfMzbYjCTZsvX8Degxs9mj0sF5k5YPRtc05fC077udZzA1aHr4gv5GBiGdeKEflfGgq5
	 3iTPcuOQm3y7E/FTimr0+H48zelsJndvfNwFujE1peLTVhMt+dfTY+ReFFLF5jfCHLRza
	 ewZVh67TsZyYHGdrBMstC313X4rUMUtErjk+rkv7WzYa/PDVOsJ4R2ipsnnLT3k+eMQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798299835;
	bh=f5cGBV88oSFze5tFvE1+lM7DKwfDx+mozUy/zitC2Bw=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=CQ5sG5tv/QrlmFcp2b+rfWcHi/Srn79feCcy5CDjQCJnVRe8nrVf6v6M5CqnKEWiE
	 +dQwXWhS67T8nrjEd+w63HFvG097F/k1x0w8SjgOcyV8r4EjcJ2K13mTNNg2/g1Sl+
	 DStYhtkXlz6vx5ZII4IbqQH9AGehstkkM7GwXVqKtRZ1FS0d8/qgLWQAcdmsEPJakA
	 A15BIL05toJStgoGikj2sGLY1qzOoLPRHxEZguAkzI+vG+/vslYx9e6Re8YB0EPcKd
	 tDIMcridr04Vkqg+F53p8q8VQDqHOpnhty0qKlBUWyxoCTHbkbum9jtCym6DYPusMA
	 kbwKPqqSLRhBg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 285E460607;
	Sat, 26 Dec 2026 15:43:55 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id C7E5922B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:43:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id ADD4680C6E
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:43:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8Y5DSkHwcHSy for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 15:43:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org C9A5B80A58
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C9A5B80A58
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:43:52 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id C07CE1A1C43;
 Sat, 26 Dec 2026 15:43:50 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 7D982608A6;
 Sat, 26 Dec 2026 15:43:50 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 08C2A1155006C; Sat, 26 Dec 2026 16:43:48 +0100 (CET)
Date: Sat, 26 Dec 2026 16:43:47 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org
Message-ID: <ay_gcXEo_j14C9gQ@windsurf>
References: <20261118080823.387880-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261118080823.387880-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 1/2] package/uftrace: bump to version 0.20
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
	SPF_HELO_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Nov 18, 2026 at 09:08:22AM +0100, Yegor Yefremov via buildroot wrote:
> Version 0.14 fails to build with musl and GCC >= 14:
> 
>   cmds/dump.c:1179:25: error: implicit declaration of function 'basename' [-Wimplicit-function-declaration]
>   cmds/dump.c:1179:25: error: initialization of 'char *' from 'int' makes pointer from integer without a cast [-Wint-conversion]
> 
> musl 1.2.5 no longer declares basename() in <string.h>. Upstream
> replaced basename() with its own uftrace_basename() in version 0.16.

This is quite a large bump that will have to be backported to the
2025.02 LTS. Can we instead backport the patches that move to
uftrace_basename() to fix the problem, and then bump to 0.20 (dropping
the patches)? This way our LTS maintainers can only take the patch
backports.

What do you think?

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
