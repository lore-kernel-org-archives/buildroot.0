Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EF75606A31A
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 19:37:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=n5DmCRPw
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 084C880542;
	Sun, 27 Dec 2026 19:37:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hlWPvtWv-NXV; Sun, 27 Dec 2026 19:37:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 1444180546
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798400244;
	b=IwJR65hfXh6FWVOalfILqFeIE5kowaHWkn6MxxnYpwoIC7dVBq42LAltTdEubeiTEgZg
	 ciAg4GsG7daL6UZSZju+SH+gXP34cL4aIYGUt0sGA+SFc5v4XSBzgPa5EQF1BGspYaHsR
	 MA3ZXeXtPY+W1OVr7ds7RHgIst6VbbxG4o5kIwXsyQcrsFp68HItg2z6YG+TB2m7fzx94
	 edtZtor2f12mdGWXVuNsCf/LQfhogrQ5exqkWIXdOTBf1kGKo+75cMU1RSEn09RrrxrcX
	 zJj4lgE7XU5EXlv1yUHb85MZ36O/83yUSGhVXaR7vlkbmPr2jb+L0nMS5dlRMvqZ0vQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798400244;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:Autocrypt:In-Reply-To:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Transfer-Encoding:Content-Type:Errors-To:Sender;
	bh=ssTBNmyzTF5w2hZS3USUO1FEKl+VjJAmySkj/bWNAbc=;
	b=RwBneSvdMdGJx0YS8rPYuykdQAuHEqnqe1FA8rZYkDHsdFZtXB1nqlV84N4Mlj2icIDz
	 FZ+JKu0ioNGqWkVdcbcQlTz/pd4eFCSBJcLTgTCywvNmbCzbihC3FNRcG4fBzbwT5H6ex
	 qK6uSIV6LijHt+vGjj6AbUWb/OPlBGyHOIfB8P+FviJJS3XLYBjWFXpG0VD3uYetFG4XA
	 y1T47pcY5LQf1W9jv+VomBtSKIVMbK/vf2gMW8hegipTUy/vyTWiSQrzLHlNk7V/4Bvna
	 pNOxdlCM+r1I44YRw0snzTSdF70RgiRLVilkY+1OIlWQoOw4x2hqTVqhiNGvD5nyvzg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798400244;
	bh=ssTBNmyzTF5w2hZS3USUO1FEKl+VjJAmySkj/bWNAbc=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=n5DmCRPwP7snZDfJ4n5HojligiM+Bccd1RqHWGwkyV+XMTnfxC+ztGknS0Bgt50qZ
	 MkcmHQN66p4W5FPCs7qsoT48QgzRjeSd5Dln2ipchaB5qVG8Rm4QCjrHksppR3Lhln
	 R7ID/ZK0+6fHldVes0IS3uPt9K0z12FSH0T4esV0/1s0DtZ9ZwiOtbq0jwf5oqM+U2
	 apiBgAJ7IJfWU69evN98nyw7kRAl5BixAyV2PyC8hveoYI7jwpbJru6bSVwxC4iEnQ
	 JIUOWXLUuYcmr0sci4wURwYVcBlP8s9009mTvxcdkVhNxSw+DyceutLIb0PEDpWWfh
	 K3IAXswd3WLMA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1444180546;
	Sun, 27 Dec 2026 19:37:24 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id A186643
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 19:37:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9321E6060E
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 19:37:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qvBHSSkCjHJj for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 19:37:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org B775C60608
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.17.21;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B775C60608
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 19:37:18 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1798400235; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:ro6LZwHJDaC6FtYCU0kbzmiVhWdf
 +aVgAjxYu7y0l6wZk26zAGwuoAPvK5ht8bGUSMRNzZCiMyzmTYB0iK1wONF3wRwVOklpM+AUClm
 Hu50gWqp2FbpnIBMlRC2XSYmE6O+qQL+yXCM4xnPM3RaPRnEhXpSYJCG6vw2gOjDagunNHXjGYo
 ve3v2CkPwtJxFFkzlJTA5fEUNNee9K/LfY9XvZCaGnZPRRrFX6MknQRwENwnhJEoSWDwZcAQfp9
 nzo38RtFahNamFpU6u3sKifBmuvYPa9JI/Zao72i1HaCSrQmrvEcnqL7QPwU/fmwf4lTDxbj2o2
 zHBw3i3h9+ud+Q==;
Message-Instance: m=1; h=sha256: NaiMMEMKZ1aT/y03Yds3jSGaJZnnxK+tZYPnLi+jxWU=:
 B8w+mC6iQldpEf7y5DOZykEaFWZIygDsIT/YAd2duYY=, sha512:
 BOQMM9z9fWwE/5oun6U4uHbjcDFUKeJuWGqNgvJPDiEbghhMNxXkl227yXO/LE06yQpWthbH029ywKhlR5sAvg==:
 BtcceL3jFBRRyaWlhhO5AgXxE0ZsgnzVKsptJUuFQNMMEE/fL59F1ojlFaDHpfCy9o3BAsdQ7j6SZ+DTRWyZRw==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MAfUe-1xbGCp2JKK-004ElJ; Sun, 27
 Dec 2026 20:37:15 +0100
