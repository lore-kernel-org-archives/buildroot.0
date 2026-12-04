Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C3A8606A32C
	for <buildroot@archiver.kernel.org>; Fri,  4 Dec 2026 13:03:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Jl0qT1Qz
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DCAD961C5F;
	Fri,  4 Dec 2026 13:03:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xI8EOodUhE_K; Fri,  4 Dec 2026 13:03:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DD54A61BF1
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796389400;
	b=kP/9lpCEpbe1erjiBvGHCzLDAWamawo29sJfkpN3toqnI+0VIpASAzpryKIbHVHNjK4t
	 3fvKlT+GOF8JSV4GuRQWD55z9KKt0lpbdJKNFu3S4oEtEMx4oojlEPnbZFQyMCWWQzOIE
	 cga2bdJGWPb+75KaPqAoHbIREl1mZIN3rJXi72odI1Y8qMzN85wRTJDzzCvNPTw8iT27m
	 T1kRSFh1soykZkMyTamiJykI0XlwxugkgcwvlrLhtoeNPNfoDsKgx9/Q38ae4GvN7hiPS
	 6mxhfPzUtA0HHTVhd51iuFGX4QQ4Jl8y0x4dOIPdW2k3iCPndIy1VQkEyPTitfg4fTg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796389400;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=3CeUg5MXv+tOvk+3hhqyqsxaFoy7ozvwkXivu5wt/T8=;
	b=NDCPG6mb+SU6p6QkQN3bOTPNVHufQVtUKzi6wJgLip1dRpk1F27hNUo3CudXMc9C/4+K
	 mRVf6cGUErWkiGw60EOQZv7OFT9zxjz7WVNtuJAOlrsPLhNrbkYZpl75SBKFDOVBTI20d
	 m7mIZ07HSu88GvuVIgTawNK0phoNrmRJ8OdffxYdusHwamuBR1HL5GFX89dEALJ+hfn0P
	 s6D8LjkZM85qLErwhrJcu+iLwE0RpQEhMjHJu5t+GBRLW51DPmNbq7oChaH0vbyA0aevx
	 nUTcdicvG/vgWnhnA+8r2qt3hOa3pBAZ2DuGnVN/xri4vBg2jpo+8A37P/U8KJRCi0Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796389400;
	bh=3CeUg5MXv+tOvk+3hhqyqsxaFoy7ozvwkXivu5wt/T8=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Jl0qT1Qz8cqzHAaHMHDrykhaIc0eOcy0WjB8/a4EGWBfUyTamd7w0COq9rDoBWTLU
	 gqgCwg3U+LxxvCUUsBoCMkMyqpp/6tOQAgAAwnB3ctHBaG9LRAr+pmQNrCbxOkvXkW
	 aka3VjVy/czwMmogHXGzjmXe2ORVURHCRwO764/F2POFUwH2nyIWu1DLt9xhu+eysu
	 1Vh0STTXmKnd/Nk1ZH5T+UK0oW6/yZvISDFZ2GXIRQJmbHa81ypqNvWEu95wiIPSzQ
	 Zl4CcBA69/IbnA8gnA/7e/Q/igZfrKe5ATQfjxVIxMQIie9LwtIjvLKVFTPFRUgGeF
	 M6rhXH6lC1NRw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id DD54A61BF1;
	Fri,  4 Dec 2026 13:03:19 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 61BD69D5
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:03:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id ACE4540E93
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:03:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Fu3MbKomeg2G for <buildroot@buildroot.org>;
 Fri,  4 Dec 2026 13:03:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A05B040E91
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::432; helo=mail-wr1-x432.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wr1-x432.google.com (mail-wr1-x432.google.com
 [IPv6:2a00:1450:4864:20::432])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A05B040E91
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:03:14 +0000 (UTC)
Received: by mail-wr1-x432.google.com with SMTP id
 ffacd0b85a97d-4a7b8abe209so632280f8f.0
 for <buildroot@buildroot.org>; Fri, 04 Dec 2026 05:03:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796389393; x=1796994193;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=JPUYLkSnjn9wgM2vajf+IEQQySJl/mwYiaJGxPzIfic=;
 b=Kiozx5AXuZggrB2u5Znm4kp5My5hYQg51fxYSNyq/qjJRwFmDyjPPp5997KCaeU+37
 +z5E6iPWFesIu58TfJzvRAX9H3NcFgwTIAUYvrBHG2M5O4gx5/+0awwtYmvNiS2ytRZ7
 Mi8Ch+X40y2C3x31vd0/7bUcT/LvWYP672stE+Ib4jPzyofTnMiM8RKD0dXTLBZ/bHmt
 QConlIzxcXE68Dk4DwyaHNoVhWovDNOjrX6jbYnoisFCc0nqy4x4VOaHS9gGk03NlwbW
 5eLSHMiHccywkivmkjux1ozJ2m48rhK0sk/vNWj7RB62ndVVv43niJPc+JcqnkAcxdoq
 HUmg==
