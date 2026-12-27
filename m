Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3231606A31A
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 08:37:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=QXlOoe9X;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QPTnM7aY
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7385D807EF;
	Sun, 27 Dec 2026 08:37:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aJLiyMWsGE7s; Sun, 27 Dec 2026 08:37:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 78FA9807F5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798360661;
	b=fDj7LKJLZIgjWDfWmFzCcuIRZv6qTGePPNx0hNojdRbnHYCsQ6G366MSA/MDuRBvXXaf
	 CMDOx0XODLduOfrFJLHilHq8n/630KQrIRIb992vSiLLX3Q0MUpY8ppLBHBJgdV2L3yb+
	 wNypCjUkQqjotzS/lVErE9FhBYv/kq49TFOVVaRdggBPNAEdIdkwalPpfbjuEYU8hcJ2i
	 DaBKPpbgwNRNCqISHFqtEnGQnBYCr2zc+oWYmSrg1YBXp5FcNFP5aZiZ6bnKNB++oqa0t
	 HEivMc691JbnXMKBukcE4DcJiLc21361Z38GCm2XR0dU8aNy8glFyDnBSfG+PxKhbMQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798360661;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:To:Cc:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Errors-To:Sender;
	bh=mX2oz0NmH9P32Z9hoHB4E86zzZUgEuO0h10yrda88A4=;
	b=CMF60Myi3V+YGrul7qx0GGVjnNpSFSyyqubSHXWwTi3k/Ii6zMcjIXYYIpYkCDQ5Iwcr
	 4RQWriB4Po8Rg1ZrBLjwU3SYlFjsCBDKUngn903Kb8nUKMcYVO1pRFf+NlLYfGKyhAVpC
	 UoSZpqyHWzYLzcABhv72iAqutAcbgxu8OI0QeOztEd9OnelFb5zrNnNyh1YJzepSK2CHm
	 sPx3It2Uh8acoFqZhlawCwQS6ECsnczlaEnSxcLyIKeD5vNynahS0AnvYPjUX8gdjvdlE
	 MBCgmL54uEsmo9yMZDYFeqeEpAj7tiVjaVNotZlxG9q2x8TIJq6Oa0kxrauRC+ALTqQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798360661;
	bh=mX2oz0NmH9P32Z9hoHB4E86zzZUgEuO0h10yrda88A4=;
	h=References:In-Reply-To:From:Date:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=QXlOoe9XCdQnGmDC/V83E9kKAIr+W6Y5hV1ldy5O+qJiBzaPwrnN1WYVxFs+rog65
	 mTbPhpBRFZ+ZqaL4SQoWyITLYWs3X0kgbDHSirhhmo4Qp2Lq+ObUUsFBbNSgJXcMpO
	 3p/xj18BZBSu+Rllx0BhR+7leSOXL9vja0uqDkYt4tfQ0v6mocIhSRXWZtwVz6lbdH
	 CTAEBs4UxCWpxhyL9HMClvQGUya+nf6EKKvROBR+UZ/50VoVqwYFXuacpNZe4p3GgQ
	 q5coc/uV84USz2uZsUSVeZ3GK947G0EeD2KnryM13i+TNabpPt4Sm6HrpqngAT4OrT
	 IT2xBKZe//WIQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 78FA9807F5;
	Sun, 27 Dec 2026 08:37:41 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 1FDD52A8
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 08:37:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 05B8E605F1
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 08:37:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YCcyNG_3XE8T for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 08:37:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C7E63605E4
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::332"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::332; helo=mail-ot1-x332.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=QPTnM7aY
Received: from mail-ot1-x332.google.com (mail-ot1-x332.google.com
 [IPv6:2607:f8b0:4864:20::332])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C7E63605E4
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 08:37:38 +0000 (UTC)
Received: by mail-ot1-x332.google.com with SMTP id
 46e09a7af769-866ca02f9f2so1185475a34.0
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 00:37:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798360657; x=1798965457; darn=buildroot.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=+TGaQe9hyybCHCDP3MEsBZkdJwY5Hx6OBnvvR/5Wcuw=;
 b=QPTnM7aYXI7VdvDDDFtUbpIyIDiIJiFY2lmBb25ymBJ3ZblJwG2T2whaQLU+fTCffY
 4hqnQIwYut/4ocXRiO+8mNRMIgywa7ezx1/5iozGcWKv3WW3oZsGc+HIpE7EZb117rG9
 q5Xl1HSzaKr3f2GuFc/7OShXCrs/h5uUy9fRIhhK0JksycZHBpoYOQ7wInaeEOX1uVTj
 Kp3wJy/TcGLeI0jrErpJSVoo1ETlxJ+sHkVTF9kIeJEgadNhGTC6ZKp+Q0kSMoF64+nN
 l87bhMC+C1kj/h8BuHnIjRqcpu7DYCIseCdIje5i9UIwc62bPqE1lGbXKK91A3H7CTy2
 /K6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798360657; x=1798965457;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=+TGaQe9hyybCHCDP3MEsBZkdJwY5Hx6OBnvvR/5Wcuw=;
 b=oNzA5d2x2N3SDmBt4mEh6IiAHElIUKPj55/KDKYscqk6jAvPoBJF96vaulk86WzjCy
 ZnIaFAnypkJY8u8OyJTiRvV78JQPfKmUYhzeU/OGcUpvhc6RMjj+AZZ8j7z0SPZyzJ4b
 8jrkazBWVNnf/0Em8p7vTBMWkcYDmkzlxLAp2iVaJWDcUQfERBg9JasDeL2dpwODa3l4
 YnqyXaTg2xWM8bl2ZSzFVQCUPUp2xWVCDTAXSLPRUH/3F8G98Ji/0qCKA/CSP+j78+rF
 LWyOtKareqsnsA5nom0lzdJS9BXxnwQRwuwU75Isb4t3obNzVVKrVaASyXJgX/zAnAEh
 0HQQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEpC1NpP8NSpNhVay+WQeT+0Gk+owS7nL1WEl6JCRr/VY7pjfsQyyd3+GBodYRxZ3eTMyR+SMOFqzw=@buildroot.org
