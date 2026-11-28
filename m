Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 099BA606A321
	for <buildroot@archiver.kernel.org>; Sat, 28 Nov 2026 21:45:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=LfG2szP4
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C9E5080799;
	Sat, 28 Nov 2026 21:45:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id B23hM72iu8q3; Sat, 28 Nov 2026 21:45:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CA09D80DA6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795902306;
	b=IRZ5Za5m9f4T2COSB/8zsqg3t09jDbYF7rpCBuQkP05+hpKYcFTbeW7dzwJNfYd5oALe
	 +z63afrYngp5MkKRi+dw3+aRUOkD2jgOyw4Kw715kBgX4oJF3OE2F09ZUdKXPonoQaMjQ
	 Ad3pFGaW2Aqsev1kzP55d1a8kHImXKxLVUfptKQPLF+qEODNO+dj25pFX5rqcXhJqJmah
	 2oca/Qrzkiv/LAqk5jrr+D6TDetR9UKEeGq/jEdRgAuRM95ui+7zV6fpM7Crmpuv7qck3
	 HLQjiTkp86Y1MrG8/HOscbkDpSqd/j4CRZfqPt6c1KiOjC7/sKrw38shrlxTC7hDjVg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795902306;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=p1MU4VBhGdzJdcm0BtxL32FRahIKL0eiV03Fr244HXc=;
	b=SIv36nOt3QQz637CH+ElZ0MVZuYUV/BONuN0EVGWY5CzU+0LcyM6c8k2kve3qXQ3IbXB
	 6i6tHN7N7FfbkQjsvCZ9N/9Nc1AvBqCEfZ5PwpeA6IqGaPnBaGNNDEPyUrH1wAw6xhsp4
	 EM+tAis/QYRAh+cqzUlGuNvj9GIsfxZk5ay2eq+LTbIiC7zTxe49ojMNvSneLiXicBxH3
	 IN6B4sy53QcaH2HUn+DmKmiaO9klxy36MIs31iJkCj+tM3eCE2n++bZbwb92blbMZ/x+r
	 M3l2jKfeEI3eGiuaijl/F18TiGHn1sDn0egv8AqfN18yiJjevGagEz3lT6OiyKyzSGw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1795902306;
	bh=p1MU4VBhGdzJdcm0BtxL32FRahIKL0eiV03Fr244HXc=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=LfG2szP4MZSQwCno7wVK7P5v3SZq7ge6KjILlSCNTNE97h3vqgBkaoRzu+IVvLAfn
	 OvesZP8Z7ZSndT70fF49P4qVyPi3hhX06BngJWFZiSqLI2+4rBjEUhq6eZGagJ5cHV
	 KUhLRHzkRze3WGV/0aCdS/PkWFc7rEMv2QV+WFCdHYf85zEF9l3o21p+D4CI1WZW76
	 H2MhqYVeuaR0DzFzU/GkG42THi2aEj7gnpybpCdadSH0AjWUjSQejLTlyqgfbOLVKR
	 H+IMIl3GxVr/OMZNwne/lngWOQGgvqNI3a30rO4y7o5DrznjYPtedinQ8C6ij9zqxT
	 lEgmJp/nj32fQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CA09D80DA6;
	Sat, 28 Nov 2026 21:45:06 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 84F4E3C0
 for <buildroot@buildroot.org>; Sat, 28 Nov 2026 21:45:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 6A8BC60632
 for <buildroot@buildroot.org>; Sat, 28 Nov 2026 21:45:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GLSkVfQMxBpG for <buildroot@buildroot.org>;
 Sat, 28 Nov 2026 21:45:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8B6946061D
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8B6946061D
 for <buildroot@buildroot.org>; Sat, 28 Nov 2026 21:45:02 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 0333B2C81BEE;
 Sat, 28 Nov 2026 22:45:00 +0100 (CET)
