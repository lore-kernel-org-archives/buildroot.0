Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F407606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 14:11:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=fnqOe7uT
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0377980E3F;
	Fri, 25 Dec 2026 14:11:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tM8ZH6vupwbi; Fri, 25 Dec 2026 14:11:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 3236180E1C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798207863;
	b=fMaTeq7fXwBdILUpSLHAqCQg5eNbsO+zdpbS6YcChdrHcOp2RmH6IkwtgOWAng6n0NtF
	 JiGcGPJk0f7DbIu3D95CSshPPXTlaDfSqtrmYRL6/eS/+1348Olti2/PpVyCY9gbAdB0X
	 dwwHwmjBCFLthISMjl9y5uVzDXCCcr02ex2rn1YA2NHsz1kGQayG6+NTPjXYNEKEQe+/J
	 XTzngyz8nXRTdamynjQMuwQ1GfC00czhm62EfAvY5UVlax8VC2XQhUoB7e5y5x4InN/D/
	 nacpqZDSiz0NLBvrE6GYWl9YTUmG4XShWe/9Mm56EigfuBlXg/0MpCp75x7kUhfsE7w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798207863;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=8uzL5/QkTYn1qdXNIMojtIXZvU6b7NkNS45nTgX5geE=;
	b=Byp/eBP5YkNdNZzg3WVX1txNWtLtV+dX8/GUg4sevjZ9W/GLNszUXGZOg0FVpXETJifZ
	 NQZN/Dp5zsnvxNfuSoMnMisOiGqPX7FXpemIqp9YJ+8c8DjExE6jwQlkhM1//UQKc73Mk
	 wITI3TLKgM3mZqKEmZKab3p3T0udGb3C8QaeOK0hhFDmgcDzb/qo+EMkEgMnVGoaUi2/e
	 m9zcuw0nEd+9Xt/IGIhvq8UixDArVNSwEnO0kUGpuODVVPzO0DOgGBsRuZv858ZSQ8fYv
	 8H4Y5soiWt+obMURtyygmEkDebAfxe6evDG6M5YGaVdBlXL4VER67bPLMGpeZ3M9yYA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798207863;
	bh=8uzL5/QkTYn1qdXNIMojtIXZvU6b7NkNS45nTgX5geE=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=fnqOe7uT0sULQi7jgeNr/9HsLCL+AP3zCbmF24Q6NDeA9zHWqemEMR8TNtGTcImwa
	 B5jtCpybL85hbcVE/Wy5iEIGKDBUY7TRTeUw03V8fzs9wSRqagwreVglKoSZ/+4imr
	 zdvd+FyfEqIdHQdssNnGmPEkPVsH5Py/G+lHbUgHUMw5YGZ8FUMVKV5eawUnZBvf/l
	 dNbwYFM9ngnV4C0E8PNNtHowZBtqaVj5QC+wg3yLCYU7vQvdoJJc/uB81blgeSkKHZ
	 wOuNV1h9R5bemNs02B1prA5aZb9IO340oe1QOwmUerfVJaRCfNmHKu2ZP6qVxiozfA
	 /fG8r9Tro11Gw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3236180E1C;
	Fri, 25 Dec 2026 14:11:03 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9A415389
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:11:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7FDDE400E0
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:11:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nObiDZ-VUGKh for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 14:11:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 68E8740079
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 68E8740079
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:11:00 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id EA0114E41AB8;
 Fri, 25 Dec 2026 14:10:58 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id B8CFB602EC;
 Fri, 25 Dec 2026 14:10:58 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id BC4A81155006C; Fri, 25 Dec 2026 15:10:57 +0100 (CET)
Date: Fri, 25 Dec 2026 15:10:56 +0100
To: Jeffy Chen <jeffy12354@gmail.com>
Cc: buildroot@buildroot.org
Message-ID: <ay54Sh7OYyeaADDb@windsurf>
References: <ay5jbRv2cZc4CZ01@example.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <ay5jbRv2cZc4CZ01@example.org>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/xterm: Fix tgetent cross-compile
 probe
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

On Fri, Dec 25, 2026 at 08:37:01PM +0800, Jeffy Chen wrote:
> xterm's configure probes for the tgetent() library by compiling and
> running test programs, which cannot work when cross-compiling and can
> leave xterm linked without the required termcap/terminfo library:
> 
>   resize.c: undefined reference to 'tgetent'
> 
> Preset cf_cv_lib_tgetent via ncurses' pkg-config metadata so xterm links
> against the configured ncurses and any split terminfo libraries.
> 
> Signed-off-by: Jeffy Chen <jeffy.chen@rock-chips.com>

Thanks for the patch. However, we need more details. Which Buildroot
configuration causes the problem? How can we reproduce it?

I don't seem to see any build failures in our autobuilders:

  https://autobuild.buildroot.net/?reason=xterm%

Also, since when does the problem exist?

> +# xterm's configure detects the tgetent() library by running test programs,
> +# which cannot work when cross-compiling and can leave xterm linked without
> +# the required termcap/terminfo library. Preset the cache variable from
> +# ncurses' pkg-config metadata so it picks up ncurses/ncursesw and any
> +# separate terminfo library (e.g. -ltinfo / -ltinfow).
> +XTERM_CONF_ENV += \
> +	cf_cv_lib_tgetent="$$($(PKG_CONFIG_HOST_BINARY) --libs ncurses)"

We normally prefer using backticks, i.e:

   `$(PKG_CONFIG_HOST_BINARY) ...`

However, shouldn't this problem be fixed in xterm's configure.in
directly? Not clear whether the test really needs to use
AC_RUN_IFELSE() or not.

Best regards,

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
