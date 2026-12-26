Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84822606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 23:07:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=aj02nrs+;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=kdRgI1UM
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 53EF880A9A;
	Sat, 26 Dec 2026 23:07:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CiETwDId6EmR; Sat, 26 Dec 2026 23:07:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org D99A4809B5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798326448;
	b=n6eOfqOtyaXGt+TR/CMNkXXdW4sr02Mrt7HtvOBuDIXWI9B5HU4XAWUOiCubudldJHK8
	 RI3uPHtdTouNEIGp1ohvpQhOK1aNSidydf9RnFHQQGbqw+6avF59bw5Qg7/6mCNfuc3YN
	 RlFoGF7/FnkLez+GgXl4Noy9v9+b1hQahTmjQ9TqU6QIRWTZ4OVyENhM0wM30j4LxJdfa
	 NhmxL/SZ2ZXupxdiuJsj2dpoe3yZIMYefBcs3Y3Yeqs5l8zXwEIeETfCfJEI+c2Wg7T96
	 CUeAUTpDZXuL/WavyKOuPU39JX5T/1LJeRFbsWeEyAxBAO5f2CIS8Ka+XBiXCNp0u+A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798326448;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:To:Cc:
	 References:Content-Language:From:In-Reply-To:X-CMAE-Envelope:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Transfer-Encoding:Content-Type:Errors-To:Sender;
	bh=nWYRrP0RsS5oE+gxxjxizlGg4DQ+/tNPImHB2FxDJyM=;
	b=LnzDzD+xwRvolzI9Osuhv7iBuqd3F1FAThGLi0NvgZRQh4LuterO8b4WUTO/ndplF95y
	 LSpg9OsFfOzIX4YCGjZMb9Fa0/H6+KdKxGgS/qS148h9aIsuFtP6EJZrq1kJJ1ENKPuNt
	 2LfssQj3JPh1HZDKHbMdnLnkfdPTjbVCRZehutPKoT33fACeW5+f6sr6UWuzQA3cHBqK8
	 qX7yTrzoqNB81mIQ1Et2NNe/Nx2OcgsL0VzpT4EXoFmTFkSVg0QkL2e+cYMNz0niRr0mg
	 /AbPEG5g+t/nymPJyG1MvQ09vIR7HbCG50KBnDVdPPq+o1lLluDEWXohvle6trIMcxA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798326447;
	bh=nWYRrP0RsS5oE+gxxjxizlGg4DQ+/tNPImHB2FxDJyM=;
	h=Date:To:Cc:References:From:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=aj02nrs+Ez+pjFXEZC8WSzvuivAAWy5ywouarLINhpL34tqHqY1otavYBzmzSGskp
	 sTc+/UCkHn8Hxk9LiRoTIA25wc1nSrKUyTW3+36TcU8fQi3SMg7k4fb09iIYnIB2du
	 9IMOylEyXwVw2i3xQpqbhu482UrxkfUFGEwld141Z/R8BEQ4kZh9L07f6+rQSYbhRP
	 WHf4vV0fvUGs2BUSZJsNLOJuOY475niqg8OzFRsi22hNemYUwEaNKcLyMiFR8gshZC
	 07kJCY8DvzMoP8vh50bXrBBVWURKWretTWs9qDUhZ3p7p2VVnx2qImiqwm2DOmNTmX
	 1lsQrfnvqqrqA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D99A4809B5;
	Sat, 26 Dec 2026 23:07:27 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 333CF2F5
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 23:07:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 24B3B4008E
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 23:07:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9lo5uPRs3nIi for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 23:07:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org C8EC140068
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.165
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.165;
 helo=smtpdh20-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=kdRgI1UM
Received: from smtpdh20-2.aruba.it (smtpdh20-2.aruba.it [62.149.155.165])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C8EC140068
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 23:07:23 +0000 (UTC)
Received: from [192.168.50.196] ([80.183.149.96]) by Aruba SMTP with ESMTPSA
 id harBxW2dT3CCZharBxj4xz; Sun, 27 Dec 2026 00:07:21 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798326441; bh=pX2zAYVwKDEaLUspG65WzoNA3YuIBDTKWV2WVmKNHBo=;
 h=Date:MIME-Version:Subject:To:From:Content-Type;
 b=kdRgI1UMGnE9g0RpwByyqBEM0fj38TTtlxIRbWFAUESJR/yRJqH7q0iG3fwuV880f
 Z2Ko7WAxYPiH+REvHAUMbYHBoKb0J3n8f0wACx8e3QkseaBEQxAioQI7FHRIQNhH/7
 Oxy9LyJTm0va2IWbTvyvwUfpzFOUbg8UjOzsy23QAwYed6GGfQEmSWkp8c1AtNkUGJ
 ATwidxSe4kR2OVQCtE5ZgUGjVSfHKb2Cfi9xe6aiQmXxZLiFSoZAMf/QfUUi6xRguT
 AwW4QruwauOvt1oJkD5xvmCJBAAgIFnebF+0iFh4xSTAcdIHnKe0GYTpPQ2FFNhciG
 OfGsJTEWnGB6A==
