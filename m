Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BF5E606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 11:39:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=cHDnbhGf
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id BA9714064F;
	Sat, 26 Dec 2026 11:39:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Xr0yXn3UYbxG; Sat, 26 Dec 2026 11:39:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 19642405D9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798285176;
	b=mc70bB09mCR1/lBO58fi8+zuYvvzsZcnaQ0bcICDmJhVO6lGnGxVkS1CLrcltOLqNcWj
	 qn1cYIT2KUFTXlGGGwLmD76G5oL2Uj4EuzieEZq5a9wO8TzIQJvgWs1YZslGlYUYmbp5j
	 tBsKclzAEQSH8ZAApIhbWWdzV6ooV7E86eHiNwf3rkWW9fHqELPW71PtO3ukDjd+tbrr8
	 z3IScLB8kWi3zTejOPsx3LHEv+cCmvX5kngUcP41V+HPazpouQmhUIewhgtjvk4fxryrj
	 7fi/DHzSILq4icgo3mGsGWvm0vt5xACeSm+ACRv+WBp+ePUETuBqwWAQ55y6fagmhQw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798285176;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=gWUkpb2V5eI4ngbwNUwXUSbdgs5fpxZoUolDzqfnPNc=;
	b=ViNtV5+obIzU0PvCBREvcjYioYDOiZtKdWeOsdReYoG35xdOf+aItpmhuexFzLtJCsZ2
	 j9dc23bCeszL2MfGhf4Yy+JWfvnvd8KOO8LduaV0s3sl9iNJTxta1/IrueLT2KIqTVk+x
	 iQBNyUI8hYvebpWaeUrldu/mLQINJ2Y+il86cY9wbgE9QS1i5CyIluaK9kmimtIt0Sr76
	 PeLJGYACGvHHQEU0sKkbY+8RdXG44ve8rJZe7HrLL8vzo2Va58nSpqsXP2XIBXc5drYNw
	 LEdb26Tr2Oy4gmRcwfJfYQPCwD1VNFDv/U9Wib0kmhCEqB9gJu8BEP2G6K2I6uYYUvw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798285176;
	bh=gWUkpb2V5eI4ngbwNUwXUSbdgs5fpxZoUolDzqfnPNc=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=cHDnbhGfCXJZu5WGvTi+IAPSfAfNqG+tS7ziPI0Botxb8O+BoXCrm7vdNVrOFob4P
	 glRA2+1O0bBfn1e4fUMQPQ3GoGEctqEu0QE7oTEzCQFjda45vTTWy57tuWoCY7TpjA
	 xyPFnOZiZtsAMSiznqu+OZQRKkoGNtnI7UQUC+t9Zg+bPPGli9xGFV6089rlizTnCr
	 Q3rgwGXTJbevjNzOl2OpcqqCBHfGHg12az4g82Aez3D8W7Ox94RezPRRViudumRlol
	 wqkIZiBleYEwCUWa1YuqwmYg7FLGsy379VI/5Y5VDccgDiLfGfNXZtQ5k+uj90RWXQ
	 p+NflhpXjDPUA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 19642405D9;
	Sat, 26 Dec 2026 11:39:36 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id D137B6C
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 11:39:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C37EC80D07
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 11:39:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fcSRcu7BJeRl for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 11:39:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 8A43480D0B
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 8A43480D0B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 11:39:31 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 4C73F1A1C2B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 11:39:30 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 13E4E608A6;
 Sat, 26 Dec 2026 11:39:30 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 2EF8411550051; Sat, 26 Dec 2026 12:39:28 +0100 (CET)
Date: Sat, 26 Dec 2026 12:39:28 +0100
To: Jeffy Chen <jeffy12354@gmail.com>
Cc: buildroot@buildroot.org
Message-ID: <ay-na-Xl8Xolmp5A@windsurf>
References: <ay9ZBLEut8s0wNnE@example.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <ay9ZBLEut8s0wNnE@example.org>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/busybox: disable GNU regex options
 on musl
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Petazzoni via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 26, 2026 at 02:04:52PM +0800, Jeffy Chen wrote:
> Custom BusyBox configurations that enable EXTRA_COMPAT or
> FEATURE_VI_REGEX_SEARCH fail to build with musl toolchains. Both
> options rely on GNU regex extensions that musl does not implement;
> for example:
> 
>   editors/vi.c:2397: error: 're_syntax_options' undeclared
>   findutils/grep.c:180: error: unknown type name 'RE_TRANSLATE_TYPE'
> 
> Disable them only when BR2_TOOLCHAIN_USES_MUSL is set, so that builds
> with other C libraries are unaffected.
> 
> Signed-off-by: Jeffy Chen <jeffy.chen@rock-chips.com>

Applied to master, thanks!

Best regards,

Thomas Petazzoni
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
