Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07545606A31C
	for <buildroot@archiver.kernel.org>; Sat, 28 Nov 2026 21:35:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=D/dSfG2B
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1D39680D92;
	Sat, 28 Nov 2026 21:35:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mHfdYaFf9SK2; Sat, 28 Nov 2026 21:35:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 03E0E80D86
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795901723;
	b=eYWvKmKj1hfqZr+S67zDBmoMy96EoHU9aQEPKLOGbk9kTfkIx5A70WOT1QbbN9OnyxYx
	 liAVITOWO3KbDHhAhgMDzOPPuglBxu9Zu1fDE7+yMlrgJadQCibbpAZqd46EP+BS/Niaj
	 JFzz3ZFw1wFCwZ5jYw5d3gIcOKbuLlU4901Tp9B4mozTa6RFBhjK8BzoQGs+hy9jeDGp3
	 cOBuOqNA4gpRGWlNvWXrK/hdc6CQPPLTe05OAvdIl1hcJ09dGkeGs+KnFq43yz0WhK5KQ
	 9QgfUfzJgVt+yPybtAa2P97Swp4beOnVCzLsc7yNsd7qZ0i0ClEtH5JS9dvGEL9mGhg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795901723;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=+qFGVHVesQT9I63wHurJczL0O3tybISq+WGmQozfmLg=;
	b=XnxzVxvPa2zWqGE7pvo0XkBYJE1CHzV/WeP8hgRicazETp56TYgCtucDOUjPWc4hfYg3
	 MlZceyGKWLmqgq9DHMTpeOtoxFzmUzL1Q8W1HftDFLik7X3yh56fkY6g6+ocR42ANc1kJ
	 XK25P6rqgtKzS5auH/g51A7sHbEzSCagtChGaCSTr2RE3y4+4CdOaUC6s5wW8+ozcKTHf
	 VR7Ek1vA5uzylN4nllkO/QDzotTwyiTl0KUbfDZwx9smxNjEjc78wyh9CGEH00/4LkKZl
	 58vfCbI8Ta5njubSEBjKtDM8UYPMhhtY/dksAieWV1Irl9IrCAB0uuMAVRyOO+hpLQw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1795901723;
	bh=+qFGVHVesQT9I63wHurJczL0O3tybISq+WGmQozfmLg=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=D/dSfG2B2IS3uyt3OpCdXO9CWAjYyZymcZquM7tJMALUuCEXkldyPQPIOD0rLf10r
	 wxMvQts1hsbVQyQ/kBSmVyiuI8g11RnuE2UqcbOo2atz3VV76sqKCb4j3xKugWAWwr
	 TuVlIFlhV9Jrs1oMu/xTIfj49ZhSLJHdQ37DS9OwImAfODrQTQgEOZ5R5pFtiqFFwY
	 6CuFh6yGmeB2gnuTraZgxYefM9Xyh5b3mhog55pZuboQ8pQkqrkVpo5hB2GqxRRRxL
	 R03db8SAWNU0fUeTpkjn60IGE1ugQJ08HUCcG52Rm4waQCgSUs7R7iVq/kSHRe788m
	 Nn+vIOfrJpZVg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 03E0E80D86;
	Sat, 28 Nov 2026 21:35:23 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 4B4CE49D
 for <buildroot@buildroot.org>; Sat, 28 Nov 2026 21:35:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3CDA160632
 for <buildroot@buildroot.org>; Sat, 28 Nov 2026 21:35:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bV0h-SRXp6mX for <buildroot@buildroot.org>;
 Sat, 28 Nov 2026 21:35:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 99D0860614
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 99D0860614
 for <buildroot@buildroot.org>; Sat, 28 Nov 2026 21:35:18 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id B432A2C82377;
 Sat, 28 Nov 2026 22:35:15 +0100 (CET)
Message-ID: <1525432f-9759-40d9-9852-1caaf24d3817@bubu1.eu>
Date: Sat, 28 Nov 2026 22:35:14 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Fiona Klute <fiona.klute@gmx.de>, buildroot@buildroot.org
Cc: Arnout Vandecappelle <arnout@rnout.be>, Thierry Bultel <tbultel@free.fr>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Thomas Perale <thomas.perale@mind.be>,
 Titouan Christophe <titouan.christophe@mind.be>
