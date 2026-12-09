Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4E1E606A31A
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 21:14:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=is/cJq1f
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 89A2040CC1;
	Wed,  9 Dec 2026 21:14:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id D8I_FvhEcHQl; Wed,  9 Dec 2026 21:14:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6111E40CBB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796850862;
	b=eWvMycArnBb/LTe22Op1O2QXIWmoueaIcL8Zz6kcYdVqoyC/svYzNeop2UJzKRHaKISG
	 3ncs1te2tOti6l0KS2z5g0AcAheesPWvj9ulLVA4DczQWAB9FCiR5zPKMimLzwP/jVz/3
	 26R8Ie4F9Sj/8nBy5kWwRtC4FxA5Mr1wZlXLSexvDG9tYfTZnrJCpweiyGHVHh0t9neGz
	 +MkJIpJPYFrMXMDHGd8bxNGpB+YDgUJJqt4q02C7VzuGVlqicZ/Ng1hJXQSM8wOy9YB/w
	 XiaqblZE7GUnK+boulE0a7WIP9Iq9y8ffw/mNlDyjyVqM00rK04M0dPsoN2BhOW4MNA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796850862;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=gBpWcZlPi+OKMPNrRbvH6adtCtGHaFVITBi4JQKEww8=;
	b=mbdwxmUOZs539zmlWkHreoPKUttLkYVXM3ranwQzfXakq7kPr8gXBKYK/VsScTuF0l5Y
	 EaeF0F1Eo8jx+LaHWOHHOjePg0TjiKTqcFTBaNWub76Tsd9ZzTONbwef4PMO4YvUU3nTf
	 wqnMuUKkFMH84llO1BjNnaEfTjPSPYYVwNh6H9l7oU0/CsYWqinuuIm0jmyRSG0pBX49q
	 p8ERxlyfMr0iuWfAwTd+elfXHgw8KJ4UeX1M/LUxsrsSwg5jsC/ATbEXoG0rYMSzhZFsO
	 VVLuFXxFAdnO8CqqW32j+tDHncpxnFZO4KXe5yjkdyHrbuQao6njVszNwIz+CtV5tXA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796850862;
	bh=gBpWcZlPi+OKMPNrRbvH6adtCtGHaFVITBi4JQKEww8=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=is/cJq1f/XHg9ZflWYIdcz244pBY8Buq71QTkvNQilPvDSL2NSEuJg6wuPkY0e9ej
	 O4Gnoby51sQmOlC3sdZeX8emO58eytZjCqD0aOlX5nocwcWImNPg0NV5/nWWQc343t
	 d79vTuRLTKqACPcwkCJvvzS+zMjJS5X9l5aOwUYv1dtohBQemMlyXphFvaC+z/fwpP
	 p1/8CsnN+gwlsMlxhUgQiOuuW6wS26FSG66STCkK47A5abvJFUH6Rx8avlp0hkFwAI
	 ykdhdf2MpFLKJzvQwJJfpgbTBb8cerzA4PEj/38wdY+hTORsYLpCZbWT8YI0vrAW6d
	 Gczlc0qcp2BRA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6111E40CBB;
	Wed,  9 Dec 2026 21:14:22 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 56CD2372
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 21:14:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 484BB82057
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 21:14:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 96LXfhFYmMk0 for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 21:14:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0F18282016
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.4;
 helo=smtp4-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp4-g21.free.fr (smtp4-g21.free.fr [212.27.42.4])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 0F18282016
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 21:14:19 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.2])
 (Authenticated sender: ju.o@free.fr)
 by smtp4-g21.free.fr (Postfix) with ESMTPA id 8D7F319F5A7;
 Wed,  9 Dec 2026 22:14:16 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Wed, 09 Dec 2026 22:14:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 22:14:16 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261209181455.2381318-1-yegorslists@googlemail.com>
References: <20261209181455.2381318-1-yegorslists@googlemail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <53049ce07a35b3589f2a46b4896af28c@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/shairport-sync: security bump to
 version 5.8.1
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 09/12/2026 19:14, Yegor Yefremov via buildroot wrote:
> Fixes the following vulnerabilities:
> 
> - GHSA-hv83-xrfx-gjw6: Unbounded memory allocation in pair_tlv_parse()
>   via crafted TLV fragments in /pair-setup
>   
> https://github.com/mikebrady/shairport-sync/security/advisories/GHSA-hv83-xrfx-gjw6
> 
> - GHSA-p45q-qjj9-964r: Heap corruption in the DACP client via integer
>   overflow in tinyhttp chunk-size parsing
>   
> https://github.com/mikebrady/shairport-sync/security/advisories/GHSA-p45q-qjj9-964r
> 
> - GHSA-fmv5-wwh8-9jhj: UAF of the connection record when an AirPlay 2
>   stream SETUP is sent twice
>   
> https://github.com/mikebrady/shairport-sync/security/advisories/GHSA-fmv5-wwh8-9jhj
> 
> - GHSA-r64j-v3q2-7wrg: Unauthenticated remote DoS via free of an
>   uninitialized pointer in the AirPlay 2 GET /info handler
>   
> https://github.com/mikebrady/shairport-sync/security/advisories/GHSA-r64j-v3q2-7wrg
> 
> The new blockaudio backend and MRP relay are disabled by default.
> 
> The mDNS code was reorganised, and the new mdns/mdns_services.c uses
> alloca() without including <stdlib.h>, so the build with tinysvcmdns
> (no Avahi) fails on glibc and musl:
> 
>   mdns/mdns_services.c:164:28: error: implicit declaration of function 
> 'alloca' [-Wimplicit-function-declaration]
> 
> Add a patch, submitted upstream, that includes <stdlib.h> again.
> 
> Release notes:
> https://github.com/mikebrady/shairport-sync/releases/tag/5.8.1
> 
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
