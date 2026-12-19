Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67CA3606A32F
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 22:11:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=kZuGnWhS;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=XxK4FaE5
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 78D6E60652;
	Sat, 19 Dec 2026 22:11:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RFSJ13DtE_7H; Sat, 19 Dec 2026 22:11:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 9D66F6063F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797718295;
	b=kCObFOqS3lB8STtOrTF5uYt9ZI4N5tv4ySgHmR10DfA22y5LxtIHhQ5BA7m9SrwIHsF9
	 aVY6tW3h5N9LMOylC33mTMb5wYVSxQ5bfs8MrpxX1Eci0ExPIMl0t/3WF31lGFuYecOCt
	 AG+MabGQesa0404EXYlPljGF5S2o53gcD6DAE4MH1Yf8f+PJm9vNoORUwAiwH4IqXIyAJ
	 eE1src86OdfpjCWSPvsVV+3Ch1geMlpbfPJMIylupCVnPlkIlccVUsIVcgCN1i29nqqvw
	 LDBmh0aHvuAgjjlbzEJHuDuIVJsuJGXx40XE0nHWyODFm6gEsStuT/y5+vorCsbUrXQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797718295;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:Mime-Version:Date:Message-Id:References:
	 In-Reply-To:To:X-Mailer:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:Errors-To:Sender;
	bh=VFidR7cpb9SDnvVvYflrlV0kCxaOd8hOby5vmatVmzI=;
	b=HdspR3fGlJ4otRYyEAl+kUa+d/vCwFoVKn8hestpN0/OqGA2bE3ecUWe24gbruKZiTtg
	 oKqIrSOTTnd5SMkmyNrqMv6kygvRRzghdHTDEau5ftuIbi+iyuaaUxXpkV0Y/j3GAiBPa
	 53pNpovGrVMWprWTEEPplN3qoTwk30vkvEItBX8nDaFJuOVhuVo19AolWr2mUlmd0ur6S
	 yu6NN7VJDk6MxFDlNPwVkSGqgOzalJshGfpua9s8g0pFX78OQFwo6HKeAAzi2TzC5hR4y
	 qNjWwT7i7/gvnJKgoglxW6XOdsTuBEKxfYheeVNo2v0C0mYi8D8TH6Ta9YBdBgdJydw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797718295;
	bh=VFidR7cpb9SDnvVvYflrlV0kCxaOd8hOby5vmatVmzI=;
	h=From:Date:References:In-Reply-To:To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=kZuGnWhSxkgjoloinfy7LpgJImibxpWx/1vTgAlqBI1mDYO+hluy66kMmzET/MUBK
	 QF94JcLfZQY7IVkj2zJhqTfLqS93AZyL9VRHOb/3bqGlVQ6rVPqz2O458zWlqAVrKJ
	 OWJSQxQFcM4Pv/YzcxtKBYvs0JXhfbJ9TmYJVEM9/jyBTWsWMXGGxXdxTe3J7jrWBL
	 E+jViDGYmUmBhMw3CBLTl6Z4AyDnqDQCLGezf3vVRQ/wtUo474sufAX0/zG5oQJl8x
	 AVQPntD3gXoPfubI2RY6lq8jA2Pt3fwMDG3fqQDikx4W8uts2gTknoDMpVGa6LaYt+
	 TvaiDENEpcAJA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 9D66F6063F;
	Sat, 19 Dec 2026 22:11:35 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 125661A6
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 22:11:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 03CF240B47
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 22:11:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9cXjzcDQK1jR for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 22:11:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2FDDC40B31
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=XxK4FaE5
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 2FDDC40B31
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 22:11:29 +0000 (UTC)
Received: from smtpclient.apple ([80.183.149.96]) by Aruba SMTP with ESMTPSA
 id f2eEx0oEc7fl5f2eFx0i1l; Sat, 19 Dec 2026 23:11:27 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797718287; bh=Ko5gtePOxgzo1eiekK3p+8VQzEVOIqqD6xDHyt2Tquk=;
 h=Content-Type:From:Mime-Version:Subject:Date:To;
 b=XxK4FaE5nPdGe7Pwy89bGg+eUbHHGTGQ4QSr8/i4xgoYid1NcQgNMYeAP91GBvOZs
 bgnFz0XFg8uaVqE+yOZY16BoZvY/WYneqaNppZ3yvMr3DYPNhREMtANtPDLj7dAnFw
 oqOnCwsbDq4nvp8TdbYxF2CSxhbQZXmxi/SSPwhvtjs60EJ0dKT5+qTXlXiqV2xrwL
 oXpmIFPuilo33ADzw7ufnCajB5liz1LGfrNBRaAiddhNP5TQ80oWvCjkoEvz9KuvU5
 nhfNGgbebp0gjo5F0sk2h8WMYVUCDSpFBP1I088cSYs5ndskXl5hQEv2BmaWGuYCXY
 bZgzctp7pzl9g==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (1.0)
