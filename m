Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1D96606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 23:04:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=JIrFDXEd
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CBDBD40694;
	Fri,  1 Jan 2027 23:04:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id oGduu-izCmzN; Fri,  1 Jan 2027 23:04:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org CEAAA406A5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798844663;
	b=q9ZUhd1gZdsMDzf84ZzBSBrDWIUMDnUqtyDinZvnyDyC8iAWkp9iQ3TXoSXDeRhJjTf8
	 GYJsGsgdxV4bJ3aPk7d5zWKxP8YWech42G+PG7eeP5OzH//RDVd0NTtytCwqgPmYkGzgz
	 l/SrX7XtNt+nrWPrQskgoQBl0F5SymOiGUlQj/B2dXanyj00OQUvcD8lRwj3TEmRP6XjN
	 SbKT/UdvIdzF5c9tgzyXdjVCqVXZBKlU+ySPvMcQ/PfHFiafFeprrMaV6H+J9zVneFrrH
	 TXjTDA8fb3PvDlpoRl6uICGUVJWKZBM6tjtaJwv/eQ2EAVOZs7VizLixBdSUwwoykdg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798844663;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=j3Xre4bdp6tMk+b5RERoHaGn4vtAGJrmL8g2fBH6ETQ=;
	b=mi2MAhunLQCnjuMeYHuVy7kK+UC1dqF1mwHA/8dT6VAaxIM1sHkzdSOzNWqM2QCP5EXF
	 I4D2r9SenX0lboQNDs8sF3uOu+Kldw6HoAFK1j/uvck6SkQdKnPNfN5lkyFcndTpO+f+f
	 EM4sA3fLDxQM5OSLg5G4JLQH9PZyAi643P93zahC1fj04CzcGsA7h5asxE2MvpDWW4ftu
	 /Lmc9l+k3cDiuYOJQj4eEY2BqnhbTuyauOBG+bicDJ4LaH4jKQQvhHx78c2nUksjKmC+E
	 4BxlzIicA9envo8qn8lDXOuznaRHT4yOC8TzK+5sHOdulaj4Z3CYhArvAawRbbEnQ+Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798844663;
	bh=j3Xre4bdp6tMk+b5RERoHaGn4vtAGJrmL8g2fBH6ETQ=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=JIrFDXEdDBGVPWAPuf2oLz1/4OvLXqPVq3ZvKbTGqHRnBsnpA1a1i+8nD5JC3A0lY
	 gQ+zB3rZcW58JVka5afQTW0yS+3Y+SH4NuEVxPbbpVLe5Onbg9EoRoVtZjqKOL/QdD
	 knkRj4epUkBXjnBfn+21YH+2t7BkoZcwKn7YZAqqBY3je3JrnjP/0FUQG6JiWbzYW7
	 HIH9vcBVIDx3V5vBTGanhemBxwA4EG9Bb/5QOZY3oCeOtokR0w9xvtdflfFCdFiAI4
	 YjNYeOXtNeh/Jn/AQL3YRrru2NfViS3UFS6DbmD9eLkUqtdK8rW6BB8HrIcSURQwsr
	 AUvXP69jPpU2w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id CEAAA406A5;
	Fri,  1 Jan 2027 23:04:23 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id C0919D5D
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 23:04:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A673080BAA
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 23:04:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id d_ZnTY6l7fdz for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 23:04:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 93D6B80826
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 93D6B80826
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 23:04:20 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 5F6C74E4059E
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 23:04:19 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 18FB5608D0;
 Fri,  1 Jan 2027 23:04:19 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id DCADF1155006C; Sat, 02 Jan 2027 00:04:17 +0100 (CET)
Date: Sat, 2 Jan 2027 00:04:16 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org, 
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Message-ID: <azgw49-iF0zpbeDN@windsurf>
References: <20270101224931.2925046-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20270101224931.2925046-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2 1/2] package/libunwind: fix build in
 Thumb-1 mode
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

On Fri, Jan 01, 2027 at 11:49:30PM +0100, Yegor Yefremov via buildroot wrote:
> Backport an upstream commit that builds arm_local_resume() in ARM mode
> on Thumb-1, as its ldmia restoring r4-r12 cannot be encoded in Thumb-1.
> 
> Affects 2013.08 and later, including all maintained branches.
> 
> Fixes:
> https://autobuild.buildroot.org/results/2d5de71842f86b18e14094f3aeb95c3e849c3a21
> 
> Fixes: 79310d327586619866a672fbaecc5682a33a0937 ("arch/arm: add support for thumb(1) mode")
> Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
> Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>

Thanks, both patches applied to master!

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
