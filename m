Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F7E0606A32F
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 11:39:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=TN8FX7Uf
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 365F3822D7;
	Sat, 19 Dec 2026 11:39:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 87ZCRACc3YTK; Sat, 19 Dec 2026 11:39:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 27ADE821B9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797680396;
	b=LY2UCYX5e7w71qUzdGeco/OI/4XzwpQ/2Yf/OIsYkoPzSzkaAxzYV08DClqPUZSzfvuq
	 jlCsWPv07hK5YkycN0YF8ig0Ffk59vPjiL2bNy0hlOPqhP39jSqBpnrB/Y2PnGatYG61j
	 O1PxWOtSbtV5+0VurtD2Z2UWVN559pOTVGDEO/LRMtQBj+BKV8ypj3y/r4bSBTRsllPcT
	 2l11ThOiZnVahUALb5f3jN+JWzWN/My7JUY3qw681nmp49loDDDx0dMnbYnlmCVNrIBF/
	 Vu1djy6Jp9KbjLeP25gNsHDCDQeSDhYl4BYARz+IDPvkYhEdjpUJvceRCgRnjPtRH4w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797680396;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=KmhAo4Oy2hpijEbHLqXumuZpNCglUh+vsQF9h+gQ/Wk=;
	b=aQFwY7jmZ4dafx+uu13u84JSMXtv3IkFivjdFS66HOQV7uPQ2NYEuAy+oKtFoYE3DrQR
	 xtC5e6TJ3mvyOk9bBseh6X9QKFqDm6jEHTQB1o6ujbeMeRBGf9rB3QwnX91Jg4Ik62jTM
	 52rbV5wvQmRQv1/k2ConpU9weQXuOmVJCBNbLG8BuBEgdF7/8GFAYhxcWFyiqUPKBd7r+
	 ghtNNbzvLOtIyhzWXen9Hn3VEMP9DZtLlICa4kv81QNPFueGK1oBUnWmSwkR239KOlw8Y
	 9lMwSHSLuzeLuu/Vre5qypKMFrBp8bMuC5euAOH7vFb09Ntgu1aSwm+nne20plVXqPw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797680396;
	bh=KmhAo4Oy2hpijEbHLqXumuZpNCglUh+vsQF9h+gQ/Wk=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=TN8FX7UfV5uqRREoONSIfVna+e/iIccRNO6W4TsT3cjNEJc582dkzzyU6tqxK8DcH
	 BvuHE//QmvScb6t8Pq2OIEPj9QIXWQ7h91AfgvmpsZfeg+zlGrYlgjyZP6LTXsQq9o
	 HYKRsyh8fhqfQ0/an+3P4FySnfwkahBX9WRZJ+a+BQn1DMlIB6thf0B+TH1tN8b8Ih
	 IG8FOPBzpCyFEtwMUaBgUBmSsn6IdodNrHzi86wUAVU5UJ902/iki/74Av+7jF2He0
	 L5L01/uqUuw0SqmEZnMbatpMizftrdgY/3XMGi9c77t0lrRI7TRCZJpU0H1FfFMP8K
	 zkS6q8w8satSA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 27ADE821B9;
	Sat, 19 Dec 2026 11:39:56 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 072536C
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 11:39:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id E13A64007C
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 11:39:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Jit2zFwI2xgB for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 11:39:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 7F30740063
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::11;
 helo=smtp2-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp2-g21.free.fr (smtp2-g21.free.fr [IPv6:2a01:e0c:1:1599::11])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7F30740063
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 11:39:51 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.2])
 (Authenticated sender: ju.o@free.fr)
 by smtp2-g21.free.fr (Postfix) with ESMTPA id B85322003C3;
 Sat, 19 Dec 2026 12:39:47 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sat, 19 Dec 2026 12:39:47 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 12:39:47 +0100
To: Peter Korsgaard <peter@korsgaard.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261214075148.358160-1-peter@korsgaard.com>
References: <20261214075148.358160-1-peter@korsgaard.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <c21d51ce009efe08c0593a815a13239f@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/luksmeta: security bump to version
 11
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

On 14/12/2026 08:51, Peter Korsgaard wrote:
> Fixes the following security issues:
> 
> CVE-2026-107565: Incomplete gap-boundary and overlap checks in LUKS1
> metadata allocator allow data corruption
> 
> CVE-2026-111555: Missing slot-range validation permits out-of-gap 
> device I/O
> 
> For details, see the release notes:
> https://github.com/latchset/luksmeta/releases/tag/v11
> 
> Signed-off-by: Peter Korsgaard <peter@korsgaard.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
