Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AEC6606A31A
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 18:59:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=aQlgM8IU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=at4pRaOD
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5448D605D8;
	Sun, 27 Dec 2026 18:59:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ocJXDrnqmuO4; Sun, 27 Dec 2026 18:59:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 4886360608
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798397976;
	b=GzpKomHRSfq7SXL0an8AXm0tBR284RsSBUnXaHmNBuqGbYftguFnQU3TJ67KkBd03zXV
	 /bcqGj69n8m8Z+Q02mVInTdQI+UvgmJmY3UFjfG3Dn6m0SCscexlMZi1Kx8itbftB0Q9U
	 NNAgBsenURbN5OT1Eo75kgNaLh8Kt6eI9ttAx8nYwDVx/VRf02SbeQfFvdJ0VrEX6jmY9
	 OFWXe3VTraL1a4BZ1fY8qEd6nFVGlbSdujaSe5VT9CmDftjQjjPKerfXOQRWB56NnINm9
	 UsI/3InovP0ysPdJk9x0qhCdxfcAkdheRZ3kcdde//Cgkfyj0kmlj9SLoRHNVak9pfQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798397976;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Errors-To:Sender;
	bh=HnjUSH+a931NKn012i5+I+VDEyKAXZ9cMgnnJgsGfVo=;
	b=raaqwnniITBmhnuREhW6Dev9WxTFGxKbDB382mvqwdg29ufXlbbV7hSPT91ROTGXuq/V
	 U5LPM4XQQvG2tf+vqZVd2TEMklT+oRe59g/SrKil/6Mx1sbRxO4ECo+1SyWBmLWfkR85s
	 O1qjcD788PO0U6UqB6FpLwIlhogWUnf2w/LZv4EExYhITkWOZbCT6PNoBxlBHWUsIQTmk
	 71LbwSYeIV0mHNOcdQ/VhD1sjbkyFYSw2xu+X7450UuRzWxnKsX/VNByAgkLh3XtUFptM
	 ik12lMqqNh/v0cpsuiUC3vzXBbpt/9+IRUQMvwN0qUUKSoAx+3FtyKhEB/cDXNzXd8Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798397976;
	bh=HnjUSH+a931NKn012i5+I+VDEyKAXZ9cMgnnJgsGfVo=;
	h=References:In-Reply-To:From:Date:To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=aQlgM8IUjx6Iek6yf15O7aQY4zv22cqRyMm+uLTgJYoHtvo5UvtvZ/nbDlsoVFbtO
	 oVYaLDDV8a0YUsWYZPzJrB/NI9fp1lo7dKsnVPhFM/EesJFAYMVhBN6hcz85PanW59
	 nqlBaXBOxcoLGmuqWFiC12qz9ehavuP1auwtMhWS6E9od5c9UWL5OCKWlOuQlneaib
	 JPoykOi7Y339jWgAO2neAMwmb62K6DawNO3CYNKSiNhfunjKJ1bsVHeHs3oE7/qRUD
	 mNdcR/Xo0lK6Dw51RwRYuheBXLnc0Eet1rWx8mW85q5ikZenA616/ieIsKkzldbwRQ
	 z9DK/MTA7mCnw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4886360608;
	Sun, 27 Dec 2026 18:59:36 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 92796345
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 18:59:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 781968082C
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 18:59:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tmbaXVJnbT_R for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 18:59:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 5FE0D80827
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::32b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32b; helo=mail-ot1-x32b.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=at4pRaOD
Received: from mail-ot1-x32b.google.com (mail-ot1-x32b.google.com
 [IPv6:2607:f8b0:4864:20::32b])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 5FE0D80827
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 18:59:32 +0000 (UTC)
Received: by mail-ot1-x32b.google.com with SMTP id
 46e09a7af769-866c37181a4so654579a34.2
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 10:59:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798397972; x=1799002772; darn=buildroot.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=13PfVsHNvo04odY83SCSygH/fkFiojNjY//Wg+8r3ro=;
 b=at4pRaODityFDEJ4sMzf0NzEOfE8GKdsqmB8Z3Vf2/c0n9fWpW5W6cwp1/9rv+foTQ
 3c5edmkCeZO02ri+vnZnsDSnChNIA6hRBrl6r6bhSLvamRVG1q3MyosOOyduYTct0pPv
 JpFyd7mw7OTQMbyFE/7sqT7P9rEJG66xbe1oASoyFsAdPpqXHuc1qU9OMaDnEoWGZdpM
 wOwNGWH7fDi10szj+ri5f+loejEQKReoYd2zaZULgEshxPrq2pegHTY0sI/KrCvgK1R7
 d7LzHlk8TPtiUsIBF+yRS9xFCM4Pi35EA1+MEoCKc+4mn5H05jp3WIzEp73E4v2XRokj
 Yllw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798397972; x=1799002772;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=13PfVsHNvo04odY83SCSygH/fkFiojNjY//Wg+8r3ro=;
 b=s8PiJ8dr+T5LLVDsIuBHmSdNavLrb0LZ5UR+MzGCK26U+xoFewY5P+rzAXsOaLONLB
 +GK0fpxqhydq0j0ftHn7qh3XMxHd6TxwAevelFS3rYjDPjc36uLcYQirYxDooXRYgyho
 UznFu8qr02UMexp/da+pXm9BfHkH4kPo8ulEC5MOmSeuQ2Ia8Nhfi5rA8DMUJE0aEdzz
 /XhNUtn5RwTGBYvaWOs2Mc0nnyhI6SfsVQOkQL+FIcL1r4tQ59/hvnAgHUzHSZ26n/M/
 nLT3NCMJ3zCQUHS1hrBKmXLdDe6klwBeGKa9fNAZtXoNSTq9LVK0EqmB0TUf9p3nYENG
 r6jg==