Message-ID: <41f76555-48a4-41dd-8855-215096874e1a@gmx.de>
Date: Sun, 27 Dec 2026 21:37:14 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: buildroot@buildroot.org,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Romain Naour <romain.naour@gmail.com>
References: <20261215135247.1198535-1-fiona.klute@gmx.de>
 <20261215135247.1198535-4-fiona.klute@gmx.de> <azFXcS1T86wW-8Br@windsurf>
Content-Language: en-US, de-DE-1901, de-DE
Autocrypt: addr=fiona.klute@gmx.de; keydata=
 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
In-Reply-To: <azFXcS1T86wW-8Br@windsurf>
X-Provags-ID: V03:K1:n32ty1rJuyQHBXeK3JIfqVMFRKx2611oIrTU2xnFml/JfAh9Tm2
 VyGBI8RVbZx+T0zVUSWoJb4GYrWRxfXweNE3XO3hchM53wSOr6rIhTiOCKuLIo3TIaxqnQ1
 aYiSOFoakB2mRu5gjKdHzpo6QtNIc2oAFyqJdm3K12EgoYbBCY4PIYPsASONpd1UtUlGsbD
 cuzrxeoRFSyRd/emQpsiQ==
UI-OutboundReport: notjunk:1;M01:P0:Tz7Eiv1j7bw=;GtDH/zeYi/Wso8cRB5suzk8yHfs
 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
Subject: Re: [Buildroot] [PATCH 3/3] package/binutils: configure with
 --enable-deterministic-archives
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
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 27.12.26 um 20:25 schrieb Thomas Petazzoni:
> Hello,
> 
> On Tue, Dec 15, 2026 at 02:52:47PM +0100, Fiona Klute via buildroot wrote:
>> The effect as described in the "ar" manpage:
>>
>>    When adding files and the archive index use zero for UIDs, GIDs,
>>    timestamps, and use consistent file modes for all files. When this
>>    option is used, if ar is used with identical options and identical
>>    input files, multiple runs will create identical output files
>>    regardless of the input files' owners, groups, file modes, or
>>    modification times.
>>
>> The description is slightly different for other tools because they
>> have different operations, but the effect on archive members is the
>> same.
>>
>> Building deterministic archives is required to have reproducible
>> builds with static libraries. Configuring binutils to produce them by
>> default avoids having to configure individual packages to use the
>> relevant flags.
>>
>> Signed-off-by: Fiona Klute <fiona.klute@gmx.de>
>> ---
>> This is not going to fix reproducible builds with external toolchains
>> built without --enable-deterministic-archives, but it works when
>> building the toolchain in the build, and for building toolchains using
>> "make sdk". The option was introduced in 2011, so all supported
>> binutils versions should have it.
> 
> I had applied this locally, but then had some second thoughts about
> external toolchains. Initially I thought "no big deal, next time we
> rebuild the Bootlin toolchains, their binutils will be built with
> --enable-deterministic-archives, solving the problem". However, we
> also have other external toolchains that we don't control.
> 
> And it turns out that this can also be passed at runtime to "ar", by
> passing the -D option. Would it make more sense to pass it to "ar"?
> Maybe it can be done through a wrapper, like we do for gcc/g++/etc.?
> 
> Note: I'm really thinking out loud here, not sure if this is worth it.

I did look at flags for autotools etc. Some might listen to ARFLAGS, 
others AR_FLAGS, but it'd be a mess to support all build systems and 
custom hacks. A wrapper would be even more intrusive. Setting the 
default is the nice, simple solution.

Anyway, what's the issue with external toolchains that we don't control? 
Those who provide them make their own choices on whether they want to do 
and support reproducible builds or not. Buildroot users who don't use 
reproducible builds won't care, those who do should go complain to their 
toolchain vendors to do what's been best practice for years (as without 
this patch). :-)

When looking into this I found a Squid (HTTP cache) bug report from 2016 
[1] where distros starting to build binutils with 
--enable-deterministic-archives caused warnings (because they used "u" 
as a slight optimization on rebuild, which doesn't work with 
deterministic archives). If anything still has issues with that today, 
it should be considered an upstream bug, and fixed there.

My alternative to this patch is to set 
BR2_BINUTILS_EXTRA_CONFIG_OPTIONS="--enable-deterministic-archives" in 
my relevant configs.

> Also: is achieving a reproducible SDK really a goal that we want to
> achieve? Is that important?
Yes, and for two reasons:

1. The same one as for everything else: Reproducible build proves that 
the binaries are exactly what they are supposed to be, and nothing else. 
If anything that's more important for toolchains (because they could 
attack the host system *and* sneak something into the finished firmware).

2. So it's possible to reproduce an SDK that matches an existing hash 
file (given the same config & commit). If I build my own SDK I don't 
want to have to update the hash file for a no-change rebuild.

Best regards,
Fiona


[1] 
https://www.mail-archive.com/squid-dev@lists.squid-cache.org/msg07286.html

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
