Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44336606A336
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 19:23:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=PBWmPiY9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c5lq4VFZ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1DF6840379;
	Tue, 22 Dec 2026 19:23:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id j328-Al3yd80; Tue, 22 Dec 2026 19:23:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 09E7740506
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797967425;
	b=JljrUytJyCYml4V7uJ/gkFDCP+14YqhmpFCuJRDx5ZuDVPoVV3XOCcMNf+pD9K/kxAz9
	 rFoaUoCiyPPzrK7zbXFrMB2eg+u4Nv2ZOXM54U/0JiTloHLbpoDORYzKWSVbskQCgm2mZ
	 EbpGNHN0HWScerHEsRE6hy5IUl+R5T0ODYzQJD41ZFMUWYBkxXebGG8Uux1fYC03D4U/u
	 XgNTf/B7NFzjutjfjXb0vUb+2787SdhcMpiy2Fqz4LspHw5UCLexQWtp/Rsu1YxAknOAH
	 x0sZkkuR6GI8v0ExHdgK317pA12+VQ4lcjBqCHkMIDBe+waEqDXbkfMOxOscbsSUKVA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797967425;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:To:Cc:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Errors-To:Sender;
	bh=GZ0QRkUFH/L4mrlJIAFFM1vENY/8C5FmcuXPQxhTj8M=;
	b=oIdlHHasEIcd1hHmGChOc8kJ1ljWcpwhPsI11b+ZhRbCr2WVzuCts+vxbS85KAAYFvxm
	 yCJ17Bh+8FBg1dvc5nVL4gn467PUXMWwwDrUDkLDlALR8WuvoYRvM4tDs36tHQyEPDHYf
	 M0Vko3IpQxP2ea7vVm3kwQNXYZd/wn9L4md1TY5q/zF95UqAENKOg0KrKicsvb4kkAKWo
	 XYqsNyanOn4NvsX8kV5mn/NRLXLN07LlXtKc+zLxFmWZJ4nYiaJO82zVhsnde5+GQSVJh
	 F3S3PCsirJ3yKAGu8Wa3wTaY8Hc1ZkgmnyPOZ70Enchusw9MmHq6ChZTeNw8TT1NmVA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797967425;
	bh=GZ0QRkUFH/L4mrlJIAFFM1vENY/8C5FmcuXPQxhTj8M=;
	h=References:In-Reply-To:From:Date:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=PBWmPiY9BeTpQ0UZH++gl1FNqfLNlqeFDIYLlYel8g+ejuWpANGWQPxWWDVMUg9JG
	 6BCqwp1m0e1bkSkuiZ+bWi0u+/+3c7mkptwGgVaCuz4TBsOBG//6QTCAwSrLGoaBTd
	 8C6AXKnozNRKixbhloRZmSa/gFasjjE6EtuxF/k5kvhydDaA8nUlTh/N5XObB7HnfS
	 cezETerxgUrE8uMaw0Lh77xONT2lFqAAkqseawnuwNIb1+JdZEcu/b9YiZk7WgHoYa
	 BzrE9MjvVLSiRwTMGXGRCbbTMbmLhelh2fSnA+K38QvqgISgCzrPU70JRe2h7hpSHP
	 zZuZLTWLPDvKg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 09E7740506;
	Tue, 22 Dec 2026 19:23:45 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 98CE63F0
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 19:23:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9652980898
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 19:23:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lidqvLymJsna for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 19:23:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BE1FE80874
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::e2e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::e2e; helo=mail-vs1-xe2e.google.com;
 envelope-from=francois.perrad.86@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=c5lq4VFZ
Received: from mail-vs1-xe2e.google.com (mail-vs1-xe2e.google.com
 [IPv6:2607:f8b0:4864:20::e2e])
 by smtp1.osuosl.org (Postfix) with ESMTPS id BE1FE80874
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 19:23:41 +0000 (UTC)
Received: by mail-vs1-xe2e.google.com with SMTP id
 ada2fe7eead31-7dd8fa8e291so353398137.3
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 11:23:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797967420; x=1798572220; darn=buildroot.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=TiblMu3MMoais6znfpjdNb5jakcPS+lpVh/zebvIlkM=;
 b=c5lq4VFZKytTFEdpTLIdDMZMz1nLw+5lsi1Yc9FPlkxgABJuQ8lbEPVX1P6PRqSJ/C
 AEk646JF+xK2v6j6w3qjT+8ZjSnp6l1O3evU6/O0HQZwAuXLlmlgkRo4cxsXvza5rj9C
 kP2TOtGaS18RurHEMs+dy2Aqy/xtkaE7MEZ49AmleGq1/qyRZsgvW1rqwjWDExNbWFOs
 X//6iQSJnloRLIJsYs0jQP1IC7WQV6JsA+zpQo52yitIvIIESaq23Rg8ZOAxqyxC9l61
 NSnXu315vjp3kqeG2sF53RCE13A8PW4K3hxPK71OIgzAXPfPKH9XC9TIKISCZSdVsl4h
 LMWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797967420; x=1798572220;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=TiblMu3MMoais6znfpjdNb5jakcPS+lpVh/zebvIlkM=;
 b=Q7pdvha6jHhTEhGYB7n6y9ly1blq3/jWQTYNsI14W9zyHs4XKXmKBDyv9SJ8Gm+21Y
 0q3/hRVwFqWV7Pm2O0GCg1zjo2pz2Okp0VdiTzFSHWygsvsnKWzfDqPKVoiUt9h6D0vX
 1GHIiD2zbaeRvRuEET4nyHcCwavDdu2zcBgS0e9CXCS5W2xt+qG5NSdsBifQBbCjWfhR
 7VTXoDtqHaHwnt/31dtmeZltb7omZW6fZln/EvL76MU1u3XjrmoBtemAd4Q5JGRGM6gO
 jSlTXw6TqAdyd8fA0wHVNPgXLkLb2nRy7MKmfWdbcNeyNsP9PXwO//NEw0Hj6a26tGaf
 kOog==