X-Gm-Message-State: AB4q+uHQpaQ0cGmbSTOIk0q7bqF6VaMw73Y5Eblz228ut4izkJoWFK9B
 Qayex2ITPw+h+K7IMWIGA+P8mlaqnB647ovGRFY4DiNKgTJxCFLP/Ji6s1MOT3fqbRv9b7ELJtB
 Q4NlU2526s66yVkPjlVuXNoq1GUNXRtsqJg==
X-Gm-Gg: AZFdTZezQKkVe6SWvhIHIquiooTKS+k+iA3BUlOaL2nRlqGLItlx1xvYavUZg5W8aO8
 cTni2cAnKjyI8kl+a/4/Cc6NxP/wuv8hoFkAqfwcyD6kg5TLOUa+LYC6TnPyTzVYFCY9ATK5j+l
 IC30PAFIrwTxMijvHSBaf/xJOBD5NgUou2Glyd7uWZc0ni9ygRkRb5F+7xn1tSerBE6A6Ju7e17
 SOEp2rVmOkNATm0fIpDRG2GphC/npSinzCxWXg1Soni2ON+uQe0Ob2hL24lJ1RRj9j0Z4XPgyv/
 wSJH0FM3b1J8VBO9VzgtQjIH2cLEooxkYzuB0gvkCUOGrkidejveJeU1HZzPLBpJ2foPoa6z2u3
 YPm9lHT2TEXrfDA4UGANzfzJLScnn8AsyM+g1DXA4l6w05PCw/ZkbJiUF
X-Received: by 2002:a05:6808:1921:b0:580:43ea:31de with SMTP id
 5614622812f47-5899d9cea64mr14457389b6e.31.1798397971737; Sun, 27 Dec 2026
 10:59:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261226174753.581875-1-angelo.compagnucci@gmail.com>
 <20261227163357.345245-1-angelo.compagnucci@gmail.com>
 <84092b10-51cb-4425-a341-bea3536bf2be@gmx.de>
In-Reply-To: <84092b10-51cb-4425-a341-bea3536bf2be@gmx.de>
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Date: Sun, 27 Dec 2026 19:59:20 +0100
X-Gm-Features: Aa3M54oru6IP4qaWwYsOSq3DL7HsrahibEeIE7lqGTo8XmFF3YOSz45t3wGscWA
Message-ID: <CA+TH9Vka=PYH0VNB8J83rfiPDvtp+Jfs1edHN7kc7Jk+o4_3mQ@mail.gmail.com>
To: Fiona Klute <fiona.klute@gmx.de>
Subject: Re: [Buildroot] [PATCH 0/7] Board pages and a Markdown manual
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 buildroot <buildroot@buildroot.org>
Content-Type: multipart/mixed; boundary="===============8745809573425779330=="
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=1.9 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Level: *
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8745809573425779330==
Content-Type: multipart/alternative; boundary="0000000000004531fc0663a228d3"

--0000000000004531fc0663a228d3
Content-Type: text/plain; charset="UTF-8"

Il dom 27 dic 2026, 18:21 Fiona Klute <fiona.klute@gmx.de> ha scritto:

