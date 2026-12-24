Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB7C1606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 10:59:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=lYeWwR+W
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 982EE811A4;
	Thu, 24 Dec 2026 10:59:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Di7pdJBGaKEg; Thu, 24 Dec 2026 10:59:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org C632281174
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798109940;
	b=EP23nGLHD41LLxLU+eY3VrNB29uss9zviNJS0ewgfIr/INzK/RrVQ8zipoqmv3o9kDv8
	 VW5J78R9slULD+AeiApSWvRN0x0olVkQ9ze4X/heMnYSupVNl13WXA4/As4kubrJrX+Uh
	 45sbVHONX3anuYGOeaNcWN3recCOn76Fe9DQD/ZtAatUAEu1u9gvYXoHUs1EQdoXzNI5c
	 yGX5FRw7bO6EiORzRhCiLVGCjxAodmWxzsNREpw8ZY9keqjjI2RXJnPMORcOd8N/U9YrA
	 77dluXuts1isOfDZAbvlcXr6DGAtt+0kcgtUEeF/RZHNzxjuNzaHI2OfPV4D7HNbsaA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798109940;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=HghJPYCdBYV3AkiVS8Xwg9sB/aG/fXLUQ5Xs41LwBtI=;
	b=H6Ps7tNC7zSI1hEoXaZo47SOuPGX2zq2tBocjsz8F+jAUHWtlhz3sC4e3W0ieu8LYcwh
	 119LDR/CxEb9AiCmTwjsu+dvd6APWfKpxRh0dLnv4GgFvh/vF2cF5t3EOnJL7BUmgK0Fl
	 hKjET5W7/AVgvmoFx/ohhs/eSLB45FQy035EzqEuRIIt+uF6aBJnLCaFLW8arv3t2VlWE
	 ORmr0/y/HHM++gtUa42KBNrKOTVLrwvXPrhpdaBsByo3ODWFJ3xuQAMTd9t6k0oXNp72c
	 ZdEXTTON7YylGGyzOY8Jsr9BTwh/607yr/Kp+M0KLqOvAVCzKOeziFoGBASSG/pJ3ow==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798109940;
	bh=HghJPYCdBYV3AkiVS8Xwg9sB/aG/fXLUQ5Xs41LwBtI=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=lYeWwR+W2W2qnSbgijLMsUyjXD3bczjtV53ZzTlg9JhOxfOmYE9fVnHr5VnOdSFwa
	 quU9q98Eci4cSqTioY+fdwLdu062qyvfIos6mZX8KKwhPkMyr+wjnoV7w/nlg3qTV9
	 y2iXxYmFT/QvFFa9jg3HloegKqAtHV463Q/Zd9kVBGx9uoH4bda4or2R0TihOlsXye
	 6hDg/Y+WZAwmIxOJ4Jsy5Sbc0kZtfQNTnKmYAcMBmZfk4GAv1mRLCFHz1rOGjC2CRv
	 5u9ivqWbfEtxaPooAV9wg8Ro8VB37s2b4PxhrBVyMoJ7IBC+MnxHaFRkis8pOh7yNN
	 YLbyRuTzYRSIg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C632281174;
	Thu, 24 Dec 2026 10:59:00 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 5257DD3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:58:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 37F08405B8
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:58:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id s7vi035g5oRC for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 10:58:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 31B3C4008B
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::435; helo=mail-wr1-x435.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wr1-x435.google.com (mail-wr1-x435.google.com
 [IPv6:2a00:1450:4864:20::435])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 31B3C4008B
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:58:56 +0000 (UTC)
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-4f152bd44b5so210673f8f.1
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 02:58:56 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798109935; x=1798714735;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=caxxyvFL1LVlwHafumarlaqR5eIV0rXsC2Jjh6t8qxI=;
 b=agO34XFG1+bcZuEpRQvEoZEHnT/rSif8Em5w0odL2bj9sgbvPX2w17ikXtsz88pLE5
 mnEdqH3gUJdYA4YqdoxQ5i9GD3mPGoVgNdRazqjKHSjdrREP3fFa0eBhCmvAorLU7Ts6
 3jUPxbuzfe7cQAihFmw5x1w6fsokzzUuF6al1MXvuOqjjVjSniPsYCJ+E6Aujrd8ssA3
 Z63h15b6hgd/eHHQKILNlenZ0jOJ2/pc69kIPXFuds8TLTz40CJT9aVD0v5ZcgMbzAwa
 gzcAEDxUW/34M8V5L5eg7ZSmQeC4QavaH8JrFOrWGivIvzGeiTchmt2LBTKm50C6pdeb
 8xKQ==
