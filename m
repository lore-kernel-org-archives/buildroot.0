Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C437606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 14:51:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=i1TlZ5mZ;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ijadTxKU
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D0A708105C;
	Sun,  6 Dec 2026 14:51:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EVympcBNWz9t; Sun,  6 Dec 2026 14:51:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 554988102A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796568704;
	b=F5kdD6Kgsli1tNctErUw9LLkZduAMJRpHa1AfDtEeYNpaZCoYxZ8ORDGV7VFx57gQJhA
	 CYjdUt2PRJKh7OQmKRi++uBpRyFSy5J546l7ZWwljRZH1koNVuqwZf7yC+A6d+vGUz3+b
	 GiRSPepsgf4MtrPI06y2tFGVhzomNwuGuIV8kmQgVdxomY5eaNTeLu6x5ibq4QJpQ1zsH
	 qHmdlh2XFrn6EhetcPtlBuewGLhyt+L0pFgmWwruaWRZ4lEOjL9uMcsKIvk3UMYSnwfmP
	 kJxuaG+BRHbEsHM/YDm2sCAo98AmxTGogeGtSdZ0Vr8cEfi1MkRqKP84jyugIYTwCbA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796568704;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:To:Cc:
	 References:Content-Language:From:In-Reply-To:X-CMAE-Envelope:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Transfer-Encoding:Content-Type:Errors-To:Sender;
	bh=yPeoPCn7BPaH7xJN6trDW4i8P1qmoxdcNamHdKIRGkI=;
	b=YXK3VrlvcC0M8tEP3HzJ4SYyOlcMT/lvt0HDCEoOMvpp2k2BPPQYta0DZxtcBTRSp7qG
	 +Kv1ZuG6RXMJVmRLs/xa08NLDefsdcnZH9ErVl/75Qstcv4vBTOifGzkr8EKZxVUXxAAl
	 Vav5SNyhlw+l8b+I98ljGKx8JyGV4J4H0wyTTxK57l5W3Yxh483fWsBICvmWKpcA5mbT0
	 lDNIbzAXqjW8lKBPALEBlupAN+f2KqQCRjbM1OVXP10LGmN2YqYhzFggABttZJMZBpa2i
	 RtOUvEFuR5zb+8SoQaWKM9zDMqexl9U7qoUM27ouugDGGpjESZK55cGqd7lTH06U5gw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796568704;
	bh=yPeoPCn7BPaH7xJN6trDW4i8P1qmoxdcNamHdKIRGkI=;
	h=Date:To:Cc:References:From:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=i1TlZ5mZOFkmr8AiU3CUe5U6Ty2ZxxBH/lm65wQ9aQwoX9E36h+SmjnTPnKZmDpZu
	 +QzXooefUXbxEs1aC14oncOc48RHcIAVFGavjlLpN1vIAabC1I9GtRUAjpVXmuhr5/
	 wiSmg7D3PrsnLRbotNxhLtlW0G2v9qrJt3Oj/SQw5ZzkzWPGQah0a1xqNVHfp5S9lP
	 7MCuvFIsHvAcU6dbupgAFfOLjNa2eZJr0Z+WxSWqbQne8dWm3R9a5NBF3fSriyd1hO
	 Xp0m2pAcv6PxUvrFnkquX1DLzJq8qS6mGQk9+JYIZnaliSfdJ8OZ4939Xh/VZDj3Gp
	 3yigfKanQnL+Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 554988102A;
	Sun,  6 Dec 2026 14:51:44 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 12EFE2C7
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 14:51:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id EDAB0400D7
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 14:51:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Xyc56ZVwVsKB for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 14:51:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 1E70440024
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.164
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.164;
 helo=smtpdh20-1.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=ijadTxKU
