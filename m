Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1E21606A682
	for <buildroot@archiver.kernel.org>; Tue,  8 Dec 2026 19:32:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Rw/Za/yq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xxDr6HG/
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B71766088B;
	Tue,  8 Dec 2026 19:32:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5QgV6Dp1svdX; Tue,  8 Dec 2026 19:32:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B0FD0605EF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796758322;
	b=kYpWNIFmjRRhmGEJFCXboRzcVnRsu+t70P0LGUufMwsGI9JOoBrIz3sjWqoMH+mYgblu
	 kcL5JT5GzLx+y3iMmjMg+4v4AUa7l/1ZIDJxaVe6CJeeOQ21moVwo9fnW46fc+adhAYxq
	 fLsmfxLpDm25O/eHuRBrnxDwzCJM0ixe7ZdqbpehhK1T5sQojFWuSc1GOgBsehzEEz6yd
	 HX9uN0yzKgbIxl+0Fpz9N7MnjnWeIzXyOvoowKwYlRrs4VbN7Ne7bKTDKdgLPrXbSuQFI
	 c1v9cd/pyQJX3LFZOJSn1cVAHOE23yfhL5jIRAFEjBf5+j7ZzrbqX8Y0V3bqtOOuyhQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796758322;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:To:Cc:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Errors-To:Sender;
	bh=iktmBtMCYUXNGSL5vm/qplh7EiIbVRSzV9Y+P8OFSI0=;
	b=W2WrU71pd2nMoq66IBB1wKobY6MLrnr5IvKJA25fUCUoygW6+Uf+p0anFyPMH4wtZkfd
	 z1VGhq1f7GLI6ljgLYpbQB2kfGrfj0L0/VWPAgfNlT0kJ2JH3+APuvN/cupvrMaZnXjVs
	 Ome2GqwphrNIu/loBcp9KsLmrMZReQT61/d6TukDKyF95Taj0ykePhZSSZ7/cTlZ6J7yl
	 I46PXor50swFokKudyll/8uhsXs5dpEhwg/dtIY1uz+sDz5/ElCwVRhOg4OMWnKzOxqYO
	 04xNjhraojLfJpYsazdhJ7FoiYsMKLmM7qcyLI+qt7sEI39JXjB2v8fS5DfClax58WA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796758322;
	bh=iktmBtMCYUXNGSL5vm/qplh7EiIbVRSzV9Y+P8OFSI0=;
	h=References:In-Reply-To:From:Date:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Rw/Za/yqpgxqFK4FK3g3U7dBxsHV560Im/en9rmZrYHrixwTc5oQBGPx7i/allylF
	 GBynq+sHsMap5VbMMEZ4/aXNmzDpWjVqmKGU3H4zLvcn52Quq3ortoUuBH9NJzX0TH
	 A2ab5MCKEX1u/CzZdYKX6ZRMsAa1vajyguny5Fu4Hq4rHaSpl46uGDTSM+f1c6TnFZ
	 TMJcH+pS6IpTshLgkAU6kfD6dma2TYBEkorpgYYtUu8hl9nr4qtEsfrzoMhRfgQaER
	 PsMIfMT5Zo0GWlsNcHlnhxRWixa+F16GnVK864Hn9W2LVgS4CNukAaexoBKbf6ic5u
	 fqeZ9C7502rsA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B0FD0605EF;
	Tue,  8 Dec 2026 19:32:02 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 99457325
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 19:32:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7B4A880C7A
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 19:32:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rJiWnjWOtc3x for <buildroot@buildroot.org>;
 Tue,  8 Dec 2026 19:31:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 25CB080C5C
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::112e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::112e; helo=mail-yw1-x112e.google.com;
 envelope-from=fractalclone@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=xxDr6HG/
Received: from mail-yw1-x112e.google.com (mail-yw1-x112e.google.com
 [IPv6:2607:f8b0:4864:20::112e])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 25CB080C5C
 for <buildroot@buildroot.org>; Tue,  8 Dec 2026 19:31:58 +0000 (UTC)
