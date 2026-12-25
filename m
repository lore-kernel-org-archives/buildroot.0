Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D70AC606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 16:40:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=dyRm/r6x
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DF779606CE;
	Fri, 25 Dec 2026 16:40:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aNTl8CAafBIU; Fri, 25 Dec 2026 16:40:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org D59F76063A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798216848;
	b=VhYEw3JhKnKcjRXa1vl4OPSkjEN70EPbOPvWZD6FskUM/Lww8Mb/EpGMmeMUvzu1j2bI
	 tSCZK5LvLo2B/vLvRrXNIYJfwWmrj8Ov4w7p7BfIg668TVKGeO9RYeOh/riDymKeGqd7e
	 0kuLMqAA2du2RhRYUD/IxoOXnN+fwm4JR5UtHzfcphLgOFlUerEYoEs9bOeUydgGvFBvn
	 Uu2TGu1y7Gp4uxHRLzZL03/Gc1MBFGrO8v7CxtdZQcZ61Oxxb7J9m85EGBSY68hpYuSR2
	 wu4j6to7Dc71KOgA5V9oGJgJ2bbSANH+st+GxIYg2bHYDJEYRD0B+Jum7Itjl1z0k9Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798216848;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=+5FMkxydNSPQenoSGWyIfRv9HH74NBu4KiO2jE6ekUk=;
	b=D/1bUymEO5JvYp1VyaPPstO0vCq5B5jhHOD/z4zojOXNfMJ+kqDHyWP1pl+4FWJcL+cR
	 zCiAnNM/+v/pLP6mSoEN4UqobI2u3he4yg1Hcs43/Kf6ElEsItf78/YhvAvn2xVMzABAI
	 clV/FjXD5M/0JqhpSbXXYmqH4sr3DPQkEYXKhCv5Xmr8ftJOpyGtAbR6+Im5UgPId6KVV
	 VrYb69ed/pZ7NNr6M0gVErc+c4ApOFrkTPXQo0wlRR1iyXQy7tbxbkZ7U6jPkvJoSiH0M
	 rHOgIG3r2FrHhPIpdK8DZawhgqQqwwjqcI1QpJxtkd9Xgq6Z8idgCd7Jp5m4W1Ii24w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798216847;
	bh=+5FMkxydNSPQenoSGWyIfRv9HH74NBu4KiO2jE6ekUk=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=dyRm/r6xI52n3xWAzlwFDfqg2gV+//SwNe2bzoKbaN5OHk3OpNQW3S+amW7qmm/zP
	 Ub+o4fnPNOc3bsAlZVwaeUfNYwidoxcTLkzq/Wz30k95FFs2j0DyY0Tba3hnnA88ji
	 dsjHTbid3Hu/XOYQZeQBK0r3IQ66MQtCpkbji5DqMFHx60oqAv5D7ua7RPWXbHXK2/
	 VKiYXwUDed8tQkqVA8KAJWpD+kep0GuqxPGJirM7jxkrePNZyKgZuiHagG7DICGyjt
	 9NTmNDJFo8rjyhZ69aj0nsxY/BDfJnHP+O41IwWGQDlL09ixX1KRWYO7WZ/q8t9iKj
	 m7ZOEq6cY7PnA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D59F76063A;
	Fri, 25 Dec 2026 16:40:47 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id F173B6C
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:40:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id EF1CC80BD2
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:40:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Om6ns2dfZjog for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 16:40:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org E310180AE8
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E310180AE8
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:40:45 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id DE2B6C0D635;
 Fri, 25 Dec 2026 16:40:41 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id C09DF602EC;
 Fri, 25 Dec 2026 16:40:42 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id B9B3611550051; Fri, 25 Dec 2026 17:40:41 +0100 (CET)
Date: Fri, 25 Dec 2026 17:40:41 +0100
To: Jeffy Chen <jeffy12354@gmail.com>
Cc: buildroot@buildroot.org
Message-ID: <ay6cOoD6FssHbHyA@windsurf>
References: <ay5jbRv2cZc4CZ01@example.org>
 <ay5_IITq1vDuLv5a@example.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <ay5_IITq1vDuLv5a@example.org>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2] package/xterm: fix tgetent cross-compile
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

Thanks for the new iteration.

On Fri, Dec 25, 2026 at 10:35:12PM +0800, Jeffy Chen wrote:

> xterm's configure probes for the tgetent() library (cf_cv_lib_tgetent)
> by compiling and running test programs, which cannot work when
> cross-compiling; xterm ends up linked without the required
> termcap/terminfo library.
> 
> Preset the cache variable from ncurses' pkg-config metadata so it picks
> up ncurses/ncursesw and any separate terminfo library (e.g. -ltinfo /
> -ltinfow).
> 
> Change-Id: I967a5350155c2cbc106fa8fcb2a288501aee8204

Please drop this Change-Id field, it doesn't mean anything in the
context of Buildroot.

However, please add a Fixes: tag that points to the Buildroot commit
that introduced the issue.

> Signed-off-by: Jeffy Chen <jeffy.chen@rock-chips.com>
> ---
>  package/xterm/xterm.mk | 8 ++++++++
>  1 file changed, 8 insertions(+)
> 
> diff --git a/package/xterm/xterm.mk b/package/xterm/xterm.mk
> index fb6de107e9..f29c50f472 100644
> --- a/package/xterm/xterm.mk
> +++ b/package/xterm/xterm.mk
> @@ -18,6 +18,14 @@ XTERM_CONF_OPTS = --enable-256-color \
>  # Avoid freetype2 path poisoning by imake
>  XTERM_CONF_ENV = ac_cv_path_IMAKE=""
>  
> +# xterm's configure detects the tgetent() library by running test programs,
> +# which cannot work when cross-compiling, leaving xterm linked without the
> +# proper termcap/terminfo library. Preset the configure cache variable with
> +# the libraries ncurses reports; ncurses' .pc file already carries the
> +# separate terminfo library when built with --with-termlib (the Buildroot
> +# default), e.g. "-lncurses -ltinfo" or "-lncursesw -ltinfow".
> +XTERM_CONF_ENV += cf_cv_lib_tgetent="$$($(PKG_CONFIG_HOST_BINARY) --libs ncurses)"

I did comment on v1 that `$(PKG_CONFIG_HOST_BINARY) ...` was
preferred.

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
