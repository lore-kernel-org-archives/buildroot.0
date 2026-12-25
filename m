Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01CB6606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 22:57:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=m4WzQM50
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BBD4280A70;
	Fri, 25 Dec 2026 22:57:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8aXLF971ztlp; Fri, 25 Dec 2026 22:57:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 0558F809EB
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798239439;
	b=IKPwUdZD6GLZiXbXCoNXqrERx4AHtqEMxV9xUS6RZ7Y9ct0B8tmW9D7+O+karkYCEqXt
	 5h0jqgCO29/8VFMDkEIgREytUtY3qD8XdSSzV5TKcVVUMMPcWbz3zha7LlHcatE8X3+FW
	 3StjkeDDljYBRDXSsXyG059jLOLp9AzJmmmsvWOKLp5vu8t3SO57Dl3EoETY9U33cmaS5
	 22GLhyP9MH8pS72naBX+y2HHImDGOP9zHTjMYK4iwtxGonqiF+zcUfe2StuKgCQC3LvFK
	 Kf0lS98lS6bRT8RNNqgHg10pBtuSqwbUCh66Vkwvbs7nsLsRkUv/9l3/ZkKh5pnrXIA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798239439;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=PksEcEFOSHsSPRueasMBEJhcoCSey5xYUDFjPoWuGis=;
	b=EvyVXe3RpH7EN5X73e8BKkAn0rZnoeybXK2WspAb3AVqosdZG7BnMxUObCztVfE5chaX
	 ajuOGDTswQfmNM6g6+A1RjRwzunTmZ82kYXE8BuPyC8M8klg71iZO09JW7uTsEIkZJ5IB
	 F9kEpbFJ8ZBCW2ZIkOpiTFaO+rQrr18jFQjmE3zZ7zD2dL9zQL+H99lNO4zlrJw7Vfxr0
	 R4Ik/3/vtu61ek9cQsjEQ6ePZNKALU1i3HJ98nlypXcnzIx4tn4hbqsUhv7Snbaw3xT5F
	 nvLi2biMXj7Toeg6JP/c7Tlye+8Qvh9Zebys4AcoIC5pSz0IucEz+LmXEVcTt3hGLiA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798239439;
	bh=PksEcEFOSHsSPRueasMBEJhcoCSey5xYUDFjPoWuGis=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=m4WzQM50Sthil3STe9mXuRJcuSJi0COMBV21BVMKPukXCQDhB5fM7g2ZmQHCfjOY4
	 OchK2sChpgvCM918Ja3cL4Re5TqKrI8IzfyaA3k+JkVh3AD0cwNWlVtME4hs65O9JP
	 +Odm2fiiGRvxZYNtBV5kUDiFZ2atnVNMLQ/Xorx7sj7wB0fFEJCqTGeRifrpzmnlmN
	 tE1rnCqqURHsYXIy+afNWAug8q8i7vJGJInnfsnoCG5DNisZQHOLaQcOqeqfEJX9gG
	 xrVrlMut/rc452fqYUANmqRlMkejQgoSbbgc9S0FQfsNEjbH0t726hQzJWR9p6Rn7b
	 xz2kDBpGs8neA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0558F809EB;
	Fri, 25 Dec 2026 22:57:19 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 22BF02FE
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:57:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 08C0140ACB
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:57:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id avNUJKJW2d-V for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 22:57:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 2DF1540AB2
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 2DF1540AB2
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:57:16 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 5DF99C0D63A
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:57:13 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 1AB23602EC;
 Fri, 25 Dec 2026 22:57:14 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 2360B11550051; Fri, 25 Dec 2026 23:57:12 +0100 (CET)
Date: Fri, 25 Dec 2026 23:57:12 +0100
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org
Message-ID: <ay70xWgEkFF-2myV@windsurf>
References: <20261030120332.3169390-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261030120332.3169390-1-angelo.compagnucci@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/sam-ba: bump to version 3.9.2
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

On Fri, Oct 30, 2026 at 01:03:32PM +0100, Angelo Compagnucci wrote:
> Version 3.9.2 is not available on the Microchip website, download it
> from the GitHub releases instead. Use the build linked against the
> oldest glibc, to support as many hosts as possible.
> 
> Use the sha512 hash provided upstream.
> 
> Release notes:
> https://github.com/atmelcorp/sam-ba/releases/tag/v3.9.2
> 
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>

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