X-Gm-Message-State: AB4q+uHvo3KHemeUi3Q7wxdlQvN0PM1dekMOfPHuHLzhT8tTY+/uRMoB
 M6E/9VQBw2NHxTbFpvluF6LCFIDXIm1LR/brX8SlmWvTiRBYOix6Wi/8AMjWXA+fAXVGhxlH7cW
 4amuqcYjSIXoCsz9kXDuRFnD3Wa980zQ=
X-Gm-Gg: AZFdTZcBtmQrtD6c+CdFtj+GKUtWUKaD39mLbnu9lAckB0E0WjS25bfks89/pZ0V+l6
 lCyN45Earb7TDlnmI1bEzl5o0sNErrFE8aUylI6Vn8cHyxIrFuyU9DS/YU5CHAOQdNXCkf2wZno
 oLfukqbxknpls3blb0RG5apzkg1xlliMyiQPXYHnhyo+3dSVwSITgHap7sH74euc4u49EbDbS6+
 eKt/EQr1yrGxPOuwQ30WDOhud8ZY1DblnURotSpns7kdLH4S0ESNV8jbGZPba81cqPD6NqKJcb2
 GGby6ATwyh+GLz4LiPxi0B9DxSnurbs+bSyG/Rvimj8xYv020VAX5zbgxf+F9KMR53xwXKplPZj
 TW4v9+0pj0RHlSx4j7bojnSkrHt/fBAlo9Jx+LrVzxOBX4ZrzlwUYCKIXHnbv9rYEQmAdASz/xN
 9YqA==
X-Received: by 2002:a05:6808:1b28:b0:53a:1c29:cb37 with SMTP id
 5614622812f47-5892dc8db8bmr11921885b6e.38.1798360657179; Sun, 27 Dec 2026
 00:37:37 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20250818140518.964728-1-angelo.compagnucci@gmail.com>
 <azBD-mkdjke3Quvq@windsurf>
In-Reply-To: <azBD-mkdjke3Quvq@windsurf>
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Date: Sun, 27 Dec 2026 09:37:25 +0100
X-Gm-Features: Aa3M54rM-MV4I7VnBbu1bqd0vQnJ5wXG_mdg1jMohCApOLT7-G19cXpAGD02B74
Message-ID: <CA+TH9V=d0+4OUuhfEzrEZGrcG-47pRtYr9g5oPQME0tJ3AGt4g@mail.gmail.com>
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>, 
 buildroot <buildroot@buildroot.org>
Subject: Re: [Buildroot] [PATCH] package/mono: remove mono and related
 packages
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============1615882652721447054=="
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1615882652721447054==
Content-Type: multipart/alternative; boundary="000000000000263b4906639978b1"

--000000000000263b4906639978b1
Content-Type: text/plain; charset="UTF-8"

Il sab 26 dic 2026, 23:49 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
ha scritto:

> Hello Angelo, Hello Giulio,
>
> On Mon, Aug 18, 2025 at 04:05:18PM +0200, Angelo Compagnucci wrote:
> > Microsoft maintains a modern fork of Mono runtime in the dotnet/runtime
> repo and
> > has been progressively moving workloads to that fork. That work is now
> complete,
> > and we recommend that active Mono users and maintainers of Mono-based app
> > frameworks migrate to .NET which includes work from this fork.
> >
> > Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
>
> I'm a bit confused now with what to do with Mono.
>
> - In August 2025, Angelo you proposed to remove mono:
>
> https://patchwork.buildroot.org/project/buildroot/patch/20250818140518.964728-1-angelo.compagnucci@gmail.com/
>
> - In October 2026, you proposed to bump mono:
>
> https://patchwork.buildroot.org/project/buildroot/patch/20261030120402.3171912-1-angelo.compagnucci@gmail.com/
>
> - And even to add another Mono "library":
>
> https://patchwork.buildroot.org/project/buildroot/patch/20261030120402.3171912-2-angelo.compagnucci@gmail.com/


Mono should go away, but while it's not, better it be updated!


