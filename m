Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4905D606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 23:09:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=fzFB5IDP
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2159760639;
	Fri, 25 Dec 2026 23:09:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eS5xm4uTRLaA; Fri, 25 Dec 2026 23:09:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 291EF60649
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798240160;
	b=X0DnlsSJqsZCOqqUlg5S0xTz9fyCWFQICZbcGW6cC323LXZoGpK3N7LnU1llAGRZLNbj
	 hYcicYp0/dfLkyUfEjd43wqnNcC61wSwPL3zH/ktBSct9KHhInL+sd1wQY+HbhOzt1lsL
	 3yTcGMONwQz3Rz7UrFZQXUUQrVJfAhCklGNthGoRZhhPvHqeryGn+PhAV1e99AWLlVbzh
	 PjYl02/HkYEiRFIEeSlEL1v7Iijq89rOVDx1zDFb4gcS8gUXx7Jwv5GM5HbvtZnoBk614
	 HH2d23tFK2G2WB7WGI+AueU9BA+iDQ8FUsMJY3ACAQHjKdDkYUUdzAxXJdx+Yykhodw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798240160;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=m067rgaSKTtECS10XwLMjOWSqlqrgiTSF9xt5W2Un8Y=;
	b=Hxeg6XHG+h23EGnOGEqDGNStf2JN3Ic1K95ued8icQQy4bicTkEeclBeHnqaoA1n6tuu
	 Kitc5Y4KHlXKp0OBfs2UTw+AkdrPp5QyiXxx5tJn5aRFY2WUjKvZu3zrmsWrCJridhg4Q
	 y01Hmlvcu7cIch8VSpBpW8UYZwfprYhKgI48xfmvUa7+eRBbQNLDzWiwmTFK/AgwpFNar
	 eJ+dKebi458CTL02KCP6zFGdsN2rpScHOQCZW0n0SFhRaNaxldm88t2Y80zeT5oK14reJ
	 OK7WQZmD/Gbia66n80M40kXh5Tn9w3oqfK5tJGzqGYqS1f3fZAOsKp1QLpnEbzaShpw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798240160;
	bh=m067rgaSKTtECS10XwLMjOWSqlqrgiTSF9xt5W2Un8Y=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=fzFB5IDP//t7Gw2+yF/V9e4fQ+mdfv6gB1YndYYh8KJcRiYHQ2pDNnpucD16EysKr
	 OxTrms3tHMVbfMvMEWWVigzBJEUVpugqpQUWNsoWYzmqJs4/qvbfcN8lic+rxtKne+
	 YyaAPo9synIrTNVZtjyfyPiQrxCx1LShv4rQ09xGhgSlNd646srG8msfYV2wS/2JTZ
	 FLwuB0NSVD+5Cv7DbPDODsdFj6Z4D9nEWxyYpb6PXe3iL4Xc8OJH0svoIGIG7UJWLU
	 MjzzSybWHpNq4Elb9nEO0l58iCzzr5dAZ/fRbQaO2nOeOAE5V5kIxG2kBAUIpL52uk
	 B9pFlQeOHfeCw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 291EF60649;
	Fri, 25 Dec 2026 23:09:20 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 70C052FE
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 23:09:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 56B4640642
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 23:09:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xRPxaqmgUP9w for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 23:09:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 7026340639
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7026340639
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 23:09:17 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 7EB591A1C1D;
 Fri, 25 Dec 2026 23:09:15 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 40373602EC;
 Fri, 25 Dec 2026 23:09:15 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 4376311550051; Sat, 26 Dec 2026 00:09:13 +0100 (CET)
Date: Sat, 26 Dec 2026 00:09:13 +0100
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org
Message-ID: <ay73U4CKcoPlP9KB@windsurf>
References: <20250820163921.1968030-1-angelo.compagnucci@gmail.com>
 <20261030091538.1773417-1-angelo.compagnucci@gmail.com>
 <20261030091538.1773417-3-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261030091538.1773417-3-angelo.compagnucci@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v3 2/5] package/libcupsfilters: new package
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

On Fri, Oct 30, 2026 at 10:15:35AM +0100, Angelo Compagnucci wrote:
> Since version 2.0, cups-filters has been split into several projects.
> libcupsfilters contains the library and the filter functions that were
> part of cups-filters 1.x, which the remaining cups-filters executables
> are now thin wrappers around.
> 
> Since version 2.2.0, libcupsfilters is written only in C: qpdf and
> Poppler have been replaced by PDFio, and the pdftoraster filter
> function runs Poppler's pdftoppm executable.
> 
> The required dependencies are cups, lcms2 and pdfio. All the other
> features are optional and enabled by default by the configure script,
> so they are explicitly enabled or disabled depending on the
> configuration. Ghostscript, mutool and pdftoppm are only called at
> runtime, through their executables, so they are not build dependencies.
> 
> BUILT_SOURCES is emptied, as it is only used to generate an input file
> for the tests, by running a program built for the target, which fails
> when cross-compiling.
> 
> The CPE vendor is openprinting, as shown by CVE-2024-47076 and
> CVE-2025-64503.
> 
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>

I've applied to master, but I have two questions below.

> +# BUILT_SOURCES is only used to generate a file for the tests, by
> +# running a program built for the target.
> +LIBCUPSFILTERS_MAKE_OPTS = BUILT_SOURCES=
> +LIBCUPSFILTERS_INSTALL_STAGING_OPTS = DESTDIR=$(STAGING_DIR) install BUILT_SOURCES=
> +LIBCUPSFILTERS_INSTALL_TARGET_OPTS = DESTDIR=$(TARGET_DIR) install BUILT_SOURCES=

Could you cook a fix to be submitted upstream to make this unneeded?

> +# Ghostscript and mutool are only used at runtime, through their
> +# executables, as is Poppler's pdftoppm, always enabled.

I understand what you're saying here for ghostscript and mutool, which
are handled below, but I don't understand what you're saying about
Poppler's pdftoppm. Could you clarify?

> +ifeq ($(BR2_PACKAGE_GHOSTSCRIPT),y)
> +LIBCUPSFILTERS_CONF_OPTS += --enable-ghostscript
> +else
> +LIBCUPSFILTERS_CONF_OPTS += --disable-ghostscript
> +endif
> +
> +ifeq ($(BR2_PACKAGE_MUPDF),y)
> +LIBCUPSFILTERS_CONF_OPTS += --enable-mutool
> +else
> +LIBCUPSFILTERS_CONF_OPTS += --disable-mutool
> +endif

In any case, thanks for this work!

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
