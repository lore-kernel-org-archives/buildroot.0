Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E92CC606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 10:59:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=aOEVbWN+
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C323240D7E;
	Thu, 24 Dec 2026 10:59:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kNrFvRAawMj1; Thu, 24 Dec 2026 10:59:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 04A3C40CE5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798109946;
	b=ZPeBmQMh5HIhNXqjGqfGNdZY4A4uKg9NoG6Q9+8VbSqeUnZA2zCFOgJxOkcaMPcoJJiM
	 3yMEk8uG/0XZ37c8A6tfm2fjXEhDToj0IMTY5DUI5eniF1rGrDr2zG9WRQe0KbG+sY8LH
	 ixzTNUUpbs7czAyp3ynwp/YrNOFVDSa3JP6eZsE0jL4Bfs88ETeieA3SCR9PB9CgEx4NV
	 OGGLmQSYJRahLYqoPQSZDyWcXi4QTZUOWjgOJsSVwYYmDJvN73NZyJsPkFlC5xzawoWFH
	 ocaX2TiW2r+y07kM9CsuR04MkTqsgK1c6A1NH6I7GN9OOKjnUs7vFBUWVNPs30U/hkw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798109946;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Coy2KIO7iW+bcBoyODbCMuN8cihSEES60l9XXiu1wd4=;
	b=XqEpemThFzd3OY+drSTbvf4q+ejROI7xS61HdPH3XNWn7TP5rlQrwmyr/mv+qnNdTJUP
	 XdfjHpjIqrl0hu+aZCPrC8h4OdMahQaNXMnp9679gv3zchFMR09gmB+b6mHekVkhrRLNn
	 uGb15ixDsyJO8OKxCnpyXfiHcANm0Rt2BxQhJtj7poZiuImRVZbw0ISuSRYifQeEDWW3H
	 jBwP4W2qaPwDgQucxndUOJ4Gzm1pTb0DC2SD0waBNCbgsxzf1D+0BDt8lQl3xskwMgm4k
	 x8m4Kh0euMnJOcQcBdNp+byOIbEQJU6+MASpFvDBBYbXLfgcsoYnGUn9EC8IWoTKUuQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798109946;
	bh=Coy2KIO7iW+bcBoyODbCMuN8cihSEES60l9XXiu1wd4=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=aOEVbWN+ul5+YVGsXGUyeQoPzvQzOR+ePjUulUZXKf81FgM26MV6W58/SEuPSZ0hQ
	 t04tLzKrRc/Y2HvDpB7hPq8s0DfTHpqrpZqQ9QubmGfqgGEqlwg2Kk1p+NrUsjxw8x
	 o8KQts0OtOs8NHqUk+I8B3NZb2fBkNjtx4EHFvxXDMkJtZqk58Kt9tXJJnapliCwvz
	 zv+OD+/36Xn0iaC71JHe70yKTl2Rhq6Ucuk3EJIkt9vIJD0rdMonkhDWrDQgNeKNzo
	 Pmd7afxmuTnr3yNiIkQ4BjwFOjjgex4v54cAEABaS2gtXHOKMTMf6uteJf25CAiBWV
	 +N0Xz4fzjeYXQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 04A3C40CE5;
	Thu, 24 Dec 2026 10:59:06 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id ADC11330
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:59:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9E5C4810EE
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:59:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rBAOcfHffrgX for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 10:59:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 77A9F811FC
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32c; helo=mail-wm1-x32c.google.com;
 envelope-from=raphael.melotte@essensium.com; receiver=<UNKNOWN> 
Received: from mail-wm1-x32c.google.com (mail-wm1-x32c.google.com
 [IPv6:2a00:1450:4864:20::32c])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 77A9F811FC
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:58:59 +0000 (UTC)
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4bdd71a0288so12585665e9.1
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 02:58:59 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798109938; x=1798714738;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=FnoMQ69R34kJ0JqsgC6HGwZjgA5Vd/4Y3NSDelw/O3w=;
 b=rAG6QrezIva8zpmyor79B07VSJ62yBrZXF/phzv9/OdxVrfFXdqoEJamiWd22JPEZy
 /J6VXCtqCygHxcsRkr+Od+CXxE4tFedvU+BCjNITNOAGgmkNlt8E6NaS+gXX6xMM3OQo
 gJIax8fdf7TYZv7hv08IJ9indxT4QsBq5LHkE4pY1a3VCFjqcaWTLn0gG6A2MzcRVB3n
 mMe4Otoh1ecUY/UC6e8nehX/L2cIzFyOajeZ/UuDlfmj67tBt0fBjPaHIzNtPlDw/dqv
 hN6ScmA3PlcXaRqXnBiyfWcfQ8nNqv+M7nDx9e9sdUgs6E96MH58VxYuF6IXyhQaT9cq
 GaPw==
