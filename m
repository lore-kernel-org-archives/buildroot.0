Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A92CD606A322
	for <buildroot@archiver.kernel.org>; Fri,  4 Dec 2026 13:02:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=JxmDqxpN
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 885BB40E3C;
	Fri,  4 Dec 2026 13:02:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id waxOWEtyEp6G; Fri,  4 Dec 2026 13:02:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8116440E8F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796389354;
	b=tFruvr3PqtxkPpvO41xJvBfJi4aWWFebE2bnLG0wRY0DtYbq1avUnKXIsfJp6p2TPYB4
	 TIR+wTXcBV4loTuMMWP2IB6OfN4MZKiAdyVn1dHQYnzqXq+8T7LBOOZ3IE1JNWL+a7J7k
	 iom0WzAYY17kV+rzhMrNZ6Nx8BL5y/0YkPg69ICyeAhO7bIFf4KRoJXEr2YaUN+Lw/Lp1
	 3WzShYdpY4IriGX6I9/jsN+WOF9MZ+jLs4HT4U7SGEa36zgSLUQ0u+jzB3KmuzdOexVE+
	 uJHvN3YSqj2+dji3Oh2leSdiqk/DO/f9rrObOf9xtrgyl4MoJiYaylR4xaioAxABxRA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796389354;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=gp+1WSCWN6qQhUwZtCjOLU9iBkG59AuxMSWsgU9BRk4=;
	b=tX4Tk3PR9iMkDdPH8ta0cKcXmptYgVgDOcL+UuXGsQiOzkxsiQERHTfLcOV2UCmiSHGl
	 rX+kAJVIpbmHXXY4bd3fOeHRHJIHLni9MzVfXfZVjXK0hMrc9iNRQGaTpagxlz3GuMI3H
	 2zL4qUmx8OQoe22W6RzNBxXpnhfAZeEepOAhmzGAjXE91e9JtydcfMzkPhyhpxY+o5JwO
	 EjHIihsLTqik0D081dJeDCYyk/q0u5GNTRAGwDaB1nx+Pc8Ipj0RVfxYu88e2ayvUQ8jb
	 H6dw+f5jUpaxi5lzshj4ZMnJVcdiAWwrZgw+J/l0XsALkI5nTICzoU6PRelQaIfS2pg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796389354;
	bh=gp+1WSCWN6qQhUwZtCjOLU9iBkG59AuxMSWsgU9BRk4=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=JxmDqxpNTz21oDw4iLzk4sdRQMGj9FkOTwz1z4svmqpQ29N7l5BaGXXtlmQHwqJIg
	 cpWi9xooi6Sjy4LALNKy6medVS42t7WPc5laQHMrwqDzH7jIHR4l2cD0qWz6He61c5
	 TJ0Bt8kjpwIG5dXJDeIzoOURJNxyR4LWbV/LtJBws7WzdIRj67w2T83y2GFfoD1uxT
	 KzlZRDsAI1IWzuWQ3LwJa1MHAlIA3KrPdPe/0Z3uuujYk4KqmPugJBEOXzIC+tCsax
	 wqNZb9meH4pjD1iZf5ZdCP7avFwyObHWnBPt2r+I/EkHMdAfwwzV62+UWEemsryykh
	 v8IXpik1lVsEw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8116440E8F;
	Fri,  4 Dec 2026 13:02:34 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 9413DE0
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:02:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 7A33061BBC
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:02:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MRvoBNvuPv2o for <buildroot@buildroot.org>;
 Fri,  4 Dec 2026 13:02:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5559C61B68
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32b; helo=mail-wm1-x32b.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wm1-x32b.google.com (mail-wm1-x32b.google.com
 [IPv6:2a00:1450:4864:20::32b])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5559C61B68
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:02:30 +0000 (UTC)
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-4ba013938d7so7818245e9.2
 for <buildroot@buildroot.org>; Fri, 04 Dec 2026 05:02:30 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796389349; x=1796994149;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=wOGbTXbRVODb/VFp4J8+xq6zaheQKmixgQGNCR8qqYs=;
 b=WTa3cIkTqMnDnGou9jgZX31xB+aB80EvmF9KeqUusmzTnN4ls0by73Y6UZ/FJqaLcG
 YA7f/TnprvCh0a4oN/qRIbSH6LZ6umc21aNoiRfqXj2jPYClYSeDF+91PekUjAl3Vdqm
 3nlSjRWV9bpotuNObPyFVid5cCeiZm739Rv+244sWGG8Zjcdw3dZCIMtviad/yO3FRww
 RqjLym/JIGKoZB8CtWKHhdORlNW9gHKe76iimf82hV4ohyn7kf9l1sihVmppUqACVMwU
 6eEPIdREzqeK5quo9BxNdE4s5t/3xqNxgYfYfg53VbRVCkYHtmBRnB1vcUxeNayVtXNj
 iQOQ==
