Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D85D606A68B
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 22:19:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=FXJxDJwA
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4862660639;
	Fri,  1 Jan 2027 22:19:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Y2S3P5l6tY6k; Fri,  1 Jan 2027 22:19:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 5B99E6061C
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798841964;
	b=jsgpJ5YHBsPP5pfYX+zI8WBsMnyH2CO8O2poyIIqRwfBcukISBU5LBEMAlFXI84ycgqr
	 anF7Ue2fhn4wMbL5Lz3v0yxhg4G6Aun0cRc6Wd+QiPFYNp6s6RUvmrTAr9rUw3hPhOjuq
	 GV7xq+HDwLq2LL3ZbV+n64jcU9Z95YiomEtBYrDqN+mzluvcCujKJzhX8vyqMm61CPGfq
	 NxE1jRzhYkvhae/ejxSour+sWiew49cTbhNfQ9N/AG9CRxQNxLKfciiRlIHoMsnOo+RUY
	 HVMlBb5W+A5Y2mmNOW9OXSEtAKfmMI+e86+aD14016ZTHCZYWFu0U5xBy8lP0ZbxG4g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798841964;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=um6pndPk3bfW4azX3q52IZHjFZogu+lt4z+eJGyIwMc=;
	b=SdCVE8yq7Bz2oq04r9FDH4Il0Bo5Qfy67tOrk3FeGiU9hf5n/1qO4Rg9Ql7MS3y3k2aW
	 N6dMnVcvP24b4m5H17QeEak1ym1LPrs4CZVgZ4DaFZlDp9X2lJlqE9JT/CP5QxuOWAiEh
	 TiGoG6/xWbygs0fqs5BpAzkcsp2sSUEG6BuEh9fW1nqSKS9Sx3ZKozQa9c7xBS9jpMzqB
	 gOteCKQ8t3x0CYY2FAee0DHeoa/HcUMad0b9NvhIYdSrKnODkFFwcv2fO47GX4rj8usMC
	 TTw1QVlM1QuPA6IomTTkakq9BcOLZFjXt+IuN3peSYhwXULNHE2ryq5iYmtezH8VggQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798841964;
	bh=um6pndPk3bfW4azX3q52IZHjFZogu+lt4z+eJGyIwMc=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=FXJxDJwAn1SSGVwnDzvZTeGZdJq3Yh2VPfb9stvjdvktU9VcsKIGxIXwIB296U6zR
	 lOMrvej11+fStYvuMx0YO72641E5POBfXI9ceYbBBfk0KIYlqMEuqCb06M0j/gd2BX
	 9gXztv90nolIiEFoVhwsooiEXtp43wGZcnzQ/0AXJgV/LA/29pUmUfo0hEoUO34i4G
	 nof82KXnokbs546/HEG3ocwI0ZYOgzh7p//9bAY+PTYpvV+lIj3Boh3uL/QTXeXfI/
	 EcOCkqZI3FYeDXhDcKNJv0Rw2ZtIIQlcBb0J8hANKTlEle94vq9f2hE/gdDNVSmzV2
	 89UxuireV74EQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5B99E6061C;
	Fri,  1 Jan 2027 22:19:24 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id C934AD7
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 22:19:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id AF7716061C
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 22:19:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UrSeGQ1IXrbe for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 22:19:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org E669A605B5
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E669A605B5
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 22:19:21 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id DF30C4E4054B;
 Fri,  1 Jan 2027 22:19:18 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 9E9C5608D0;
 Fri,  1 Jan 2027 22:19:18 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 811DB11550051; Fri, 01 Jan 2027 23:19:17 +0100 (CET)
Date: Fri, 1 Jan 2027 23:19:14 +0100
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org
Message-ID: <azgmSHIaDlnnEjcx@windsurf>
References: <20261115174621.3986836-1-bernd@kuhls.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261115174621.3986836-1-bernd@kuhls.net>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 1/1] package/strace: add optional dependency
 to ncurses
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

On Sun, Nov 15, 2026 at 06:46:21PM +0100, Bernd Kuhls wrote:
> Buildroot commit aa5e3eec6384cb73d902a4de3fffc279683ea5a5 bumped the
> package to 7.0 which includes upstream commit
> https://github.com/strace/strace/commit/19642150d613312dc4bed27695a83320dcd5133e
> that adds optional support for ncurses.
> 
> There is no configure option to disable ncurses support so we need to
> use ac_cv_search_tgetnum=no.
> 
> Configure during runtime test finds ncurses:
> checking for termcap.h... yes
> checking for library containing tgetnum... -lncurses
> 
> Configure log with this patch:
> checking for termcap.h... yes
> checking for library containing tgetnum... (cached) no
> 
> Fixes:
> https://gitlab.com/buildroot.org/buildroot/-/jobs/18033158691
> 
> [BRTEST# strace --version
> strace: error while loading shared libraries: libncurses.so.6: cannot
>  open shared object file: No such file or directory
> 
> Signed-off-by: Bernd Kuhls <bernd@kuhls.net>

Applied to master after rewriting the commit message to have a more
detailed explanation of the issue with the Bootlin toolchains.

Thanks!

Thomas Petazzoni
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
