Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C9AB606A31A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 16:38:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=i1Ym+1Fh
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 030EB60B13;
	Thu, 10 Dec 2026 16:38:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id o7BSNBdfRSd2; Thu, 10 Dec 2026 16:38:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1338460B01
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796920729;
	b=lKzqeS1yfoDkZAig5Usvb8OCRacrznjBTdETk1uZJqM4EKG8/9U1WGdRIEdoW+UcmWVl
	 5gvG/TOLYWiqa6oSMXxGMY7UJT4Zv9yd0uljV5X/Y3Kg+8fv9rNWrKSvj0ydIbAd8hvWM
	 /i07puTLInlmg4mFyL88CMEdGP9AruC70fnUOKMiphLEdJ6fgW/hEyOAb/FhXi806LHm0
	 TJzf9t7KxKNspA8qK56YjZ7rCRXnAfHKuC/PBOx3RdPPD5UddirohlF16qdf0yj2C3Csw
	 NFQduWKRelBkyRNDs+e6pHgfZIsWyVuTagqEdGxTFaGoLmOBqhAn3gQLwc7jBYntzVw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796920729;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:Autocrypt:In-Reply-To:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Transfer-Encoding:Content-Type:Errors-To:Sender;
	bh=+IkMLKloF7iHTPmg3F/2tbvCoPiJy5qyJDKZE/tlxGs=;
	b=pnydrcIkQxft8pidbAV79f+Xr+kACxouy/Ty+inMN1o7MVnh5JYmMgS3b/ZnhjUv0AYt
	 Qi3O4T1PxIwV80a61r96KAL+w3ZtVziknVMdFxUjhk3OCr56l7jWPxCBIDGF0tk92AoCl
	 R5RvYMvAWdGAoQelcaDj/+DqBLv0j+k2E/NRFhwH2Kvl9+hZ7/lAFTCUc0i/9y0ngwbRK
	 ZlrTpe5RdHEJC+hXJVb6qEfdZsOkYWEIZvQbhhlZblPi9iRNQoReSuZdtkooyrskbyxlH
	 GNCspNZb3kGsXRNELdcjBj4X+X6pCvb6K+fB0BVX+QsAHCVZxAW3N+khUScuc0DSz0A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796920729;
	bh=+IkMLKloF7iHTPmg3F/2tbvCoPiJy5qyJDKZE/tlxGs=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=i1Ym+1Fh4qqK0mjC8E+4xsoLC8KRjVaisyTjab5uXF033GWMm0Sg5+2yL6U+J60Tl
	 FHZnFTAQWzsA9qq5SO3qTWU9kqJ8DB8H3IwrVB32FvxwWDghTUw27c6nPwEsOEp4sa
	 qRoO/6nlTYguZhjVaR/zGkRy12Sn5Gof+sarx1TI4c1D3UiB4hk0umycqyiGGB+4zu
	 LN7UtokR0ATrOSVA0C/p2T0OAnpB8ifAQrhsZSbRrbU4Rj5rs1HL0OzlyP6oy9AgxY
	 onckYBSwouif4e+We/VDK0QowOpLoOgnDdq/vYTQ5tjgBL5uXZkQazJkmhUdfOg5xu
	 OYM2CB2SHTa2A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1338460B01;
	Thu, 10 Dec 2026 16:38:49 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 6E1E9426
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 16:38:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 53B9981EC0
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 16:38:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7Ri0b4mhPD5a for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 16:38:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D333A81EE5
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.17.20;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.17.20])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D333A81EE5
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 16:38:45 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796920724; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:gqwtaGnxsjhpFxseryh3eUziRGzx
 k3s1hLso39oYBywI562F67KsOe0ee+0GMrYuKhUZTrpoU/HQOe7wyvab6kMxcCUCEGyRsGqtfj1
 W8+8F2WBlIeZvjZmrQt8XgC9U5hJiWYeMumXK+NnpfouIykeryap4qo3b41OqzlUm1EvS8n6FQW
 ccRIN5oDhsXC0e66JNBTn8bFcAXGSguhymb5qMnfLDYHELCUVfUDzfdH8GXQ1UAej4XZHNQ8o3U
 xJmlZlHXzszT8hmC+YUCB8rXErVnmo/pTGJBVSxw4qon7oE35A4OF0OVUHFa+LwLr/lJNfijsnU
 FgsRohzWo0JDcg==;
