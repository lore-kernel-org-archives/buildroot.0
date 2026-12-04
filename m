Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 041FA606A322
	for <buildroot@archiver.kernel.org>; Fri,  4 Dec 2026 13:02:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=MhMDzZVP
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D368E85FD2;
	Fri,  4 Dec 2026 13:02:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Q2Tioo3Gub0v; Fri,  4 Dec 2026 13:02:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0573385F39
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796389341;
	b=jNb9SBf8SneJcH/8qCJYmWIi78xVeUbABUxG7tIZCq3ahGuv0e8GkBig9sCIQaPei8sg
	 r32A+P2fzP+YXz4bWVSQg6NDcwTfki8FTApzFbtpzSJxedxErtrj8BJelI37OX6izzRTv
	 TwTTpzjIUTGdMjMmUaANMLPK4ykaSeCMMIGV+m3ySWi1p/6ZMSPR828YwYr7doASHzXNX
	 2Ioi2b2kOs+wxvQUeShBRUAzClNoz0NHlzSDq817TNg6quf3z5aMwJUB5NQyAr1hrwHUO
	 vpmdAy+EOdN+OgLAjQdemuN7owv9oHlXxpHEyZrNxobE+e/310hIsOZohKtfwQhZ40g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796389341;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=A7yOGXDDexVg8JkHvr7yKCmNFA4mxmYOU3OcCtpfrWA=;
	b=Kyzka9UtIN8rUUlNIg5djYR5KWOcOl69re/om2EJifUw5p2pl0GoEwnUOHikqdLePiuQ
	 1oqsDZ+rT55ocaVL80riBfVUjubNTGLcJ+BdyCHMQyyq3LRNuYjey+N3zEXWu6m13ezAk
	 La7v9xaVwF+DITJL9vaacKB6iGkiMwlJAfT99S+jUnBhoM3zksk7CcNaxhmkkl1In1pLM
	 XfoYgoYUBj+GeQw94bSqXzrVKrWPyDkyO+uYLN0TPPeHAA2hC5rw2ddgTR/uKsddgc9Rn
	 XPbR9+QjPDVf0xdw5wOE2Ku0YIcnQKN+pvJsSIZC41ibBuqTqB8aqNBt7AeA+aAflqA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796389341;
	bh=A7yOGXDDexVg8JkHvr7yKCmNFA4mxmYOU3OcCtpfrWA=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=MhMDzZVPo7RS6JmEOB/PUPAO3tyK9xSqHubXRunbMDXOVej0fLmRuSz/2YUJ3WGHC
	 F5jESB92SWqyaAedpJnCKnt6S8GhkxEETIjvPuuNr+BRngK16CO7iMQu4mZVogKiPL
	 huee4cxV7VBR5sLw9JPUxO3KjEGevR+mF9ei1q5sLvOj5T3xAYAjuRxRg5MsBTuCf0
	 zDyKK7lImR78UQ+VaCOCdEbuPlNxP/unZuMNk0QFY2lKJjaAO5I1HEvza8hQTMxJ1y
	 R9ykiWrUzUzHAIQYvmorv94936Cc6wjT38BLBFW92pogbg/BN2386AB4AP09s6uhtf
	 y+9BuaSi47tEg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0573385F39;
	Fri,  4 Dec 2026 13:02:21 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id DF0859D5
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:02:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id CE8CB85F39
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:02:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 44Ccoatl-iWk for <buildroot@buildroot.org>;
 Fri,  4 Dec 2026 13:02:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 13C2385ED0
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::329; helo=mail-wm1-x329.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wm1-x329.google.com (mail-wm1-x329.google.com
 [IPv6:2a00:1450:4864:20::329])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 13C2385ED0
 for <buildroot@buildroot.org>; Fri,  4 Dec 2026 13:02:17 +0000 (UTC)
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4bb666304fdso17210195e9.0
 for <buildroot@buildroot.org>; Fri, 04 Dec 2026 05:02:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796389335; x=1796994135;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=eQ0YpKHw8qrDiKA+/moARYwsIWAdhI1NpZS/A1ByLKc=;
 b=oSNWAp1yegLwu4ectPW+PYfApiVDL8Jm2eF69eWQ6D2/1+X8xpwAMH0+ymzPvUr8KR
 xXXQJ0fhLyDXoIUPgMEL/aGeCdkv+BcxMKOfvcFQrkr6E5wOC5Mn2ZldGZg1FklQYwbz
 8CqOKAPkrX4ehITUpIvu6rw+OhGnQ2noaLICzdZf7Z8TSloYtZC9I65dduf4zShkQLZu
 Ijz0eViPgXSq5BpTb9A0NhvRAvxTX8S1tphpgS/IvpXONFyjaR5OzKdWI9OM9k68fn+k
 hHx8vy4y9p0P6bUTCX66B6QyliYrC6/Ekb5U0VVDDKXVfHEznm31byh1Nx543KIp7kD1
 bBhg==
