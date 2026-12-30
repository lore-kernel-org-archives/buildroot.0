Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 270E1606A682
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 10:23:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=UZMV8FLY
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id F1A5340518;
	Wed, 30 Dec 2026 10:23:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YPuXI43qpmeZ; Wed, 30 Dec 2026 10:23:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 1C9B740500
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798626208;
	b=gux9/UjYe1V1GSAW7zXgjkmrwtALTVZMEVuuL4df8h2I11wOO9M5m7HdRH+zY0xoZ8RQ
	 pJSpT2lcOEyhYoyaawRcxMV+iFV9dfD6lIJC64dKwxqyyOUiXeUqhwSvfaXnH00czSzG/
	 +OJoS2wTwb9v0aiLDxB6SVcyzr62cT4KtFlGn2gT9Cx+aiJfeP+YgqbGNGagESLpr52+R
	 stzElsuY6o0DxxkJ1t1ncK9fMHMm0sgNW9dmA8j6dgWEclc5QBxRmFsA0LnyEQcIXQ7Yu
	 7IiRmZztetAIOK/1nYNmy/bRT8PXg0KcFSONrOLPUapSqVTeuygII57NYc5OdZ1O1sA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798626208;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=WGYrRzUFvTStO9U8OoWZo7JkB9jtHFb95JFYaUrDe/Q=;
	b=eTRvaHzdnwKOUQxt53In6m4V6tgz9lGxIP1qYC8IZmq6m1HwPJfux40JK8jI4tYewsB0
	 xZ0nDfYODWUBUA+gFjlhIOGYj+n8er7bjA3Kn9tzMlTFWq7k7vwevG1yd5SUUujUe6Vh+
	 AwhljlJCmLh3WVpZFFHMcHHM8e9hj59ByjzIYevzFkE3WDpHf4lXzzHqbQ5GgSlIjWRye
	 GKd+DOnd/DIJEOPVnBGavUS0kVOB0hrg/PedjS8My2B8hlTiwGUh0ao1kJp0aZ0yDI8nn
	 4nkzqeuZAxIP7cEUnOnSE8HC1lIOCFiHWdKnGDYUPdfMSjJTezOUaZcEDpqzXN45J4w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798626208;
	bh=WGYrRzUFvTStO9U8OoWZo7JkB9jtHFb95JFYaUrDe/Q=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=UZMV8FLYn7x50UNmo3iA55+N+ucQyYTxvOPf0ZZ5Qv2LfgMDNk1zbTKWAM2CBSQqs
	 xmD2kAv8N6oAxn53aLfcR0oEI7ys+KHXEfdEnIMAofZlmM8v/hiNS+ytvKd+sUWBcS
	 vyPz1hcX2FeU3fhFzsTO2Mnj63Au2sPOyi4uEpF/AReJE+GzGV01E6EYWLL8jesL5F
	 YAr02bXeLb8VDkYmeIVjFPM5N/ko2T7ISItknxoI5V539Up/7x9i6L/ICc/NNNmAPM
	 4KINL9L8ZQ20NcN18C1RBkEnC+IEBr0WgjDBpkv//Yo0oKSETSCpbFGObjM5bWH6cK
	 Nz9Tp/8/6C1Gw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1C9B740500;
	Wed, 30 Dec 2026 10:23:28 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 5B8EBD7
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 10:23:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 58AA8404F5
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 10:23:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tviI5x-L6hX0 for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 10:23:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 5239840500
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5239840500
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 10:23:25 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 56C871A1CB4;
 Wed, 30 Dec 2026 10:23:24 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 1EA46604C9;
 Wed, 30 Dec 2026 10:23:24 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 9C7281155006C; Wed, 30 Dec 2026 11:23:22 +0100 (CET)
Date: Wed, 30 Dec 2026 11:23:22 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org, 
 Angelo Compagnucci <angelo.compagnucci@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>
Message-ID: <azTbllI_Rg22xf4d@windsurf>
References: <20261229231837.2073690-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261229231837.2073690-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/python-can: bump to version 4.7.0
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

On Wed, Dec 30, 2026 at 12:18:37AM +0100, Yegor Yefremov via buildroot wrote:
> https://github.com/hardbyte/python-can/releases/tag/v4.7.0
> 
> typing_extensions is now only needed with Python < 3.12, so drop it.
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
