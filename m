Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A16D606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 09:02:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=DxPJudoc
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4177B80780;
	Mon, 28 Dec 2026 09:02:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kfbQcpE9mVE4; Mon, 28 Dec 2026 09:02:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 32DC0807E0
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798448524;
	b=Dz14GE89UzCPmWQImlWXmqgJ7xXRGiI4XX3fSBuY+7M76W4DoXgwMk5dJUH2ZHjmUv52
	 ly1r1+6jAaEEeCtEitGLFR8fpeSlwjRzzrI6IwlfHEnCjy9l9c7GFWy2m5fS74TpYFADr
	 Z7ebh+P/RzsPhIJ5oEaJ68lJl7GKI11HYWzYUlZwXXqNs0RN2ZvG3f5+2IxD8GdlKX3Qk
	 09bz/Zphhccwj62FkoOQrrGYBJ6VEaf9AwCbHNLZHRFx9DYT2qPHfPBedSVjodge+MW3t
	 sS9cv4RlKn8YwS1k/XPEqdCcBOaS4OG6JNUBMl4f3rhl+E6eR2ISpBd3N8teCFK4gpA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798448524;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=sXuK0Db0cLuakwQXRg61ZGKnxPnslF7vG763+APEdRw=;
	b=sQOtMUcwIDE6HY79O2Ysg0TTbaCQjoxW1jzH7nZTjkYxtu/cmS8taLU4OWrD0TE83eOL
	 ngFqn8IYOElLuVAzJ1DuL7Ou33nLwmgL4FqSgSD0Xi5e++XtiEUoTlUG1GNMBzDs4Yx+a
	 V+nklTAxsfjMsYglWwvxc7GMEd9B0SuOpI+LcWCmCIjloTtnRW1OvJ0dGN1f5hvzC40hF
	 1i1g+96c+0BKX43nGt/edApkQ+Hmn0iFrd2HzlLsMDkXkUlJoBFqw4g8TKeSI8fEznNGJ
	 neSbOMiqVve7pJ8ZhNxo0esIwr9C2b+OdDv0HM8IqhCVr+WVZyYCHZ28VMSDvPWRZ3A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798448524;
	bh=sXuK0Db0cLuakwQXRg61ZGKnxPnslF7vG763+APEdRw=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=DxPJudoc7/aQ1JiT8qwLj5iIPK3vn33IpcJmLr0av0iV7Rfz0JYOXPipfDShJU2XZ
	 XZkhwQKxslLfJ0uliikp5tsgej6pv6PGN3uSEoa6UKVLtxpxbCC3LlhJhM5Umk8jW+
	 j+vL5PL78NF78qts1QXE/VzWHTRCwSyg+FN0zD5Sx759qfzZT4Rof6mP3L09LE7J8u
	 RYSwFJg25Y9ABoB26A+OzNZtafu1yKbmWsK/L+UaXc5/86lIu+PxtKxZ3TBwlWf19t
	 rfpTSs+2VFSTZbDVwmw+z+cZHy7/UrRjUiSwFxPksdPJ4hsy46S27QWpMrkqFmkeas
	 lb/4WnxB+FuFA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 32DC0807E0;
	Mon, 28 Dec 2026 09:02:04 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 79F4D2A8
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:02:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 77501400CE
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:02:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KeDqpf_6mmea for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 09:02:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org DD1364008D
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp2.osuosl.org (Postfix) with ESMTPS id DD1364008D
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:02:00 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 0907F1A1C76
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:01:59 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id C1AA560776;
 Mon, 28 Dec 2026 09:01:58 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id DE1C411550051; Mon, 28 Dec 2026 10:01:57 +0100 (CET)
Date: Mon, 28 Dec 2026 10:01:57 +0100
To: Jun Yan <jerrysteve1101@gmail.com>
Cc: buildroot@buildroot.org
Message-ID: <azIlgGbjG6S01y4x@windsurf>
References: <20261228052557.1336035-1-jerrysteve1101@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261228052557.1336035-1-jerrysteve1101@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/fastfetch: needs dynamic library
 support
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

On Mon, Dec 28, 2026 at 01:25:54PM +0800, Jun Yan wrote:
> fastfetch defaults to BINARY_LINK_TYPE=dlopen, which includes
> <dlfcn.h>. With BR2_STATIC_LIBS=y (e.g. a static uClibc toolchain),
> that header is not available and the build fails:
> 
>   src/common/library.h:13:18: fatal error: dlfcn.h: No such file or directory
> 
> Add a dependency on !BR2_STATIC_LIBS and update the comment.
> 
> Fixes: https://autobuild.buildroot.org/results/90cc8c3939e5bd3b1af5f831b49a4bdfb1f9bc29
> 
> Fixes: 2c25aaddc430 ("package/fastfetch: new package")
> Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>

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
