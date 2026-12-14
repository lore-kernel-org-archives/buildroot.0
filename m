Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 061DB606A329
	for <buildroot@archiver.kernel.org>; Mon, 14 Dec 2026 16:42:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=c+BAw0LW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IhEgotXu
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D4BF4809B3;
	Mon, 14 Dec 2026 16:42:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hZbbvkgUpus0; Mon, 14 Dec 2026 16:41:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8D9BB809EC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797266519;
	b=hI/92KdQFnlBk6cG/DTmOehDLscV7N7ii7wOhBhdGPpymNr/Lvt++vX+z/ZvWb3eTJ2m
	 55zRGzdArEBMFvcKuOTtBMPu/nIzWEV+GHbfeC5y9ZHTfmDnR5PryRWvcDoMT6vmYA519
	 uDdxIym+H3bp3+IQ/2wp5YTL1BzYSxn9QoPcZskJwxzhE2bERFnbcMbXTNa0oEl5ipoRD
	 iCvXDq0F1iSN8W+f+8t+v9lMpKAuAnUGVHh+RI/JhiWdITRU1UhfPnRwwRvRlAnqVPdGf
	 NdIqTj8/gO7iqHg5+GmVmCT9PDkWTZQykrVnekGFhWMLGDTkkB56WEzinuRpz337tnw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797266519;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Cc:Content-Type:Errors-To:Sender;
	bh=Z+ZrueNI0uEwM2d/XSxiAhbo9yhCmh/W7jbcXW9/Mpg=;
	b=rSYfiD1TSwIw7jQHdAO2DSi3gaL49/gonI0XLRa/HVo6eaeM9sKakSmpbADlug/P7NpO
	 IOK+mkSFcBcKSinT7NrSstgxEuourskQJ1sPYo719mUAhH09dhyQaZTaonKxi27rBt75Z
	 Uq+sWlqYdNuUdRZIl6vOL+8wRHL3C7x1EOhdpYGC3UsI8v+AC6Puj4hA2tpLMDHboz3rM
	 debSStW8vzbGz2fFCnHhXCP3/s7CZztAzn+/i34lTiSnYKwa1jpQpKWq6LGelvZl1Azud
	 eZ4u3Yl9EI4lK6wAhtZNBxql/m8iBtCyHAr36RjFa+Yh2451BTXmxiFadiuOUmyN8xw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797266519;
	bh=Z+ZrueNI0uEwM2d/XSxiAhbo9yhCmh/W7jbcXW9/Mpg=;
	h=References:In-Reply-To:From:Date:To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=c+BAw0LWWEdS0QZV9XgjNuKYMF5Jt2FN1qDExIIWmwYMq9MaMCd2mGMG5ODHTAkWw
	 C4Fx1dbeOZukzjB/GY7iF8d+fQ3Ay1FOU0h62gPBwRkfZnn5XcPwDBfYorxnXb+Uxw
	 BFYeEJKg7Fjx+uq6zQVz/YocKTjQKvReTaw96I+PFEpGf8leb0LEsjjB060l3Cjoxq
	 OQ1i4hmWBl1o/oBWfXLdMoSxHVSVF7nLwtXjieReWNajfnfhO2CFsN5pg7pzd7pFkl
	 CAYNOZzx6rj/qwludk7RcvoieSQD3QwneYCDcVjpKmgeLsqZ5aRt8DfRipuGM4D+6Z
	 w2mbyPQPc0pFw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8D9BB809EC;
	Mon, 14 Dec 2026 16:41:59 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 03A18D7
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 16:41:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id DD29940636
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 16:41:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id c4j-UuI8LGUx for <buildroot@buildroot.org>;
 Mon, 14 Dec 2026 16:41:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8A78440631
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::c2e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2e; helo=mail-oo1-xc2e.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=IhEgotXu
Received: from mail-oo1-xc2e.google.com (mail-oo1-xc2e.google.com
 [IPv6:2607:f8b0:4864:20::c2e])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8A78440631
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 16:41:56 +0000 (UTC)
Received: by mail-oo1-xc2e.google.com with SMTP id
 006d021491bc7-71b30ed75a1so2324421eaf.0
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 08:41:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797266515; x=1797871315; darn=buildroot.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=1Y0K1UJsbQ300VFFpXw/j7bGdQRXsQItk9mCyWucv0s=;
 b=IhEgotXuZSRIJIURaWRVkmEadhtKeGtxDdF8v38BI9L/L6gDX2IvbUvCMVAMaPoZPW
 nYdH674C0WD/MjX19LYtwiNN3C2kp3wOEtLO5ircXBJqCVKCGh1XVJwxsZBeD8NTLdbO
 ULvm/HpTemu7Vb9Q5RiaZjkrhjWNRjng6i8Wa9Gwpv/BEauPyPjyHMce7dfcQz8CcQUn
 MN2zjz28X6ZVzrEC/D82XKShIbxOJHDpQ6gk+9gFO8KkOrNlIrsow9GMP6M94+zozAHm
 aXa+2vc9fpfsUnZ0G0EgGSdjA71ZjQM9Hmvi2KclkA2/kYQQ98hX9OsOqlSJQs5QOjtF
 KTJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797266515; x=1797871315;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=1Y0K1UJsbQ300VFFpXw/j7bGdQRXsQItk9mCyWucv0s=;
 b=Qa8IK/THqfMULtoyYskjsCTZHy+XHl4mmAplwFk1kMMEDc20KKZt90iYDYDpgZC14D
 m+gEpudCrUXbVYDbiBpCi54DpnVbjEqtOkpcaOI+zk6Il0dZ5H84Fi5oDIvssi+X0WoI
 CD8bmjlVCg9yPhGyD/IFdVmE3YY3839960ulipXfL5xMoO5oAJQ1bMrNylzdFUNHR0z5
 Ahdac7QeKB9pMfiSAxVAGmgZaf9EWIwag4DLGO22caUXeDOcttl0TIyiF0CBpm7RnOfq
 G8hXUcuCVlgG2NjuEGS5MYFSN+BK5afTavZ7WAkLNVLeuWFzf9YzDPXjxSDtAPcFz2rh
 H69g==
