Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75507606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 08:46:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZNvuI4xW
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id BF55740D51;
	Thu, 24 Dec 2026 08:46:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kz1lJ6uicIEe; Thu, 24 Dec 2026 08:46:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 105EF40D40
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798102013;
	b=D8WGnoeE+GOotOMsOI2Vb2P3IeiqzS+iEZQieh9OpziX5MRkvdd96t5rLmVWrs/owUhc
	 TY3zDDe+HBaujMvKR7ZrrjIjAooEKhFnHg0fVsodyKq0t+g1/lAso9ReMm7v2c/GI5Ttc
	 3CQ8Z+Wbie3UCfPey1wt9HfRkbGVPetkvNiJGlxPMn7u1mOL8cp6uzD0ylPd4Xqnzcg/z
	 G/uU1Hr+GJVzh3Yvi7u3a+PY1IJIJmPP6DTRo3dqDI2ZF7F/s69cidomlldcHfMo11wTT
	 BBEBE3HTAZeMyifyiH7bBVyTh1YwNv85JRcJXYpm8BOe/fL6BNcfWouiVEICeSs3kZg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798102013;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=owjtNQMm0KkIMiPMY5ezzDCMjIa5SZno9a53k1a/fy0=;
	b=PDxWoWqDqAN5nu1beM9C5wd8jEnHWBGooRygSXlxhJRroaUopopmykzBtySWWWAZwD1k
	 8TUef4sq2KxaqVZmu7ep+RKsTdRPAXD5jse+ttzKFGhu+uBiMqV2aMMRG1ZZRfkCbIn/B
	 1akPUIz11xlSyF8bFp4VpZBqYnrPSnUbxywU1gPbxsSNvgVhtp9hfB3yobDxGNQIuDwC1
	 APCL3PP+bHwLCh1dDJ4U/9y3Chlyt7ZbhLQq/H2TvdKn6uuetlGuRu+rR1Ftn/Ofer2IV
	 BFxmUL+puriO6Tz0ZVnCfzzBtoKx7MEOEddCKflnu0jjenUJrXP38+5go4jOfUqrIHw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798102013;
	bh=owjtNQMm0KkIMiPMY5ezzDCMjIa5SZno9a53k1a/fy0=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=ZNvuI4xWlnX3+AI2EAIv3XnoAfV/eeafeGxj42/gLfNBLW1pNxM0LRVRj8rrBwfnj
	 uOFt6IKzjxwxnaXsVOFvoz+b1p2e7IMeIb8eXhM/86TX9ntbAV/qGafiMiKE2pmIC0
	 ClIlhy6k2cutnwmPJ6G83qXp6MXP8F4xbugzHh5uG5yrdsv57NCfeylP6FieAmVTkZ
	 Uqm/nAyfq46oCGRGKr2ste1weZHWGATFIGWugyDWBoBvwtfbtn/twviFj6I68hnqJ/
	 8sO246zef4HaMV9jOY04phTZLL/jGDd7GsIbyPIZBpQNt6RT2yOj2xbhlg9ujotypZ
	 UCbJf6Dv49cYg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 105EF40D40;
	Thu, 24 Dec 2026 08:46:53 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 46A833A4
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 08:46:51 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2CAAA80A47
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 08:46:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id A1Ozaq72zCtQ for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 08:46:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 90190809F5
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 90190809F5
 for <buildroot@busybox.net>; Thu, 24 Dec 2026 08:46:46 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id A3F6C1A1BDA;
 Thu, 24 Dec 2026 08:46:43 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 61D40604ED;
 Thu, 24 Dec 2026 08:46:43 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id C92F8103C0F9C; Thu, 24 Dec 2026 09:46:40 +0100 (CET)
Date: Thu, 24 Dec 2026 09:46:39 +0100
To: =?utf-8?B?RnJhbsOnb2lz?= PERRAD <francois.perrad.86@gmail.com>
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>, 
 buildroot@busybox.net
Message-ID: <ayzbeDhF-O8dEARS@windsurf>
References: <20261223160815.289562-1-francois.perrad.86@gmail.com>
 <ayw-t3jn7IxaqZ0e@windsurf>
 <CAMTop89xWvrtv0_FMLdin+Ojc1GYgJ8=ZJJWebV3jsjYHk+_Bg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CAMTop89xWvrtv0_FMLdin+Ojc1GYgJ8=ZJJWebV3jsjYHk+_Bg@mail.gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2] package/lsb-release-minimal: new package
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
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Fran=E7ois,

On Thu, Dec 24, 2026 at 09:28:05AM +0100, Fran=E7ois PERRAD wrote:

> lsb_release needs `getopt`.
> in fact, `getopt` has 2 two suppliers: busybox & util-linux
> =

> so, busybox could stay optional.

So maybe:

   select BR2_PACKAGE_UTIL_LINUX if !BR2_PACKAGE_BUSYBOX
   select BR2_PACKAGE_UTIL_LINUX_BINARIES if !BR2_PACKAGE_BUSYBOX

and some adaptation to the .mk file accordingly?

Also, see below.

> =

>     > +define LSB_RELEASE_MINIMAL_CAT_BUSYBOX_CONFIG_FIXUPS
>     > +=A0 =A0 =A0$(call KCONFIG_ENABLE_OPT,CONFIG_CAT)
>     > +endef
>     > +define LSB_RELEASE_MINIMAL_CUT_BUSYBOX_CONFIG_FIXUPS
>     > +=A0 =A0 =A0$(call KCONFIG_ENABLE_OPT,CONFIG_CUT)
>     > +endef
>     > +define LSB_RELEASE_MINIMAL_TR_BUSYBOX_CONFIG_FIXUPS
>     > +=A0 =A0 =A0$(call KCONFIG_ENABLE_OPT,CONFIG_TR)
>     > +endef
> =

>     Why don't you group all of these in the same define?
> =

>     define LSB_RELEASE_MINIMAL_NO_COREUTILS_BUSYBOX_CONFIG_FIXUPS
>     =A0 =A0 =A0 =A0 $(call KCONFIG_ENABLE_OPT,CONFIG_CAT)
>     =A0 =A0 =A0 =A0 $(call KCONFIG_ENABLE_OPT,CONFIG_CUT)
>     =A0 =A0 =A0 =A0 $(call KCONFIG_ENABLE_OPT,CONFIG_TR)
>     endef

You didn't reply to this.

>     Also, when you send a v2, could you please provide a changelog, and
>     ideally reply to the review you got. Giulio did a review, you sent a
>     v2 which took into account his first comment, but you totally ignored
>     his second comment, without even replying (or mentioning in a
>     changelog why it wasn't taken into account).

Or this.

Did you see these comments? Did you ignore them? Or did you take them
into account? Since you're not replying to them, and one of the
comment is precisely about us being confused because you don't reply
to comments... it is confusing :-)

Thanks a lot!

Thomas
-- =

Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