X-Gm-Message-State: APuU4Z/M9y4NwYUlUAsXbPgSswf+WM20LnwTiPWgJHuMLJp4c+/xZ15t
 1QCB0FTKz7nfK+vzVDh/YJz4J/JRN4oWz9luDgo9dp6m0mqHEm6uqWYd6ANBpdgX529jKMHpdc5
 9VaxhWgY=
X-Gm-Gg: AZFdTZdLjaWEUSlxcS7OaUXChmdteMNLRu8Nxyoc3F7e07vHAiNWn//hHA1FZQiT50M
 wdrgtQZcFvYqAIvoGgLFKjuMfzVwbhBwh/LhUnJ+sMe2mneZ752s5VmzSA0XBa1QLTVsCzigvMU
 hHb2/9NvwgBkkJ44BuoMQ4cpmsJPZ8j2qX1ZzJWbTxT1NeSD35PeByx/DCa/qwlnwXffkVL/j4w
 lppVb0be4N7OUNB67xaZqnu9PYM2ESSwWoq7ktYohOambAH/Y8fTf3wqeqcg3i+Puil+1KVbyzg
 qtKMnLdh/B0T5nHjnI+qe6SMbD8uGL9FggldOwqxP9uUKOSk1ec4g45fUMgU2HdXQrz0BBjnsnM
 b6krszyoaiAl6u48rCV6/H2FUKzfw12HwaaOmd9ocNF5OHeC+O2dK1zEf2yF9Nrbt5BoAkenHGY
 jAtLx4ds2VzVuo2AlLhs9qo9ZLwJ+hpHofcUhEy3Jo2Jh0yrVLM3I10G/E70/mKSd8DaWlARBb4
 tlKrZ7DkhjKiLsxmmLgK6ro7VwhlJhbGTGiMQT/a0xhGRhzt/0shyg6TaIvxMpNYEaCFCwDZjVo
 AOooSTyBitiH2cRbugCrL7iE6SGQEc4=
X-Received: by 2002:a05:600c:4703:b0:4a2:8c5:5e5 with SMTP id
 5b1f17b1804b1-4bbeb8bf3efmr40416905e9.7.1796389348971; 
 Fri, 04 Dec 2026 05:02:28 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1724ad151sm5200804f8f.15.2026.12.04.05.02.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 05:02:28 -0800 (PST)
To: buildroot@buildroot.org,
	Bernd Kuhls <bernd@kuhls.net>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Fri,  4 Dec 2026 14:02:26 +0100
Message-ID: <20261204130227.1525792-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261123215318.3796094-1-bernd@kuhls.net>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 1/1] package/expat: security bump version to
 2.11.0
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
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In reply of:
> https://github.com/libexpat/libexpat/blob/R_2_11_0/expat/Changes
> https://blog.hartwork.org/posts/expat-2-11-0-released/
> 
> Fixes CVE-2026-124317, CVE-2026-128241 & CVE-2026-134703.
> 
> Signed-off-by: Bernd Kuhls <bernd@kuhls.net>

Applied to 2025.02.x, 2026.08.x. Thanks

> ---
> Gitlab pipelines passed:
> https://gitlab.com/bkuhls/buildroot/-/commits/4963db600cf8667c318b44b2bea7ca05b09e83b2
> 
>  package/expat/expat.hash | 4 ++--
>  package/expat/expat.mk   | 2 +-
>  2 files changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/package/expat/expat.hash b/package/expat/expat.hash
> index e8939fd38a..af431dadf8 100644
> --- a/package/expat/expat.hash
> +++ b/package/expat/expat.hash
> @@ -1,4 +1,4 @@
> -# From https://github.com/libexpat/libexpat/releases/tag/R_2_10_0
> -sha256  c624ba2998fc65df1163a49641ff3f9ab73138b11641d92c86bee0fb01b1bc7f  expat-2.10.0.tar.xz
> +# From https://github.com/libexpat/libexpat/releases/tag/R_2_11_0
> +sha256  61e7614b602201c28a189dafee78f5bceaee192bbde46a930752ff09cf5542fa  expat-2.11.0.tar.xz
>  # Locally calculated
>  sha256  31b15de82aa19a845156169a17a5488bf597e561b2c318d159ed583139b25e87  COPYING
> diff --git a/package/expat/expat.mk b/package/expat/expat.mk
> index 23a635e5d4..92f5d96473 100644
> --- a/package/expat/expat.mk
> +++ b/package/expat/expat.mk
> @@ -4,7 +4,7 @@
>  #
>  ################################################################################
>  
> -EXPAT_VERSION = 2.10.0
> +EXPAT_VERSION = 2.11.0
>  EXPAT_SITE = https://github.com/libexpat/libexpat/releases/download/R_$(subst .,_,$(EXPAT_VERSION))
>  EXPAT_SOURCE = expat-$(EXPAT_VERSION).tar.xz
>  EXPAT_INSTALL_STAGING = YES
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
