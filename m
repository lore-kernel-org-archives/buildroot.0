Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD249606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 09:38:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=qeYCGq2T;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tgLEhn5u
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id AE8A480CFE;
	Sat, 26 Dec 2026 09:38:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8UEQKznitj8i; Sat, 26 Dec 2026 09:38:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org CF67380A92
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798277938;
	b=UVjJ7mEAbQG1ZbW9QtHVY0PrQrcak0/V2rHHYoLiqaZ+IyEdrX6pOB5voZYtOzQKvEbx
	 XRnJYMYlTsWTxWGg533lRleDNGH91G7G36ri+qlVw8uOlcfDTYBdl5HrDuyMSzcNh4bRM
	 QZaJTlffaq8QwYdd/tP/HVIAc0fgRz7CXPCCmVvxvlNviRS50GpzdsqyVKB0e+V9z2Oq0
	 aTjeM8q1XA5tWUXLvsViZZE5o9cTBS+u7Pv/swbUXn8DglatLWvm9bj0/zETOJq9qz73c
	 wTxgrGXURAY+yrguLvmWT6zIO1cuSxPanQdfxawVU6T8yDVSBLrn5rkW1WE1WWlyRuw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798277938;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:To:Cc:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Errors-To:Sender;
	bh=lnpdG6P9NSh4cUfsfpKFgADk/WqvrBQxflBs+oAeKfA=;
	b=ZgyEFFwjE9AwCAVt/SvZwkl2Ko2lc1jVRwYYpBb1ZpHRyRZJTx0VB3a6omPbvBMiELEB
	 /cLcJvMe/T/dhUCqhz1fpKFSdukmeIlTJTjBJteCF+DJlech6D1KxEVY1uZu80oSunDzf
	 firHeySxTuvjvAzzgTyIKSreOvvyNGKnz7ZtuQyxEmVHoMjV1zIpqHSSVpdKnzASxhK2F
	 UBFHwepSmrYdaS6Iu3hr20WV5TCU+hqkBPaNFKEybAjPiLpRDSh/gWAeRHLJ3mmCwvHzW
	 HVFRg8yPQlDdYM0fwXrue0FPlFdYyc6w9K89lO2rLEbTeuZrt8uwsDFD9tR/0gkTUNg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tgLEhn5u;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798277938;
	bh=lnpdG6P9NSh4cUfsfpKFgADk/WqvrBQxflBs+oAeKfA=;
	h=References:In-Reply-To:From:Date:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=qeYCGq2TK0js1J5ShBEhsam8idAS3BbBgT4sUYfbLy0a9IpMqSkd71CfcxU+4WlJq
	 5GPtYxVVkeOs0/pnpQ7a0QO0zLEDKsbIq9mWywV1XbZOseI5nVMJcryO/XAI+rUuYe
	 jzo4HA8zbX0vidbwgNTnHcgKokshDdrLRiZrQR0/0dnMErl4H5zqn7a5azvqnw5XEz
	 zsHPsis8sw4lT1knpmd+czM0L9ohcVFVb2y1zn7rjIOMbscmuEW3pI727PWvL0cOQX
	 JLlxhnQVUtUfufqGx47Ch0hkNh5aPdux/zlJHQc3JRDkKT6qMzrPeYzDNDsqQ1Vus8
	 0iGd+P+qM3eUQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CF67380A92;
	Sat, 26 Dec 2026 09:38:58 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2FB102FE
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 09:38:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1F88680A92
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 09:38:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Mj5BOCSqJj70 for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 09:38:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 222B3808A2
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::234"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::234; helo=mail-oi1-x234.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=tgLEhn5u
Received: from mail-oi1-x234.google.com (mail-oi1-x234.google.com
 [IPv6:2607:f8b0:4864:20::234])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 222B3808A2
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 09:38:55 +0000 (UTC)
Received: by mail-oi1-x234.google.com with SMTP id
 5614622812f47-580417d2c44so2292270b6e.1
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 01:38:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798277935; x=1798882735; darn=buildroot.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=LfwXVCQiGAG+odEBDW0S1tGCZ+pPNo62xIJt+X6f9JU=;
 b=tgLEhn5uvrhbqJraAYRkL1TYK0FyHRxsy096b0OgWXK0zueEm6/DiUEchh/rtkPjF0
 SXyptzGVjRRLWrtB614XueL7gIO1M8Z/aRP2fejn37XwegOMPZv7OpRsBK1zY86psPaT
 ppbk7YfynNNK7/kQRbxamTpvMrM2Yh/gUCYFEbG0Q/ZmeDcT6XtfgnMvrrlonuILTz41
 hQs5cuRn+//zx/CR9Y1lYYxze+/6r6MaM7sW2F+07rGHB+/6UIaSxMJ8PQfKuaiG3j1I
 c6XlVEFwCZM5+9hkDmuQisR9WAaOR29qQB2VAvLwLzhOIixEFAJfcW1gmCMPj/YrCLwC
 PwZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798277935; x=1798882735;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=LfwXVCQiGAG+odEBDW0S1tGCZ+pPNo62xIJt+X6f9JU=;
 b=OSHvznikUQcxWpuVoOgCWJzSOra643puJlTZDbYXP7csWikNh1I/bYyniGsvdGVC/r
 SuJvKWa89xNyCY4/9QC4IxxkgG0Q+Egy1eXwdPQZ24SHFv2wCOdU1y5o5a0ERuYT9d8A
 4UUCys4bnpBUCtQyFNM13WLhByjH9phOPn5heDKNeJPCDEK2NtHhFaNKZWZ7DeCN0g/P
 dPstTlYsbf5irmlk29UWZLUg3hO0Kg8GR9N1nvJw9cJ8jO3IKIR7UdLWI48jrm12X6wW
 TT5Odd9HLHeI1gLbLi/mBqDw8cAClPxgOUb0E0S/gtRPxXXtulENwI6mXyNKfe3T0tCk
 OpUw==