X-Gm-Message-State: AB4q+uHBJIKM4VEyd+Ks3SPIzteJbJ0/3yiG2hzqNIG0VzPtbvmFOT/Y
 r12CSGBwqmwYFJUqryAEGs58Oz6ys4GzIfRivsDuPFBEU46BEoRSgzqi7rZkgwdVEgAnHfmEKr/
 9hJk8Glps+xax2Jit//vWMtp1+qX+1Iw=
X-Gm-Gg: AZFdTZeqf40t6J+B665tQ3aaQO0N3X/6NR0CKhxUD2EEeIDS5piw+EIYThsfKwRoK06
 CLsJ+gU3T+LcYP46ddw63VziMMQCCrboHYSjFtY2WCVmwUJVenRroTNt+FDOCZYCI1bgkrg5Hxg
 u1q9iwrHQVyR0EOZFle/Euda8dl1VSyn63f2z54wPbewWwXHd6wABpiUQuDxhod86xBCnccpyLt
 55l7QoGcveQmfeixHkJdSGygCHtWb/aImpZrojbIdDrWOnqB4wSbkypRRM4vq02A6NrlMqNoi4i
 TB++zVnhVZCy2Oj6V3h++23QaZoJI71351UYb1awzxJ7ksGbrmHNYbFSvgGNJOyiK/KaM1f2Q3E
 Tt60ZB17f4vkCl0QMF+9n38i3IfVIQhcsn0fh/XKK6izl3cbh8SwNUuWLnSDn97AEX8OsvACMvi
 R+5J0cd+jFB6sur4N0N87ZPB8Rj6n0lYrijQ1TfnFJgg==
X-Received: by 2002:a05:6102:54a1:b0:7c3:7286:b7ea with SMTP id
 ada2fe7eead31-7ddc0019ff0mr1254855137.17.1797967420351; Tue, 22 Dec 2026
 11:23:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20260116110529.809038-1-francois.perrad@gadz.org>
 <179796563061.3605261.9679639210499272933@benettiengineering.com>
In-Reply-To: <179796563061.3605261.9679639210499272933@benettiengineering.com>
From: =?UTF-8?Q?Fran=C3=A7ois_PERRAD?= <francois.perrad.86@gmail.com>
Date: Tue, 22 Dec 2026 20:23:29 +0100
X-Gm-Features: Aa3M54pIiBxi1rglgi3GohNaMNJEy905zfQKvZ5gvwYCf-VMO7laWD40d7Q3SlU
Message-ID: <CAMTop89_H22QZBMEMR5o_fn8YMMP++C2gfib10h_=zuE9f_OnQ@mail.gmail.com>
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
Subject: Re: [Buildroot] [PATCH] package/lua-lsdbus: bump to version
 6f80930248110927d1f898966544eec202ea3550
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============6419124265958905738=="
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=1.9 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Level: *
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6419124265958905738==
Content-Type: multipart/alternative; boundary="000000000000686bdc06633de994"

--000000000000686bdc06633de994
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le mar. 22 d=C3=A9c. 2026 =C3=A0 19:54, Giulio Benetti <
giulio.benetti@benettiengineering.com> a =C3=A9crit :

> Hi Francois,
>
> > +LUA_LSDBUS_VERSION =3D 6f80930248110927d1f898966544eec202ea3550
>
> Master has moved to 0.9.0 in 9c76a48cab. I compared the proposed
> revision with the upstream 0.9.0 tag. The tag is 29 commits ahead and
> includes this commit. Could we mark this superseded?
>
>
yes, thanks.
Fran=C3=A7ois


> Best regards
> Giulio
>

--000000000000686bdc06633de994
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote g=
mail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">Le=C2=A0mar. 22=
 d=C3=A9c. 2026 =C3=A0=C2=A019:54, Giulio Benetti &lt;<a href=3D"mailto:giu=
lio.benetti@benettiengineering.com">giulio.benetti@benettiengineering.com</=
a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=
=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding=
-left:1ex">Hi Francois,<br>
<br>
&gt; +LUA_LSDBUS_VERSION =3D 6f80930248110927d1f898966544eec202ea3550<br>
<br>
Master has moved to 0.9.0 in 9c76a48cab. I compared the proposed<br>
revision with the upstream 0.9.0 tag. The tag is 29 commits ahead and<br>
includes this commit. Could we mark this superseded?<br>
<br></blockquote><div><br></div><div>yes, thanks.</div><div>Fran=C3=A7ois</=
div><div>=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0px =
0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">
Best regards<br>
Giulio<br>
</blockquote></div></div>

--000000000000686bdc06633de994--

--===============6419124265958905738==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

--===============6419124265958905738==--
