Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72319606A322
	for <buildroot@archiver.kernel.org>; Fri,  4 Dec 2026 13:02:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=EcjCE+3g
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 43FCB40E95;
	Fri,  4 Dec 2026 13:02:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id N4Si5pUIi8h3; Fri,  4 Dec 2026 13:02:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 676BB40E97
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796389345;
	b=ofIcgcwLLAjgxt9Z4Jio/oXKCjANbx493RlHgPH166b8pD7RApV2QxDWxBmC0ToBjpRr
	 dqvRMRT6n0Re7+LxsrDN11d3LMxSFjlfTBgFkLBdzWMMIy/nnSd0kUWXAier2kDGvz53/
	 YbrVEGb8C0EwR9McDn8S8KVHg5XtYtjQ6URaMY6lkwhNXctk653bCLIdsjcJal6CtjDSj
	 LOzTisC+Psp8iN8LqpcoRft5Tw3vdNe1DFoJizl84t2HmYyLSBOmLBPCDEuUS6A0lR9q7
	 jt35KGh+ixZcCRCdg41PQBLB2aaKK5zIZvBA3YKR5T2cVkjkakPkdTNlQFMsj3YXTLg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796389345;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=2TYpvEjeOE4gaMFwYbQy0DCJfBGIKNfzhuX2ervjYUE=;
	b=XI6EbV2x1JeO3Sw0KBUvFi0eYlJbSo05F7c0QOit8TBRROwIHT96M4gEeQDLN/L0bLVa
	 nRf3/ejvEogbz4+DIF35wO27BW8olXqWGHdnSEw7iUu51NJd3gIV5X2FNzik6IFwqcXe4
	 hQjDjUjaMayuJ8QT2+CKQGQfq2jtviIIJeJd3l7Tg1u62EmUGAxzuZRGaeHamrOSeRjIO
	 XNNinCjXr576Y/VAcH7IpiI0MEPAaEo8yjELpX7ohdUalHjk+g/YYbsL1aHlVwLPt3uuQ
	 JgTlqRXISLTvAgkvXWWmWgrt63PBOKj3qBXLd+UlHqzb2t7Xo6n0lHpfVxD+X4eZCsw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796389345;
	bh=2TYpvEjeOE4gaMFwYbQy0DCJfBGIKNfzhuX2ervjYUE=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=EcjCE+3geKd1/jFFc91V1GiXPjVWn98Az4V1U7+4v/i1T1XCVn8S7YHUEquvlwmYi
	 HDEFd+JXk/RBRBTKcV2sE5FoU5XZVhFRXyrRI+sMHVNeE3SoC21FmZSVc2hbheUeWs
	 jh9lzEVqTuG61uWoYaey28aMQeTLeXhqVBsTT53gj7k1xo1nlcuOVtMmu0TjBeFc9e
	 zbFz5dV0e0zNepQlp4wQ+7ER5DQWUcfmpxcK8xU1oPYHIgsfwVrzHjR/PbbXJBuYRr
	 EuueitPOQ6+DDC1qAZCxS6sR3pctGzDt9Z3XdoKzcxBG3I+30rynY71Gp7wR2VeE8M
	 b2QTzaBYEg58w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 676BB40E97;
	Fri,  4 Dec 2026 13:02:25 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id DAC89E0
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:02:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id CCCB940EA0
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:02:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QuUGyWDn18Qa for <buildroot@buildroot.org>;
 Fri,  4 Dec 2026 13:02:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0480040E3C
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::330; helo=mail-wm1-x330.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wm1-x330.google.com (mail-wm1-x330.google.com
 [IPv6:2a00:1450:4864:20::330])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0480040E3C
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:02:22 +0000 (UTC)
Received: by mail-wm1-x330.google.com with SMTP id
 5b1f17b1804b1-4bb70074ab2so5800805e9.0
 for <buildroot@buildroot.org>; Fri, 04 Dec 2026 05:02:22 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796389341; x=1796994141;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=L5VWYBjJo4dxxfKTto5DSXNfYP6TqqsSZIQN9Fy//zc=;
 b=ZJ42EqbgNxtDr7UzEPK9TLFV92aZxZvKhE4ZO+lmEKuj1jGsZzpVge3Rtlf24dd7V5
 RJAlQsl2Xi3IEu30Qv66e/gJIKlNFH3+J2mfO89b+SzJHzTa4MxYYqY16SfpozuwY4j9
 yIWkz6dLEXiHCLnxHImODxAOe0pMPqNa4LvkY477Z4lG9htvs7SqjyFPLAiSXOajGVl7
 AsrlCsQ+qwtpjrnOAJ3oTgteYi4cI/NJFNYFzoJvJJy4FP7IXDvlYv0ry0X6l4NysnJf
 ZXH+XdY4a0ZBBBGoAy7CtE/VLo9rUKzxaYQVE/LoqrSyWXiQpjrZBNk9q/VXObEUXyXb
 Gi5Q==
