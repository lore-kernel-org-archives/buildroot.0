Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC560606A682
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 08:51:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Hg/bgmK+
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 853CF80662;
	Mon, 28 Dec 2026 08:51:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7wL82_bTJYTz; Mon, 28 Dec 2026 08:51:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org BBC1D80A79
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798447914;
	b=P39qJBSN8afCFI6Za0bcJMeO4FcxqMnI+l5esA9HJ5JErubblzV+1UECRQFvg119RafD
	 hmW6F07L2nlJJ0+1B2AL2NGjDEDU09a6atdTS1F+6sgP+zQq2ZOe2zMQ+QKBPwG1j5wzb
	 yU7w9ZFeA/aJeUlpVi4EFTw4+AeSdCCZVP+wGDGWQWd9oX3eKJ+0vpyvkSl9+71F7veGw
	 6u5lyt/xRmFK6zfh4rFyQWvsImwBI6ntA1/tsIOT/3yO0+R1rZiNaq3/h7AGREn9LMdbr
	 GJs97cOqRzmffVt1yUpE0lT/gKEqWv/+GLfI+xbvxLZ7xz4guMUNdbPFjUY88kJUVnA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798447914;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=9D0sW639BB7yLD++fRsFg+bu5caO+8p+iRIRF5jE5L8=;
	b=BNdhWHTyjKcFygNHE0bds6wOPkDCxNLxmZWz2/W+EpZscW/fBMicG1AU/mMhXWShQIbw
	 Zz9l9sohtACf5/LLHFkZAG39Z5dLPzZd/9IIubdX4sSMtKLI68LBsV7V/7dcujmCZM44p
	 tTjCLHcEfhH5nppgoKoVmpfXM6jEgeuHDZlkB//BcDNZRhoyrsQaFMzlLuMdvBfDCYUpX
	 FzXwW6vswPGrVXmJrgGX8JhoKD5BuTY8xODh4nCWN40/NqUpb+UReZlgP4/wgwat1/7Ow
	 AjKJ/+ml+IRgLT0xcGdC8tql2a0K0IOa4U32UTrSjruDKOS505c60VWhBw58r2/UYDA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798447914;
	bh=9D0sW639BB7yLD++fRsFg+bu5caO+8p+iRIRF5jE5L8=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 From;
	b=Hg/bgmK+d0jM+iqut+vbzNII0Imq/DsE8cQpQiwFShKdxK8hqXG8hx43Egw+R4TKG
	 FpRvnuCkjTjxDMNS44SSAJjHTZNZ5/DuIpHEzTs9ZEqZojnIem03fpI8caS/UjgPbo
	 hWO+RRKszUBCwyd2hmQxTUTkbMzlO9657RuV9rn2O1LHZIvDVs6+ZSt9pUdesIH9ev
	 gcOZg2lfSNMlOFtkaGiSMM6H8ddcWo8+TpGteZF/Wg7OuI2Z4/BDtsEJUvwlbhYjET
	 rEX/tzwh7BaiPqv9/bb1Skmkil+zXhfHGM6ysdqSeAUcoB4aUvCJdi92WZJFKUVaT/
	 wPFaqvXIF7LDQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BBC1D80A79;
	Mon, 28 Dec 2026 08:51:54 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2801C2FE
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 08:51:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 19C9E80662
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 08:51:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IriGsURZnn8n for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 08:51:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 185EF80A79
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 185EF80A79
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 08:51:51 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id E22814E41AFF
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 08:51:49 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id A173C60776
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 08:51:49 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id ABDA011550051
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:51:48 +0100 (CET)
Date: Mon, 28 Dec 2026 09:51:47 +0100
To: buildroot@buildroot.org
Message-ID: <azIjH28jZ0-nJgjW@windsurf>
References: <azHNx0mTyMuX1F_J@waldemar-brodkorb.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <azHNx0mTyMuX1F_J@waldemar-brodkorb.de>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/uclibc: security bump to 1.0.61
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 28, 2026 at 03:47:35AM +0100, Waldemar Brodkorb via buildroot wrote:
> All three patches are applied upstream.
> 
> See here for changes in this release:
> https://github.com/wbx-github/uclibc-ng/commits/v1.0.61/
> 
> See the mailing list post for the two security issues fixed:
> https://lists.uclibc-ng.org/sympa/arc/devel/2026-12/msg00165.html
> 
> No CVE's assigned yet.
> 
> Signed-off-by: Waldemar Brodkorb <wbx@openadk.org>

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
