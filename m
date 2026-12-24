Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90867606A31F
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 08:28:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=K3KZrX2Q;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xRhrKSJc
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5F82740B3B;
	Thu, 24 Dec 2026 08:28:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7tsn1aQsl5uD; Thu, 24 Dec 2026 08:28:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 29E3940C10
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798100901;
	b=B9bi+nT4dc2g3qcqq7gvYbcZHd3URA8sltfC0ZUoWqcdxNi0pA9iHu8seQCtlb0oWFrU
	 eGbcbmnI2zxAJ0f+GQJPicNUP489dOQH2io69ylPuj7W8aUMccZszUXg/nhLm4/zPf6CG
	 9TRGlBdaaLD1oQmChv9ca61hRB+IsX5ot9wuPf+tkhtyqXy3HfamwrGy6oCyJp0aR+XSm
	 qyG9HN20MVWysLF9xYkhuT6aq3FYMPFNzszpgIozifcacawfva+tXc96/R/ShlQkQ2c2a
	 MiJcLEX31Yk0FNsTwn2QbAv9gyyVA6ElHiXStsx36ltMpH+pj8L4+QYVE9vqvtbR3IQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798100901;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:To:Cc:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Errors-To:Sender;
	bh=1xqX8VMRYa8m/IlD9hdcZiBdH6/DtXMYUzPnIkSbJwo=;
	b=l5bYSwVLsZ1DLSIeJsSyx88gDRw27YCxIUm2WhUy8CGHatAxPH3Zm28p+XVlAqwOGA1+
	 u2HnlEubPO53d+sR3wQrrHf99KG8iHOQwA4ALmCmtHVXx1dPOMFSaQf5AS65+vlAHytgO
	 ZNYyXscTYqJH862HdtwqgHpO8/+DJqjN69ckBkP/fPyU0zUYQFt2QM2xWBMfZDnZptZos
	 NSbKsesPLlV3ClANS8QqSzYo1RP95Twj8kp0zmi84rrrXFXXhvCK9/OXYwarmcYPkGVCe
	 RJMtnp0EK27D5m/bCYutMapD2OjCHSbbeP55Y7Ty5WaOtunBFIfbmLuD6xJfI/vLgUw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798100901;
	bh=1xqX8VMRYa8m/IlD9hdcZiBdH6/DtXMYUzPnIkSbJwo=;
	h=References:In-Reply-To:From:Date:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=K3KZrX2QJf/VtjGiMdW0B3tizQeQXLmUaLDdel38SzEAkndrSSrNMd7p0CokHO4r7
	 RaVEjBQKbYvcURhHyO0byrshgNHrBm11icJjWIHkVPZIy/D7GQC2Tim4sbGbGM7x9l
	 tsEJDpdPqDOfT0adLJGqz4dZ15u/XhwO3aPrNNanwZHufRcbnrfBM83lYqVRWPBsJN
	 gDBbZWQ0dWvkVNWMGam5V+em4eEw9XpHncx+LthVjSMzWwn3f/nW45JUJk9B3lk/1L
	 a0QWcDBeET10ujhe1gwWGPtiY9RmxeGbKn9A9neOvjr1rdT8mYd59Ysgx3ioDYT7Ca
	 SFv62s8vUv5Yg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 29E3940C10;
	Thu, 24 Dec 2026 08:28:21 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 914D52F5
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 08:28:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8D09380DDC
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 08:28:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0CB-koSb8w_N for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 08:28:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 447E880DC1
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::931"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::931; helo=mail-ua1-x931.google.com;
 envelope-from=francois.perrad.86@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=xRhrKSJc
Received: from mail-ua1-x931.google.com (mail-ua1-x931.google.com
 [IPv6:2607:f8b0:4864:20::931])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 447E880DC1
 for <buildroot@busybox.net>; Thu, 24 Dec 2026 08:28:17 +0000 (UTC)
