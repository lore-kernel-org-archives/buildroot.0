Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A418606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 10:58:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=SloUtBxW
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8E74881119;
	Thu, 24 Dec 2026 10:58:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0iA1np7r-33g; Thu, 24 Dec 2026 10:58:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org DC61680F6A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798109896;
	b=oKnh53Oe1Mr+WlECS9O46C+7D3LyqJ/f3dcNXen1xb2A/IzsXsKut72mTdkiIWruWkHJ
	 jo9hrTwiaSLcR0j1BY3fCFe+h1mBWllBsX9e3WBP28unYtAKOcgOXkXsTSwzmFvSTDaGb
	 GJ0p89ApXLZqNiu9k7DVmQIfkttAjRBXN/p5Aa2mbUA2+1rUnjghd6q9ZZhz7+LnPxpN9
	 3922dhuzk4tmNI8df7Wf+t0Fp9rV7YrG/K18oB4RsZSs4qKFuDQc0eQPAcVZUAw18eO7R
	 mKjcE4aq7cEoB/czXirwjH3J5TEGH/4tOE/hVDpL2ZBMF/yRepeLnx/j61rhQqqde+w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798109896;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=55mNTFawiJmGQbXIfSYuwwXIeKV2DsUbORrTDLcQJ4w=;
	b=JlMu1Q8kFsZFnIuyIqPQgn39wErrmwm5DrDUXj0F+snlLwloWoWxWslus/NeD1GnmMJt
	 7vRxi8sN2k6P/7MaH+Y5VQoGursPRHHdoczoyPiJ4IzYuJvmRjtgeFnbMRuaolF9irqOr
	 Nuyqc8G9PB4kHOAU8lpBzD2kU5sIsYWmrDYjw0AxarGFi3X/m/6qMPU5LokwDPDu2Z/Vk
	 QChoQ7wvAsJYzWHBQIQaNZ+/HflqRA3SWhc58v19m5o+gzSUDE6Uw0jv9dJoSeYBd84b6
	 tXUUazJU6pVGo2eSIsQ5rw49EGpQM91BXk7zibL4IVeipY18A0xg4a9B9XaeGci985w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798109895;
	bh=55mNTFawiJmGQbXIfSYuwwXIeKV2DsUbORrTDLcQJ4w=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=SloUtBxWXeCn6tJHd4Z5/JNjLy7wO+Sgaql3Vc5G44GWG5kOOGrj1+gj0sgx0gfUI
	 y/lFKSHt+45FjprDdjPZ8aud26EKIWAZtzAYC821Z5ZZscpZ2WbzxP6CIkkKe65ENd
	 +oIE6tGpqAQ6NWexcI5UATeVm+FEIt4c1OUjMgKcpMKTX0gy+4LdpogDoBMcMoTr+F
	 A0/LL+HRlbEJ+P3zzuR6Ry/guY33JE+Ylu0FNVorZxOSdcesOGCWGBvr/Z+HiqbotO
	 PuqIFTYCFXw92qj29w3qFEBE7NZ2+6smRRXE1nk+rNkCWfwzG0c0ka29xvWTMzcAEB
	 GgHN7dKWigTXw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id DC61680F6A;
	Thu, 24 Dec 2026 10:58:15 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id B9253D3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:58:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id AB457606A9
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:58:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XqbTzfm_A61t for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 10:58:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 383CE60689
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32b; helo=mail-wm1-x32b.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wm1-x32b.google.com (mail-wm1-x32b.google.com
 [IPv6:2a00:1450:4864:20::32b])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 383CE60689
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:58:10 +0000 (UTC)
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-4a1fbd52ab6so19049665e9.0
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 02:58:10 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798109889; x=1798714689;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Ml4o3MxJQ4GGf5y12FLf3zT7MEyqy410lkPCVSzyz6E=;
 b=Rrt4RyI4ZJ3aN5EquLj/ittbRy8UYYEslTvtxsJo4hGGBjVEzTeiyaapmR+6Obzc/9
 M/gLHkGXlg7ZWL8c37P4v1lGLvlJvGSFcT/1eGfY2pnnUXwkgvte39+UZJmQnrSoTTdn
 LPpTbxpvl8WotC8oA/mNC+2hGbZVarownqdWIQuHVBX598bXPmbSt7iU5meDyCyfkYp4
 ejU2/7uK4H74dCm46CSaq9LhK8pLq71wSsPJCxWpmz4BtY3NfwJVejv1auW4A+yBDEDY
 G6dv0S8oglFRP8ZMcrApQTzFzlGTZpmEC8hcI86h/mNR4qvEnfsbgoDRP2MKOE/j2ewL
 JG8w==
