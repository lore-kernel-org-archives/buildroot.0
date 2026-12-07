Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66284606A31D
	for <buildroot@archiver.kernel.org>; Mon,  7 Dec 2026 23:16:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=DXg/CDxQ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B4E5D80FAB;
	Mon,  7 Dec 2026 23:16:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LLvRGiF17HGb; Mon,  7 Dec 2026 23:16:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8E49980E69
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796685379;
	b=VaYX1ZhQJZ7+UFlJglUvuKrrkCQmST9IzQtL+5QJlZbGdkP8wN1zIblVbOkB1ggdBwbQ
	 svv3eK+uYRegVQPMUd7FHuidBuXe+RqzJ8Smot2dx/1xjmkZj75jxzxQro47uljAx3HR6
	 g8VlB18gvJ5gnak7iabgzaKzzZBFm1hW5O0XHiFqMJ1uCXW7xLYezBeN45Gm7073e45JZ
	 1aum0ro54Go7tb1TPv5S3L30/dSpOBMrcO5ordE9kYKcHau0HkKP78ae79+MUxhzMf6qm
	 wH46HZyYNuM532YozXRhhVuQcsAHLAz1nJ5eAp+5RrqDAI9Mr4TlVTgWxmWRNmJbeHA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796685379;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=/ZR0/029ZhdmUzCqLuXE0fVCfNbpXQwIB5U6QWU7g80=;
	b=cd1moKqm1AZ1jA4RB660+2PLSlTBFI46xJhFitNey/KscmcXMhhXTVNO2b0NVJeTVq9p
	 +ZAWLCa2RVB8VinHmQ/RCq2X1CREa/6mc5JGOC9r4Qa8pfkALq7kCnw+YUySTkIeTkDVG
	 XMaLqOgYT3VxttKO2gFgEO7WxUiJEsnUD/+cm6/oJD9lk4I7TuOVzB4uXVoyUbTzQrJjP
	 o3eu+FoTEO8KTtLfP1seRc4ThX1axPFQTNVwE+ls6nftoOegz6mgzB0/4/A5hAmBACdFW
	 j6NKWlNOJiQacGNP2/N7jtTLUyMzZwnahi6FqFl+mBzu1l7Kykv8W3WuAt4YThso0Sg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796685379;
	bh=/ZR0/029ZhdmUzCqLuXE0fVCfNbpXQwIB5U6QWU7g80=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=DXg/CDxQcNwVsTdcyRpRjDJFeC7gUnmZyxq9HrdgwAnaX1a/bi7YrS217Dtz0UPkC
	 PM5cWOo1OeZajR6Ta/v5REJp2bM1qJYkVm2lGFYYMGgiN+ZzGf8lV8U6+/3VZcRy8Y
	 JUUEtn2+v2qMNx5qkyLXe8KH7kCInD67fmBGnYu6ZE9HZrDp8NIEsJaH8SUt/YeW4O
	 H3qM9qpj6mLf15U6JqoEgg3643NVjzlir4noo+8wK1cgQx+nIc2f9btRNEJXBrd97n
	 2YfrwI4y8HZJsXBM0J5xMspn1CUP6CJ3/w127oSs0thwvsnUhOs/KRRGt9ROr4G4M2
	 YPzYnQd2k8RHQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8E49980E69;
	Mon,  7 Dec 2026 23:16:19 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6A543109A
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 23:16:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 58CA0405DD
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 23:16:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Yd75TnYFzzfe for <buildroot@buildroot.org>;
 Mon,  7 Dec 2026 23:16:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E5C83405DA
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E5C83405DA
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 23:16:16 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 843532C81D6D;
 Tue, 08 Dec 2026 00:16:14 +0100 (CET)
Message-ID: <7d69a7ba-846b-46cd-8e93-0be8cee94b81@bubu1.eu>
Date: Tue, 8 Dec 2026 00:16:14 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Vincent Fazio <vfazio@xes-inc.com>, Bernd Kuhls <bernd@kuhls.net>,
 "buildroot@buildroot.org" <buildroot@buildroot.org>
Cc: James Hilliard <james.hilliard1@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
References: <20261029173309.1785913-1-bernd@kuhls.net>
 <PH1P110MB1603D4EBA0679F6A1CCA234E9F7CA@PH1P110MB1603.NAMP110.PROD.OUTLOOK.COM>
Content-Language: en-US
In-Reply-To: <PH1P110MB1603D4EBA0679F6A1CCA234E9F7CA@PH1P110MB1603.NAMP110.PROD.OUTLOOK.COM>
Subject: Re: [Buildroot] [External] - [PATCH 1/1] package/python3: fix
 non-NPTL build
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

Hi Vincent, Bernd,

On 11/16/26 18:56, Vincent Fazio wrote:
> All,
> 
[...]
>>
>> Upstream commit
>> https://github.com/python/cpython/commit/1bcc0d165ae66f5d88db5c5bcab82
>> 908d9a49537
>> first included in version 3.14.10 added the usage of
>> __builtin_thread_pointer which is only available with NPTL and causes
>> build error with linuxthreads:
> 
> I noticed this when testing 3.15 as well.
> 
> `mimalloc` is not the default allocator for Python unless you're using a GIL-less build, which we don't support (yet).
> 
> I think we have a few options:
> 
> 1. Squelch the error by configuring `--without-mimalloc` since the allocator isn't used by default

So my idea would be to disable mimalloc on non NPTL (i.e. linuxthreads) 
configs. This allows still using PYTHONMALLOC=mimalloc on the "normal" 
platforms and just disables it for the config we know can't work.

> 
> 2. Patch the included mimalloc to guard with `__UCLIBC_HAS_TLS__`. My guess is running with PYTHONMALLOC=mimalloc [0] as is would lead to failures even with this fix due to use of offset registers [1] since uClibc exports __GLIBC__. If we patch in a `__UCLIBC_HAS_TLS__` guard it could fall back to a non-TLS solution.>
> 3. Require `BR2_TOOLCHAIN_HAS_THREADS_NPTL` for Python builds. I tried running the Python unit tests (python -m test) on a build with linuxthreads and got a number of errors [2], so I'm not sure if we can really expect Python to work with linuxthreads or without thread support at all. I'm sure people's use cases differ (maybe they don't need certain aspects for their specific build)

I cannot judge the use-cases of people here either. I think I'd be fine 
with this as well, but maybe we'll do the minimally invasive fix for now 
and revisit this option, if python with linuxthreads continues to cause 
troubles.

> 
> Open to ideas and input from maintainers and people that use Python on uclibc.

I think I used python on uclibc in the past, yes. But I've never used a 
non NPTL toolchain.

> 
> [0]: https://docs.python.org/3/using/cmdline.html#envvar-PYTHONMALLOC
> [1]: https://github.com/python/cpython/blob/3.14/Include/internal/mimalloc/mimalloc/prim.h#L151
> [2]: https://gitlab.com/buildroot.org/buildroot/-/work_items/193#note_4232557339
> 
> -Vincent

Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
