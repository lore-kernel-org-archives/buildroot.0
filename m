Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9683606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 18:24:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jEFw5kEg
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8CDF6406DB;
	Fri,  1 Jan 2027 18:24:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id azQJ3HpHP9uH; Fri,  1 Jan 2027 18:24:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org AA35B406FE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798827859;
	b=sD9V0t4L5jmlpRge4TCdX8LJ1igYlgCjB1ll/woUKOCbfbOGI1V7tLOwb1sikAdD+N0J
	 HnA3yG+hfUEfS/EIe2LSwuwo6AvCzaP0vkTdWzsA83ZFO7z0OwCOFTILd92PnU19mSHqR
	 szno53J2cLGktfYbPhbUBt0A9pMc9z+92psCPsXp/DQE97fqNPVkLuy841TJmlQbOmc3T
	 HCX98QaC+ClsCGP/lwlUPZ9arsQ0xJIfAwpaaaFKwTcyUuMYPaXyJKHvDYzxagApBAim2
	 ed+VYZH4YG6BzhsD3/hqkGHZ0HdcWdhHaCnEEyjhzpJJWxaZE4mhews9oLf+biwafXw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798827859;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=/rrGi+0d2FCOBWK4r/DIAlb+vm1qJouumLspbLwF4YE=;
	b=jxcr6rIpb2ShQSBUMvf7KhPnadkMsJKahYyvsdMBWkLY0jIW/Dpv26VF5wemPtnJFouH
	 z0WJMxIc0FW21O3vaqrQ4vAau+dVWuGS6saQGe/MHqn+9/2OvFbgw08S9lk1Dr9cp90ry
	 P8umg6PkR0HMs/0AKhsao6vtnUUzk4FaRG6+AfxMbIq+LQVe2wnxGAKMUW2jwxOU9VOuW
	 4L3kINeb1Kwmkgzt5UKNbgELpeNIR1f8Hwmo2nnPrdPtCzzRgoWyg1C1DZEZSngsrTpG3
	 AdBOYunvqp8u8iXuTu0lilv6Tcv9co3dGvnOFMvU7XJ2X9msGCpFwH/RIgzberAhvkw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798827859;
	bh=/rrGi+0d2FCOBWK4r/DIAlb+vm1qJouumLspbLwF4YE=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=jEFw5kEg94mThbrQsNBWwdg4Utg+ZmmT4q4+HnAIXHUZiFKPEmTSZdviOfmAReBf6
	 tDqgYrl9LyJwBDpcd7dNbCkmJ6HNL7D+ynjAR0S5gTeDPYAV5dJFu/brTIN0shZx0n
	 s2N/5iuTSla+xIjQJiDH3NSgc+wji3cHT6mSEUuENYfLZCCRbXnnv+F975AyfuHlFb
	 eNzOLckNxSEIUBvhmBrywROHygBDYwI2Fiiq2/aDm1/m7jkdHRKY/U42/Rd39fvqvT
	 zCRvV204mQthC4HmbfKikcXu2KoKQb9M1NkoZPGPNYSaAzO2cRTiETYv2RkSRCc5ik
	 /rTNKsIJXIJXA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AA35B406FE;
	Fri,  1 Jan 2027 18:24:19 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4F702D2
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:24:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 40FE640076
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:24:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3fQ0_1Iz7lJA for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 18:24:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org CE863402CD
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp2.osuosl.org (Postfix) with ESMTPS id CE863402CD
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:24:15 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 422C34E4051C
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:24:14 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 0A1E6608D0;
 Fri,  1 Jan 2027 18:24:14 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 4A24A1155006C; Fri, 01 Jan 2027 19:24:13 +0100 (CET)
Date: Fri, 1 Jan 2027 19:24:12 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
Message-ID: <azfvSZxI1H8zp956@windsurf>
References: <20261222083950.198742-13-giulio.benetti@benettiengineering.com>
 <20261231151626.2497602-4-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261231151626.2497602-4-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2] package/kismet: fix build of the rtladsb
 v2 capture tool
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

On Thu, Dec 31, 2026 at 04:16:25PM +0100, Giulio Benetti wrote:
> capture_sdr_rtladsb_v2.c uses stdio functions without including
> <stdio.h>. This only works when kismet is built with libwebsockets,
> whose header includes it. Without libwebsockets, the build fails:
> 
>   capture_sdr_rtladsb_v2.c:143:9: error: implicit declaration of function 'fprintf' [-Wimplicit-function-declaration]
>   capture_sdr_rtladsb_v2.c:143:17: error: 'stderr' undeclared (first use in this function)
> 
> Backport the upstream commit that adds the missing include.
> 
> This capture tool was added in the version we bumped to in February
> 2025, so 2025.02.x is affected as well.
> 
> Fixes:
> https://autobuild.buildroot.org/results/32ed268c837efae6be3efad2d9c0af469677706b
> 
> Fixes: 65503c219def ("package/kismet: bump to version 52bcb902e36b2df1562cfbe644b113362248d029")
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
