Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6747C606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 09:37:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=oicOGaHb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FkF4PqSI
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3744D80966;
	Sat, 26 Dec 2026 09:37:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9NrOW67wfQCq; Sat, 26 Dec 2026 09:37:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 155A480872
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798277823;
	b=q80TQ5zpgfGyKxFGdWz2slDjU1z8/C+W/oCQElivdahQqI+jr0Kc4Zs49h/wVjTndM9B
	 OVXDw0W4ZYu4lr/62ok0AYA2/vDljFaAQ5XtOG2eByuEpgcPFY1HhLMQW8UJuDLnn5b6X
	 keaiGrxsnjp1PcTftAzqH7hf7ah1iGUNu5H5BPYZmRAG/DGfIQKluyDzFqPSdLvt7aqoY
	 GoCmqR1Jl7qyau0IuPsV9wbOzA4+g1ooUB80pQDmgDWECY63cpC2laAl9Pb4TmOstUL2Y
	 RY02vj2PanTPAZUm8ApH5jKT1VYHw8uw1rEJgPUpxG5x/q/aC4B6RXkl6md7EIigAWQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798277823;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:To:Cc:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Errors-To:Sender;
	bh=OpSRUkBcvt/UtdUuPghPc3T+V1yCgmSN78hn9upm8NU=;
	b=V9Tqn0xm+zs8SAkIbTwWBJ3ffG7OyW7KynZuxPffijPI3obS7ojr4ZZT4FXlS0n6Vxip
	 TnYNtBcz1mnbHwes5gQKklmWJ2El8kyu58HD6w6Yl0mV406yWIn+yYsCAg1ihr+spTIxB
	 H4/VvLGT6k0qpNsuDtu4+5ZsMTFJ4cUR7pE+RP1YV4qmploxK6Yud1ZIwARi1nSVE1940
	 WZWBLz/5J63z0/qrjN1qScmODG78ih1d1Z82dz2YnG0x8KFa6iQO1NQNF6KersiGsBSLi
	 5IBf9KJGRLyRp/rzVHdJgs7FCBatjsEMIxI9771m9lCpMneYZN4eHb8flUTw2o6hlpw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798277823;
	bh=OpSRUkBcvt/UtdUuPghPc3T+V1yCgmSN78hn9upm8NU=;
	h=References:In-Reply-To:From:Date:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=oicOGaHbbyzMLSzp7Y4yP9/UJ8CwX62cM7SpgARZTzwOz/KAt/ji1a9kyKwM7Kq5w
	 fsLpCw3tL6FmdmII9NjYWrLn6qrHeP1uiwToTWTcrM+riO1Bi+sWWkZskSAetfIiEf
	 JXvQxTFyj0TyB1QIqWy7R/T0lSRVpxapCk6t6oDxmaD927qVnhU1yTZ8YJN59xW0VE
	 3JKH+OhB/oNo+45tagcLmSW4ZT4s8PJ5eXeVC50KgGEqcUdR2qA7ayI8fueB1gueTn
	 Qc7LeipIPHo8+1S3RbhuRnObxat6wZQwvCQLqtmAHmdfe3M4tmEWNqdYWe1hpEq6jl
	 1vzRx8PUkA5Fg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 155A480872;
	Sat, 26 Dec 2026 09:37:03 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 9ED2AD3
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 09:37:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9096340604
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 09:37:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 30vGeA6tjAVz for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 09:37:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 2E2C6405DC
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::232"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::232; helo=mail-oi1-x232.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=FkF4PqSI
Received: from mail-oi1-x232.google.com (mail-oi1-x232.google.com
 [IPv6:2607:f8b0:4864:20::232])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 2E2C6405DC
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 09:36:59 +0000 (UTC)
Received: by mail-oi1-x232.google.com with SMTP id
 5614622812f47-4b190cdc9feso2297003b6e.0
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 01:36:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798277819; x=1798882619; darn=buildroot.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Nt6Y1FoNalVrcB4OlZPvh6jWIxgj3+XluTThP9dIHHA=;
 b=FkF4PqSIFH0xtYVWBqohZs/aHSBLtDx7XZkm8Bc03ugy6M0wqOYrFbZx6PxBKdtAKn
 9mHR1b8h4CzYJ+/riylTSwehQf5CEW6MNS1WMfci7hJeJ9Ls/6/BPXXOCE2TaM0tCas+
 i+MRMrG3/anm6sYGpTITrQkVyN1jnaO/uTAro8S8U3YzBX+9AGYVJfMFuWg5iMNHY9bd
 x6u0KbPOM/UWzpUWKwd7VRRt2CJXH2SJcPftUTVMV40GvIM8D7J3pXYHfUsww/3SGAfS
 ij5h4A5XB1uRwtJDrU/fnO1MDTZj1AK4oae2QMajXmNwPMSu4I90PFb6O3lpIkTtV007
 e9WA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798277819; x=1798882619;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Nt6Y1FoNalVrcB4OlZPvh6jWIxgj3+XluTThP9dIHHA=;
 b=IKshrI1RgsNGyeJKkE+zgDeQyDnwOGbS8BnrPKzE5gfgZV43cpucVQZXC7cSKgT9KO
 QrMxAt+mm7xJ9n8lKuXBRfHUMSnXfNqGbGIvbS/j6q4H8/Wz3qeRPPmrAC/KJXbbLP0g
 rcyPftD13ccoJYXHQpaLkgCpHRShQ2+bT/BYm2EtGQc3/canwTLngKYJeeY2zaZgGHhe
 9qfxOC+bFg50Ibt3anLx04YFtkRz9vUgc2+w442/yDJb/k4D/gyzJLyJIy2zSsLEUlej
 JcagCM7odU8tb9zSXarKTC9xNT6V3v9k7lBGND1eXRVBm7B4mAHtKh96v4UUGC5X6iKg
 LboA==
