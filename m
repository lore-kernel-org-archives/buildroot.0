Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAFCD606A31A
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 20:10:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=KXEmAA+h;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B6sDvk9N
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BD97380863;
	Sun, 27 Dec 2026 20:10:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2SueeYG8f-YG; Sun, 27 Dec 2026 20:10:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org C95CA80857
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798402256;
	b=rPj0+eLORcpTG588FfkuBTTy02m4OKtj+hiqNSrpo7EwRiuDpvI9APbgl30ZfwJ2E+Jg
	 oMwQJZHnaj3K6P/oah4tj8MRYRfkGyElRYmt3pew0nv+Ojg6rbFPOFC6XFHQNg+KrdDe3
	 pUf9E6CHItHzTui7Mo7mBZDCjZ2pndSCQ8Yiy/KFbEDMjfLQvAxXpXW8nk466gOtL3UjT
	 E5s1O5q3P62kAdsgjKEzT0awIfY5IeyFhyOj3ZYlnY0v8brG//NTkCunZ1gxXRp3qfe+l
	 2bDSqUkOirdYbG/kEqDKZ9eV9JQ7GXnZq/e7nhMJ20eF3k3XnlcZuQCVeof2uH+OzWA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798402256;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Errors-To:Sender;
	bh=3SLY2QDEPNAZGIJX+oSArpcmmhQBsiVKXKouvsYmm6E=;
	b=Z88oJpT3yudjfq7hoJxd6xRQUPu8HSYYpfIenrqDxcrGBwdadcKlXuP0qgvgEmPKPwMy
	 IcEnrnmHvdUe67rxYhvK1rfH8FppoCBfdYIeSudzBzgWXzMcNjxFhI2ToBOfF5gFDUhdL
	 +ofB9eYLkyLMYaKK2LuhrPl03aRBgpFxDIFIPKt36kdjfdWqGZIudcHWmM7uomhFfHqsw
	 xIj26plktZ6QJniqtb1LrJfg8811G/6HgOfcWk9+9fIL41M9Qi+Ok8K2uz8j+MrBma8On
	 mi/RoLglb/K+/mlPat2AnEq8m6678yxfPC9LzsviL1F/rBOS34H0fjxBxC44RtQiG8Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B6sDvk9N;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798402256;
	bh=3SLY2QDEPNAZGIJX+oSArpcmmhQBsiVKXKouvsYmm6E=;
	h=References:In-Reply-To:From:Date:To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=KXEmAA+hHIM90lHj6BPYwurjKZV1VzTyj1uR53GC+OWOM1HaJjDC95j0SJXssii/7
	 b+P42Bh8CyfEa50d3D3YaOXPsr+MP5JEi2MtzDV6W5dKvN5G6g2i72dPuEdph8/yac
	 KsgtRIpp1Hb1KOvSUJoY71H5zv/PONdbQbd0DyV8iu9nVeS7K5+UI5Rw0ZY1MLnlRl
	 f8Wi8KyTQnmo6F46TfqHgcbl2VpNBia3EP5CIwvJ1rwZBnaNnFbzYc8Fz9r4aI2JCS
	 q/2XYaSiHhAfoS+Shox/wNe7oSbPO7dP4n7sOnvmJbCBc6yqPXN/zoXBu97b6bLaZr
	 mNmUsyAYvPEMw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C95CA80857;
	Sun, 27 Dec 2026 20:10:56 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 267DE7AA
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 20:10:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1855280857
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 20:10:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zsaYKC858caR for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 20:10:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org EA0CF80854
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::22d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::22d; helo=mail-oi1-x22d.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=B6sDvk9N
Received: from mail-oi1-x22d.google.com (mail-oi1-x22d.google.com
 [IPv6:2607:f8b0:4864:20::22d])
 by smtp1.osuosl.org (Postfix) with ESMTPS id EA0CF80854
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 20:10:53 +0000 (UTC)
Received: by mail-oi1-x22d.google.com with SMTP id
 5614622812f47-580417d2c44so2721505b6e.1
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 12:10:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798402252; x=1799007052; darn=buildroot.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=0gmbzhgnzM1ByAEBtafoZEFzGfOd9WCbMqcmDFMG2nI=;
 b=B6sDvk9NWP7syN0lglds2jZgul9kvgztocUoPELvXpy6mALrtEpw0lY5lUTbkGpztG
 zSK6Qna0nmmRiFJalkpnPVUjlE/7Fwo9izt+Xglw/6ZdEXISg1mmbFPR8/qf3Wg/SSwK
 uYsEzf/wSXehY2Vx1f+oCkeIHUTZQgVOnBvBT0FFsa7T5/fih0Bu0hpqtnxVgut2nDS2
 fxZREdCkgo945Kz5E04Pege7+OQGOIESpB17y5nOCgdmQUFwdV6VTrVgSvIND0C9oFtG
 ztT8M/9pF7BbNpchg8JwvzJedCtjbNKUjnY1Rs00+1uvMOD/WTQgk0YpQLTLBQFxuuFg
 ht5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798402252; x=1799007052;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=0gmbzhgnzM1ByAEBtafoZEFzGfOd9WCbMqcmDFMG2nI=;
 b=Q/vhuE654LDv+xcSitGv4N9GvS0jGu1LzKCrvg0ABK4Vbh6WuaxgEMx55HxcvzbaHR
 WUzDjPX+Ep9p9pmFECrvCHwK0YuBYgx5drcgzY0XdD1rNpApPnS2aaYk5dCs8ZMGxQsX
 vmy5jzvKsLkFSZc1oEFQ+zbg2z0LZZYGScugvuVPec9dbAeZtnBZDiuXdw7o1b/DnXsA
 B3VA4HtOgCLwR0HGprNPodtEHfGohrvMDoVatz49Jr2WM89xwfeJpeByXmILuRvc5HQp
 76C8WpK+se/NZ3AqZWs/ED0oYHDMf5SLWOG7783Exy4btyzNFB02lKo2CG+RH39zwr1h
 Wy+Q==
