Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BFE5606A31C
	for <buildroot@archiver.kernel.org>; Mon,  7 Dec 2026 20:55:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=OuvC4zdi;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tRK2Nwzh
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6EC23605E3;
	Mon,  7 Dec 2026 20:55:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0H2WZLGnwhtf; Mon,  7 Dec 2026 20:55:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 86F26605EF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796676941;
	b=WG06wYzAo99aka3gd/UMaenXHttg9KJngyaFii4XmUYbwXpGncw7HKEr/v60+fH/k8tU
	 c+0p64VgLo+F6yOH6M+FPEyYZ7B80aDDcBUd0hvcnR6iQzqGIMR2VqDdcX5q8SQxqX3FI
	 EUKu2EYW54z7wTyhWAJ/3lDND5/EUR8MSgmmeXqjTkBV69loReDGDVt33gnsscIbbshGX
	 QOuCq31rDEBlW53gENAA5e/NyOrr/OkyjsEKNwd/1Yg2ouMg6wcDPBnqZ08vhv7Yk6C2B
	 Hy+gVww/SebtkhayhShCuOGvqRqOSLexnh4hy9V5vkcLYg1JkMlRMwwjetx8uNDTT0Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796676941;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:To:Cc:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Errors-To:Sender;
	bh=xnhEsTSK6Md0viC6gCScM9EG1d3qXX5Z5lU5WpGKEO0=;
	b=QGEQ+WBRawDkEatl4RompAGWUK9jx+OJBuwBnk9bnTQQvh7XV3Q3ueYKXfohbLXzaTdT
	 Ur6+/BFYPR0tlcEe3s/uXCC9bj/01qsVDZLw3W5OXiG6zW8iEkZAagw+k2VQQq0X9wjGE
	 va3UFwq8AKaYRwIjJR+GxFJhQ0997v8o24W9cnI0iHN9qZkwgHV2SHBkMjFyBvK2tFv48
	 B6aVTl2uw/lkP3e6oIkBUH0EeWUPZbEuBmWE+x5SBkMl1zNkwwpIlQb5aGCEEOXuo3Q86
	 eIAGzExeuq7t9yZKVHm6ICXb1JCqWNhymikUvhW5ExQUBvL9cN+69UBdf7hl+kPlMiQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796676941;
	bh=xnhEsTSK6Md0viC6gCScM9EG1d3qXX5Z5lU5WpGKEO0=;
	h=References:In-Reply-To:From:Date:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=OuvC4zdi2OzyRKk9FVT7I8XZ/XJ/ZAYJsZoxz7ElHbtHDnYY71qglf8PWXdMFXyO1
	 8Q4qahqSglBCLz+sw0WltpA/dhht/F0IdqzSK5B+Uyx7gwYUAhbaIlelhmYZpBtJA9
	 bfX2zADGA2jSTbpRNWmp86HiW82s/oAkIqVNS1Wv0pkEOhejYrAhlbEDQu9ZSMEzic
	 5cJgkvyzeYDEehUutiYd4uChTPW6sq9jIoHnzrOSam4RUvi7FrwUx2ng5ii+5k2kii
	 +V0zlEAFM/NOYvwjDzC5nTvtdviBgKE489IpCmwkrYlOMVORq7ZCZ2q/uIGP01RzIm
	 qEYS1E+GLYYgg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 86F26605EF;
	Mon,  7 Dec 2026 20:55:41 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6593E2FF
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 20:55:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 4AD5A400F1
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 20:55:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OkAfNSm5BeOY for <buildroot@buildroot.org>;
 Mon,  7 Dec 2026 20:55:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 5374840082
