Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44514606A31A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 01:04:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=JfCDNW3J
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1216A83506;
	Thu, 10 Dec 2026 01:04:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LpCN5VL-uReM; Thu, 10 Dec 2026 01:04:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4898F838B3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796864649;
	b=REKzM4EjNt4GXEWCNEusajccfwafCyenyZSagvXwoGJy1N/LzMwK7SiCiNnyw5o123MY
	 moTAt7rteAYrpddbEVbxhZvoZHzV5lx/ZZC5uhgeXiTAIbcT0ZoSSI+hiG9ewBalhs5uJ
	 8owzBgWUl/l2WxA68wJqFV1A4RJ05YJz58VMAYNyRnaWSC9EHF1qrQBbPtrd+2xt1XDse
	 uiuAU9xYSWPStJ9Ioax760r+mNjcG/gyA63INPNQFHA0LZyvdwjWEXHqDl+t/05rQpD2W
	 AkGIg7xs72Rft+Wjeo5i5A8cR4lF3bmoI35eKu+OgpmW/usNOTeZtxfQB/XDrUrnwnQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796864649;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=H2MpF0pnrqt3AdiG8fv3G817ePy7oPjPOa+mE97JaTY=;
	b=WF73iF89kNJm5aMBkZ/Eqp3/8fuI996e9FBRUWyXiPdJ7we6rZD0kT6lKYT3AiFe0PfA
	 TAqonSlHzv6XfXwVKogSXuEXQ2iB67trXziEKNxAUcCCWVAx1LARDpUwcBQNOynfDCLqT
	 XM88Q7Dd8aRxj4v0MiYTQB08EZKjXNPwiZiQhjyNTCFtCmbXtb6ULzbYjJVmNFvj1lkTD
	 n4tM2iiVSfBnshgE4xtG+aT9T3gubVGVnA33Ld/MyIIndRvonbQlkOu7bIAzXFWWXqrmI
	 9lFQHylDwikPwECuUucKszwGeIS1+qCc6OCDQs4UAFJ1hOjZJ29JBJXRCNRBKxeMHoA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796864649;
	bh=H2MpF0pnrqt3AdiG8fv3G817ePy7oPjPOa+mE97JaTY=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=JfCDNW3J46EoVuC74KqHy64cxIA+CYJy+obmfcYZtdFW5h3DpabPf71wD4QJ9pQ7i
	 7BoL4KD9zVrnQZHUs/xkNc3XaTfYZJdcv5EBxe5/5T9KBb7iouMNH7J+0KoV/kL4t0
	 CVdRxpQrPO6rRiluGaxKqoMxaUnO4EonWjoFuYUAQY3GLRQD1D4EUPM9Bg3VbH0cIR
	 EKILwARq20Nr+bx24ThF8Zxy9QLVpPsfBFzAIvoINkKYSMBVUxZi7t3TqpS3CQ0TyP
	 yoMj1tT3T27uw3VcvhPbadG6h/E0XOZeTOOkMuQjQB1oF6gaqvinu76Af7agS3Gxf4
	 YpEFZu3x5JZLw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4898F838B3;
	Thu, 10 Dec 2026 01:04:09 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id E929025E
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 01:04:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id DA204838AF
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 01:04:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vIW2IUgsUcgW for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 01:04:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 00ED483896
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 00ED483896
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 01:04:06 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 53D132C822B1;
 Thu, 10 Dec 2026 02:04:04 +0100 (CET)
Message-ID: <96db66f6-9be3-42fe-8c1e-56a8eed4429b@bubu1.eu>
Date: Thu, 10 Dec 2026 02:04:03 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Daniel Lang <dalang@gmx.at>, buildroot@buildroot.org
Cc: Julien Grossholtz <julien.grossholtz@openest.io>,
 Refik Tuzakli <tuzakli.refik@gmail.com>
References: <20250711132237.76597-1-dalang@gmx.at>
Content-Language: en-US
In-Reply-To: <20250711132237.76597-1-dalang@gmx.at>
Subject: Re: [Buildroot] [PATCH] package/paho-mqtt-cpp: bump to version 1.5.3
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

Hi Daniel,

On 7/11/25 15:22, Daniel Lang via buildroot wrote:
> C++17 is required since 1.5.0.
> 
> Signed-off-by: Daniel Lang <dalang@gmx.at>
> ---
I've applied 
https://patchwork.buildroot.org/project/buildroot/patch/20260310134131.418353-2-fancp2007@gmail.com/ 
now, which superseeded this patch. Sorry for the long delay in getting 
back to this.

Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
