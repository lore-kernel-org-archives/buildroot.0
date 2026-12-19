Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DBEB606A32F
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 11:42:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=cpf1Wr1L
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 73821821ED;
	Sat, 19 Dec 2026 11:42:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hBVhkL5NqRuw; Sat, 19 Dec 2026 11:42:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 93891821F3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797680527;
	b=Zo2EpLXz4P6xFurJaP33TaTzt6BLFAMCPBwkYn//e9n4tUsgAcck4BP29p9hr3VrFist
	 OK8azMYNKuyRFCKgWhyeoP9IkyX2FSsP366Vd7Pd5XBu4VeHo1vfuydekMHnt3xflPIuR
	 S1vKHwUr6C2CxW/XTr+azrkj6K+WxnVyv701nU1b1iC/0719nWvhpO8P/ZyEnXNa7zBnZ
	 qZ0LF2RG01RSMW3+/fBLeT+C8r+hK7PDzPUyorhLDDscle9acfow0FV9YSAktsJPLROhO
	 0uiHXjQl4SPLpEeTnSkfCCC2EujJU0I7kGvAZRismMsdce9pcTwdSD2Tz46UVE6iKdA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797680527;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:Date:
	 To:Message-ID:Mail-Followup-To:References:MIME-Version:
	 Content-Disposition:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=/UWtKLlBsHOupi3lrAOtx9nydlHqR21+iB/PzOh0+Po=;
	b=K+Cp34Ld97JT/WOwbT3WnD73vHfQnCPfu7ASpjGYqCb4paY1E1+HHKyCiebuAbI563v9
	 dmv2dzrX9thTrf8o1ewyyewc+0FlGZsgZ10+JcCo/hnnowhxRV0Ix3MszEk2n77IhZN9u
	 NSSGA90joyCjJUnRJydXohRyp+n4CUEhA6weQjCXSE5aa4u595Y7c8a/GHsS6ptRguaEN
	 ikgBlBEfBaBAFsJ+kK6PnMB/CnbfR3S510vy6K2TdQyegOLQWbFCNaa0yP1w4ZAglLzzu
	 ng976Pp54L+0LHiBCsiFx5s9KCv4k5G0aEyLIGI8I//jNXjW352p1jlm8ldcIaCp3lw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797680527;
	bh=/UWtKLlBsHOupi3lrAOtx9nydlHqR21+iB/PzOh0+Po=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=cpf1Wr1LGbnQKNMhP9E59LOKx0fKJx7rL7aSEPW1NNabVWygZoeoIkeFiAR+tlwYj
	 dufnmH/IOkcxCJovoy6P4IvsFCsuNYWm7nhn+zAspWpQV1Xg8BpOChvvv+fN1qQrco
	 Qtd/k7FOgsgmT0TJdnyISJZJ5Furyb7RGNWlBq0f0affRJnsOAFJsHtkTMXA8umwr1
	 v+TJO3MjSvy6df0lRUrTVrtMejLSbiRFNsEViEOIExNlDXnmjJoAvugESzNWC/C0a6
	 8XbASWs44PdZ0QMuhRrR/WgbTqLBiGVxpwO7GORZ9TZouiObL5mLcmj/Rn5DWNJBhS
	 ek7aDqKKRXVxg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 93891821F3;
	Sat, 19 Dec 2026 11:42:07 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 93368C6
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 11:42:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 84E144007C
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 11:42:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wDDCYFgoVS9y for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 11:42:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org C301140063
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=89.238.66.15;
 helo=helium.openadk.org; envelope-from=wbx@openadk.org; receiver=<UNKNOWN> 
Received: from helium.openadk.org (helium.openadk.org [89.238.66.15])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C301140063
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 11:42:05 +0000 (UTC)
Received: from waldemar-brodkorb.de
 (ipservice-092-208-068-011.092.208.pools.vodafone-ip.de [92.208.68.11])
 by helium.openadk.org (Postfix) with ESMTPSA id 1BB6531E0DA8;
 Sat, 19 Dec 2026 12:42:01 +0100 (CET)
