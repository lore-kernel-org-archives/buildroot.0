Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A35D2606A335
	for <buildroot@archiver.kernel.org>; Sun, 20 Dec 2026 15:38:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=JrDT1rfE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=S75YKqgd
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 760B94061E;
	Sun, 20 Dec 2026 15:38:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mpwCvAnh27LL; Sun, 20 Dec 2026 15:38:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1636240652
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797781119;
	b=DDMU5QRIHi1KI9xuelPNJSSnBVww6xEQbzGFR6MHeeOB0j9k11Zqs3dPFU9cdTDJ792S
	 tvL4GzdmExVpSbvStITMypnfe1BkbrzbuDgFISr/bytL8mtbPC8A/dWv3YF1IHajbU/ia
	 Tx60zWD1g3NsY0Pra2XQRlPuFtCs2h1/mcWCltEEIiLx3E7L2em34wzYNglApzDsvoYtP
	 BImZERuL+bWnMx1fcyKdzrw/wtAPoQfNVlpiMUaRlR0AXSUfi9vELjQHoaT7dhSmc4NNA
	 EDA1NzOfnRT0qpX5faJikjcWG63RSLEYVAB4+n9bu5diC+GbkinsS9NshpBZeLNqAoA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797781119;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:Mime-Version:Date:Message-Id:References:
	 In-Reply-To:To:X-Mailer:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:Errors-To:Sender;
	bh=PSM0plMsVqG3otzJ6cdLI3yU6Wz3hl7obrPFfeTRiqU=;
	b=O0tEGd8IAKt54arWQViMN+YG/8EPpO+hJ3QO0ksRCNfQTYaQ30CutD4ehcPLXxHXHKxc
	 Twi5vT+iaPRirbdlfMQZvkPLpIUwF7SoccFVx//v1iJoAJBgx8y9Tf/qAZ3ODovbBpaL4
	 YMAYTuqzPO2DpBG0/4QjgFQ8AIfyTiZ4kYl3jdtW1MyZUlL6GkahTbsOnDVZcL3UJXzmT
	 JN5XIaLyi4b3AWkcc4evrbtB+NKQEXS7p4MiHb3bg46+oRiOdWpLOTs3gRLfkR/Bl4bAT
	 MiM92AhDr5xACmAMyxy6clXi5oSXScGX4NaciYUBzoxKTDTv/YyneHFnwlYA/t4yOBw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797781119;
	bh=PSM0plMsVqG3otzJ6cdLI3yU6Wz3hl7obrPFfeTRiqU=;
	h=From:Date:References:In-Reply-To:To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=JrDT1rfEPRuhM5vgISB9EtcP2SYgpu7f5ZPJs3izhre79BcljDbKltXzmWMV+/Qbi
	 3u/cdn2Plpl9rFduRFVsVf5cjiWNLM3Q+RMSZ7yTyWT1SVsB4snNBCRhVn7K73CLmZ
	 t2IXS+scjrGj9o8V3NOWePWdpTZ4ppq4frcWs/YgZRpXBQ+vD9wIMwWLT5ntZ+/d7z
	 w7rK+mL54GarCDDUlXrN6EM7QwNw0vZZj4kCGxUUOwTcVEjv3LKfsHi8+HlQjSB/ZB
	 W46q5YT0pE8LKmqNoywjmhfUM0oZv45wB3f63GX+p3IbMojcZUw9IrWUfLTIiQpfdY
	 UYwy2Tlnu/E8g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1636240652;
	Sun, 20 Dec 2026 15:38:39 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4E1D19DF
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 15:38:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 33C3C400E7
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 15:38:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HX3KcaclOVFP for <buildroot@buildroot.org>;
 Sun, 20 Dec 2026 15:38:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 7BD3640042
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.146
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.146;
 helo=smtpweb146.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=S75YKqgd
