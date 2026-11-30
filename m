Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 963D5606A33A
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 11:04:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=qfyvIKKS
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6910D606C9;
	Mon, 30 Nov 2026 11:04:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sNh505eTI_kk; Mon, 30 Nov 2026 11:04:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3F8A6606E1
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796036649;
	b=fST4Dg7ua3rjSmStmu8O6LLi/ML11xOs8w49gdIbTM/Dc34bVk76tGqhiN8G81vY2KyA
	 +j+rpqKKNbLZcm5Y8KxV+rQvWHiHF6/ed+HIam+Rc1X2LVL7MvxNyDqBIdjbzx1b8Eoiw
	 jteiLGvakmjBK+ssgwRSTtjOhbhUj6py3aMEutYlAiSiEXKWcKK++nW20jS9DA+hNX9GH
	 bNequTcbjP50C8N+TxTwgL/TOsAnLN8kpJCHSi6L7QjNzt0GoNQnCKjr+ZBkJfcESZfaO
	 KesQTOFdZTsfze4chNJPxr33lhwzpGLpvrzUVK8vINGJ5JWzhV7NJUok/AC2eQTx9hQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796036649;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:Autocrypt:In-Reply-To:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Transfer-Encoding:Content-Type:Errors-To:Sender;
	bh=zPjBH3Y2kVP5oINrdLRiJ6n9Hh4DkFco+KyyF+VPo58=;
	b=X38mu8rmhgOfz4Bpw0YLZNLjs3CpU0Tx6JmKj5s72AIpSjrD2XZ9KT7FCBI3v0Kh41Bf
	 prraOkO3myPT38iFL2fPB9tdwnHjGYj2MyfOzzLFGofLFP5av1rv0CxU1QPNrf07IJNWz
	 oIhFwRoqnfpyVRLvuiCEetZBGBJLn13trp9nAa6d2kMKxUen0+9T63I9TaGT/GW5fWobU
	 1SlJSshUCcwRdp+cW/u2wD17tUG0QyVaXtbjWoJNcWrmsxjZxEBXHrSIlFWz+fN/vTV1R
	 hu1IEAvTFAEa0vKA7wpfqhFPNKH21GuMR7IhnwQoYGOpmTFXrpldlv5flP3JRKT1fXg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796036649;
	bh=zPjBH3Y2kVP5oINrdLRiJ6n9Hh4DkFco+KyyF+VPo58=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=qfyvIKKSQifJFUJgEZaIxXMm9PiNCp0pmT2H3ur9F7vt3wR47wYzzWII8I/R4Vqd5
	 BMQAYOQ4i6NEkeDjzVmgquLAYkXkVRLVxnnRQb79G50zaR6jJlo2LEGArzZ6B/JLjB
	 8AfvSHB3ebcBPcOIt0BV1J/NPFw8hqc4NFiVsB8u3+GopNdxZaJT9bNpCEAlaCgLrc
	 /5ym+HBynSpyuqq7tFxdJuVy9AM9+TqkDhzXzD0tYLlxlgZgD2Ym737DXbpdGyDuQi
	 OUbTQlNNbnkNXRYAczJAtjOlCYwfDNQeLrII3d07MzoeRHJsE7emKy1ed/YqP2VKlP
	 mH+EAHeS3k5yg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3F8A6606E1;
	Mon, 30 Nov 2026 11:04:09 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 3BF0649D
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 11:04:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 26868606DB
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 11:04:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id coBTHeflh1rO for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 11:04:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C6497606D4
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.17.20;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.17.20])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C6497606D4
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 11:04:05 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796036643; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:Wuyc1aKvEaHIj92hZ6zl3MvBguZS
 kjW1Zldh7VAnYww8VzfWg7rF7wDBybo+1NqLvYjEUaTTFXguE/5LGBTwEUICUg9mO+X1Gy48H7a
 9hjynUPWRfgRgbU+iFTkQDds95lFuzytJN2A+hOVtlikV7/vF2GAKBT6ijiFOq/1x1vFHgrW3hO
 8/2a+qFlRsrzbdKgOYuKh25pucNHWSmQ5udW0k70UFP1yKySEHpLrvKHUhiZLfyunKSvaA3Y7JJ
 EgddKMpM2qUbRUyzTYig/NM3cuHba0Mz0tmobSpcV2zesGi59nvUl0Hhs4a+EAtu78eXFL+iQ29
 kcIJ2neL8/0Ppw==;
