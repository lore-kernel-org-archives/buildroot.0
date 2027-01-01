Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57F29606A697
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 22:32:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=SGx1mLFN
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2BA7D60639;
	Fri,  1 Jan 2027 22:32:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wbfq6zprsK3V; Fri,  1 Jan 2027 22:32:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 52ED260622
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798842756;
	b=i8fEwaPhNnca9DZIwcAMLFQJ16Y/2GTUQ4SE2RvN+trXaLEQhuG594atHIwMYi0bxVWj
	 3bS70N37zOLdsPXGn+cjjtUG9lijkaouEflymIkqO+Es9wAo/eg1GuBrd01cyL8T5xG6q
	 OYrEWkA2mBwdBp7s0oIkEFYV0n3Wr3L2KxFwIbM7jlqyz+JSvZLk5Mieajv7/sSOkpSVJ
	 kU9SN2CD2HjwW0JvmyJf9k9qi6p3xWc9Kbq7IA4WNqzEoCDwC9FDvgcDPB+XwFo/rUdBi
	 CPX7aimy282ee7412eV7SE7TXH1Reo7g0Aabv6+7oDETtWekkq+1XeMIf7cdeCCizpg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798842756;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=R0QxSXFf5FtJxlEzj5erQxAdM6js17iqsq/7BTk8f+E=;
	b=GghqHnbdN5odzc+mTHnhJUHOfjtmATYsnbqPpF1j8oOHRlJFo7NFrzkv8xpjIeo0ZzHa
	 6p5YvuB7p7BOn/PQVcih0Z8ZHuxta37lQznpReQAmkQv23WewCqOOlYbmoeDYnQMkLyK1
	 MEFnlK0UiGfitqoLzVF0/RFkKK0GtwkcCylWd3HuAycLWZbJCuXZLWYREkzfK86LQLlck
	 ZKXlcKly3xHy2qBRsiDViRAuOq0pmTeVoc2sDKgllHsg8l1+NA1Xiisx/2j7uKhbN/14V
	 UW5DL7RxM+zlDG+fR+sN/gU/ud5hXtahnx64+suPhMUijz4WOtxD/FOLxluchO6Obfw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798842756;
	bh=R0QxSXFf5FtJxlEzj5erQxAdM6js17iqsq/7BTk8f+E=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=SGx1mLFN248zT373ybF6rRI81h1BJ7WoIZcHt/p2B5boLdWI8MVIJT0xAJY/LUhar
	 zvt/QUXRRtHUXFhkIpshHYJWEUAsKDibpHPOwxCvkMuVJ3PRci90ao3qVUsHdWJfAa
	 7oNdhSJ35iAbqhuB4QIWcb2oWAZh/5f/sxQ4zE5gVsr3YNico5uWEMH/jYZD1eltAr
	 SCJlMMvg45O/9vHuIdgSo3G+Z1pGshCk2dC1si38VvoUjKO0b73x9YA0lOuHX/yACx
	 dRjcfc6dXXdhnmUc7L15k0zYcEByZC4Hl71voafDCgImE1OIG/OwH9Pl4N0Q9SuCL1
	 /bx8mTQRJkklA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 52ED260622;
	Fri,  1 Jan 2027 22:32:36 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id A805B3C4
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 22:32:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8DEA780AD1
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 22:32:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MeXheezjF40p for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 22:32:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 074F8807D7
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 074F8807D7
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 22:32:32 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 2E1B8C63449;
 Fri,  1 Jan 2027 22:32:29 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 263B5608D0;
 Fri,  1 Jan 2027 22:32:30 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 144C211550051; Fri, 01 Jan 2027 23:32:28 +0100 (CET)
Date: Fri, 1 Jan 2027 23:32:27 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org, Christian Stewart <christian@aperture.us>
Message-ID: <azgpJgkdQKQwlh14@windsurf>
References: <20261113114731.394941-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261113114731.394941-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/go: cgo linking needs NPTL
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

On Fri, Nov 13, 2026 at 12:47:31PM +0100, Yegor Yefremov via buildroot wrote:
> Since Go 1.21, runtime/cgo implements x_cgo_getstackbound() by calling
> pthread_getattr_np() whenever __GLIBC__ is defined. uClibc-ng defines
> __GLIBC__ for compatibility, but its linuxthreads implementation does
> not provide pthread_getattr_np() (its prototype is under #if 0 in
> pthread.h), so building any package with cgo enabled fails:
> 
>   # runtime/cgo
>   pthread_unix.c: In function 'x_cgo_getstackbound':
>   pthread_unix.c:96:9: error: implicit declaration of function 'pthread_getattr_np'; did you mean 'pthread_attr_init'? [-Werror=implicit-function-declaration]
> 
> Make BR2_PACKAGE_HOST_GO_TARGET_CGO_LINKING_SUPPORTS depend on
> BR2_TOOLCHAIN_HAS_THREADS_NPTL instead of BR2_TOOLCHAIN_HAS_THREADS,
> so that packages requiring cgo are not available with linuxthreads,
> and the other Go packages are built with CGO_ENABLED=0.
> 
> This issue has been present since commit 06b2e496a0c4 ("package/go:
> bump to version 1.21.0"), as Go 1.21 introduced the call to
> pthread_getattr_np() in runtime/cgo/gcc_stack_unix.c (now
> pthread_unix.c). It therefore affects 2023.11 and later, including all
> currently maintained branches.
> 
> Fixes:
> https://autobuild.buildroot.org/results/e3a343ecfe4e2bed68f9de73b37e38f4087e8620
> 
> Fixes: 06b2e496a0c47b1fef55b0daccac1e62b41d7aac ("package/go: bump to version 1.21.0")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>

Applied to master, thanks! I've also applied a follow-up commit that
drops now-redundant NPTL dependencies from a bunch of Go packages.

However, it should be noted that amazon-ecr-credential-helper,
crucible, docker-credential-acr-env and docker-credential-gcr also
NPTL dependencies, but they don't have a
BR2_PACKAGE_HOST_GO_TARGET_CGO_LINKING_SUPPORTS dependency. Is this an
oversight? Or is their NPTL dependency independent from CGO linking?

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