X-Gm-Message-State: AB4q+uFo7z1OBz8NFSCrbJKlRHy5VlrKR1di/q/KSMHb6uW//W7fMWzf
 RmxnlNmAr1UuMONaYgVEcTCRvSCcR0cDrZvvbvjc+rF6P/fDRV9KlFkYd9laAs6DLQ70tj9JERB
 Hb/ITq/B2IcYUr1JBNddkh1U9lFYtf58=
X-Gm-Gg: AZFdTZeQEZIbObPIMLM5rzdv1qtsKVUpnNZmKgLj+AJP7sXAfgOToSGWQAOPFJGV+ii
 Bo7yKZDNL1sdblhSIyOujgw+hYtkvYkkoIH5RNaQ30NPHSYWYJzWt8KFhurbVeBHgVlJx8kWNTz
 xKFWy3Pg+TcIj9WuXSBSMpWxIFxAnye7/O0OOPCCQ3VKP3IzHE4oI1F5Bgr7UcyNcMVJDPQrtZc
 +k7tVuszQAjLBh7xVimRqR5N7aOvFpaC7yEcypB9Xj/FZc5WAABlsoBRUY0E54XdSy12IR62ZiT
 XsKjalu3ZrJxeC1pUtB1/fu2Fq/+SBj9KMGrGVJBYxhIl/HbYjcMcW8euXf1lUN4ch/Bzs0cspi
 mCjFqJDdZqOq9h0iJZNr0T95y/T7xDWY8rl2MAoL5mRLiKxH0XMVDt9slHc0S5ib/WgHCkYRKTD
 pbfQ==