X-Gm-Message-State: APuU4Z9a+uvTmlnOULAkuXxlAD+YZIpbKTg1tAd2nfwlxx8U37mAxqgL
 snkaA7CYsbVCJd73PJo7fzfAYfVs/kTc2nZJ+0bWx4kEwwIGvBWQxa8W5m7bsKL3qj9W3NUxSir
 iqYNSO4I=
X-Gm-Gg: AZFdTZchDQH/9n8jFa1FZDrqM7OZPFvW5mOlG2qdcgZ8ODd4h7/++p9ovoOfgfOa8br
 PQg2rbvvFk4FJawB38pl3gubBxuanumVLrnZGN+NGdnIt2SirAuQBWD5ypMFCJfG2TJ0F1FuwCm
 0yKjbD6BOi4crL1gHupMOJCILEVVr2GHWfuxUDWMig37xOzRe9HtczVPjtgryf0eBSWaOHfYL2q
 r6cU4d8kwKylRA+1sta1e/jzZeWWOB+qD1Y8vBSGYdWNUIe2PpFSVBVjMSPUqRaLn49y7/LgEDS
 UwLikOJ6yaKeAuxScXX5N/6b/4yBHVTspH9yC7mB4iPJzV4Sh+GBuLHT82D6MOq4VwIJQAsiU4B
 z0Ss0sHgkw/YVcAMd39wazGdM+PAZMlQPd83NSNUKAVnm9hxMhQk/tegNbh7gDWAeFe/krJx0uf
 VLSyZtH1ew2WWAT5NfBGhU2YF1Fg76WNv6X9HkcAY8Nq7I8CbtyDXzXOzGLrbybaDqcfMgJmPJb
 dRx6IM2wYJ0KtFsMuUdGGA9PEItQ9xkBv+WoGQOx92Y+pIjK/lwcvlgV+JJcIAI/JU2H2bRE8D+
 2XyQStzQnLJVs3VG69lolAtHlTnYLe4=
X-Received: by 2002:a05:6000:3113:b0:4c0:a100:dc7f with SMTP id
 ffacd0b85a97d-4d1ea4b3bafmr3967521f8f.43.1796389392759; 
 Fri, 04 Dec 2026 05:03:12 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d174ef2372sm5515332f8f.59.2026.12.04.05.03.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 05:03:12 -0800 (PST)
To: buildroot@buildroot.org,
 Shubham Chakraborty <chakrabortyshubham66@gmail.com>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Fri,  4 Dec 2026 14:03:09 +0100
Message-ID: <20261204130311.1526219-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261126071654.153422-1-chakrabortyshubham66@gmail.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/htop: bump to version 3.5.3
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
> For changelog, see:
> https://github.com/htop-dev/htop/blob/3.5.3/ChangeLog
> 
> Tested using:
>  utils/test-pkg -p htop
>  (Result: 6 builds, 2 skipped, 0 build failed)
> 
> Signed-off-by: Shubham Chakraborty <chakrabortyshubham66@gmail.com>

Applied to 2026.08.x. Thanks

> ---
>  package/htop/htop.hash | 4 ++--
>  package/htop/htop.mk   | 2 +-
>  2 files changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/package/htop/htop.hash b/package/htop/htop.hash
> index 3d015c6a9d..56c9fde5b5 100644
> --- a/package/htop/htop.hash
> +++ b/package/htop/htop.hash
> @@ -1,5 +1,5 @@
> -# From https://github.com/htop-dev/htop/releases/download/3.5.1/htop-3.5.1.tar.xz.sha256
> -sha256  526cecd62870aa8d14d2a79a35ea197e4e2b5317d275b567cee0574b2ddb2e9a  htop-3.5.1.tar.xz
> +# From https://github.com/htop-dev/htop/releases/download/3.5.3/htop-3.5.3.tar.xz.sha256
> +sha256  a8b164386494cb85bb255a415a3f5f80afe7a0c4491da5d113b3a0f951087e65  htop-3.5.3.tar.xz
>  
>  # Locally calculated
>  sha256  8177f97513213526df2cf6184d8ff986c675afb514d4e68a404010521b880643  COPYING
> diff --git a/package/htop/htop.mk b/package/htop/htop.mk
> index 313518d8b5..30d805a310 100644
> --- a/package/htop/htop.mk
> +++ b/package/htop/htop.mk
> @@ -4,7 +4,7 @@
>  #
>  ################################################################################
>  
> -HTOP_VERSION = 3.5.1
> +HTOP_VERSION = 3.5.3
>  HTOP_SOURCE = htop-$(HTOP_VERSION).tar.xz
>  HTOP_SITE = https://github.com/htop-dev/htop/releases/download/$(HTOP_VERSION)
>  HTOP_DEPENDENCIES = ncurses
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
