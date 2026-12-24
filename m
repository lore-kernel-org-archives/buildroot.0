Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AE9F606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 09:26:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Y06zLjYq
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1D9DE40CFA;
	Thu, 24 Dec 2026 09:26:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id O_ilMUGgjjKm; Thu, 24 Dec 2026 09:26:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 2160240D16
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798104365;
	b=dcfv+EI1L/Yv/DA9rUQl+KWXqnfSvX1VEMG9TezCYa0HavTTpFPmfPuB0G0adKp5Q2XP
	 PQTtaTc2rQwSuZSCqtDpC5WMQtmYQSFPpg0ja6peU5Mk58q3LM4KSBE1yMhaH+uMTZec8
	 /wm5ZqcZTMDEJ8Vh34H6Ni5TaDhHdkdw/WosUWOhulOl0rSwervYABALHfepApdDGtaOY
	 /06X1O5d22MRU94dUJOa8ZVzk8a7/BlpDhy+uBQsPRMB0Pk0JqAQ3iepw2c7JoZa9CotL
	 FNk6bY21tkZqbNGGY2b1ZVw86zdyuh1jeei3Wwu+HYlWq5EHF1JhE2G6euKSsMtf7Fw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798104365;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=ayLZ4dS6LyhWfv/+6iKexITnd1AshwrSEFTpmJiUkrs=;
	b=mh0qm3fVOL3YymO5FJHYcbnHxKPtqBlslyTEq/VgXk2zQyjURu4mJxFJzu1s25I9w/WJ
	 XREptn7pDXyf7/5yErtUgaPutKeExNwKs4XPi9tTaovJaBA0tey/8w78BsaslJ7t1E7Go
	 9N+iTCX+W/ofprcI2Im2HRGlJSFHmvXiVYwr3bMqRfh7HOJdP8llkUQayY9nEx/gTFYo8
	 PZ72sHO0zE8KDLVLYMfy7Rqzgooe0LESKrPJ2WsNsEevrqBWyRSt93ioEWVsBgO9C6/S9
	 kGRB4V1qcfuN7BSTxE4171BOK/stInrcY1w+fHlE3NI+C/JPIzlLC1DaX8OudVjdtrw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798104365;
	bh=ayLZ4dS6LyhWfv/+6iKexITnd1AshwrSEFTpmJiUkrs=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Y06zLjYqgmabdeK4q88kVHuLK+UY//oMDTRnT0UUUHuh8Tv16mKtObgRqAF824myY
	 hJGcwX9Lvk3bWFhBL5u8WsaegxKV9CAOLzDXU0YLGc26r5I6zHP2wlU1Irnrq4FKaf
	 oLuB/sun3ja+6KkADlg5QND9OJEG3Px4QTAxkSDSxFck5Inqt6Bt7bgxYyNThDO7xK
	 Nx5K0WvkQSAVPvHIlqd5ioWDeGUN61eA9CngXaeFNRrR9hxe58d+v29HHm43OTBpFw
	 VePj/ES4uPmYBl/nKSj6AfxjtKsTWGmeILKmVSBvxoPOgkDCzmp4/Jih6vvTxt7w1J
	 v9gtLqY0e89eg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2160240D16;
	Thu, 24 Dec 2026 09:26:05 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id DCCA61A6
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 09:26:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id C2F5660B20
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 09:26:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hrZQypIdker1 for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 09:26:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org E462160B16
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E462160B16
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 09:26:02 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id DA7314E41A84
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 09:26:00 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id A7D3A604ED;
 Thu, 24 Dec 2026 09:26:00 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id D9E5B103C0F9C; Thu, 24 Dec 2026 10:25:58 +0100 (CET)
Date: Thu, 24 Dec 2026 10:25:57 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Dick Olsson <hi@senzilla.io>, 
 Eric Le Bihan <eric.le.bihan.dev@free.fr>,
 =?utf-8?Q?J=2E_Neusch=C3=A4fer?= <j.neuschaefer@gmx.net>
Message-ID: <ayzkw86Kt705JiD5@windsurf>
References: <e788c9bb66cb5473ec05b0db0c500996a3f77f57.1798062664.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <e788c9bb66cb5473ec05b0db0c500996a3f77f57.1798062664.git.giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 01/10] package/s6-linux-utils: fix multicall
 build with uClibc-ng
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 10:51:25PM +0100, Giulio Benetti wrote:
> The multicall generator drops local includes from s6-mount.c,
> including the fallback definitions of MS_LAZYTIME and MS_NOSYMFOLLOW.
> Include mount-constants.h in the generated file as well.

I guess a better long term fix would be to contribute to uClibc-ng
those missing defines.

> +The generator strips the local includes from s6-mount.c. Include
> +mount-constants.h in the generated source as well, so MS_LAZYTIME
> +and MS_NOSYMFOLLOW are available with uClibc-ng.
> +
> +Upstream: N/A, upstream rejects LLM-generated contributions (https://github.com/skarnet/s6-linux-utils/blob/main/CONTRIBUTING)

This raises an interesting issue. How do we deal with those projects
that reject AI contributions. Does it mean we will have to keep this
fix forever in Buildroot?

Nevertheless, because the fix is so trivial, I've applied to
master. With the long term fix of adding the missing defines in
uClibc-ng, we should be able at some point in the future to drop this
s6-linux-utils patch.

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
