Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DEA3606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 10:58:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=cama+Ytl
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C612D40BF1;
	Thu, 24 Dec 2026 10:58:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qYajqKvv90MY; Thu, 24 Dec 2026 10:58:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org ED88A402FD
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798109889;
	b=YeuV5vlK1fXAy8fClCq9POciTkZ1e1GP+CQ6fFG/pj6ZI58mVlzf3T82l9BiyNTh9Gbx
	 7GF6ammiYydx8NBcV8y2eTRK498023YrZIs8+0L3lL/IVKMVE4Y9hI3+iQxNUC463HHNy
	 G874A3/awARkqA4ti079yvYPNOvTGNf6QYjPmvijZl4HnY604brl0ZKj2GqBX+MBhfSIm
	 ldBsFBqo+yvaH2pn5CsxU1N6XgPlGS6UdW05aiqJlHc7cvi1rw++B+ohmpNIt0rQ5Za1L
	 p6j/L38cJmTfvKTFDQBEuV/xby04yS0KeZYz0UVDn1KrwlW57FvASezmXk2DAg6wprw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798109889;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=O4f2REqyBb/vyHg4euldor46P9p+iI9VbgRCNdzOPNY=;
	b=HSUII0v1eX301BseDurxpilmMhcfhL+R+ihQiQ0baHj+oxgZQuvLN2lmS6S4PZpHleTc
	 QrICQFOfefAx5oK0prFDYvTDGGGG0biW+yjkr2CRPtUhtz1zaBpFh0fvI7KSvFW6Tbllq
	 Na9I80zyo3iaY5aM6WWwSMxTwg1m14tbuj74K/oclyOA77P6bNLRKT9HDsUxHpH3T/gBT
	 kjOA/C3SL8PX1dYleKG4lifhtGJWsjGphk5qjkHw8+QWt+XVc4bBKIak1G7XYmxfdxDHM
	 Uuv0ud1VoVksMLDMy31zHmtNSCzZs6rOPykpd4n3T3RVME3Hxi6VAt3xviJllCo4uUw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798109889;
	bh=O4f2REqyBb/vyHg4euldor46P9p+iI9VbgRCNdzOPNY=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=cama+YtlittMGspyXK0PX+349DGH68DHTv9Td64ZpaspOdLZTpSmhBM2D8wkRvu97
	 2L57cLbhTOORsDXnwqfsKQwAaycAiKcVtMCBp824ZBFL4ANSq/vpE8oEcKO1HUGdhx
	 FCFdooJK+FxHcCHQRlWN8lVzFIOFoKaPvKJKyM7jmib/m7Vjwg0nmIlR7I1Fpv/8do
	 0rtPfQs5I/CLGwsDbPpsJopboesKLs3TisyZ+1iScM4Wi7k2wXM1wKEkoUyJou4CJa
	 M7KiOhVyG5FuA9obiUlukPxLDvjt4T1hWaA+LYz6h5XI9P4KfegOna7z59DEHtsFhe
	 7l0QeMzz62VXQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id ED88A402FD;
	Thu, 24 Dec 2026 10:58:08 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id AD751D3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:58:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 936CD40CA5
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:58:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fQ6ps9g9GdUI for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 10:58:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 75BF240C9C
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::331; helo=mail-wm1-x331.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wm1-x331.google.com (mail-wm1-x331.google.com
 [IPv6:2a00:1450:4864:20::331])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 75BF240C9C
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:58:04 +0000 (UTC)
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-4bdd1aca78bso17096205e9.3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 02:58:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798109882; x=1798714682;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=CgjQpO3aLZLlNZQWYyPI3BtPtnTRNs+QN8tJcVKiZUg=;
 b=WZMiqqGUeDuLcWciriyrz69nmglvFBFVdkkiE2PRsatuTRCm/eIpJnZgx5qJsa9ZH9
 UrdsBjAEoWlyfcGun9sfm5aRm5hGzitDugKjumUOl9QoiLkPLFHsO/C3uZhHXrMMpj7e
 1L9R6N4s2WCwc7cgmRWbLZ+uVpf1cDMJj94Gu79DbG0QueSYOAqOkmmaQFufVNzVSvor
 wBcOY8jQedJTVZXlwjn5f5aVew5OM4xeGtWI5rUrjXYwWHBRlNgnWEdCfrSZOXuG1DFF
 UWjc43vVV6gTrDwqEGykdH4azzpgi0s2sfpAlW/9loBGLFv/+/rt8r/vwX6rew6ad9g2
 DtDA==
