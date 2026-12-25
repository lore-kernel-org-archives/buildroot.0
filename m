Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D03D3606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 17:19:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=XWkXx+9m
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id ECF0A40AFC;
	Fri, 25 Dec 2026 17:19:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id afbrJSB_d7NP; Fri, 25 Dec 2026 17:19:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org D3D4A40699
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798219156;
	b=DQ/kNEV5yByy3FbD6XW3LeMDKgdVaJgpqOfUWLaeSFqXwBtr/UXLgoTJdCzDAqM5FnoP
	 Bk1QueMAuO1SeIygnQz7W61dO6Eucp0Pabg9RKDo9mp0R1s2D8BzB4uJebrIMqf2uxfd7
	 P6rfDSuxffEpp5QuvW3RDxIqM/Pnuk3eeb6LJpM971SyM0IdBiBc84CqmVjdBBBzW92QF
	 xNIK/3UBBhX5oceo80tFvyYoblSJko/VZs7ybaQN8j8epcIqV1Y6FZ+W9wYpyAiSiPAle
	 HhURWqtfJwnBZb008mSKQO+dG6gItt65SUWYg6xPTYF4vYI90fgahZBqeD6G6hPpiPw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798219156;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Pb7XZ3OjAFKXXMlJGLlKdAScWf5Tv1kUcgv2xmIr4y0=;
	b=ctYgctQHVxsYPr42Jf3nTEXKnFjMYY8TSxcbpEsY+WaIMAlfQM2tLL1wqOd3/m0DRfgz
	 uK5w9UbJA1vICCxBPLKJpBau/W3sJPwl+wOFAoIPZjPaPG2uKhTALU8/ZV+m6StXLW/nS
	 YZQ6lG/2jiQtV/vMKRRElMDQ4FDBaa00DL5xiHFzVUD3v+4ZXF1C9jgZouDLW8DeyxA/5
	 v+5+CXPiCNajbs9Ap/8iLNss8YQkSG9l3FFiBxutEXKiUWL4X6TKKaSW2B1aBphapufEm
	 9RSJy+izQv0YKMuH4JW1zs4kWASwl5qaGnFIX6Uszz5YsC/JrGEx5F7VrNXNvo16IFw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798219156;
	bh=Pb7XZ3OjAFKXXMlJGLlKdAScWf5Tv1kUcgv2xmIr4y0=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=XWkXx+9mmVE0pfxwBVOLmD6AZ9MFbb75iW4HT5tLkP46gy22flXw0TtKuir42R6WF
	 G1ZfYkuDcv915e5evgVD+qbT/miXRIhnQFbN+B2b7FrNrQfEjuPGBdepXv2APxvZUj
	 U+AIxrKDr/wTXEbyty/bqternqGGhsw9SBP2ElnhaEv23Ik6UWDrZXD57RERqqK1DB
	 imxRAwiqeaeqP5y/E78UPyFnnyZxVfFJgGopJ/Kie2Jrs1EZ440/lCJE0U7Ul0wHaX
	 ln5cOU4+CdYYkzWE1ZJM2e7Ve16Vj1uzUciXthmfoAw/zYp3+E9cfMzH5fdn+KIGbP
	 X5/To0CnS01sw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D3D4A40699;
	Fri, 25 Dec 2026 17:19:16 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id C8B3E345
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 17:19:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id AEB61605F3
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 17:19:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id v5_nLisPD840 for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 17:19:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org AC71D605D6
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id AC71D605D6
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 17:19:13 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 0F9B0C0D636;
 Fri, 25 Dec 2026 17:19:10 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id CF446602EC;
 Fri, 25 Dec 2026 17:19:10 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 28E9D11550051; Fri, 25 Dec 2026 18:19:06 +0100 (CET)
Date: Fri, 25 Dec 2026 18:19:06 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Romain Naour <romain.naour@gmail.com>, 
 Julien Olivain <ju.o@free.fr>
Message-ID: <ay6lNcEbrDWna2Fj@windsurf>
References: <179821579308.2548516.7751258016221681472.br-5213@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <179821579308.2548516.7751258016221681472.br-5213@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2] package/gdb: don't pull in readline for
 gdbserver alone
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 25, 2026 at 05:23:13PM +0100, Giulio Benetti wrote:
> gdbserver doesn't use readline. Selecting it pulls both readline and
> ncurses into the target sysroot. When building an SDK, this also
> exports the two libraries and their headers to SDK users.
> 
> This happens with the Bootlin 2026.08-1 toolchains. With per-package
> directories, their non-wide curses.h can overwrite the wide-character
> header from ncurses, breaking the build of cfdisk.
> 
> Keep --with-system-readline so that the top-level configure skips
> the bundled readline, which fails to build with GCC 15 on GDB < 16.
> The full debugger still selects and depends on readline.
> 
> The server dependency is also present in 2026.02.x. Its Bootlin
> toolchains predate the regression, but SDKs built on that branch
> can still pick up the unwanted libraries.
> 
> Fixes: d98e15a3639d ("package/gdb: really fix build with GCC 15.x by using external readline")
> Fixes: https://autobuild.buildroot.org/results/159b64616a598c0840ecc13bcb9e1a93942fa691
> Fixes: https://autobuild.buildroot.org/results/079d251cada3c23047d9d0c64541edc72360a4cf
> Fixes: https://autobuild.buildroot.org/results/881061f4440d19f52b3981aad9f196dbb6205524

It doesn't fix these autobuilder issues (rebuilding the bootlin
toolchains is needed), so I've dropped these Fixes: tags.

> diff --git a/package/gdb/gdb.mk b/package/gdb/gdb.mk
> index cfec0585da..3fad2e2ae3 100644
> --- a/package/gdb/gdb.mk
> +++ b/package/gdb/gdb.mk
> @@ -171,12 +171,12 @@ GDB_CONF_OPTS += --without-mpfr
>  endif
>  
>  ifeq ($(BR2_PACKAGE_GDB_SERVER),y)
> +# gdbserver does not use readline. Keep --with-system-readline to skip
> +# the bundled copy, which fails to build with GCC 15 on GDB < 16.
>  GDB_CONF_OPTS += \
>  	--enable-gdbserver \
>  	--with-system-readline

Can you send a follow-up patch that factors out this
--with-system-readline option? Right now it's set in two places: when
gdbserver is enabled and when full gdb is set. So basically, better do
it unconditionally (but keep a comment somewhere that explains that we
can set this option even if readline isn't actually brought as a
dependency).

Best regards,

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