X-Gm-Message-State: AB4q+uEelTpeMw3CCCw7BsN8quIZgx30PqpDoLyWLPw5uFhVhn0Da6Jd
 Gh7sLl4zkB4L4I4b/0XzTABdFNZoy5SK8NaS64qdLG85375rLetnQjs6HdULXqPQ9FfzJanEn12
 i5GDTHFw=
X-Gm-Gg: AZFdTZfGSovsMEYqMYZ69DWS9jcITLDyEX7+fTW5B9SMU/wmtzAzvcAUU3hKrWBwF6t
 ZeDMjDur1W8YUBcnwXMvfbdQdXRPAfSuYPlC1hAEMe78/HbABqLjZnHkxzzeXBI//Fskwo5wsVg
 aagusXbAKKkoRXO3E82t+ZVVVOYIe1Ye1yu6NSldLTbgegIRAqolobnk7MN8TKgTbcjgN4Sg/ty
 o/eDRCOf34hE8V2N5wB03z4M8qC2TSAZh6zAss3IY45c5JHJj4GskqlA1RfitfPBb49MFPU+Jkf
 PJhA+qkLLa9AfOq9uRH4GYNp4o7mIctD1Aaxl+kXK8s3QezU8Ih+8F1v+trncW9xFuO/uTaBh1o
 Oblh0S3/xYHofTO3Ek9wmA1Npgb6WtzrfG+KFcpYXKNj39s3u9EI93Nt5XKFlxab4YiMBGz01QQ
 75u1e9TaDPAiDBxsMpPnbeiNBEUTctjMAYi+JohAecsvGo+fv6EMZyVy17AyUZTppjp08BPsvV/
 WTNZ1i7kQovbGo0kk02OfObD1qduzzQm00hMXfQMmSkf4K/CnEijj29UJCZB3os+epVbmltg17W
 nCDRHSfj2bz0QCv6sThNz293V/9bW1ysUpd7yHH+Z6ml2ci2q4gL
X-Received: by 2002:a05:6000:144e:b0:4ec:a2b6:3615 with SMTP id
 ffacd0b85a97d-4f00e1e1c3emr13107484f8f.54.1798109934866; 
 Thu, 24 Dec 2026 02:58:54 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef02241455sm36546794f8f.23.2026.12.24.02.58.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 02:58:54 -0800 (PST)
To: buildroot@buildroot.org,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Thu, 24 Dec 2026 11:58:52 +0100
Message-ID: <20261224105853.688865-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261217141146.3481299-1-giulio.benetti@benettiengineering.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/vim: bump to version 9.2.1536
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
> No security advisories were published between 9.2.1509 and 9.2.1536:
> https://github.com/vim/vim/security/advisories
> 
> Assisted-by: Claude Fable 5.2
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Applied to 2025.02.x, 2026.11.x. Thanks

> ---
>  package/vim/vim.hash | 2 +-
>  package/vim/vim.mk   | 2 +-
>  2 files changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/package/vim/vim.hash b/package/vim/vim.hash
> index e7f6d47bee..8f5059dc2b 100644
> --- a/package/vim/vim.hash
> +++ b/package/vim/vim.hash
> @@ -1,5 +1,5 @@
>  # Locally computed
>  
> -sha256  3d5052e8e02e106a7a707509d0028cd163832f19cf1cb3ed61de28b22ce80338  vim-9.2.1509.tar.gz
> +sha256  09da98db231b37235f0f87c275d6dab18912c681e96848c56564374eb56ca6b0  vim-9.2.1536.tar.gz
>  sha256  0b3f1f330cb1b179bb17c7c687d4cec601e0aa3462bc7f890ad4c3888d37d720  LICENSE
>  sha256  1e9afcb6b83c11af081b6ff7873861895819c7bacfc8d2ea53972a532c622868  README.txt
> diff --git a/package/vim/vim.mk b/package/vim/vim.mk
> index a41ea97ea4..17d6b4d5a1 100644
> --- a/package/vim/vim.mk
> +++ b/package/vim/vim.mk
> @@ -4,7 +4,7 @@
>  #
>  ################################################################################
>  
> -VIM_VERSION = 9.2.1509
> +VIM_VERSION = 9.2.1536
>  VIM_SITE = $(call github,vim,vim,v$(VIM_VERSION))
>  VIM_DEPENDENCIES = ncurses $(TARGET_NLS_DEPENDENCIES)
>  VIM_SUBDIR = src
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