X-Gm-Message-State: APuU4Z//kqUv/6SPmVkUf1wF4n0fWTtdg6ao+LLzTxsuGClwqfeqTQjm
 jon1HAsoUDLn0pBJJKYBAfcgSpFo2fW0o9p3hlMqFOu0hA8aznXZgzKiw3+Z2eS1XewuIVuBz5h
 ++ou0/lg=
X-Gm-Gg: AZFdTZfYSUhLFaJOZPJmn1OY+KV2dpEzqk7vN2dRHSuvJr5L5HxHy4ulTo6K3oCf4nr
 KsHEVCYjrk8tTpFBZvLHjv0iG6zL1JRWCCj8ynfG7QjquU3CxJXU4NpjcRVQ0aKThNvKVqR3+fw
 U7OKCEq6PpZa3lrJHEgwk6tcNwcf/H0PD1HMPDu/skZDgTd/1eI3mJ9TOhPptm2VigEmlQDnV2Z
 kAXUb50BxjO+bvWMp9cXx+kOw8ZEdv/cXEvVhUOpP5HkBOQwGnt+KY41MUnVA8GZZiyYGrkSzl+
 hcVoYC5oVlMSP5kW6RPZtmGWE3/wmV/0tRAoR0vAuds1zc3c/hyYQ69aLbwFphHxkpJ+LOR8M/6
 pGn4QCjLmJXFpJd7vkfsuJ4OyUw+10ReGcadFznbRdB94SLqy+8CIgoRSrXljGuYidTOU5q+IbX
 UxW9INJ2PldVhacUTgE5vIVRcuWbIccrouGfBbRwD9jjFGHUe9LWuoMe7Qn/U/pDdsjai7vt6J1
 JFnkSAZH5ObmXVrzb+GbczTSLkfYzbjX7j8X9ksMX59o3r1+DdtkjNe8PrDkBRZc0jecVLDmFYK
 R48jOK21qUDerWLwzZ5Vy35Iz6ca32I=
X-Received: by 2002:a05:600c:2289:b0:4bb:e25c:ea10 with SMTP id
 5b1f17b1804b1-4bbeb8f6cf9mr25572225e9.32.1796389338828; 
 Fri, 04 Dec 2026 05:02:18 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea2d6aa8sm44080075e9.15.2026.12.04.05.02.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 05:02:18 -0800 (PST)
To: buildroot@buildroot.org, Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Fri,  4 Dec 2026 14:02:15 +0100
Message-ID: <20261204130217.1525692-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261121171754.3354509-1-angelo.compagnucci@gmail.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] DEVELOPERS: update e-mail for Nicolas
 Carrier
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: =?utf-8?q?Rapha=C3=ABl_M=C3=A9lotte_via_buildroot?=
 <buildroot@buildroot.org>
Reply-To: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In reply of:
> nicolas.carrier@orolia.com is rejected by the mail server:
> 
>   550 5.4.1 Recipient address rejected: Access denied
> 
> Use carrier.nicolas0@gmail.com instead, the address of his commits
> such as aacca7f0639b ("package/pkg-generic.mk: local and override
> support in legal-info").
> 
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>

Applied to 2025.02.x, 2026.08.x. Thanks

> ---
>  DEVELOPERS | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/DEVELOPERS b/DEVELOPERS
> index 1d2960f9b3..1cfa212f15 100644
> --- a/DEVELOPERS
> +++ b/DEVELOPERS
> @@ -2581,7 +2581,7 @@ F:	toolchain/toolchain-bare-metal-buildroot/
>  N:	Nicola Di Lieto <nicola.dilieto@gmail.com>
>  F:	package/uacme/
>  
> -N:	Nicolas Carrier <nicolas.carrier@orolia.com>
> +N:	Nicolas Carrier <carrier.nicolas0@gmail.com>
>  F:	package/bmap-tools/
>  F:	package/composer/
>  F:	package/libdbi/
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
