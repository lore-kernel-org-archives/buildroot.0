Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE7DE606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 16:50:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Emg8bI8x
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2770F60866;
	Tue, 29 Dec 2026 16:50:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lOrAv78gTboM; Tue, 29 Dec 2026 16:50:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 22C35607FE
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798563011;
	b=J56FNFyvUP+19uUu/huJHTScw/MxpkcusJAQ8losby9k4XnC1+f78YDAY+ug65Jrrv5s
	 7F5hz2ecRZIAT1tqdWzEApyLBfJ3vfMkcC0orM8sYcvDwC5X+1i/08SNyfAGYj38m82bX
	 hrfflBuEO344Ebn0ntaVBT90N+WJGRSsVdNT1/kfjRIwDn76d2jql7ULNvWtvAJDjLSNL
	 NXmsisY4W74qGCPjwOikzod1YouCM9BW8rSYWnTXcmiP/8s6g9EvgNaIT/MyQCSqOa9tc
	 jWsGn6WaVcj7eY96WQVqqDFuTq4XYdrdST6BFE4A+n3WycmvriWMkT0MMDBAByThcdg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798563011;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=fOOO2iMb8/3r+PwzrcNofKiduOF6LUZe13d6hkzH0DI=;
	b=gelz+UYmFIqhvrPmRHuU9hKH3GDj+wDJ8fDFWeykt4I8QuiimX8xsFt+AyDDhyE2ZoVe
	 iOPVx6InteLpooyMEuOTi1ugMfE74Q45iSS+kZ8kWTBF0QXgAF+Svqcqp36JZ2yxlx0ZB
	 Mo085mNmxrIFhbI6Gq4N7FQO+aoxJnocSyfAIfu4w1f8SsNMzE84Li/26p5XSYGVWx0TC
	 jm20DOrBvxYx6Ztq8gpz6Xk3Z8Xqf4imt02v3uTZSd73I7S5qrMKLWrvxcaREZu+HUxjF
	 ppmQ+nddPce/789EiLZtOSex4/ld6ogNCvSt6bIk4gvDRuwXIXcZdgw2nS2a5DWunQA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798563011;
	bh=fOOO2iMb8/3r+PwzrcNofKiduOF6LUZe13d6hkzH0DI=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Emg8bI8xNjUPRFyuG5J98QCzkjGLPooqXsmIDTvvvH8PhHW9BnkBqlSo9MZVN2LUC
	 YSg7vsuJMVTS4jMKPfpW3wSGMzK0aVxNLwiIvrs6hQtJJZEsW+gu3kx2/19nrZOGMd
	 fQYE6LgZue6eokarQILVS27vxGoV6inNLd5x+poIZrjIScRE6dz2FaSAPVIvXyp7sX
	 DQ+pn+RGpSJC7BvuFlU/zedQwlEpQt2z1Zek2BLsIqDJzxyWug+6ZO39afKUVoSBhE
	 LlXeNIeIWASspeB9cIAYfuF0ZLY7KZGtbx+JKdWxbEONLNAUvUkMRnB2XCPWiXmkTn
	 3goz5ChN68TgA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 22C35607FE;
	Tue, 29 Dec 2026 16:50:11 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 1426A296
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 16:50:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id ED95A607FE
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 16:50:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id d7dzP9zCbF1v for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 16:50:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 638D46079D
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 638D46079D
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 16:50:05 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id BF07AC17B6A;
 Tue, 29 Dec 2026 16:50:02 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 527A260772;
 Tue, 29 Dec 2026 16:50:03 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id D574F11550051; Tue, 29 Dec 2026 17:49:55 +0100 (CET)
Date: Tue, 29 Dec 2026 17:49:54 +0100
To: Andrei Cherniaev <dungeonlords789@naver.com>
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>, 
 buildroot@buildroot.org, Adam Duskett <adam.duskett@amarulasolutions.com>, 
 Adam Duskett <Aduskett@gmail.com>
Message-ID: <azPkoZalYsEMvbYu@windsurf>
References: <20261215022635.3586265-1-dungeonlords789@naver.com>
 <20261227144116.80740-1-angelo.compagnucci@gmail.com>
 <azGR_caTiHBvOmD-@windsurf>
 <1e4a9955-f864-475d-bb0d-048f3948083b@naver.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <1e4a9955-f864-475d-bb0d-048f3948083b@naver.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 1/1] board/mender: switch to edk2 from
 buildroot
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

On Wed, Dec 30, 2026 at 01:40:31AM +0900, Andrei Cherniaev wrote:
> I see status "State Changes Requested". For me not clear what it means.
> Should I make any changes?

Yes, see the feedback from Angelo.

Thanks!

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