X-Gm-Message-State: AB4q+uGI8pX+E9ceiPpRBZ21KbPvjK/t1HNMiHv0BnvHut/KDjhR3BVg
 B7odKogkrN9B44bkJCPC7C1UdI+xx2BgIHHrL3FZDaPrkdE1SSZKOHDewjh9wYjbFGB74yLJNhD
 OnDJlhTQwAHRNXvDXSKYHNg3FJQFO4easLZj6
X-Gm-Gg: AZFdTZc+CUSGBm5DvLINasZ4xruEummDClfSu7wHCswHXglVP1ZgEV5l9I+teVdl0wr
 N263GZlGtTxX0KawQPNRdF5N+MKnEkp80XbItSl3F1FBnWHeRUJ2ymQyWJvbPO7TebvlbTv8iNp
 68ZmjssJNBAwN+FdcbzgmLsmR1NsYcNCQi6ke8940jHt+a706qltXc8ibfyvwBn4XS7LQLwgZZW
 ZvbvK2YiAldX6gKN6ZPBRuq8O5/BDhjgdPhKQ+Yzi6WfY0QU0tzqjRZfTkUS9hPZonomsFV0aDK
 iGC3Kxc9R3MAmJbn6HNQvb8rjvN9UMY3BOwB+7jzvHZNdplrz0DVvNeoh8e6TcBngbWooW/Xiad
 nHNBcEFdVwKCXBHKAYsr7vgyg9jlf5KCDLXbjFFWQecBBTOdL/DCMfi2b
X-Received: by 2002:a05:6808:238a:b0:580:4804:544d with SMTP id
 5614622812f47-589a3ea29a8mr12025024b6e.56.1798277818985; Sat, 26 Dec 2026
 01:36:58 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207151938.3109010-1-angelo.compagnucci@gmail.com>
 <ay7jOvU9EBpvetTf@windsurf>