Message-ID: <dbcbef2e-701d-49ef-88f4-bc4d7eae83a8@bubu1.eu>
Date: Sat, 28 Nov 2026 22:45:00 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Fiona Klute <fiona.klute@gmx.de>, buildroot@buildroot.org
Cc: Arnout Vandecappelle <arnout@rnout.be>, Thierry Bultel <tbultel@free.fr>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
References: <20261126192435.1826415-1-fiona.klute@gmx.de>
 <20261126192435.1826415-10-fiona.klute@gmx.de>
 <a2643476-4921-4bcd-97c6-92bff9a71347@bubu1.eu>
 <1131b742-e952-4fd6-bd4b-33e84b0162d7@gmx.de>
Content-Language: en-US
In-Reply-To: <1131b742-e952-4fd6-bd4b-33e84b0162d7@gmx.de>
Subject: Re: [Buildroot] [PATCH 09/10] package/dracut: install components
 for systemd exitrd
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
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/27/26 14:35, Fiona Klute wrote:
> Hi Marcus,
> 
> thanks for the review!
> 
> Am 27.11.26 um 03:49 schrieb Marcus Hoffmann:
>> Hi Fiona,
>>
>> this review got a bit longer, because I both learned something new 
>> here and had trouble understanding how the dracut implementation of 
>> this is supposed to work. I think on the buildroot side we mostly want 
>> docs + maybe a test covering this functionality. But there's a bunch 
>> of conceptual discussion below (I dug all of this up now, so I might 
>> as well share it :)).
> 
> True, the initrd option isn't even mentioned in the manual right now, 
> you can only find it poking around the rootfs options. Might be good to 
> change that. :D

Yes, documenting how to use dracut to build an initramfs in buildroot 
would be good!

> 
>> On 11/26/26 20:24, Fiona Klute via buildroot wrote:
>>> From: "Fiona Klute (othermo GmbH)" <fiona.klute@gmx.de>
>>>
[...]
> 
>> Do you have a concrete setup/usecase where this works? Do you think it 
>> makes sense documenting the requirements here and/or including a test 
>> that exercises this functionality end-to-end?
> 
> Yes, using the mentioned patch, actually with UKI *in* a FIT image. 
> Those get verified at boot, but we shouldn't assume the data won't be 
> manipulated before shutdown. The setup uses the approach I hinted at in 
> the commit message for that patch:
> 
> At build time (post-image script):
> * Create verity data for the initrd. Watch out for verity data block 
> size, zero pad the initrd if needed. The data block size must also be a 
> multiple of the loopback sector size to be used later (default & 
> minimum: 512 bytes).
> * Determine the position (offset, length) of the initrd data within the 
> FIT image.
> * Record the position and verity root hash in a *signed* file.
> * Include that signed data and verity data in the partition that has the 
> FIT image.
> 
> At runtime:
> * Verify the signature and set up a loopback device for the initrd (FIT 
> image with offset).
> * Set up a dm-verity device on top (using the verified roothash), to 
> ensure the data hasn't been manipulated after boot.
> * Use the dm-verity block device as INITRD_IMG for dracut-shutdown.service.

I'm not sure if I should like that for how clever it is or dislike it 
for how complex it is. :D

> 
> Not sure if it'd make sense to do all that in a Buildroot test,

Most likely not, no.

> for that 
> I could just build a disk image with a partition containing the initrd 
> that gets mounted to /boot.

I'm still not entirely sure when exactly having an exitrd is really 
necessary in practice.

Apparently debian, ubuntu, gentoo, alpine and most other distros just 
don't bother at all? (nixOS does a similar thing as arch and all the 
distros using dracut obviously use that method).

But I mean, having that option working with dracut certainly doesn't 
hurt. But maybe a note in the documentation would also be fine that 
mentions what you need to do to set that up.

> I can talk to the client about publishing 
> the code if there's interest. How to determine the offset will depend on 
> the exact setup though, the rest could be fairly generic (though I could 
> imagine some variations).
> 
[...]
> 
> Best regards,
> Fiona
Best,
Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