Received: from smtpweb146.aruba.it (smtpweb146.aruba.it [62.149.158.146])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7BD3640042
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 15:38:33 +0000 (UTC)
Received: from smtpclient.apple ([78.209.51.177]) by Aruba SMTP with ESMTPSA
 id fIz1x3EmWhnl0fIzWxaWih; Sun, 20 Dec 2026 16:38:31 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797781111; bh=FdcXVOSu2y01uYeglhxD3ISW8bO2BiPR6uvvB3cztPo=;
 h=Content-Type:From:Mime-Version:Subject:Date:To;
 b=S75YKqgdtq65/GeRD+QYRfwhlL2gZiZam1xx+De1m3gQOwnCq8PbF0Ih4nSduR12I
 4qYXLwVPwRNCeIXdRpeqSIcdU6g2nT2y+op7GwT71yfSWrZUQY9IvUV5rDVSZZ6U1F
 yOdPFKqIBbEfTn7ReX2aECiDW0zTd47mlMgCNK2wtI+KmNE8L8ceeh55QQQQWXhf23
 xajGgq6K6y+L7e0WI3c01tpyOlUHA2/hYBARZTD35Eq1J3sa5FBprJjYf9Q0MOMM31
 HrS/l89tbCIcggIzgwhoaY7wzDJu3Z1jT5IaNUHC5oqdu+jnhKyXpwn60Ktfm7uRL/
 DMCuiuTeBXI1Q==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (1.0)
Date: Sun, 20 Dec 2026 16:38:30 +0100
Message-Id: <EEB779DB-56ED-42DE-A07D-25D7FB2CD498@benettiengineering.com>
References: <4F95EA07-FF86-4FB2-868A-0CB8704948C7@benettiengineering.com>
In-Reply-To: <4F95EA07-FF86-4FB2-868A-0CB8704948C7@benettiengineering.com>
To: Janne Heikkinen <janne.m.heikkinen@gmail.com>
X-Mailer: iPhone Mail (24C69)
X-CMAE-Envelope: MS4xfIm2MlAIfWTHo2O1KgDIo1xMq7p7nELiV+4XYIAbM8KJbiPda79AVWhW+kDxd1NuJY2pNV21qSsa0qdriPQmQV+8ukygGhddOyrFvMIB6tizioxegrLP
 p3ErgyBMwk7ET0baj/3IUY4h/bVsucJqvTAIS3NXImNwMwuVOAblKpZX8/t4rT9VcCKBA85LSx0Zm0cKZGq0jH9aY650z/w38i1zeU9E2xpfmzCanITCbLY6
 dzzlF1yteoJHKThcjBkOlSBMNL4ZGbHgvED/DGKVKTI1VSNUw9lERJxnPzoBmDrVi7MIgsNZrKJmn1BN0LmLFLjSlrWvOlFSNVQhf0oOvxrLidG+qmh3Fbwm
 jf5Q1nwR3xwUFTDq1oE3FG/M3KWHgs4P/wwwRzGvKf7jhjTg+AU9UosbrjZTLde6ilOOskvm6rHyNCch7cTbKU9FFw4JOAQO0Q2SOGZusve+6WxYLW1guMPt
 +uUYf83hA9fS97Gb
Subject: Re: [Buildroot] Removing ne10 from Buildroot
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Julien Olivain <ju.o@free.fr>, buildroot@bubu1.eu,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Buildroot <buildroot@buildroot.org>, Romain Naour <romain.naour@gmail.com>,
 Arnout Vandecappelle <arnout@mind.be>, fiona.klute@gmx.de
Content-Type: multipart/mixed; boundary="===============0430583071023154314=="
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-1.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,MIME_HTML_MOSTLY,
	MIME_QP_LONG_LINE,MPART_ALT_DIFF,SPF_HELO_NONE,SPF_PASS,
	UNWANTED_DEVICE_2,URI_HEX autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--===============0430583071023154314==
Content-Type: multipart/alternative; boundary=Apple-Mail-2B5D94AE-256B-4004-A957-C5E73F8D1587
Content-Transfer-Encoding: 7bit


--Apple-Mail-2B5D94AE-256B-4004-A957-C5E73F8D1587
Content-Type: text/html;
	charset=utf-8
Content-Transfer-Encoding: quoted-printable

