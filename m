Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1087F606A331
	for <buildroot@archiver.kernel.org>; Mon, 14 Dec 2026 16:57:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=PmzsrPAY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=euMWlx5w
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D453D60867;
	Mon, 14 Dec 2026 16:57:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id p2O0-ZfhrhrA; Mon, 14 Dec 2026 16:57:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 92108608B1
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797267437;
	b=np+35C/jrikslYgIk9OQgIA8eyz3+XHpfgIjDlYszPBSXSL4J5ZaU0so6RIxKuZrWBz1
	 TMvKP7fAqFcnhd6h/uptAzINhbxxl+g3j9YN94aBeCKrhLGvc9n/BAf9yHDU59cvNKVLr
	 ZtfD8tasEjPKIQO/UxAoCyfipq1OWN6cluIt0wxo0ro7bPA2d0ZNN0kvXWXeyiWVHGrkw
	 hZ6FO95UVyrP0nAP6LjxlaCOObAGslYpb7vhRJMRmeXszcvLMcibU7rLlCaXpnlhfomH2
	 anwMhFP2Uc2IB+DEtYR23XUVZ6khteAnJxWflx0NanrU9fFkOVp+CxglQNj9lbyk+8g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797267437;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Errors-To:Sender;
	bh=VrWguEUJuIyDDG8vZuAHCKksi6GQz3vmWVkBo0pFvmI=;
	b=CAI3/iC0UKvEqQRp6LuBozCDayOn88PHjyNEvt05Hc8Vs68jfYp1HmKEMbbR7VB4fa/a
	 tu2ftjMKxl/Lfq7AWOst6fCKDCDkdgAonx+ETExUKGoz/s/4z6DYu9NTN5FybxIlYk6ko
	 n0iv6qIHl5IOtSCqGrLVuUYSCSQs8r5MqeIRkXiBpcLyDvDXXO765dru+tiS/gDaScJ8s
	 qfdl10yK5JRvzcRJUNPmJnIvXG6UiD2uNaJ56Tgqqu50fZ220HUBCa7P+M/oarb+nO5OC
	 3wCkWIhUfoRiY6a6iF/TvfdRt+6lbGVAxU1pl0wUaVhtultcoXg5E8CrZfl0eoya9fw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797267437;
	bh=VrWguEUJuIyDDG8vZuAHCKksi6GQz3vmWVkBo0pFvmI=;
	h=References:In-Reply-To:From:Date:To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=PmzsrPAYwN1+gc9quInYp6atWMjqO29YMfVbyJC8AO7Yc6jIgz63JdjLQi9A/BUnK
	 U3yaTToa6SGVRFprZV6ilIGrQIgYFbYWfMTCNcUoNUXRcTzsUYDVVF+DmGB53JFIUV
	 T+NDHu2Dh3xm5Ww/VDks5eQy05G6NVwIYR2ARXj/Y59jqTzRnEN2SfE4+ENj73WLLw
	 Fq9rCwuUPmTQwZABD4hwmVBYoOsSTjntAB7oyxIOx/UHqJxTh+mOl5/ZV8xJtKEtEk
	 i8DqdT5NHe0NjRHM5iL3GWYqhpyNacbxTHLXJFZHUz2v8fAx6aPhen4JnO5sNDRl00
	 PioH8xydtLUtg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 92108608B1;
	Mon, 14 Dec 2026 16:57:17 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6E716372
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 16:57:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 536CC406B2
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 16:57:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FYHSk4V43Qsk for <buildroot@buildroot.org>;
 Mon, 14 Dec 2026 16:57:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 0032440697
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::c2a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2a; helo=mail-oo1-xc2a.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=euMWlx5w
Received: from mail-oo1-xc2a.google.com (mail-oo1-xc2a.google.com
 [IPv6:2607:f8b0:4864:20::c2a])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 0032440697
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 16:57:14 +0000 (UTC)
Received: by mail-oo1-xc2a.google.com with SMTP id
 006d021491bc7-702fd86d674so4380681eaf.2
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 08:57:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797267433; x=1797872233; darn=buildroot.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=v4Dox0K4YZMIfYQqmE+c/kIM3g8YCelUOBKxYE/ZXZ0=;
 b=euMWlx5wkZ74YDpfNfCPnXfoh3fyrQv6VhsqA7xCRQsycFF0YwP55wEUx6+XswgUxz
 qcHHWLbhH3Cfbtq2+g2iWxUuEiuCLZpqT8yW8Qu35R5GcrkrwzxK6NynCP1GTKE6zNGx
 Lbj0bsyPlVOaZs6msPWnr5ub2f+h90FTFueD5hjjDZ9WrTH0KUqoKXviPg8ZSol9SSNU
 K0VYP1BfP0RKNrQPLvBWm/sCJAWI9kkYvRuzJ7rkU55EnF0Xn1eKoMqnA8edvP7zm/Y4
 T7NEBzHb+Yz84DV6xBCePKSYnZvZB8+QfLww1wOa+8o1zMpaJr7BlqqTTBeJq/c/T85j
 50WQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797267433; x=1797872233;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=v4Dox0K4YZMIfYQqmE+c/kIM3g8YCelUOBKxYE/ZXZ0=;
 b=ApLhBDoUUhv/+Chb37XPwMqUXuPfr06CjmVwgHoyUvRmTZ1/5dl8Hmw/A/eKZANVFl
 JGVF1Ha0pLtX8cxY25U1R78SSs3R9KYdPRBlP/cvqJfSe8UfOrRt3ITz5qFFToIBSxNq
 ul8xSQDQaK56KS+4+MR8xqVr2iM9+s8UQoOGKOb1TGGleXBkgdScOUiVOpm44i6TzUFM
 9phvAq+xdYOx2kSOmzJfp1dcD9AMCbUmTvSwp05gk4HUW4r95LDqVY/sJkxFDR8f7HQC
 xirxJNy5z5ksrtYu1HirP2yLOkpydj27+AwPhT7ardJtmooF85csCwmebh//z4anvR1o
 b29A==