In-Reply-To: <ay7jOvU9EBpvetTf@windsurf>
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Date: Sat, 26 Dec 2026 10:36:47 +0100
X-Gm-Features: Aa3M54rem8SwOUAgv5jLP-aJGKYGcPMYDIyuE1Cee_JdJOIUegyOJH_FDU9ke6E
Message-ID: <CA+TH9Vm3cfgnkszKfsLsdbe3SAxwbXyZ+vwen96WuFN6b8Jnag@mail.gmail.com>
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
Content-Type: multipart/mixed; boundary="===============3817570747034789541=="
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-8.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3817570747034789541==
Content-Type: multipart/alternative; boundary="0000000000009bb0100663862e7a"

--0000000000009bb0100663862e7a
Content-Type: text/plain; charset="UTF-8"

Profile: http://it.linkedin.com/in/compagnucciangelo

Il ven 25 dic 2026, 22:44 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
ha scritto:

> Hello,
>
> On Mon, Dec 07, 2026 at 04:19:38PM +0100, Angelo Compagnucci wrote:
> > The driver works only with the ESP firmware of the same esp-hosted
> > version: it checks the firmware version at startup. Espressif
> > publishes prebuilt firmware only for releases, and Buildroot
> > packages a later commit, so the firmware must be built from it.
> >
> > Add build-firmware.sh, which builds the firmware for a given chip
> > and host interface (SDIO or SPI):
> > - it downloads the esp-hosted-linux source of ESP_HOSTED_VERSION;
> > - it runs ESP-IDF in Espressif's docker image, at the version
> >   pinned in esp/esp_driver/.env;
> > - it runs esp/esp_driver/setup.sh there, then idf.py build;
> > - it copies the binaries and the esptool flash arguments to the
> >   output directory.
> >
> > Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
>
> Giulio: you maintain this package, what do you think of this patch?
>
> > diff --git a/package/esp-hosted/Config.in b/package/esp-hosted/Config.in
> > index 42e1afa8c5..22cbb8f327 100644
> > --- a/package/esp-hosted/Config.in
> > +++ b/package/esp-hosted/Config.in
> > @@ -12,6 +12,11 @@ config BR2_PACKAGE_ESP_HOSTED
> >         busses that is selectable. It is compatible with recent Linux
> >         kernels (>= 5.4).
> >
> > +       The driver works only with the ESP firmware of the same
> > +       esp-hosted version. build-firmware.sh, in the package
> > +       directory, builds it with ESP-IDF in Espressif's docker
> > +       image.
> > +
> >  if BR2_PACKAGE_ESP_HOSTED
> >
> >  choice
> > diff --git a/package/esp-hosted/build-firmware.sh
> b/package/esp-hosted/build-firmware.sh
> > new file mode 100755
> > index 0000000000..d0e1d382b9
> > --- /dev/null
> > +++ b/package/esp-hosted/build-firmware.sh
> > @@ -0,0 +1,68 @@
> > +#!/bin/sh
> > +#
> > +# Build the ESP-Hosted-NG firmware for an ESP chip, from the
> > +# esp-hosted version of this package. The driver works only with the
> > +# firmware of its own version.
> > +#
> > +# It runs ESP-IDF in Espressif's docker image, so it needs docker.
> > +#
> > +# Usage: build-firmware.sh <chip> <output-dir> [sdio|spi]
> > +#   chip: esp32, esp32c6, ... (see esp/esp_driver/network_adapter)
> > +#   sdio|spi: the host interface, sdio by default
> > +#
> > +# Then flash the firmware from <output-dir>:
> > +#   esptool.py --chip <chip> write_flash @flash_args
>
> Curious how do you typically flash it from your build machine? Isn't
> the ESP chip connected to the SoC on the embedded board? Or do you
> typically have a side connection to it that allows your build machine
> to connect directly to the ESP chip to reflash its firmware?
>

