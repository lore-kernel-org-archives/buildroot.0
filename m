Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AB45606A329
	for <buildroot@archiver.kernel.org>; Mon, 14 Dec 2026 09:24:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=i9lqTB9y
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 37ABD405C5;
	Mon, 14 Dec 2026 09:24:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AZq4ORnOXLvd; Mon, 14 Dec 2026 09:24:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2D753405EE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797240270;
	b=OPeLzRVYBeVAzgX66wMmwYValTM9XtaSvWG+azX/uuDq9R5qp1hjfNmFXxZGiWmjhOqC
	 2AAa1mDsXN5kOeSqyrR9f02csVEwAPKq7Shqo3osY9hdLnAD+MXsrExOpqFz0d9pC5yZu
	 4Og6IzYawf1szouN5WHgpuOhug+Mn9MOOSW7nu9ljgHlcMl2Gle7Dj/B1ED8dq07KvPrN
	 AlZLdRn8uAZA2NW7CEr8rWFsj6N4F8Zbgj/w0r1AYtf2zZb+9eoysJ08v6qtfEPAYTp1m
	 EB4jJU4pqFew4j4BJ7GYaLeoD0x0LX2/HLVhBpaVCXmqxLM5l7is51snpMA5uH28x9g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797240270;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=JBLNgvLAVsa24wK+la1RGG1O7kKoGgWR93/K2sos2UQ=;
	b=INmibniSlwzZU9/JcW7ALCf1Te1WkTrcydJAFhnqS/WH7CF7nhtvHyxxiPlfxniNg7hB
	 iQydnejQqVsxdIRA1GEpuvHAPBkWIUnft88wHi/8Y8WCv76obnt7b4RHDc5JrwlDyjBKK
	 vZ88bgtwOShbuorV7j7GSaaKqeH2AHC+2woHpS3/jo38M9Jn91W/OAQwxf6Vti4G2cIHj
	 F7I9TZyQ0YMmoRteCbBveVVSKtSKCfbgwZUHyAEMgLtxTIwn/hF/18RoHcl0I9QKUm2sf
	 VzoymmB0NJptMMJRv7fgIa5HWAjD/IENJLhoA2k6SuOTe2cIaTCrCWSmRJr0QKAt9Eg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797240270;
	bh=JBLNgvLAVsa24wK+la1RGG1O7kKoGgWR93/K2sos2UQ=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=i9lqTB9y4sVjh0eJ8T7DJ3naTDQWp4/ptSh8nFBzp0RIrFwZWjGK93bve5s2bsorX
	 KaCxvbP1YqYOOZk7HZtUXCazrPafawgBsQ3AIRkVtn2Lj5LLtT1ZDmylALSiWfox7Q
	 8lM0x3n+H6C9bnqtIsCJRMHITKd2rzC//zcjLxl3DlALv7rsmTqJ0fHaqhaxDxm95A
	 7EoJVai+Pv79ljYdDwUGbeygzvxEAUsHm4BfTpj82O6b310MvEdwwaJTD8H605PNcK
	 AkUreT+hhsY4T75BxeH0YdpFp1aH1FtH3jNXSf826/1FUKl6/20EMswrPrpYjCZwhm
	 Uyv+/ToziucAA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2D753405EE;
	Mon, 14 Dec 2026 09:24:30 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id AFBCED3
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 09:24:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A1C9D605DA
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 09:24:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dMkgSKEuURMD for <buildroot@buildroot.org>;
 Mon, 14 Dec 2026 09:24:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1E61160612
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 1E61160612
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 09:24:26 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id AF3A74E418A4;
 Mon, 14 Dec 2026 09:24:24 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 7AD4A60223;
 Mon, 14 Dec 2026 09:24:24 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id E1E9C11ED2B60; Mon, 14 Dec 2026 10:24:21 +0100 (CET)
Date: Mon, 14 Dec 2026 10:24:20 +0100
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Message-ID: <ax-1L76zGuYldrQc@windsurf>
References: <20261213181751.3366596-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261213181751.3366596-1-angelo.compagnucci@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [RFC] Converting the docs to Markdown,
 Sphinx and Read the Docs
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
Cc: buildroot@buildroot.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello!

Very good that you pick this up, especially the conversion to use Read
the Docs.

On Sun, Dec 13, 2026 at 07:17:51PM +0100, Angelo Compagnucci wrote:

> I worked on the "board documentation" idea from the ELCE 2024
> Developer Days [1]:
> - make the board readme.txt files easy to find, as web pages;
> - move the manual to Markdown, with a sidebar to move around.
> 
> With the help of AI, I wrote a Python script, utils/docs-to-markdown,
> that converts the documentation:
> - board readme.txt files become readme.md;
> - the manual .adoc files become MyST Markdown, built with Sphinx and
>   the Read the Docs theme.

Are the board README files then somehow integrated in the overall
Buildroot documentation?

> What the result looks like:
> - The HTML manual has one page per chapter, a sidebar and a search
>   box. It can be hosted on Read the Docs, which only needs a
>   .readthedocs.yaml file.
> - The make targets stay the same: manual-html, manual-text,
>   manual-pdf and manual-epub.
> - A Boards section is made from the board readmes: one page per

So this board section is in the manual?

>   board, grouped by vendor, with the list of defconfigs using it.
>   A last page lists the defconfigs with no readme. The section is in
>   the HTML manual only, not in the PDF or text manual.
> - adding-board-support asks for a readme.md in each new board
>   directory, for what goes beyond the minimal defconfig.

> Before sending the series, I would like to know what you think:
> 
> 1. How do you want to get it? I suggest a):
>    a) only the tooling (patches 1 to 4) on the list, for review. The
>       conversion commits are made when applying, with the commands
>       given in their commit messages. The hand-made patches (306 and
>       307) follow on the list later;
>    b) the 307 patches on the list;
>    c) a few big patches: the qemu readmes, the other readmes, the
>       manual. The manual one is about 640 KB, which is likely over
>       the list limit;

I would do (c). For the list limit: we can manually approve some
e-mails that exceed the list limit, so that's not a big problem.

> 2. Can the board readmes be converted first (patches 1, 2 and 5 to
>    231)? They do not need the manual change.
> 
> 3. For the hosting of the HTML manual, I suggest Read the Docs:
>    - it is free for open source projects; it shows a small ad;
>    - it rebuilds the manual on each push, with no work on our side;
>    - it can keep one manual per release tag, next to the master one;
>    - it also offers the PDF and ePub, and a search box.
>    The series already has the .readthedocs.yaml it needs. Someone with
>    access to the GitLab project only has to import it once on
>    readthedocs.org. Is that fine for you?
> 
> The branch is here:
> https://github.com/angeloc/buildroot/tree/board-docs

Can you somehow put online the rendered manual, so that we can have a
look at the result?

Thanks a lot!

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