Date: Sat, 19 Dec 2026 12:41:58 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Message-ID: <ayZthsvmdwrUgzyn@waldemar-brodkorb.de>
Mail-Followup-To: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Waldemar Brodkorb <wbx@openadk.org>, buildroot@buildroot.org
References: <aY9Eu3230TANCBka@waldemar-brodkorb.de>
 <20261219102632.365778-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261219102632.365778-1-giulio.benetti@benettiengineering.com>
Subject: Re: [Buildroot] [PATCH] package/libfm: enable udisks support
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Waldemar Brodkorb via buildroot <buildroot@buildroot.org>
Reply-To: Waldemar Brodkorb <wbx@openadk.org>
Cc: buildroot@buildroot.org
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Giulio,
Giulio Benetti wrote,

> Hi Waldemar,
> 
> On 13/02/2026, Waldemar Brodkorb wrote:
> > For pcmanfm volume management we need to enable udisks support
> > in libfm.
> 
> > +ifeq ($(BR2_PACKAGE_UDISKS),y)
> > +LIBFM_CONF_OPTS += --enable-udisks
> > +LIBFM_DEPENDENCIES += udisks
> > +else
> > +LIBFM_CONF_OPTS += --disable-udisks
> > +endif
> 
> this fails to build as soon as udisks is enabled. On current master
> (7f6f6680ee), bootlin-armv7-glibc, eudev, Xorg + mesa (GLX),
> BR2_PACKAGE_LIBFM=y, BR2_PACKAGE_UDISKS=y:
> 
>   checking for dbus-glib-1... no
>   configure: error: Package requirements (dbus-glib-1) were not met:
>   Package 'dbus-glib-1' not found
>   make: *** [package/pkg-generic.mk:263: .../build/libfm-1.3.2/.stamp_configured] Error 1
> 
> libfm's --enable-udisks does not use libudisks2 at all, from
> configure.ac:
> 
>   if test x"$enable_udisks" = x"yes"; then
>       # turn on udisks support
>       AC_DEFINE_UNQUOTED(USE_UDISKS, [1], [Enable UDisks support])
>       # test for availability of dbus
>       dbus_modules="dbus-glib-1"
>       PKG_CHECK_MODULES(DBUS, [$dbus_modules])
> 
> so the build dependency is dbus-glib, which Buildroot doesn't have
> anymore (removed by 1661298bbe), and udisks would only be a runtime dependency.
> 
> But even with dbus-glib available I don't think it can work: the code
> in src/udisks/ talks to the old UDisks 1 D-Bus API:
> 
>   src/udisks/g-udisks-volume-monitor.c:
>     dbus_g_proxy_new_for_name(self->con, "org.freedesktop.UDisks",
>                               "/org/freedesktop/UDisks", "org.freedesktop.UDisks");
> 
> while our udisks package is udisks2 (2.12.1), which only provides
> org.freedesktop.UDisks2. Upstream also marks this backend as
> "experimental" and keeps it disabled by default.
> 
> As far as I understand, with udisks2 the volume management in
> pcmanfm/libfm comes from the GIO volume monitor provided by gvfs, and
> package/gvfs already enables it (-Dudisks2=true) when
> BR2_PACKAGE_UDISKS=y. So I think the right way is to have gvfs +
> udisks enabled at runtime (maybe documented in the pcmanfm help text
> or selected there), and to pass --disable-udisks explicitly in
> libfm.mk, which would be a good patch on its own.
> 
> Did you get volume management working in pcmanfm with this patch? If
> yes, with which configuration?

I don't remember the details, but yes, it is working in 2025.02.x
for me. It uses gvfsd at runtime, too. I had a hard time to get it
running, so maybe the --enable-udisks configure option is
unnecessary.

best regards
 Waldemar
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
