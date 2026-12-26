Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A80FF606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 13:41:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=oWTH0jNH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F3oI/2kp
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 71C814062F;
	Sat, 26 Dec 2026 13:41:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id e2eNz9sEHTjl; Sat, 26 Dec 2026 13:41:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 981C24062A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798292500;
	b=Ihmsm0OgoMKNpSf880xfwpZzCbtNwUMlKtIeMxyucxn7VAKOCi7t9bWt0lYV6ufMIzBs
	 VH38lp29EvaZulg7U5j4rcDBr4GyjD8A+OUEYvWcAfYawpx8uyYO6lEfKRHR6ruNXogOg
	 YUzeElCvsEFxz5p/j8bpVW3Z7judR6ZbS09NM68+k01wkb/1F7McfaM/jtTS5viQjlvj3
	 rjKatzz6rB9Qg23RTn2cyxS3GcyLyb5dUaaCXuFQONybHllrn4L/ftXTC9EZMMq/fy5mi
	 H8cK8PDVOPoyiNBTqxplSZdx9XPu6ZGfvgAXOMrFVDMGv7/CdHqQN01Fq72ixgMjE2w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798292500;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:To:Cc:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Errors-To:Sender;
	bh=1YxGZITe0fo8xCuuN7NeFY9Xk4cbBe/pAkACH1XBx/c=;
	b=Yc7uB1bRO2/BW2j+6ABJTy2vIBwXED2Jljx+/XJ6DOZHR11n/q9f5ky1xuplbFpGDaVb
	 2wEY5eUc8McHYjYp6ZUkOnxZtoM51FaioLrsANf2/BY42jOJAReueJGcVK29ItCDQXQKO
	 fnmUPpFijwzSMrsZZtlDrHp0fArH5xL3ZAkOPfKchRByBd1tQZLYUpqB4iH0mtJZ3LOiD
	 FQuTMoGxkmmi4NIkeRuLwULiBLdeZrSYwNFsboKpT1OyRfguK2FKEN57sC+iAEAaB+bal
	 qEWcTqRa0maIeYnOWFEg667Z4VBD0E1SmTcDxDx1Ib4hxo2R+iHjw2jX2kx8dnZtngg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798292500;
	bh=1YxGZITe0fo8xCuuN7NeFY9Xk4cbBe/pAkACH1XBx/c=;
	h=References:In-Reply-To:From:Date:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=oWTH0jNHpN8kZ8VsHyPY4BlTfMA7wYxf1t4IfjpDWoQhnY4RS4069d+kMsGI+irsV
	 yiZhKA+0SsZAVafrgLhyQpOLFZaVB5vJRKNqTBSK1K3SVlBRjHx7y9WM7t+zuBETiw
	 1TH0QZSUy7mOirbVU62BTdu5No2qi5Ur8E5OwiTfSC1U1jEZ+T1A031uNiRYc1CvUj
	 dqEeaw26fASMtDzQdhHvNxbEUHYXSZtP115QLUVIhZ8tCV6uTsKGHMU4O9/zjPF2k7
	 RKJKhRN6YtwO8oT7EzgxKqXjYGHHRp2oojxr9Ik9LL900yweq/wRhtykMXbC9gYrp0
	 6IrAaX/arjpdw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 981C24062A;
	Sat, 26 Dec 2026 13:41:40 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 8FADF22B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 13:41:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7576340082
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 13:41:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id puvQzaG-8jDp for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 13:41:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 547FF400BD
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::234"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::234; helo=mail-oi1-x234.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=F3oI/2kp
Received: from mail-oi1-x234.google.com (mail-oi1-x234.google.com
 [IPv6:2607:f8b0:4864:20::234])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 547FF400BD
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 13:41:35 +0000 (UTC)
Received: by mail-oi1-x234.google.com with SMTP id
 5614622812f47-4e4a4d77e5bso2461416b6e.0
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 05:41:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798292495; x=1798897295; darn=buildroot.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=6Ua8LVL96IvIapYI9qcia7t/L0lzxWRSOQFm88rWEKc=;
 b=F3oI/2kpjIaHPnVJCEN26iRMiLaQwiTv1zJX4b4ytnO0GsL0grJE+jF//u9n5U1iV9
 lyzWrZERRr8JC279ttQUKsd3KnaEbwtXDuMWlMfK2W34KvPLqYo0VGPG9vONbnNk7yYu
 ArJGFgXUdVnexTHsPL2SNUmsVp6qOXhcK+aOnRP78a7Uy/mEFZPuI8uvBfwWj/yAoM5X
 tQfdz4t13pnuQj5jc3pf7rhERUS1Do24E1VethSbGux8qLgdOOSjD2j921bB/o1egYoU
 IcClaIxtasnX4EpNedDiqRIklsYmf08uB1kqi2X6jZszVJBTpZzMVrfV+fR5CJNbxhOy
 QOag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798292495; x=1798897295;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=6Ua8LVL96IvIapYI9qcia7t/L0lzxWRSOQFm88rWEKc=;
 b=fINDJyvZAjKLsoJYg7SNDTAKLoHqETkx+a+0MMTH4Y7pgRCXHdqqgA16ycmA3udo/G
 AcrWgLzMPrdRO2Xu+DjlMwHvZGQS3W5srXwnAQAluvvhPyXoUE9QnajoQLeE0CR6rnvb
 Qm0g/vrSBjzWF9m3iZlgmeIk2A3NxZC+zGrlJfkAzME0H7XhfXXADJpM4vr6PgfQFR18
 hhBsn93QP0uzhVHFHo1qrFOeQt2FOKYQiEEtGQKo6IA2dWirI8SgCv29YyWJ54RoIdQG
 +qxQvQ6FbM06q2JaWrhqSVV+HQdGAZaqCMSGNuw66TZoWkBBSGmbKXOtGBsvAXSU/6NI
 uDow==
