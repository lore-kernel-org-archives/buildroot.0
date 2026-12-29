Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78BAA606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 21:20:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=gdMjVdhy
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 517C040540;
	Tue, 29 Dec 2026 21:20:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bZfMC3IrIP_Y; Tue, 29 Dec 2026 21:20:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 54F9340520
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798579218;
	b=MKbU7/BvoK1JwJ3/ZWDRPp3P3icQs/nNp+9uU9KooH3nA00IotQqzN+SE+4EvOjcqD44
	 v1Xoaki/HTbFsyEmVCKhfSst7+vWECgRFq1UKx/4v2KOMWSdwuYBT9xTGyaJHwqwlHLZ7
	 U1T7gRrk7Vc7Xhzs/egag9UuKiOUV89I3LzZx9u7qo5rwTiJoUAu5yNgSsXC7feE+TVBA
	 PD+UVtsdywXhJ5sG27R0lvsMAZ9D0swiICJFAICUqZT//9Y4idXxdfTQGN/6Y1M7v28Z5
	 egGJNz/mrA7t9Wllao6Mg3BSibZA8ivRB04OGyha0s3YFohN2nO63Garo9Do9TmG5cQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798579218;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=/FFv5mYI129QUOmeVvLQWdJroYLEK2OMVr7H40r4zCw=;
	b=tRqhRMXSha6DmmvMjmQ/1sKgVgxu8Vzs1wCDU4F9JTasv5cnxuN8cW6L8TWECTLID3IK
	 bIdOJaNwW0hjOjWWOXAxcR4LQd9E9A3jQPFYZkduWbRKzAjpGfun/e7mS3B+NSHZMDt22
	 sbBJLhreHtH45ZCtn6WWR/lc014nOyhYcIOEXN1LmRBRJoE8hPFrWv9I2dvDRSu0QDf4p
	 uSDTb5pokkNf2UlkPu06SZvC6hY6hidQSih3ot//i5c9BlvzWNDVW3ybgdsKbRGAYq6th
	 kNHdywaZWUSiltZgEkWdRFQlPNBY/35XD1P/iqsrq0jzGs2V9Tmy3+YzdjSGtkjc5uw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798579218;
	bh=/FFv5mYI129QUOmeVvLQWdJroYLEK2OMVr7H40r4zCw=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=gdMjVdhyLEAiNraLFU+j4udwJJEt1kr+sDy9Mh1GsQe1H9TKV0nUIhWVGlmes+mQ6
	 7bgNTDckMp4R9OPunUDv6nr3igLEazqDih86x5XQr9bTtCDUMh7YPNMRpC4K9EcwpC
	 A4cQiKs7nLRlxgWhtEUIYtvDs8RpButo+CcRPjYRQM5lcoSciOifMSaJ8Xf088NpvK
	 +womBNMG5NTvShHFqCYS956rp5m82ILtgIDQcjMetl9KJDbFd6Nx0/5LgRuOHSwtzg
	 NJ46CFMQbsdRg9hvBG3IYXvqKN33lf8H/Iubz5jcg0TyGwCqt2bQkeHZ84O1FUfINR
	 hv5fzmOp8ltFg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 54F9340520;
	Tue, 29 Dec 2026 21:20:18 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id C70A743
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 21:20:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C4C0C60681
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 21:20:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 56fRTNN9TDKB for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 21:20:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org AF4A060687
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp3.osuosl.org (Postfix) with ESMTPS id AF4A060687
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 21:20:15 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 979594E41B32;
 Tue, 29 Dec 2026 21:20:13 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 50D84604CB;
 Tue, 29 Dec 2026 21:20:13 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 2690011550051; Tue, 29 Dec 2026 22:20:07 +0100 (CET)
Date: Tue, 29 Dec 2026 22:20:06 +0100
To: ~ysi-camerona <cameron.auser@yardi.com>
Cc: buildroot@buildroot.org, giulio.benetti@benettiengineering.com
Message-ID: <azQjQAxyQ_HswRou@windsurf>
References: <179855307230.3767.17531364873984843933-0@git.sr.ht>
 <179855307230.3767.17531364873984843933-1@git.sr.ht>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <179855307230.3767.17531364873984843933-1@git.sr.ht>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH buildroot v2 1/1] package/rpi-pinctrl:
 create package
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 07:37:17AM -0600, ~ysi-camerona wrote:

> diff --git a/package/rpi-pinctrl/Config.in b/package/rpi-pinctrl/Config.in
> new file mode 100644
> index 0000000000..c4b0140983
> --- /dev/null
> +++ b/package/rpi-pinctrl/Config.in
> @@ -0,0 +1,10 @@
> +config BR2_PACKAGE_RPI_PINCTRL
> +	bool "rpi-pinctrl"
> +	help
> +	  pinctrl is a more powerful replacement for raspi-gpio,
> +	  a tool for displaying and modifying the GPIO and
> +	  pin muxing state of a system. It accesses the hardware
> +	  directly, bypassing the kernel drivers, and as such
> +	  requires root privilege
> +
> +	  https://github.com/raspberrypi/utils

Patch looks fine, but one thing bothers me: this
https://github.com/raspberrypi/utils repo contains many other
utilities. What if we want to package some of the other utilities?
Will we end up with one package per-utility? Doesn't seem ideal as we
would have to bump all of them.

Should we instead create package/raspberry-utils/, with sub-options
for the different utilities? We don't need to support all of them from
the start. Supporting pinctrl would be enough.

The one thing that is annoying though is that the top-level
CMakeLists.txt adds all subdirectories into the build, without making
it possible to decide which tool gets built. So the top-level
CMakeLists.txt would to be patched with a patch allowing to select
which utils should be built.

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
