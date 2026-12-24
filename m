Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B849F606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 10:58:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=eaWpbr0J
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8F9DE60689;
	Thu, 24 Dec 2026 10:58:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2h4tySL-WEPz; Thu, 24 Dec 2026 10:58:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 98705606A9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798109894;
	b=eKgJ5czCQFQ0tqaBPx0Ys5R27x0nopN5gK21cSb2H6Fd/4yRTJt1f7MkfrvU4/ELjWtI
	 pUIT/1wfc24B1I8BvWbUF/wKNpl6LLp4g4ssrHuZR7CtRwsf+1duyatvUUnsL/kgEBAcR
	 RMGEmF3przSvBbRqqUpn2K3sAiSPML1VIsGeMMo1FXFpbxkWROJ8ZbB0nBkWDjsPFt1eE
	 +8rUFLAUHetCq+5jhYdUPPklc4FLqI0dUM+lX+8yZtZYX29uqAPo1Hrjlb1wOz0D+jguR
	 7S0r+Xpj5RtYziX2W0AlJx6mF6fzvgqEiaYuILWWtdrA6mfkldosTqfzIUwpnUIfasg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798109894;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=fAc/lmdMd1m0B9V1G7hMZ2+aB8c4Kzf4rerccUUP49I=;
	b=Ee+9g1b83Exx0VrK/HQKmobvs00ZNYjLa4Lh9h5hzp1S42/TiqupCEUjtA7L22qTHQpm
	 plnJ9EKIMN7Tv7h+dldVURJqrWlISzprVrDx4ExZCpl6rwidRefPWx/HMDBuJiONAJSIn
	 Ywez60NPtvYRtCbY5QtOq7BCdB46hn9Ch/a62KMtWbxh+hCkjnTHYt93+guyKsIHGg9Jr
	 1i39/KDmeAz7HSD54ryrNlJA4oxrL0d7N+mxu5kUFN2DTIW6vaXIoBR1bEkkAd06bmdlE
	 9KCzPpj3gMPMfmb/2kLCNu0T8cnuctxO9S0/er0MU+rr5bXYESQ+mBlU4nl+8eLqIHg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798109894;
	bh=fAc/lmdMd1m0B9V1G7hMZ2+aB8c4Kzf4rerccUUP49I=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=eaWpbr0JtaV1NFxXpzwY+Y3K3Prp7hUAWx4mZE4yIMWg4DDGkvFDhQZlHFNZz5Fq3
	 W58OETDr3Et28NM0tDvkz3ZvN95cEX9+mX/1TPvKbVvt56cDa9bDebEX/IVDyW0zR1
	 A4e23uwAHEVDHk1+onEJ78iu3mtKClnWSgiCLp7mTMZZ3Zrfdoe429qCU9bvIt16Ov
	 RzZdqE57K0lSIeBxM2uWQutMJbR9Ou9MR0cSHl610ds4U0Mtum4+Wh9GXeCoq275To
	 xtyfFIC/WYEGhcK9Pv4BvyZ4qAjNYGw4drr/3wdySw4iaKR2UX79KAIzSAapZAcANM
	 40c5vO/SE/XdQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 98705606A9;
	Thu, 24 Dec 2026 10:58:14 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 40244330
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:58:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 31F3881005
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:58:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8XCG0ZBHPPCP for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 10:58:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 2773F80DE6
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::431; helo=mail-wr1-x431.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wr1-x431.google.com (mail-wr1-x431.google.com
 [IPv6:2a00:1450:4864:20::431])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2773F80DE6
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:58:07 +0000 (UTC)
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-4ef5f92842eso1972708f8f.3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 02:58:07 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798109886; x=1798714686;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=yFatKvGkiyMEqvFE+3NS0MKC+0za57JqWUiUMqcwV+8=;
 b=TSlU/uDW9TWl3IOEBXjUnM5nltjyT2gcI4Ac9G9uXzXCwnWUDE4yEtXuMZLeR5SlII
 DSfqPxmcjWtSpJrEm2Ba4H1mBzV8patygUsZ1FfzxLgrWH+Vte9hZOi6Qii5hWZKafMw
 HL53/0CRv/U6YOrisGYFD0r3Htr6phdfW9aE+QCqYLms3s2CLDjQ7c5oZME2BSLNMnC3
 Vuk15rYstjO7pFVRDKCnTw56VNjEMgPhCvlFswm65XUIqQfFHASIBJJ34qxKeEwGyUxR
 M4tMtKQ6a+3xkHW0dmAbQb4S/y3GsIHue/WLHzH4NPo2K6IeaGIe+cTAAn2D0Fu/v8FB
 0EAQ==
X-Gm-Message-State: AB4q+uFZDRlATIVrvoglLAKPKkfK2CE8qyYYWAiePERpKiorh5Yi7R0z
 p8jHhocbvKzbhcuKuauphGT4Ptd6bBi4tscDxByEONfA9Uat9LiJnxMAxJjNOFCFn5T2FF0JFuH
 4b2ASk4w=
