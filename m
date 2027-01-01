Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 267F9606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 23:14:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Fl0ktbFz
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 03235406C9;
	Fri,  1 Jan 2027 23:14:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uRamHAIpLQIa; Fri,  1 Jan 2027 23:14:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 182CB4061F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798845276;
	b=mUM+5YOvBb7mG0FupC+xErswhkrupfRgvl/S5cB2gRv5KwMD2/0dGRW5KVIis7IEE3tc
	 Vkj4lfOAoguKf8Vw2H4BBJb4qeF1CLdi6Jy260WgG3jS3Rs/rkJP7Pywn9A6Hu4nkldye
	 qtaPy4GWqT7NLT9tmIw/t94Q7qL335PYwIqdkFbUqiURITMjiDYFoXEzBJTZr3Dm9Y+rd
	 rYqpphyoC2rvR8IupPLftiOR5TeZPL0m4Pt7Gu4PPKCM4Ir/94g/n56qw8lT60uV8WFdl
	 MDP3zqGPrluyJfxLaciGvDUqrH4Ylo/Z4y3cnaatnzJemRdIV/lkHweK6btnbBZ0qeQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798845276;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=g9g6oT7UU0cet40f6xmTzrruPLTT00CE3gROrA7VsLg=;
	b=i+zbOFk+WWW4BSR+jtJryyVnbVspUaJUCczbOLOMmsaJGvvR/Rd7EZ3kYB15E31d/hfp
	 56EZ4Oq130GX4H+nV/KltBc6GctNfVzadxm2aK00J3sNRLG02gEUv+iO3cyRZOrsdsfg5
	 XznJo0dcev/MVcn/xrO+Uk8BqIWbyS5nOaFTX8nfgypV0L1WvxMdyeTCinSN3UsE3Ewl9
	 EnnBMxPq7vRY8W+DUjyDNlyI1fcnBY+DpdEEcsIVVMt1lRyox6XdrTQpNbg1s8puHO4fr
	 s8Baap1X3Qe5kbyESy09Z5d5v6T6E860z+WCttK/9SdgqRT8h2Hlo8RCRho2avuVr8g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798845276;
	bh=g9g6oT7UU0cet40f6xmTzrruPLTT00CE3gROrA7VsLg=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Fl0ktbFzM8utjvQJyCa0TDJ37PJTUidezKj6JdEab7NucVQDNB0bIW2Grvc4AtsTh
	 4/DS/ED9x4LB6RzUAGUhLZdEuvFIsJABxaRt6bDEDoBkJMfW+dEhLXgWP7H5eJJtmp
	 clgWzit8AqenjqJiqjhRYE/6Wxyf2MpYvhTV7IL/yye7dsWpxuy7v54xa+EXA19IHk
	 S8I4xO7dUMQ0cvBgKnMNizeTXRO/Fw+0Q0/S6Gb7icosmlYdSLMoED+2wDMPdaE/n6
	 5CVcpt34Fh9sF51cJogsdcRzC9xnA8/2SnL4kGzviq0l+8vEzTgufRx+npxsnVtxlV
	 QGt1n3l+ruO8Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 182CB4061F;
	Fri,  1 Jan 2027 23:14:36 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 46A46106
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 23:14:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 37FF0400F1
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 23:14:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LAmwPYeuSjkk for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 23:14:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 92F5340071
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 92F5340071
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 23:14:32 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id BBBB64E4059C;
 Fri,  1 Jan 2027 23:14:30 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 6A000608D0;
 Fri,  1 Jan 2027 23:14:30 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 62CBF11550051; Sat, 02 Jan 2027 00:14:28 +0100 (CET)
Date: Sat, 2 Jan 2027 00:14:28 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, James Hilliard <james.hilliard1@gmail.com>
Message-ID: <azgzUMcWStkItnri@windsurf>
References: <20261207132902.215401-1-giulio.benetti@benettiengineering.com>
 <20261207175232.3227088-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261207175232.3227088-1-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2] package/rtl8192eu: switch to 2026-12-05
 version on branch 5.11.2.3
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

On Mon, Dec 07, 2026 at 06:52:32PM +0100, Giulio Benetti wrote:
> Branch 5.11.2.3 is the up-to-date one, based on a newer Realtek driver,
> and it supports Linux up to version 7.4. It also detects from the kernel
> headers whether struct usb_driver's drvwrap member exists, since its
> removal from Linux 6.8 has been backported to the 6.1.y and 6.6.y stable
> branches. This fixes the build with e.g. Linux 6.6.163:
> 
> os_dep/linux/usb_intf.c:309:17: error: 'struct usb_driver' has no member named 'drvwrap'
> 
> These header checks use KDIR, which defaults to the host kernel
> headers, so let's pass KDIR=$(LINUX_DIR).
> 
> Fixes:
> https://autobuild.buildroot.net/results/d01/d01cbf9b68c74fc72ad5939c4dd8724982c35073/
> 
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
