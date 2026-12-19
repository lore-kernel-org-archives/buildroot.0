Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BE9E606A32F
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 14:53:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=DuPKeLK6;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=A/1gaOB1
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 37BE160674;
	Sat, 19 Dec 2026 14:53:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3sBZ7E77eBGs; Sat, 19 Dec 2026 14:53:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 242676067A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797692037;
	b=UbOHAMcWMlGgp31i3iYK9EyZvZcEGMVhzd9P0SzrsBavtK4yJECFI9P0KBAzuEEhEZIh
	 O7LhSpJIfMoI/xSo3iH+siszxydoorF1WGbRpclxHc9CTXcYc36azk9HH92hR59VJ2frs
	 68GBHctYUBfjmeSLnAihfwKFKbRAHvO/aT5ibC3Ub59rKEewuSwSL12OwF5ajWugB61dm
	 Yxt9ocUHDW00G2tJgAtsMOsJ6hVcsWzaQZbdznjDee8kEnG0851qBMfowDbdhWQJ96Adz
	 aVCrwnd+f/bqdDaJvFjoHjzOvLFJUr+ZI0c+1EXvPXikShAUa+4Ri4Ivqa+hj+Q1+7Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797692037;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:To:Cc:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Errors-To:Sender;
	bh=bKagBVol2sWiz8ecSrbtxVFe/amY0jG66oFDwN28FNI=;
	b=CwEFIYlw86SPMa8avFv8BIXmwMelKOxG/ZujVB0VHRDocbrPkvCH/z4UKQ/r/jDUETmo
	 S/yeZXazljTmhHicTnl2H8dylMtXdijGEjj3j+kndT+KYAyGgXifnVosTTR6AVuHwb7Cv
	 pdT9ISk5lEXCfRWGIII8t8z6IHai5TcKqcc4JL6x9VbZ2ukT5SYJOVwR084MeVkM/NY1+
	 SQ05vD0ZC25DLfKsVHBL7zjY6uDWx3enZp4ICRjraAF1PD4EBsJnLsvyfyxwkSTHRpfa0
	 Km61vG3LqclmqfuyhTuN2yPZAGngKKK3m6AGPNePzOh281K3iRcN2GLoUmhLK2naMiw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797692037;
	bh=bKagBVol2sWiz8ecSrbtxVFe/amY0jG66oFDwN28FNI=;
	h=References:In-Reply-To:From:Date:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=DuPKeLK6tXWm+W/neUuOE9mM8KDrdG7wh2egWsNBTTXNVzSeu+Tn8JIahmFwdZI+G
	 DiLr96zHAGp7UNk3eHtmCkBmqYGbAsXU65dcLhOrnz9fEZ/Mjw70BnBuTHaD9GxNRx
	 G9xuRgPLBeTZdUPOuNjjAYK5fLr8QAWnMz1m1iZF+Me38N5sS+XOEE8NitTiRG2Q8v
	 2V69Xjo7HbEDtY70jaVdgLtgOU/RSWpr2UEHHOYNGyN2hCzOsSruZBn6n9TAYmo5D/
	 /gOq7kx0okmOSbCbYE6UfTX+yyshPmJEMKd8cME32lHBpyfe3iDNLMd/llmhtcgmKr
	 KByP7SoDdpMiw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 242676067A;
	Sat, 19 Dec 2026 14:53:57 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2A518D3
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 14:53:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1089282234
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 14:53:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id S1KJRVYflQn1 for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 14:53:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org ED6938222E
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::a2f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::a2f; helo=mail-vk1-xa2f.google.com;
 envelope-from=andrea.ricchi@amarulasolutions.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=amarulasolutions.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=amarulasolutions.com
 header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google
 header.b=A/1gaOB1
