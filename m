Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D556C606A31D
	for <buildroot@archiver.kernel.org>; Mon,  7 Dec 2026 23:48:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=MGmrmw6Q
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7A3CA40639;
	Mon,  7 Dec 2026 23:48:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rpa1uQWZG2e1; Mon,  7 Dec 2026 23:48:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 87C2440611
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796687333;
	b=m/9X1hO9ZyMWKN4ZNJmfxNbaKQu2LHMd8SV30ll49h43glThSRCrP+5vJSYxFOypPaxI
	 Zb1+/vFltxFxzaqdMLiZxDRIad9ThRP3/vIabG6lncO8iKa2n9FSF833NiBUHzC4F3vEo
	 6m7Sy7iIX7Xi0ZxaCbZwerK9po/UYASW3HOSxi83DyiahE34GHjiLu4WRdVMbj+e4f2Ct
	 MhfJTOJWr+ToQZ4r0ncqZNAy0+SqjG0MTCFNMpctmOp082MDRb4fiomPCMPasufbq6Ok6
	 1K/4C+cu5ZFGaDU80JR29IIdJ/9H6dAzQf41CI5/FRp/R1HMwxUaGQdr17XUhHRl7gA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796687333;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:References:
	 Content-Language:Cc:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=6okG6IiAK4tm/eX05QhPZE2CA1M19TUyW1RYLLMwaQs=;
	b=jhN7Y/1OuN2HMjs2i+dpAbnVl0s5tZp1cMOqV60tIN1fWy5ThThaxpLbBL/XNlRrUp9H
	 EYZ+dRqr9XHQ5V+UZcqAaKZ1AMcbWJtMoPvrLrkrd+Y7zZjq+1rAwwjiXZWQP6W2zjxxx
	 Y6Ye5pLxwe2uGvQ+zl5+K4AoGfYFnVPyrz6F1jalG48wysNqGHjM4izxKpqWlzjgBHIgW
	 KyDFv8A2T4i7kxQ+HPcSdlwd9wCDemJM9AA9c57kh5DRSL8kMEFe76O4SiUYh2BC+InGy
	 wXaIqyKbZjwRc4NymnIcY5XTIuOVeuzWDiE7LQ69TkLzMis+Y3CKEJ0cL9EI9q9mkHw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796687333;
	bh=6okG6IiAK4tm/eX05QhPZE2CA1M19TUyW1RYLLMwaQs=;
	h=Date:To:References:Cc:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=MGmrmw6QSQo+Ibhfu8xWIjyjRfLgQCSp8F+Z9YgHIV5VYqwPb+0+xT4MQKiSOWFlJ
	 X6KrTBJcZoHGKABC4uZHWR74rWc0Z4fEqzZDkua51CvmK1TzNLagTH6RbCaDiB/ShS
	 TT2okTVcrSUjHxq6k3Y+kRCXImXRSIVwZmjiLW28witaxCu9naycl6Yy32jUxSgJlD
	 CqFt1fJDtO9O+0laDmwGRvbIRqomNYzIKw/NjqmUDm7g1P2DbaxWV5smYtDKoDO4Cz
	 zXsw496bOascz70O0xJ77Zcr6fQVEG93wNoUx9dBmoGSG/2LyG8wIwHDx7AEEagBKo
	 /mPYAxwfaer6A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 87C2440611;
	Mon,  7 Dec 2026 23:48:53 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2883449E
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 23:48:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 0E432401A3
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 23:48:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KYnLr3Qbu6Xl for <buildroot@buildroot.org>;
 Mon,  7 Dec 2026 23:48:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 1888F4019E
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1888F4019E
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 23:48:45 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 1552E2C85190;
 Tue, 08 Dec 2026 00:48:43 +0100 (CET)
Message-ID: <6b20f615-f1b7-437f-9c8f-f946c1103520@bubu1.eu>
Date: Tue, 8 Dec 2026 00:48:42 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 buildroot@buildroot.org
References: <20261205180247.13158-4-giulio.benetti@benettiengineering.com>
 <20261207200323.2137981-1-giulio.benetti@benettiengineering.com>
Content-Language: en-US
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
In-Reply-To: <20261207200323.2137981-1-giulio.benetti@benettiengineering.com>
Subject: Re: [Buildroot] [PATCH v2] package/firmware-utils: fix build with
 uClibc-ng on aarch64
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

Hi Giulio,

On 12/7/26 21:03, Giulio Benetti wrote:
> mkzyxelzldfw passes the address of st_mtime to localtime(), but with
> uClibc-ng on aarch64 st_mtime is an int and not a time_t, so the build
> fails with GCC >= 14:
> 
> src/mkzyxelzldfw.c:649:44: error: passing argument 1 of 'localtime' from incompatible pointer type [-Wincompatible-pointer-types]
> 
> Add a patch, already submitted upstream, copying the value to a time_t
> variable to fix the build failure.

Thanks for the patch. Now that I've properly looked at this, I don't 
think we should fix it like this though.

Two unrelated reasons here:

1. I'm unconvinced that we actually need this package for the target. 
Thomas actually raised the same question when this was submitted in 
2021[1]. This question was never answered and a v3 was later applied 
without questioning it again. Rather than fixing toolchain issues here, 
should we maybe just drop it (the target variant)? OpenWRT doesn't seem 
to have this for the target either.

2. This fix (while working) is actually a workaround for a uclibc issue. 
And actually Waldemar fixed exactly that last week[2]. So even if we 
keep this package, the problem (which I reckon no-one would hit in 
practice) would go eventually with the next uclib-ng bump.

> 
> [...]

I've marked this as rejected in patchwork.

[1] https://lists.buildroot.org/pipermail/buildroot/2021-August/683495.html
[2] 
https://github.com/wbx-github/uclibc-ng/commit/4803d4c1692d1371e3acf41d8cd81560f91f86dd

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