Received: from smtpdh20-1.aruba.it (smtpdh20-1.aruba.it [62.149.155.164])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1E70440024
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 14:51:37 +0000 (UTC)
Received: from [192.168.50.196] ([87.20.76.210]) by Aruba SMTP with ESMTPSA
 id aDaRxa4NwPJBKaDaRx0NGA; Sun, 06 Dec 2026 15:51:35 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796568695; bh=bkFuRSQkRtP7RrMWgOKlRtUAjhmQqi5/fmjWKCghx1Q=;
 h=Date:MIME-Version:Subject:To:From:Content-Type;
 b=ijadTxKUVWCV4eT6Jsj/bT+9edT36rFM+54NtPOnRQaLHhFpV0msa+yIb4gGsOKhp
 gXS3s9OeUk+5aIXCujo9Rl4hqNt+14KFE9OP/tIcL2Zz5FDMlqhDFNTfYtr4IeyQS0
 Sah64zODisjPHqggMbgnYJ4lMIkRH0MdgY9/n/x8QZaU3er3EhHXlRAK+2YIu3acgJ
 r7JP1oP+v+BghvgkMDspVH/M0e6Jhcc9SnRLkEWlJ3JUiuvRau9NrTYoLIfuNTXAJJ
 3V1ThPMFsjjoUEk0VR0bvTBkorl+WNwDkJMGqMioMqJKIwvYdB90tYIJ3uWYI96p12
 rFucg6RTEz1Yw==
Message-ID: <9c0b9198-1d43-4dbc-8443-0a0215bac07d@benettiengineering.com>
Date: Sun, 6 Dec 2026 15:51:34 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Marcus Hoffmann <buildroot@bubu1.eu>, buildroot@buildroot.org
Cc: Joseph Kogut <joseph.kogut@gmail.com>
References: <20261206114027.1906567-1-giulio.benetti@benettiengineering.com>
 <6674e42d-d8c7-4853-ac4c-b96b3474ac20@bubu1.eu>
 <22703016-3e1f-4be8-99ae-dcaaaca2cf81@bubu1.eu>
Content-Language: en-US
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
In-Reply-To: <22703016-3e1f-4be8-99ae-dcaaaca2cf81@bubu1.eu>
X-CMAE-Envelope: MS4xfPAmF3AigxM3AuVhdEEH84amsh/ZeJKIgJ7WrT5goGdIyuyFFaupxOt7lc/UhXvLVkJqwxBK/Zq03id2F8yAalGK6ZtbMcKG6UxPBLxc0a7M/tsirnKl
 k+4GIWi8015xmeRgbLNlAFc74Ue+4APg82Vnk7PJ+W5OBA/ktLQEqRorqUQJ6XObdYcK91auSr350mabyQdV2evjzTlXISa/b9CMzsdVKb9+opgMULFZxCUh
 NQ1pex0t1J3KZfLu64uLX+zjk8GlZk4Nx4u77RS1w62QiRvcrt6f7aj8LR7Kzys4
Subject: Re: [Buildroot] [PATCH] package/libnss: bump to version 3.135
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/6/26 1:49 PM, Marcus Hoffmann wrote:
> Why was "Claude Fable 5.2 <noreply@anthropic.com>" on the CC list of the 
> patch here?

Just ignored any Cc noreply@anthropic.com, thanks for pointing!

Giulio

> Marcus
> 
> On 12/6/26 13:22, Marcus Hoffmann via buildroot wrote:
>> On 12/6/26 12:40, Giulio Benetti wrote:
>>> For release note, see:
>>> https://hg-edge.mozilla.org/projects/nss/file/NSS_3_135_RTM/doc/src/ 
>>> releases/nss_3_135.md
>>>
>>> Assisted-by: Claude Fable 5.2 <noreply@anthropic.com>
>>> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
>>> ---
>> Applied to master, thanks!
>> Marcus
>> _______________________________________________
>> buildroot mailing list
>> buildroot@buildroot.org
>> https://lists.buildroot.org/mailman/listinfo/buildroot
> 

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