> - And then Giulio proposes a patch to be able to selectively decide
>   what to install:
>
> https://patchwork.buildroot.org/project/buildroot/patch/20261216153235.3468475-1-giulio.benetti@benettiengineering.com/
>
> And in parallel Giulio is working on the official .NET integration.
>
> So, in the end, should we keep Mono or not?
>

World has moved to .NET ages ago. We should definitely do that too.


> Thanks!
>
> Thomas
> --
> Thomas Petazzoni, co-owner and CEO, Bootlin
> Embedded Linux and Kernel engineering and training
> https://bootlin.com
>

--000000000000263b4906639978b1
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote gmail_quote_contai=
ner"><div dir=3D"ltr" class=3D"gmail_attr">Il sab 26 dic 2026, 23:49 Thomas=
 Petazzoni &lt;<a href=3D"mailto:thomas.petazzoni@bootlin.com">thomas.petaz=
zoni@bootlin.com</a>&gt; ha scritto:<br></div><blockquote class=3D"gmail_qu=
ote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex=
">Hello Angelo, Hello Giulio,<br>
<br>
On Mon, Aug 18, 2025 at 04:05:18PM +0200, Angelo Compagnucci wrote:<br>
&gt; Microsoft maintains a modern fork of Mono runtime in the dotnet/runtim=
e repo and<br>
&gt; has been progressively moving workloads to that fork. That work is now=
 complete,<br>
&gt; and we recommend that active Mono users and maintainers of Mono-based =
app<br>
&gt; frameworks migrate to .NET which includes work from this fork.<br>
&gt; <br>
&gt; Signed-off-by: Angelo Compagnucci &lt;<a href=3D"mailto:angelo.compagn=
ucci@gmail.com" target=3D"_blank" rel=3D"noreferrer">angelo.compagnucci@gma=
il.com</a>&gt;<br>
<br>
I&#39;m a bit confused now with what to do with Mono.<br>
<br>
- In August 2025, Angelo you proposed to remove mono:<br>
=C2=A0 <a href=3D"https://patchwork.buildroot.org/project/buildroot/patch/2=
0250818140518.964728-1-angelo.compagnucci@gmail.com/" rel=3D"noreferrer nor=
eferrer" target=3D"_blank">https://patchwork.buildroot.org/project/buildroo=
t/patch/20250818140518.964728-1-angelo.compagnucci@gmail.com/</a><br>
<br>
- In October 2026, you proposed to bump mono:<br>
=C2=A0 <a href=3D"https://patchwork.buildroot.org/project/buildroot/patch/2=
0261030120402.3171912-1-angelo.compagnucci@gmail.com/" rel=3D"noreferrer no=
referrer" target=3D"_blank">https://patchwork.buildroot.org/project/buildro=
ot/patch/20261030120402.3171912-1-angelo.compagnucci@gmail.com/</a><br>
<br>
- And even to add another Mono &quot;library&quot;:<br>
=C2=A0 <a href=3D"https://patchwork.buildroot.org/project/buildroot/patch/2=
0261030120402.3171912-2-angelo.compagnucci@gmail.com/" rel=3D"noreferrer no=
referrer" target=3D"_blank">https://patchwork.buildroot.org/project/buildro=
ot/patch/20261030120402.3171912-2-angelo.compagnucci@gmail.com/</a></blockq=
uote></div></div><div dir=3D"auto"><br></div><div dir=3D"auto">Mono should =
go away, but while it&#39;s not, better it be updated!</div><div dir=3D"aut=
o"><br></div><div dir=3D"auto"><div class=3D"gmail_quote gmail_quote_contai=
ner"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-le=
ft:1px #ccc solid;padding-left:1ex"><br>
- And then Giulio proposes a patch to be able to selectively decide<br>
=C2=A0 what to install:<br>
=C2=A0 <a href=3D"https://patchwork.buildroot.org/project/buildroot/patch/2=
0261216153235.3468475-1-giulio.benetti@benettiengineering.com/" rel=3D"nore=
ferrer noreferrer" target=3D"_blank">https://patchwork.buildroot.org/projec=
t/buildroot/patch/20261216153235.3468475-1-giulio.benetti@benettiengineerin=
g.com/</a><br>
<br>
And in parallel Giulio is working on the official .NET integration.<br>
<br>
So, in the end, should we keep Mono or not?<br></blockquote></div></div><di=
v dir=3D"auto"><br></div><div dir=3D"auto">World has moved to .NET ages ago=
. We should definitely do that too.</div><div dir=3D"auto"><br></div><div d=
ir=3D"auto"><div class=3D"gmail_quote gmail_quote_container"><blockquote cl=
ass=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;p=
adding-left:1ex">
<br>
Thanks!<br>
<br>
Thomas<br>
-- <br>
Thomas Petazzoni, co-owner and CEO, Bootlin<br>
Embedded Linux and Kernel engineering and training<br>
<a href=3D"https://bootlin.com" rel=3D"noreferrer noreferrer" target=3D"_bl=
ank">https://bootlin.com</a><br>
</blockquote></div></div></div>

--000000000000263b4906639978b1--

--===============1615882652721447054==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

--===============1615882652721447054==--