Date: Sat, 19 Dec 2026 23:11:26 +0100
Message-Id: <6C31A901-952C-4BC4-870F-101D28686172@benettiengineering.com>
References: <CAMEJZcGXm=GUVKyKw=kSr6w+buS70htn373QKtKrXuxe=njt2A@mail.gmail.com>
In-Reply-To: <CAMEJZcGXm=GUVKyKw=kSr6w+buS70htn373QKtKrXuxe=njt2A@mail.gmail.com>
To: Janne Heikkinen <janne.m.heikkinen@gmail.com>
X-Mailer: iPhone Mail (24C69)
X-CMAE-Envelope: MS4xfF7/HrU97llRs9GPfoXQ8A0BLzcyd4hpf1/WGKviomZv/1E2RVPdsX+jBpfkXb+d1q/VgRlIPiUne0q+YVhXDRISWeJCKH1KalksTYwxp+A/5CiBfS4c
 McPLvSLYAg9ehfPXCs/zGAe+MMB2l8oEuroAcw+TgpNJG3th5Ha8A49CI6oDH+yvho+Vr6SIr+C+vUC2mXiyB/SwRXqy3cicP31he8WBzuHC7H5lUP5Seb1J
 YqQCVaN8ft3PJ06XMcFoqe20y9Cb1o4ndQUhczx+u86l+xW+0Al7lPfNdwjk0RaxKKCEJZoBi2aGCTYMVrCTp7rddGV4YH0t8RuhJ5g4oDjKtWViusrUvNGC
 p3PG2EJkqFumQyVlry+wZoqEeR1G2TQj111LmHI5EG4qZtaYpk+reC6S4CnXBD4V4VErGGMMqiXo2lc+vI2VmklWxsXKd5jW7JMhSPsgXtWBTZpefbjI5I5W
 JrnYMZgwhrbcqBK/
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
Content-Type: multipart/mixed; boundary="===============3140489056440030395=="
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-1.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,MIME_HTML_MOSTLY,
	MIME_QP_LONG_LINE,MPART_ALT_DIFF,SPF_HELO_PASS,UNWANTED_DEVICE_2,
	URI_HEX autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--===============3140489056440030395==
Content-Type: multipart/alternative; boundary=Apple-Mail-2231ABB6-B440-4BB3-8BF0-3313471AA8E5
Content-Transfer-Encoding: 7bit


--Apple-Mail-2231ABB6-B440-4BB3-8BF0-3313471AA8E5
Content-Type: text/html;
	charset=utf-8
Content-Transfer-Encoding: quoted-printable

<html class=3D"apple-mail-supports-explicit-dark-mode"><head><meta http-equi=
v=3D"content-type" content=3D"text/html; charset=3Dutf-8"></head><body dir=3D=
"auto">Hi Janne,<div><br></div><div>just to clarify, one thing I=E2=80=99ve m=
issed below is that:</div><div>after forking into your personal space you re=
direct Buildroot package ne10 URL to it and you maintain it, hence you add y=
ourself to Buildroot DEVELOPERS file as ne10 maintainer.</div><div><br></div=
><div>If that works for you simply send a patch for it if you find that ne10=
 project is dead.</div><div><br></div><div>Best regards<br id=3D"lineBreakAt=
BeginningOfSignature"><div dir=3D"ltr">Giulio Benetti</div><div dir=3D"ltr">=
<br><blockquote type=3D"cite">Il giorno 19 dic 2026, alle ore 19:47, Janne H=
eikkinen &lt;janne.m.heikkinen@gmail.com&gt; ha scritto:<br><br></blockquote=
></div><blockquote type=3D"cite"><div dir=3D"ltr">=EF=BB=BF<div dir=3D"ltr">=
<div>Hi all,</div><div><br></div><div>Yes, forking is of course one possibil=
ity.<br><br></div><div>BTW. I just noticed today that ARM has added Ne10 der=
ivative FFT routines into<br></div><div>CMSIS-DSP which I've used with Corte=
x-M controllers earlier:<br><br><a href=3D"https://github.com/ARM-software/C=
MSIS-DSP/tree/main/Ne10">https://github.com/ARM-software/CMSIS-DSP/tree/main=
/Ne10</a></div><div><br></div><div>But it does not seem to be compatible wit=
h ne10-1.2.1.<br><br></div><div>This bug I mentioned earlier:<br><br><a href=
=3D"https://github.com/projectNe10/Ne10/issues/194">https://github.com/proje=
ctNe10/Ne10/issues/194</a><br><br></div><div>Well, people who use this libra=
ry know their hardware, so checking support for NEON&nbsp;<br>from /proc/cpu=
info does not even make much sense.</div><div><br></div><div>BR,<br><br></di=
v><div>Janne Heikkinen</div></div><br><div class=3D"gmail_quote gmail_quote_=
container"><div dir=3D"ltr" class=3D"gmail_attr">On Sat, Dec 19, 2026 at 5:0=
8=E2=80=AFPM Giulio Benetti &lt;<a href=3D"mailto:giulio.benetti@benettiengi=
neering.com">giulio.benetti@benettiengineering.com</a>&gt; wrote:<br></div><=
blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-le=
ft:1px solid rgb(204,204,204);padding-left:1ex">Hi Janne,<br>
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
</div></blockquote></div></body></html>=

--Apple-Mail-2231ABB6-B440-4BB3-8BF0-3313471AA8E5--

--===============3140489056440030395==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

--===============3140489056440030395==--
