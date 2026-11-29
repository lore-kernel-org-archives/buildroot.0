Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0964606A31C
	for <buildroot@archiver.kernel.org>; Sun, 29 Nov 2026 20:08:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=qUbwo412
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1D09D60660;
	Sun, 29 Nov 2026 20:08:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cGSkgd_ZPq9O; Sun, 29 Nov 2026 20:08:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 08D3D60607
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795982930;
	b=B0Y5iC5mILGZ6Utu7GVScP/VeRmdPy0IcufPEoiAH+wDDPJAGZqbmkI7x3CvCL6cFSH4
	 /6R4FJePhWOyY4vwL5hEsoWu3yaSvC7tRtjaVrY2yRW9KRsB0ZmOBuXExFqPuyxbxu/Fk
	 xiPX+RdtlM19yB0/2lDtE2E4Hskr4ZPd8+GTaKsE9vojM5RW0of14T4x4bVHi0jyDV1P/
	 2EzaO4wW5NsYePdsdhRMyqQZN3nq0nb2ImTiaao4Mlg75cRVzmd7rhTD6bLQs9jaCNexG
	 vJLBsRshMntGdH3W1/1i+qwzsG+AtnH4NRoHWn9w/fojvI6Su0Oq78GmJ8EWxts5OHA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795982930;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:Autocrypt:In-Reply-To:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Transfer-Encoding:Content-Type:Errors-To:Sender;
	bh=2HOlNtaHueEQLDRjqBh5149RNwgXVidSlzdWvgJG5ko=;
	b=qeGxHGo86/uBhbHufWLz9ngzLoOf7lYqw8jFQijgevgWvLO7MTNCsiPsebgp4hAQnWyf
	 oqqjAl2fFt/H5Kyx1UnnOKAHLOc+pKOOL4n/v1tQv9zeZLB+l1eLM62rhCZoTQ1q4g8To
	 D+WPtFi5VQNGW6yPF3WHCuHglVZbkTUcH3w2l281SXYRrY/n0muPx5gn/UXmJqvhHzJHg
	 IZd1W7jYSv6ZWxzuxwfaL0XDXOSf1mXLJBE11bhtz01KVSXXldliY5OyvAWr9mz7dDxrh
	 1iDoxXgrp+8osF7d214uQK8pq0EiZQZLmq0RHXh1++4UzTcZHUXDCfmiIi14ey4zC+g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1795982930;
	bh=2HOlNtaHueEQLDRjqBh5149RNwgXVidSlzdWvgJG5ko=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=qUbwo412420uhAtDdPetxU22qRhKWUp4RdFQaND4EbS5dkXmP+YtnXlNkA1sBeSK1
	 L0G8LXMZf2+dA8XgKHhr/DUEQdMFM8rNMJLDKdID0TvYxzSurF6PbFqXB84xKOr6J/
	 J03gf57q8xAWt9tsbu6iBGJDOgppFIMdsm2QEUc9YpFmb2GMIJhZM4TWtMR/JndHIM
	 JdlmR5kykEf8rcY+ZIcSjqezlEMtPTauwK2ABiLJ78/7kith4A3FXHDIwMLYkHZ2GC
	 5+SPvnOXjZT0fjzEzH+zfCQyvABYclmP69+dRF8Gc7ZafFWju4pZ9uE30EZfbwEcoG
	 Tn/d8PBaJnqMA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 08D3D60607;
	Sun, 29 Nov 2026 20:08:50 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 2B48CD1
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 20:08:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 2785F4058C
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 20:08:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ODQXiK0ULzHu for <buildroot@buildroot.org>;
 Sun, 29 Nov 2026 20:08:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8F61540588
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.17.21;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8F61540588
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 20:08:47 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1795982925; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:t6TyGj0mW78ySXzbjxwM7tXeHHZz
 OxmWsDEeikPn/zwRmwTUOUVXVywPFcB4PXUzTRoA5ttxhF6lXgF4qKWv6EewfGvqGKkDzys76db
 BKQ/UvsLrbZO+NWh5md7IERl9CsoJ096ewRQqTRKwLWA6FnnAYiGDgxgPdzrPVwTDLySNtvfPc+
 aGskyPXNKWSC71yD+ZRipdOpq/BHYjYYY6TrOlluvtGg0yQxVBwLWzY+QhtWe5vxasOt3DCGQrB
 iYFB4lOzsPVK4iK063na3WPck0R9LSZ66sSyB+Y+xzC4H8EPuseYPisz+VxdE3RBqVOSfOJZ9LC
 ln1EwFQbub0OpQ==;