X-Gm-Message-State: AB4q+uFbfx0mvCPHFwDqGlSd1otEjhY/2HwflZzOHXhY05c1KOtjUZtr
 mTQh70YJQqP+ujuZg1OOv9RAlFx7iy5w7zDkZy47068Z7DrMAvhoWTBdhtZ0MIFwedNVXY4r9Tp
 rf7yIlUugSvVF2vmn/a2mj82wNNHp+d7yXYy+
X-Gm-Gg: AZFdTZcVfRMgZmSs0NI6Oa/cn5O5lKH5uqXQNleiwfuP/Xm5PSziq2SpXn4KNHSGmgP
 AiMqEJp0p0CBRHzQv6M6KwIptoecs0L6R4hv6ExADL55a4Ru3+668rsvXYe0YP/SYkt0uKD6JTS
 CFlR5PcSsWwoP5cRjhUMGeBvA3DmPWa7yyxi680HxZ5mGx/zhImeh1Q3JkCuJydP60EUO/B3WDa
 bBEDADJ3oERZg3Ia+50Ljs/+nHbJS8We5ZCnUHIEKkqy+L6jU3MDa+fDKkdRIzwb+r4m3z5DcwB
 rwEN/lzy4a1sUh6SDQ/AWeBVTv1GYEDmL7p9Yld7r4DPWnBvUXm3tka+Tqk09q3J6pztQ0lq9E7
 llEFpV21374r4d+Tfvr8vMNYdc0r7pipb3kU1xGGnhU6clB83/XnAcouL
X-Received: by 2002:a05:6808:2f0e:b0:57e:989d:e941 with SMTP id
 5614622812f47-5892d1904bemr10403252b6e.18.1798292494799; Sat, 26 Dec 2026
 05:41:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207151938.3109010-1-angelo.compagnucci@gmail.com>
 <ay7jOvU9EBpvetTf@windsurf>
 <CA+TH9Vm3cfgnkszKfsLsdbe3SAxwbXyZ+vwen96WuFN6b8Jnag@mail.gmail.com>
 <ay-6Yc2e2-MSeYx3@windsurf>
