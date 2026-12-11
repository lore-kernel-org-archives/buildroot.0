Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A960606A31A
	for <buildroot@archiver.kernel.org>; Fri, 11 Dec 2026 23:34:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=mkgZ76e0
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4F53E81E7B;
	Fri, 11 Dec 2026 23:34:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ffjRggFkvLIY; Fri, 11 Dec 2026 23:34:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 91B8881E72
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797032097;
	b=l9E66fclpZ1jGgyS/mlKEAxh/gzD5/A4sFZdjuwLMITMrdAOTOu92e7qvaQGFta5eLe+
	 ClBM6SedRN32no9hXXB09sP6/+nUo/Zy42iHkVAAZ7jdy7zYWoxnwyrR4wdnOHXJnwsGa
	 cORs2Pf1yRnnKaisVyPbPYP5ye7TpIT6gIWs6oiB6Wv1nsGiyjMFwBRK1NQ+6MYSKioJN
	 DLxFFvlIrMNd+WaiKOY1R+8drm6W6Bo1NdXUlSrzhtduT4zBAxKWmdDny/D9c5VIt5aWG
	 2KXd0j6QgsXCzNIn9n1JCFQ6T2k1wXMkLX1oXeuzU9s5quIcWaXqg1BATWwOkeE3s7Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797032097;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=rg3Qj797dbF4W1ewaBVCB1TAafXUBWiwJE7/EsKrtX4=;
	b=dywO/J8vZAUEPHZMjxI2AvaO2q9/dS0GbDizuh9YggH/nZfuA1fepz55ctQGmSls681D
	 HmEhOGKR630gcF8lJxYX1+tzRQPNaciqbouFLnOU4dUncXnQOfa4cCcZ9P9npUapU4pEb
	 AUCixCt2BAbS/Yqjf9dqZ0ka00jXpXS0rAOuiNTIYwlq6+BJiC1cWfr0oqot8fNXTZ3Jk
	 dS0AttJSQnRVybB3oT7H4D2JFyoNfuSAxjP27cFKKsL90MYUtc0ZPm4rcppGkND+cq+gF
	 m7lUtGbqp+ew3/8EpFxmslZ00ODRS7qHctA93igUyrnBS1pnQhTl667UVphz2W/EOZw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797032097;
	bh=rg3Qj797dbF4W1ewaBVCB1TAafXUBWiwJE7/EsKrtX4=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 From;
	b=mkgZ76e0E4Dk0VMTfLf83z6TMKqtEnvwGqLpl84x9Gj0GpFGTHt2XLKhM2K+No8pp
	 WEzhyes3Lsy4CvPQTcRW/qSiLcHPZYK15ljeet34l3/YyRl9O5yhl0s7BFbc5FVDx4
	 kxAZ+/XtdAwp3VXLCJkvhFP8qbjNRXi73JWHgqPCEXQFe5u+0NLpYAbILxqjm42/xy
	 8CgY/5gETfZo2LnT2a1v9tG0n8keb7/SMCjjpz2R1GzoY26IDL23vZchc2OdzfpsZ7
	 Ua2qQwjY+pX69uQa6fDkuaAqgGbmG3Tm2rdtgyhqqoXy5osCDhKP/Op2cZenPGnQjT
	 j5E4DK1hnqGvg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 91B8881E72;
	Fri, 11 Dec 2026 23:34:57 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 2DA3E36A
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 23:34:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 1380660B34
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 23:34:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GFlZRyA0DBAm for <buildroot@buildroot.org>;
 Fri, 11 Dec 2026 23:34:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2ED3E60AC9
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2ED3E60AC9
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 23:34:54 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id E0E682C84F64;
 Sat, 12 Dec 2026 00:34:52 +0100 (CET)
Message-ID: <543e8f73-f517-42a8-a505-d9dc36fb4e2f@bubu1.eu>
Date: Sat, 12 Dec 2026 00:34:51 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Julien Olivain <ju.o@free.fr>, buildroot@buildroot.org
References: <20261113160445.289700-1-ju.o@free.fr>
Content-Language: en-US
In-Reply-To: <20261113160445.289700-1-ju.o@free.fr>
Subject: Re: [Buildroot] [PATCH 1/1] support/testing: cups: new runtime test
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/13/26 17:04, Julien Olivain via buildroot wrote:
> Signed-off-by: Julien Olivain<ju.o@free.fr>
> ---
> Patch tested in:
> https://gitlab.com/jolivain/buildroot/-/jobs/18009674127
> ---

Applied to master with two tiny fixups:

* there was a comment saying "pick most recent pdf file", so I changed 
the "ls -1 *.pdf" to "ls -1t *.pdf".
* typo: pdf time -> pdf file

Thanks,
Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
