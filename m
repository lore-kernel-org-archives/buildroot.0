Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C2F5606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 22:00:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=rfcaM+DG
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 137E8605F3;
	Sat, 26 Dec 2026 22:00:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iuEdw8EiWzHW; Sat, 26 Dec 2026 22:00:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org D8EF0605FA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798322445;
	b=kS2MrLsiqeABEoKSdsjEGil5Z6/7mJfxmr2YpA7Nuvl4T98JfW5FeuTFuOh5lQyaz/kb
	 S9ktgt2+qSEA3/O0zRr1l+cP2siH/xx5G0Sd+RSgWnY9zs4Z46N7r8006ihU1CRuAMp2T
	 fu8myBp4R3hfNOT/s579DAxNpLxXsXKau6VPHIeb45H3ip5i4IGDMd9xxmDnlPGBKiW8t
	 QgCqznSaJquye55CyY4VCUIOuFt7R2+iKmyrw2RFBv+bFnSUOZMlUZPz47FCOU64QxmdU
	 EycZUQjLqUdn0+W30i9XvFw86PCdXIvwn0jwhIzt6ienJoqFPqi3NxVLiRNQIkTDYRg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798322445;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=JQ+9RE6eR8acAeiMVfQ131ahvVmXlH0SXvNWE+GHyXc=;
	b=qRUMIUsquu5BHov/Mawjzum3khXWOD47bD8WtSbzNKNmlgb9BaNlZeWaEMTrvnWSapbM
	 1Np91jnE0TVbitQgDg8WM+E+KPDe7AY4GGs9tFpYB1RXoFCmoieVWJuGQo+8B8yPa1evf
	 Nxfxr8z3ci7SgC9UM6RzcM8OllBW/x6og5PgPjzPZnOjypAFTLPDtqre0xE/f9PTln+ba
	 UI4G60cgv6cwEy5prBnilkjg5wfhwEytv8ZDunIpLjbh8j9kHNmYvQWycxtIuuoHIiKav
	 zSNPXSPQMsYvq3AzIy6u4qEBfGFEZq96XKYFVaazW1+uBeGxWFIkQuZa3lOsZSs83fQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798322444;
	bh=JQ+9RE6eR8acAeiMVfQ131ahvVmXlH0SXvNWE+GHyXc=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=rfcaM+DGpNcCN6e8pwWY/8vVVkSwaUuWaDWVCEQc/AO65F4xTxInOtDE7su51dVFn
	 kH7UKGVE8CWQnoppndlWSs8d2kmMtt3SiymQgoOY6lcuAZF3567MmSxfEpki1sNX2P
	 6MY94xNbk6WVUkb/hPUBrkVlLGr+SwB4b+I47waK9nOZ5uJoLYaNTBQS4U/rNGvjB7
	 QRKoypN7m24bAGivc0U6ILnhyDIjKyX2kfnPelWt6bVctf02wcZK+V1/KY+2OJ99xE
	 iUmE/bWooVH1r+A0pQdvjczxSSvqLgSAL1cYbg24Vt+ExCkFe3JbkRsaKYAhJMfZDA
	 JxbKfAyaCRH+Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D8EF0605FA;
	Sat, 26 Dec 2026 22:00:44 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 20056266
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 22:00:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 11B7D80BEC
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 22:00:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9THyjQACgT-V for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 22:00:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 28A0D80AC2
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 28A0D80AC2
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 22:00:41 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 425C74E41AD5;
 Sat, 26 Dec 2026 22:00:40 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 023D8608A6;
 Sat, 26 Dec 2026 22:00:39 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 8285111550051; Sat, 26 Dec 2026 23:00:38 +0100 (CET)
Date: Sat, 26 Dec 2026 23:00:38 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org, 
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Romain Naour <romain.naour@gmail.com>
Message-ID: <azA5ALHteUBDO6-x@windsurf>
References: <20261111131926.1182237-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261111131926.1182237-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/binutils: fix target build with
 static-only uClibc-ng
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

On Wed, Nov 11, 2026 at 02:19:26PM +0100, Yegor Yefremov via buildroot wrote:
> Since binutils 2.46, ld/plugin.c is built unconditionally, even with
> --disable-plugins (which Buildroot passes when BR2_STATIC_LIBS=y). It
> uses dlopen(), dlsym() and dlclose(), but uClibc-ng does not install
> <dlfcn.h> when built without shared library support, so the target
> binutils build fails:
> 
> plugin.c: In function 'plugin_opt_plugin':
> plugin.c:252:23: error: implicit declaration of function 'dlopen'; did you mean 'open'? [-Wimplicit-function-declaration]
>   252 |   newplug->dlhandle = dlopen (plugin, RTLD_NOW);
>       |                       ^~~~~~
> plugin.c:252:39: error: 'RTLD_NOW' undeclared (first use in this function)
> 
> Backport upstream commit 2de4446d9090 ("PR 34985, ld fails to build on
> hosts without <dlfcn.h>"), using its cherry-picks to the 2.46 and 2.47
> branches. It wraps the plugin code in ld/plugin.c in
> #if BFD_SUPPORTS_PLUGINS again and provides no-op stubs otherwise.
> 
> This issue has been present since commit 101997e334ef ("package/binutils:
> add support for binutils 2.46.0"), as upstream commit 7e432e93f8aa
> ("Limit BFD_SUPPORTS_PLUGINS check to plugin.h and targets.c"), first
> released in 2.46, removed the BFD_SUPPORTS_PLUGINS guard around the
> contents of ld/plugin.c. It therefore affects 2026.05 and later. The
> 2026.02.x LTS branch only provides binutils <= 2.45 and is not affected.
> 
> Fixes:
> https://autobuild.buildroot.org/results/ee94fc7c8d5d76a8f359ee35fb03bc6dfc82986c
> 
> Fixes: 101997e334efcbfd9bde3100ae75400177cfa56f ("package/binutils: add support for binutils 2.46.0")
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
