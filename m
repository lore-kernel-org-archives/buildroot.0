Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33472606A330
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 14:34:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Z1DQX1G4
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0C79B81053;
	Tue,  1 Dec 2026 14:34:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NA1GigSxkAb2; Tue,  1 Dec 2026 14:34:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0475C81094
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796135684;
	b=bbI9b1BEg3Oh91f6vge1e6i2M4ds2W+jO4fsFTII6fiWaHHQ7B8VXNSVCg5n5kz63zhI
	 LMiH9zfEVv2lxTF1nSB3OQRjizUQ/u/pjpTf4yRc0jkx4U6WkreU698E6FHczjt8GfSHn
	 +H414Mz6cshS/bVSz2Pezc5qXYCgtdtlpH/YFbccUMRNLv394zqRIBs2m4/9ID0GGEYd/
	 w/hrbhPadCCljq5W5Wy0Kb1syAQP4IVP/865R/XEvzpRqhPMDDaqxsS0Fju4ewRExcQLW
	 SaVH2cyXcWLgOTYjtKol6nnrsHuRPCANlBfv3xv4SGtI07pmAVZq1LJdW81NgMyrn4A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796135684;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=cp1Yh6YZ9+jFz5JIFPj828HiPs8q0eHXQV7I1RiTGv4=;
	b=KgCXyp45k6u6jD5OwSugLezLQtaa98uim/2k3WfHiXv4DY1GdkUsP3ySfu6fbG++UmG2
	 YepM8i/Tsfk5UZWXvWmBrlEJzh7o8u+Gj0fy8ZlIWY8MTSSAqnPijxEEzrZ0k0XbUtR+W
	 1zopp2GunnyJlm+SKJ+Qg/aSE5WJjLC/9hGYEp11y0XUbe52sK70XoN661J9YkRY+gr4F
	 Tba0lLq6hwizaTNlNcRtAjBP3e9q9X3JX/NNlpP7TPnUZH/TZijiADR5JvjpokXCSBYPm
	 M4F70H94ApsYmrjFIkJMIRGq6BSTy7ubY/Xnai4k/VShpSE/aOHKnc3SxNWUDDWlu7A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796135684;
	bh=cp1Yh6YZ9+jFz5JIFPj828HiPs8q0eHXQV7I1RiTGv4=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Z1DQX1G4AfzzOktJDV13x00Z0Gxkxij219pRbOc55k0JUEeUZXfFAe+xMLBrq0KiD
	 cVhKAJQI93gvVcTsIvz18zXFEENMfibt/DgdIjimgTMcM8+FN44Tij/yifDD9P41nV
	 vrviIwcNHnSvw06/lWIFp5wFtNX7U4hufgIoMh4Dxc5S6Em6FbITAXnUPtQdkYq/UA
	 Zk5uSCfaVG9kFwTScdAp1N7pFB+1Oowioumqlvb5kcq9LgeRgCXtgdZymV3mRbj9cv
	 L0tssYvqUU95N7VxctXQziD9gaQNgwMkb4fzpEE6xrr1B6U0uCaGdHR8iUhKImzZxz
	 YhGMkbJt3NgAw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0475C81094;
	Tue,  1 Dec 2026 14:34:44 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 9DDF4373
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:34:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 8329F40211
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:34:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0eeWLL8Cy7TV for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 14:34:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org A896140079
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A896140079
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 14:34:39 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id DB6052C84AD9;
 Tue, 01 Dec 2026 15:34:37 +0100 (CET)
Message-ID: <04abca29-8649-41e9-8768-c833f666e3fe@bubu1.eu>
Date: Tue, 1 Dec 2026 15:34:37 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Fiona Klute <fiona.klute@gmx.de>, buildroot@buildroot.org
Cc: Norbert Lange <nolange79@gmail.com>, Sen Hastings <sen@hastings.org>
References: <20261105100736.3688772-1-fiona.klute@gmx.de>
 <b79081ed-ac72-4611-b661-a4724e6a9854@bubu1.eu>
 <68bbf010-7530-4558-bbe1-31ea4be94b96@gmx.de>
 <d8d2016a-108a-4b12-99e0-865938bdffda@bubu1.eu>
 <94642972-2262-4d71-8bb3-12c5f0019189@gmx.de>
Content-Language: en-US
In-Reply-To: <94642972-2262-4d71-8bb3-12c5f0019189@gmx.de>
Subject: Re: [Buildroot] [PATCH 1/1] package/systemd: support building for
 musl target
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

On 12/1/26 10:57, Fiona Klute wrote:
> Am 01.12.26 um 02:03 schrieb Marcus Hoffmann:
[...]
>>>
>>> I'm going to add one comment about NSS support. It might be a bit 
>>> unusual, but having four variations of it in the menu would be 
>>> annoying and might still leave people searching for things that don't 
>>> have separate options (nss-systemd, nss-resolve, nss-mymachines). 
>>> Also the remark you cited about homed etc. adds "and so on", so it's 
>>> probably good to point out the principle.
>>
>> I'd be fine with one comment for all the nss-plugins here, but we only 
>> expose one of them anyway in kconfig, so unless that changes... that 
>> comment can be specific for the one plugin we have an option for.
> 
> That makes no sense to me. If there's a config option there needs to be 
> a comment, no matter how redundant, but if there isn't people can go 
> search the makefiles (as I often do)? 

But this is just what is done throughout buildroot?

> Maybe I'm weird, but generally 
> whether I might want to use something does not depend on whether there's 
> a config option.

Yes, if someone is missing a config option they need, the option 
can/should be added. I don't see how that changes anything for this 
discussion.

> 
>> For homed, nsresourced and userdbd, I think it would be preferable to 
>> just follow the pattern of one comment per disabled option.
>>
>> As for documenting the principle, maybe we should add a paragraph 
>> about systemd+musl to our docs?
>>
>> It could pretty much be a copy or paraphrasing of the systemd NEWS 
>> entry + the other entry that mentions the musl minimum version (which 
>> we have no good way of enforcing, so anyone using prebuilt musl stable 
>> toolchain will hit a build error(I think at least?). We can at least 
>> add that condition to the docs.
> 
> Maybe a news entry, but even that doesn't make sense to me. We document 
> Buildroot and peculiarities related to our packaging, but we don't 
> replicate upstream docs (and shouldn't, would be a lot of work and bound 
> to fall behind upstream anyway). We don't describe how to write unit 
> files either.

I think a section about musl + systemd support and the expectations that 
people should have around that fit well into our already existing 
systemd integration section. (Yes, we don't do that for every package, 
but I consider systemd actually special here due to it's scope in the 
system)

I sent a patch adding that, feel free to review it. I do not really 
expect this situation to change anytime soon, and if it does, I'm happy 
to revisit this section.

> 
> The Bootlin stable musl toolchains ones won't let you select systemd, 
> because their kernel headers are too old (see the test in v2).

Alright, that probably removes most peoples chances to hit this. I think 
it mainly leaves custom built external toolchains of people. I still 
think it would be nice to document that requirement somewhere, but I 
can't think of a good place for that either right now. (And I agree that 
it's too prone to getting outdated in the manual.)

> Others 
> may be different. I've seen a bunch of cases now where the option to set 
> a minimum version for one of the C libraries could've been useful, but 
> that's a different can of worms.

Agreed.

> 
>> I can do the kconfig change when applying, if you agree, and we can do 
>> the docs addition later. Or you can send a v3, I'm fine with both.
> If you mean adding separate comments for homed/nsresourced/userdbd and 
> removing the "services" part from the existing one, please go ahead.
> 
> Best regards,
> Fiona

Best,
Marcus

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