X-Gm-Gg: AZFdTZfvnGx7w/EKnvgm5uZHCxDiF4wNB06YuO3ct6SU4IQkKedjbTlKQL4Z6UCNQHc
 De/lVvEuag6lZj0hHB0ufVpFiTbo9lhx8qXPPw3LdVq50x3qy3JzThLD8TrISkSOhWSAZuIuoPv
 eP26GSy3l6EnSHIfAOzes9AlJ0J01oNH3lFG4E9iBJAg4W3EeddUmA2sf+DkIZgP4mUtdlf8S8l
 l0NhC28dvGq36wipdDqA+hwFOqy/Li+b+JG+FYbALsxc0cOo98slr/C3oJSNupYIq69vBkTC8Dt
 78Rn7fkpyzPGR4pHq2g1l+AB/DIaaC/pSImdKLw053nTBHbAnL9JKaMbihbf4Cx0JMGxMNRpvM2
 LIDPn19Fs+WZ3uqpTcZNHMG0oIQuOfIr6aIxJIC9XBEt+0GNHE0+UM6Jzwc6JC12Gwq/Dj/wgF+
 dN3DXYUbcCzvQqXoBWr1QOCUYfjFNSkbr5RNnA2TZe+fyx42vxAIqcMjoMt/kSEsGRTIHLxFITF
 SntoHhn2vCJwGKyIScOcXmpMwjPBlM1zSZWbIKNs6IFJYWGLEYJrcOR6kgOYGn25DUDYZMTlT0s
 ploIkWoDyu39DXqvG7Axn+KxP4s4+XWX0es+m0gFhUmjTrcQsZevpxpD+VLxIcAwnE0o0L2T+w=
 =
X-Received: by 2002:a05:6000:248a:b0:4f1:3f79:2dd0 with SMTP id
 ffacd0b85a97d-4f13f792edamr9296866f8f.18.1798109885874; 
 Thu, 24 Dec 2026 02:58:05 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f1420635dbsm11205949f8f.22.2026.12.24.02.58.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 02:58:05 -0800 (PST)
To: buildroot@buildroot.org,
	Michael Nosthoff <buildroot@heine.tech>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Thu, 24 Dec 2026 11:58:02 +0100
Message-ID: <20261224105804.687723-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20260204203250.3141089-1-buildroot@heine.tech>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/gqrx: drop boost dependency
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
> gqrx only used boost to support older versions of gnuradio since v2.12 [0].
> it dropped that support entirely since v2.16 [1].
> 
> So with the bump to v2.17.7 in 6cf4f6cdb663d224bef0b96fedc183b27781a28b
> this dependency can be removed.
> 
> [0] https://github.com/gqrx-sdr/gqrx/commit/43931aa5860932832d52e4e42cbca47bb0a412ba
> [1] https://github.com/gqrx-sdr/gqrx/commit/5052dbc060076a5b3883ab823ec3fd2e327a42dd
> 
> Signed-off-by: Michael Nosthoff <buildroot@heine.tech>

Applied to 2026.11.x. Thanks

> ---
>  package/gqrx/Config.in | 2 --
>  package/gqrx/gqrx.mk   | 2 +-
>  2 files changed, 1 insertion(+), 3 deletions(-)
> 
> diff --git a/package/gqrx/Config.in b/package/gqrx/Config.in
> index 25a8a77d2f..f2ad2197b4 100644
> --- a/package/gqrx/Config.in
> +++ b/package/gqrx/Config.in
> @@ -24,8 +24,6 @@ config BR2_PACKAGE_GQRX
>  	depends on BR2_TOOLCHAIN_SUPPORTS_ALWAYS_LOCKFREE_ATOMIC_INTS # gnuradio -> boost-atomic
>  	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_8 # gnuradio
>  	depends on !BR2_TOOLCHAIN_HAS_GCC_BUG_43744 # gnuradio
> -	select BR2_PACKAGE_BOOST
> -	select BR2_PACKAGE_BOOST_SYSTEM
>  	select BR2_PACKAGE_GNURADIO
>  	select BR2_PACKAGE_GNURADIO_ANALOG
>  	select BR2_PACKAGE_GNURADIO_AUDIO
> diff --git a/package/gqrx/gqrx.mk b/package/gqrx/gqrx.mk
> index 745edad959..6e64649985 100644
> --- a/package/gqrx/gqrx.mk
> +++ b/package/gqrx/gqrx.mk
> @@ -8,7 +8,7 @@ GQRX_VERSION = 2.17.7
>  GQRX_SITE = $(call github,csete,gqrx,v$(GQRX_VERSION))
>  GQRX_LICENSE = GPL-3.0+, Apache-2.0
>  GQRX_LICENSE_FILES = COPYING LICENSE-CTK
> -GQRX_DEPENDENCIES = boost gnuradio gr-osmosdr libsndfile qt5base qt5svg
> +GQRX_DEPENDENCIES = gnuradio gr-osmosdr libsndfile qt5base qt5svg
>  
>  GQRX_CONF_OPTS = \
>  	-DFORCE_QT5=ON \
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