X-Received: by 2002:a05:6808:6415:b0:4d5:295c:a82c with SMTP id
 5614622812f47-589a3974c14mr14075189b6e.57.1798402252310; Sun, 27 Dec 2026
 12:10:52 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261226174753.581875-1-angelo.compagnucci@gmail.com>
 <20261227163357.345245-1-angelo.compagnucci@gmail.com>
 <84092b10-51cb-4425-a341-bea3536bf2be@gmx.de>
 <CA+TH9Vka=PYH0VNB8J83rfiPDvtp+Jfs1edHN7kc7Jk+o4_3mQ@mail.gmail.com>
 <d6841efd-4881-424a-b0cf-58633eeecb83@gmx.de>
In-Reply-To: <d6841efd-4881-424a-b0cf-58633eeecb83@gmx.de>
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Date: Sun, 27 Dec 2026 21:10:39 +0100
X-Gm-Features: Aa3M54r3R2_Adr7_ngcd26nmNfEJnbkC9IcQ4TrUFGlsvI6_oyx0u_WpSGI26Oo
Message-ID: <CA+TH9VnbWYz8=LYsDrxebtCKwmmwDHWP03WAX6Py2sH3NCKS_w@mail.gmail.com>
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
Content-Type: multipart/mixed; boundary="===============4397573675923837859=="
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=1.9 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Level: *
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4397573675923837859==
Content-Type: multipart/alternative; boundary="000000000000698c740663a32793"

--000000000000698c740663a32793
Content-Type: text/plain; charset="UTF-8"

Il dom 27 dic 2026, 20:47 Fiona Klute <fiona.klute@gmx.de> ha scritto:

> Am 27.12.26 um 20:59 schrieb Angelo Compagnucci:
> > Il dom 27 dic 2026, 18:21 Fiona Klute <fiona.klute@gmx.de> ha scritto:
> >
> >> Am 27.12.26 um 18:33 schrieb Angelo Compagnucci:
> >>> On 27/12/26, Fiona Klute wrote:
> >>>> We need to keep the option to build a single-page HTML manual (and
> >>>> should keep publishing it). I've seen many readthedocs-style manuals
> >>>> (hosted there, and not), and while they look nice, search is next to
> >>>> useless. If the manual isn't very short (and ours isn't) or you
> already
> >>>> know the page you're looking for the "best" option is usually to grep
> >>>> through the source, and that is a big step down from single-page HTML.
> >>>
> >>> You are right, the single page should not go away.
> >>>
> >>> What about this:
> >>> - "make manual-html" builds manual.html in one page, as today.
> >>> - "make manual-split-html" builds one page per chapter.
> >>> - Read the Docs publishes both, with a link to the single page at the
> >>>     top of the sidebar, and a zip of it in the download menu.
> >>>
> >>> You can try it here:
> >>> https://buildroot-temp.readthedocs.io/en/latest/manual.html
> >>>
> >>> The board pages would only be in the split manual: they double the size
> >>> of the single page and add noise when searching. Is that fine for you?
> >>
> >> That looks good, thank you! And yeah, I don't think including the board
> >> pages there is necessary, if I have a specific board I know where to
> >> look. :-)
> >>
> >
> > That was a specific idea from a Builroot developers meeting a while ago,
> > and I thought it would have been nice to have!
> >
> > Actually, I would like to see pictures of the boards, highlights of
> > programming ports , or where the UART really is, pushing a bit that
> > documentation going from a dry readme to a full board wiki.
> > With actual updated instructions and explanations, in a way people don't
> > have to go through outdated tutorials from some random online guy.
> By "I know where to look" meant the board dir. With syntax highlighting
> markdown is just fine to read. Some diagrams (e.g. pinout) might be
> useful, but I doubt including datasheets or equivalent in Buildroot
> makes sense. ;-)
>

Not the full datasheet, but I would like to see as much documentation as
possible.
Like the reference guide for the community who wants to build something.


>

--000000000000698c740663a32793
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><div><br></div><div></div><br><br><div class=3D"gmai=
l_quote gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">Il dom=
 27 dic 2026, 20:47 Fiona Klute &lt;<a href=3D"mailto:fiona.klute@gmx.de">f=