X-Gm-Message-State: AB4q+uFxowafk0AxfRQrjeyvrxTmqYPcu/Wz75P1/Y3+O8nvXbGBL8qP
 FiHgfOMkw1ez5rm41CI/cStaerC1UiEZiOQKPeQ/XuIU+FLL9Hg1yGmh1fYvuYx0d1yYDbGZgfJ
 6wbzEZas=
X-Gm-Gg: AZFdTZfE5F+NHLF6VdisWVKL9fABCHlH0o2wrTe7d+wD5trLTIFMfYhnD9sXL3q1mH+
 9XK23mN2qIyH/rIicSIx4LCV7yunXwJxOa+nYOZDpN6JyNOJot8tU7aCIsjq1hUou7qxQt9sbXR
 G0n1cXY+oKYFTNO5FXFt4s8ro6pf9JSUhHTR3UndMEADxW4BMrkJOucEhEtW614vv4vIk1Y2Yfj
 YITR7prwscK0nbCEndYHx0NlWvJHuODZqTpEYhfv3ESXlRY3pVikUviH/K9v29rHB6fq8BLKyC4
 wVIc+aTFKFKREMYR4/gw/sGwSLa/Jj8AVDD9Iknz2Wg6GmfHFqYPhREAW23cYBHY3wVoF1gR88u
 iJ6h4O/mFOfRuzFmip32B8bbiMt/RIB6wIZw/SquPD2VZichwdP/ft4HbbgQZfOh1r6gvm7268y
 WCa75gNa6IS+V7nEfBMADwqsV6C0EQSJR/Fj4b3yz6kKxEZ6vkDwhUS4zMYlRY8T6cRNrbSGWHE
 GnK0pCCHhAfABR21xmY3RtRv2MaomoThdZjciQz0HQWN6Ys+eJzG0anYMpf+1aXppQ3lfmzsPgO
 VB5EQPtUehtIdC0f7LEJID5eoAeIeY8Z+XGy75GMyfLQ6MIlwyYpxR/n9AL/7lKj+zNRyhpsFQ=
 =
X-Received: by 2002:a05:600c:34d6:b0:4bd:cc46:866b with SMTP id
 5b1f17b1804b1-4bdcf896c32mr138941725e9.12.1798109889136; 
 Thu, 24 Dec 2026 02:58:09 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eff8a077ccsm20804800f8f.26.2026.12.24.02.58.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 02:58:08 -0800 (PST)
To: buildroot@buildroot.org,
	Michael Nosthoff <buildroot@heine.tech>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Thu, 24 Dec 2026 11:58:06 +0100
Message-ID: <20261224105808.687819-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20260206095423.3550198-1-buildroot@heine.tech>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH v2] package/resiprocate: drop dependency on
 Boost.System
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
> when switching to the CMake build in 79adde0180e834f839c770caa14d5253544d9719
> it was missed that the requirement for the Boost.System Library
> was silently dropped.
> 
> Signed-off-by: Michael Nosthoff <buildroot@heine.tech>

Applied to 2026.11.x. Thanks

> ---
> V2: fix name in commit title
> ---
>  package/resiprocate/Config.in | 1 -
>  1 file changed, 1 deletion(-)
> 
> diff --git a/package/resiprocate/Config.in b/package/resiprocate/Config.in
> index ba68ad8e59..6aaaf1b9c0 100644
> --- a/package/resiprocate/Config.in
> +++ b/package/resiprocate/Config.in
> @@ -33,7 +33,6 @@ config BR2_PACKAGE_RESIPROCATE_DTLS_SUPPORT
>  config BR2_PACKAGE_RESIPROCATE_REND
>  	bool "resiprocate-rend"
>  	select BR2_PACKAGE_BOOST
> -	select BR2_PACKAGE_BOOST_SYSTEM
>  	select BR2_PACKAGE_OPENSSL
>  	select BR2_PACKAGE_POPT
>  	help
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