In-Reply-To: <ay-6Yc2e2-MSeYx3@windsurf>
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Date: Sat, 26 Dec 2026 14:41:22 +0100
X-Gm-Features: Aa3M54re6YZZMWYAAkc-zGpaQD9_pLZBgSebqZmzbPYM4r5hzHpumt4p1mYWJa0
Message-ID: <CA+TH9VmU43fb-cW0do4AWU9VzJ7dXUb8w7nRCR8wZvtANKfOfg@mail.gmail.com>
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: buildroot <buildroot@buildroot.org>, 
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Subject: Re: [Buildroot] [PATCH] package/esp-hosted: add a firmware build
 script
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============8592881961202427503=="
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=1.9 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Level: *
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8592881961202427503==
Content-Type: multipart/alternative; boundary="0000000000005ad99e06638999a9"

--0000000000005ad99e06638999a9
Content-Type: text/plain; charset="UTF-8"

Profile: http://it.linkedin.com/in/compagnucciangelo

Il sab 26 dic 2026, 14:02 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
ha scritto:

> On Sat, Dec 26, 2026 at 10:36:47AM +0100, Angelo Compagnucci wrote:
>
> > It really depends on how you engineered your board, but the most basic
> thing to
> > do is let esp-hosted flash the driver by itself.
>
> Hu? "let esp-hosted flash the driver by itself"? Are you talking about
> the esp-hosted Linux kernel driver flashing the firmware to the ESP
> chip? Not following you.
>

Once you have esp-hosted flashed on the esp, you can use the Linux driver
to push the new firmware into the module.
In this you do not need any external tool.

> This requires having the esp-hosted firmware already flashed on the esp
> module,
> > and this can be done in several ways.
> > The easiest is having a programming header on the board which you can
> use with
> > a fixture.
> > The other option is to have a UART connect to the chip serial port.
>
> UART between the ESP chip and your main SoC, so that the Linux running
> on your embedded hardware can flash/reflash the ESP firmware?
>

If you connect a UART to the esp programming port from your SoC, you can
flash the firmware of a virgin module the same way you flash it with the
usb-uart programmer of any esp module. The UART is used for flashing, then
you need to connect also the sdio port.
There are few alternative software to do that, the most famous and
supported by espressif is esptool.


> > It's not random stuff: is exactly the IDF tooling needed for building
> that
> > version of the esp hosted firmware.
> > I wouldn't think having that machinery in builroot actually is a good
> idea. Esp
> > IDF is a complex machinery and you'll need it seldomly.
> >
> > I'm using it exactly like that and I couldn't find any discomfort
> honestly.
>
> Hm, OK. Let's see what Giulio thinks. On the other hand, it's just a
> small side utility shell script, people not interested are not forced
> to use it. Giulio?
>

That's the idea: the project already offers pre built firmwares you can
flash, but not for all the modules versions and not all the configurations.
Having this script will help people wanting to built the exact same version
of the firmware bundled with the Linux driver.


> Thomas
> --
> Thomas Petazzoni, co-owner and CEO, Bootlin
> Embedded Linux and Kernel engineering and training
> https://bootlin.com
>

--0000000000005ad99e06638999a9
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><div><br></div><div><br></div><div data-smartmail=3D=
"gmail_signature">Profile: <a href=3D"http://it.linkedin.com/in/compagnucci=
angelo" target=3D"_blank">http://it.linkedin.com/in/compagnucciangelo</a></=
div><br><div class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" c=
lass=3D"gmail_attr">Il sab 26 dic 2026, 14:02 Thomas Petazzoni &lt;<a href=
=3D"mailto:thomas.petazzoni@bootlin.com">thomas.petazzoni@bootlin.com</a>&g=
t; ha scritto:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0=
 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">On Sat, Dec 26, 2026=
 at 10:36:47AM +0100, Angelo Compagnucci wrote:<br>
