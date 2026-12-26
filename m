Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D1AE606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 21:59:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=N1lrRnlR
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E66E5405B5;
	Sat, 26 Dec 2026 21:59:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dNYLEByhFvMp; Sat, 26 Dec 2026 21:59:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org E4E3B405F1
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798322345;
	b=UgS1AhwpIJShY3wuDb7hUagTvmDSgaa6cXXnXnlxCJl9P8f335yOd9AYsVoC/0LlUpyG
	 gulWIjZsYrNkGcc5dh+XFgCYFibNj7SNw3O3lPDhwiCu8tIZG+eu2YoS6SxSBE2RmfG90
	 cgSz7Flc5Oq2sri9RDtyuR7ZfQ7epuWU8PzRz/Iu/tt3kXf/uMf1py7uFYXV6K2OifAmE
	 pRCJFI8I17rtnColm3ZwqYWH6rW3jBTJAQQ54ya8XZfyrzgKu+3pItkjl2LbMDOgdAgoA
	 84T1OzRss0Jb8sT1dX29ypjZtcK576d5CmD2oKj5FgdGlApC0I7FeARsAF6B0yE/qdw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798322345;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=2RrRf2jfkKdJYRflaHsf0AFBVi7uslsXvMceFo55JPI=;
	b=ll/5lIpfFsb4mpSylTMExaJTzFRdx07Buq2sTb3rwSRO2zy2Mg89pdwbRWC50ru7Qqql
	 kfN3KavtyFT2cUi5GZRfvSnWhibDplXpu9j+gxR7fQ0En1bli4KojrPwVmmWBQ+pm20gZ
	 20Kpiyk0W2YOqEtXSRS9M8JQOMC2qxQUyxKcjc88sT+js9xNS6nLz1rC/3Y5W0lU8Y+x+
	 SsDo81t6oV2ZCsaA7hZE1qTxfz3abdIIDooih2gARJMYiedj12Kn7YRGqq5DYg5gQgR/e
	 AeLJPdxScF8GVS0zMQxsDvZKQLyC1ZU1nknT5N4KvaJUpjx+faxWjKej+5Owsx2vkTQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798322345;
	bh=2RrRf2jfkKdJYRflaHsf0AFBVi7uslsXvMceFo55JPI=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=N1lrRnlRO8IKf3cXa1vf92d8n/2unrCGu77bWvEmPsgVrzkq5eR3bb9XK+5e0pUtr
	 26iCGFJC8s9wMAaZwc0KwYlqSnTWzdDG5F6unHACcd2EjaXDjTqQnUvS1QfEuNywpQ
	 r4gAb4XnwWGI+PPsCebiWwCkx2gzWS2iG6BCy9PbL9l81OJsNN8Qit3C1cG6dfAktj
	 bU992wPZOdvuZb8j6f0z+BeB8bAkFGlf9+H7BGK1WJKwWiGNDXvM9RDmKSe65kfIT8
	 nBcNjS11+cdCoc7N13YtPKaxtlXdhtERNSAPhywfSHr2f65sjPaV95VkMi/OiLa3bp
	 BMaS5DFsTN9dQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E4E3B405F1;
	Sat, 26 Dec 2026 21:59:04 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id A91B949D
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:59:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 99C55405F1
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:59:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OzQX0n2KtTa5 for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 21:59:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 98153405FB
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 98153405FB
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:59:01 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 38BAA1A1C4F
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:58:59 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 0744F608A6;
 Sat, 26 Dec 2026 21:58:59 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 26E8411550051; Sat, 26 Dec 2026 22:58:58 +0100 (CET)
Date: Sat, 26 Dec 2026 22:58:57 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org
Message-ID: <azA4nZrVk9847T9c@windsurf>
References: <20261111092555.840672-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261111092555.840672-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/libmad: bump to version 0.16.5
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

On Wed, Nov 11, 2026 at 10:25:55AM +0100, Yegor Yefremov wrote:
> The original libmad upstream has been dead since the 0.15.1b release in
> 2004. Switch to the fork maintained by the Tenacity project, which is
> packaged by most distributions:
> 
> https://codeberg.org/tenacityteam/libmad
> 
> This fork uses CMake instead of autotools, so:
> - convert the package to cmake-package;
> - drop the hand-written mad.pc, as upstream installs its own;
> - drop all patches: the MIPS and CVE-2017-8372/8373/8374 fixes are
>   included upstream, and the configure.ac ones are no longer needed.
>   The CVEs only apply to 0.15.1b, so the IGNORE_CVES entries go too.
> 
> Add two patches:
> - a backport of upstream commit 9dd96b40c5ca ("CMake: case of AND
>   test"), without which CMake fails to configure on 32-bit ARM:
> 
>     CMake Error at CMakeLists.txt:86 (if):
>       if given arguments:
>         "ASO" "and" "FALSE"
>       Unknown arguments specified
> 
> - a pending upstream fix for the PowerPC detection, without which
>   PowerPC falls back to the generic, less accurate, fixed-point math.
> 
> The CMake build only offers a speed vs. accuracy choice and the
> architecture-specific optimizations, so:
> - the "Default" optimization choice is removed, as CMake always
>   selects speed or accuracy; speed is the new default, as upstream;
> - the subband synthesis optimization option is removed, as it is
>   implied by the speed optimization;
> - the strict ISO/IEC interpretations option is removed.
> Add legacy entries for these options.
> 
> The ARM assembly optimizations are disabled upstream, so the ASO option
> no longer needs to depend on the CPU supporting the ARM instruction
> set. The FPM_ARM inline assembly still needs ARM mode, so keep forcing
> -marm on Thumb builds.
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