> Am 27.12.26 um 18:33 schrieb Angelo Compagnucci:
> > On 27/12/26, Fiona Klute wrote:
> >> We need to keep the option to build a single-page HTML manual (and
> >> should keep publishing it). I've seen many readthedocs-style manuals
> >> (hosted there, and not), and while they look nice, search is next to
> >> useless. If the manual isn't very short (and ours isn't) or you already
> >> know the page you're looking for the "best" option is usually to grep
> >> through the source, and that is a big step down from single-page HTML.
> >
> > You are right, the single page should not go away.
> >
> > What about this:
> > - "make manual-html" builds manual.html in one page, as today.
> > - "make manual-split-html" builds one page per chapter.
> > - Read the Docs publishes both, with a link to the single page at the
> >    top of the sidebar, and a zip of it in the download menu.
> >
> > You can try it here:
> > https://buildroot-temp.readthedocs.io/en/latest/manual.html
> >
> > The board pages would only be in the split manual: they double the size
> > of the single page and add noise when searching. Is that fine for you?
>
> That looks good, thank you! And yeah, I don't think including the board
> pages there is necessary, if I have a specific board I know where to
> look. :-)
>

That was a specific idea from a Builroot developers meeting a while ago,
and I thought it would have been nice to have!

Actually, I would like to see pictures of the boards, highlights of
programming ports , or where the UART really is, pushing a bit that
documentation going from a dry readme to a full board wiki.
With actual updated instructions and explanations, in a way people don't
have to go through outdated tutorials from some random online guy.


> Best regards,
> Fiona
>
>

--0000000000004531fc0663a228d3
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote gmail_quote_contai=
ner"><div dir=3D"ltr" class=3D"gmail_attr">Il dom 27 dic 2026, 18:21 Fiona =
Klute &lt;<a href=3D"mailto:fiona.klute@gmx.de">fiona.klute@gmx.de</a>&gt; =
ha scritto:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 =
0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Am 27.12.26 um 18:33 sc=
hrieb Angelo Compagnucci:<br>
&gt; On 27/12/26, Fiona Klute wrote:<br>
&gt;&gt; We need to keep the option to build a single-page HTML manual (and=
<br>
&gt;&gt; should keep publishing it). I&#39;ve seen many readthedocs-style m=
anuals<br>
&gt;&gt; (hosted there, and not), and while they look nice, search is next =
to<br>
&gt;&gt; useless. If the manual isn&#39;t very short (and ours isn&#39;t) o=
r you already<br>
&gt;&gt; know the page you&#39;re looking for the &quot;best&quot; option i=
s usually to grep<br>
&gt;&gt; through the source, and that is a big step down from single-page H=
TML.<br>
&gt; <br>
&gt; You are right, the single page should not go away.<br>
&gt; <br>
&gt; What about this:<br>
&gt; - &quot;make manual-html&quot; builds manual.html in one page, as toda=
y.<br>
&gt; - &quot;make manual-split-html&quot; builds one page per chapter.<br>
&gt; - Read the Docs publishes both, with a link to the single page at the<=
br>
&gt;=C2=A0 =C2=A0 top of the sidebar, and a zip of it in the download menu.=
<br>
&gt; <br>
&gt; You can try it here:<br>
&gt; <a href=3D"https://buildroot-temp.readthedocs.io/en/latest/manual.html=
" rel=3D"noreferrer noreferrer" target=3D"_blank">https://buildroot-temp.re=
adthedocs.io/en/latest/manual.html</a><br>
&gt; <br>
&gt; The board pages would only be in the split manual: they double the siz=
e<br>
&gt; of the single page and add noise when searching. Is that fine for you?=
<br>
<br>
That looks good, thank you! And yeah, I don&#39;t think including the board=
 <br>
pages there is necessary, if I have a specific board I know where to <br>
look. :-)<br></blockquote></div></div><div dir=3D"auto"><br></div><div dir=
=3D"auto">That was a specific idea from a Builroot developers meeting a whi=
le ago, and I thought it would have been nice to have!</div><div dir=3D"aut=
o"><br></div><div dir=3D"auto">Actually, I would like to see pictures of th=
e boards, highlights of programming ports , or where the UART really is, pu=
shing a bit that documentation going from a dry readme to a full board wiki=
.</div><div dir=3D"auto">With actual updated instructions and explanations,=
 in a way people don&#39;t have to go through outdated tutorials from some =
random online guy.</div><div dir=3D"auto"><br></div><div dir=3D"auto"><div =
class=3D"gmail_quote gmail_quote_container"><blockquote class=3D"gmail_quot=
e" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
Best regards,<br>
Fiona<br>
<br>
</blockquote></div></div></div>

--0000000000004531fc0663a228d3--

--===============8745809573425779330==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

--===============8745809573425779330==--