Message-Instance: m=1; h=sha256: Q/WJbuG+wrBKy5Pz8SrcUVI5wVTdyIpS/tfl1sOmEho=:
 Sd5UTOx3s4NrbOs4bJr+jWXvq00tZaFsm+aLEukWgBc=, sha512:
 W9lwRIyXqCNFIx8gwhgiUoqV4TRkleExUcT1HLNKYPda3PmU0D0I3V8JUTDZ21qniMUKhmnv2Hjen40k6YvNZg==:
 MqLH2Agzf7DCA6HcG6XOxBGdafdH9kz9G0wCgNLA/LwxMjKlce1v2SX759z3ngm/d49jyKxTocQiukwbw/9olA==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MfYLQ-1y92xf1IDo-00ZnU3; Sun, 29
 Nov 2026 21:08:43 +0100
Message-ID: <e0d08786-2e55-429e-b881-af0e2d381bdb@gmx.de>
Date: Sun, 29 Nov 2026 21:08:42 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Peter Korsgaard <peter@korsgaard.com>
Cc: Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 buildroot@buildroot.org, Bernd Kuhls <bernd@kuhls.net>,
 Eric Le Bihan <eric.le.bihan.dev@free.fr>, linux-amarula@amarulasolutions.com
References: <20261126192612.1598984-1-dario.binacchi@amarulasolutions.com>
 <8733smirz0.fsf@dell.be.48ers.dk>
 <72837f10-3399-4e96-9ac9-f428b4b7cf0d@gmx.de>
 <87y0aeh1gm.fsf@dell.be.48ers.dk>
Content-Language: en-US, de-DE-1901, de-DE
Autocrypt: addr=fiona.klute@gmx.de; keydata=
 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
In-Reply-To: <87y0aeh1gm.fsf@dell.be.48ers.dk>
X-Provags-ID: V03:K1:qBZdd6YfHZW9XcuGLKquGFNeOW2/xQ208n94P4WGhwPI1J2DgcJ
 R4J0oj3Sb6bYDdwmtqmqzZak23OT06pJ1ibrISdw8vEfg+ALhbE4uHrL9p4EhsD8LnQyxF6
 A1Fjv5RSo6x7f6SwmOPLxSxr7rAscNqX42/CzZgkiH79sOro6gW2KfhTS8TW0JbRWWJByIj
 GTNlK76gSsrO6tlyFnEKA==
UI-OutboundReport: notjunk:1;M01:P0:yGk6GIAkgR4=;4/4bqgvNG64GRa7jZ01C/939c2P
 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
Subject: Re: [Buildroot] [PATCH v2] package/eudev: S10udevd: wait for udevd
 before triggering events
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
	SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 27.11.26 um 14:02 schrieb Peter Korsgaard:
>>>>>> "Fiona" == Fiona Klute <fiona.klute@gmx.de> writes:
> 
> Hi,
> 
>   >> by the move to backgrounding with start-stop-daemon, wouldn't it be
>   >> simpler to just drop the --background argument to start-stop-daemon and
>   >> instead ask udevd to background itself with -d like we did before?
> 
>> The problem is that eudev doesn't write a PID file, and if we don't
>   > let start-stop-daemon handle backgrounding the one it writes will be
>   > wrong (before commit 41258a81948fddfa7fc8ac06b69d77fa051b744d, the
>   > init script didn't create one at all). :-(
> 
> True. Is there any uses for having more than 1 udevd on a system?
I can't think of one, maybe if someone is doing something really weird 
with containers.

Are you suggesting in that case we should run udevd without a PID file? 
I wouldn't like losing that tracking, but also I don't know if it'd 
solve the problem (that is, whether the starting process only exits once 
the forked one is ready).

Best regards,
Fiona

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
