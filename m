Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34C8F606A32D
	for <buildroot@archiver.kernel.org>; Tue,  8 Dec 2026 12:11:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=b2ZE4HD2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LBpPxXJP
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 121EF405B2;
	Tue,  8 Dec 2026 12:11:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nGxHKJlFtm1K; Tue,  8 Dec 2026 12:11:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1844D405C4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796731896;
	b=DtvXJNHAjtQ23FCwImQIJPbPtku9b2ze598sYFLguj2B2P4EUvIyjDHWtuQ7mbv5E9zp
	 rWALej9njPBaea2esO5b5KRrIKBFM20h4qX52pmre1Op8koCQAoNXM8Eo49MQmRGPU5dW
	 branRhCUgsiEQVQptmFijdBk1GZWrIeZ3iJMd1J7peVi6/aFkhGacGC7Z6vRDx8ZOHnFn
	 yDVW9BwGiy/tsY13W79TMjB6retESYzan0cJj/nq/oBsw6+6FwyCVjzp3EbRDdBzYCV74
	 GrBTA5Xd1N3nvCVq2PkFQlTqAM7M4gV6QDhM8i05CdetQpA8Yka026TUf7Pf9aUWbwA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796731896;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:To:Cc:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Errors-To:Sender;
	bh=JY0d98E8D//MVQz12P3PiuCHahQhSrt3vgurp7wIwWc=;
	b=VDcHsXblGLhQBh5U5ipPFatK8ltKBbu6UJuae0FD5d1BLEhaWdkIYuALlPQfOYMDWWbt
	 4Ss/WmzW31JfCco4XjQGJFNEPfjMWPpeeFMtAUPV4sGFh9SRI5KGfTiqa8N2FCpclF7gt
	 F9cILIyk0NCAfB1pZzqn4v9cEZg9A9AvQcLbw8M93+YOQZVwxsV15T1EWU4kXvlADLQtB
	 iuzDxEUryZIixuj4vPn/DVCsCphksFC0xj5Ff6CyFxnpKwmaqFz1ZYYW/9ENLtRY0JBOt
	 kOLyjRTSU5psnC1oJlGJTcgrwqYwmtJJZ6fhy0ON4QRvwy6eLrkN8Bas0LOp88DX2oA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796731896;
	bh=JY0d98E8D//MVQz12P3PiuCHahQhSrt3vgurp7wIwWc=;
	h=References:In-Reply-To:From:Date:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=b2ZE4HD2tl3KWNRAVIoWa4Exfwc68dYkggqdPG+PkWTydrf/zOVSoHGSXoCdQmMxP
	 jkwvFrS4bSXxIYjQwMtgvdkoeELYQxqRmqabUZ6lrd/qgsczbf/8dV2ryyKLKh68XH
	 WWpTOgA1KfPhYndz9vg7php1eueOOrSD6K5WZiKiEIW3DBK2RBTBGJTi3AiNLM7KQq
	 qq+pjwJ6UxHm4P937CGyjqBljO/cA4IFldk+Wq9xIorBzqJe3c4hOjLpJLCeJOHtMI
	 xfgJA+OingYrejYroNoKbtldtT0JHvVrJKfR6kQrzfXJwKVwLvPQJg4P+HEAN5k+ML
	 tMfL0PRHXDVGw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1844D405C4;
	Tue,  8 Dec 2026 12:11:36 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id F25251C6
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 12:11:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E3B1580D9D
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 12:11:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZLRLcR2709ZE for <buildroot@buildroot.org>;
 Tue,  8 Dec 2026 12:11:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BA6DE80D98
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::b131"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::b131; helo=mail-yx1-xb131.google.com;
 envelope-from=fractalclone@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=LBpPxXJP
