Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C635606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 23:01:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=fsDcaL/l
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3833D60600;
	Sat, 26 Dec 2026 23:01:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id b7R6n8abHvrb; Sat, 26 Dec 2026 23:01:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 4B0BA60635
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798326091;
	b=XT/kE5UCZB0DsTcj5FvHnza9IgS2rbdD4s6BhLChdBv6AzIUeds26AKSsya5vaPAG1YH
	 QvzFh//V9ERhcnfd6j7b3Zdx8R+zr2f/cRmb0etkuvUGTiMDN9ePnAk22gCO3r4wf3YzQ
	 bFkZx+n1FsTbVaDVIQVCP8kEDXsi8jme9guBh/RzbaDO87sU5eL8uw6JF2+RmvRMVyqWR
	 aAnQUJRgcDID0ajZiuK1fIVwGCiv4gegCc/cExlYqJ5W2GkumPS7paitihzPmZoGsbOh6
	 krEOlAPNLb1drV6o2nQavotc4EtyBmErKjKCg7IGbMOgdUmI0ue/vQ15ArvqueDAg+w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798326091;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=3SrmgWKr+hXEEFJhaLVGp37HQgmA2TWa3P2yDXOMNdY=;
	b=i8lxmnng2K+X+hOkOF/nBiX7tUR/26loleMoHOka2A697+dxwh9h1qSHohHeC+AVn/tH
	 Y+dxyY0m53wkljlEmh4JN7a8P6h5rMGNhqYl+I9KnOJS1Mvcc07Jw9yKjErC6UW6FSO35
	 vye9gXQlAD3hbZMHAWj/UtT2Mphjah/eb0/4Dg+9WwqrVh5X8N1CLGeyumyE/vXn80JxY
	 F4IA/blYNaMBvczQOjf6W3LmJKiLYOit2Wd0nqvP9xSQgTtiK5itRlkg1a5OnvVqyY3w3
	 S6RpoXzxUw6+xqPKIFXUGtCEL+Qve0YFl+IxcH6UeMEmxrsr2BS212TyhGWjHLcQJlA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798326091;
	bh=3SrmgWKr+hXEEFJhaLVGp37HQgmA2TWa3P2yDXOMNdY=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=fsDcaL/lgFiGE0gib7DtRHGUAiOI+oOCW5zYFflcVkB42qGVB+dealFnB/vU4a+so
	 5g+Smr2eJ9aKB4yBnsc+KK9dTxh8IxuDhULAwwg9NmlME1LNMVcPUIc0hBIF6kjFu6
	 MkF4OrNCrBnTIjatIrH/GICSJJvCKniLJFJjJfnJ/Z0O+5Wpj2FHpkCxlokWiiaHFX
	 upVoIpCfuk9vJrRaIHhS4gy+coRAGi0BWHi1bvKnAIgXou1WkbKUPq4I6JE3S+Amee
	 cD0SBwpAu5W2CCR68MjrXKuNU7jGqg8jXosrgrn/2p6Ir/oTQ8XPsy73DRbTQILHDW
	 /8EMZ80kLUtEA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4B0BA60635;
	Sat, 26 Dec 2026 23:01:31 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 008D343
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 23:01:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E69DD60635
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 23:01:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id q4SdmIpoWWV6 for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 23:01:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org E6A9E60600
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E6A9E60600
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 23:01:27 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id ECB52C072AF;
 Sat, 26 Dec 2026 23:01:24 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id D7297608A6;
 Sat, 26 Dec 2026 23:01:25 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 3C69911550051; Sun, 27 Dec 2026 00:01:24 +0100 (CET)
Date: Sun, 27 Dec 2026 00:01:23 +0100
To: Marcus Hoffmann <buildroot@bubu1.eu>
Cc: James Hilliard <james.hilliard1@gmail.com>, buildroot@buildroot.org, 
 Graeme Smecher <gsmecher@threespeedlogic.com>
Message-ID: <azBGt1dhet99Cbpa@windsurf>
References: <20261210213137.2781882-1-james.hilliard1@gmail.com>
 <76bbda3a-2c06-4040-a4b8-a3944da5e9f0@bubu1.eu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <76bbda3a-2c06-4040-a4b8-a3944da5e9f0@bubu1.eu>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/python-orjson: remove package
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

On Fri, Dec 11, 2026 at 02:07:05AM +0100, Marcus Hoffmann via buildroot wrote:

> I wish they'd have just released a patchset against orjson that fixes all
> the vulnerabilities they found. Would have been waaay easier for the whole
> distro world to deal with this. Their metorjson fork is I guess the only
> viable solution for pypi users, but in it's current state is too messy to
> quickly extract the commits that fix the security issues.
> 
> So, yes ideally we could just ship a fixed orjson release until people can
> migrate off of it, that would in general be a lot easier and user-friendly
> than removing the package and forceing a hasty migration.
> 
> Do you plan to submit meteorjson to buildroot?

Why don't we simply make our python-orjson package download/install
meteorjson instead? My understanding is that meteorjson is really just
a temporary fork aimed at fixing the security vulnerabilities.

On the other hand, this move would not warn our users that they should
move away from python-orjson, since meteorjson is only going to be
maintained for a few months if I understood correctly.

From my perspective, dropping python-orjson as proposed by James is
also a reasonable solution. Upstream is clearly problematic, so better
drop it, have our users notice and fix their code base.

Unless someone proposes another solution in the next few days or
strongly opposes to it, I'm going to apply James proposal of removing
orjson.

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