Received: by mail-ua1-x931.google.com with SMTP id
 a1e0cc1a2514c-9a19d36d2caso642359241.0
 for <buildroot@busybox.net>; Thu, 24 Dec 2026 00:28:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798100897; x=1798705697; darn=busybox.net;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=KNDx1oihqK7Dn1yDEZG66O/0SqNXntqf8cT/UYEvSYk=;
 b=xRhrKSJc+YBKGbXJyVhxBxzlLy/zQSRE/UWRWHQPjrK27EA+fHvLbpfq6a2q08M6Kx
 ziuCxxok32yAHzxSurayjJ/mcyPpD1NNiadLkO6dMI3f/QQazN7wnw5n4DX8WHZ+maHt
 vU6xztkEJfgng0G+Xbs5KfhP6TQEztuXZSEoUglZjlnl0sdmWB4yBqjXiIB3iLwQO/xs
 rKEMJOLEqvKNTKa9hd1cwtrLKpjkNEFQEw0WNtsgTU9caEM6R/DqUHL9N0uih/cvMX7Z
 8c+udmdJDCZjT49x+1Q/ysp+fxxk6c5QTFHlHNQoqigjFeO4RBnprTc1AR/ruT5hzpN2
 xosA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798100897; x=1798705697;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=KNDx1oihqK7Dn1yDEZG66O/0SqNXntqf8cT/UYEvSYk=;
 b=MEJXZhyJ29U1mGui+0F6Ni+CYtGj8bxEukY5XMiug5cw2RHDnhMp3Zo82nQMKyHam7
 /l7Bmkf+mHlKaiNnpykGUO1ry9GQWnXSaudGc/5Icvf05Hd13ReXwxMam8Wcz+1mQT12
 o2XVl5i9Kl6MZoFT+TOEwTOQuwv7ZtwL7NXw152h0BFBGETr4e4PBsHrzEx9y4yGlPZ7
 AKSg1KUj24ik78anceeMCRgAy96XKk9xe5tz90EYAjfew+AKdo/ze7v2GshhGe6/W8P3
 +ooHPU7BRIpDyPbjah3UIyCEGJ5fZO5eRVhQcw5OZsQROaU3isQ5qCkDyDYjl/hlqoUg
 55yw==
X-Forwarded-Encrypted: i=1;
 AL+hErG5xc6+4neqvqRBu/ef8UjCHzcMVEjFgnYuCtkGcCyC0n5myQigV3ti43MujIQq8MTPhEEFXss3ukI=@busybox.net
X-Gm-Message-State: AB4q+uHsDgJgfcJovw9FPjfTlEWju5JkGeRNeQZz0suGsP6/6MIXKJNT
 UHr6m+RTZIuJaBGWjyOumUnxJXjRiQLwq9gyVIlP4f14D3iUWugzJT6w7UgniLEDwMryiYNCoaR
 UcYT0NE3OaJNrEygZj29NyXbQb3FwkOA=
X-Gm-Gg: AZFdTZcRYIPwoLnCWfIjOcQ10597UoGaVl6tXwqXYAeFbmAfKQllUMMmSE3s6Or7KTr
 sDfXXovYoFEudodU2m44kew6IT4nC62macRf2vyxotw/Sw2/Vkij1v7Vw380N76woVeEYuldmUH
 oicUUnwkY7/aVDhQilRbQZF/U24sna8i5FYrnh+gv0VCwG1qZbc2EQq0VaDP/JILGpcVTCOS7iQ
 PwZLyfjAfV19rhRGsYVBYYvrXjkKzzDMAgwCZBwVnZiBlBuKV11nLS2ENQvgr0ba0Z1JFhCeGVG
 3E01ZUhwgJ/UaYegL/NSe1oxjWm9sZq+TtLTtDW53sTFdWW5mWbuhZedsTuu54wG0HMjsQK5Nj8
 FUrQwIrr97aBySvwq8TQ/394etL9ApvYmA5iB6KUJei3PDLovL4hXwIvf99cfvN3wyWCd79xBig
 t5dpBKB2ovk+KDQc1x3uQHiii4vutFK0hO1l1Ewfc=