Received: from mail-vk1-xa2f.google.com (mail-vk1-xa2f.google.com
 [IPv6:2607:f8b0:4864:20::a2f])
 by smtp1.osuosl.org (Postfix) with ESMTPS id ED6938222E
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 14:53:51 +0000 (UTC)
Received: by mail-vk1-xa2f.google.com with SMTP id
 71dfb90a1353d-5f17ac6b797so1961780e0c.3
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 06:53:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=amarulasolutions.com; s=google; t=1797692030; x=1798296830;
 darn=buildroot.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=piyMXM5oy53C6rW/tBSPCENtKNN/Bzx9y21lIYzBD4Q=;
 b=A/1gaOB1AwCHLHCZo3pxs2YjkzUwzgtMdJxlKlrnHlhZyUo3kt3QAY1w914cFnCaNQ
 dN1dUJDHYpGBni61G1Bc+O0zgfcHi6Ld55ALBUQoKA806JA/9jT/VyLr4yMGtrvWY0zU
 1hDebJvZmM9AlRGYrSa1s87SEM/5/XdpD9gqI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797692030; x=1798296830;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=piyMXM5oy53C6rW/tBSPCENtKNN/Bzx9y21lIYzBD4Q=;
 b=h9RRnUa7XoqqiloEnl98N/C3SdhJXN/IyPisgqeW/njhoh0ZeREx1SS9k4mHy18/vM
 NFw2ql89dbimTeQiwJAkmsaQBQ3YYD7SdG+NZaIjQQKJaYz1S/gNprt9tldEa8wMFyie
 M0GpNPG3m7A8Q4ZQIm5nE9Jx3cm4OUG9k8zhFCASSS8Qc6dkeu14peUgTIh/ni4/Boyl
 1ufBpbsaq3P52BNW2MBzJlABmcl4TeyHqsGWvgfdQYZGzFjuM+DiWcB7NGsEh4SUBJlR
 Rky9iysf9DJctEOYO3G2Zcih3JSq6Ryd7HryMimVsCA6PjqBB4btsdobgA8wkZhlCD7P
 +55w==
X-Gm-Message-State: AB4q+uE2GSh8JXqDnitmhEKprBUwCOMcYcnwjMB30FhUpJGaHEzQG4ut
 gnsRGrhMAxkIX1Uf2NzCkG9e4dRHOhAtByN+H7cFHLiJj9WpB4ynpJr+eQvAx0J8JovM/Snzlso
 L+5xZyZ9dYVt77JUsyY647TF3/QYgyyPpghUqIVmzWA==
X-Gm-Gg: AZFdTZezBwkDnJj8OZZcH7qcV+Sy5m3u885bTVHFIUHRNFaGiW9VEsQqG7v6E8utqCl
 PagQX+SDj3u/vlID61v60nOoPmKH4IqLaZl8YWE3pkZaU+NFSqPK2ZeiLUvyPvSd3p1JlQtRLAi
 ULBNAx/STIS52sntEr0IlFmwbyPVsWp1h28f7oIH+4DfV0Zthaojea4FeuqQEMOOFVu/mlUALD/
 J8iMQlY+0dezEe4yAlU7mcvwmValbnG8SJBia0XunSA8kpxdLSjTlu3CZRrMOO8C7rjULv3aWuR
 iyqxE1It1/36IorCvHpWppLqJEy0PXSHSBPzcQxrgJVTYGwZR0ng9j8fHqvm0sxUq3n7Xb2GD0z
 MBdNCEm5K5hWYU3JW4Gv/68qDXiTOU789Q5NLslU4FzaU7b6ruPHzqzj7WjCIbDQVrFXE5S6+B5
 NG/ubEjpbDLuDaGqIzbu75b2aoETGEr2AVOd2dniA7b3j4WyXu7VcqV16JZVdJgRLDHsl8ktKEw
 w==
