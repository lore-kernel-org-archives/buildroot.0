Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AA87606A698
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 09:02:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jfZyqxqs;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F3IagP1H
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 06ED58079B;
	Wed, 30 Dec 2026 09:02:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PqTPe_nA1U4O; Wed, 30 Dec 2026 09:02:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 068E98085A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798621345;
	b=kPgw1jYULr/iRQusBRV7Poe/Z9zbh3gsAYDumVpZ2uBbvMdrxJxiFDaG3Stmc60Ak7ZE
	 WnjZ+YeqdSRgPtle8vaV+fhNVifDZPjsHbmEJwmsmkHTYwNS4f+soN5zq015TJ2YMtaei
	 dlct7pKzCmvXIrplOAfzBX20HXtqlXxm00MJcreBkaw1NQwjCkhSTt+Pz1M/2FhLInxwY
	 1FXp4c0Lxi2SCdvrmcRjoKk60YEIjRziGay3evZTtpB/DPBdKfZynKPJ1ppVHkwSedPXY
	 hwU7+huSgjx1HpCkw8DgaRTsMlyneQfKQ82pXqxYNc76vFo/F1f4CmpR7v4NmHSiPJg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798621345;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:To:Cc:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Errors-To:Sender;
	bh=sEml838f1gpbQtD722rR504bNJyf1mH8OcAWLK6kdeY=;
	b=Mrz8sjroL142FcI1uGCR99AdzUlJ0ZSuU/wJjLUPfyZZ6pxiA4idRfvrhgX41UQWYpJb
	 ndSs93sAoFX1RRgdNC/Bqj468xkJlwKtCVCgHEzRY0HM9+SuQT4y6HxD445ip6yQH3D9S
	 wu5CiiV9moTZU2SfJxAbManbPD4AHSu8OlBsIGQojd1csPis7jUOS+NzGoakGGQWnx38q
	 BnGI7X8Zn3zfR+OpR664Gk1916sCJ5u9f10cI9umNasr6Nmq2WS7j9odWK6Syd71VZahs
	 VMVVC4l4gWG8FKqbKgOBMNdi8ZYsCBFsbx8eYOIO4i4KwIy+QOMQfv933QHdINYWTTQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F3IagP1H;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798621345;
	bh=sEml838f1gpbQtD722rR504bNJyf1mH8OcAWLK6kdeY=;
	h=References:In-Reply-To:From:Date:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jfZyqxqsS2SD6LoU9GPsH3v6pnxB2h31LlDkrpd7dwz5rQBrkbR/cctOan7nGQ0nb
	 m97x4x/vJkwM/OOyYQvU3RgE4bHvcnHGF0s4iOwld3OHPLWzP9bSMY8FT7z7Ir2Sxy
	 gTrHBhAd5CRvFDc3lFj0s2BW8BfoOp/0U063J8NCV+PVCD2XqZt+WEnx8827p0obIo
	 1bgeITjTI3JDQyREnVMFHqG75+Xc4mxGrsm2dLNSwHfn0zKWaFi3/W6bzcDlJ0I6e8
	 2PXtqdNZSuYwG/1dbk8ZX42JIfoS/q+cVQpxIx+T9dwhPAyEaaRO7GBWmAePKPb9lq
	 6D5dg8MOWnbCg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 068E98085A;
	Wed, 30 Dec 2026 09:02:25 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id EBAC1D3
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 09:02:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id DBB6C8085A
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 09:02:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ecb-HQ00YPwf for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 09:02:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org CF0A18079B
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::112a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::112a; helo=mail-yw1-x112a.google.com;
 envelope-from=fractalclone@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=F3IagP1H