Received: from mail-yx1-xb131.google.com (mail-yx1-xb131.google.com
 [IPv6:2607:f8b0:4864:20::b131])
 by smtp1.osuosl.org (Postfix) with ESMTPS id BA6DE80D98
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 12:11:31 +0000 (UTC)
Received: by mail-yx1-xb131.google.com with SMTP id
 956f58d0204a3-67da3d03263so3981228d50.1
 for <buildroot@buildroot.org>; Tue, 08 Dec 2026 04:11:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796731891; x=1797336691; darn=buildroot.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=12p1kR/7FJkY++sY+TA5eTw9KDiB6hGEBiGyZLh1lok=;
 b=LBpPxXJPlzXW6EwHnZg1N2h3WMIdnG7cApyqlNfQo1/Q/v/qvDQbOqLzDpNDW0GYcQ
 sLEcKmObl6mZz1fFAwF1mI8A0kk5krYGzYJekDElqen2xj3bPWjdLAht7yoGc10Ljncu
 D0eBHOrhsHfgerZHkab1dDSfegCIPu2BuSL+MG46unTDA2VOGR6TAOGDgURilfV/phKc
 gwDMf8nXNj31xNv5alBxh/i4cbRHmhUF5R2muPYlPvjxayzvPY45KHwXCfUGIAfVZ8NT
 BtZPqMcsTMsfw20OF0f65q7ui+ut99FHDgalL+cY9S2z1Rely9f6ZuFToMdXAvoDTwoB
 Vkgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796731891; x=1797336691;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=12p1kR/7FJkY++sY+TA5eTw9KDiB6hGEBiGyZLh1lok=;
 b=uSDfwyF2OEUwvFWlIrIxNj8+41mMG93KrFH+5GzXt6WW03N3cAiqeHfA6xBQKyQHts
 w3qj34kbaTVGurtasW4b5fcz1iQ/Uw+QNP0CaJfrYJCTedKGs0fYuL/VXHQwLRO8vXGU
 kYy3mbGQTjap7Sew4pAEMxYGp9J2ii7Na4A3HkCvm9Lu+0XYVDIcnErioCfRvDm1aCeV
 IKRqYVJ57Sq///6WA2Twc4EWQ5L1Ux7720ffCnj7FJprH95soFO/UkZrYd1mYx28vh9N
 wuExXwG9qLpCjsajzeaZ7ii6UYHcwXnouXH5cTckUIfMKjXPmOWpQValRTW+Q2wbockZ
 cJ+g==
X-Gm-Message-State: AB4q+uFBdBl9brK5I9gaSAFGBUsahP0s0DMhKytCawFkuwlKV87ZYOzc
 G6JR8pZUIQdgQHjOwwF6kkgDjZiKfxC4DaLpjsxaGRIY27cKMQYEn9CmYKaWVScHxFuW5W1DW7Q
 4qhjj9ZKe6+pSZyJTK4N33zDTUZ6DtrP23Bq5
X-Gm-Gg: AZFdTZcobBWbejmN2ZK1gaJbL9XRE/PZxvtz+gjTSdCpSqXX55i2Eu4N5JNS5mYVdp/
 J7asS2Tuw31agmOG98Fl65jkwK6FsYMqYcbCFsZuU0elQFwiJy0byOFEUuPXQ0TlVvN0vuQyagS
 B8BmjrhikVoG0Wfpate2oZXOP/qL2CytkgtvefUwLwHHIEh08139MlfTKGPQcczb8YJxxfuxuoy
 nWFtEXB9gk44g+e9/3H/DI/HbWUAiazE6YtlWwLjoEg1eM1qiCFRLxoWGV1Rujh3cWxPUcXjqN3
 Tou5q7orpbHZ3PR346e+JCb08lD6JTYO/9F0XWV2oc/zkAP9Kx8Ze1ejCbFhl006YSbk5RRxMq3
 NzxLxOZNFTUsoWDfHQDqlKKpg5OXUbwcPSkyq0Q/kP2unu9rsw6JOHLkE6OhQ4CyvNIlon29hss
 M=
X-Received: by 2002:a05:690e:a43:b0:675:5ce8:f03d with SMTP id
 956f58d0204a3-67f72499560mr5864999d50.155.1796731890561; Tue, 08 Dec 2026
 04:11:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261206-rock-pi-4b-v3-0-56f513fdfec6@gmail.com>
 <20261206-rock-pi-4b-v3-1-56f513fdfec6@gmail.com>
 <20261207160618.3473402-1-angelo.compagnucci@gmail.com>
In-Reply-To: <20261207160618.3473402-1-angelo.compagnucci@gmail.com>
From: Jean-Paul Etienne <fractalclone@gmail.com>
Date: Tue, 8 Dec 2026 13:11:19 +0100
X-Gm-Features: Aa3M54rPiZvyhjgN1A2z5Dh5HgYHQXuGus17TK8ugHhtDp2nlP3XFjwP3u438IU
Message-ID: <CAN7e4jr-+QS47Qk-WL13FrkHDvUq3PFvR6ezyBr1HyerwRT1dg@mail.gmail.com>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org, Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Subject: Re: [Buildroot] [PATCH v3 1/3] package/rockchip-rkdeveloptool: new
 host package
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============0976947205777168768=="
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0976947205777168768==
Content-Type: multipart/alternative; boundary="00000000000017f65406621e3e5d"

