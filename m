Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46DAC606A31F
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 09:54:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=geGD/FqK
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 142664051A;
	Thu, 31 Dec 2026 09:54:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8lUXTaflcD44; Thu, 31 Dec 2026 09:54:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 246A940536
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798710897;
	b=WGVw0zrYFdaadynOpZdPJo59X5JOoBKDKK4vT4iuIy6Z1hYQCVuYXHyleHC4jRQoNmvP
	 xOvmz5f+UcEZsbtz1HzfBPqRlLr73FstKJiYHCaXfg8E/k5lQn8zyY7nG3so08D2z4OqY
	 L4Uw7VyA2NrRxO4GqzT+YHioMfWJmcu+RqwL4/LrwO92ua1rEs3xrG98jivkcCe2T5yfN
	 2YlFeKJB2Ki8CaLWaZI4RFYyH9uGipDaRI4m5DVkZVI/OQawVal2rD/k2Js5ylZ9Nitpm
	 Skv35Bg33fatKgybmmo2YANIg8+i59hg6M/OTodoLfgTBP2Y7uI0/XjsVensenIv9Jg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798710897;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=Kr+13+0oPzTW/3HbsrHk0s4+aFkDsWNOfnN90/ncstY=;
	b=F5LsMibxMWwgqfeJZh+SRaAD+B4BJL3pCE5/HJo+RCpHno9AxwZBuPllGeShyMsBvYQQ
	 8Dj8WCBAdrTF3WDmFXaNOLME+eI7Mo3aR82EXWsFxyHY+A/w7/tHHxp+SeLMyrU4xv2iB
	 52uH4DS/wl4rT8k2OSRNN4wpjKmdxOtjkHMWelLYFoDtFm67ACiFJA5X3vNDwJXxgeOct
	 tnSzjq1XZqvZ44e8brFUFSCzp/Kl87izB0ivjgRq3aYumy2iH6VweUSowIu854mivcpyc
	 tgj+3ZzF6UlyGiPzFe7cX/KHPweB9OrKHKlf9JRVwyJYc93dcTE9j3S5y3aVP5ufIfA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798710897;
	bh=Kr+13+0oPzTW/3HbsrHk0s4+aFkDsWNOfnN90/ncstY=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=geGD/FqKFraL/blGbD0yjJnA07V8qkwBmv2fNnbMYmALmdEQivm8U7IKUepwoJtkh
	 6kIqogbsi/jzp+Dk3Yw4Trz0S3hRb33sxGeYJPMG8JUvXZb8piTzco0ETFeeVGlO4Q
	 GFRzBF3iA4tKjVMVtz1ZhjlUfVs5OfM0EDQyL9cEYEFqkHJ3aaUXa/Vyf/W/Rc+RPR
	 n+CTEp3/NcYFBtBsN2vngRCuKr8hxgNGX/XvpQ+lXEvw/dPC2NNQQ00SxNlMwb5N5U
	 VyKQ4j8Dv25ocVYNG7WJHBDFOLWjpFnPBJZDdT+/y8Hm0rJZOR7Nbs3EeLvU11a2yl
	 XMgUSLdJ7LFNw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 246A940536;
	Thu, 31 Dec 2026 09:54:57 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id A6F2AE2E
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 09:54:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A46BB80AC2
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 09:54:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VSns7JusnVjV for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 09:54:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 7149D807C3
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.2;
 helo=smtp2-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp2-g21.free.fr (smtp2-g21.free.fr [212.27.42.2])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7149D807C3
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 09:54:50 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.1])
 (Authenticated sender: ju.o@free.fr)
 by smtp2-g21.free.fr (Postfix) with ESMTPA id C0B1D2003C8;
 Thu, 31 Dec 2026 10:54:47 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Thu, 31 Dec 2026 10:54:46 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 31 Dec 2026 10:54:46 +0100
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org
In-Reply-To: <20261231082417.1183099-1-bernd@kuhls.net>
References: <20261231082417.1183099-1-bernd@kuhls.net>
User-Agent: Webmail Free/1.6.22
Message-ID: <59ecd096384b2ee8be413beb5864e178@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 1/1] {linux, linux-headers}: bump 7.3.x,
 6.18.x, 6.12.x, 6.6.x, 6.1.x series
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 31/12/2026 09:24, Bernd Kuhls wrote:
> Update the latest kernel releases to:
>  - 7.3.10 -> 7.3.11
>  - 6.18.70 -> 6.18.71
>  - 6.12.123 -> 6.12.124
>  - 6.6.166 -> 6.6.167
>  - 6.1.196 -> 6.1.197
> 
> Signed-off-by: Bernd Kuhls <bernd@kuhls.net>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
