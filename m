Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6C7F606A321
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 20:48:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=iY8Qm16L
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A7692605DF;
	Thu, 24 Dec 2026 20:48:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NgsCwP5ixCLd; Thu, 24 Dec 2026 20:48:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org BF56A6064A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798145306;
	b=W9VlpqvPUdhTFNfbY81Um1Qbq8Lx4dY66ReZ8tchHiS8grcVEuNfIIob0/IVaTxrnHYe
	 K0v0jDFTHl6hGLPlQTK0Tr8ky43kw1C8sW2Le0EiZtKXMmMM9MuKeS83Jn5HiFJTkPqEj
	 rh/Vv71x3INUSnTnLZd3AkBxb5m8nzzcya/NLkG4bKzZ2zoE+tO5amWIgcFDO1GqsFoeP
	 O8PUiOgoYpDg6qDyAOwPE5IgYKPnajlC8BDc8ZkP920rG4sdHMHTGGSywjGWFStjsvCvl
	 lU4UVFi++mA/4rO8UT+jnj+EHUXlRhwtja1CExes21fTTs9/ljwc0yT2ur+MQroCF0w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798145306;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:To:Date:Message-Id:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=9LbQKbJ0A7sHnc9U1enEYy9gBMUFgwjE9bD7b1W/Bao=;
	b=d1JEHsQdyXkGseBOKMyryLz+e7VGAAEOqv0SlarnHiKaBjs+slQAE4Rmo74+kgqXsmBH
	 JBNupnzsPavCUiyOmogps/NP+0rwz1tghpTIRf+rSudopvr8EykJvF23fOorASWYXG+9B
	 01K7sKrgWOVEZE+gFC1wivab1OwVpzgzFTCMRVFcwVDik2Y307JXvja0lIGY1+40lqkvf
	 RqSTYbwlSMk5WOghJ9YEuwxvpOvW0BfypQ+f3MwzPh+IKzuHu7MW0bvreISwSWPmJQvwg
	 W42UwQKBx/XLgFsNkbHYP7jBtcsKQlX8n9AUU3TdGhxcUfyANwFKA0t/5UJDtFtOlyQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798145306;
	bh=9LbQKbJ0A7sHnc9U1enEYy9gBMUFgwjE9bD7b1W/Bao=;
	h=To:Date:In-Reply-To:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=iY8Qm16LynCDIKFLs8hGV584Tpvw01nasrPajvBCxMdu7pvXf9pWUc3tQW9SL1RGk
	 Vd+bU1qFK7UiWibsT6e5jnL/pZUnm06OEUNYrQmIleNEFAsO9R9rGcT3d/eKez02EQ
	 76YTRJxP8EK1QwZBzpL/Y3kQ5f2dauOC+ZiFayMDK61vxMVaeifhe5ItXBz781A1hR
	 ahMwSHp2MhOegGGsSprPi8dYi7nwoB+jVdSGejlEXY/hz4akGmLZ8xEVeXOxC+PWlS
	 54xv/gkUoANEQxW7cd42M6oF2ZQah2bEi/MbqqQfY8dx8ax/6Ihet/VPdGUHWfzBBw
	 1Ac0RsdmHWPJw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id BF56A6064A;
	Thu, 24 Dec 2026 20:48:26 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id CBD2322B
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 20:48:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C95CB4062A
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 20:48:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DSPbkHDUTqKJ for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 20:48:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org A720B405DC
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::634; helo=mail-ej1-x634.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Received: from mail-ej1-x634.google.com (mail-ej1-x634.google.com
 [IPv6:2a00:1450:4864:20::634])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A720B405DC
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 20:48:24 +0000 (UTC)
Received: by mail-ej1-x634.google.com with SMTP id
 a640c23a62f3a-c56c8410f28so596633466b.0
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 12:48:24 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798145302; x=1798750102;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Vul6BhvBolMLlFI7xlJ9fJwrDoE9LLUzBxGe7eE4VQo=;
 b=d+UKDV44+pIznoHZy3N3M5IIzgGoNrFPnM4xA7wItBDTDwo9a3Ev20JhEr8ItlDZ5w
 unfpCP/Hhce1WRE4wfkTXXdEThq80lgIrvdQVivX1xX9YEQtBuSLMi97/eQvQIFVt+CX
 G8vOke/lLNcS+220YewNPrMqkm27ZTzdxHPreeJ+dLlIJqYqzC1XDoNJxtufssRbV0jy
 8MBzLTOnusKFiWPCGntvx0BrfGCTyC6qQ0ebAH4gUFQKsnR9etsP15ZDHkFMveneNVKQ
 RQfA26ljoNoHzfc/B1BpdZW2umhHJMOP6a7GBXo7GX+IlBFstn02zpPUIY0kYR8OPOCL
 SBUA==