X-Gm-Message-State: AB4q+uGWh9fb7mERuaWmncxiG/C0kqIY+9AMfS7/Hed86kHTE2n49b2L
 kubvgcxj93pTBY2aJtgTSNzSR6zzNcO8hNx3GbeZsDlZyvslJtXOvA97M1HHOhJagC/M6vjMeJM
 r0fg+ghM=
X-Gm-Gg: AZFdTZeEqfLJlr7esAAMcpow9FyOLzbf0xazLV7DhhKhHmZAIEY2jODfZsWDj9DSlvE
 C3LZfSak5loVP+5+rlweHvDpdAGJfUWVspWCJD7AAZi9LzlnOlUE/nQgirV/jai5UUdnVSknCdD
 fPKmy86hRAB+FMh69cXYP2Y5ksNhKrQC+CPBQVn7YFbdnxjYxazunwWD7mmZxwws2vL3+2l/UiJ
 91tsqGynKUcMiZJMTcTrG2He+LJpb9aJAqh1iNrc7iP45fIQiQ1vuLHCyV4lRJHwTMtkZVfRexi
 FmbbgrRiE2zijABEo8e1ntUlzWe7hvBG2ZCKEFJJ/9yCgIwmZT4r+WQ95FpQYPRBxK2SqMxRuAy
 4W4+7f/c7psrDg8+de1Pz53gJkS3Y1lmMzUNijvFm/MIpgGS5m6pla3Ss61dt8d23uhPCh8QXT0
 ZT3SUhzJxReXamp6revslf6kwyHDjO05m06qHsWFwML08IaQNZIeFSamhdEw5Gm8fjTlwzeaFjE
 Gcu/JgUyYSoOTjc0VStxw3VCZ8G6F7pLLmgOil/HH2EtCrIof6sW3CXuIuqDXgg3+SgQpgWYDBD
 9TxHNH6CtRZiQGSsIo2OmEj9QQq2AFo5AQ3YHBH/2ACyzvoeFiiw
X-Received: by 2002:a05:600c:8b84:b0:4bd:d20f:7999 with SMTP id
 5b1f17b1804b1-4bdd20f7cf6mr121542215e9.4.1798109882349; 
 Thu, 24 Dec 2026 02:58:02 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf2a0125d5sm25754615e9.0.2026.12.24.02.58.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 02:58:01 -0800 (PST)
To: buildroot@buildroot.org,
	Michael Nosthoff <buildroot@heine.tech>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Thu, 24 Dec 2026 11:57:38 +0100
Message-ID: <20261224105741.686626-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20260204123024.1942659-2-buildroot@heine.tech>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/uhd: drop dependency on Boost.System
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In reply of:
> When bumping to 4.9.0.1 in 7dd31d302133dd8fc5d6f44a42209fdb3573c51f
> it was missed that uhd dropped the dependency on the
> Boost.System stub library.
> 
> See https://github.com/EttusResearch/uhd/commit/d8ae7867ab452eaecc28f06dcafae83f941be579
> 
> Signed-off-by: Michael Nosthoff <buildroot@heine.tech>

Applied to 2026.11.x. Thanks

> ---
>  package/uhd/Config.in | 1 -
>  1 file changed, 1 deletion(-)
> 
> diff --git a/package/uhd/Config.in b/package/uhd/Config.in
> index 58bf91c1df..4eb5ae3e8f 100644
> --- a/package/uhd/Config.in
> +++ b/package/uhd/Config.in
> @@ -26,7 +26,6 @@ config BR2_PACKAGE_UHD
>  	select BR2_PACKAGE_BOOST_MATH
>  	select BR2_PACKAGE_BOOST_PROGRAM_OPTIONS
>  	select BR2_PACKAGE_BOOST_SERIALIZATION
> -	select BR2_PACKAGE_BOOST_SYSTEM
>  	select BR2_PACKAGE_BOOST_THREAD
>  	help
>  	  Universal Software Radio Peripheral (USRP) Hardware Driver
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