References: <20261126192435.1826415-1-fiona.klute@gmx.de>
 <196d4d9f-94b7-4d49-b762-55c506a9091c@bubu1.eu>
 <89a8e471-1a73-4e33-8390-6fb15883f6d8@gmx.de>
Content-Language: en-US
In-Reply-To: <89a8e471-1a73-4e33-8390-6fb15883f6d8@gmx.de>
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
From: Marcus Hoffmann via buildroot <buildroot@buildroot.org>
Reply-To: Marcus Hoffmann <buildroot@bubu1.eu>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Fiona,
I've marked the rest of the series as changes requested (wasn't sure if 
maybe deferred would have been better, but :shrug:), reasoning below.

On 11/27/26 19:55, Fiona Klute wrote:
> Am 27.11.26 um 02:01 schrieb Marcus Hoffmann:
>> Hi Fiona, all
>>
>> On 11/26/26 20:24, Fiona Klute via buildroot wrote:
[...]
>>>
>>> This is quite a big change to still make it into 2026.11, but v113
>>> also contains security fixes (how relevant they are depends on
>>> selected modules), and having (most) dracut modules actually work
>>> seems useful. But I can live with next if I have to. ;-)

 From what I could gather by now, dracut was added to buildroot to be 
used with the custom busybox-init module we ship at 
package/dracut/busybox-init-module-setup.sh, which is exercised by the 
dracut test we have. All other modules are disabled in the default 
config. I also think that none of the modules that actually ship 
executable code from dracut into the initramfs could have ever worked in 
buildroot so far. So I'd captiously conclude that none of the security 
fixes in 113 apply to dracut as can be possible used in buildroot today.

So from that I see no rush to add this to master/stable/lts right now. 
Your patches on top of 113 that enable to actually use dracut more in a 
form that it was intended to be used would sure be nice to have in 
buildroot, but I don't think they should be added to rc/stable branches. 
They add significant new functionality *to buildroot*.

(And yes, I realize that makes me already applying patch 1-3 to master a 
bit pointless, I think. But it also doesn't hurt.)

I also think that it's probably best to wait with your additional 
patches on top of 113 until that's sorted out upstream. I saw that there 
was some recent renewed activity.

>>
>> What about the stable branches? Do you think we'd want to bump dracut 
>> there as well to fix the security issues? (At least one has a high 
>> severity CVE[1], not sure if that'll show up in any monitoring, it 
>> seems to be a RHEL CVE).
> 
> I think that's the simplest option, or at least up to patch 5 in the 
> series (fixing the "busybox" module, leaving "systemd*" and "base" 
> broken). Up to patch 7 should also fix "base".
> 
>> Or do we want to backport the 13 security relevant commits/fixes 
>> separately? (They apply cleanly, so doable, just a bit annoying.)
>> Thomas, Tituan, thoughts?
> 
> If you want to go into that kind of detail, it might be worth checking 
> if the affected code is even reachable in the "broken cross-build" 
> state. But that's not trivial. The "base" module (the one affected by 
> that high severity issue) is definitely damaged without dracut-util, but 
> it's not obvious to me if that damage would prevent using DHCP (and thus 
> the vulnerability).
> 
> But as I wrote, not sure if it's worth the trouble.

If someone wants dracut 113 in stable/lts to make the CVE go away in 
their security scanner (or if someone worked around the dracut 
limitations somehow but is still using buildroot provided dracut 112 for 
some reason), we could backport that bump. But without the additional 
patches on top that aren't in that release/merged upstream yet. Do you 
want to resubmit that bump standalone for now? (plus the 
merged-usr-module-setup.sh cleanup and wrapper change, obv.)

>> It would maybe help if anyone currently using dracut could chime in 
>> here? I've never used it and I don't know how usable or not the 
>> current version in buildroot is.
> 
> At least from what I've seen, very limited. Putting executables and 
> scripts into the initrd and resolving their dependencies (interpreter, 
> libraries) should mostly work, but little about the actual modules 
> (which is the main use of dracut over simpler initrd builders). Because 
> of the broken "busybox" module I had to manually add /bin/sh (in the 
> config) when I started working with dracut.
> 
> On the other hand, nobody complained about that being broken so far, so 
> I'm not too worried about regressions. Make of that what you will. ;-)
> 
Best,
Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
