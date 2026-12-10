Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84F32606A31A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 20:21:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=biZVoAYe
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 31930820B1;
	Thu, 10 Dec 2026 20:21:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qhA721JoS7c1; Thu, 10 Dec 2026 20:21:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 60153820A8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796934078;
	b=BpAani9NUWnb30+Xq8LRvU42Xl9cgUuZHwh84+rJs4p+X57kjbdEguHkM2tiAhKf4Yjd
	 456m8e7y1ZFDrU9TF0bwoTG+RdNLnlnXGlhi0/dgzQK/iWeJESTK5SEGZp/mAGeQjGuYe
	 1ZYEp6iAeqPXMPN2PsmH6lML5UU4WAg9c/5pbfle7k8jzZ5lo5IP58gEZ9i2t9+Aa56A2
	 T/8PlR0kOvLarj/SBr6kWcwpq/VcBfrqIxHtpV27E+8GPr8YF2K+QMuXYmBmyOBlCnwbg
	 4TTeDEgwPJAAUD+Oo1Nkq4VTuS1WGr0bKT6cPp+rRP4Xfzh61eAIvhApEhmdWsyp1Rg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796934078;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=Qxv3Si8rPH9PQAwGWkpsF77fzmIb4yDXQoJla6bCUb0=;
	b=keHLLmoaJhcbOI3V/q3ClhVuNc5Y4w5BFtYxDsXPNCgLNcPpuBBTO9aQy9xoh8UQx7H+
	 +iENUgktJJRBT1fQn7iBz1zXQklSaPYVLgeStcBOa2bghnEO4w8PPdO92WauisThZQBvy
	 Uafu75pV+kYhpvD6b6ANNFTdUlo9/XAgS1AjIM3DQi2SEnEJrmQ+BD58acIocu5m+c8Vr
	 A17IXPrOZW97ZH9UW2jSPi71DFrMqEblie0ivLh/5ED4LpXNTqdslkdMMZotrOFFxTtMe
	 KD6QAqBzZr96sdhWlwBrA0oJEU1Ero5rfnfXLxvbojvKBtpWb2tqOEN95JR3PgJYPnQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796934078;
	bh=Qxv3Si8rPH9PQAwGWkpsF77fzmIb4yDXQoJla6bCUb0=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=biZVoAYeLdmwTFa3Xo4MTYXCyNvxJVet7azEAx/ENCxVxPGi4jjpDdpCEJgxJwsEz
	 VQ2IzVkDGN6xqcrZkfnfqVgbFaEqbI6LFXelSgX6150XPEOgdTPUiWDEgZLkhAqXZP
	 cvEu3++gJ2/7KswMlUjaHHiaaN/iCYxpOnz5OuLFYJQJ3APYrQZwmXBLgFdggaSe8e
	 iByCHvtOaKi8iRPbaDeUqnmyxyB7Zpcq13j8Hlz8urkXQbiV590ul2nddvhO8wi4Ik
	 +mBAxvnWm473B8HWJdYM4zbYY99jcShyvnJg2Va3of3tSO5drSfjOi8+IixKjx5sI1
	 YsbhuOaxFjbhg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 60153820A8;
	Thu, 10 Dec 2026 20:21:18 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 24ECE426
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 20:21:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 21AF4820A1
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 20:21:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mln1jjAAoug7 for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 20:21:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 798CD820A8
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::11;
 helo=smtp2-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp2-g21.free.fr (smtp2-g21.free.fr [IPv6:2a01:e0c:1:1599::11])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 798CD820A8
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 20:21:15 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.1])
 (Authenticated sender: ju.o@free.fr)
 by smtp2-g21.free.fr (Postfix) with ESMTPA id C46662003C6;
 Thu, 10 Dec 2026 21:21:10 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Thu, 10 Dec 2026 21:21:10 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 21:21:10 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org, Giulio Benetti
 <giulio.benetti@benettiengineering.com>
In-Reply-To: <20261210185723.3478021-1-yegorslists@googlemail.com>
References: <20261210185723.3478021-1-yegorslists@googlemail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <3d5f8fb8b0c4169c368d5577bf5444f5@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 1/2] package/swupdate: add optional xz
 support
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Julien Olivain via buildroot <buildroot@buildroot.org>
Reply-To: Julien Olivain <ju.o@free.fr>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/12/2026 19:57, Yegor Yefremov wrote:
> swupdate 2025.12 added XZ decompression (CONFIG_XZ). Its Makefile.deps
> sets HAVE_XZ=y when the variable is not passed, so CONFIG_XZ can be
> enabled without xz being a dependency of swupdate, and the build fails
> unless xz happens to be built first:
> 
>   core/cpio_utils.c:21:10: fatal error: lzma.h: No such file or 
> directory
> 
> Pass HAVE_XZ and add xz to the dependencies when it is enabled, like 
> for
> the other optional libraries.
> 
> This issue has been present since commit 4ed01e7ed303 
> ("packge/swupdate:
> bump to version 2025.12"), which brought in CONFIG_XZ. It therefore
> affects 2026.08 and later, and the 2026.08.x and 2026.11.x branches.
> 
> Fixes: 4ed01e7ed30379b0c1167a2173361269184a3c5d ("packge/swupdate: bump 
> to version 2025.12")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>

Series applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
