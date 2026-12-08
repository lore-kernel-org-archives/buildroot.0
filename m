Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9017F606A684
	for <buildroot@archiver.kernel.org>; Tue,  8 Dec 2026 20:18:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=mv6eL3mA
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6345860AA7;
	Tue,  8 Dec 2026 20:18:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2mmUx_AafSR0; Tue,  8 Dec 2026 20:18:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 89FE56088B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796761086;
	b=tOXUpL0N1t+0C2KuKDOCUQxQqBx09hyZHBEIb1IOGj8pT2Imfetc6HMXXAwFujUW6Ib4
	 zmHB+hUkMwJxX+DbmCi2ufIRCOhnS6ytnmUBDLroP9MGMHvH3XO0fcAtbeRdVyv2Yys/O
	 u2Wy46y0nRM7L8Syqyz6MqWkUPO+GuRzUgtEUR7eRfKc03oknVXjdS68Y9l3ELlws/WNM
	 FbioPCG79aSB3NK7hW5lGcDtH7u41pzyG62bhUK0qGtLy8raX+0pDRd/hM9vxMjQmUzwv
	 diPqLqfn2mUOj5vN3uV9mDRiMr8BFUSgvH7HRHeUc5BKzkpQnCwqOuAzFXb//ew3mPA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796761086;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=Ts3BBjlW8U0sf9A3eC7IsfhHjGF/unBNjTSZYktQRkk=;
	b=tY5pFibRTEU0tpEKGbDtsvpf/E5Zlhw+TwjMBQd5LqFpS/Nxm3vyrHF4rByUtkrZcB+K
	 0ZzVRyAxBUpMUCmqXiPSNccsA8X90PmOMJTWU+VBZDEgsKPykqNnAL9ekiCttIDF0zCZE
	 ENtXhXWNh7GC+ezfncCNynBt930tYOCboB26mlGupExQrl4hfbhKg0b7CFbXIiZkBcYvQ
	 3sPniSujs6+2iWSjULp7VyD7cjBVba7ougZ7ukVMJvSvoJKtkL0wQ+PHMGL2Oa3r69Mme
	 WsGvlkrJdVaLjIYcOHVXAW9b+inBxrr3C6ejy+uwvn1uQHGVvwt5m8MDf2AXNb3SkhQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796761086;
	bh=Ts3BBjlW8U0sf9A3eC7IsfhHjGF/unBNjTSZYktQRkk=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=mv6eL3mAyYnZru/rkaCEj7GNkwJ+6K3MBWMKCIPl/yAwe9HYGPVfq9NWNWmn76tQE
	 6inBUzmdR/1wRhfgcsQHzohCBJPZOtxwqgVS9kKSTRsL4FbMxrHegegSVCGA2CHjht
	 RSxR9EJ7wAmsikFNDby6vAbHYBQoVC8Pdsjn/hRgcivOFKktBdakDoxctB72EeTlB4
	 93K5Wh4O0ubhqjX9j+INsAk4LprEcqu5lrK+2+Wcdgjq9CBhAE0Y5HCRhRhQfKV3XG
	 Mg6gfNDhXHjHbunTq6PzTJ7lfq51i2hrD/mt1kVXmdFpFLMivA2zUEAdbPVPxQO/42
	 EOVa/kuOhbebw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 89FE56088B;
	Tue,  8 Dec 2026 20:18:06 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id BA433317
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 20:18:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A0793400B3
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 20:18:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rAj78JcXsPTe for <buildroot@buildroot.org>;
 Tue,  8 Dec 2026 20:18:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 91D084005E
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 91D084005E
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 20:18:03 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id E8CBA2C822A3;
 Tue, 08 Dec 2026 21:18:01 +0100 (CET)
Message-ID: <b3054e0a-4e21-4985-b181-bb9bc078f18f@bubu1.eu>
Date: Tue, 8 Dec 2026 21:18:01 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Bernd Kuhls <bernd@kuhls.net>, buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
References: <20261122221014.3945599-1-bernd@kuhls.net>
 <20261122221014.3945599-5-bernd@kuhls.net>
Content-Language: en-US
In-Reply-To: <20261122221014.3945599-5-bernd@kuhls.net>
Subject: Re: [Buildroot] [PATCH 04/20] package/boost: add missing Config.in
 comment for boost-context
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/22/26 23:09, Bernd Kuhls wrote:
> From: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
> 
> boost-context as missing a Config.in comment related to the GCC bug
> 64735. We add it to be consistent with what the rest of what
> package/boost/Config.in.
> 
> Signed-off-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
> Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
> ---
Applied patches 02-04 to master.
Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