X-Received: by 2002:a05:6122:4698:b0:5ea:a1ad:6376 with SMTP id
 71dfb90a1353d-5f1d8868ca5mr631973e0c.1.1797692030235; Sat, 19 Dec 2026
 06:53:50 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215154930.113166-1-andrea.ricchi@amarulasolutions.com>
 <20261215155955.120438-1-andrea.ricchi@amarulasolutions.com>
 <c66de625-9049-4d40-b65d-f699f8ffa35d@bubu1.eu>
In-Reply-To: <c66de625-9049-4d40-b65d-f699f8ffa35d@bubu1.eu>
From: Andrea Ricchi <andrea.ricchi@amarulasolutions.com>
Date: Sat, 19 Dec 2026 15:53:37 +0100
X-Gm-Features: Aa3M54osXPeB3ftNGUfnD_CFHaDD3puCpgT4i3nP1AjjXHoQzbMQL3RBdsXFY50
Message-ID: <CABNF3=ZrKd3G03UrdnDXSAsN3rmi5XQ0V7f7RWvpoej_8y3TpA@mail.gmail.com>
To: Marcus Hoffmann <buildroot@bubu1.eu>
Cc: buildroot@buildroot.org, James Hilliard <james.hilliard1@gmail.com>, 
 Fiona Klute <fiona.klute@gmx.de>
Subject: Re: [Buildroot] [PATCH v2 1/1] package/python-shellingham: add
 dependency on host-python-wheel
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============3796496607851243155=="
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3796496607851243155==
Content-Type: multipart/alternative; boundary="000000000000e0c6690662fdca99"

--000000000000e0c6690662fdca99
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Marcus,

On 12/18/26 00:45, Marcus Hoffmann wrote:
> Could you submit a patch upstream that removes that dependency?

Done: https://github.com/sarugaku/shellingham/pull/107

shellingham has had no release since 1.5.4 in 2023, so I am also
sending a Buildroot patch that carries this change and drops the
host-python-wheel dependency again, as done for httplib2 and uswid.

Best,

Andrea Ricchi
Embedded Software Engineer
M. +39 333 775 4973
andrea.ricchi@amarulasolutions.com
=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=
=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95
Amarula Solutions SRL
 Via Felice Cavallotti 25D, 41012 Carpi, MO, IT
info@amarulasolutions.com
www.amarulasolutions.com



On Fri, Dec 18, 2026 at 12:45=E2=80=AFAM Marcus Hoffmann <buildroot@bubu1.e=
u> wrote:

> Hi Andrea,
>
> On 12/15/26 16:59, Andrea Ricchi wrote:
> > Until commit 13b242fdaf777fb85fc3bf10ee77007816954705 <(781)%20695-4705=
>
> > ("package/python-setuptools: remove obsolete wheel dependency")
> > host-python-wheel was pulled in by host-python-setuptools.
> >
> > shellingham still lists wheel in the build-system requirements of its
> > pyproject.toml, so it now fails to build when nothing else has
> > installed host-python-wheel beforehand:
> >
> >    ERROR Unmet dependencies (checked against
> .../output/host/bin/python3):
> >            wheel
> >                    wanted: any
> >                    found: not installed
> >
> > Fix this by declaring the dependency. Both the target and the host
> > variant need it, since both are built with the host Python interpreter.
>
> I just saw this commit now and while it was already applied, I'd still
> prefer this to be fixed properly upstream by not depending on wheel in
> the first place. It's not a dependency that's required for building the
> package, so shouldn't be listed in it's build deps.
>
> Could you submit a patch upstream that removes that dependency? See i.e.
> https://github.com/pixelb/crudini/pull/115
>
> Best,
> Marcus
>

--000000000000e0c6690662fdca99
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Hi Marcus,<br><br>On 12/18/26 00:45, Marcus Hoffmann =
wrote:<br>&gt; Could you submit a patch upstream that removes that dependen=
cy?<br><br>Done: <a href=3D"https://github.com/sarugaku/shellingham/pull/10=
7">https://github.com/sarugaku/shellingham/pull/107</a><br><br>shellingham =
has had no release since 1.5.4 in 2023, so I am also<br>sending a Buildroot=
 patch that carries this change and drops the<br>host-python-wheel dependen=
