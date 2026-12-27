Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D60A606A320
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 19:47:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=So2+mHGu
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D5614806E7;
	Sun, 27 Dec 2026 19:47:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id S30FhK2AqA6O; Sun, 27 Dec 2026 19:47:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 028C6807AD
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798400851;
	b=jt3HMMOJo8h+CHCxaHoUXaKi+X1B5M3zEhIqvpcZaJsN7tLUrEDUa4QAwTw7o4OTJ1Go
	 i8SHp/qwS93PCjiLapwiyhXHyDhPAUyp/nwcyf8IwgpKLtZg2qw3OWngRJL7hSp2cfAf4
	 baPrUuax18IbDVDKp+Yc6+A+S6YHzHLG05vo1WVcglOEOaclNW0Zk+qPwAtIw/YyEWRDH
	 v44vEitP0hro/MULS5fARdGwPmYiP1NOkYZXPBsqrY8xiLc1QuEsW9AHosJzLUEghMlGG
	 zzxinZ542XLehVMgxd1IBaPQxkRNxf92Q7iKy3jhWMNDQpiBIsVIIz51EEOSxHkNJlQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798400851;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:References:
	 Content-Language:Autocrypt:In-Reply-To:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Cc:Content-Transfer-Encoding:Content-Type:Errors-To:Sender;
	bh=oNw0tw5mCfxfyELG5pr2y2nnujcn3NzVDlbWosMQaJE=;
	b=T2y6x3Z/rwrj0rlkUMLEvNgekO3tgoMpKqs5W7Wohr1FAC5K3rj8blR8vk2jNSh+DMuv
	 RN07osrTD7+5gjPUQy8isP7UkR5PgnQIwrYCLUk/1JIdYJqLyKHtHykB7hg4cu2WsJdbY
	 FDMkM+IFAQZdZmGldjcfWEhNas3irx2y3Q3VftEeWQQ5V9HxPYGggSLwXSY6h+W/ricVy
	 rDNBarH565wuY4TBY5Io+BK7jTKfijSW3BtYN1zf5/z5pNLiO7EpqozuNX8zXQLEuPSRn
	 fsAds9Xa2LwcE+G5jrUzMjzy+675XBspAb7kJSMEn8hacLhz8jQtopPeHlgJAL0qiXQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798400851;
	bh=oNw0tw5mCfxfyELG5pr2y2nnujcn3NzVDlbWosMQaJE=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=So2+mHGuSPjNynBT4zkn432tJuZWMhXghjIx73eeDYiqxvGVo7ZTZNBYdVbEcC8ZK
	 2v9s/rvA9a2m0EzBBylGmLF/O6ocONPZnzFZElL3fbgfN0wJLUbLTzS3BEVXnf2wuN
	 dSaBug4Jizv0C/Zh5LIyLxXnZCWsD/F+rEXM6yL6btXMda8+YXd3NxBZ0OgTrGJHao
	 Gq3QK2fF2wJFD5AeWUrWoZV266GIMZfk9ikc0H5kajMOeiHpAyuAIQHLQcqg01hZLW
	 nMQHC0n06B+Tx2ovbkJX9kA1HdwnEAJevyaVLSy3dvSGHeQZggBaeI5lji2C9fmi7S
	 hwY6UbQxQoymg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 028C6807AD;
	Sun, 27 Dec 2026 19:47:31 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id A5B2FD3
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 19:47:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 975BE807AD
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 19:47:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1b0GfmUQi-_o for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 19:47:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 05566806E7
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.17.20;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.17.20])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 05566806E7
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 19:47:27 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1798400845; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:YasODespgDuAcKRNVjXaav6jx+y3
 J/kKHIIXuutYwEjZkhYKyd7Uii1sd/edGNDs3fQGlv2qyB4l6J3sd6fLjrY2PHTxN9C5DkBoFBP
 1x25FUvxpwVpcBNoCNsXpcsWUWboqCJVd6Zh7yjI+0naCefAFJsazlZ7e7psydAPv9TO1sEgLkD
 2so9csRVuSSxU8es7noLEKOSWKWAQDFG6pcIiPWtk9oZfpi9ZDj7xDaeRGnXOSSJzTivyPGoIX+
 7JVdeiCVOes5A8Pnz01ZAMOzpCbPQ7TZhUXWnF/VJm9vky6YYM3IpFS5X/7UJ3T0MEHBuNHqD4J
 +h9vG0F0fu3x/g==;
