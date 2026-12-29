Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3091606A335
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 14:06:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=W9LFQ7CW
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A2C8C80934;
	Tue, 29 Dec 2026 14:06:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 761d7ZKOoADg; Tue, 29 Dec 2026 14:06:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org B3FE180BFF
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798553170;
	b=W9C5VuS5UpKnWMgfMo/IrkIWK8h81G/qDX27lAEwpHMCWSg0igzE+OoH/iM8gYjmZ+TG
	 9PxBw1f8mF/wrqY5ASODVdEpGzEde8QA8AOjl6DZDjFoNkM+DXu04ACfPCB/Mo8P11pxP
	 XPRFP2sY2FbDPJoaU2A+xRTx2H/WMyoKu9vtcxQxU9JoDNlHz6PfPNWLXtmrtxG64La+u
	 tHX+LHnFFYY9G8xbW9xU0hCtVaNAdkBt7Hd2/FxcD0oN4VNAzCGWir0AyFTxcs0+kZgt3
	 iXHXZRumuNCYVmInwFCGs3+NrC3hd1k4uF9EmeZqHsXQNWPmFT7Zd59CpDsmPwvl4jA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798553170;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=KHb9RemOXiLI8znKjcXRYyy3tiQ1UvkY6VG9IfUHiGM=;
	b=DyoBULCl2csqj8FkhQIxP9oJYZ2JiGLp/YH3L6tnbOW5JXcltz+Ibj5GDViSt+E33lwQ
	 HTjX9tX42AB0QcZndyP7zAtaZi93czQnqA6Ped3STQxRt+spW5zJ3gpWck6WN9N2T2QTS
	 nlgdTGgXqq6/cqSAGP4hFBu2s2P0+JvMNGABsFcDcSHr+Uc03IMLIE8SQ6rz83tUgEYyy
	 sTRiKsAWnbh90U3PLmXQtp30UO/EKi/3uXiWAvy+DM8Nr6Rkox6jLv8GF2OFzmxq2x64z
	 KU5CxlN4oa6nRx3b8g6EzWfRtlpIz2JWs6hI5CrGnVk1gbazTBrvYLk3UXw+Q0DlVPg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798553170;
	bh=KHb9RemOXiLI8znKjcXRYyy3tiQ1UvkY6VG9IfUHiGM=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=W9LFQ7CWyw4U/qkBEh1mQBhvgkGnxqV1WIRT5RiwkuyeyfDhMo2pzBUAf8+CzvHBT
	 jpEOl59eFMwSA8dDi1BMSp2IrHdMXX1i1S8p06fSDhBvSe2c7EUjyqQpFm2zi3R1gf
	 P8buX6kWVHivKdG3gesgnTXm3KaSSrZijUVaCD7BrgfDQyIXwZJKBICBSK12rLiosy
	 PowLkktRmX97mRgRNi0lrI7LIpJ9/9Z2fuIN6vGg5wPuw/n9THGC6ej1F8ZYT2Dm/0
	 5nMW7qVfWPHwc/H2qTQVqJwTfm9rCmUk5uyczP52Re5yYsZHWBGGCfsbfLHRcJPbD5
	 knRBwAdXor8Kg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B3FE180BFF;
	Tue, 29 Dec 2026 14:06:10 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 8F2D41A6
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:06:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 74E6180BFF
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:06:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kKyuitOaIp27 for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 14:06:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 5E8CC80934
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5E8CC80934
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 14:06:06 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 3F0BE4E41B26;
 Tue, 29 Dec 2026 14:06:05 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 05B3360772;
 Tue, 29 Dec 2026 14:06:05 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id ED16111550051; Tue, 29 Dec 2026 15:06:02 +0100 (CET)
Date: Tue, 29 Dec 2026 15:06:01 +0100
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Message-ID: <azO92fovJKuz-ZKF@windsurf>
References: <20261210151112.2421995-1-angelo.compagnucci@gmail.com>
 <20261210151112.2421995-3-angelo.compagnucci@gmail.com>
 <azOCFem8RBsA80Sa@windsurf>
 <20261229103756.2438625-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261229103756.2438625-1-angelo.compagnucci@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v7 2/5] package/python-pyside6: new package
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
Cc: Dylan Bespalko <dylan.bespalko@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>,
 Roy Kollen Svendsen <roykollensvendsen@gmail.com>, buildroot@buildroot.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

On Tue, Dec 29, 2026 at 11:37:56AM +0100, Angelo Compagnucci wrote:

> > So building PySide6 does require GUI support with OpenGL? You can't
> > like have only the bindings for QtCore/QtNetwork and do non-GUI Qt
> > applications in Python?
> 
> You're right, OpenGL is not needed. PySide6 skips the OpenGL classes if
> Qt6 doesn't have them. Widgets can be left out too.

Good, so it was worth asking the question :)

> QtGui has to stay, because the PySide6 CMake files always look for it:
> 
>   find_package(Qt6 REQUIRED COMPONENTS Core CorePrivate Gui GuiPrivate)
> 
> So you can write a non-GUI application, but Qt6 must be built with
> QtGui.

OK, too bad. Perhaps a bug report to make upstream. I don't think
there's a solid reason for this.

> > Is it because it's easier to re-use the CMake machinery with one
> > package using PYTHON_SHIBOKEN6_SUBDIR = sources/shiboken6 and the one
> > other using PYTHON_PYSIDE6_SUBDIR = sources/pyside6 or are there other
> > reasons?
> 
> Yes, that's the reason. They are separate CMake projects, and PySide6
> wants Shiboken6 already installed when it is configured.

ACK, this justifies the two separate packages indeed.

> >> +PYTHON_PYSIDE6_CPE_ID_VENDOR = qt
> >> +PYTHON_PYSIDE6_CPE_ID_PRODUCT = pyside
> >
> > Do you have any evidence that these are the correct CPE identifiers?
> 
> No, same as Shiboken6, I'll remove them.

Perfect. Indeed, putting "bogus" CPE information means we might miss
the actual CVEs when the first ones will show up. So it's better to
have nothing than to have bogus information: when we have nothing, we
know we don't have valid CPE information so we have to be careful,
while when we have some CPE information, we assume that it is valid.

> > This is not very clear. Do you mean that the value passed to the
> > -DMODULES option *must* be in the same order as ALL_ESSENTIAL_MODULES
> > and ALL_OPTIONAL_MODULES?
> 
> Not exactly the same order, but a module must come after the ones it
> uses, or it doesn't find their headers. For example Widgets must come
> after Gui. Following the upstream lists is the easy way to get it right.
> I'll fix the comment.

ACK, thanks!

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
