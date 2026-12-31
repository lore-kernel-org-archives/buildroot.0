Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE3FE606A31F
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 12:34:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=UGv820CT
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B876760757;
	Thu, 31 Dec 2026 12:34:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id er-xN9ms2r0D; Thu, 31 Dec 2026 12:34:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org D103460762
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798720493;
	b=kuNi9vBy/q87Kxoxkw0rZkxmwGSrw+0BiUfFlpgGvJaBpW8IrNHRlhDTfOXk6lVZ3+FP
	 fn5QqtpUe7xbR0uA5tbqXBSVaivUsbLr4ZDH5CUeccsz7ePG/AixSJQ5ITedUKMp6tC/p
	 WY8KcJz0LEDyy5Ybgj3+NJJljToG40xQTF20o6t6aur1uDHazoZTfb1AAIKsGcz6X/A/N
	 b4b7EYlppM3mwXq92l+ybZygM4s6sIL2wDLiLfjtJLiGNBMmvsRvbyIOGWJemaM5XOnYU
	 hZsjWcq7+JP9XDZasT73ViRhnvAmguBAm4yzc0SXDnWCBiMcv6+RGTOW7N6EF12r4qA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798720493;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=WWwwojJdy+6x0nwDGDPDihLN2bYRoAzwXDw15rh/pd4=;
	b=BVdVD6lSOK7y+uI9ahJtp5yLdNFrGhxRj2G2qFS5qH5qCzH9P/g6EF1mOl0FQa3GUTWD
	 +HW+Xj8gPNUmZWw4q/vZBZMsz7AsKxphG85A2ozVqz782ggHMBXhNuAdfgmWCzGqF6PBZ
	 PK6I+3C8IYDSqEK2BnSn5BskeZ3Hg1InTubHP0YgYqqtlOOApTHKw4bSv7h5yk8Y1/mI1
	 AZXWvwLTuP2Q3IU0KwPkgtv9oq+7CYaQP0Yh2ady32VXKvaoh6AJioj4yaH9S7XYX31Ul
	 2gIj7i98Ws7JuA4DD/WU0uMU9E9UwC24nOzIcZ1zzwNVy7ito5xcDj1psGcV9dQqXjg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798720493;
	bh=WWwwojJdy+6x0nwDGDPDihLN2bYRoAzwXDw15rh/pd4=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=UGv820CTaqtO+4/4iQ40tZRSSnXrew3sY9AQJvtad4vWdGn+qpGn5jog/aauVjk2S
	 hAviByb9LsXEMqEhQswZh74YD3gL3LKNBitfryG+/2bgBVD/o+lZtIBol2kDSNeysN
	 zkYTfBS8A5vUvS7w02+05m18MzVv0FJ5z3hS+/LxbgMZazUP1nrV00RcUpcplzLLtd
	 ctaceGWdQecMV9RCive4NhbuDi9VfAeLQ2lzi9Cy4ZM4ZJ5SawpDDJxn+Y/zog6gMF
	 C574fOY2MuIKGVAVI8B4AfGuoBNS9HS6LfNyz65CbAPcPH542ZEeXvPyHPcIg+cepR
	 pBImtky15jEZA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D103460762;
	Thu, 31 Dec 2026 12:34:53 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id B7336106
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 12:34:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B4BEE40422
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 12:34:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CohW6SlCwCMY for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 12:34:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 2E06040355
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 2E06040355
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 12:34:49 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 0E9CEC653E5;
 Thu, 31 Dec 2026 12:34:47 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id EBAD25FB45;
 Thu, 31 Dec 2026 12:34:47 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 06E6811550051; Thu, 31 Dec 2026 13:34:46 +0100 (CET)
Date: Thu, 31 Dec 2026 13:34:46 +0100
To: Michael Nazzareno Trimarchi <michael@amarulasolutions.com>
Cc: buildroot@buildroot.org, linux-amarula@amarulasolutions.com, 
 giulio.benetti@benettiengineering.com
Message-ID: <azZLvs5mL-51xCpe@windsurf>
References: <20261230124832.885341-1-michael@amarulasolutions.com>
 <20261230124832.885341-30-michael@amarulasolutions.com>
 <azY4kIkYQYQlaMZI@windsurf>
 <CAOf5uw=sjfvNnrK6LP_Q=v9sU2Of3_pzyCat8jTK1FsmSe_B=A@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAOf5uw=sjfvNnrK6LP_Q=v9sU2Of3_pzyCat8jTK1FsmSe_B=A@mail.gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v3 29/29] sstate-cache: restore package
 build-directory outputs from cache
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 31, 2026 at 01:32:02PM +0100, Michael Nazzareno Trimarchi wrote:

> > 1. Packages, post-build or post-image scripts should ideally not need
> >    access to the build directory of other packages. So in theory, we
> >    should be able to 'rm -rf' the build directory of a package after
> >    its installation, and everything should go smoothly after
> >    that. We're clearly not there at the moment.
> 
> Agreed, we have some boards that do it, so we drop this and we fix the boards?

Ideally yes, but practically speaking, how many boards are affected?

> > 2. I believe that we're missing a pretty important case here: building
> >    of out-of-tree kernel modules. Right now, building any external
> >    kernel module needs access to $(LINUX_DIR). And therefore I believe
> >    that with your current implementation of sstate, building
> >    out-of-tree modules doesn't work because we're (obviously) not
> >    restoring the contents of each package build
> >    directory. Coincidentally, there was a discussion on installing in
> >    the SDK what's needed to build out-of-tree modules and that would
> >    solve this problem as well. See
> >    https://lore.kernel.org/buildroot/20241104-feature-linux-kmod-build-from-staging-sdk-v4-1-69dd47edc4ab@collins.com/
> >    for this discussion.
> 
> I will create a test for it and check

OK, let me know the outcome :-)

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
