Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 699A0606A336
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 16:15:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=LZJyEcXz
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B1EF94052D;
	Wed,  9 Dec 2026 16:15:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eSzq83kqLUhK; Wed,  9 Dec 2026 16:15:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 07C2D403EB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796832913;
	b=pxTbn9D6pR9sGJxnVz8lXM8VVENFtXUyYOFsA8GGJt16FrzM2O4xgw/9ahnyxRZWO6Vo
	 9TXq3alPNpulxns/Gytb23WIZaoj9/x+2tLjiKpB+XOoTtORPj6RVl+kfOHsDFDZ7S2F+
	 kLrFO3ChH0aWfYFShXLcCt/4mctSQt1ib7uMECpE9jF+orKxuQE4KjeI2QzWDrxfqHfjP
	 lgBFk1PpFTx3ejxv+UIiFsyGHNUiiH82w+Sl6CDITUTaDA6k6hGTrsjGLS7p1g0K9K4IA
	 IpjcSz9q+3J92RkZnMOWFBEgPZbCq3hmYDScB9guYH4RdeYe1k948p1x4JgS1ttcv3g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796832913;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:References:
	 Content-Language:Autocrypt:In-Reply-To:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Transfer-Encoding:Content-Type:Errors-To:Sender;
	bh=Y+g+bpsHAQO77qQX26HO3OxezbBXFs+Pk4RzPyHPIuM=;
	b=AQPACpovKiEnl8O9V/VpPnQdjEi5bToyjaIf155n4RhTWqGqpONsfb9tbvv18SGD7IxR
	 8hrXB+ctR81T+q3uRutgDbmQu1tn9KAqbC5Us6aSK+NLcpciB40MDFlFCOT03URXd+3eV
	 1gGMBlAH8PG13K62287dsYzKsjzNHUSyK/h83pFBQo62otuHq7L/Mvt1SjsNX9smay8+k
	 RKMf/q/Iib/IYv86gD6M5j6YW8r0/vPu+nGAKdpzL0GRlY/WTJ7/zhbOeMM4itdONUVXD
	 EO8KdJuMK5pEeRgN9lvOY+D2th6nFguFBq/J+f6drTo8X42Q7LDSRUJReSOCrrFLxzw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796832913;
	bh=Y+g+bpsHAQO77qQX26HO3OxezbBXFs+Pk4RzPyHPIuM=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 From;
	b=LZJyEcXzntUpw+wtq3/qx20faTc2vDFunRflDAtRpYFpDaXMzgEv6nT2gRlEa4+ju
	 5uX56XP7tQbVBhz119dz93U63bnmZnSo7YkUOE8N/6+/ULLNa+C1WmUVePzGz+h6zg
	 F953c/iBMNfmnelykXoymV4UHXNeiRr6kVbq7V7G+l8BZT8VdHLHXh5XF2YDFrrhcL
	 CI8rpr1nbKOtFFsZl569gCR7aIsf1SpRacyH7loXsy0p3ruD00NPuGNYWRnQo4VhVO
	 KZhV7N4M2xxhzTIw/QkurPwuw1cQbVZskf4eZVg8F+mCbQ16tCMLYvH+jg2Bu5+Wvx
	 w+8vHXeKq0d3A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 07C2D403EB;
	Wed,  9 Dec 2026 16:15:13 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0EB584DD
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 16:15:11 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 00C5080DF7
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 16:15:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id J_Y7UQYJrvHw for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 16:15:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B58C4810EA
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.17.20;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.17.20])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B58C4810EA
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 16:15:09 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796832907; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:a/i4VkXuCgMPnjao17XXQfo/aMzy
 GzeBFIe7NnWfn3cMfB4Lb7jYdwhg5h3vkyraqL8wpSrzvfBHnUEydXdNzYGFxrAG618eDwy47HG
 /4SYtQejOEbdNg4bdLTqm/Cuw6LJvvG7vZ1RU7wU3FHc8+vwXSron9xmI92GNK+x2xmVvzjYy4Y
 sqCB/9M/Qc9S2ZG1oW/u8PabNJyGoWtK6EmrBS8w6kmqJYf3ZcnsefHgXYBckpISqQjcJIi9nTy
 67sbrIniAai+2zivhMXKHgnyIVWdrFhyazo5XtoaHnXyGs6BTE7gVzlKYlu3uIqH7uQ/cfif/qc
 Cf0abwsPi6GXoA==;