<html class=3D"apple-mail-supports-explicit-dark-mode"><head><meta http-equi=
v=3D"content-type" content=3D"text/html; charset=3Dutf-8"></head><body dir=3D=
"auto">OFC pointing to your repo<div><br id=3D"lineBreakAtBeginningOfSignatu=
re"><div dir=3D"ltr">Giulio Benetti</div><div dir=3D"ltr"><br><blockquote ty=
pe=3D"cite">Il giorno 20 dic 2026, alle ore 16:37, Giulio Benetti &lt;giulio=
.benetti@benettiengineering.com&gt; ha scritto:<br><br></blockquote></div><b=
lockquote type=3D"cite"><div dir=3D"ltr">=EF=BB=BF<meta http-equiv=3D"conten=
t-type" content=3D"text/html; charset=3Dutf-8">Have you tried to give a go w=
ith:<div>utils/docker-run</div><div>and inside there start:</div><div>util/t=
est-pkg -p ne10 -a</div><div>?</div><div><br></div><div>That tests many tool=
 chains and archs&nbsp;</div><div><br id=3D"lineBreakAtBeginningOfSignature"=
><div dir=3D"ltr">Giulio Benetti</div><div dir=3D"ltr"><br><blockquote type=3D=
"cite">Il giorno 20 dic 2026, alle ore 16:19, Janne Heikkinen &lt;janne.m.he=
ikkinen@gmail.com&gt; ha scritto:<br><br></blockquote></div><blockquote type=
=3D"cite"><div dir=3D"ltr">=EF=BB=BF<div dir=3D"ltr">"Next thing would be to=
 properly sort out those test related CMake files so that all unit<div>tests=
 could be built automatically."<br><br></div><div>Ok, I had missed "-DNE10_B=
UILD_UNIT_TEST=3DOFF" in <a href=3D"http://ne10.mk">ne10.mk</a> and this see=
med to<br></div><div>override it in all directories. After changing that to "=
ON" there is actually only one problem<br></div><div>in the actual test C so=
urce code, there's missing "extern" in one header file which results<br></di=
v><div>in double definition.</div></div><br><div class=3D"gmail_quote gmail_=
quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Sun, Dec 20, 2026 a=
t 5:01=E2=80=AFPM Janne Heikkinen &lt;<a href=3D"mailto:janne.m.heikkinen@gm=
ail.com">janne.m.heikkinen@gmail.com</a>&gt; wrote:<br></div><blockquote cla=
ss=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid r=
gb(204,204,204);padding-left:1ex"><div dir=3D"ltr"><div><div>Hi all,<br><br>=
Well, I did some practice and this is what I came up with:</div><div><br><a h=
ref=3D"https://github.com/jamse101/Ne10" target=3D"_blank">https://github.co=
m/jamse101/Ne10</a><br><br></div><div>With these changes I was able to run m=
y own small test program and also all of the unit&nbsp;<br>tests included in=
 ne10. All of the FFT related tests run fine but in few other tests there<br=
></div><div>were failures which looked to me like they could be just results=
 of accumulated rounding</div><div>errors.<br><br></div><div>Problem with th=
e unit tests was that I had to made small temporary ad hoc patches and<br></=
div><div>modify the code in the middle of the building to get all those test=
s built. Reason for this<br></div><div>was that old CMake code related to th=
ese units tests behaved very differently to what&nbsp;<br>I'm used to with n=
ewer CMake versions.</div><div><br></div><div>I attached my new ne10 package=
 files.<br><br></div><div>So, is this "quality level" good enough for Buildr=
oot to include my new ne10 package?<br></div><div>If it's ok, then I'll make=
 the final patch during next week :)</div><div><br></div><div>Next thing wou=
ld be to properly sort out those test related CMake files so that all unit<b=
r></div><div>tests could be built automatically.</div><div><br></div>BR,<br>=
<br></div>Janne Heikkinen</div><br><div class=3D"gmail_quote"><div dir=3D"lt=
r" class=3D"gmail_attr">On Sun, Dec 20, 2026 at 12:11=E2=80=AFAM Giulio Bene=
tti &lt;<a href=3D"mailto:giulio.benetti@benettiengineering.com" target=3D"_=
blank">giulio.benetti@benettiengineering.com</a>&gt; wrote:<br></div><blockq=
uote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px=
 solid rgb(204,204,204);padding-left:1ex"><div dir=3D"auto">Hi Janne,<div><b=