X-Gm-Message-State: APuU4Z/EbYKLG2ExiS9MPTAkCQpD0Rcku+euhxS0Lu7zczkfCQ/YQztm
 JMuo0KjiGhIZJeGWUIGcUdXwgF1CgsI7eE2yMe2FxMCqm3xqtiozr1XlZr/LsZlcn9TMkDYdm8f
 hDVBYs4degI8MRq4cwo49DYt05tHDk4V2UQ==
X-Gm-Gg: AZFdTZcqlRxdoYD2zBITu0R0lkvA8Bv/zezKO3OghJF31hTwQ8LkPDX0QdjRPn8i7n6
 pnYr1hMa6gzDf0vfWhW54mcR3rotEj3zInw1a/eqf4LJTrkGZ0pVZJsd9QvH5eVqanyJ/B5aPSZ
 mr2QtHokMQPP/k6Swn47R2LADiZ8PaLf/9PKA38k0cjIdRumPZ0K84StaPldATh14XXoOWfQQtn
 TBZAkhPTp3x2YC5QKKUlJeUsL5/XTlwMO8SBWFEuIE2Iz+KiMBMU/sXZuQP+LGo2armbJ9Fvq/G
 0OVC6BfKv9yie4R+wB31klug8Q/DjawiLU5mUvlv5j2f1Ab6fBAqkDCwOT5ja6XlYLrFm73B2ig
 VRui8W7WpPlZ5s+qtNll6anSYpXChl/koHQ9YCQ==
X-Received: by 2002:a05:6820:2912:b0:71b:7b42:845d with SMTP id
 006d021491bc7-71c6238e378mr6605035eaf.28.1797267433482; Mon, 14 Dec 2026
 08:57:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261213181751.3366596-1-angelo.compagnucci@gmail.com>
 <ax-1L76zGuYldrQc@windsurf>
 <CA+TH9VnRj=Db3Of0pUcGzO-BFF_Sv2DQo_ovFJXsi+ih1z=+Vw@mail.gmail.com>
