Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E30D606A32A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 21:48:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=GjDG6wXm
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4743480C98;
	Fri, 25 Dec 2026 21:48:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XcKuty5VrxxW; Fri, 25 Dec 2026 21:48:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 72CE980BCD
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798235304;
	b=Ik26OzvOgHK/+PyyF6bbdNiwPCKr44BaadZCE+GdQGs7wBx9Qg5L3GKPBy+hKlwe8jOg
	 RCw/5RruI5XFFJZJzW9m0ctZ06olruAObStju6q0ATICrjV9xSmPvoCg4hA0YDOXZLIln
	 eVt1NLmmR0m0g07S5svBlBZS6fbK8kTu+qt3pRQe2G0Ffx7uFIN4xV0PkGZUkrj7ok+Sx
	 e1wnQ2FlaBOORXHp6098LrSJr5Sa+oyUFMjaRI1eNbPEsmH7s7wHdp09+G4vVw5ppqs8h
	 4l7V9v1Tt4YPb38TNA9ssjOAEHGszFwexg7w62vKzMYr/AC0vZUvnj0QSi/z4DdNfRQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798235304;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=01ttQ4Aym1B+HRhb0fl8t43FBcy0Y83sZuEMgYDA9Uc=;
	b=iLJ7r7yc+tgHbE3FtWyCCsZFYOTzeuB7A3QeVh/JEUPRZEKdVNAw73FsB/y+w1KgNZDS
	 5iWyQPV4rB/+1bhoZe7fb3E+P87Q1TK7bCoKqr0rQCBDSDHsteSwIhbMalHHXj8VlqFmN
	 huP0uWttuh3jfZ/IF8zw0baPCdVJvWjYPiL60gFYm6FRgwqDxeCljLPb66QcbBCvQQTUO
	 xFlaKF01odrV4MrvOclC83Ob9pT12dfdBYKx42apUwzCVGkLgWAeZVyMjVEPrNNmng+qT
	 24DaEYtBVqGe1wuG0djfqLhQi1VcYZOKDWaN5S9e/vkYMYDwtwFcdYoABFxjItBWgnQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798235304;
	bh=01ttQ4Aym1B+HRhb0fl8t43FBcy0Y83sZuEMgYDA9Uc=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=GjDG6wXmidziCxxWzvcliodM3I9zU9JQEvIa4PaaVs1rm7r1tS+ruBYSEh4kvIcLx
	 nG5ktZ9vI7I3BRGQ2763x/cxB+EGx0dfVWNkZC3jUWpAFY8e0K7XnwMq7ZmPewRBe+
	 glT20aCRSH94uuRNVm64dLKlGIvXurIQdTaN4ODLSZj/UaBTXF7PyBPpxkt51az+hm
	 Hzn+N1C/FVmS6W6gtHBKM4RvM4Rkjn3F+POxW0im747F1fAwbC6lSUI5xq0ynJJaVE
	 acFj9J8Hy52nGJo+iIlJXDTYUqZbOqWPBcC2NqbP4n07/1KhkBmcNGBUEtRQgeIFPw
	 jZgdZkyfz993Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 72CE980BCD;
	Fri, 25 Dec 2026 21:48:24 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id ADB2E266
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 21:48:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 936BC400DC
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 21:48:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jUa2RJ6Z-k2f for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 21:48:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 56F6C40042
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 56F6C40042
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 21:48:20 +0000 (UTC)
Received: from [192.168.178.37] (unknown [79.140.117.79])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id A5AB52C8234B;
 Fri, 25 Dec 2026 22:48:18 +0100 (CET)
Message-ID: <721b964e-2744-4723-8b6e-971f91053cc6@bubu1.eu>
Date: Fri, 25 Dec 2026 22:48:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Shubham Chakraborty <chakrabortyshubham66@gmail.com>
Cc: buildroot@buildroot.org,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
References: <20260404114315.206532-1-chakrabortyshubham66@gmail.com>
 <20261223064444.1010813-1-chakrabortyshubham66@gmail.com>
 <ay68K2hWR6Ascl-a@windsurf>
Content-Language: en-US
In-Reply-To: <ay68K2hWR6Ascl-a@windsurf>
Subject: Re: [Buildroot] [PATCH v2] package/whisper-cpp: new package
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

Adding my 2 cents because I just looked at the llama-ccp package.

On 12/25/26 19:58, Thomas Petazzoni via buildroot wrote:
> On Wed, Dec 23, 2026 at 12:14:43PM +0530, Shubham Chakraborty wrote:
>> Added whisper.cpp 1.7.4, a C/C++ port of OpenAI's Whisper automatic
>> speech recognition model built on ggml.
>>
>> Followed the same layout and toolchain constraints as
>> package/llama-cpp (shared ggml codebase, libexecinfo on uClibc-ng,
>> optional tools and Vulkan support).
> 
> When this gets done, it's hard to know if what was copy/pasted is
> really relevant to whisper-cpp.

In addition I think we should unbundle the ggml lib, both llama-cpp and 
whisper-cpp can build against a shared system ggml library. I'll look if 
I can send a patch for that already for llama-cpp.

> 
> Some comments/questions below.
> [...]
> Thanks!
> 
> Thomas

Best,
Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
