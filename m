Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5116A606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 22:46:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=hrTpTZrm
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C68B540B20;
	Fri, 25 Dec 2026 22:46:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id f0g1FS1wKdam; Fri, 25 Dec 2026 22:46:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org E8D1F40AFA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798238774;
	b=iy/nf+8JOV8KWuiTCQjT9Xe6tcoQKokhgodNx9W0r8cjg4BeusPLfNiRizJhzZ5J0CsO
	 aGYRhF/DnwjZLu6OQVVm0yiwFkJrXH9fLC5b/K52mnYp05OvvpHrp5j72unImxsxgqTNI
	 1pAO+8+yW1Hu3uum/KAJSzNbyzQoToDCfYlaAQShvYotPVUCj/c2Z5123nrX6gmNRX6Tx
	 E+todt6XxJXmzAjZqszhnBYnwdNGW0B43yjX66Zir4PFWWRFxbh5BHkloRWKXXApGIm+I
	 AoHE9MhrT9M1nPbHdDR8QVtrBTyOt4sqgifPMOenyFJGUtM63Mo+dkdIKGPlJvdtcRQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798238774;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=WZsze4h1iIQedG/nY7ZsLuWFw+X9tpfwOpK0Zqv/YZE=;
	b=ISClC30NfcVYx1vD/Dz/xtpUbU4eia7R/4wf6XCKiVj3ZZb4PwmIQDbuF8sSGW44iokh
	 HOGbdCk9hhYutyiKJvEmRtb7otbgWqGO864SMAvrYkZHLQwi/qPxu7Oc8IKE57Jxq8LXO
	 4AsJPfbT38Uvz0b7axRhj4WDFGiMkY5Z5zGxn6qzs4BOh2iCOFTEDO+FW0yslRM51ZhEf
	 CmRzLptDqwh9W45jV5JXRWPIXKt52rKtttXK/Ekzt/ZRuwDkHAkuxrZ2DSRPxMJyR216B
	 3tonSXJiEBMBBdn1hDM9Fns/Y/ZdBvgaMyl4JeCFYWrIRGuSIglw5Ep4e+iURdnj0Ig==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798238774;
	bh=WZsze4h1iIQedG/nY7ZsLuWFw+X9tpfwOpK0Zqv/YZE=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=hrTpTZrmX2XEwQ74Hf4Xgt6/Wh3HtcG0k6TP19lWxb743HjvxycY4LIleBdj/+ohM
	 KfQQC/vZWYMtvvIEedA5MvA+5cmyFoLHnU4ZBUUY+DupGsae5MzAitOTW2EUUMRn48
	 mtadbJo9/qsyJ6EyO1qql0FzQESEVfwFhwCQb+YEpUxTDq0nihw7cuVlp+cuX7Wztu
	 mEiiLADPw++N6eNf5TIEhTLEMP4DUV3feYJLEfhImQaxTtPfgcwdkB9w6tukwXuDdP
	 Vv4rGherBzlQdXpbD0BdwNXkQwXsEG2KyuGMhDBb8irR4Vy8N+anY3C+OyilqTfipM
	 9AzrnZCdVOAsw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E8D1F40AFA;
	Fri, 25 Dec 2026 22:46:13 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 291CA22B
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:46:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 26DD840AFA
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:46:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BH5XZYQM0I9E for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 22:46:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 3EE8740ADB
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3EE8740ADB
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:46:10 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id F350CC0D62C
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 22:46:06 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id D4494602EC;
 Fri, 25 Dec 2026 22:46:07 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id D637A11550051; Fri, 25 Dec 2026 23:46:06 +0100 (CET)
Date: Fri, 25 Dec 2026 23:46:05 +0100
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org, Julien Olivain <ju.o@free.fr>
Message-ID: <ay7yIrvR-f8Joifq@windsurf>
References: <20261106111604.1500074-1-angelo.compagnucci@gmail.com>
 <20261107152618.39702-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261107152618.39702-1-angelo.compagnucci@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v5 1/3] website/download: complete the git
 clone box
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

On Sat, Nov 07, 2026 at 04:26:16PM +0100, Angelo Compagnucci wrote:
> The copy button has rounded corners on its outer side only, as the
> end of a box, but the git clone command next to it has no background
> and no border: the box looks cut where the command starts.
> 
> Give the command a gray background and rounded corners on its outer
> side, so that it closes the box together with the button, and some
> padding so that the text does not touch the edge. Move the shadow from
> the button to the whole box, so that the two parts share one outline.
> 
> Without its own shadow the button looks small next to the command, so
> make it wider and its icon bigger.
> 
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>

Series applied to master, thanks a lot, great stuff!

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