In-Reply-To: <CA+TH9VnRj=Db3Of0pUcGzO-BFF_Sv2DQo_ovFJXsi+ih1z=+Vw@mail.gmail.com>
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Date: Mon, 14 Dec 2026 17:57:01 +0100
X-Gm-Features: Aa3M54oeUQ_t-DoSZX1D6w0x3GWCVYkIE4Hjs3CqgKUQulS1uwYnHEbCRMjLTaU
Message-ID: <CA+TH9VnAmNk68V=qCKdBwPZix1UC83BTawTjXr40w4oyZfg34g@mail.gmail.com>
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Subject: Re: [Buildroot] [RFC] Converting the docs to Markdown,
 Sphinx and Read the Docs
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: buildroot <buildroot@buildroot.org>
Content-Type: multipart/mixed; boundary="===============6588668923313822602=="
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6588668923313822602==
Content-Type: multipart/alternative; boundary="000000000000f06ec406629aee2c"

--000000000000f06ec406629aee2c
Content-Type: text/plain; charset="UTF-8"

Il lun 14 dic 2026, 17:41 Angelo Compagnucci <angelo.compagnucci@gmail.com>
ha scritto:

>
>
> Profile: http://it.linkedin.com/in/compagnucciangelo
>
> Il lun 14 dic 2026, 10:24 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
> ha scritto:
>
>> Hello!
>>
>> Very good that you pick this up, especially the conversion to use Read
>> the Docs.
>>
>> On Sun, Dec 13, 2026 at 07:17:51PM +0100, Angelo Compagnucci wrote:
>>
>> > I worked on the "board documentation" idea from the ELCE 2024
>> > Developer Days [1]:
>> > - make the board readme.txt files easy to find, as web pages;
>> > - move the manual to Markdown, with a sidebar to move around.
>> >
>> > With the help of AI, I wrote a Python script, utils/docs-to-markdown,
>> > that converts the documentation:
>> > - board readme.txt files become readme.md;
>> > - the manual .adoc files become MyST Markdown, built with Sphinx and
>> >   the Read the Docs theme.
>>
>> Are the board README files then somehow integrated in the overall
>> Buildroot documentation?
>>
>
> Yes!
>
>
>> > What the result looks like:
>> > - The HTML manual has one page per chapter, a sidebar and a search
>> >   box. It can be hosted on Read the Docs, which only needs a
>> >   .readthedocs.yaml file.
>> > - The make targets stay the same: manual-html, manual-text,
>> >   manual-pdf and manual-epub.
>> > - A Boards section is made from the board readmes: one page per
>>
>> So this board section is in the manual?
>>
>
> Absolutely! In the Boards section.
>
>
>> >   board, grouped by vendor, with the list of defconfigs using it.
>> >   A last page lists the defconfigs with no readme. The section is in
>> >   the HTML manual only, not in the PDF or text manual.
>> > - adding-board-support asks for a readme.md in each new board
>> >   directory, for what goes beyond the minimal defconfig.
>>
>> > Before sending the series, I would like to know what you think:
>> >
>> > 1. How do you want to get it? I suggest a):
>> >    a) only the tooling (patches 1 to 4) on the list, for review. The
>> >       conversion commits are made when applying, with the commands
>> >       given in their commit messages. The hand-made patches (306 and
>> >       307) follow on the list later;
>> >    b) the 307 patches on the list;
>> >    c) a few big patches: the qemu readmes, the other readmes, the
>> >       manual. The manual one is about 640 KB, which is likely over
>> >       the list limit;
>>
>> I would do (c). For the list limit: we can manually approve some
>> e-mails that exceed the list limit, so that's not a big problem.
>>
>
> They are going to be big! For sure!
>
>
>> > 2. Can the board readmes be converted first (patches 1, 2 and 5 to
>> >    231)? They do not need the manual change.
>> >
>> > 3. For the hosting of the HTML manual, I suggest Read the Docs:
>> >    - it is free for open source projects; it shows a small ad;
>> >    - it rebuilds the manual on each push, with no work on our side;
>> >    - it can keep one manual per release tag, next to the master one;
>> >    - it also offers the PDF and ePub, and a search box.
>> >    The series already has the .readthedocs.yaml it needs. Someone with
>> >    access to the GitLab project only has to import it once on
>> >    readthedocs.org. Is that fine for you?
>> >
>> > The branch is here:
>> > https://github.com/angeloc/buildroot/tree/board-docs
>>
>> Can you somehow put online the rendered manual, so that we can have a
>> look at the result?
>>
>
> Don't know how! Let me have a look!
>

https://buildroot-temp.readthedocs.io/en/latest/

Here it is!


