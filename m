Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D99A5606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 10:35:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=gQm8e7qL
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id AEEA980C27;
	Tue, 29 Dec 2026 10:35:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kYYRJnUOkeSe; Tue, 29 Dec 2026 10:35:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org CABC380B9D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798540528;
	b=W8rHWKPs533GJ/KPCp3n2JARDRq2XGSfVI0lfV1VOb/rq0JcPOPOmmrpj0Js/pm3zNrr
	 3M1OjfQauWcmeRuVWbSZonFBqqw1Joqz2Y14LMaQ8RSBxOTjkSEMoEHRwkFT+8A2zqRaU
	 ybJk8G95Y0Y8h3qvMqfGHXcWDtOpbsPoMey6ZT6vaucayuUdZXGwXD3rQWiENgpaU0Ylu
	 iEjsAmKcv/41Wygv7omTtR4woRnYdmsl3tOhOa0keCi5RZrlJRHe3EjmyxSuTQwi8iLEi
	 wfjV8eN/BuR+yID7HjvodXsmAWAAQUOS6B4e97+Z/SbZVm2w4MwkLRmQuWyRf52D/zQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798540528;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=fsPTupWJbuwrIWwfjm9nT7B/gY3gE/zIfHsMMDileFY=;
	b=P6YuarlRKT/8rynaCjacMoFmUqnbT3Injw+3ImUCwPfCo7nrE0eyHDak6YhOEQobX0yO
	 10y9oB8u9WHGBsyfJznbHipJDSWtkOvp0XRISXzXdVKbwI6g2r+RFkVOOPKIwjn6LE9UO
	 J2y/6JkP3aWj18wQHkOAW21pvuxKwpyq60I5PL/o5nMrNqVmYgus85SebF4hVFab+0I8Y
	 Zd9fZf8QG8Jlltx0FEKSqk0K4PHgImzsI1oiX8SqJt4c2gxz/pbeJv/j7AjxH/A2UV8tc
	 /yYcU1vNC8Eo7enAHZV6F5tVbW7kfkmB9cjc0s9s0uWa76MdFv8m2ZRYGbRS6xtVZXA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798540528;
	bh=fsPTupWJbuwrIWwfjm9nT7B/gY3gE/zIfHsMMDileFY=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=gQm8e7qLLTGGbiYU5TUmCKOw2u/mGz00xWuq/RlnFS5yPq92K60YWScokmQrTRR4U
	 MbSbZ37h/6JrS34FEHczOcoCMW1GifGQAaS9LZgWW/eSlKAWpivCDx1e5hMhMIaVq2
	 zqHKwpkWnlMytfaSDbM56Tw8yPEToxGL7m1Oj/W7GturiLhnCKlx79Nl8Qoy8yg3aE
	 MJK1M2T69VQwc2/+84aYnhuNH49v+29XmFhIQdtB4cPwIxs+gBRPIPAZKxKZLX+PTw
	 5kQjhbMsFFXRWEnedbZqS23s9ruSu167X+ZHyXD//6iCg3JQHenAdEws4Ek6KkrKeb
	 b/B6+/NnCIrsg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CABC380B9D;
	Tue, 29 Dec 2026 10:35:28 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 1383C49E
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 10:35:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 04D0540295
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 10:35:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CLxNzg1outeU for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 10:35:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 4B62F403F8
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4B62F403F8
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 10:35:19 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 7A005C17B7B;
 Tue, 29 Dec 2026 10:35:17 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 256DB60772;
 Tue, 29 Dec 2026 10:35:18 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 5173811550051; Tue, 29 Dec 2026 11:35:17 +0100 (CET)
Date: Tue, 29 Dec 2026 11:35:16 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org, Jun Yan <jerrysteve1101@gmail.com>
Message-ID: <azOM4GlSo6HmxG_m@windsurf>
References: <20261229100848.3613499-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261229100848.3613499-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/fastfetch: update the yyjson patch
 Upstream tag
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
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 11:08:48AM +0100, Yegor Yefremov via buildroot wrote:
> The patch was merged into yyjson unchanged, so point to the commit
> instead of the pull request.
> 
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>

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