X-Forwarded-Encrypted: i=1;
 AL+hErGpVONrX47lDglIwiTrULxJZgSfnaev6hJ8923HcDgtg0DWHQZgqwRO48LUMvWR7S3AeQK7SKQIOD8=@buildroot.org
X-Gm-Message-State: AB4q+uErEGHjpyW2Si/57Xubo8VNzv9Q3HvU7Nzm36DfIViAo+yOKOnc
 s4FU4BAHsJBFWf5dhnisWa/IP/lhh/xS0LTszXAeG2JFtxnbHfRZ93d23h9C16M8hncYVxghirl
 YnpE06bBTgB5myuX8sgCxnBEdn1de52A=
X-Gm-Gg: AZFdTZcb0EPUAQ3R8JQktGnFNxBuHJhJfBgKxqLGIV3VRXTLq8LkOZJ+NOigfN4xwcw
 zmI2NT51Axy/7a+gdtDCSNApv6otpe2KPvYxrdIjaqSJFGmGetTtY6N7qY3eGAvQDLOedGqrxuo
 s8S1wAnQuUeuEuFuuGe5/A/hv6jYOp+DhqE2WuaF3WyyxmTUBvtuXNGhjQ1Z4aP0al0DAjdS+yz
 RrltOSfsnE8ROAdXzFNNMN5NyXFhCqtYkorz58g4eCL1J2T7xS8LCqwG4aRpMAoYKtmYMhaHF5m
 qTooWqlZXm+UIcruTqaHqmhQ1r794m6+feE6yTkTGktZ7Az2cElhFXkqLx2/UHGfVifNp7UAlse
 QFotyIRM/9/6Yb11u9QyY9qh0JoXSF0VRBH0E2QJs3Oh4/+FF6277dt9W35Zp+vkQCCInTsVWx/
 A/xw==
X-Received: by 2002:a05:6808:e89:b0:582:3f78:8def with SMTP id
 5614622812f47-589a2727c42mr11442161b6e.18.1798277935011; Sat, 26 Dec 2026
 01:38:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20250411172944.1379043-1-vincent.stehle@arm.com>
 <20250411172944.1379043-4-vincent.stehle@arm.com>
 <179806672372.962175.17520151561898031456@benettiengineering.com>