X-Gm-Message-State: APuU4Z9/10wsTHIvA3LeBqbdPZ3radhGg390oCNxbGvS1gmYlj0Yn7fe
 fz0QjDF3xvD7RTQfoA5n0Jk3DPCD3ZyvdZ/IRbohriQ5Dmg2WiHv/Z2ocwvmBux94uPeYn0CzPW
 Vn89Ki7VF1qeCBV3zUl67WKb0B4mp9iY=
X-Gm-Gg: AZFdTZcZvLp7Rd7owBossbxV/44d/znvpRGhXWTioJNrdJi8/qXjW5UOVwy/x3ActJ5
 jNUAqjpqkxBgnBBA3WWItWq1wW6m+mkRh/f8JJeBZYQegdqLjdfHTQ2K84MYBC4Z8HHprcKUSFA
 /w5OPnTVFgVrMcZoq8DGzdtEZ2SkrqOgHNg1mIOGBRB6oVIMiE+WaxBs2p0m8iqynrSfuqbxJ0K
 todT+10OFuDlAWx1sD43wL32/Lbo73MPK0c4Hg2GH0GPuedxpf1JWC15ea1mVU/uMfxDTI/qhaf
 vxsMExeBAVaFDMsSOAaNVB8oSiXy/uzTkKEu3ELVTBwEatgdXsSCl6y20ubnaTKB9yV3lMYBJiS
 QTxIo1iR+xvZEGi3sipLFabsUwQh369d/Aa/5/rg=
X-Received: by 2002:a05:6820:200b:b0:71a:e82c:1eb8 with SMTP id
 006d021491bc7-71c621cd3eamr6200096eaf.7.1797266514996; Mon, 14 Dec 2026
 08:41:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261213181751.3366596-1-angelo.compagnucci@gmail.com>
 <ax-1L76zGuYldrQc@windsurf>
In-Reply-To: <ax-1L76zGuYldrQc@windsurf>
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Date: Mon, 14 Dec 2026 17:41:42 +0100
X-Gm-Features: Aa3M54ofjJoqBhUcerv2K1HKHSXOWwRRvA2JvK5zgxU9gX5HI74pKYt8KOdX1JQ
Message-ID: <CA+TH9VnRj=Db3Of0pUcGzO-BFF_Sv2DQo_ovFJXsi+ih1z=+Vw@mail.gmail.com>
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
Content-Type: multipart/mixed; boundary="===============5977147003774910002=="
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5977147003774910002==
Content-Type: multipart/alternative; boundary="0000000000003172b906629ab85b"

--0000000000003172b906629ab85b
Content-Type: text/plain; charset="UTF-8"

Profile: http://it.linkedin.com/in/compagnucciangelo

Il lun 14 dic 2026, 10:24 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
ha scritto:

> Hello!
>
> Very good that you pick this up, especially the conversion to use Read
> the Docs.
>
> On Sun, Dec 13, 2026 at 07:17:51PM +0100, Angelo Compagnucci wrote:
>
> > I worked on the "board documentation" idea from the ELCE 2024
> > Developer Days [1]:
> > - make the board readme.txt files easy to find, as web pages;
> > - move the manual to Markdown, with a sidebar to move around.
> >
> > With the help of AI, I wrote a Python script, utils/docs-to-markdown,
> > that converts the documentation:
> > - board readme.txt files become readme.md;
> > - the manual .adoc files become MyST Markdown, built with Sphinx and
> >   the Read the Docs theme.
>
> Are the board README files then somehow integrated in the overall
> Buildroot documentation?
>

Yes!


