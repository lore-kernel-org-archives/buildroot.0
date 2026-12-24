Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C651606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 10:40:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=WzTw8BZ3
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D0B4160B59;
	Thu, 24 Dec 2026 10:40:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id v1fROP760pbw; Thu, 24 Dec 2026 10:40:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org E21E860B65
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798108825;
	b=HnsUnSN3IjqAIydkVOPFOb62NfhsbG+WjVhZHDE9AcHBYCurcmvPlMlkQx4YXdsVDh6S
	 Mz9u18YL+LSGycwdBg4l8x72W6m+WSp554pdXc9k8ZrEbFbfPO+cQaewn3fhtYLvhmT44
	 /nQS0U88B6jD7AH7w59TzKadaEAQw3YO3OgJw+lSteO+a9NLqeOgJmxeQYTcLE3RFZUuu
	 uci9cqbSzwtXURSMDzUPiskCyHT0hIL70BuzVE2b1Q6yNtH9afN3PmbUi0FbeH6kT5WE5
	 hWcSOI9fe7n7KTMNiP5hlH/OiLYLuw3TSZZlw/7wDejBfPS0f/2jo2483RRV0kQYRoQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798108825;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=vd1uOOCBaFopIV4T+bFdHQik4r4N9tnc4kU9Ua8xQxE=;
	b=EIHlagcSkUckFotil+kU2krNH/AOZR9cELRzLEVpRPKu9t0taVudkymknse3TDbN3pTU
	 TQgkvTNrlrH+FFzzPSsX11xoMRnRXEUTNfjaAEmkJnDzb5ZuloN1VbevAYosAuRRTqxOZ
	 vFVefDFLMwjFY9wQx/8s2eqD+Q21218B2WkT0bSU6EJkp9F7WsZKHmax2NhJnD/+eCFns
	 b9gnmU1VAiGPHOR4bdgqiMk4QitwG+DqsTwtRaIXslwUSPcXsflDIdrv/OZaXBa/qC0mV
	 1PLC1B95T4b+C18XFYHflgAU1bKgwBxjgQenNYGJGcI7lKGg1eDBxUoPJ8Mw6Q3yrzQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798108825;
	bh=vd1uOOCBaFopIV4T+bFdHQik4r4N9tnc4kU9Ua8xQxE=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=WzTw8BZ3uex8orIT+rR6QOG4hEC1Cn8WmxmrUUtSLS7E865Zbr89YVyFiVvwyWw/N
	 x0r9qjWZZfO5tv2kPjr8mCJp15q0BTXZBtdKy6hnt8NUht0glTvPsqift3DqeeLpen
	 5rlIRbB1Cvbr4lln2o0hl1Ks8ral2S2vEl+jVbmNQPzU+gpquK559lVDO5dqfBlmvj
	 mjGe6N6tCDVmd8P5RabwfTQ+E2qTkTfwH6noxvzj5dsd/PubdhC2lfLZ/8aws9ykzd
	 TlUTsT6aj5VsZKXtRtqvezihSeDnJuqNt6iwt9hGwa0PWjFq4GOTVfwKKtI1/GNHmw
	 Yvd+uWGF45uNA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E21E860B65;
	Thu, 24 Dec 2026 10:40:24 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0348375
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:40:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E9B1460B65
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:40:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LGlg_EUwcAxq for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 10:40:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C226660B59
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C226660B59
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:40:20 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 8F11AC0D61A
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:40:17 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 47E1F604ED;
 Thu, 24 Dec 2026 10:40:18 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id C262F103C0F75; Thu, 24 Dec 2026 11:40:16 +0100 (CET)
Date: Thu, 24 Dec 2026 11:40:15 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Message-ID: <ayz0f_02EEx9jBDm@windsurf>
References: <e788c9bb66cb5473ec05b0db0c500996a3f77f57.1798062664.git.giulio.benetti@benettiengineering.com>
 <ef6e250ccb2c71ea2354d32cbbd7737d008d1e8e.1798062664.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <ef6e250ccb2c71ea2354d32cbbd7737d008d1e8e.1798062664.git.giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 08/10] package/freeipmi: fix build on
 MicroBlaze with uClibc-ng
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
Cc: Fabrice Fontaine <fontaine.fabrice@gmail.com>, buildroot@buildroot.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

+Waldemar for uClibc-ng topic.

On Wed, Dec 23, 2026 at 10:51:46PM +0100, Giulio Benetti wrote:
> The configure link test finds iopl() in uClibc-ng on MicroBlaze,
> but neither sys/io.h nor asm/io.h is available to declare it.
> GCC 14 and later reject the implicit declaration.
> 
> Use the existing KCS error path when neither header is present.
> 
> Fixes:
> https://autobuild.buildroot.org/results/2deb96ca25eaf56b44c7020b09ec8b94fccf4a7a
> 
> Fixes: 663f39c88c01 ("package/freeipmi: new package")
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Thanks for the fix, but while it works I'm not convinced it's the most
correct fix.

First of all, isn't it weird for uClibc-ng to have the iopl() symbol
implemented on Microblaze, if the function prototype is nowhere in any
header? (Maybe there's a reason, but it sounds odd to me, as it's
likely to cause issues like the one we're seeing).

Second, I find it odd that HAVE_IOPL gets defined if iopl() isn't
actually usable. Why is AC_CHECK_FUNCS([iopl]) not hitting the
implicit declaration error in the first place? Shouldn't the problem
be fixed at that level instead, to ensure that HAVE_IOPL only gets
defined if iopl() really is available?

Thanks!

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
