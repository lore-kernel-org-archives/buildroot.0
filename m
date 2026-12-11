Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFB7C606A327
	for <buildroot@archiver.kernel.org>; Fri, 11 Dec 2026 17:18:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Pw6FV6gD
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A80D440BE9;
	Fri, 11 Dec 2026 17:18:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id p1ZpAyZMQ5Jt; Fri, 11 Dec 2026 17:18:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D03C440C03
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797009536;
	b=osyYS2QWjOoKYWWPJD4W5CUYAWwfa6RAKWg/NmWVh+2oB+zsyIcrJHhg9XWrpfe0twwS
	 So7qe1WTNAUrzyecNdJcC50EmFetTC/4+OcgFH+btz3HerASNt0iuaVYRo1iyS5x2Kr3R
	 fUUx7+/a5JV6eFEHHj76I3kqx411e363dUSUALLYrSdEgaXOmFAFS1WtApnZdtzvnzWKQ
	 PSrF+l9jrpqixbrivuTiABZrXb0lam8SbcoOTRHMXVSgfHmkxxLEvuFOZlMwZlroQomRj
	 woyKQCk3eky6Mc6DtRLnwGT8+3U7ZLJp9E/rBazS5yaDKcYGKuavScg6LpAc0bFdovQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797009536;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=8Fgm7XJY/vZvhHTFSZ+He39o0mo8TcsPE2vtYtjjqxI=;
	b=DN7mVlQjoRg+L3++sABuSbYKtLVOP9+YboDAwG3Z8vnBIO/wxjQz/5OHZnX+wLtcILam
	 me/Grqat6p3RRi4qINkz8cao8EhMAYB2G5ryCpQzH3DP3spsP7Qi6BUfy+kSI9HIxHLMh
	 K75IdY0haLdw10O1lQUX5OEqxinJAOczdoOQU/nx2a92dySUsiAZ0yBmFy0iFP3s7N29L
	 Po8PIWKxJwFf9QKOYUJSEl8Ry5ekuImB5nTi20ksX1iBbmDK6lIWxwrunCRNhC7xHyam6
	 0ViAgWoWMXIl0FIuzpOsnLI2E2aMmZrXXisx+8/KaARdewhwtG40o3xN8n7nxT0RnfA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797009536;
	bh=8Fgm7XJY/vZvhHTFSZ+He39o0mo8TcsPE2vtYtjjqxI=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Pw6FV6gD1FLFqSCaGlkGh86tT2FrnZ/WXcZ/JUbN447S1jRnirr0iSK1YeYtrO7oi
	 q2YNaJiyRfjczg2+ap5TjzqwmF5fkH7pnRmUzyUhhdTeSBh8JBSaqSYS66ZoFZLsyB
	 CHIIroDMxlUmWC5ydW+yZilGGVYOT5511KcWi7yyP4dfY4XKqzZywfDBpfqG5ZL4bk
	 bIuHFmWTsao0WnEwCEfylXDYyPtZR4GTcmWSFZTKYlJczYqgMrh0MhG+gW4XoxDSHs
	 z+LwkHlv3teSWQEfYHBQTNG67Sf51sr6S2/q38hrmR/C/ejinbeVtA9Dp6URowryl/
	 I3Eav3v4FsG9g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D03C440C03;
	Fri, 11 Dec 2026 17:18:56 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id C7DF2364
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 17:18:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id ADFE560AEE
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 17:18:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7UOvap_0yDx4 for <buildroot@buildroot.org>;
 Fri, 11 Dec 2026 17:18:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 36A096066E
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 36A096066E
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 17:18:53 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id CDBEA2C84FE6;
 Fri, 11 Dec 2026 18:18:51 +0100 (CET)
Message-ID: <bc80604e-b444-446b-8179-b0d4b34ae36c@bubu1.eu>
Date: Fri, 11 Dec 2026 18:18:51 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: James Hilliard <james.hilliard1@gmail.com>, buildroot@buildroot.org
Cc: Graeme Smecher <gsmecher@threespeedlogic.com>
References: <20261210213137.2781882-1-james.hilliard1@gmail.com>
 <76bbda3a-2c06-4040-a4b8-a3944da5e9f0@bubu1.eu>
Content-Language: en-US
In-Reply-To: <76bbda3a-2c06-4040-a4b8-a3944da5e9f0@bubu1.eu>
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
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/26 02:07, Marcus Hoffmann via buildroot wrote:
> Hi James,
> 
> thanks for sending this. I'm currently unsure about the approach we 
> should take.
> 
> On 12/10/26 22:31, James Hilliard wrote:
>> orjson 3.13.0 is affected by vulnerabilities that can allow code
>> execution when serializing untrusted data or alter the result of
>> parsing untrusted JSON [1]. There is no fixed upstream release.
>>
>> No in-tree package depends on python-orjson. Remove it and add a
>> legacy option to notify users who need to migrate away from it.
>>
>> [1] https://blog.trailofbits.com/2026/12/10/unpatched-critical- 
>> vulnerabilities-in-orjson/
>>
> I wish they'd have just released a patchset against orjson that fixes 
> all the vulnerabilities they found. Would have been waaay easier for the 
> whole distro world to deal with this. Their metorjson fork is I guess 
> the only viable solution for pypi users, but in it's current state is 
> too messy to quickly extract the commits that fix the security issues.

I looked into that a bit more. It's doable to get patches over orjson 
3.12 (where they forked off from) or 3.13 (which carries the frozendict 
feature that meteorjson also ported over and some refactoring/cleanup). 
But it's also ~20 patches, some of them not very small, so mh. Not 
really a fan.

> 
> So, yes ideally we could just ship a fixed orjson release until people 
> can migrate off of it, that would in general be a lot easier and user- 
> friendly than removing the package and forceing a hasty migration.

conda-forge shipped meteorjson as a new package and an orjson update 
that makes it a shim on top of that. Maybe we can do a similar thing in 
buildroot? https://github.com/conda-forge/orjson-feedstock/issues/156

> 
> Do you plan to submit meteorjson to buildroot?
> 
> I'll think about this again tomorrow. Let's see what has happened around 
> this by then.
> 
Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