> > What the result looks like:
> > - The HTML manual has one page per chapter, a sidebar and a search
> >   box. It can be hosted on Read the Docs, which only needs a
> >   .readthedocs.yaml file.
> > - The make targets stay the same: manual-html, manual-text,
> >   manual-pdf and manual-epub.
> > - A Boards section is made from the board readmes: one page per
>
> So this board section is in the manual?
>

Absolutely! In the Boards section.


> >   board, grouped by vendor, with the list of defconfigs using it.
> >   A last page lists the defconfigs with no readme. The section is in
> >   the HTML manual only, not in the PDF or text manual.
> > - adding-board-support asks for a readme.md in each new board
> >   directory, for what goes beyond the minimal defconfig.
>
> > Before sending the series, I would like to know what you think:
> >
> > 1. How do you want to get it? I suggest a):
> >    a) only the tooling (patches 1 to 4) on the list, for review. The
> >       conversion commits are made when applying, with the commands
> >       given in their commit messages. The hand-made patches (306 and
> >       307) follow on the list later;
> >    b) the 307 patches on the list;
> >    c) a few big patches: the qemu readmes, the other readmes, the
> >       manual. The manual one is about 640 KB, which is likely over
> >       the list limit;
>
> I would do (c). For the list limit: we can manually approve some
> e-mails that exceed the list limit, so that's not a big problem.
>

They are going to be big! For sure!


> > 2. Can the board readmes be converted first (patches 1, 2 and 5 to
> >    231)? They do not need the manual change.
> >
> > 3. For the hosting of the HTML manual, I suggest Read the Docs:
> >    - it is free for open source projects; it shows a small ad;
> >    - it rebuilds the manual on each push, with no work on our side;
> >    - it can keep one manual per release tag, next to the master one;
> >    - it also offers the PDF and ePub, and a search box.
> >    The series already has the .readthedocs.yaml it needs. Someone with
> >    access to the GitLab project only has to import it once on
> >    readthedocs.org. Is that fine for you?
> >
> > The branch is here:
> > https://github.com/angeloc/buildroot/tree/board-docs
>
> Can you somehow put online the rendered manual, so that we can have a
> look at the result?
>

Don't know how! Let me have a look!


> Thanks a lot!
>

You're welcome!


> Thomas
> --
> Thomas Petazzoni, co-owner and CEO, Bootlin
> Embedded Linux and Kernel engineering and training
> https://bootlin.com
>

--0000000000003172b906629ab85b
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><div><br></div><div><br></div><div data-smartmail=3D=
"gmail_signature">Profile: <a href=3D"http://it.linkedin.com/in/compagnucci=
angelo" target=3D"_blank">http://it.linkedin.com/in/compagnucciangelo</a></=
div><br><div class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" c=
lass=3D"gmail_attr">Il lun 14 dic 2026, 10:24 Thomas Petazzoni &lt;<a href=
=3D"mailto:thomas.petazzoni@bootlin.com">thomas.petazzoni@bootlin.com</a>&g=
t; ha scritto:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0=
 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Hello!<br>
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
uto"><div class=3D"gmail_quote gmail_quote_container"><blockquote class=3D"=
gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-=
left:1ex">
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
 gmail_quote_container"><blockquote class=3D"gmail_quote" style=3D"margin:0=
 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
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
uto"><div class=3D"gmail_quote gmail_quote_container"><blockquote class=3D"=
gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-=
left:1ex">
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
ferrer" target=3D"_blank">readthedocs.org</a>. Is that fine for you?<br>
&gt; <br>
&gt; The branch is here:<br>
&gt; <a href=3D"https://github.com/angeloc/buildroot/tree/board-docs" rel=
=3D"noreferrer noreferrer" target=3D"_blank">https://github.com/angeloc/bui=
ldroot/tree/board-docs</a><br>
<br>
Can you somehow put online the rendered manual, so that we can have a<br>
look at the result?<br></blockquote></div></div><div dir=3D"auto"><br></div=
><div dir=3D"auto">Don&#39;t know how! Let me have a look!</div><div dir=3D=
"auto"><br></div><div dir=3D"auto"><div class=3D"gmail_quote gmail_quote_co=
ntainer"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;borde=
r-left:1px #ccc solid;padding-left:1ex">
<br>
Thanks a lot!<br></blockquote></div></div><div dir=3D"auto"><br></div><div =
dir=3D"auto">You&#39;re welcome!</div><div dir=3D"auto"><br></div><div dir=
=3D"auto"><div class=3D"gmail_quote gmail_quote_container"><blockquote clas=
s=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;pad=
ding-left:1ex">
<br>
Thomas<br>
-- <br>
Thomas Petazzoni, co-owner and CEO, Bootlin<br>
Embedded Linux and Kernel engineering and training<br>
<a href=3D"https://bootlin.com" rel=3D"noreferrer noreferrer" target=3D"_bl=
ank">https://bootlin.com</a><br>
</blockquote></div></div></div>

--0000000000003172b906629ab85b--

--===============5977147003774910002==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

--===============5977147003774910002==--
