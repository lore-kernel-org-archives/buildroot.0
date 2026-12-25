Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAE59606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 22:02:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=F/h/ok91
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6FCA840712;
	Fri, 25 Dec 2026 22:02:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KYYSlXQ407Wt; Fri, 25 Dec 2026 22:02:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 93AA2409CE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798236140;
	b=EeyGhErzU6W+8xf69Ud+JxyTc1HsIsZDuYXQIq/Pn/nebcWJxRYCFmRU256FyybybXrL
	 YhH0yUL3drI9dzdGgUFfymNP8/ITH3JXpyFVOnxUOy6XMhElJHjvuPB3uKu5Bt+WIN7dy
	 RVlVoAtQJ0S2ZiQs76MImNJ6ZHwb8SfQpWxeSyOhVoe11v4Ar3Z4cVuevnAPwYNT8l7Rh
	 a21GD0sWpPyvd4tnH5M249Rqho4KkBty/uaD7URPtjtpmbfYq+itcs8ZWCxP1u4piM2eT
	 vnjjGUkK+UxfVQguPPLvNfPNqTFMcfZdv3IwNp8jB4Noos/VrllO8/xkz8vQsOZbbAw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798236140;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=hBjy+2aJwzA1zL1cbxSxEUqKRtyfaasdvqqO7dx8k9A=;
	b=pub/yJPYLzkRXV5H7FqyG0jaC86fSZ2VrlRVDdPbVz2UrI1Xbyz5jgB9Ie6NOZPufJU5
	 7udXJ4Car7VoIB6xeCSStcxmjuBm7tu5HXMVCv7JWcDQdMpxIKShmbjpJqqgwRtUazS5J
	 OYYl5kK7zrRdBevH6zyvITMSSABUkwvSE/OyggtuI9q/ycsWj/I6ccqMtPT4LVf3oYgr9
	 ubEpzjymNsMHSIsO6uHe/I0qHDB/6FzovHdNmA0sJV5kdjeRWyX+2qLq8XEkrXaeNa24F
	 b/H27efxRRv+sDVcMyWZYJCFo0dvXvRKjEZmRKzRvdb4caDGXPxDIgezuGPYMgEHiiw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798236140;
	bh=hBjy+2aJwzA1zL1cbxSxEUqKRtyfaasdvqqO7dx8k9A=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=F/h/ok91jrjsk4vlgLbCCCb/ulAahGMX/0n+p1RQsrAgJBJE/h1cjt8CvH8RMKICq
	 sBZIL5zCvv7qCEGIuaA4t1UCT19d26KJiA7sysRFsIrcY5vscDl3rE2zxTnnBLoRl3
	 /gJ4xvHmqL18mnhFlrcWMCpWhnN12YMy8US8IQxHiJbuDEeD/eekMz0USbzj3aXwGI
	 LdTnASgsfx2NVpXg33zTB6PffpDQZjuMhARQJ6IIaVgqeCSC5YsCvPXTFHU9YXWGxa
	 mQtw7C/5LoaN3uxUy9ktQ15/K5OZghVwqo6uC+2gx2MMNCWH7XlwnvxkUUDD8rcGCg
	 TrLyeUGfEdSWA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 93AA2409CE;
	Fri, 25 Dec 2026 22:02:20 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3ECB543
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:02:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2462780C12
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:02:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZxSNADizsEf2 for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 22:02:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 0B09A80BE9
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0B09A80BE9
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:02:17 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id C10AAC0D617;
 Fri, 25 Dec 2026 22:02:13 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id A1D88602EC;
 Fri, 25 Dec 2026 22:02:14 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 3EA721155006C; Fri, 25 Dec 2026 23:02:12 +0100 (CET)
Date: Fri, 25 Dec 2026 23:02:12 +0100
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org, Laurent Badel <laurentbadel@eaton.com>
Message-ID: <ay7nydC-aGRYa4XK@windsurf>
References: <20240206125833.10103-1-laurentbadel@eaton.com>
 <20261121222310.213127-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261121222310.213127-1-angelo.compagnucci@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v3 1/2] boot/mxs-bootlets: fix build with
 recent toolchains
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

On Sat, Nov 21, 2026 at 11:23:09PM +0100, Angelo Compagnucci wrote:
> The 10.12.01 bootlets no longer build with a current toolchain:
> 
> - GCC >= 14 makes implicit function declarations an error:
> 
>     src/hw_power_fiq.c:90:9: error: implicit declaration of function 'hw_icoll_SoftTrigger'
> 
>   Build in C89 mode, where they are allowed.
> 
> - The default stack protector breaks the link, as the bootlets have
>   no runtime for it:
> 
>     power_prep.c:(.text+0x89c): undefined reference to `__stack_chk_fail'
> 
>   Build with -fno-stack-protector.
> 
> - The ARM assembler rejects the "#alloc" section flag in
>   linux_prep/core/cmdlines.S. Add a patch to use "a" instead.
> 
> Pass the compiler flags in CC on the make command line. The bootlets
> Makefiles set CC to $(CROSS_COMPILE)gcc and some of them reset CFLAGS,
> so a command line CC is the one way to reach all of them.
> 
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>

It would be good to have a defconfig that uses MXS_BOOTLETS, so that
it get regularly exercised.

Nevertheless: applied to master, thanks!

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
