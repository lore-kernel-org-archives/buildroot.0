Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12812606A31F
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 20:56:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=p4iNIFyo
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D60E980868;
	Sun, 27 Dec 2026 20:56:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xhqrSiaRwbdM; Sun, 27 Dec 2026 20:56:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 0787780851
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798404961;
	b=TX0cCK+ylbueeKSqiu6A9OGE2r4MXHNrH9nk+KlXB/xSxjhCEPeNqUwu+RhQ5sBj0fG7
	 bFFwLwT7D0vTYoN99toLsAUoAb4Iao7UIpQlTyNt3kxk/hPc/8r5t6YdmHDDKMqZaS31B
	 cLosUBtMH3s/Y1dkKpQqhZ5znzqt1ZFH2v0gTCZzY2U5QWKg9nNbPNCcCAz2oNlgwX5pJ
	 xNkwb1CqbZqg1pz4yWZHLNlTJ7+Zcqfl9uoYxWhFyaQxiPs/YBczGvWzzCAQSy+yBU8Jj
	 BCchV2VZrkLQeADG7ziO+Jc4SiGi1fK9ebChqYGVgPbpwq3Z1DjLd6cbPKoNxquEeLw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798404961;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=gfjk+mUY/8L6EgbKzjuuesNSsLnFHQE+94qBVgRUxw0=;
	b=EwzGzdshJUwRuSZPj8djhLBHXrbjqBDO5uJTwy41RmVIXyQxh8ADgoRtMW4UhsoLVmFn
	 tmxPRc4B+l+QUsTw0WQA7adkGteW3d/il6+F9tPwkpbH41cQpqLOinZa75TugJfmLO/6Q
	 691F0exJkCxGkAXjBtkcPLb0d4nJbQTfUP6l8Xcz4brdFIsmqHLMlp+f/XKBg8BUqZlHh
	 tLNhmuE6K3mdkccQwJ3w++bHxUW06Xsm0tHiCex19HvE8b6BDMSHhqI37BP8nGa6/4e7E
	 M7Yc8eDAPelzKsHl2D2wmJAJ9n3dJK457VZt+6xCHq8ovTlmpA9o/GvWClfrkyU6/+g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798404961;
	bh=gfjk+mUY/8L6EgbKzjuuesNSsLnFHQE+94qBVgRUxw0=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=p4iNIFyoj0yLWlyeSSoLeghy8QjHYdEGleUCDzc0/GmwoUWANvxkKc60cHASWnQTG
	 Y3tXbqX8R0LTETrsLaYK0yvTPakNs9l1TnzGZqBnQJ7pB+r6DkPR6VnQmVfZuxbVl3
	 wJ2iXK2YbxLpzGOYPoeWglcBk/QheUfW0rA+SdXaQ+XIwI3KRs4y7tOt+HvGCwduKu
	 8nWtSK5iNIMbSI9ZyScDcUzAePezWF8eekzTK1MCLhj37TL+E5PJRmoEtWUYXvyEYr
	 Vs83V1mPb+66p6T3I9g60ECV2s9VpUkSH8nQGkZF2X9CvDgfImlAIy+vP1kjmoyxDk
	 ZOkPNpELuu3Qg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0787780851;
	Sun, 27 Dec 2026 20:56:01 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 38A44D3
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 20:56:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 2A1794007B
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 20:56:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KnQGzz5lm5PN for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 20:55:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 2428B40071
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 2428B40071
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 20:55:58 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id B1DE1C12D4C
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 20:55:55 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id B063D604C9;
 Sun, 27 Dec 2026 20:55:56 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id DB97811550051; Sun, 27 Dec 2026 21:55:55 +0100 (CET)
Date: Sun, 27 Dec 2026 21:55:54 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Petr Vorel <petr.vorel@gmail.com>
Message-ID: <azF7EXx9Qo9hQZvL@windsurf>
References: <20261209214306.3307011-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261209214306.3307011-1-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/ltp-testsuite: use the target
 assembler and linker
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

Hello,

Petr, any comment about this patch?

Also, see below some comments.

On Wed, Dec 09, 2026 at 10:43:05PM +0100, Giulio Benetti wrote:
> The KVM tests payloads are built with $(AS) and $(LD), which the
> configure script does not set, so they default to the host as and ld.
> This only works when the host is an x86 machine. On other hosts, the
> build fails when targeting x86:
> 
> as: unrecognized option '--32'
> make[4]: *** [../../../include/mk/rules.mk:10: bootstrap_x86.o] Error 1
> 
> Pass the target AS and LD in the make environment.
> 
> ltp 20260930 has the same issue.
> 
> Fixes:
> https://autobuild.buildroot.org/results/641/6413667cd97ad191741beb24db15e00bdaa2d1bb
> https://autobuild.buildroot.org/results/919/919a02e234304a226ae1d1d030c015daed4cc8bc
> https://autobuild.buildroot.org/results/be1/be1e80f1fe6e35e9c6e2d8541914dd4714856c80
> 
> Assisted-By: Claude Opus 5.5
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Needs a Fixes: tag pointing to the commit introducing the regression.

> +# The configure script does not set AS and LD, which are used to build
> +# the KVM tests payloads, so they would default to the host tools.
>  LTP_TESTSUITE_MAKE_ENV += \
> +	AS="$(TARGET_AS)" \
> +	LD="$(TARGET_LD)" \

Why is this needed? These exact values are passed to the configure
script, so the build system should already be aware of them. Isn't
there a bug in the ltp-testsuite build machinery instead?

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