Received: by mail-yw1-x112e.google.com with SMTP id
 00721157ae682-8b5e346b658so2493237b3.3
 for <buildroot@buildroot.org>; Tue, 08 Dec 2026 11:31:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796758318; x=1797363118; darn=buildroot.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=0/eYzkMdU2mzn3ovVEB5+SQKt8/6wE3HkuS8YRIKwe8=;
 b=xxDr6HG/PsFJwkbwshASqwOKLN/7/q1WOj6HVasBOMBJEUKeFx61jTHABGNq/lMa7N
 oZ0vYMfwqjLw0ksCg2UDwBg6tE7/KAKfonBBJHg/OruxhOCn7YTy3/czan7VrkUD3Pki
 FJMK5mXmKDhrZTazcrHwWIb/d16WOKYVI6DZjPDcCy1kAwV6Lk4Q7mVi06lkmfsKwFPi
 GCSa4KDfQp8cUGDDmT9vK49ZcIM/y7GPDZY05ZKsnFf9Q7Y1oksRXg1xEvogpIV/QVm1
 YwrqeRMa2GfoqlEWugHz0XN4OXrZBwSHfU8daQ1xhHk0bFtxFj2+HiPumzdPbwFzLJ1t
 Bxqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796758318; x=1797363118;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=0/eYzkMdU2mzn3ovVEB5+SQKt8/6wE3HkuS8YRIKwe8=;
 b=aI8y2I0mLL44zn7xY5w5R/CL3OAh4wG08QJ73AhcwTLM9t/plD2QvsXXom/t3HbWaj
 KmXvNjjHbWd/mBibFjmxuNZDz6ZMAQHrPEG5jSaIryhfqMGi4gGEbj4CZT1o7/NA65Ao
 8actPqJL1xv+AfSbDqHJ8bNFsDCHRDs2BbuJc9Nu5PNVEuVrU88WDa3qSSFo8qKWdhAQ
 1YeGqvFDGLfok5uZcSH+5/rIq/rsBvh2NJz4mzYNzOqLWuSyC8E7ewyQAfaoBUEJtRoz
 dGBa9G+gvGGkFFdAiEDk8797Vn4iVVOMb2g2FKGDTzCs9/OrUbvbE1g+z7JEXMyHh09G
 FsNA==
X-Gm-Message-State: AB4q+uHqJzWCxzUUa+MVu5JVqHs58z9KNFiCadTwykTLMmmT5VQSTCIW
 5McG2XEa8xCGOdRzo4LqJ2ytrqL5IAwWoMTwqIgV9tdgzJ+PAGvjn/et3oE/EIdmrC5eaAluyAI
 FlhrlyGOilvglsbgMogHPO1fXikWtoQ/MXtbW
X-Gm-Gg: AZFdTZdvS7i2WZdajA928oWEYzEsggrF4YXloCRxzOYlLWHdGElNusbfYFsQR3l1ref
 nVLwTgEd77sMxeeZvojP3UJOdb8CBou3NxWf3Mphx4mah0FTY8z+6gcKToY9CaSpo/AHVz1bxhN
 FZpm6CSLUh7su75H0OoN9KFZYXt0ilDQqYbU4VaRSLEokBrmPr3KnByUdFbthavtqgzmQf+Z9mk
 mJW18ap630EG+pr0Cyou6CUcrNMAwbFGH8kwVxlmJuDviF/TqkPmh1wrtuno5eE52neDR9h1Z08
 tomrOZbJFyFzEeuYFkgntx4nU1/eS1cMGqYJxRZWdtT+5E7AIBcH0draAWEXjbP0mBFLbahKil1
 TgJ8cvclYf18e8BvGASaFbG00o55OeMpxkoiI6za1un4y1NFUCDOaIUKaWmmktsnA7/vfbZzTow
 ==