iona.klute@gmx.de</a>&gt; ha scritto:<br></div><blockquote class=3D"gmail_q=
uote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1e=
x">Am 27.12.26 um 20:59 schrieb Angelo Compagnucci:<br>
&gt; Il dom 27 dic 2026, 18:21 Fiona Klute &lt;<a href=3D"mailto:fiona.klut=
e@gmx.de" target=3D"_blank" rel=3D"noreferrer">fiona.klute@gmx.de</a>&gt; h=
a scritto:<br>
&gt; <br>
&gt;&gt; Am 27.12.26 um 18:33 schrieb Angelo Compagnucci:<br>
&gt;&gt;&gt; On 27/12/26, Fiona Klute wrote:<br>
&gt;&gt;&gt;&gt; We need to keep the option to build a single-page HTML man=
ual (and<br>
&gt;&gt;&gt;&gt; should keep publishing it). I&#39;ve seen many readthedocs=
-style manuals<br>
&gt;&gt;&gt;&gt; (hosted there, and not), and while they look nice, search =
is next to<br>
&gt;&gt;&gt;&gt; useless. If the manual isn&#39;t very short (and ours isn&=
#39;t) or you already<br>
&gt;&gt;&gt;&gt; know the page you&#39;re looking for the &quot;best&quot; =
option is usually to grep<br>
&gt;&gt;&gt;&gt; through the source, and that is a big step down from singl=
e-page HTML.<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; You are right, the single page should not go away.<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; What about this:<br>
&gt;&gt;&gt; - &quot;make manual-html&quot; builds manual.html in one page,=
 as today.<br>
&gt;&gt;&gt; - &quot;make manual-split-html&quot; builds one page per chapt=
er.<br>
&gt;&gt;&gt; - Read the Docs publishes both, with a link to the single page=
 at the<br>
&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0top of the sidebar, and a zip of it in the =
download menu.<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; You can try it here:<br>
&gt;&gt;&gt; <a href=3D"https://buildroot-temp.readthedocs.io/en/latest/man=
ual.html" rel=3D"noreferrer noreferrer" target=3D"_blank">https://buildroot=
-temp.readthedocs.io/en/latest/manual.html</a><br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; The board pages would only be in the split manual: they double=
 the size<br>
&gt;&gt;&gt; of the single page and add noise when searching. Is that fine =
for you?<br>
&gt;&gt;<br>
&gt;&gt; That looks good, thank you! And yeah, I don&#39;t think including =
the board<br>
&gt;&gt; pages there is necessary, if I have a specific board I know where =
to<br>
&gt;&gt; look. :-)<br>
&gt;&gt;<br>
&gt; <br>
&gt; That was a specific idea from a Builroot developers meeting a while ag=
o,<br>
&gt; and I thought it would have been nice to have!<br>
&gt; <br>
&gt; Actually, I would like to see pictures of the boards, highlights of<br=
>
&gt; programming ports , or where the UART really is, pushing a bit that<br=
>
&gt; documentation going from a dry readme to a full board wiki.<br>
&gt; With actual updated instructions and explanations, in a way people don=
&#39;t<br>
&gt; have to go through outdated tutorials from some random online guy.<br>
By &quot;I know where to look&quot; meant the board dir. With syntax highli=
ghting <br>
markdown is just fine to read. Some diagrams (e.g. pinout) might be <br>
useful, but I doubt including datasheets or equivalent in Buildroot <br>
makes sense. ;-)<br></blockquote></div></div><div dir=3D"auto"><br></div><d=
iv dir=3D"auto">Not the full datasheet, but I would like to see as much doc=
umentation as possible.</div><div dir=3D"auto">Like the reference guide for=
 the community who wants to build something.</div><div dir=3D"auto"><br></d=
iv><div dir=3D"auto"><div class=3D"gmail_quote gmail_quote_container"><bloc=
kquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #cc=
c solid;padding-left:1ex">
<br>
</blockquote></div></div></div>

--000000000000698c740663a32793--

--===============4397573675923837859==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

--===============4397573675923837859==--