Message-Instance: m=1; h=sha256: OKDaVK1OGnjxRfI4S+uiJM4HD1hR9v8QYBQMQhooJ2A=:
 fm6+f2AwkHPhRJLSY5EsMBcS5iuT197yKtG/rSiVZZs=, sha512:
 0dvGvhfNVm+tIP9OlD7MJmCbdp9QbTuNIrsKjGW2EF3D3YupoTRUDEMB5vKKtmPQSkPuMzdF/WPI9SDMwGvjsQ==:
 GEmkfKLRCARXfvalgYsowAsguxR8D1xDZ8FR1LXGvH7RAqfdoXuvwzONIr1u46nXEB6mPTbBYQ0joFgikSn+Zg==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1N95eJ-1yXWYd0AS7-013mo4; Thu, 10
 Dec 2026 17:38:36 +0100
Message-ID: <17135cc0-2a1a-42df-b2c9-e82ca5082689@gmx.de>
Date: Thu, 10 Dec 2026 17:38:34 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org, Thomas Petazzoni <thomas.petazzoni@bootlin.com>
References: <20260204192854.1471862-1-bernd@kuhls.net>
 <20261210161520.1594200-1-giulio.benetti@benettiengineering.com>
Content-Language: en-US, de-DE-1901, de-DE
Autocrypt: addr=fiona.klute@gmx.de; keydata=
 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
In-Reply-To: <20261210161520.1594200-1-giulio.benetti@benettiengineering.com>
X-Provags-ID: V03:K1:J9Dp4p+sJ/s1FhR5tQuHf5Zy5knk2GQaZDfSGqkORheZwO/KD+z
 fKMJt7yHs9EtwAxpOwWHbF/WRZsIumANB94D3asQLMGoHK9A3xxtZNiWM29ppqU8mtCNksz
 bCR8SqmgwKYxcmJ2nGooIdGoB7/R2txuZjT0lwYn+/LU2I+tEQWzCRn04tD8YPEH1k9DoIi
 lK1JaNceIQPXR/HGUQgig==
UI-OutboundReport: notjunk:1;M01:P0:OhGkYo83FyE=;dwt96TYieLgw1LYaSdEYN5t/qaH
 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
 F8sQSozrOT3IawG
Subject: Re: [Buildroot] [PATCH 1/1] package/ne10: fix cmake 4 compatibility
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 10.12.26 um 17:15 schrieb Giulio Benetti:
> Hi Bernd,
> 
> On 04/02/26, Bernd Kuhls wrote:
>> +-cmake_minimum_required(VERSION 2.6)
>> ++cmake_minimum_required(VERSION 3.20)
> 
> Buildroot accepts a host CMake >= 3.18 by default
> (BR2_HOST_CMAKE_AT_LEAST defaults to "3.18"), so with a system cmake
> 3.18 or 3.19 host-cmake would not be built and configure would fail on
> this line.
> 
> Either:
> - add "select BR2_HOST_CMAKE_AT_LEAST_3_20" to package/ne10/Config.in, or
> - since this is a partial backport anyway, use a lower version (e.g.
>    3.10, enough for CMake 4), which avoids forcing host-cmake.
> 
> I'd go for the second option.
> 
> I've build-tested on current master in the Buildroot CI docker image,
> aarch64 glibc, with the system cmake hidden so Buildroot builds
> host-cmake 4.4.4:
> 
> - master: fails with "Compatibility with CMake < 3.5 has been removed
>    from CMake."
> - with your patch (3.20): builds, libNE10.so is installed
> - with your patch changed to 3.10: builds as well
> 
>> +Upstream: https://github.com/projectNe10/Ne10/pull/296
> 
> Note that the PR is still open, so it would be nice to say "not merged
> yet" here.
That is not something we do. For an open PR linking the PR is exactly 
the right thing to do, if the PR had been merged the commit on the 
default branch should be linked instead and *not* the PR.

Best regards,
Fiona

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
