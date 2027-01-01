Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BCFB606A68C
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 18:27:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jId9zyIZ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CAB71807AA;
	Fri,  1 Jan 2027 18:27:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vvvdMLz5gJGl; Fri,  1 Jan 2027 18:27:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 171EF80B3D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798828039;
	b=Dw7i14KLrsHIfjNYvv8hPNOn5jHmmJwOMFIoy9zzpiwzA8T4fNFIRsih/kOYaCfzKL5A
	 oAPfWfYirFuhmFnZ7qcOFBHSnuZ3vBthC+rvVQKAVK5gS80UVnIfMc9g99Ifg+clXbEEO
	 HqJ2R2TjeoGOfv7p5tj7jdmEHyHkMUSiEX0Ue2c5oJJIqd4kuoZ0Z0y1yASHt15H0gpQf
	 FYMC31J4XvKGfQDSuFLsrUtZvirXIyqFPwFVRkQrAaV8n9XYqza/RUeOg2HctUNmYg4Cb
	 C2ZeqwxNVpfTe2vJ3XNeKP+310Y1fogvVXu/sW2h2pCVHfAt37IWLyaVvadnwvvXhRA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798828039;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=ExN0tTgUUxlTbj5i6Nu8fKaC536ynzRgu/kiH+MITiw=;
	b=BvpUBarXNfxa9N65z6nv0GrlTx1BKIXuqJnu4XEgEmjlvRd7cM5R2Ivqt6w5Oer5y3pd
	 +tgTzCMGjjbj6OJyqWjvebiZjwZi+nQNIs36Mio6KKb/Dusl7/M7yFsfuDN10RWXehv7N
	 2MMbKOH/GMF8eTLVZdb+8ZuHpzD+ma7fHEAN6myd70V4eCeIoBn2nmoWqJaeh7hyXlyJa
	 0GS/NaJ3qbltDty5ZxYZWdl2MTzvEC5KqgZyvNKoMQ4XbTneE7pMCsT0M+NjhVFnEkxLJ
	 4fY2Jd8cnp6EOHSLZtxOLsftwTUZcCQAUOPXwnXrZ2pn9NqUl04EnOOWXoxWk7rYxZA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798828039;
	bh=ExN0tTgUUxlTbj5i6Nu8fKaC536ynzRgu/kiH+MITiw=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=jId9zyIZDPbPUxskQYqaTPl7Xppeg/axa3P5QsAIqL0MzOoHz+eM5Dt8mfW8qfEdF
	 JNMixynSebktJxWAQek6GHj3UY26Cceg6aCYvyQCBd8fY7dHGJ623+A6pAiBKsgkkw
	 W/sbfoxcfpjHQIO4uwi1AayiphGcwbV2Hm1tEtpHkjmc3qnwSJPlvxbMyHFMrBsrgq
	 Tiq0E0KqF4vPrwkK/1v8ulXYLZyveuT32DOZs0JU0QQGj5o9XvB6O4vTkgxUoBr9/E
	 t/c14erWtVj3fX9FluHBzvr6Vw/NruYDy9GXoYQpocWTe7FCfwjN7Tdbv4fWEHOa5o
	 3iV7mqimWHC3g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 171EF80B3D;
	Fri,  1 Jan 2027 18:27:19 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 78300960
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:27:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 5D5C960668
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:27:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7tOmaigdeRTd for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 18:27:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 6FE6A60639
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6FE6A60639
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:27:15 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 5B2C54E4051C;
 Fri,  1 Jan 2027 18:27:14 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 302DE608D0;
 Fri,  1 Jan 2027 18:27:14 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 32D5C11550051; Fri, 01 Jan 2027 19:27:13 +0100 (CET)
Date: Fri, 1 Jan 2027 19:27:12 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, 
	Francois Perrad <francois.perrad.86@gmail.com>
Message-ID: <azfv-rKn1LtW9AxG@windsurf>
References: <179873355467.890454.701684148976006080@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <179873355467.890454.701684148976006080@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2] package/lua-iconv: bump to version 7.1.1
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 31, 2026 at 05:12:34PM +0100, Giulio Benetti wrote:
> This release stores the conversion descriptors as iconv_t instead of
> void pointers. This fixes the build with GCC 14 and older uClibc-ng
> versions, which define iconv_t as long.
> 
> https://github.com/lunarmodules/lua-iconv/blob/v7.1.1/CHANGELOG.md
> 
> Fixes: 07f92eeb108d ("lua-iconv: new package")
> Fixes: https://autobuild.buildroot.org/results/5fc58503f5d00420149e53d933e20d273d2316fc/
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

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