Authentication-Results: smtp2.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::229"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::229; helo=mail-oi1-x229.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=tRK2Nwzh
Received: from mail-oi1-x229.google.com (mail-oi1-x229.google.com
 [IPv6:2607:f8b0:4864:20::229])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5374840082
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 20:55:39 +0000 (UTC)
Received: by mail-oi1-x229.google.com with SMTP id
 5614622812f47-57309bd40b1so1699999b6e.3
 for <buildroot@buildroot.org>; Mon, 07 Dec 2026 12:55:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796676938; x=1797281738; darn=buildroot.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=9njKsBgIXMDMD/Trm7f5dRojZHQ4epV7KH3FoiHZl9M=;
 b=tRK2NwzhRHeh06XfwzXWOjvDPcfCWCfItNQayG/csVKypN97lAZWqwDW1fQXdmSjYw
 tg5ILXvR7rLnzF9edUzhxwWnU9uOJKYoN3GexIg0sUggRZvbNXmo42fJgdQx6Wy+YHwp
 vMfB6rZvj3kqqKmYjmP0+nve2kkOY2HkPowWq3+CHfnJodUgtMWSrET52PssrnkanOwz
 4mDaT8a03oSsJMcj7ZTOjruM8ddMtEW2Qu+m/DQP8/+6Ds3HqXBLI/tTmDJowUOmS91l
 astECd5WeqqSYamcIKyAj8p+kuyvx1rxZqHFB8JP3dhGdl0EysbUjpA9dnx/kV4ncUV/
 n2rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796676938; x=1797281738;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=9njKsBgIXMDMD/Trm7f5dRojZHQ4epV7KH3FoiHZl9M=;
 b=BRjZt3Clifui7QpqsZMucOiJy30mSD9BTe3BJabnMfq8Zd3lL3FeZT8oJtDm5N1qeL
 659wh1Vm2kIAbdmglJmaaQu0ZiC7SR0ERDWXxepkCwfsW5LOhHfIO2VOfkIWMzk8iJHo
 6aoKokEO/Zg5No+821TwfjqZcHS/I3nQY0XI3hsJzxO0MSztSOyX1/0Hffu5uRVXnBV9
 Sdy1pFQUhJ9P39R3AO4aG8qZTMMLVjKnfDlPccUVjINy5Ltx8XcLlW1d+97VOiRyRp0I
 pv0iv3xARkECgnTJMGWZiFlbtCPE3MrRx+0si2BtgXVRokFlzSVTd8ROH5Jbi24yBj78
 4+aQ==
X-Gm-Message-State: APuU4Z8CfC7mpf33DBFRrjSM4u+Q40Y38D2B2E4sZ14PcYiZCD6z6IzZ
 us+QzSCK6EQRcBrd5dBr1Aql2CYWXhm7AF7TecUjwYmJKFMWRt7VqyRAzoyw+cPW6ao3sgNZuUD
 K75bEOv5hlEN8xehFcIjaR0DkH1k7WfinlJp1
X-Gm-Gg: AZFdTZfc9olHNVCnmDtN3RGyynPBFHwbtuUntCKCpzNmM7lfJrrCGIUzS6nqtJLaJCr
 MnUcKo0xVGiN3xb/DgJnFWivLP2Kkd9k87AziGQYeT16O+NPNT+Pm2vsJGeKY5oRS1AIjhleG3Y
 mGBDBnqIVyl6ATI98w07GMIWrgWr0OV6T+Q9S4H0zQ8rE2dt9Fru+YSeRg+JLi3tNPAkkjrKYY5
 KIb2tJNzMIHzxlFBSOJvJ9UVhA8L9CWhDDMLrB5hsXVNak29V2PUJyU17NIRCMETQfDR+Q+zmvS
 0mPFJ96VFQcKh8hr2kT6HnyBJeQK1Um7YY7KTkYoJBPQEc9S2kUUcspzEb6L9wofDD767xrgi23
 +X2UJ9jTX0q/kcbuiY2bhCz/bfZ+UQ9tODt0=
X-Received: by 2002:a05:6808:179b:b0:4f5:20:d847 with SMTP id
 5614622812f47-57f207a5e2cmr9835851b6e.36.1796676938190; Mon, 07 Dec 2026
 12:55:38 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207181225.199487-1-angelo.compagnucci@gmail.com>
 <CAOMZO5CCnMK5=7_zxh4QX4ZRocpBkVM5gOqMUzdeMS64msZabQ@mail.gmail.com>