Message-Instance: m=1; h=sha256: a+F1duUBnNjCGgW51sOcyvbzb+Wkm5onG4QndMzwyLg=:
 7vN10fQsUlZ02F/h0HV2YwS4Gym6HGuph/uPruHM56A=, sha512:
 FvClQg2I66vIMYTobNJoqWqHSreW0HGJNuqBI7onL489xsaexSa1YkQ3ysna24wvZKUQvNFQh4GIX6jp8WGpLA==:
 fPBgcIDvIBy5xeTq53EqMaQstKlEodJpgIww/rz8FEINloUCFvYJR777DybY7REssRuBJy+4CPsgj2yaz+XTNQ==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1N1Obb-1yZ1SD2BS7-017FJY; Wed, 09
 Dec 2026 17:15:06 +0100
Message-ID: <e48dc65e-7f35-44c4-adb9-ae80e719972e@gmx.de>
Date: Wed, 9 Dec 2026 17:15:06 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Peter Seiderer <ps.report@gmx.net>, buildroot@buildroot.org
References: <20261206185704.369867-1-ps.report@gmx.net>
Content-Language: en-US, de-DE-1901, de-DE
Autocrypt: addr=fiona.klute@gmx.de; keydata=
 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
In-Reply-To: <20261206185704.369867-1-ps.report@gmx.net>
X-Provags-ID: V03:K1:9SFQYKJamPUkZFeB0H3ojuJ9QsOsr185TUvThNZBhyW0YlJqT9+
 Miuk0NZ/1ngRu09GfwZjMQiEod8faazX4w1wX6SarN8jXC8g4cd9rI3jGo21fD+ze2BUWSw
 EbuDWH9DORzC9eGd7atxF35bORA5ziC00Bu/5gtYYUTCAv7gkFPoGq8NuGxAxC0FrvST3Rg
 d/SHqe4Ksmje8Mr5I6jfA==
UI-OutboundReport: notjunk:1;M01:P0:Nv7v1U66LQ8=;zgnxmmdn2HQlEGHZENaFnTGRag5
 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
 D+VONaxgxxNRVhrt3Q62K3HaIq8eFTWBssCjg==
Subject: Re: [Buildroot] [PATCH v1] package/kmod: bump version to 34.4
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 06.12.26 um 19:57 schrieb Peter Seiderer via buildroot:
> - bump version to 34.4 (for details see [1])
> 
> [1] https://lore.kernel.org/lkml/awRZShT204Vh-HY3@rpl
> 
> Signed-off-by: Peter Seiderer <ps.report@gmx.net>

Applied to master, thank you!

> ---
>   package/kmod/kmod.hash | 2 +-
>   package/kmod/kmod.mk   | 2 +-
>   2 files changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/package/kmod/kmod.hash b/package/kmod/kmod.hash
> index c021efc1c7..6ceb80660d 100644
> --- a/package/kmod/kmod.hash
> +++ b/package/kmod/kmod.hash
> @@ -1,5 +1,5 @@
>   # From https://www.kernel.org/pub/linux/utils/kernel/kmod/sha256sums.asc
> -sha256  985554de49c21a58abd68c6cda2251384e1e5bb08b3b14c7f02b51f4c90c2958  kmod-34.3.tar.xz
> +sha256  4c7942dda4793d08f975270322db582c9701438afd4d76ed9e6e7cf4094cb967  kmod-34.4.tar.xz
>   
>   # Locally calculated
>   sha256  6095e9ffa777dd22839f7801aa845b31c9ed07f3d6bf8a26dc5d2dec8ccc0ef3  libkmod/COPYING
> diff --git a/package/kmod/kmod.mk b/package/kmod/kmod.mk
> index a42b6daada..276261f406 100644
> --- a/package/kmod/kmod.mk
> +++ b/package/kmod/kmod.mk
> @@ -4,7 +4,7 @@
>   #
>   ################################################################################
>   
> -KMOD_VERSION = 34.3
> +KMOD_VERSION = 34.4
>   KMOD_SOURCE = kmod-$(KMOD_VERSION).tar.xz
>   KMOD_SITE = $(BR2_KERNEL_MIRROR)/linux/utils/kernel/kmod
>   KMOD_INSTALL_STAGING = YES
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