It really depends on how you engineered your board, but the most basic
thing to do is let esp-hosted flash the driver by itself.
This requires having the esp-hosted firmware already flashed on the esp
module, and this can be done in several ways.
The easiest is having a programming header on the board which you can use
with a fixture.
The other option is to have a UART connect to the chip serial port.


> Have you considered/checked whether it would be possible for Buildroot
> to generate this firmware, instead of having a separate script that
> downloads random stuff, runs things in a Docker container, etc. Or
> maybe the tooling needed is really too much hassle to package in
> Buildroot?
>

It's not random stuff: is exactly the IDF tooling needed for building that
version of the esp hosted firmware.
I wouldn't think having that machinery in builroot actually is a good idea.
Esp IDF is a complex machinery and you'll need it seldomly.

I'm using it exactly like that and I couldn't find any discomfort honestly.


> Thomas
> --
> Thomas Petazzoni, co-owner and CEO, Bootlin
> Embedded Linux and Kernel engineering and training
> https://bootlin.com
>

--0000000000009bb0100663862e7a
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><div><br></div><div><br></div><div data-smartmail=3D=
"gmail_signature">Profile: <a href=3D"http://it.linkedin.com/in/compagnucci=
angelo" target=3D"_blank">http://it.linkedin.com/in/compagnucciangelo</a></=
div><br><div class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" c=
lass=3D"gmail_attr">Il ven 25 dic 2026, 22:44 Thomas Petazzoni &lt;<a href=
=3D"mailto:thomas.petazzoni@bootlin.com">thomas.petazzoni@bootlin.com</a>&g=
t; ha scritto:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0=
 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Hello,<br>
<br>
On Mon, Dec 07, 2026 at 04:19:38PM +0100, Angelo Compagnucci wrote:<br>
&gt; The driver works only with the ESP firmware of the same esp-hosted<br>
&gt; version: it checks the firmware version at startup. Espressif<br>
&gt; publishes prebuilt firmware only for releases, and Buildroot<br>
&gt; packages a later commit, so the firmware must be built from it.<br>
&gt; <br>
&gt; Add build-firmware.sh, which builds the firmware for a given chip<br>
&gt; and host interface (SDIO or SPI):<br>
&gt; - it downloads the esp-hosted-linux source of ESP_HOSTED_VERSION;<br>
&gt; - it runs ESP-IDF in Espressif&#39;s docker image, at the version<br>
&gt;=C2=A0 =C2=A0pinned in esp/esp_driver/.env;<br>
&gt; - it runs esp/esp_driver/setup.sh there, then idf.py build;<br>
&gt; - it copies the binaries and the esptool flash arguments to the<br>
&gt;=C2=A0 =C2=A0output directory.<br>
&gt; <br>
&gt; Signed-off-by: Angelo Compagnucci &lt;<a href=3D"mailto:angelo.compagn=
ucci@gmail.com" target=3D"_blank" rel=3D"noreferrer">angelo.compagnucci@gma=
il.com</a>&gt;<br>
<br>
Giulio: you maintain this package, what do you think of this patch?<br>
<br>
&gt; diff --git a/package/esp-hosted/Config.in b/package/esp-hosted/Config.=
in<br>
&gt; index 42e1afa8c5..22cbb8f327 100644<br>
&gt; --- a/package/esp-hosted/Config.in<br>
&gt; +++ b/package/esp-hosted/Config.in<br>
&gt; @@ -12,6 +12,11 @@ config BR2_PACKAGE_ESP_HOSTED<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0busses that is selectable. It is comp=
atible with recent Linux<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0kernels (&gt;=3D 5.4).<br>
&gt;=C2=A0 <br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0The driver works only with the ESP firmwar=
e of the same<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0esp-hosted version. build-firmware.sh, in =
the package<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0directory, builds it with ESP-IDF in Espre=
ssif&#39;s docker<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0image.<br>
&gt; +<br>
&gt;=C2=A0 if BR2_PACKAGE_ESP_HOSTED<br>
&gt;=C2=A0 <br>
&gt;=C2=A0 choice<br>
&gt; diff --git a/package/esp-hosted/build-firmware.sh b/package/esp-hosted=
/build-firmware.sh<br>
&gt; new file mode 100755<br>
&gt; index 0000000000..d0e1d382b9<br>
&gt; --- /dev/null<br>
&gt; +++ b/package/esp-hosted/build-firmware.sh<br>
&gt; @@ -0,0 +1,68 @@<br>
&gt; +#!/bin/sh<br>
&gt; +#<br>
&gt; +# Build the ESP-Hosted-NG firmware for an ESP chip, from the<br>
&gt; +# esp-hosted version of this package. The driver works only with the<=
br>
&gt; +# firmware of its own version.<br>
&gt; +#<br>
&gt; +# It runs ESP-IDF in Espressif&#39;s docker image, so it needs docker=
.<br>
&gt; +#<br>
&gt; +# Usage: build-firmware.sh &lt;chip&gt; &lt;output-dir&gt; [sdio|spi]=
<br>
&gt; +#=C2=A0 =C2=A0chip: esp32, esp32c6, ... (see esp/esp_driver/network_a=
dapter)<br>
&gt; +#=C2=A0 =C2=A0sdio|spi: the host interface, sdio by default<br>
&gt; +#<br>
&gt; +# Then flash the firmware from &lt;output-dir&gt;:<br>
&gt; +#=C2=A0 =C2=A0esptool.py --chip &lt;chip&gt; write_flash @flash_args<=
br>
<br>
Curious how do you typically flash it from your build machine? Isn&#39;t<br=
>
the ESP chip connected to the SoC on the embedded board? Or do you<br>
typically have a side connection to it that allows your build machine<br>
to connect directly to the ESP chip to reflash its firmware?<br></blockquot=
e></div></div><div dir=3D"auto"><br></div><div dir=3D"auto">It really depen=
ds on how you engineered your board, but the most basic thing to do is let =
esp-hosted flash the driver by itself.</div><div dir=3D"auto">This requires=
 having the esp-hosted firmware already flashed on the esp module, and this=
 can be done in several ways.</div><div dir=3D"auto">The easiest is having =
