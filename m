Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E4CE606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 23:00:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=HqwGufjL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=L0Pek8Wr
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0F9E840782;
	Fri,  1 Jan 2027 23:00:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9oks475_CufZ; Fri,  1 Jan 2027 23:00:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 23F36406C9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798844440;
	b=bJosk0zw4KplmPwJQjQ4HLMWlB38Yhy5g89e8WZq4olG9Ip+aZ7g4vEJadZE/FWPZ/1i
	 CEPO1f8QIunwSwX9yr+z/VdngcpFO3DyHoZRp2UgZZX637XnJ/oRz0RHzxigrZk7ZD7Qy
	 uU4xvhO7GJ83VJCIeTBBr8l05N7wlIkEq+c5qCPqRIq+gK0kBCZTvktXfA5OMr4qBMClo
	 vktP5OBFaiad6QSyT1n4NbHLLS6aM4MBElHZlrBn3jNQ4OJf/l0E6x0IC2X/qmhFR9GXk
	 2i9Zv+eYSIMKXfKsInRVPjrofv0ar6hSJK5JMSUBwH/9I0QRRrQXmkZLiwkiQWHy9aQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798844440;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-Id:X-Mailer:In-Reply-To:
	 References:MIME-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=mRuww/pFMjFibMrg5ueGPvtG/B7dF0kZlhwJsyL51ks=;
	b=LUO3jdKKk3ikM/7czkmAr+UIKKemF07C5VsMKKNEDVyTSvRHbVngaQkGEdwKHDsc4ili
	 AMXYjQoAU4YWvU1BAlkjpQPyptEYfCDsIx0YjPa1QRNjJbtwbhjmajNisyQg5qdFMiqtu
	 pimfUTRpEcINdhLRBavLL4yeFMbZRszHt9BFgDwpsI1DR0on0uquEA8XvUBAwzRgHTwuh
	 q0b261sXV1yd66fvaRwntQTKm7mkxKyM7jM5BHUALmbzeh0rvPMGu9kaMQvODo3cN1a67
	 N7TnPHULAwLQpn8kRVFfgFXcq3sBWOjI5tfOcXZ+yvG9KVeQGu7eFwwFNwjd7Tah8aQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798844440;
	bh=mRuww/pFMjFibMrg5ueGPvtG/B7dF0kZlhwJsyL51ks=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=HqwGufjLcDbfepiZu4sbB8pHrY30ceI8gkkn6W2BWNIifTZlr2YTorZW744Dmtskm
	 KFb25oW85fRoJ2bEawANkcgOBgKX3028/hyhvYUPiB3PsWBDp4BL6x1VcB09aKu+X2
	 laddSAPmxSzZzHe++VIpL0Si/L9Y5WNHCmwJiUBd2yqyCgkHB4rUDur6AEPoKKrBtd
	 k7G3WsSSkAShjOBmSy1XgUbkFTXOVvN9oE8MVyGRH2kf02GpNdkU+R7fMFoDZ3Rt0g
	 TnTvPUm5cHSGEosb4EsBQUSB0IuDwo19wspofLbUt5Q322MjhRVNHArPIDJDfTNgn5
	 Yg586zO/9DHww==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 23F36406C9;
	Fri,  1 Jan 2027 23:00:40 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 76BEBD2
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 23:00:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6842180BB8
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 23:00:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rjh5-QPHDsJU for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 23:00:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 85EFE80BAA
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::62c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62c; helo=mail-ej1-x62c.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=googlemail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=googlemail.com header.i=@googlemail.com
 header.a=rsa-sha256 header.s=20260707 header.b=L0Pek8Wr
Received: from mail-ej1-x62c.google.com (mail-ej1-x62c.google.com
 [IPv6:2a00:1450:4864:20::62c])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 85EFE80BAA
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 23:00:38 +0000 (UTC)
Received: by mail-ej1-x62c.google.com with SMTP id
 a640c23a62f3a-c56ac34384bso117942666b.0
 for <buildroot@buildroot.org>; Fri, 01 Jan 2027 15:00:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=googlemail.com; s=20260707; t=1798844436; x=1799449236; darn=buildroot.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=pu8+ps0BS7oi5090GPWpdL+fOfRrVx00hvpGe0Euur8=;
 b=L0Pek8WrPlraWbWmAlUlxUXq18SD5rMJ9N83GuFcEw45cgSNsZKSomTE7RI7WyOZ59
 nZdw9gLJbJmoONjHlTF62QzYVfEh1ZZs2MEbJsZ39JRHZ4ghN1D+c8d34XeIX40TkVC+
 z8PuH1v6vLZX9Zpz60JMb8jq8yppZZ9Ijb+LaXpk1/4EyqXs4NFf5xDY2xMchpvDFdwS
 C2k41S9aE9523+Wg/KE+2aj5zPog297WxtEMFTPk64ckRr5eDSFyc25vh4YcfvPs/SbY
 /rlbFydztmcjSssx0gTeVJNZwoYPxW+vx/XdzhbR7bkItEEMJ2KSNdViJuO+UN6W/B4m
 DODw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798844436; x=1799449236;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=pu8+ps0BS7oi5090GPWpdL+fOfRrVx00hvpGe0Euur8=;
 b=NfmLDInQYzkY2slhUcQiR8GH7wUzup3wuXRHdWYDzyMgSdez6mG6zby1cKyqoR7oKs
 kALOC/d4hhJY/4jHWsNW/PQUTL28Ungpx+SgpjyHWcmFPXy88n5yzYeN2M/RirRqUFFu
 1KOwj8FUINYgVqkIytJW7HXtyMO4toe3tMn+WX+XyM8yqVqreLzFnPQRAla5wWCcqHPW
 7peZAKb7c58pHmNcQ5vuAEPziTbRC6jyE1QKjH7fDX9EXsRFPE6tGNo9tTQb+JjGnz73
 6du3gmoTj7i7OqPtohYwNw9BvRpgRxZrSYci3Ww8RuKAMkdz0gWxg0jzdGYaLBLmQ3mB
 NJhQ==