In-Reply-To: <179806672372.962175.17520151561898031456@benettiengineering.com>
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Date: Sat, 26 Dec 2026 10:38:42 +0100
X-Gm-Features: Aa3M54qZI-ZzRW-H4lTTVUYk4Ky6B50HwB9KH7W_1NlXw1CbQUj8_BRjVmOz9GA
Message-ID: <CA+TH9VnjyFi=e_eaYscF8emzZ0oqFs7D__xpC5bxgJAe=jA41Q@mail.gmail.com>
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: =?UTF-8?Q?Vincent_Stehl=C3=A9?= <vincent.stehle@arm.com>, 
 buildroot <buildroot@buildroot.org>
Subject: Re: [Buildroot] [PATCH 3/3] package/edk2-non-osi: add custom
 version option
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============5778283281466100038=="
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=1.9 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Level: *
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5778283281466100038==
Content-Type: multipart/alternative; boundary="000000000000861eb9066386356e"

--000000000000861eb9066386356e
Content-Type: text/plain; charset="UTF-8"

Profile: http://it.linkedin.com/in/compagnucciangelo

Il mer 23 dic 2026, 23:58 Giulio Benetti <
giulio.benetti@benettiengineering.com> ha scritto:

> Hi Vincent,
>
> > +     bool "8c09bd0955338db38813e0d8ae1faa634f545f73"
>
> I kept 7ac12d81e02b323bffdf1ef3c188ea33c2185c91 when rebasing on master
> and verified the default, a custom tag and the empty-value error with a
> dry run. The updated default is already in
> https://patchwork.buildroot.org/patch/3854/. Could we mark this copy
> Superseded and keep the discussion on v2?
>

I had already sent a V2 based on that commit indeed.


> Best regards
> Giulio
> _______________________________________________
> buildroot mailing list
> buildroot@buildroot.org
> https://lists.buildroot.org/mailman/listinfo/buildroot
>

--000000000000861eb9066386356e
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><div><br></div><div><br></div><div data-smartmail=3D=
"gmail_signature">Profile: <a href=3D"http://it.linkedin.com/in/compagnucci=
angelo" target=3D"_blank">http://it.linkedin.com/in/compagnucciangelo</a></=
div><br><div class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" c=
lass=3D"gmail_attr">Il mer 23 dic 2026, 23:58 Giulio Benetti &lt;<a href=3D=
"mailto:giulio.benetti@benettiengineering.com">giulio.benetti@benettiengine=
ering.com</a>&gt; ha scritto:<br></div><blockquote class=3D"gmail_quote" st=
yle=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Hi Vi=
ncent,<br>
<br>
&gt; +=C2=A0 =C2=A0 =C2=A0bool &quot;8c09bd0955338db38813e0d8ae1faa634f545f=
73&quot;<br>
<br>
I kept 7ac12d81e02b323bffdf1ef3c188ea33c2185c91 when rebasing on master<br>
and verified the default, a custom tag and the empty-value error with a<br>
dry run. The updated default is already in<br>
<a href=3D"https://patchwork.buildroot.org/patch/3854/" rel=3D"noreferrer n=
oreferrer" target=3D"_blank">https://patchwork.buildroot.org/patch/3854/</a=
>. Could we mark this copy<br>
Superseded and keep the discussion on v2?<br></blockquote></div></div><div =
dir=3D"auto"><br></div><div dir=3D"auto">I had already sent a V2 based on t=
hat commit indeed.</div><div dir=3D"auto"><br></div><div dir=3D"auto"><div =
class=3D"gmail_quote gmail_quote_container"><blockquote class=3D"gmail_quot=
e" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
Best regards<br>
Giulio<br>
_______________________________________________<br>
buildroot mailing list<br>
<a href=3D"mailto:buildroot@buildroot.org" target=3D"_blank" rel=3D"norefer=
rer">buildroot@buildroot.org</a><br>
<a href=3D"https://lists.buildroot.org/mailman/listinfo/buildroot" rel=3D"n=
oreferrer noreferrer" target=3D"_blank">https://lists.buildroot.org/mailman=
/listinfo/buildroot</a><br>
</blockquote></div></div></div>

--000000000000861eb9066386356e--

--===============5778283281466100038==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

--===============5778283281466100038==--