X-Received: by 2002:a05:690e:1183:b0:67d:e4c3:d850 with SMTP id
 956f58d0204a3-6802db50682mr40751d50.80.1796758317622; Tue, 08 Dec 2026
 11:31:57 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208-rock-pi-4b-v4-0-903547f4c575@gmail.com>
 <20261208-rock-pi-4b-v4-1-903547f4c575@gmail.com>
 <20261208163516.2496014-1-angelo.compagnucci@gmail.com>
In-Reply-To: <20261208163516.2496014-1-angelo.compagnucci@gmail.com>
From: Jean-Paul Etienne <fractalclone@gmail.com>
Date: Tue, 8 Dec 2026 20:31:46 +0100
X-Gm-Features: Aa3M54o5bLk7dIvLmh79EpsDnDzYrJJRicOsU3xO83d0ZWzf4bihPVIolLoZnHY
Message-ID: <CAN7e4jqkLy0kDhLYrsnHvSNSZF=uNeV30-UZQkrrVMToFcVy=Q@mail.gmail.com>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org, Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Subject: Re: [Buildroot] [PATCH v4 1/3] package/rockchip-rkdeveloptool: new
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
Content-Type: multipart/mixed; boundary="===============3591112817866768456=="
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3591112817866768456==
Content-Type: multipart/alternative; boundary="00000000000044e752066224657e"

--00000000000044e752066224657e
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Angelo,
thanks for the review,
fixes will be v5 version of the patch series
Regards,
Jean-Paul


On Tue, Dec 8, 2026 at 5:35=E2=80=AFPM Angelo Compagnucci <
angelo.compagnucci@gmail.com> wrote:

> Hi Jean-Paul,
>
> Thanks for v4. All my v3 remarks are addressed but one, see below.
> It builds fine here.
>
> On 08/12/26 15:02, Jean-Paul Etienne wrote:
> > rkdeveloptool is an open-source command-line tool
> > used to communicate with Rockchip devices over USB
> > for flashing firmware, reading and writing flash storage
> > and debugging.
> >
> > Signed-off-by: Jean-Paul Etienne <fractalclone@gmail.com>
> > ---
>
> The changelog is missing. The manual asks for one in each patch,
> below the "---" line [1]. The cover letter only says "account for
> comments from Angelo Compagnucci", which does not tell what changed.
> For example:
>
> Changes v3 -> v4:
>   - use the github helper  (suggested by Angelo)
>   - license is GPL-2.0+  (suggested by Angelo)
>   - depend on host gcc >=3D 4.9 for host-libusb  (suggested by Angelo)
>   - add the trailing slash in DEVELOPERS  (suggested by Angelo)
>   - reword the help text  (suggested by Angelo)
>   - explain why autoreconf is needed  (suggested by Angelo)
>
> The same goes for patches 2/3 and 3/3: their v3 changes are only in
> the cover letter.
>
> [...]
>
> > +config BR2_PACKAGE_HOST_ROCKCHIP_RKDEVELOPTOOL
> > +     bool "host rockchip-rkdeveloptool"
> > +     depends on BR2_TOOLCHAIN_GCC_AT_LEAST_4_9 # host-libusb
>
> This is the target toolchain version. host-libusb needs the host
> gcc, so this should be:
>
>         depends on BR2_HOST_GCC_AT_LEAST_4_9 # host-libusb
>
> It also matches your comment below, which already uses
> BR2_HOST_GCC_AT_LEAST_4_9.
>
> > +comment "host rockchip-rkdeveloptool needs a toolchain w/ host gcc >=
=3D
> 4.9"
> > +     depends on !BR2_HOST_GCC_AT_LEAST_4_9
>
> [...]
>
> [1]
> https://buildroot.org/downloads/manual/manual.html#_patch_revision_change=
log
>
> Changes Requested:
> https://patchwork.buildroot.org/project/buildroot/patch/20261208-rock-pi-=
4b-v4-1-903547f4c575@gmail.com/
>