X-Forwarded-Encrypted: i=1;
 AL+hErE7QS1Lb29G5JyGx26TB23TcVURUeR8tZQD47kKdLvMbe/jacgVeAin+D/8yjN3QW1y3PnYNwVIvXo=@buildroot.org
X-Gm-Message-State: AB4q+uG1XXWU/3uhsYzbzmwW2PNX9XYK0jILU9VF+72+zMeUz9AaWuu6
 QqNF62AjtGB0MjsnG7pMmF6vAxQ0IzYhostQr5Ib4o95vXxw/m4Riils
X-Gm-Gg: AZFdTZdzPZdyKThTQ/vmMItujsgy8S8oZ+vfl6IQKwrlPeWdL2rxWgsh+igCjDX0Vup
 alqsl6qta3hv6zReOFAAkzuZfWs0pX2Zofbp1Bpw9npwlKrMGoAtlb6meT2yhC4798WT3VVEyo1
 1cHjysrVZRj8gYFnTt/5MmZvXXjfrIchW6OT0qbyFevLSKRGgNUSSA0oMuyLQtBywDvbiJZ0pYC
 Bnq+7OBpn3ZNG/xBGPCwe74NYgUxgqF0U00nIWPVkST4Xdt/fLvX/m/jribE7RSpp0ReS1PSYMx
 RnybzA6xAIJLP3jrXsREV8Byc3osQ928py1+R7KBxkXMIny27ht7G83KTT0ZiiAX0erASf8xbMi
 Zav563Qs9zWL23uwXRV3/yEvK1ZpATtY4lxZtSZsAnlOLUZkTa9F6diK0kopC1ATv0n45AF/zK4
 KtR4AY95HC87gVYPWKUVSaAOe6k5oBiP9I557LXKlMbSvrAEpUM6SH5q7tpeVl5IaMCs4JcnqJq
 TsSRnqdFZ2WsnBToIDGQMmpJsanTNmpUSICpsptewllNrDRH9jV2aIp7rgIU8F6v89Fa5BNcyAb
 WWIL6G4kiJIqq/NonJxPY92Ic2+QZrvO5MBVcXiy0rALXBHdVUzVDDSCx+DIn2h23uhcw82nv/+
 BBHWnOyrSNdfscxRg8hKXkYuJwfbTKxuuccy/D4ADTecw+dQDhGE=
X-Received: by 2002:a17:907:2d92:b0:c55:a2bc:f847 with SMTP id
 a640c23a62f3a-c59ea4957d8mr638658266b.0.1798145302384; 
 Thu, 24 Dec 2026 12:48:22 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a43f6e3sm471930066b.8.2026.12.24.12.48.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 12:48:21 -0800 (PST)
To: Pavel Bozhko <pavelboshko@gmail.com>
Date: Thu, 24 Dec 2026 21:48:21 +0100
Message-Id: <20261224204821.2185224-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261224114556.89243-1-pavelboshko@gmail.com>
References: <20261224114556.89243-1-pavelboshko@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH v3] package/cpcd: new package
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Yegor Yefremov via buildroot <buildroot@buildroot.org>
Reply-To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Pavel,

On Thu, Dec 24, 2026 at 12:45 PM Pavel Bozhko <pavelboshko@gmail.com> wrote:
>
> CPCd is the Silicon Labs co-processor communication daemon. It lets
> several protocol stacks share one UART, SPI or SDIO link to a
> secondary processor, and installs the cpcd daemon together with
> libcpc.

[...]

> +Upstream: https://github.com/SiliconLabsSoftware/cpc-daemon/pull/REPLACE_WITH_PR_NUMBER

The placeholder is still there; it should be
https://github.com/SiliconLabsSoftware/cpc-daemon/pull/20
The PR description has the same line, so you may want to drop it there.
Also, the blank line between Upstream: and Signed-off-by: can go.

Also a correction to my v2 review: the hunk at line 72 was fine (it
starts with the three context lines before the flag on line 75), so
there was no offset. Sorry for the noise.

Everything else looks good. The patch applies cleanly to 4.9.1, and with
the source configured inside a git repository, config.h now has
GITDIR-NOTFOUND instead of that repository's HEAD. test-pkg passes on
br-arm-basic and bootlin-x86-i686-musl, and on the default toolchains
with and without mbedtls, except the known mbedtls 3.6.7 failure on
aarch64-glibc-old. check-package is clean.

With the Upstream: link fixed:

Reviewed-by: Yegor Yefremov <yegorslists@googlemail.com>
Tested-by: Yegor Yefremov <yegorslists@googlemail.com>

Regards,
Yegor

(Review drafted with help from Claude.)
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