Message-Instance: m=1; h=sha256: 7TfUZhxMf9boXX6qa7WRHbLDVA1gLjgndUgV4keLciw=:
 wxNlPDXR1Ownlhnv97adQp8FoP6e5E/I+m21q3U0bAY=, sha512:
 aD15AkEbhF8Tr+VaENMNPaa/Q6pWB31kkNDfCRpe4ZQ8E7jeIVU06CcgjYMObjab70ONnDAsaUoXi6jmFtYUYw==:
 hVV/dl76Sr206d4TNWH5SEtDA8WBhBqBaAOjEwcDbpYIFChWqVWfUT4V9STIkkgxQEDml+BKuYcJbieNxsFbew==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MBDnC-1xcuoH0VRe-009Vk9; Sun, 27
 Dec 2026 20:47:15 +0100
Message-ID: <d6841efd-4881-424a-b0cf-58633eeecb83@gmx.de>
Date: Sun, 27 Dec 2026 21:47:13 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
References: <20261226174753.581875-1-angelo.compagnucci@gmail.com>
 <20261227163357.345245-1-angelo.compagnucci@gmail.com>
 <84092b10-51cb-4425-a341-bea3536bf2be@gmx.de>
 <CA+TH9Vka=PYH0VNB8J83rfiPDvtp+Jfs1edHN7kc7Jk+o4_3mQ@mail.gmail.com>
Content-Language: en-US, de-DE-1901, de-DE
Autocrypt: addr=fiona.klute@gmx.de; keydata=
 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
In-Reply-To: <CA+TH9Vka=PYH0VNB8J83rfiPDvtp+Jfs1edHN7kc7Jk+o4_3mQ@mail.gmail.com>
X-Provags-ID: V03:K1:APx5AMG8xD4aVbdwTI2PrCq0fharLvHxCe+2K6iMPz2f+E6E54a
 GKWbx7UdeWiTGRR+X3i53YwCnPKcM/MYDact6qIw4Zi+kZWmmz5fqAC2bbPJNIx/18Io1NY
 VeQ6naLJXwVvi/sxaJAxlYYB3y2xkxOXuWsfT6gSQf0DI7ut1Jto/T8J12ZRofNup4hgZp2
 Umml+rZRfy50L70saYVDw==
UI-OutboundReport: notjunk:1;M01:P0:DAbcseRr5BA=;i2BWOV0hpxg8nQ4HJmVnhdkyIRe
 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
 c/uL+/i7yj8lA0mPDnlBpjRY
Subject: Re: [Buildroot] [PATCH 0/7] Board pages and a Markdown manual
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Fiona Klute via buildroot <buildroot@buildroot.org>
Reply-To: Fiona Klute <fiona.klute@gmx.de>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 buildroot <buildroot@buildroot.org>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 27.12.26 um 20:59 schrieb Angelo Compagnucci:
> Il dom 27 dic 2026, 18:21 Fiona Klute <fiona.klute@gmx.de> ha scritto:
> 
>> Am 27.12.26 um 18:33 schrieb Angelo Compagnucci:
>>> On 27/12/26, Fiona Klute wrote:
>>>> We need to keep the option to build a single-page HTML manual (and
>>>> should keep publishing it). I've seen many readthedocs-style manuals
>>>> (hosted there, and not), and while they look nice, search is next to
>>>> useless. If the manual isn't very short (and ours isn't) or you already
>>>> know the page you're looking for the "best" option is usually to grep
>>>> through the source, and that is a big step down from single-page HTML.
>>>
>>> You are right, the single page should not go away.
>>>
>>> What about this:
>>> - "make manual-html" builds manual.html in one page, as today.
>>> - "make manual-split-html" builds one page per chapter.
>>> - Read the Docs publishes both, with a link to the single page at the
>>>     top of the sidebar, and a zip of it in the download menu.
>>>
>>> You can try it here:
>>> https://buildroot-temp.readthedocs.io/en/latest/manual.html
>>>
>>> The board pages would only be in the split manual: they double the size
>>> of the single page and add noise when searching. Is that fine for you?
>>
>> That looks good, thank you! And yeah, I don't think including the board
>> pages there is necessary, if I have a specific board I know where to
>> look. :-)
>>
> 
> That was a specific idea from a Builroot developers meeting a while ago,
> and I thought it would have been nice to have!
> 
> Actually, I would like to see pictures of the boards, highlights of
> programming ports , or where the UART really is, pushing a bit that
> documentation going from a dry readme to a full board wiki.
> With actual updated instructions and explanations, in a way people don't
> have to go through outdated tutorials from some random online guy.
By "I know where to look" meant the board dir. With syntax highlighting 
markdown is just fine to read. Some diagrams (e.g. pinout) might be 
useful, but I doubt including datasheets or equivalent in Buildroot 
makes sense. ;-)

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