--00000000000044e752066224657e
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr">Hi=C2=A0Angelo,<div>thanks for the review=
,</div><div>fixes will be v5 version of the patch series</div><div>Regards,=
</div><div>Jean-Paul</div><div><br></div></div><br><div class=3D"gmail_quot=
e gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Tue, Dec =
8, 2026 at 5:35=E2=80=AFPM Angelo Compagnucci &lt;<a href=3D"mailto:angelo.=
compagnucci@gmail.com">angelo.compagnucci@gmail.com</a>&gt; wrote:<br></div=
><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border=
-left:1px solid rgb(204,204,204);padding-left:1ex">Hi Jean-Paul,<br>
<br>
Thanks for v4. All my v3 remarks are addressed but one, see below.<br>
It builds fine here.<br>
<br>
On 08/12/26 15:02, Jean-Paul Etienne wrote:<br>
&gt; rkdeveloptool is an open-source command-line tool<br>
&gt; used to communicate with Rockchip devices over USB<br>
&gt; for flashing firmware, reading and writing flash storage<br>
&gt; and debugging.<br>
&gt;<br>
&gt; Signed-off-by: Jean-Paul Etienne &lt;<a href=3D"mailto:fractalclone@gm=
ail.com" target=3D"_blank">fractalclone@gmail.com</a>&gt;<br>
&gt; ---<br>
<br>
The changelog is missing. The manual asks for one in each patch,<br>
below the &quot;---&quot; line [1]. The cover letter only says &quot;accoun=
t for<br>
comments from Angelo Compagnucci&quot;, which does not tell what changed.<b=
r>
For example:<br>
<br>
Changes v3 -&gt; v4:<br>
=C2=A0 - use the github helper=C2=A0 (suggested by Angelo)<br>
=C2=A0 - license is GPL-2.0+=C2=A0 (suggested by Angelo)<br>
=C2=A0 - depend on host gcc &gt;=3D 4.9 for host-libusb=C2=A0 (suggested by=
 Angelo)<br>
=C2=A0 - add the trailing slash in DEVELOPERS=C2=A0 (suggested by Angelo)<b=
r>
=C2=A0 - reword the help text=C2=A0 (suggested by Angelo)<br>
=C2=A0 - explain why autoreconf is needed=C2=A0 (suggested by Angelo)<br>
<br>
The same goes for patches 2/3 and 3/3: their v3 changes are only in<br>
the cover letter.<br>
<br>
[...]<br>
<br>
&gt; +config BR2_PACKAGE_HOST_ROCKCHIP_RKDEVELOPTOOL<br>
&gt; +=C2=A0 =C2=A0 =C2=A0bool &quot;host rockchip-rkdeveloptool&quot;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0depends on BR2_TOOLCHAIN_GCC_AT_LEAST_4_9 # host-=
libusb<br>
<br>
This is the target toolchain version. host-libusb needs the host<br>
gcc, so this should be:<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 depends on BR2_HOST_GCC_AT_LEAST_4_9 # host-lib=
usb<br>
<br>
It also matches your comment below, which already uses<br>
BR2_HOST_GCC_AT_LEAST_4_9.<br>
<br>
&gt; +comment &quot;host rockchip-rkdeveloptool needs a toolchain w/ host g=
cc &gt;=3D 4.9&quot;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0depends on !BR2_HOST_GCC_AT_LEAST_4_9<br>
<br>
[...]<br>
<br>
[1] <a href=3D"https://buildroot.org/downloads/manual/manual.html#_patch_re=
vision_changelog" rel=3D"noreferrer" target=3D"_blank">https://buildroot.or=
g/downloads/manual/manual.html#_patch_revision_changelog</a><br>
<br>
Changes Requested: <a href=3D"https://patchwork.buildroot.org/project/build=
root/patch/20261208-rock-pi-4b-v4-1-903547f4c575@gmail.com/" rel=3D"norefer=
rer" target=3D"_blank">https://patchwork.buildroot.org/project/buildroot/pa=
tch/20261208-rock-pi-4b-v4-1-903547f4c575@gmail.com/</a><br>
</blockquote></div></div>

--00000000000044e752066224657e--

--===============3591112817866768456==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

--===============3591112817866768456==--