Message-ID: <dca43c85-b091-48a4-9175-ee40d871d1bb@benettiengineering.com>
Date: Sun, 27 Dec 2026 00:07:21 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org
References: <20250818140518.964728-1-angelo.compagnucci@gmail.com>
 <azBD-mkdjke3Quvq@windsurf>
Content-Language: en-US
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
In-Reply-To: <azBD-mkdjke3Quvq@windsurf>
X-CMAE-Envelope: MS4xfOwNxPQfixV4NI+rzrDWnTdM+GfJ6iu5k83BsnKRLNnu1/dCFfqz9FJx2IRmeWZgYg7DBkcjDtveirTJJe9StNLzLbnpoK/NRldosYYNPTFPvm0uL3vP
 5TPwru4/hdRg4d9avGfzcKss9d0un/CMJnG8giOO0/I1H6gkzCZ9F5NjMqd51FBsHlZjBUhn/N9QK7DkYMznJFQTSfhlgZATbjxA8x9YNVd962wvFN1EXa07
 ymeWHmb1Lt7DfkW5T1pAUNz8cln7RhaYtfFtdZz0ls2cOJ/HnSnrZ1UGilicVuSWOn07oqDqFGPZJQEE5H7KmQ==
Subject: Re: [Buildroot] [PATCH] package/mono: remove mono and related
 packages
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Thomas, Angelo,

On 12/26/26 11:49 PM, Thomas Petazzoni wrote:
> Hello Angelo, Hello Giulio,
> 
> On Mon, Aug 18, 2025 at 04:05:18PM +0200, Angelo Compagnucci wrote:
>> Microsoft maintains a modern fork of Mono runtime in the dotnet/runtime repo and
>> has been progressively moving workloads to that fork. That work is now complete,
>> and we recommend that active Mono users and maintainers of Mono-based app
>> frameworks migrate to .NET which includes work from this fork.
>>
>> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
> 
> I'm a bit confused now with what to do with Mono.
> 
> - In August 2025, Angelo you proposed to remove mono:
>    https://patchwork.buildroot.org/project/buildroot/patch/20250818140518.964728-1-angelo.compagnucci@gmail.com/
> 
> - In October 2026, you proposed to bump mono:
>    https://patchwork.buildroot.org/project/buildroot/patch/20261030120402.3171912-1-angelo.compagnucci@gmail.com/
> 
> - And even to add another Mono "library":
>    https://patchwork.buildroot.org/project/buildroot/patch/20261030120402.3171912-2-angelo.compagnucci@gmail.com/
> 
> - And then Giulio proposes a patch to be able to selectively decide
>    what to install:
>    https://patchwork.buildroot.org/project/buildroot/patch/20261216153235.3468475-1-giulio.benetti@benettiengineering.com/
> 
> And in parallel Giulio is working on the official .NET integration.
> 
> So, in the end, should we keep Mono or not?
IMHO we should drop it eventually, but give users some time to migrate
to .NET. I would proceed like this:

1. Apply the 2 patches from Angelo (Mono bump and new library), and
    mention in the Config.in help text that Buildroot plans to remove
    Mono in favor of .NET.

2. Apply my patch adding .NET support.

3. One release later, apply Angelo's patch to drop Mono.

My patch to select what to install would then only be useful during
this transition, so I'm fine with dropping it if you prefer.

There are 2 things to consider, though:

- 2027.02 is going to be an LTS, so if Mono is still there we have to
   maintain it for 3 years. Thomas, is this acceptable for you?

- Security: our current version, 6.12.0.182, looks affected by
   CVE-2023-35373 [1], which was fixed in 6.12.0.200 [2], so the bump
   should solve it. It only affects users of chktrust or
   AuthenticodeDeformatter. @Angelo, can you please check if there are
   other open CVEs affecting the version you're bumping to?

If the LTS is a problem, or there are open CVEs without a fix, then I
would skip the transition: drop Mono right away with Angelo's patch
and apply my patch adding .NET support.

What do you think?

[1] https://nvd.nist.gov/vuln/detail/CVE-2023-35373
[2] https://www.mono-project.com/docs/about-mono/releases/6.12.0.200/

Best regards
-- 
Giulio Benetti
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