X-Gm-Message-State: APuU4Z9a1XXL2yfJCdMStjoit9QS7hU6oZeRSEQSOnINn7w10H1CqM1j
 SpMGcTqm5dJ3vfj4zeuSJrRMvkj9nNplVAUV9Jdvm3KZEn+vRyZnYty6H4JUcDoE4SRsNiV3T2h
 fzZmcYsE=
X-Gm-Gg: AZFdTZdly1jMGpv7+tjYToBb42PJ+8wDtRIEVmwOOJITSkiIAe7tWDzd04lWF4+pbfw
 GBr2l448DbQISCdwjiIF1jzLPavMZbyCj7jvbc/3zTrEV/ijqt58qQx9kpCjqasZS07s2S6LxIo
 1JeWo8T68lTZ/6VOLLbkRpcv34DNac2rNezdZanyL/hsa4Y3UT5oqhdmWCeeVwehKSrpRU1qWiA
 ARUonVC+IA/ZenNg2Ty+XejPJ9t7FG6qru6DTDvM9lIpfSk42CTDtq0WJpMxhxU/KbMpgRE1KfL
 +1F9v+eTuDPT3BVRn8uIwuZl/mIM+ySPoMv06gDZtfmXq2UhWbdLu2HmNSOqXSDoXi3BKUyWjBt
 1QO/8Se/6vTpCLcdZCqU1Eqr3FGX5NJmSZezKd2QIlYAnTp3h6RtxlOEPKgMHVa+s1j25/yVDAl
 6d0W6yNoZZXEup5JdrkKsBWbquPQZ80fE2Ca7hduWkLflOfO0sNFkAyvcjMbOx2kFsV5KKxceMM
 Y16uI9XTkGfcg8d4agnh6Soa5+Q1aLpriP7GHn52/4owOdUoPw/s2G5B0E4JAi+AeMs+I1MMnC2
 sGJKW4djpdjNZEsJ3wqCPQ7qUi3x4X0=
X-Received: by 2002:a05:600c:37cd:b0:4bb:5e8c:13bc with SMTP id
 5b1f17b1804b1-4bbeb89471bmr39645695e9.7.1796389335470; 
 Fri, 04 Dec 2026 05:02:15 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe21895edsm147070345e9.15.2026.12.04.05.02.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 05:02:15 -0800 (PST)
To: buildroot@buildroot.org,
	Fiona Klute <fiona.klute@gmx.de>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Fri,  4 Dec 2026 14:02:12 +0100
Message-ID: <20261204130214.1525655-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261120102523.543165-1-fiona.klute@gmx.de>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 1/1] package/pkg-generic.mk: fix
 <pkg>_OVERRIDE_SRCDIR_RSYNC_EXCLUSIONS for host package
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
> Host packages already default to using <pkg>_OVERRIDE_SRCDIR from the
> matching target package. However, this did not apply to
> <pkg>_OVERRIDE_SRCDIR_RSYNC_EXCLUSIONS. This meant the host package
> might rsync files that should be excluded (typically build artifacts)
> to the build directory, and users need to define both
> <pkg>_OVERRIDE_SRCDIR_RSYNC_EXCLUSIONS and
> HOST_<pkg>_OVERRIDE_SRCDIR_RSYNC_EXCLUSIONS to avoid that.
> 
> Fix that, so both <pkg>_OVERRIDE_SRCDIR and
> <pkg>_OVERRIDE_SRCDIR_RSYNC_EXCLUSIONS are the same for target and
> host package, unless different values are explicitly set for the host
> package.
> 
> Signed-off-by: Fiona Klute <fiona.klute@gmx.de>

Applied to 2025.02.x, 2026.08.x. Thanks

> ---
>  package/pkg-generic.mk | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/package/pkg-generic.mk b/package/pkg-generic.mk
> index 4e2ce2e7a0..c11afe1068 100644
> --- a/package/pkg-generic.mk
> +++ b/package/pkg-generic.mk
> @@ -512,6 +512,9 @@ $(2)_HASH_FILES = \
>  ifdef $(3)_OVERRIDE_SRCDIR
>    $(2)_OVERRIDE_SRCDIR ?= $$($(3)_OVERRIDE_SRCDIR)
>  endif
> +ifdef $(3)_OVERRIDE_SRCDIR_RSYNC_EXCLUSIONS
> +  $(2)_OVERRIDE_SRCDIR_RSYNC_EXCLUSIONS ?= $$($(3)_OVERRIDE_SRCDIR_RSYNC_EXCLUSIONS)
> +endif
>  
>  $(2)_BASENAME	= $$(if $$($(2)_VERSION),$(1)-$$($(2)_VERSION),$(1))
>  $(2)_BASENAME_RAW = $$(if $$($(2)_VERSION),$$($(2)_RAWNAME)-$$($(2)_VERSION),$$($(2)_RAWNAME))
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
