Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A178606A31A
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 13:39:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=koGMLrCh
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 16525606DA;
	Tue,  1 Dec 2026 13:39:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FRvCUMWgU1mj; Tue,  1 Dec 2026 13:39:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3E73E60730
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796132360;
	b=B3lFx1hh3L98xwmMWtIGBfp9p5UkNln6prcpCMQmkUBz3MqItsbqtesmPQCZpSCgowPx
	 pxxJsDRGpQk+Yop6TelVyn9l1IEeEikN2AYrU0XPrONXrZCMrKy5P2ZNlXZBPymZEp8dd
	 pYP5HDFp3Fom3xb6GXHsGvlGZd5gf/2OnCfvYjUw0ATTVn9KqXkMe1mSoaCscxwHxaIgr
	 79uvmNCnzb9b9gH0QvfvZnkJt3yfftiGAscJKtwDf0b4v0zG47yfD0ZDFs9d+PDwVykfL
	 r0chPDmT/UZubB3jFsSqWnbGlmkFS0P7wPLN/KqymI90htQEHMAIEEYD/yjpzRn+CbQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796132360;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=79bJgIu3+d7mIyW6kV9jwKinhKIRYf4K9W4ZcgsOde8=;
	b=LOI1Jy6p968KKqfF1EKAzh5/uETMPhiyU0p3UeXPWB6kk5YUfVV6VUlk2Z6UBMkxceqk
	 3khVRvkaEz1qFvoIUbnSi8RbN9KotF7ragtehx2iVyAuLwMRPT5RMCCUJxLaw3bTAp6XN
	 ZLkFCq9CyXvfvFZ+whfa2sV/sdZog54XcH40RfRcfnBv2R+071EO1HL2DrqSdQ8U6GPfc
	 qSyrKw3hiVP9aJc+/80RszMV4bgXVpcH9gvVINgkB2yr6zx+ljQwWLbfax4zT/crCmIqM
	 n5W88diQFmNRLLsiaxvFIXr9v3wAmdbg2Pw0gIrMEODjCuQQ1ZjEggt8Q5BnMLiDLiw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796132360;
	bh=79bJgIu3+d7mIyW6kV9jwKinhKIRYf4K9W4ZcgsOde8=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=koGMLrChSx3VlzXaoPc0pTuVqDUPxOZdFNhkftrTej+bhrFMkfAbwGYT/5u0jnqFi
	 VZ35pqh2GJ/jZfxcVgSz11w91qS3YaeVCz6/gXrhP0vG3zAzHEB3TwXYSbLpxIFL1f
	 tphmWe7aKAHontEVaLX9ImoRIxWopZYjAHfrEaGNr5iKpXU6qhD2h9gwLjwpNyEWq0
	 65kiY47tWR2L1hN80dqPC7uUUh1KAXro5ETxjjyZyG3Yd46+025UyA0jaqXBbGsFXA
	 nk/slgvew95G9gO5ZC6lO2kqjvRWtDhXTtkX6Rysj5gZEP42iW5dvp12LYDjalE9c+
	 8BhBopN44OEsA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3E73E60730;
	Tue,  1 Dec 2026 13:39:20 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 277C5D1
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 13:39:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0CFCE80F68
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 13:39:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8umzT6_3zs0x for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 13:39:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E253C80EAD
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E253C80EAD
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 13:39:16 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id EA21BC2B9CB;
 Tue,  1 Dec 2026 13:39:24 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 64D30603CB;
 Tue,  1 Dec 2026 13:39:14 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 5283711EA0A39; Tue, 01 Dec 2026 14:39:09 +0100 (CET)
Date: Tue, 1 Dec 2026 14:39:08 +0100
To: Roy Kollen Svendsen <roykollensvendsen@gmail.com>
Message-ID: <aw7NsaOit5-0_8jZ@windsurf>
References: <20261201130725.346386-1-roykollensvendsen@gmail.com>
 <20261201130725.346386-4-roykollensvendsen@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261201130725.346386-4-roykollensvendsen@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2 3/8] package/qt6/qt6multimedia: select
 qt6base-concurrent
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
Cc: Zoltan Gyarmati <mr.zoltan.gyarmati@gmail.com>,
 Christian Hitz <christian@klarinett.li>, Bernd Kuhls <bernd@kuhls.net>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>, buildroot@buildroot.org,
 Baxiche Su <baxiche@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 02:07:13PM +0100, Roy Kollen Svendsen wrote:
> qt6multimedia links Qt::Concurrent unconditionally since at least
> 6.11.1, but BR2_PACKAGE_QT6BASE_CONCURRENT was only selected by the
> FFMPEG sub-option. A configuration with qt6multimedia enabled and
> qt6base built without the concurrent module fails at configure time
> with:
> 
>   get_target_property() called with non-existent target "Qt6::Concurrent"
> 
> Reproducible with the following configuration snippet:
> 
>   BR2_PACKAGE_QT6=y
>   BR2_PACKAGE_QT6BASE=y
>   # BR2_PACKAGE_QT6BASE_CONCURRENT is not set
>   BR2_PACKAGE_QT6MULTIMEDIA=y
> 
> and:
> 
>   ./utils/test-pkg -p qt6multimedia -c <snippet> -T bootlin-aarch64-glibc
> 
> Move the select to the top-level qt6multimedia option.
> 
> This issue exists since the package was added (553c55e9bd).

Could be better formatted as:

Fixes: 553c55e9bd3cfa05cb84fa4cdfc5d25d51c3486b ("package/qt6/qt6multimedia: new package")

Thanks,

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
