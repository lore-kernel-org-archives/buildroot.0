Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25ED7606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 15:28:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=k04e690J
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id F25FD40526;
	Fri, 25 Dec 2026 15:28:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yufgmg2mDi1H; Fri, 25 Dec 2026 15:28:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 1701D40503
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798212498;
	b=V6vviifFs5A1EB1hKbvv2nxJsR4pUt7wnM6f3WymmcFb6mw7UmwRjyu4ec7CTUpuRg+a
	 Z5fTJEr5lFa/Is73YZSfilBGhg+5dZmnNKIpxhzErelydwKeN6da1FOTz4AI77uRpRtWx
	 YnK0cqhZpHlkypnW8G7XdXHrTP0Py3c5s+MxAWpm5Mga7DSc+UCO54YLm+s01i6OcMQ/J
	 xCcU0+8qqFvZ5gop87uMxvFqhbEQtaJZClScTFCkpHpvHJYIdzmgOzd4JE7u58L4sIe9K
	 0mRKgXtGkr9wcD//7WLvNsEQxBfEQWe0VEQ2H21x7VCQvSOfVfCkUV8ITQ+2cGBZumA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798212498;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=nGUFp27pUlrUjWpn+7YFLbQsdfKUAHjQteO9yAV1xJY=;
	b=KrwDWOhnIgmn2BZfHlutE/0NgdksBuvlA8lRlWFk2U4KEL0dDNIBwfMy3vNcirvjDkyI
	 MgvCvWTfEajKD7vSFIjgeag/TMUaVopKfFhHlVu+fmkiVTfacpevh/BhrV90opp7nhQRl
	 q1kULAgE/13ivQQTQQ47UvS8IvOqW80FTaLukikzXcQyAlUMyhbdDz1kSkJuUjvcRL5F2
	 lKBNWdkf0GGxbFo6YfCYLPvZ3/q55odirpV3ymBPzmoEBFBo9rzFoSQtO+hd03TJAHOnZ
	 /EWFAtx21HQEfsOJ7ukvilDE0VVmhUDJSPFm0Ux1J+nR3DzyIC3o1O4s5JBaseKkliw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798212498;
	bh=nGUFp27pUlrUjWpn+7YFLbQsdfKUAHjQteO9yAV1xJY=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=k04e690JL/F9IFdqw4wexfZPThNqIwxzWvhSajkAulAhnIEKwQlIFPv39Ms+K/vaU
	 HxqI85iYR4hZYFoHafJjSPrJZT3iCKUuwdX1xK6BjWBOgFXxa7DI8A/dN0JL5NZRdn
	 PhfPCNRqLr8sFnVBExOwP7ZmkekbOdLC+Z8gSc+VLSn+8CNa/ypuGsgpVWMB+fh812
	 nMQaYpuAmRCRLQDw46w4UMeFyWog9+IjQ/f3YcBcT5Iog5dDkMRmmq0osxjFgd+IU5
	 J+gbnEJk46G5YBgOWjuJRBvnDBHPis1gn29bKiVn1PwppWRLxJzHkWm4i08Z35hvz4
	 jELwbRBEzyenw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1701D40503;
	Fri, 25 Dec 2026 15:28:18 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id A40F022B
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:28:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A1BC240503
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:28:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MEIz-z0dvxQJ for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 15:28:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org BA415404F4
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp4.osuosl.org (Postfix) with ESMTPS id BA415404F4
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:28:15 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id A836C1A1C0B
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:28:13 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 67C26602EC;
 Fri, 25 Dec 2026 15:28:13 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 182DF11550051; Fri, 25 Dec 2026 16:28:11 +0100 (CET)
Date: Fri, 25 Dec 2026 16:28:11 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org, James Hilliard <james.hilliard1@gmail.com>, 
 Bernd Kuhls <bernd@kuhls.net>
Message-ID: <ay6LiDgLwzB1AnyG@windsurf>
References: <20261218085133.1995587-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261218085133.1995587-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/python-automat: fix setup type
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

On Fri, Dec 18, 2026 at 09:51:33AM +0100, Yegor Yefremov wrote:
> automat is built with setuptools: its pyproject.toml sets
> build-backend = "setuptools.build_meta" and requires setuptools and
> setuptools-scm. Upstream commit 643f7ce4ff0d ("allow 'hatch version' to
> work") only added hatch-vcs and a [tool.hatch] section so that the
> "hatch version" command works, it didn't switch the build backend.
> 
> So switch the setup type back to setuptools, and add the missing
> dependency on host-python-setuptools-scm. host-python-hatch-vcs is
> kept, as hatch-vcs is still listed in the build requirements.
> 
> This has been wrong since commit 884626ede203 ("package/python-automat:
> bump version to 25.4.16"), which switched the setup type to hatch. It
> went unnoticed because host-python-hatch-vcs pulls in
> host-python-setuptools-scm, which in turn pulls in
> host-python-setuptools. It therefore affects 2025.11 and later.
> 
> Fixes: 884626ede203c6a055fbbdab0cc0219fc5ae2cbf ("package/python-automat: bump version to 25.4.16")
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