r></div><div>just to clarify, one thing I=E2=80=99ve missed below is that:</=
div><div>after forking into your personal space you redirect Buildroot packa=
ge ne10 URL to it and you maintain it, hence you add yourself to Buildroot D=
EVELOPERS file as ne10 maintainer.</div><div><br></div><div>If that works fo=
r you simply send a patch for it if you find that ne10 project is dead.</div=
><div><br></div><div>Best regards<br id=3D"m_-7933357599535431495m_-49084487=
88232585501lineBreakAtBeginningOfSignature"><div dir=3D"ltr">Giulio Benetti<=
/div><div dir=3D"ltr"><br><blockquote type=3D"cite">Il giorno 19 dic 2026, a=
lle ore 19:47, Janne Heikkinen &lt;<a href=3D"mailto:janne.m.heikkinen@gmail=
.com" target=3D"_blank">janne.m.heikkinen@gmail.com</a>&gt; ha scritto:<br><=
br></blockquote></div><blockquote type=3D"cite"><div dir=3D"ltr">=EF=BB=BF<d=
iv dir=3D"ltr"><div>Hi all,</div><div><br></div><div>Yes, forking is of cour=
se one possibility.<br><br></div><div>BTW. I just noticed today that ARM has=
 added Ne10 derivative FFT routines into<br></div><div>CMSIS-DSP which I've u=
sed with Cortex-M controllers earlier:<br><br><a href=3D"https://github.com/=
ARM-software/CMSIS-DSP/tree/main/Ne10" target=3D"_blank">https://github.com/=
ARM-software/CMSIS-DSP/tree/main/Ne10</a></div><div><br></div><div>But it do=
es not seem to be compatible with ne10-1.2.1.<br><br></div><div>This bug I m=
entioned earlier:<br><br><a href=3D"https://github.com/projectNe10/Ne10/issu=
es/194" target=3D"_blank">https://github.com/projectNe10/Ne10/issues/194</a>=
<br><br></div><div>Well, people who use this library know their hardware, so=
 checking support for NEON&nbsp;<br>from /proc/cpuinfo does not even make mu=