Received: from mail-yw1-x112a.google.com (mail-yw1-x112a.google.com
 [IPv6:2607:f8b0:4864:20::112a])
 by smtp1.osuosl.org (Postfix) with ESMTPS id CF0A18079B
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 09:02:21 +0000 (UTC)
Received: by mail-yw1-x112a.google.com with SMTP id
 00721157ae682-8b95772f672so27296787b3.3
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 01:02:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798621340; x=1799226140; darn=buildroot.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=KTMOUT9ElmFJptv7uNHXIzeNDslpyeNsrz/x4NdtMGg=;
 b=F3IagP1HcZlEo7iIXy8V5VFC9RU6M/mWZUezJ3tEs0vsLVu2EazQCeeTO/Q8JcBMwd
 uqYcWJcqGUEpbV7MTVj9sdJ54j8vmBtXFP53x+nMGCGYQ95a/aa5nAcfxsttfusSKPNX
 NrL5zvhvLhhUQl9B6L4jaXkx+f+GODv7+0gbnh835LGrhQOZ0O8QVwMq+23LFFuyuZJa
 aFctz6WCNhkO8Rz+uS6PVwmh4WTpD74w+s5lYlXk9/jY6rKuEtiUUenPSNgf5pNQ6QH7
 L8mA0MpUYywaArKaznds2sbFgB5k5MtT+F6x++qESesZRXu3AXoXZvstWXWTw83J88Iw
 ZZkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798621340; x=1799226140;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=KTMOUT9ElmFJptv7uNHXIzeNDslpyeNsrz/x4NdtMGg=;
 b=cpqRaV9Bp3w4yNhXNSNhOaBm/xy8kR8/68+JqQDSER8IBV74gq9f4BPs/YEm6nQH4N
 QhBSm9Iu2RFADLJE3dhB2eQqY8USbBIDIrourrvrsFXJcynryDBQioG/zMkhnWVdESQM
 wCYVbbC9D8vzxqMy89g+i6X91eWqsWDPykeLNVmGn+lH+/381kJwAFTuiCySa6zQZ4oU
 6LUItQZI8eHaIG7ydyvOTaYNAWd1prGvEVLGIzAyN6ERMZoJ7PDx43omnFceBWCGv6wa
 mXTM6tORZlgoVjVjEzNxzDY9Ygk2yen7b1pR6aqePgPhAy/X74nFjT7NukQe226+0wyC
 DFBw==
X-Gm-Message-State: AB4q+uHvlCHMSAprJUWPb3ymuhn+wpdKi8VwkxoKABc7AVDIQgarOAji
 NMxbEW27ryjfWC8zeZ48Y5ZaPX1j6cuTTm+gO8mF6gjAgVQsKdq0GuuDrAV4f90PQWqVKnvOvVH
 yiFzEIDX/5+lj07hFgq5I4zyIIroU252RU1V9
X-Gm-Gg: AZFdTZeYhUaabzve9SWDfR16algPA63kdKUKtoSxNHfk96eTBSaJJ711EHWSTHbC/eB
 +Hcvh5UDdQi/iBxr1KoqemV1HSkZJSmrFoCvnC17yVAOCH17Rt0XvB++yu7A5CnMA6C18dwSt/k
 ihUlLMK8LkjCVAclsT50aVh5HV0S0V7ccIzmPi7TWAzagNmCW/0/uCEYMI9JB6Q/1785htSQqY/
 I7Z79WM+4BHCYNI7Sgv1rwblFxXVw3LaEUQJxc3SbHSxuafwG3osZuw4ZwEURmuGaxb5Njlqlf9
 eUCWg8KmCbe/6mLNHoYf1qhwFyV8FvL5uwyK+3Rd03GnZ+aixWCXLT1C1x+m2oCcQaLj0egixqD
 tAfyaHqPcutR+J+kJcQgH63OKQKsgyh4YdLryYXpRHRYDButB+RqqeJdqsPiUEtGa/sXEa5klKx
 7MNQbW1L5oxCycNN2iho7U
X-Received: by 2002:a05:690c:c6c9:b0:8b8:fb32:89a with SMTP id
 00721157ae682-8b91909aa0bmr64688197b3.5.1798621340072; Wed, 30 Dec 2026
 01:02:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208-rock-pi-4b-v5-0-d7b535efcf14@gmail.com>
 <20261208-rock-pi-4b-v5-2-d7b535efcf14@gmail.com> <ay-hfjUB1H99B9ms@windsurf>
In-Reply-To: <ay-hfjUB1H99B9ms@windsurf>
From: Jean-Paul Etienne <fractalclone@gmail.com>
Date: Wed, 30 Dec 2026 10:02:08 +0100
X-Gm-Features: Aa3M54pbGTTdvvNJxTIarQaE7R5qFvhMjbOmjsRWO9fSyq_qQFRQjx4Qlf-qnAI
Message-ID: <CAN7e4jqStOkjj1t=poU0fwrNnqNJzL6F_wMBoTh5bfQQtuiB5g@mail.gmail.com>
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: buildroot@buildroot.org
Subject: Re: [Buildroot] [PATCH v5 2/3] package/radxa-firmware: new package
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============7107706622568788890=="
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=2.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Level: *
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7107706622568788890==
Content-Type: multipart/alternative; boundary="0000000000000f7e610663d62afd"

--0000000000000f7e610663d62afd
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Thomas,
I'll have a look and let you know.
Regards,
Jean-Paul


On Sat, Dec 26, 2026 at 12:24=E2=80=AFPM Thomas Petazzoni <
thomas.petazzoni@bootlin.com> wrote:

> Hello Jean-Paul,
>
> On Tue, Dec 08, 2026 at 08:34:01PM +0100, Jean-Paul Etienne wrote:
> >
> +########################################################################=
########
> > +#
> > +# radxa-firmware
> > +#
> >
> +########################################################################=
########
> > +
> > +RADXA_FIRMWARE_VERSION =3D 0.2.44
> > +RADXA_FIRMWARE_SITE =3D $(call
> github,radxa-pkg,radxa-firmware,$(RADXA_FIRMWARE_VERSION))
> > +RADXA_FIRMWARE_LICENSE =3D PROPRIETARY
>
> The licensing of these firmware repositories is really crappy... Not
> even a file telling you that you're allowed to distribute those
> firmware files.
>
> > +ifeq ($(BR2_PACKAGE_RADXA_FIRMWARE_ROCKPI4),y)
> > +define RADXA_FIRMWARE_INSTALL_TARGET_ROCKPI4
> > +     $(INSTALL) -m 0644 -D \
> > +
>  $(@D)/radxa-firmware/lib/firmware/brcm/brcmfmac43456-sdio.* \
> > +             -t $(TARGET_DIR)/lib/firmware/brcm
> > +     $(INSTALL) -m 0644 -D \
> > +             $(@D)/radxa-firmware/lib/firmware/brcm/BCM4345C5.hcd \
> > +             -t $(TARGET_DIR)/lib/firmware/brcm
>
> These files are also provided in the repo of
> package/armbian-firmware/. Could you check if
> package/armbian-firmware/ could be used instead (of course after being
> extended to cover RockPi4?
>
> Thanks!
>
> Thomas
> --
> Thomas Petazzoni, co-owner and CEO, Bootlin
> Embedded Linux and Kernel engineering and training
> https://bootlin.com
>

--0000000000000f7e610663d62afd
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi Thomas,<div>I&#39;ll have a look and let you know.</div=
><div>Regards,</div><div>Jean-Paul</div><div><br></div></div><br><div class=
=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr=
">On Sat, Dec 26, 2026 at 12:24=E2=80=AFPM Thomas Petazzoni &lt;<a href=3D"=
mailto:thomas.petazzoni@bootlin.com">thomas.petazzoni@bootlin.com</a>&gt; w=
rote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0p=
x 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">Hello Jean=
-Paul,<br>
<br>
On Tue, Dec 08, 2026 at 08:34:01PM +0100, Jean-Paul Etienne wrote:<br>
&gt; +#####################################################################=
###########<br>
&gt; +#<br>
&gt; +# radxa-firmware<br>
&gt; +#<br>
&gt; +#####################################################################=
###########<br>
&gt; +<br>
&gt; +RADXA_FIRMWARE_VERSION =3D 0.2.44<br>
&gt; +RADXA_FIRMWARE_SITE =3D $(call github,radxa-pkg,radxa-firmware,$(RADX=
A_FIRMWARE_VERSION))<br>
&gt; +RADXA_FIRMWARE_LICENSE =3D PROPRIETARY<br>
<br>
The licensing of these firmware repositories is really crappy... Not<br>
even a file telling you that you&#39;re allowed to distribute those<br>
firmware files.<br>
<br>
&gt; +ifeq ($(BR2_PACKAGE_RADXA_FIRMWARE_ROCKPI4),y)<br>
&gt; +define RADXA_FIRMWARE_INSTALL_TARGET_ROCKPI4<br>
&gt; +=C2=A0 =C2=A0 =C2=A0$(INSTALL) -m 0644 -D \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0$(@D)/radxa-firmware/=
lib/firmware/brcm/brcmfmac43456-sdio.* \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0-t $(TARGET_DIR)/lib/=
firmware/brcm<br>
&gt; +=C2=A0 =C2=A0 =C2=A0$(INSTALL) -m 0644 -D \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0$(@D)/radxa-firmware/=
lib/firmware/brcm/BCM4345C5.hcd \<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0-t $(TARGET_DIR)/lib/=
firmware/brcm<br>
<br>
These files are also provided in the repo of<br>
package/armbian-firmware/. Could you check if<br>
package/armbian-firmware/ could be used instead (of course after being<br>
extended to cover RockPi4?<br>
<br>
Thanks!<br>
<br>
Thomas<br>
-- <br>
Thomas Petazzoni, co-owner and CEO, Bootlin<br>
Embedded Linux and Kernel engineering and training<br>
<a href=3D"https://bootlin.com" rel=3D"noreferrer" target=3D"_blank">https:=
//bootlin.com</a><br>
</blockquote></div>

--0000000000000f7e610663d62afd--

--===============7107706622568788890==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

--===============7107706622568788890==--