--00000000000017f65406621e3e5d
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Angelo,
thanks for your comments.
I'll provide a v4 version of the patch series.
Regards,
Jean-Paul

On Mon, Dec 7, 2026 at 5:06=E2=80=AFPM Angelo Compagnucci <
angelo.compagnucci@gmail.com> wrote:

> Hi Jean-Paul,
>
> I need this package for the Luckfox Pico Mini boards (RV1103), to
> flash their SPI NAND. I will send that series on top of yours, so I
> had a close look at this patch. A few remarks below.
>
> On 06/12/26 22:17, Jean-Paul Etienne wrote:
> > rkdeveloptool is an open-source command-line tool
> > used to communicate with Rockchip devices over USB
> > for flashing firmware, reading and writing flash storage
> > and debugging.
> >
> > Signed-off-by: Jean-Paul Etienne <fractalclone@gmail.com>
>
> [...]
>
> > +N:   Jean-Paul Etienne <fractalclone@gmail.com>
> > +F:   package/rockchip-rkdeveloptool
>
> Please add the trailing slash: package/rockchip-rkdeveloptool/
>
> [...]
>
> > +config BR2_PACKAGE_HOST_ROCKCHIP_RKDEVELOPTOOL
> > +     bool "host rockchip-rkdeveloptool"
>
> host-libusb needs host gcc >=3D 4.9. The other host tools using it
> (dfu-util, sunxi-tools, uuu, ...) have this:
>
>         depends on BR2_HOST_GCC_AT_LEAST_4_9 # host-libusb
>
> and a comment for the !BR2_HOST_GCC_AT_LEAST_4_9 case:
>
> comment "host rockchip-rkdeveloptool needs a toolchain w/ host gcc >=3D 4=
.9"
>         depends on !BR2_HOST_GCC_AT_LEAST_4_9
>
> > +     help
> > +       This package contains the Command-line utility used to
> > +       communicate with Rockchip devices over USB for
> > +       flashing firmware, reading and writing flash storage,
> > +       and debugging.
>
> Nit: describe the tool, not the package, e.g. "Command-line tool to
> communicate with Rockchip devices over USB ...".
>
> [...]
>
> > +ROCKCHIP_RKDEVELOPTOOL_SITE =3D
> https://github.com/rockchip-linux/rkdeveloptool.git
> > +ROCKCHIP_RKDEVELOPTOOL_SITE_METHOD =3D git
>
> The sources are on GitHub, so please use the github helper:
>
> ROCKCHIP_RKDEVELOPTOOL_SITE =3D $(call
> github,rockchip-linux,rkdeveloptool,$(ROCKCHIP_RKDEVELOPTOOL_VERSION))
>
> The tarball name in the hash file changes too.
>
> > +ROCKCHIP_RKDEVELOPTOOL_LICENSE =3D GPL-2.0
>
> The sources carry "SPDX-License-Identifier: GPL-2.0+", so this
> should be GPL-2.0+.
>
> > +HOST_ROCKCHIP_RKDEVELOPTOOL_AUTORECONF =3D YES
>
> Please add a short comment on why: the repository has no configure
> script.
>
> Changes Requested:
> https://patchwork.buildroot.org/project/buildroot/patch/20261206-rock-pi-=
4b-v3-1-56f513fdfec6@gmail.com/
>