X-Received: by 2002:a05:6102:6447:b0:7cc:26e4:1943 with SMTP id
 ada2fe7eead31-7ddc0019c75mr2869484137.28.1798100896587; Thu, 24 Dec 2026
 00:28:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261223160815.289562-1-francois.perrad.86@gmail.com>
 <ayw-t3jn7IxaqZ0e@windsurf>
In-Reply-To: <ayw-t3jn7IxaqZ0e@windsurf>
From: =?UTF-8?Q?Fran=C3=A7ois_PERRAD?= <francois.perrad.86@gmail.com>
Date: Thu, 24 Dec 2026 09:28:05 +0100
X-Gm-Features: Aa3M54qy_O0GHLyM01A5WsNWVpmZbCqZZtzRWot1SJjGpiD5Y1qb-0Epvi-N7G0
Message-ID: <CAMTop89xWvrtv0_FMLdin+Ojc1GYgJ8=ZJJWebV3jsjYHk+_Bg@mail.gmail.com>
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 buildroot@busybox.net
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
Content-Type: multipart/mixed; boundary="===============5236620985448977796=="
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5236620985448977796==
Content-Type: multipart/alternative; boundary="0000000000003624bf06635cfdee"

--0000000000003624bf06635cfdee
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le mer. 23 d=C3=A9c. 2026 =C3=A0 22:40, Thomas Petazzoni <thomas.petazzoni@=
bootlin.com>
a =C3=A9crit :

> On Wed, Dec 23, 2026 at 05:08:14PM +0100, Francois Perrad wrote:
>
> > diff --git a/package/lsb-release-minimal/Config.in
> b/package/lsb-release-minimal/Config.in
> > new file mode 100644
> > index 000000000..a0614cf72
> > --- /dev/null
> > +++ b/package/lsb-release-minimal/Config.in
> > @@ -0,0 +1,7 @@
> > +config BR2_PACKAGE_LSB_RELEASE_MINIMAL
> > +     bool "lsb-release-minimal"
> > +     select BR2_PACKAGE_BUSYBOX # runtime (cat, cut, tr, getopt)
>
> This forces busybox, while coreutils can be used as an
> alternative. Can we instead do like opkg-utils, i.e:
>
>         select BR2_PACKAGE_COREUTILS if !BR2_PACKAGE_BUSYBOX
>
> or do we need the "getopt" from Busybox in any case because it's not
> part of coreutils?
>
>
lsb_release needs `getopt`.
in fact, `getopt` has 2 two suppliers: busybox & util-linux

so, busybox could stay optional.

Fran=C3=A7ois