X-Gm-Message-State: AB4q+uGyfSZRgQhByd/5RYs34A12N1KN3SaULa2Ul5CR4GYEJRAEPmvF
 KSTFLBw44UL6o13Lna7zT+ecgRRcDt5q/0QreFgVzOAamnUsk0l6fdPna/kV2A==
X-Gm-Gg: AZFdTZf7Y5k9upi3g1IXYvbL92nhVJAn6GszNl7kb258CMJTX9FYtlrqc5a+0T3n7Br
 NPNE1/YdiuRUDovJUHLuu21u3c3BfBiE31SCn3gODrZt9+3SMTfmsj2zSkJe7H/jnV54eGioLN/
 B4O1XGfn4uhZIL4UJHgtq3NeFTDOl8vku73Az1WJF5OaLgmQoM4wmXrOdhRdhSP6AdWXFsZMIuq
 IWjenOrS7R1IzoW48NNHdojFPoOfjgh6bjAXlWW7JGPMYnAkyxGYMoFqCkZmIiMJgsntjO5iaB5
 MIRPA349CYMq7kqvntB+drpFfZxBY4u/J15Plwff/0Ex2d2Yfz0TO+u4u9QmXSb7hQLBOymXMwJ
 e3gIrc5Ws/SSJY22gmiHWVpc/L1zODX1HUQ9tVOUxO6gqkM29VgbLReKKt4Z8cOlv3s3wBIex7V
 7kClv6Asq2Wm6V+rHJ1MeI2YvivL6KwxoXXq73f2e9fSnLFDxZi/wvkDDFfVC6vGXUu34c75wZf
 wvBi6VtiS7Xek34PURZW0Gkx0spWObyimHz0YS/7pTvib07r8Gu1baRb3enKjtAsFhYbSCb9mAk
 aDLAhumt+vhKlxtL1bOJYgfQRuiOiYr3CIUgQCRmBwbR4/yi5+1evLZNZ2oK9lQwVWk/kllljRJ
 R1Yz6cGuirv1kTdi1HegkJydkhMEJxw==
X-Received: by 2002:a17:907:3f17:b0:c56:beaf:13d7 with SMTP id
 a640c23a62f3a-c59ea8254c2mr1938684766b.29.1798844435793; 
 Fri, 01 Jan 2027 15:00:35 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a65ec44sm1194681266b.80.2027.01.01.15.00.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 15:00:35 -0800 (PST)
From: Yegor Yefremov <yegorslists@googlemail.com>
To: buildroot@buildroot.org
Date: Sat,  2 Jan 2027 00:00:34 +0100
Message-Id: <20270101230034.3008364-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <azgpJgkdQKQwlh14@windsurf>
References: <20261113114731.394941-1-yegorslists@googlemail.com>
 <azgpJgkdQKQwlh14@windsurf>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH] package/go: cgo linking needs NPTL
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Thomas,

On Fri, Jan 1, 2027 at 11:32 PM Thomas Petazzoni
<thomas.petazzoni@bootlin.com> wrote:
>
> However, it should be noted that amazon-ecr-credential-helper,
> crucible, docker-credential-acr-env and docker-credential-gcr also
> NPTL dependencies, but they don't have a
> BR2_PACKAGE_HOST_GO_TARGET_CGO_LINKING_SUPPORTS dependency. Is this an
> oversight? Or is their NPTL dependency independent from CGO linking?

Neither: their NPTL dependencies are workarounds for the same
runtime/cgo failure. All four autobuilder failures they fix
(4e6e13f1, e07198d7, 525273d1, 3ed18da2) show the
x_cgo_getstackbound() error in gcc_stack_unix.c, not anything from
the packages themselves.

None of them needs cgo. With the NPTL dependencies dropped, all four
build on i686 uClibc-ng with linuxthreads, now with CGO_ENABLED=0,
and produce static binaries. I'll send a patch dropping them.

Regards,
Yegor

(Drafted with Claude, reviewed and sent by me.)
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
