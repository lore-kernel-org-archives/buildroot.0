Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89902606A31D
	for <buildroot@archiver.kernel.org>; Tue,  8 Dec 2026 22:10:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=KMM8K5ax
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5BE1360AAD;
	Tue,  8 Dec 2026 22:10:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MX3HIHr75unv; Tue,  8 Dec 2026 22:10:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 72B96606A8
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796767839;
	b=GBS9qebcXVOGHvLira2xGsR+GUgXdLnb8pbH4DmzzR10ydl2iZANrcseGOMrtamg3M/c
	 /7sK5cOnMf4s/moUjWRNV5COoorqEV42OERNmEJPvsjW9W3BiKH2Q3k3LgSClB8V6iWpy
	 pNKqZruHOZm+wF4+wEZ0lMro6fVyBuc9F8Tlo1FVhc/kKCi9ZT+uZFe1YyMS/IgWFXOTS
	 Z0RaN3A9HwC/YRvZ6CID6SsBaDQiWUA4w1Bwl6nE3Mt1jZReWBKIXaylFCB/kwXHHt4fu
	 f8p8f+0WhB4oHaxeUFbx4KABEAWlqN1MvNJ3sYMX6uxj8AypuD5/BNwPmQ6NhLUMWag==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796767839;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=BinJZXITG5zvdcVarNRGmFxmayFRaldTcMskGo/SacU=;
	b=BV5kGI5wl5laBsFUd7AISFpKFUSsCrDRc4mQf/FKuq9lk6w0jottFHCAQS7N5fAuFxA4
	 +S87QPq7hvpi6LZTRuzRofnWN5P6mKz1ateR0wAibRsTgh8K3Oo5I2pcTJkJCNIkFvTam
	 8xlkywAKCtUFOGDLrLRf3j7GeRwEA0+rnWP2gfLC3q55/i20ekEb+wwmVNLwdF/Q9iePn
	 mnIj+U/Ffl+ZWI/IF3dsPzmFAlx2w5+uKxipjDOpEU4cu1MzC33OEbAdzmX7ESFvHgC3E
	 KRxHUuxOnhJJ9Z9nocAJOERf7fSB6s9/XPKItnOpuDW0ph6UMNwN0fqpfd4f7w+iaHw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796767839;
	bh=BinJZXITG5zvdcVarNRGmFxmayFRaldTcMskGo/SacU=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=KMM8K5axVR/7UDMG93BsbE/8tN/CtFwLYfX/9bK3namkIxLHMH0oX/MuhSxrPlsZn
	 6qP+88Lp252cUqiq9C2W/dECk1P3fbjXkDgA/FVjSlicGceThPIMwhYGtsFAX5Alh9
	 jbGebWlEanfTkwEqGTttj0RAa1Yn0n3RGKAjI1H6mhKCvkjQX/DUv6qTwWsp9/gQcY
	 wGTghBeTjXN+SYSK//7b+RvGiOOhcbieJLoHbh3deKGMhtOsTGZ6L8rW2HLwDadHUx
	 wBk8wBn7Rmp/79bjBbX3iba6DhdsvrChzcMVJ4A6CsXcF1/7wuUe4ENooH4qwn494M
	 mHZo8vXFIR4dg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 72B96606A8;
	Tue,  8 Dec 2026 22:10:39 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id EE6EC317
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 22:10:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D3CC5606A8
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 22:10:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oT47XrPpDDvg for <buildroot@buildroot.org>;
 Tue,  8 Dec 2026 22:10:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8206160668
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8206160668
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 22:10:35 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 47F462C8513E;
 Tue, 08 Dec 2026 23:10:27 +0100 (CET)
Message-ID: <82d9e48b-1dd1-4e6e-a86a-5d84696cbc56@bubu1.eu>
Date: Tue, 8 Dec 2026 23:10:26 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Bernd Kuhls <bernd@kuhls.net>, buildroot@buildroot.org,
 Michael Nosthoff <buildroot@heine.tech>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
References: <20261122221014.3945599-1-bernd@kuhls.net>
 <20261122221014.3945599-19-bernd@kuhls.net>
Content-Language: en-US
In-Reply-To: <20261122221014.3945599-19-bernd@kuhls.net>
Subject: Re: [Buildroot] [PATCH 18/20] support/testing: boost: new runtime
 tests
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Bernd, Michael,

On 11/22/26 23:10, Bernd Kuhls wrote:
> From: Michael Nosthoff <buildroot@heine.tech>
> 
> Each symbol in boost.mk got its own testcase.
> Where possible reuse the testcases comming with the library. Where
> this is not the case a simple testcase was created.
> 
> it's currently based on boost 1.83 and should be extended
> when new libraries are added.
> 
> MPI and Graph-Parallel currently have a build issue which needs
> to be fixed before test-cases can be added.
> 
> Assisted-by: Github Copilot:Claude Sonnet 5.5
> Signed-off-by: Michael Nosthoff <buildroot@heine.tech>
> Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
> ---
I reran the tests on current master on my machine and everything passed.
So with that, applied to master, thanks!

This was surprisingly little machinery and surprisingly easy to read for 
such a complex ecosystem and so much coverage. :)

Best,
Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
