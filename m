Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED69A606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 14:04:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=FgdCP9YT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=IfOIS1IK
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CB38880E61;
	Sat, 26 Dec 2026 14:04:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MYhZcb1FBcN1; Sat, 26 Dec 2026 14:04:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org E0F4B80E13
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798293882;
	b=ahcTfQQRcxm0MR1pmFI50YxNoqwpuvYMWa3UtwYd7zJlFWmFfLFOshOWHY8FhGXOB196
	 /VjWr11BhYXJ6xX8INmCCz/IBq2nqDz6OI+EWQTgEHuPXd4vyImL4+nJ91z5WaBKuk6qP
	 v2bKbK4uUmJpoFtTTuSOSeg2kSS9OhZ5qgZle6FtHW6g/1Uoj8OcSJwzdEYiM6RpNcPOR
	 dYLo+btHnOJE0Wsb9iOkOrARHGk88yVmpLdntFvQjhdvuu4+Nn/g4rIjbqZab3mXazkMP
	 PH5wNZ8FXJTRXXK6JpWFvKeJO63VkdheijXhPJmSypq8o1CLly8HcfQ6aQWtfYI6cjg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798293882;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=6NWEXX0wODvRWYNVtw97lNNI9G0ukpowtMqWcd+Rf/E=;
	b=EULXftUQNy/obWHxz3RZMkCi4IvSCGuqokgz+ljmEaqYjmz0RswdrpRtvWUNkjfmRdSJ
	 xU52XbQCVRk5WnlRakS9WGuV7/BEvkUlSJ7m+AemfCFWk57u3kh4G0XmZxbBrXZNkqi+T
	 TycH5Kw56qlimxuwJOdy6pucnLKzoSW+DEOJ9qsg/5WrqYvRepB/TvpeDPksmrlwlFzc/
	 ZKAZPp4+ZYGQZSpBkiCYUNkM+3rz5GFLDzd2ip1xrJfjscRfKgoW7r73+0i5pi7sMVeNa
	 0k/DqcOkm13mjTd6toMQ41ad8BnX6AVFxZluYbe0cehPgv5qhN231jc8ojU3FkcRcQw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798293882;
	bh=6NWEXX0wODvRWYNVtw97lNNI9G0ukpowtMqWcd+Rf/E=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=FgdCP9YTIh79Usp9J6kpiwIokH7ynzFwqIpZbc4GjNmgyz+S5gspZmm1WC1BDWNYE
	 qku1R+nEdIiaCDb/Vtpq5+P86RQPHdUtp0PZf0dodWsjZbi0hgf2FYIPOuHztTJovq
	 nd5oh/8de+usi1emE0LCOfoID70mtmXsVJWvYXSzqzp9zO90IalUF3ZuXv1kmPm1aM
	 JBp/MJSedFN0HHE88sRfbmNWadBHIeSb07ZzE/fKKoI0mSJhwHLLmS85yQ7cx70V+j
	 HHTutrz7pAts8RnX0qKt5ptnoemk0ekPmco8zrtiKa6nXUtx1YjxGGYCQKxF8kPQMh
	 G601iUsvFblgg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E0F4B80E13;
	Sat, 26 Dec 2026 14:04:41 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 05D681A6
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:04:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 02582400BD
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:04:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KheUltVdr2v1 for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 14:04:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 16BAE40082
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=IfOIS1IK
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 16BAE40082
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:04:34 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hSNpx7VrWct6mhSNsxIJ90; Sat, 26 Dec 2026 15:04:32 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798293872; bh=pMGRVv8PWcUWJNBN2J+IUfD6JesScXn7Ve0hshN9oVk=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=IfOIS1IKqOm8qC5HnlQxoiDdd/HppFp4J1F615N03ASYHQkItDg/8GHcn6GhbhFds
 c5j2Y/v2N22WiUCpiox9QcaPqS2E0BRwsNvmZVeA7/s7e7VABIuVTX4DSzHy2FxBOl
 5puk23bwjYgQm/cZgwa+7n6n7pJDIhB+qqcu8RKLaWxLXWJz1zyPy21ZRdUZoWRPnH
 cDJxtsObGtu4juDYH9qJJADdY1gxq51bUjzYfbsG0Au6EDpGZYLF1VSNbQ9z0zAAdc
 t/ERrGqCVWK3GXVgaOooS2K/v4YfRwVw8NLplKGlGSbDbkUo8ufk95C7gdgjbOhuRr
 UkMnFMumXGWXQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Waldemar Brodkorb <wbx@openadk.org>
Cc: buildroot@buildroot.org
In-Reply-To: <au633l1ukAk4oeRs@waldemar-brodkorb.de>
References: <au633l1ukAk4oeRs@waldemar-brodkorb.de>
Message-ID: <179829387263.2885404.13234875150996759651@benettiengineering.com>
Date: Sat, 26 Dec 2026 15:04:32 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfARtAAQiwFYyowtuZ6Nb+SS3ssyiVOwZDm35P35oKBcd5WEK99MuU5ujYgJQF1XeW6XXGAGQf+1MxNVhK5nFWNFK5LsrFgjgu7T/vTu0vEbq7uDcSOWj
 u1NUa4sRCZchyQKOJybvYc1yuVNBIQ/kyuuUeB/7ysEJPXaiOVYL87ynrfYDo6k0K6/LvuXtiCf0QQWmDQNZRWWzD6hsOsDh8I6mtVNgzzZfmhWj0SdtXL90
 hKodoovxHgl8LQOwx++bx0pE7bZvnqvUqxf6YbWflWQ=
Subject: Re: [Buildroot] [PATCH] package/chawan: disable for MIPS64 n32 ABI
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Waldemar,

> +	depends on !BR2_MIPS_NABI32

I tried three little-endian configurations. On master I could
select chawan for n32. With the patch the architecture guard is
false for n32 and I can still select chawan for n64 and o32.

I'd make the reason explicit in the log

    For the n32 ABI, Buildroot passes mips64el to Nim while the C
    compiler uses 32-bit pointers. This trips the pointer size
    assertion in nimbase.h.

I checked the selection and CPU mapping, without building Nim.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