ch sense.</div><div><br></div><div>BR,<br><br></div><div>Janne Heikkinen</di=
v></div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr"=
>On Sat, Dec 19, 2026 at 5:08=E2=80=AFPM Giulio Benetti &lt;<a href=3D"mailt=
o:giulio.benetti@benettiengineering.com" target=3D"_blank">giulio.benetti@be=
nettiengineering.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quot=
e" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);=
padding-left:1ex">Hi Janne,<br>
<br>
have you considered simply forking the project into your personal space<br>
and redirect URL to it?<br>
<br>
I've made many times, especially with external wifi and mali drivers.<br>
<br>
Best regards<br>
Giulio Benetti<br>
<br>
On 12/19/26 3:59 PM, Janne Heikkinen wrote:<br>
&gt; Hi all,<br>
&gt; <br>
&gt; I tried to find where the original ARM maintainers now are. Matthew Du <=
br>
&gt; Puy seems to<br>
&gt; work in company called FieldAI, I was thinking to send him email about <=
br>
&gt; possibility to<br>
&gt; get the original project accessible again.<br>
&gt; <br>
&gt; I guess I could do at least simple maintenance tasks, but fixing <br>
&gt; possible bugs involving<br>
&gt; hand written ARM assembly code might be too time-consuming at the <br>
&gt; moment. Here's<br>
&gt; one example of a bug fixing of which would be a simple task:<br>
&gt; <br>
&gt; <a href=3D"https://github.com/projectNe10/Ne10/issues/194" rel=3D"noref=
errer" target=3D"_blank">https://github.com/projectNe10/Ne10/issues/194</a> &=
lt;<a href=3D"https://github.com/" rel=3D"noreferrer" target=3D"_blank">http=
s://github.com/</a> <br>
&gt; projectNe10/Ne10/issues/194&gt;<br>
&gt; <br>
&gt; BR,<br>
&gt; <br>
&gt; Janne Heikkinen<br>
&gt; <br>
&gt; On Sat, Dec 19, 2026 at 4:23=E2=80=AFPM Giulio Benetti <br>
&gt; &lt;<a href=3D"mailto:giulio.benetti@benettiengineering.com" target=3D"=
_blank">giulio.benetti@benettiengineering.com</a> <br>
&gt; &lt;mailto:<a href=3D"mailto:giulio.benetti@benettiengineering.com" tar=
get=3D"_blank">giulio.benetti@benettiengineering.com</a>&gt;&gt; wrote:<br>
&gt; <br>
&gt;&nbsp; &nbsp; &nbsp;Hi Janne,<br>
&gt; <br>
&gt;&nbsp; &nbsp; &nbsp;+Cc all maintainers(I hope) and Buildroot ML too.<br=
>
&gt; <br>
&gt;&nbsp; &nbsp; &nbsp;I add other 2 cents more: have you considered to tak=
e over the ne10<br>
&gt;&nbsp; &nbsp; &nbsp;project and maintain it?<br>
&gt; <br>
&gt;&nbsp; &nbsp; &nbsp;That way maybe maintainers could consider to re-add p=
ackage.<br>
&gt;&nbsp; &nbsp; &nbsp;Just an idea and this is what I see outside there.<b=
r>
&gt; <br>
&gt;&nbsp; &nbsp; &nbsp;Giulio Benetti<br>
&gt; <br>
&gt;&gt;&nbsp; &nbsp; &nbsp;Il giorno 19 dic 2026, alle ore 14:58, Janne Hei=
kkinen<br>
&gt;&gt;&nbsp; &nbsp; &nbsp;&lt;<a href=3D"mailto:janne.m.heikkinen@gmail.co=
m" target=3D"_blank">janne.m.heikkinen@gmail.com</a> &lt;mailto:<a href=3D"m=
ailto:janne.m.heikkinen@gmail.com" target=3D"_blank">janne.m.heikkinen@gmail=
.com</a>&gt;&gt;<br>
&gt;&gt;&nbsp; &nbsp; &nbsp;ha scritto:<br>
&gt;&gt;<br>
&gt;&gt;&nbsp; &nbsp; &nbsp;=EF=BB=BF<br>
&gt;&gt;&nbsp; &nbsp; &nbsp;Hi all,<br>
&gt;&gt;<br>
&gt;&gt;&nbsp; &nbsp; &nbsp;I made simple test programs which used ne10 and f=
ftw3f to compute<br>
&gt;&gt;&nbsp; &nbsp; &nbsp;complex 1K 32 bit float<br>
&gt;&gt;&nbsp; &nbsp; &nbsp;FFT with both libraries. Speedup of ne10 over ff=
tw3f was about<br>
&gt;&gt;&nbsp; &nbsp; &nbsp;2.65 with my ZYNQ-7020<br>
&gt;&gt;&nbsp; &nbsp; &nbsp;based SDR board.<br>
&gt;&gt;<br>
&gt;&gt;&nbsp; &nbsp; &nbsp;Not only is ne10 faster than fftw3f, but it's al=
so free.<br>
&gt;&gt;&nbsp; &nbsp; &nbsp;Commercial license for FFTW3 is<br>
&gt;&gt;&nbsp; &nbsp; &nbsp;$12 500. Though ne10 is limited to 32 bit floats=
, which is usually<br>
&gt;&gt;&nbsp; &nbsp; &nbsp;not a problem. ne10<br>
&gt;&gt;&nbsp; &nbsp; &nbsp;also has 16 bit and 32 bit fixed points routines=
 which FFTW3 does<br>
&gt;&gt;&nbsp; &nbsp; &nbsp;not have.<br>
&gt;&gt;<br>
&gt;&gt;&nbsp; &nbsp; &nbsp;BR,<br>
&gt;&gt;<br>
&gt;&gt;&nbsp; &nbsp; &nbsp;Janne Heikkinen<br>
&gt;&gt;<br>
&gt;&gt;&nbsp; &nbsp; &nbsp;On Sat, Dec 19, 2026 at 12:36=E2=80=AFPM Janne H=
eikkinen<br>
&gt;&gt;&nbsp; &nbsp; &nbsp;&lt;<a href=3D"mailto:janne.m.heikkinen@gmail.co=
m" target=3D"_blank">janne.m.heikkinen@gmail.com</a> &lt;mailto:<a href=3D"m=
ailto:janne.m.heikkinen@gmail.com" target=3D"_blank">janne.m.heikkinen@gmail=
.com</a>&gt;&gt;<br>
&gt;&gt;&nbsp; &nbsp; &nbsp;wrote:<br>
&gt;&gt;<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;Hi Giulio and others,<br>
&gt;&gt;<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;All those build failures look like=
 the CMake 4.x thing I had<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;reported day before ne10 was<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;removed:<br>