X-Gm-Message-State: AB4q+uH7+TzSX1lZvex5HFsYMTA0IY7KaFiZvKoSTDYs0j28Ii8tr+9H
 QLLi91Lcs/pTebUTxILLT3peYAJ1OTHxvdHRNX0PVptc627kwhNFdrCrSsTitr/lPGjE7IgZXtR
 H1JG4h6U=
X-Gm-Gg: AZFdTZej343f51C6iovTT1ngXzLjkQ/cj9lj7yW2DxmjRw2TgXn64NWNV62lro1AKoA
 E+LeVUn227SB3wH6/z8O4dt/xyIyFcN+SX8NRJ0shCc/00IOPVv7xorgq/riPxQ3rNEgGc+NopZ
 ePPX0BylxzXGaIISCwXSw7Q4RdtvZ2aHharf809ciTWnOYMkQ8ijSzODsltN5UtKsKnADzMf3a9
 amTHXIagar1K1XT2Vd9R0CZZp1bdz+kRW6GkD5qEJzCw79RmI/pIHe+8RxIiYue/UCIn7FMXje6
 d+mYUYKOGw9bSpPWTy8KbvkEqPIYcHaN9WvIhhqlhoM69Nht6STS3iRcP4PCuSsJtYUaltGX8iH
 h9t1IjsNXI9Ncgk/OYzHefruZr+QVnxiApa2U63u4Ch2LA5b1d51Nc2fjTkLDIeonDJsjzChlLp
 WwiRG2fWqtc31xgQOZmOlwSDiGDZDUgZLI8/P6uavtTs5ygyntWPWpuXcpReyqaw8cT0pEW06U0
 2fppMEFYWZpcn1poACgK+6Wiqb9yo41gjHgeXu4/FPTpIxja2aI40OrJip45l2DLFNEE2NzgYwO
 DNXN6kPypThzdEK9GCfMgTyHZ9SflQNknxiJiKUVoeCJBSd0FvUG
X-Received: by 2002:a05:600c:8b17:b0:4bd:7fd6:e23d with SMTP id
 5b1f17b1804b1-4bdcf88fadamr147304535e9.4.1798109937831; 
 Thu, 24 Dec 2026 02:58:57 -0800 (PST)
Received: from debian-hp-1 ([212.233.51.18]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb7f9889fsm300296135e9.1.2026.12.24.02.58.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 02:58:57 -0800 (PST)
To: buildroot@buildroot.org,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: =?UTF-8?q?Rapha=C3=ABl=20M=C3=A9lotte?= <raphael.melotte@mind.be>
Date: Thu, 24 Dec 2026 11:58:55 +0100
Message-ID: <20261224105856.689209-1-raphael.melotte@mind.be>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261217144557.467444-1-giulio.benetti@benettiengineering.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/udisks: security bump to version
 2.12.1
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
> This fixes this CVE:
> CVE-2026-19567:
> https://github.com/storaged-project/udisks/security/advisories/GHSA-8h7h-9hpp-hvhv
> 
> Release notes:
> https://github.com/storaged-project/udisks/releases/tag/udisks-2.12.1
> 
> Assisted-by: Claude Fable 5.2
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Applied to 2026.11.x. Thanks

> ---
>  package/udisks/udisks.hash | 2 +-
>  package/udisks/udisks.mk   | 2 +-
>  2 files changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/package/udisks/udisks.hash b/package/udisks/udisks.hash
> index df8836524c..1e23453675 100644
> --- a/package/udisks/udisks.hash
> +++ b/package/udisks/udisks.hash
> @@ -1,3 +1,3 @@
>  # Locally calculated
> -sha256  dd709167fddf07b14f8175dbb3ab0c372147f66b437cc2341a9f97d79303c71f  udisks-2.12.0.tar.bz2
> +sha256  8ce6fec464c309d6413869b19bc7bc6e80491c36c9a7cb0bd03332712d5d2381  udisks-2.12.1.tar.bz2
>  sha256  ab3f14453ec92c176e414ce0efccab82bd8e8e51b5e533d9a11dfb87e6b12f10  COPYING
> diff --git a/package/udisks/udisks.mk b/package/udisks/udisks.mk
> index 6783042dbb..69bebd61df 100644
> --- a/package/udisks/udisks.mk
> +++ b/package/udisks/udisks.mk
> @@ -4,7 +4,7 @@
>  #
>  ################################################################################
>  
> -UDISKS_VERSION = 2.12.0
> +UDISKS_VERSION = 2.12.1
>  UDISKS_SOURCE = udisks-$(UDISKS_VERSION).tar.bz2
>  UDISKS_SITE = https://github.com/storaged-project/udisks/releases/download/udisks-$(UDISKS_VERSION)
>  UDISKS_LICENSE = GPL-2.0+
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