<br>
&gt; It really depends on how you engineered your board, but the most basic=
 thing to<br>
&gt; do is let esp-hosted flash the driver by itself.<br>
<br>
Hu? &quot;let esp-hosted flash the driver by itself&quot;? Are you talking =
about<br>
the esp-hosted Linux kernel driver flashing the firmware to the ESP<br>
chip? Not following you.<br></blockquote></div></div><div dir=3D"auto"><br>=
</div><div dir=3D"auto">Once you have esp-hosted flashed on the esp, you ca=
n use the Linux driver to push the new firmware into the module.</div><div =
dir=3D"auto">In this you do not need any external tool.</div><div dir=3D"au=
to"><br></div><div dir=3D"auto"><div class=3D"gmail_quote gmail_quote_conta=
iner"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-l=
eft:1px #ccc solid;padding-left:1ex">
&gt; This requires having the esp-hosted firmware already flashed on the es=
p module,<br>
&gt; and this can be done in several ways.<br>
&gt; The easiest is having a programming header on the board which you can =
use with<br>
&gt; a fixture.<br>
&gt; The other option is to have a UART connect to the chip serial port.<br=
>
<br>
UART between the ESP chip and your main SoC, so that the Linux running<br>
on your embedded hardware can flash/reflash the ESP firmware?<br></blockquo=
te></div></div><div dir=3D"auto"><br></div><div dir=3D"auto">If you connect=
 a UART to the esp programming port from your SoC, you can flash the firmwa=
re of a virgin module the same way you flash it with the usb-uart programme=
r of any esp module. The UART is used for flashing, then you need to connec=
t also the sdio port.</div><div dir=3D"auto">There are few alternative soft=
ware to do that, the most famous and supported by espressif is esptool.</di=
v><div dir=3D"auto"><br></div><div dir=3D"auto"><div class=3D"gmail_quote g=
mail_quote_container"><blockquote class=3D"gmail_quote" style=3D"margin:0 0=
 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
&gt; It&#39;s not random stuff: is exactly the IDF tooling needed for build=
ing that<br>
&gt; version of the esp hosted firmware.<br>
&gt; I wouldn&#39;t think having that machinery in builroot actually is a g=
ood idea. Esp<br>
&gt; IDF is a complex machinery and you&#39;ll need it seldomly.<br>
&gt; <br>
&gt; I&#39;m using it exactly like that and I couldn&#39;t find any discomf=
ort honestly.<br>
<br>
Hm, OK. Let&#39;s see what Giulio thinks. On the other hand, it&#39;s just =
a<br>
small side utility shell script, people not interested are not forced<br>
to use it. Giulio?<br></blockquote></div></div><div dir=3D"auto"><br></div>=
<div dir=3D"auto">That&#39;s the idea: the project already offers pre built=
 firmwares you can flash, but not for all the modules versions and not all =
the configurations.</div><div dir=3D"auto">Having this script will help peo=
ple wanting to built the exact same version of the firmware bundled with th=
e Linux driver.</div><div dir=3D"auto"><br></div><div dir=3D"auto"><div cla=
ss=3D"gmail_quote gmail_quote_container"><blockquote class=3D"gmail_quote" =
style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
Thomas<br>
-- <br>
Thomas Petazzoni, co-owner and CEO, Bootlin<br>
Embedded Linux and Kernel engineering and training<br>
<a href=3D"https://bootlin.com" rel=3D"noreferrer noreferrer" target=3D"_bl=
ank">https://bootlin.com</a><br>
</blockquote></div></div></div>

--0000000000005ad99e06638999a9--

--===============8592881961202427503==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

--===============8592881961202427503==--