> > diff --git a/package/lsb-release-minimal/lsb-release-minimal.mk
> b/package/lsb-release-minimal/lsb-release-minimal.mk
> > new file mode 100644
> > index 000000000..fdbd5facf
> > --- /dev/null
> > +++ b/package/lsb-release-minimal/lsb-release-minimal.mk
> > @@ -0,0 +1,38 @@
> >
> +########################################################################=
########
> > +#
> > +# lsb-release-minimal
> > +#
> >
> +########################################################################=
########
> > +
> > +LSB_RELEASE_MINIMAL_VERSION =3D 12.1
> > +LSB_RELEASE_MINIMAL_SOURCE =3D v$(LSB_RELEASE_MINIMAL_VERSION).tar.gz
> > +LSB_RELEASE_MINIMAL_SITE =3D
> https://codeberg.org/gioele/lsb-release-minimal/archive
> > +LSB_RELEASE_MINIMAL_LICENSE =3D ISC
> > +LSB_RELEASE_MINIMAL_LICENSE_FILES =3D LICENSE.txt
> > +
> > +define LSB_RELEASE_MINIMAL_INSTALL_TARGET_CMDS
> > +     $(INSTALL) -m 0755 $(@D)/lsb_release \
> > +             $(TARGET_DIR)/usr/bin/lsb_release
> > +endef
> > +
> > +ifneq ($(BR2_PACKAGE_COREUTILS),y)
>
> ifeq ($(BR2_PACKAGE_COREUTILS),)
>
> > +define LSB_RELEASE_MINIMAL_CAT_BUSYBOX_CONFIG_FIXUPS
> > +     $(call KCONFIG_ENABLE_OPT,CONFIG_CAT)
> > +endef
> > +define LSB_RELEASE_MINIMAL_CUT_BUSYBOX_CONFIG_FIXUPS
> > +     $(call KCONFIG_ENABLE_OPT,CONFIG_CUT)
> > +endef
> > +define LSB_RELEASE_MINIMAL_TR_BUSYBOX_CONFIG_FIXUPS
> > +     $(call KCONFIG_ENABLE_OPT,CONFIG_TR)
> > +endef
>
> Why don't you group all of these in the same define?
>
> define LSB_RELEASE_MINIMAL_NO_COREUTILS_BUSYBOX_CONFIG_FIXUPS
>         $(call KCONFIG_ENABLE_OPT,CONFIG_CAT)
>         $(call KCONFIG_ENABLE_OPT,CONFIG_CUT)
>         $(call KCONFIG_ENABLE_OPT,CONFIG_TR)
> endef
>
> Also, when you send a v2, could you please provide a changelog, and
> ideally reply to the review you got. Giulio did a review, you sent a
> v2 which took into account his first comment, but you totally ignored
> his second comment, without even replying (or mentioning in a
> changelog why it wasn't taken into account).
>
> Thanks a lot!
>
> Thomas
> --
> Thomas Petazzoni, co-owner and CEO, Bootlin
> Embedded Linux and Kernel engineering and training
> https://bootlin.com
>

--0000000000003624bf06635cfdee
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote g=
mail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">Le=C2=A0mer. 23=
 d=C3=A9c. 2026 =C3=A0=C2=A022:40, Thomas Petazzoni &lt;<a href=3D"mailto:t=
homas.petazzoni@bootlin.com">thomas.petazzoni@bootlin.com</a>&gt; a =C3=A9c=
rit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0=
px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">On We=
d, Dec 23, 2026 at 05:08:14PM +0100, Francois Perrad wrote:<br>
<br>
&gt; diff --git a/package/lsb-release-minimal/Config.in b/package/lsb-relea=
se-minimal/Config.in<br>
&gt; new file mode 100644<br>
&gt; index 000000000..a0614cf72<br>
&gt; --- /dev/null<br>
&gt; +++ b/package/lsb-release-minimal/Config.in<br>
&gt; @@ -0,0 +1,7 @@<br>
&gt; +config BR2_PACKAGE_LSB_RELEASE_MINIMAL<br>
&gt; +=C2=A0 =C2=A0 =C2=A0bool &quot;lsb-release-minimal&quot;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0select BR2_PACKAGE_BUSYBOX # runtime (cat, cut, t=
r, getopt)<br>
<br>
This forces busybox, while coreutils can be used as an<br>
alternative. Can we instead do like opkg-utils, i.e:<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 select BR2_PACKAGE_COREUTILS if !BR2_PACKAGE_BU=
SYBOX<br>
<br>
or do we need the &quot;getopt&quot; from Busybox in any case because it&#3=
9;s not<br>
part of coreutils?<br>
<br></blockquote><div><br></div><div>lsb_release needs `getopt`.<br>in fact=
, `getopt` has 2 two suppliers: busybox &amp; util-linux<br><br>so, busybox=
 could stay optional.</div><div><br></div><div>Fran=C3=A7ois</div><div>=C2=