&gt;&gt;<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;<a href=3D"https://gitlab.com/buil=
droot.org/buildroot/-/work_items/202" rel=3D"noreferrer" target=3D"_blank">h=
ttps://gitlab.com/buildroot.org/buildroot/-/work_items/202</a><br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&lt;<a href=3D"https://gitlab.com/=
buildroot.org/buildroot/-/work_items/202" rel=3D"noreferrer" target=3D"_blan=
k">https://gitlab.com/buildroot.org/buildroot/-/work_items/202</a>&gt;<br>
&gt;&gt;<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;BR,<br>
&gt;&gt;<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;Janne Heikkinen<br>
&gt;&gt;<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;On Sat, Dec 19, 2026 at 12:07=E2=80=
=AFPM Giulio Benetti<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&lt;<a href=3D"mailto:giulio.benet=
ti@benettiengineering.com" target=3D"_blank">giulio.benetti@benettiengineeri=
ng.com</a><br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&lt;mailto:<a href=3D"mailto:giuli=
o.benetti@benettiengineering.com" target=3D"_blank">giulio.benetti@benettien=
gineering.com</a>&gt;&gt; wrote:<br>
&gt;&gt;<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;Hi Janne,<br>
&gt;&gt;<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;maybe I've missed so=
mething around, but I think you can<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;fix autobuilder<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;failures[1] and so p=
ackage could remain. The reason stated<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;in Bernd<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;patch[2] is:<br>
&gt;&gt;<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;This unmaintained pa=
ckage is removed based on Fiona's<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;analysis:<br>
&gt;&gt;<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;"Considering the las=
t upstream commit was 2018, last<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;upstream release<br>=

&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp; 2015, and it'=
s a library no other packages depend on,<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;I'm inclined to<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp; say: Just rem=
ove it instead of worrying about patches!"<br>
&gt;&gt;<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;It is unmantained an=
d so it produces those build<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;failures[1], so once=
<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;you fix them package=
 should be ok to stay.<br>
&gt;&gt;<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;[1]: <a href=3D"http=
s://autobuild.buildroot.net/index.php" rel=3D"noreferrer" target=3D"_blank">=
https://autobuild.buildroot.net/index.php</a>?<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;reason=3Dne10-%25 &l=
t;<a href=3D"https://autobuild.buildroot.net/" rel=3D"noreferrer" target=3D"=
_blank">https://autobuild.buildroot.net/</a><br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;index.php?reason=3Dn=
e10-%25&gt;<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;[2]:<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;<a href=3D"https://l=
ore.kernel.org/buildroot/20261213104547.71141-1-" rel=3D"noreferrer" target=3D=
"_blank">https://lore.kernel.org/buildroot/20261213104547.71141-1-</a><br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;<a href=3D"http://be=
rnd@kuhls.net/" rel=3D"noreferrer" target=3D"_blank">bernd@kuhls.net/</a> &l=
t;<a href=3D"https://lore.kernel.org/" rel=3D"noreferrer" target=3D"_blank">=
https://lore.kernel.org/</a><br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;buildroot/<a href=3D=
"http://20261213104547.71141-1-bernd@kuhls.net/" rel=3D"noreferrer" target=3D=
"_blank">20261213104547.71141-1-bernd@kuhls.net/</a>&gt;<br>
&gt;&gt;<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;Best regards<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;Giulio Benetti<br>
&gt;&gt;<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;On 12/19/26 8:46 AM,=
 Janne Heikkinen wrote:<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&gt; Hi,<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&gt;<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&gt; I'm forwarding t=
his to you three because you were<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;involved in mailing<=
br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&gt; list discussion=
<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&gt; about this.<br>=