Message-Instance: m=1; h=sha256: 5aHG7UfrdpSFlZv8PWdjyC7ReOLIoKj2/O2xPX/OaqQ=:
 U+dJQw5N5eGdWfugenSvru23sOu8z7PfY2VVMESTIic=, sha512:
 uKcaDxGbSb7mNIUuFcbK/kWNiffjRe53F2nIrweoo5NZ+Vjh9PYfjGg2Q/WQ0IoXnrokHx4yU6P389CEFUfAXA==:
 LELIOEjyC1AajOA7SCUhyU3Y2YHG319x+tcrWbePsDPJOq4IM6cQ/YBpJBG1KmfN//jSxy7E11HAwo+ALzTZvQ==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1My36N-1yQCzu1sP1-00sHCG; Mon, 30
 Nov 2026 12:04:01 +0100
Message-ID: <49618e5a-0666-45f6-89fe-5ca501e82fd7@gmx.de>
Date: Mon, 30 Nov 2026 12:03:59 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Marcus Hoffmann <buildroot@bubu1.eu>, buildroot@buildroot.org
Cc: Arnout Vandecappelle <arnout@rnout.be>, Thierry Bultel <tbultel@free.fr>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Thomas Perale <thomas.perale@mind.be>,
 Titouan Christophe <titouan.christophe@mind.be>
References: <20261126192435.1826415-1-fiona.klute@gmx.de>
 <196d4d9f-94b7-4d49-b762-55c506a9091c@bubu1.eu>
 <89a8e471-1a73-4e33-8390-6fb15883f6d8@gmx.de>
 <1525432f-9759-40d9-9852-1caaf24d3817@bubu1.eu>
Content-Language: en-US, de-DE-1901, de-DE
Autocrypt: addr=fiona.klute@gmx.de; keydata=
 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
In-Reply-To: <1525432f-9759-40d9-9852-1caaf24d3817@bubu1.eu>
X-Provags-ID: V03:K1:aOpeFmQAei1ivFU8l6rfe8FPMLXQnRL2MGKrZtXMB46Mpnu+VH2
 VlDQ6Uieb1mo5lu6bZc5C3DsSDjxEx7HoL8Kv+VSnBgeOEbORPXXSoENPYtyovgzJacJPl6
 7FMzTG+8itRWNpG0rPcx2A4fcYXkDXPAg31qoQIwEtak83EhfSG6oTdxlNUICI7tCVidRfV
 KBDli7rhtJJTGiQoTbLIA==
UI-OutboundReport: notjunk:1;M01:P0:f3LR2jEHsSs=;lMae46lxlIGXGKwuDFGJhpZOGrY
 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
