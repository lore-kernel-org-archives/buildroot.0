Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8F2F606A32E
	for <buildroot@archiver.kernel.org>; Wed,  2 Dec 2026 15:12:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=I5Hf95Qh
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B86D68104F;
	Wed,  2 Dec 2026 15:12:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vpkV-yPiHEKc; Wed,  2 Dec 2026 15:12:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5920980E23
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796224337;
	b=nhfgKf5vlpVzIixBuqfKfdNMOQtfvgfKCIoXakFeR3hhxwSYfEDbrAy8Q0MCYEQkFKfe
	 3GRggVc8sanRMNMILcEXgtHxCi/vbl+bz72wrcltykaKSqPkxxQUX9v3wCwYV3l0++kcA
	 tYI/fydu523Xq8SaplefBvcTPYBEEbG5Ch3qAskE8tM5leLR9gELB4eOw8ey1rmr56dpq
	 qZa74OPIoASJgYgB8wAIRIYSDvAPWCh2qd9NNB2X247NtopHTm9PqaUhV98uEPqYhm3NE
	 n43CwQAJaQmIOvxMB4+AYdh233FCLZaEQM4jf8IZ+ncsgmW23Iv0b4hiihlo3bchXQQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796224337;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=L7aLZMyO5WLBVbAwJ43mp1qiqXVTEMw2DFM7kcEgTu8=;
	b=h+mnLzu3lxwxu/IMF0Wl1yehhGSCfoRyUkPkNKHcv2vUVkvHSN6dpV9Y1qTzpH2mY+Jf
	 cGs9BRL4sjfRs8bywwMTRfd2ch1QnL/oVy3ywMHKbuUXrRs8q4GNEPZwNNVxwIuFU/JPt
	 UUsYUZw/Mk55bQ6X+YrMehC6vWFBeNDQipAzGa4/LXpKfK4wedFVmaVVOvw3FKX5XoDiC
	 7jUqxL+XqNB8Mmr+J8AjSGZkVIO7cnGpxUAbcKR55k9Cm/w8YouuyhRhlQE5nRdjZMXDA
	 8XwDJHddNeM6/7TMJSngXmwJPXRGFXZSW2+hmCIK0nTECMS9zVCRklosPOKWtykxkHw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796224337;
	bh=L7aLZMyO5WLBVbAwJ43mp1qiqXVTEMw2DFM7kcEgTu8=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 From;
	b=I5Hf95QhQLVj1IHbMHPu+++qTd+Un+aKzt+Lx/EiVvghWQq3mbVl7f+iE+aw62/1d
	 BdhigLkV18D14SfZz5PQt8AC5rx4+Km6E9y6930QCQkXSSQH1hxH4w2KWE9lSq0eOE
	 L8VcMToklIQ6qj1kk+zkNaA8Dcm/an98Arv8abo0L/ARcXfbJPXcjX7xC111ri6y+j
	 EVPahOtedR9jo+0FS/7oKH1Q9+7QEqPEEJoR1QrfXn1jMIxslWus+ELPRymEYBUsHh
	 tuHqg67sfUQMeIy+zGAPceJ8Z21sJ8Lvat0CbconVB7umy3aqcDlWwXEQl4/fgWveQ
	 pcgy/7WHUSujA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5920980E23;
	Wed,  2 Dec 2026 15:12:17 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 26B343D9
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 15:12:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 0CC32408D5
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 15:12:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RLTGMGmFpFUu for <buildroot@buildroot.org>;
 Wed,  2 Dec 2026 15:12:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 33145408D1
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 33145408D1
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 15:12:14 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 113942C84DD3;
 Wed, 02 Dec 2026 16:12:13 +0100 (CET)
Message-ID: <24563698-943d-4753-abbc-0cebad838350@bubu1.eu>
Date: Wed, 2 Dec 2026 16:12:12 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: James Hilliard <james.hilliard1@gmail.com>, buildroot@buildroot.org
References: <20261201005425.1554017-4-james.hilliard1@gmail.com>
Content-Language: en-US
In-Reply-To: <20261201005425.1554017-4-james.hilliard1@gmail.com>
Subject: Re: [Buildroot] [PATCH] package/python-u-msgpack: bump to version
 2.9.0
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 01:54, James Hilliard wrote:
> The source archive name now uses underscores.
> 
> Update the license hash for the copyright year change:
> https://github.com/vsergeev/u-msgpack-python/commit/4757cc7473c906a3f8da9609785b2a817e178fac
> 
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> ---
Applied to master as a security bump, thanks! (DoS, see 
https://github.com/vsergeev/u-msgpack-python/blob/master/CHANGELOG.md)

Best,
Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