&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&gt;<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&gt; BR,<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&gt;<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&gt; Janne Heikkinen=
<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&gt;<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&gt; ---------- Forw=
arded message ---------<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&gt; From: *Janne He=
ikkinen* &lt;<a href=3D"mailto:janne.m.heikkinen@gmail.com" target=3D"_blank=
">janne.m.heikkinen@gmail.com</a><br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&lt;mailto:<a href=3D=
"mailto:janne.m.heikkinen@gmail.com" target=3D"_blank">janne.m.heikkinen@gma=
il.com</a>&gt;<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&gt; &lt;mailto:<a h=
ref=3D"mailto:janne.m.heikkinen@gmail.com" target=3D"_blank">janne.m.heikkin=
en@gmail.com</a><br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&lt;mailto:<a href=3D=
"mailto:janne.m.heikkinen@gmail.com" target=3D"_blank">janne.m.heikkinen@gma=
il.com</a>&gt;&gt;&gt;<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&gt; Date: Fri, Dec 1=
8, 2026 at 5:38=E2=80=AFPM<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&gt; Subject: Removi=
ng ne10 from Buildroot<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&gt; To: &lt;<a href=
=3D"mailto:buildroot@buildroot.org" target=3D"_blank">buildroot@buildroot.or=
g</a><br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&lt;mailto:<a href=3D=
"mailto:buildroot@buildroot.org" target=3D"_blank">buildroot@buildroot.org</=
a>&gt;<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&lt;mailto:<a href=3D=
"mailto:buildroot@buildroot.org" target=3D"_blank">buildroot@buildroot.org</=
a><br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&lt;mailto:<a href=3D=
"mailto:buildroot@buildroot.org" target=3D"_blank">buildroot@buildroot.org</=
a>&gt;&gt;&gt;<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&gt; Cc: &lt;<a href=
=3D"mailto:thomas.petazzoni@bootlin.com" target=3D"_blank">thomas.petazzoni@=
bootlin.com</a><br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&lt;mailto:<a href=3D=
"mailto:thomas.petazzoni@bootlin.com" target=3D"_blank">thomas.petazzoni@boo=
tlin.com</a>&gt;<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&gt; &lt;mailto:<a h=
ref=3D"mailto:thomas.petazzoni@bootlin.com" target=3D"_blank">thomas.petazzo=
ni@bootlin.com</a><br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&lt;mailto:<a href=3D=
"mailto:thomas.petazzoni@bootlin.com" target=3D"_blank">thomas.petazzoni@boo=
tlin.com</a>&gt;&gt;&gt;, &lt;<a href=3D"mailto:bernd@kuhls.net" target=3D"_=
blank">bernd@kuhls.net</a><br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&lt;mailto:<a href=3D=
"mailto:bernd@kuhls.net" target=3D"_blank">bernd@kuhls.net</a>&gt;<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&gt; &lt;mailto:<a h=
ref=3D"mailto:bernd@kuhls.net" target=3D"_blank">bernd@kuhls.net</a> &lt;mai=
lto:<a href=3D"mailto:bernd@kuhls.net" target=3D"_blank">bernd@kuhls.net</a>=
&gt;&gt;&gt;<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&gt;<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&gt;<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&gt; Hi,<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&gt;<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&gt; To me it looks l=
ike removing ne10 might have been a mistake.<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&gt;<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&gt; <a href=3D"http=
s://gitlab.com/buildroot.org/buildroot/-/" rel=3D"noreferrer" target=3D"_bla=
nk">https://gitlab.com/buildroot.org/buildroot/-/</a><br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;work_items/203 &lt;<=
a href=3D"https://gitlab.com/buildroot.org/" rel=3D"noreferrer" target=3D"_b=
lank">https://gitlab.com/buildroot.org/</a><br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;buildroot/-/work_ite=
ms/203&gt; &lt;https://<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&gt; <a href=3D"http=
://gitlab.com/buildroot.org/buildroot/-/work_items/203" rel=3D"noreferrer" t=
arget=3D"_blank">gitlab.com/buildroot.org/buildroot/-/work_items/203</a><br>=

&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&lt;<a href=3D"http:=
//gitlab.com/buildroot.org/buildroot/-/work_items/203" rel=3D"noreferrer" ta=
rget=3D"_blank">http://gitlab.com/buildroot.org/buildroot/-/work_items/203</=
a>&gt;&gt;<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&gt;<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&gt; If it contains h=
and optimized routines which work, it<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;doesn't really<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&gt; need any mainte=
nance<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&gt; to be useful.<b=
r>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&gt;<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&gt; BR,<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&gt;<br>
&gt;&gt;&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&gt; Janne Heikkinen=
<br>
&gt;&gt;<br>
<br>
</blockquote></div>
</div></blockquote></div></div></blockquote></div>
</blockquote></div>
</div></blockquote></div></div></blockquote></div></body></html>=

--Apple-Mail-2B5D94AE-256B-4004-A957-C5E73F8D1587--

--===============0430583071023154314==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

--===============0430583071023154314==--