Subject: Re: [Buildroot] [PATCH 00/10] Update dracut to v113,
 enable proper cross-build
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 28.11.26 um 22:35 schrieb Marcus Hoffmann:
> Hi Fiona,
> I've marked the rest of the series as changes requested (wasn't sure if 
> maybe deferred would have been better, but :shrug:), reasoning below.
> 
> On 11/27/26 19:55, Fiona Klute wrote:
>> Am 27.11.26 um 02:01 schrieb Marcus Hoffmann:
>>> Hi Fiona, all
>>>
>>> On 11/26/26 20:24, Fiona Klute via buildroot wrote:
> [...]
>>>>
>>>> This is quite a big change to still make it into 2026.11, but v113
>>>> also contains security fixes (how relevant they are depends on
>>>> selected modules), and having (most) dracut modules actually work
>>>> seems useful. But I can live with next if I have to. ;-)
> 
>  From what I could gather by now, dracut was added to buildroot to be 
> used with the custom busybox-init module we ship at package/dracut/ 
> busybox-init-module-setup.sh, which is exercised by the dracut test we 
> have. All other modules are disabled in the default config. I also think 
> that none of the modules that actually ship executable code from dracut 
> into the initramfs could have ever worked in buildroot so far. So I'd 
> captiously conclude that none of the security fixes in 113 apply to 
> dracut as can be possible used in buildroot today.

That seems at least likely. That said, using dracut for just that seems 
like a lot of effort. At least the v113 update could simplify the 
busybox-init module a bit (didn't look at it much before). With the 
busybox module fixed it shouldn't need to create the links by itself.

> So from that I see no rush to add this to master/stable/lts right now. 
> Your patches on top of 113 that enable to actually use dracut more in a 
> form that it was intended to be used would sure be nice to have in 
> buildroot, but I don't think they should be added to rc/stable branches. 
> They add significant new functionality *to buildroot*.
> 
> (And yes, I realize that makes me already applying patch 1-3 to master a 
> bit pointless, I think. But it also doesn't hurt.)
> 
> I also think that it's probably best to wait with your additional 
> patches on top of 113 until that's sorted out upstream. I saw that there 
> was some recent renewed activity.

Yes, it looks like there might be some more changes needed, I just hope 
they don't disappear for weeks again.

>>> What about the stable branches? Do you think we'd want to bump dracut 
>>> there as well to fix the security issues? (At least one has a high 
>>> severity CVE[1], not sure if that'll show up in any monitoring, it 
>>> seems to be a RHEL CVE).
>>
>> I think that's the simplest option, or at least up to patch 5 in the 
>> series (fixing the "busybox" module, leaving "systemd*" and "base" 
>> broken). Up to patch 7 should also fix "base".
>>
>>> Or do we want to backport the 13 security relevant commits/fixes 
>>> separately? (They apply cleanly, so doable, just a bit annoying.)
>>> Thomas, Tituan, thoughts?
>>
>> If you want to go into that kind of detail, it might be worth checking 
>> if the affected code is even reachable in the "broken cross-build" 
>> state. But that's not trivial. The "base" module (the one affected by 
>> that high severity issue) is definitely damaged without dracut-util, 
>> but it's not obvious to me if that damage would prevent using DHCP 
>> (and thus the vulnerability).
>>
>> But as I wrote, not sure if it's worth the trouble.
> 
> If someone wants dracut 113 in stable/lts to make the CVE go away in 
> their security scanner (or if someone worked around the dracut 
> limitations somehow but is still using buildroot provided dracut 112 for 
> some reason), we could backport that bump. But without the additional 
> patches on top that aren't in that release/merged upstream yet. Do you 
> want to resubmit that bump standalone for now? (plus the merged-usr- 
> module-setup.sh cleanup and wrapper change, obv.)

I'll take a look at how much work it is to untangle. :-)

Best regards,
Fiona

>>> It would maybe help if anyone currently using dracut could chime in 
>>> here? I've never used it and I don't know how usable or not the 
>>> current version in buildroot is.
>>
>> At least from what I've seen, very limited. Putting executables and 
>> scripts into the initrd and resolving their dependencies (interpreter, 
>> libraries) should mostly work, but little about the actual modules 
>> (which is the main use of dracut over simpler initrd builders). 
>> Because of the broken "busybox" module I had to manually add /bin/sh 
>> (in the config) when I started working with dracut.
>>
>> On the other hand, nobody complained about that being broken so far, 
>> so I'm not too worried about regressions. Make of that what you will. ;-)
>>
> Best,
> Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