cy again, as done for httplib2 and uswid.<br><br>Best,<br></div><div><div d=
ir=3D"ltr" class=3D"gmail_signature" data-smartmail=3D"gmail_signature"><di=
v dir=3D"ltr"><p style=3D"color:rgb(0,0,0);font-family:&quot;Times New Roma=
n&quot;;font-size:medium;margin-bottom:10px!important"><span style=3D"font-=
weight:700"><span style=3D"font-size:14px">Andrea Ricchi</span></span><br><=
span style=3D"font-size:12px">Embedded Software Engineer<br>M. +39 333 775 =
4973<br><a href=3D"mailto:andrea.ricchi@amarulasolutions.com" target=3D"_bl=
ank">andrea.ricchi@amarulasolutions.com</a></span><br><span style=3D"font-s=
ize:12px;color:rgb(241,194,50)">=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=
=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=
=E2=80=95=E2=80=95</span><br><span style=3D"font-size:12px"><span style=3D"=
font-weight:700">Amarula Solutions SRL</span><br>=C2=A0Via Felice Cavallott=
i 25D, 41012 Carpi, MO, IT<br><a href=3D"mailto:info@amarulasolutions.com" =
target=3D"_blank">info@amarulasolutions.com</a><br><a href=3D"http://www.am=
arulasolutions.com/" target=3D"_blank">www.amarulasolutions.com</a></span><=
br></p><p></p></div></div></div><br></div><br><div class=3D"gmail_quote gma=
il_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Fri, Dec 18, 2=
026 at 12:45=E2=80=AFAM Marcus Hoffmann &lt;<a href=3D"mailto:buildroot@bub=
u1.eu">buildroot@bubu1.eu</a>&gt; wrote:<br></div><blockquote class=3D"gmai=
l_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,20=
4,204);padding-left:1ex">Hi Andrea,<br>
<br>
On 12/15/26 16:59, Andrea Ricchi wrote:<br>
&gt; Until commit 13b242fdaf777fb85fc3bf10ee7700<a href=3D"tel:(781)%20695-=
4705" value=3D"+17816954705" target=3D"_blank">7816954705</a><br>
&gt; (&quot;package/python-setuptools: remove obsolete wheel dependency&quo=
t;)<br>
&gt; host-python-wheel was pulled in by host-python-setuptools.<br>
&gt; <br>
&gt; shellingham still lists wheel in the build-system requirements of its<=
br>
&gt; pyproject.toml, so it now fails to build when nothing else has<br>
&gt; installed host-python-wheel beforehand:<br>
&gt; <br>
&gt;=C2=A0 =C2=A0 ERROR Unmet dependencies (checked against .../output/host=
/bin/python3):<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 wheel<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 w=
anted: any<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 f=
ound: not installed<br>
&gt; <br>
&gt; Fix this by declaring the dependency. Both the target and the host<br>
&gt; variant need it, since both are built with the host Python interpreter=
.<br>
<br>
I just saw this commit now and while it was already applied, I&#39;d still =
<br>
prefer this to be fixed properly upstream by not depending on wheel in <br>
the first place. It&#39;s not a dependency that&#39;s required for building=
 the <br>
package, so shouldn&#39;t be listed in it&#39;s build deps.<br>
<br>
Could you submit a patch upstream that removes that dependency? See i.e. <b=
r>
<a href=3D"https://github.com/pixelb/crudini/pull/115" rel=3D"noreferrer" t=
arget=3D"_blank">https://github.com/pixelb/crudini/pull/115</a><br>
<br>
Best,<br>
Marcus<br>
</blockquote></div>

--000000000000e0c6690662fdca99--

--===============3796496607851243155==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

--===============3796496607851243155==--