=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8e=
x;border-left:1px solid rgb(204,204,204);padding-left:1ex">
&gt; diff --git a/package/lsb-release-minimal/<a href=3D"http://lsb-release=
-minimal.mk" rel=3D"noreferrer" target=3D"_blank">lsb-release-minimal.mk</a=
> b/package/lsb-release-minimal/<a href=3D"http://lsb-release-minimal.mk" r=
el=3D"noreferrer" target=3D"_blank">lsb-release-minimal.mk</a><br>
&gt; new file mode 100644<br>
&gt; index 000000000..fdbd5facf<br>
&gt; --- /dev/null<br>
&gt; +++ b/package/lsb-release-minimal/<a href=3D"http://lsb-release-minima=
l.mk" rel=3D"noreferrer" target=3D"_blank">lsb-release-minimal.mk</a><br>
&gt; @@ -0,0 +1,38 @@<br>
&gt; +#####################################################################=
###########<br>
&gt; +#<br>
&gt; +# lsb-release-minimal<br>
&gt; +#<br>
&gt; +#####################################################################=
###########<br>
&gt; +<br>
&gt; +LSB_RELEASE_MINIMAL_VERSION =3D 12.1<br>
&gt; +LSB_RELEASE_MINIMAL_SOURCE =3D v$(LSB_RELEASE_MINIMAL_VERSION).tar.gz=
<br>
&gt; +LSB_RELEASE_MINIMAL_SITE =3D <a href=3D"https://codeberg.org/gioele/l=
sb-release-minimal/archive" rel=3D"noreferrer" target=3D"_blank">https://co=
deberg.org/gioele/lsb-release-minimal/archive</a><br>
&gt; +LSB_RELEASE_MINIMAL_LICENSE =3D ISC<br>
&gt; +LSB_RELEASE_MINIMAL_LICENSE_FILES =3D LICENSE.txt<br>
&gt; +<br>
&gt; +define LSB_RELEASE_MINIMAL_INSTALL_TARGET_CMDS<br>
&gt; +=C2=A0 =C2=A0 =C2=A0$(INSTALL) -m 0755 $(@D)/lsb_release \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0$(TARGET_DIR)/usr/bin=
/lsb_release<br>
&gt; +endef<br>
&gt; +<br>
&gt; +ifneq ($(BR2_PACKAGE_COREUTILS),y)<br>
<br>
ifeq ($(BR2_PACKAGE_COREUTILS),)<br>
<br>
&gt; +define LSB_RELEASE_MINIMAL_CAT_BUSYBOX_CONFIG_FIXUPS<br>
&gt; +=C2=A0 =C2=A0 =C2=A0$(call KCONFIG_ENABLE_OPT,CONFIG_CAT)<br>
&gt; +endef<br>
&gt; +define LSB_RELEASE_MINIMAL_CUT_BUSYBOX_CONFIG_FIXUPS<br>
&gt; +=C2=A0 =C2=A0 =C2=A0$(call KCONFIG_ENABLE_OPT,CONFIG_CUT)<br>
&gt; +endef<br>
&gt; +define LSB_RELEASE_MINIMAL_TR_BUSYBOX_CONFIG_FIXUPS<br>
&gt; +=C2=A0 =C2=A0 =C2=A0$(call KCONFIG_ENABLE_OPT,CONFIG_TR)<br>
&gt; +endef<br>
<br>
Why don&#39;t you group all of these in the same define?<br>
<br>
define LSB_RELEASE_MINIMAL_NO_COREUTILS_BUSYBOX_CONFIG_FIXUPS<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 $(call KCONFIG_ENABLE_OPT,CONFIG_CAT)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 $(call KCONFIG_ENABLE_OPT,CONFIG_CUT)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 $(call KCONFIG_ENABLE_OPT,CONFIG_TR)<br>
endef<br>
<br>
Also, when you send a v2, could you please provide a changelog, and<br>
ideally reply to the review you got. Giulio did a review, you sent a<br>
v2 which took into account his first comment, but you totally ignored<br>
his second comment, without even replying (or mentioning in a<br>
changelog why it wasn&#39;t taken into account).<br>
<br>
Thanks a lot!<br>
<br>
Thomas<br>
-- <br>
Thomas Petazzoni, co-owner and CEO, Bootlin<br>
Embedded Linux and Kernel engineering and training<br>
<a href=3D"https://bootlin.com" rel=3D"noreferrer" target=3D"_blank">https:=
//bootlin.com</a><br>
</blockquote></div></div>

--0000000000003624bf06635cfdee--

--===============5236620985448977796==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

--===============5236620985448977796==--
