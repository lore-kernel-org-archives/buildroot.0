Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31253606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 00:00:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZxkNGxZ2
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id ECC5B405B6;
	Mon, 28 Dec 2026 00:00:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cDz_6e_80_WO; Mon, 28 Dec 2026 00:00:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 1F86B4059A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798416039;
	b=RgaD3P9J8iLvm3tbQqYLwp2qlFw/SIkKHtVan3Mr39f5NDoTVUhAPwgjt27wFYM5bYuR
	 CvBiFgcZyo5n3xJi/xA9VhUSRPO1sr+IoqF7egeqaTVumHJ+KwAV1x2q5u/jT9bTD/pX+
	 XvvDs7EoRA+8bw8DIWkecmyV2W3hl3Dg4KnhE/HxxF51YAj46ePpulL3A1y/5GYoeu/2c
	 XI8ELdI2GhyUIb3zxSpjhbs2yysXO3bioMSSinXtGHcmJQCOghjpr6L3w/KUZcTlhC37J
	 37AewMxidrZ+XHsuUMn46E3EsDiXD1KSpuz8Yq6HcJJbuE6bZRVDrvDQItsERuVqV2Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798416039;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=dnCUKX5NCk0XbGRz0O/mjEUsAuYgb94WESR8BNH6mlc=;
	b=L5NbE9uvJkUijLdcBFKyqm92aVLeRnkbBKC45TO5Ha+L9jX3Rd0MpaC5eFO2r5FkL+W9
	 nw9xWFhDA3HcKHBRXpafzw4jFSVPD5S+h5x26lCMVn5B4GIPWapsAv5SyB711O6ED8W0E
	 +IfeZSyHGMaCjuwnIobwLDvoe1OzKE1L6wD/RkU1p1G0t7BsTLc8/8vGLYCmW8F3hBBCT
	 nIJdOex2qudeJw/npTjTK4XSz/aADsExEztZOMGSHVcKj7oUbVc3ZQPBQlPVJwe29cEvL
	 Gnk8sY7O/Rdm+z2Tuu0vQsQuqSyiIUzYY+U0IxGNO4uZKiM4ykNNk2EGXKMsdBk2dKg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798416039;
	bh=dnCUKX5NCk0XbGRz0O/mjEUsAuYgb94WESR8BNH6mlc=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=ZxkNGxZ2mvUu6r9+mlPtn+EPcJoXwnJgMuIwOnDsm1uI/j+ORO9Y/7Ww/nEqboJDZ
	 DTyqz7T5ouDnrDiKBF5fS1RjE6j3tiWDhV73qUMR7hJ0BsoyhQnRvjm49srGTnrZVM
	 FKx/LDrM7mVyPt0GLNolludaq0oKHMTYwWxaOHXBzNgVjDvqNpV5Zj80gOrO1HZJhR
	 JTrcWzkHeZ8E5Ow12YSAnbeHcMjoy5okqznhwQXviq8QMj1LCxPpE1U4XXotGlQ7D/
	 zM9+vMvKcjoEaXARkkohd9FnX45ERP6EcLlD7UmMl6HpmPWbuYUG8LjB1pa5YguBkR
	 PaRfp9ujStH+g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1F86B4059A;
	Mon, 28 Dec 2026 00:00:39 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 71EE92A8
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 00:00:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 639D160613
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 00:00:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id USCjkIbyB5Sp for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 00:00:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 7140660611
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7140660611
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 00:00:35 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 84D542C81B76;
 Mon, 28 Dec 2026 01:00:33 +0100 (CET)
Message-ID: <81085d0e-b755-4b46-b673-70363049a66d@bubu1.eu>
Date: Mon, 28 Dec 2026 01:00:33 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: James Hilliard <james.hilliard1@gmail.com>, buildroot@buildroot.org,
 Graeme Smecher <gsmecher@threespeedlogic.com>,
 Thomas Perale <thomas.perale@mind.be>,
 Titouan Christophe <titouan.christophe@mind.be>
References: <20261210213137.2781882-1-james.hilliard1@gmail.com>
 <76bbda3a-2c06-4040-a4b8-a3944da5e9f0@bubu1.eu> <azBGt1dhet99Cbpa@windsurf>
Content-Language: en-US
In-Reply-To: <azBGt1dhet99Cbpa@windsurf>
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
From: Marcus Hoffmann via buildroot <buildroot@buildroot.org>
Reply-To: Marcus Hoffmann <buildroot@bubu1.eu>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/27/26 00:01, Thomas Petazzoni via buildroot wrote:
> On Fri, Dec 11, 2026 at 02:07:05AM +0100, Marcus Hoffmann via buildroot wrote:
> 
>> I wish they'd have just released a patchset against orjson that fixes all
>> the vulnerabilities they found. Would have been waaay easier for the whole
>> distro world to deal with this. Their metorjson fork is I guess the only
>> viable solution for pypi users, but in it's current state is too messy to
>> quickly extract the commits that fix the security issues.
>>
>> So, yes ideally we could just ship a fixed orjson release until people can
>> migrate off of it, that would in general be a lot easier and user-friendly
>> than removing the package and forceing a hasty migration.
>>
>> Do you plan to submit meteorjson to buildroot?
> 
> Why don't we simply make our python-orjson package download/install
> meteorjson instead? 

I think that would be an okay solution for the stable branches.
Note that you we'd also need to ship the compat subpackage[1] that 
applies some hack to force 'import orjson' to resolve to 'import 
meteorjson'. With this it actually becomes a drop in then.

Unsure if that's worth it. As I mentioned, the conda ecosystem has done 
exactly that. I'd leave that decision for the stable maintainers.

> My understanding is that meteorjson is really just
> a temporary fork aimed at fixing the security vulnerabilities.\
> 
> On the other hand, this move would not warn our users that they should
> move away from python-orjson, since meteorjson is only going to be
> maintained for a few months if I understood correctly.
> 
>  From my perspective, dropping python-orjson as proposed by James is
> also a reasonable solution. Upstream is clearly problematic, so better
> drop it, have our users notice and fix their code base.
> 
> Unless someone proposes another solution in the next few days or
> strongly opposes to it, I'm going to apply James proposal of removing
> orjson.

I'm definitely okay with just removing it in master.

> 
> Thanks!
> 
> Thomas

[1] https://github.com/trailofbits/meteorjson/tree/main/orjson-compat
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
