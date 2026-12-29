Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BF7B606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 22:01:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=T/KreqlW
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 54E4840592;
	Tue, 29 Dec 2026 22:01:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZoD0J3loa69F; Tue, 29 Dec 2026 22:01:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org CDAC540352
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798581700;
	b=Q8r2YOpmZGIJ9nwu05m0ezamBaUu5G9lGET3FrOxn9M99+I19Tb26sVa7nbtm66bDnbO
	 K+P/PoSslp8thiD2DL08XDckLe/eHPLruVvfoZCGpcuPuhMf/azAMnq1BJSynIQNZoVag
	 LiLgpZ+cpBGA1U82Y9qnVzhlh6pFJiGagxBL/mZxJrgW8V3gBss04rwVNYpUEGocWaODF
	 224Pka6aVOHQSmrEgxUI8moDXC/zhZG8P83mtTPbGtaL0Xr01VRuZs7w4eTvcbJjB1paT
	 KJCGYzaX74aao8pAZ0oTQ6dLdmOwLXA9JlEUv2vHqNRtcpVt+d6cWeqdewjHbZ/iX6A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798581700;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=0K+iWV3lzOGCSmh74BnsjH1293ypbVExE+fdgiJ8iSw=;
	b=sDkfGOxdjYsFTkvg9u0FWTJyzFy9+o2hAgJmbLY0PO0IG0kjaZE+BmNUAbqtQo83jaB7
	 irjI7kqiO/QCe3AiiPgzCTd9iSb0DLjIchP9BQiwWSoNu5ZMUPTeUzgRtFJM6cqxxXGAN
	 avhyRprcsfiYhXTGGbTwcadJ4quY2RwqxDXp91kS8ZC1oP+tKzoQSs/udgmllMs8wiuxy
	 0LqxxlcpN8bjg3o9Vk7S0wk+C0TZoHkzrw60LIIDl8H+obZ9id9tSHwj6XPCNR2gU/BvY
	 Z1pJ+kjLkqeQCt8Nhns3TJZUKbXVzp/RfH4P4ROXCshiJ1NJuewlD02LK3r+elFCtGA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798581700;
	bh=0K+iWV3lzOGCSmh74BnsjH1293ypbVExE+fdgiJ8iSw=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=T/KreqlWnB+VUa791W47X0ttvcQjeoiYN/iVeqcjJZ6LoPt4bfB1rCDys/0HlKYHO
	 aRVW9ZaFmxyQzvtZlDEnmpltB5iMt6MWq84SWEcJsmys+yojlb6mJB7kLdSdDLXXPk
	 8KG/ACVsF2F1CglMYWw6hzhLfP1+noGHAgGSutVC5//s43+0y+86Tjp8+RGcOnXCtZ
	 KQy5ixng48IEuwSOFD87V0ns7GHp/8oZdMCseU+lENzSEpnNT3by3FVl3JrjkTqHsu
	 k5Bx5p2NBaAL06olh97BAJumPP5GQVCSLWCP8cZjrdAWDDFMhX0Dd0Rm11acnoCfFX
	 0Ity+5f/KrUlg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id CDAC540352;
	Tue, 29 Dec 2026 22:01:40 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id E52AA43
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 22:01:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D6E6B8071F
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 22:01:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7w7YMXVoNX95 for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 22:01:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org EC253806E7
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id EC253806E7
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 22:01:38 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id D9158C1BDE4;
 Tue, 29 Dec 2026 22:01:35 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 779A5604CB;
 Tue, 29 Dec 2026 22:01:36 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 3656F11550051; Tue, 29 Dec 2026 23:01:30 +0100 (CET)
Date: Tue, 29 Dec 2026 23:01:30 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: Thomas Devoogdt <thomas@devoogdt.com>, buildroot@buildroot.org, 
 bernd.kuhls@t-online.de, thomas.devoogdt@barco.com
Message-ID: <azQtYozYC8uUh2Hh@windsurf>
References: <20260103110731.2325676-1-thomas@devoogdt.com>
 <20261210153804.145379-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261210153804.145379-1-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2] package/icu: disable icu-config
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
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

On Thu, Dec 10, 2026 at 04:38:02PM +0100, Giulio Benetti wrote:

> Since only HOST_ICU_CONF_OPTS is touched, and the target icu-config is
> still needed (package/raptor and package/cppcms call
> $(STAGING_DIR)/usr/bin/icu-config), please make the title say so, i.e.:

But if there's a parallel installation issue/race with host
icu-config, why isn't the problem also happening with target
icu-config?

I'm fine with disabling icu-config, but if there's a parallel
installation issue, we should be disabling it for both target and host
(and the few target packages that Giulio has identified as still
needing icu-config should separately be fixed).

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