In-Reply-To: <CAOMZO5CCnMK5=7_zxh4QX4ZRocpBkVM5gOqMUzdeMS64msZabQ@mail.gmail.com>
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Date: Mon, 7 Dec 2026 21:55:25 +0100
X-Gm-Features: Aa3M54p6scN7z0uHVhz037tkRwVEbRrkcsI7_FHl1FLh0g_Hx4sYICuL8DZIxFY
Message-ID: <CA+TH9V=YS7P4gSGouE8c0ZC0Q6YK9KcijWH7oYL_UKHFj=hk3Q@mail.gmail.com>
To: Fabio Estevam <festevam@gmail.com>
Cc: buildroot <buildroot@buildroot.org>,
 Jean-Paul Etienne <fractalclone@gmail.com>, 
 Kilian Zinnecker <kilian.zinnecker@mail.de>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Subject: Re: [Buildroot] [PATCH 0/4] Luckfox Pico Mini A and B: new
 defconfigs
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============8436932499698661485=="
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=1.9 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Level: *
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8436932499698661485==
Content-Type: multipart/alternative; boundary="000000000000ad5abc066211722e"

--000000000000ad5abc066211722e
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello Fabio,

Profile: http://it.linkedin.com/in/compagnucciangelo

Il lun 7 dic 2026, 20:51 Fabio Estevam <festevam@gmail.com> ha scritto:

> Hi Angelo,
>
> On Mon, Dec 7, 2026 at 3:12=E2=80=AFPM Angelo Compagnucci
> <angelo.compagnucci@gmail.com> wrote:
>
> > The RV1103/RV1106 is not supported in mainline yet. In Linux, the
> > devicetrees from Simon Glass and the peripheral support from Vladislav
> > Leonov are still under review. The U-Boot series from Simon Glass is
> > deferred on patchwork, and with the current situation between Simon
> > and the U-Boot project I don't expect it to be merged soon.
>
> Care to submit Simon's patch series that adds support for RV1103B/1106
> to U-Boot?
>

Not sure to understand here. Should I resubmit a patchset already deferred
on U-Boot under mu name? Because if I repost the same series, I doubt it
will move any forward...


> The initial RV1103B support in Linux has been accepted, so we can use
> OF_UPSTREAM in U-Boot.
>
> Thanks
>

--000000000000ad5abc066211722e
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><div>Hello Fabio,</div><div><br></div><div data-smar=
tmail=3D"gmail_signature">Profile: <a href=3D"http://it.linkedin.com/in/com=
pagnucciangelo" target=3D"_blank">http://it.linkedin.com/in/compagnucciange=
lo</a></div><br><div class=3D"gmail_quote gmail_quote_container"><div dir=
=3D"ltr" class=3D"gmail_attr">Il lun 7 dic 2026, 20:51 Fabio Estevam &lt;<a=
 href=3D"mailto:festevam@gmail.com">festevam@gmail.com</a>&gt; ha scritto:<=
br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;borde=
r-left:1px #ccc solid;padding-left:1ex">Hi Angelo,<br>
<br>
On Mon, Dec 7, 2026 at 3:12=E2=80=AFPM Angelo Compagnucci<br>
&lt;<a href=3D"mailto:angelo.compagnucci@gmail.com" target=3D"_blank" rel=
=3D"noreferrer">angelo.compagnucci@gmail.com</a>&gt; wrote:<br>
<br>
&gt; The RV1103/RV1106 is not supported in mainline yet. In Linux, the<br>
&gt; devicetrees from Simon Glass and the peripheral support from Vladislav=
<br>
&gt; Leonov are still under review. The U-Boot series from Simon Glass is<b=
r>
&gt; deferred on patchwork, and with the current situation between Simon<br=
>
&gt; and the U-Boot project I don&#39;t expect it to be merged soon.<br>
<br>
Care to submit Simon&#39;s patch series that adds support for RV1103B/1106<=
br>
to U-Boot?<br></blockquote></div></div><div dir=3D"auto"><br></div><div dir=
=3D"auto">Not sure to understand here. Should I resubmit a patchset already=
 deferred on U-Boot under mu name? Because if I repost the same series, I d=
oubt it will move any forward...</div><div dir=3D"auto"><br></div><div dir=
=3D"auto"><div class=3D"gmail_quote gmail_quote_container"><blockquote clas=
s=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;pad=
ding-left:1ex">
<br>
The initial RV1103B support in Linux has been accepted, so we can use<br>
OF_UPSTREAM in U-Boot.<br>
<br>
Thanks<br>
</blockquote></div></div></div>

--000000000000ad5abc066211722e--

--===============8436932499698661485==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

--===============8436932499698661485==--