>
>> Thanks a lot!
>>
>
> You're welcome!
>
>
>> Thomas
>> --
>> Thomas Petazzoni, co-owner and CEO, Bootlin
>> Embedded Linux and Kernel engineering and training
>> https://bootlin.com
>>
>

--000000000000f06ec406629aee2c
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div dir=3D"auto"><br></div><div class=3D"gmail_quote gma=
il_quote_container" dir=3D"auto"><div dir=3D"ltr" class=3D"gmail_attr">Il l=
un 14 dic 2026, 17:41 Angelo Compagnucci &lt;<a href=3D"mailto:angelo.compa=
gnucci@gmail.com">angelo.compagnucci@gmail.com</a>&gt; ha scritto:<br></div=
><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1=
px #ccc solid;padding-left:1ex"><div dir=3D"auto"><div><div><br></div><div>=
<br></div><div data-smartmail=3D"gmail_signature">Profile: <a href=3D"http:=
//it.linkedin.com/in/compagnucciangelo" target=3D"_blank" rel=3D"noreferrer=
">http://it.linkedin.com/in/compagnucciangelo</a></div><br><div class=3D"gm=
ail_quote"><div dir=3D"ltr" class=3D"gmail_attr">Il lun 14 dic 2026, 10:24 =
Thomas Petazzoni &lt;<a href=3D"mailto:thomas.petazzoni@bootlin.com" target=
=3D"_blank" rel=3D"noreferrer">thomas.petazzoni@bootlin.com</a>&gt; ha scri=
tto:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;=
border-left:1px #ccc solid;padding-left:1ex">Hello!<br>
<br>
Very good that you pick this up, especially the conversion to use Read<br>
the Docs.<br>
<br>
On Sun, Dec 13, 2026 at 07:17:51PM +0100, Angelo Compagnucci wrote:<br>
<br>
&gt; I worked on the &quot;board documentation&quot; idea from the ELCE 202=
4<br>
&gt; Developer Days [1]:<br>
&gt; - make the board readme.txt files easy to find, as web pages;<br>
&gt; - move the manual to Markdown, with a sidebar to move around.<br>
&gt; <br>
&gt; With the help of AI, I wrote a Python script, utils/docs-to-markdown,<=
br>
&gt; that converts the documentation:<br>
&gt; - board readme.txt files become readme.md;<br>
&gt; - the manual .adoc files become MyST Markdown, built with Sphinx and<b=
r>
&gt;=C2=A0 =C2=A0the Read the Docs theme.<br>
<br>
Are the board README files then somehow integrated in the overall<br>
Buildroot documentation?<br></blockquote></div></div><div dir=3D"auto"><br>=
</div><div dir=3D"auto">Yes!</div><div dir=3D"auto"><br></div><div dir=3D"a=
uto"><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"=
margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
&gt; What the result looks like:<br>
&gt; - The HTML manual has one page per chapter, a sidebar and a search<br>
&gt;=C2=A0 =C2=A0box. It can be hosted on Read the Docs, which only needs a=
<br>
&gt;=C2=A0 =C2=A0.readthedocs.yaml file.<br>
&gt; - The make targets stay the same: manual-html, manual-text,<br>
&gt;=C2=A0 =C2=A0manual-pdf and manual-epub.<br>
&gt; - A Boards section is made from the board readmes: one page per<br>
<br>
So this board section is in the manual?<br></blockquote></div></div><div di=
r=3D"auto"><br></div><div dir=3D"auto">Absolutely! In the Boards section.</=
div><div dir=3D"auto"><br></div><div dir=3D"auto"><div class=3D"gmail_quote=
"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:=
1px #ccc solid;padding-left:1ex">
<br>
&gt;=C2=A0 =C2=A0board, grouped by vendor, with the list of defconfigs usin=
g it.<br>
&gt;=C2=A0 =C2=A0A last page lists the defconfigs with no readme. The secti=
on is in<br>
&gt;=C2=A0 =C2=A0the HTML manual only, not in the PDF or text manual.<br>
&gt; - adding-board-support asks for a readme.md in each new board<br>
&gt;=C2=A0 =C2=A0directory, for what goes beyond the minimal defconfig.<br>
<br>
&gt; Before sending the series, I would like to know what you think:<br>
&gt; <br>
&gt; 1. How do you want to get it? I suggest a):<br>
&gt;=C2=A0 =C2=A0 a) only the tooling (patches 1 to 4) on the list, for rev=
iew. The<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0conversion commits are made when applying, w=
ith the commands<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0given in their commit messages. The hand-mad=
e patches (306 and<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0307) follow on the list later;<br>
&gt;=C2=A0 =C2=A0 b) the 307 patches on the list;<br>
&gt;=C2=A0 =C2=A0 c) a few big patches: the qemu readmes, the other readmes=
, the<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0manual. The manual one is about 640 KB, whic=
h is likely over<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0the list limit;<br>
<br>
I would do (c). For the list limit: we can manually approve some<br>
e-mails that exceed the list limit, so that&#39;s not a big problem.<br></b=
lockquote></div></div><div dir=3D"auto"><br></div><div dir=3D"auto">They ar=
e going to be big! For sure!</div><div dir=3D"auto"><br></div><div dir=3D"a=
uto"><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"=
margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
&gt; 2. Can the board readmes be converted first (patches 1, 2 and 5 to<br>
&gt;=C2=A0 =C2=A0 231)? They do not need the manual change.<br>
&gt; <br>
&gt; 3. For the hosting of the HTML manual, I suggest Read the Docs:<br>
&gt;=C2=A0 =C2=A0 - it is free for open source projects; it shows a small a=
d;<br>
&gt;=C2=A0 =C2=A0 - it rebuilds the manual on each push, with no work on ou=
r side;<br>
&gt;=C2=A0 =C2=A0 - it can keep one manual per release tag, next to the mas=
ter one;<br>
&gt;=C2=A0 =C2=A0 - it also offers the PDF and ePub, and a search box.<br>
&gt;=C2=A0 =C2=A0 The series already has the .readthedocs.yaml it needs. So=
meone with<br>
&gt;=C2=A0 =C2=A0 access to the GitLab project only has to import it once o=
n<br>
&gt;=C2=A0 =C2=A0 <a href=3D"http://readthedocs.org" rel=3D"noreferrer nore=
ferrer noreferrer" target=3D"_blank">readthedocs.org</a>. Is that fine for =
you?<br>
&gt; <br>
&gt; The branch is here:<br>
&gt; <a href=3D"https://github.com/angeloc/buildroot/tree/board-docs" rel=
=3D"noreferrer noreferrer noreferrer" target=3D"_blank">https://github.com/=
angeloc/buildroot/tree/board-docs</a><br>
<br>
Can you somehow put online the rendered manual, so that we can have a<br>
look at the result?<br></blockquote></div></div><div dir=3D"auto"><br></div=
><div dir=3D"auto">Don&#39;t know how! Let me have a look!</div></div></blo=
ckquote></div><div dir=3D"auto"><br></div><div dir=3D"auto"><a href=3D"http=
s://buildroot-temp.readthedocs.io/en/latest/">https://buildroot-temp.readth=
edocs.io/en/latest/</a></div><div dir=3D"auto"><br></div><div dir=3D"auto">=
Here it is!</div><div dir=3D"auto"><br></div><div class=3D"gmail_quote gmai=
l_quote_container" dir=3D"auto"><blockquote class=3D"gmail_quote" style=3D"=
margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><div dir=3D"=
auto"><div dir=3D"auto"><br></div><div dir=3D"auto"><div class=3D"gmail_quo=
te"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-lef=
t:1px #ccc solid;padding-left:1ex">
<br>
Thanks a lot!<br></blockquote></div></div><div dir=3D"auto"><br></div><div =
dir=3D"auto">You&#39;re welcome!</div><div dir=3D"auto"><br></div><div dir=
=3D"auto"><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" styl=
e=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
Thomas<br>
-- <br>
Thomas Petazzoni, co-owner and CEO, Bootlin<br>
Embedded Linux and Kernel engineering and training<br>
<a href=3D"https://bootlin.com" rel=3D"noreferrer noreferrer noreferrer" ta=
rget=3D"_blank">https://bootlin.com</a><br>
</blockquote></div></div></div>
</blockquote></div></div>

--000000000000f06ec406629aee2c--

--===============6588668923313822602==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

--===============6588668923313822602==--
