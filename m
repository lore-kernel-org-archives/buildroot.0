Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6438606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 16:03:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=XtTRCGBw
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2D76C40514;
	Mon, 28 Dec 2026 16:03:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Icn23rbvEHki; Mon, 28 Dec 2026 16:03:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 2F1B7403A8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798473794;
	b=BeiumeGtZRndvkbr6Y6CRjPrenpnQqgguPQItyqs1UKOieuVQABqDXhMSc/eb7sk8eFd
	 glAtNCiAUsQQ3SpaDwIsg6g4IQYIDTy+9s48wZGX0WQhUQ0TmQoefQ55mxgur13NkM5XT
	 x7vsqR19iii1UYlNWAhpUl+nn1i/y7O50Lw/o9qobjbqJU5PjJuv4wBdnByuj2Nkuxyfp
	 p83IyXbafvMfMdd6fJ+zmKcsNfnK3kvs1OeeXkvZr/H0IPQO6obqNORPTClV3sIMfGtdY
	 QwEjNwXeIWEcICgvCTy7hj6j89sim6N0fbAanrYaSiy21E3PF/sZ54tMf6eE+9PI9ww==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798473794;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=+BN+yfgvSPn9QhFaQ4jUAtLQUxpTHKhWB+rAvcJJaW4=;
	b=EesH84iSOUJdghcP+nebOkSHticLcHPHmyB3xrbrHusn5mrNqyZPur1ZMjl9Bk0b0kQg
	 wxKarzUwk5TRriMrNnUpm8zHhXMzvkRg3QD2p/f9pwh+NturyD+Hp3kO5axQSP7HaPweA
	 BTecKS6lI1gvV3543LK+dipxf+jc6V+Rb0+3rcluEy0yrnW+6F2ztbOSLKQGWW9Tn++v7
	 nFgCJDZVTLlSpOTUBX+utGDz5Koabdu2oW0aAMeb/jkAcLCuLzJK50tk3yLZIq3JW7yKu
	 lsP7uRMcaoKK9BI1SaTSOoftAEQ+boOtNTAWyjvVem/yNsudbbl3pIE2QoDPpazocFw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798473794;
	bh=+BN+yfgvSPn9QhFaQ4jUAtLQUxpTHKhWB+rAvcJJaW4=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=XtTRCGBw5wrWV6oKiPo9BADf3Cx9ln19cAUcFAv7D/x036Q4fNh/uf4BNKZdx3Osg
	 pA9xoATDXaGFGfuxMvxYtvTdj9bxKvDyXsmmgz7+1vEbbiGT78HljdPzD8EsBkIJ7A
	 VxIPn9msWfo2L9iNiycUe9wfiUMCEdXhN6djghACfG6gqKjGdeJzG4bfsj6KTO/0Fu
	 znZTZoZXGRcwd89aTFu1w9WoymtdX0PIZR9ImUl5+mmuhDZQXDke48FCoZM7Wldqe7
	 rJyl6chVXlEt0f706Rh59Rufc7fFHVJZXP+erTWSmmyZBaYOeuL+kR3LA+/SkcOdqq
	 Rx1ptS7DMQjbw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2F1B7403A8;
	Mon, 28 Dec 2026 16:03:14 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 584652FE
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:03:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4A794605E3
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:03:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hsh2CV7qA2Dg for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 16:03:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 440FC605D0
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 440FC605D0
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:03:11 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 2F7CC4E41B06
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:03:10 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id E633A60776;
 Mon, 28 Dec 2026 16:03:09 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 6AE0011550051; Mon, 28 Dec 2026 17:03:08 +0100 (CET)
Date: Mon, 28 Dec 2026 17:03:06 +0100
To: Robert Nelson <robertcnelson@gmail.com>
Cc: Kilian Zinnecker <kilian.zinnecker@mail.de>, buildroot@buildroot.org
Message-ID: <azKIDxfUusBm-AgX@windsurf>
References: <20230821223337.9402-1-kilian.zinnecker@mail.de>
 <20230821223337.9402-2-kilian.zinnecker@mail.de>
 <CAOCHtYj+02YWQy7pTPwK=LH96fW4cRgPhXS0cE+CXHNmwZtL-A@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAOCHtYj+02YWQy7pTPwK=LH96fW4cRgPhXS0cE+CXHNmwZtL-A@mail.gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v1 1/2] package/xuantie-bins: new package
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

On Wed, Aug 23, 2023 at 10:34:15AM -0500, Robert Nelson wrote:
> > diff --git a/package/xuantie-bins/xuantie-bins.mk b/package/xuantie-bins/xuantie-bins.mk
> > new file mode 100644
> > index 0000000000..f57c9cb2dd
> > --- /dev/null
> > +++ b/package/xuantie-bins/xuantie-bins.mk
> > @@ -0,0 +1,27 @@
> > +################################################################################
> > +#
> > +# xuantie-bins
> > +#
> > +################################################################################
> > +
> > +XUANTIE_BINS_VERSION = 604d86f6eb261ab9e53e987852e3aa397b4b16ad
> > +XUANTIE_BINS_SITE = https://github.com/beagleboard/xuantie-ubuntu.git
> 
> Oh, this might be too fast moving of a git repo for this package..
> I've created a new repo for just the firmware:
> 
> https://git.beagleboard.org/beaglev-ahead/firmware

Thanks, but what is the license of those firmware files? Without any
license file, their redistribution is forbidden which makes them
basically useless.

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