--00000000000017f65406621e3e5d
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr">Hi Angelo,<div>thanks for your comments.<=
/div><div>I&#39;ll provide a v4 version of the patch series.</div><div>Rega=
rds,</div><div>Jean-Paul</div></div><br><div class=3D"gmail_quote gmail_quo=
te_container"><div dir=3D"ltr" class=3D"gmail_attr">On Mon, Dec 7, 2026 at =
5:06=E2=80=AFPM Angelo Compagnucci &lt;<a href=3D"mailto:angelo.compagnucci=
@gmail.com">angelo.compagnucci@gmail.com</a>&gt; wrote:<br></div><blockquot=
e class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px s=
olid rgb(204,204,204);padding-left:1ex">Hi Jean-Paul,<br>
<br>
I need this package for the Luckfox Pico Mini boards (RV1103), to<br>
flash their SPI NAND. I will send that series on top of yours, so I<br>
had a close look at this patch. A few remarks below.<br>
<br>
On 06/12/26 22:17, Jean-Paul Etienne wrote:<br>
&gt; rkdeveloptool is an open-source command-line tool<br>
&gt; used to communicate with Rockchip devices over USB<br>
&gt; for flashing firmware, reading and writing flash storage<br>
&gt; and debugging.<br>
&gt;<br>
&gt; Signed-off-by: Jean-Paul Etienne &lt;<a href=3D"mailto:fractalclone@gm=
ail.com" target=3D"_blank">fractalclone@gmail.com</a>&gt;<br>
<br>
[...]<br>
<br>
&gt; +N:=C2=A0 =C2=A0Jean-Paul Etienne &lt;<a href=3D"mailto:fractalclone@g=
mail.com" target=3D"_blank">fractalclone@gmail.com</a>&gt;<br>
&gt; +F:=C2=A0 =C2=A0package/rockchip-rkdeveloptool<br>
<br>
Please add the trailing slash: package/rockchip-rkdeveloptool/<br>
<br>
[...]<br>
<br>
&gt; +config BR2_PACKAGE_HOST_ROCKCHIP_RKDEVELOPTOOL<br>
&gt; +=C2=A0 =C2=A0 =C2=A0bool &quot;host rockchip-rkdeveloptool&quot;<br>
<br>
host-libusb needs host gcc &gt;=3D 4.9. The other host tools using it<br>
(dfu-util, sunxi-tools, uuu, ...) have this:<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 depends on BR2_HOST_GCC_AT_LEAST_4_9 # host-lib=
usb<br>
<br>
and a comment for the !BR2_HOST_GCC_AT_LEAST_4_9 case:<br>
<br>
comment &quot;host rockchip-rkdeveloptool needs a toolchain w/ host gcc &gt=
;=3D 4.9&quot;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 depends on !BR2_HOST_GCC_AT_LEAST_4_9<br>
<br>
&gt; +=C2=A0 =C2=A0 =C2=A0help<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0This package contains the Command-line uti=
lity used to<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0communicate with Rockchip devices over USB=
 for<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0flashing firmware, reading and writing fla=
sh storage,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0and debugging.<br>
<br>
Nit: describe the tool, not the package, e.g. &quot;Command-line tool to<br=
>
communicate with Rockchip devices over USB ...&quot;.<br>
<br>
[...]<br>
<br>
&gt; +ROCKCHIP_RKDEVELOPTOOL_SITE =3D <a href=3D"https://github.com/rockchi=
p-linux/rkdeveloptool.git" rel=3D"noreferrer" target=3D"_blank">https://git=
hub.com/rockchip-linux/rkdeveloptool.git</a><br>
&gt; +ROCKCHIP_RKDEVELOPTOOL_SITE_METHOD =3D git<br>
<br>
The sources are on GitHub, so please use the github helper:<br>
<br>
ROCKCHIP_RKDEVELOPTOOL_SITE =3D $(call github,rockchip-linux,rkdeveloptool,=
$(ROCKCHIP_RKDEVELOPTOOL_VERSION))<br>
<br>
The tarball name in the hash file changes too.<br>
<br>
&gt; +ROCKCHIP_RKDEVELOPTOOL_LICENSE =3D GPL-2.0<br>
<br>
The sources carry &quot;SPDX-License-Identifier: GPL-2.0+&quot;, so this<br=
>
should be GPL-2.0+.<br>
<br>
&gt; +HOST_ROCKCHIP_RKDEVELOPTOOL_AUTORECONF =3D YES<br>
<br>
Please add a short comment on why: the repository has no configure<br>
script.<br>
<br>
Changes Requested: <a href=3D"https://patchwork.buildroot.org/project/build=
root/patch/20261206-rock-pi-4b-v3-1-56f513fdfec6@gmail.com/" rel=3D"norefer=
rer" target=3D"_blank">https://patchwork.buildroot.org/project/buildroot/pa=
tch/20261206-rock-pi-4b-v3-1-56f513fdfec6@gmail.com/</a><br>
</blockquote></div></div>

--00000000000017f65406621e3e5d--

--===============0976947205777168768==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

--===============0976947205777168768==--