a programming header on the board which you can use with a fixture.</div><d=
iv dir=3D"auto">The other option is to have a UART connect to the chip seri=
al port.</div><div dir=3D"auto"><br></div><div dir=3D"auto"><div class=3D"g=
mail_quote gmail_quote_container"><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
Have you considered/checked whether it would be possible for Buildroot<br>
to generate this firmware, instead of having a separate script that<br>
downloads random stuff, runs things in a Docker container, etc. Or<br>
maybe the tooling needed is really too much hassle to package in<br>
Buildroot?<br></blockquote></div></div><div dir=3D"auto"><br></div><div dir=
=3D"auto">It&#39;s not random stuff: is exactly the IDF tooling needed for =
building that version of the esp hosted firmware.</div><div dir=3D"auto">I =
wouldn&#39;t think having that machinery in builroot actually is a good ide=
a. Esp IDF is a complex machinery and you&#39;ll need it seldomly.</div><di=
v dir=3D"auto"><br></div><div dir=3D"auto">I&#39;m using it exactly like th=
at and I couldn&#39;t find any discomfort honestly.</div><div dir=3D"auto">=
<br></div><div dir=3D"auto"><div class=3D"gmail_quote gmail_quote_container=
"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:=
1px #ccc solid;padding-left:1ex">
<br>
Thomas<br>
-- <br>
Thomas Petazzoni, co-owner and CEO, Bootlin<br>
Embedded Linux and Kernel engineering and training<br>
<a href=3D"https://bootlin.com" rel=3D"noreferrer noreferrer" target=3D"_bl=
ank">https://bootlin.com</a><br>
</blockquote></div></div></div>

--0000000000009bb0100663862e7a--

--===============3817570747034789541==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

--===============3817570747034789541==--
