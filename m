Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CF15606A31A
	for <buildroot@archiver.kernel.org>; Sun, 20 Dec 2026 16:39:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=foCPlZFH;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=gpbSiAWD
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D57E460623;
	Sun, 20 Dec 2026 16:39:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IcCTIhocHXLF; Sun, 20 Dec 2026 16:39:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6F43560624
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797784762;
	b=rsfmFW95yZX+nPHeeX1OECXwjzdoUGwgP/m5mZNxHeIE4MiHg67QQaZau2aw9K2I32Mj
	 A1tr1hOUPiOH0/tfab1uDCVxDij458CMTWwzsEOMyjq/Oll6hzE9JsEduL/s/CbrUKuWR
	 v2WFgoURVbWKDhd3cj1qBXfeHDaDfFITAqGL+5uc+dhFCm3Fg2sch88YDtr+nP6++inpE
	 gKDyMIFD5kPpk7sn0vS+Ucn9qYQkvuYCt6VrvZ52YniV2yk/eBlL2Ix78no9tnErh5anp
	 rngGkFmHgI5F66toAiF2CTQ94lN+yTAXDsBmKrTXkbkXPj7sDCDcKzSHgk5vlOkNywQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797784762;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:Mime-Version:Date:Message-Id:References:
	 In-Reply-To:To:X-Mailer:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:Errors-To:Sender;
	bh=8jHJ/L1Y+bE8z7JNgvn4KMurPWv0fDylGtw/L3Crk/4=;
	b=QArIU3Wi9JtBjB67j7mXhLTJ/NAJubnPDbP8z03gXRY1+H69/0TEFBv1TTQFJRaBD3v7
	 MGAKkMynIFLQTr9v56K1jiyC6vlgScbkoN3eEMfnvNSM6PFmQ4lMXR8BMYK/teM9S3z7U
	 73sDM1OIAtr7y9qNdDfFRBhJieV5xlRuaQ9gXRqQlQHQVve0W3v0mFk5Nh4Bo1w6VZdfg
	 vqY/QSC0r+sj65GIcw9n4GUL6frUu5Mrl9TagMVmzV2lJ7g/+qPmpEzIQpzeooPXFxChA
	 CCe4Qkx22P5ovKeguVDXoLqSkmQN/vwlvXTW1jTCzvznJok4/MDw1teGLuOLVeIZdAg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=gpbSiAWD;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797784762;
	bh=8jHJ/L1Y+bE8z7JNgvn4KMurPWv0fDylGtw/L3Crk/4=;
	h=From:Date:References:In-Reply-To:To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=foCPlZFHgTxPRtCpyJll0L/u0o7YT2R+5pBYBLP29mr8nngk6I/VsxqUfQyJXSPk1
	 S6xOdftskUZ2gq1Nw9p6p/yAsGlnIRF4ERiNzD9FsVKwy4tKJADr6nb1Ml6BBUsFlr
	 DONAl3TtwckW045fw+yyFgKZLB2UkNM7QKSkxhuGusuk4lsN2onXtVu/Z1Y8EnldxA
	 29JELZn9HGjdEVtTZQB6Y/PMrNNjSXI3eYKwBdNnQq1qlnUjN6kXpVf+FkdkZFr5l5
	 +8T9DHn9E0tDOEMfYxKUn5mdoV51UPKNdCCkv+Noi7tYHFOpEGvpZGPnNJFbzfIP7P
	 OihDiaZmaIwAA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6F43560624;
	Sun, 20 Dec 2026 16:39:22 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 29DBD36A
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 16:39:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 1C31B60628
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 16:39:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PQd1dduDV5Fd for <buildroot@buildroot.org>;
 Sun, 20 Dec 2026 16:39:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2FCF660623
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.101;
 helo=smtpcmd10101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=gpbSiAWD
Received: from smtpcmd10101.aruba.it (smtpcmd10101.aruba.it [62.149.156.101])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2FCF660623
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 16:39:16 +0000 (UTC)
Received: from smtpclient.apple ([78.209.51.177]) by Aruba SMTP with ESMTPSA
 id fJwHx2yWEW41bfJwHxHdLM; Sun, 20 Dec 2026 17:39:14 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797784754; bh=I1lifIOz4KI6uxEl0VDIOZSYcggxjoP7/Y8XSWtSC5Y=;
 h=Content-Type:From:Mime-Version:Subject:Date:To;
 b=gpbSiAWDg+ROd+2xRWaPrESZhEUs3m9PF+59eW88f4PqN9OJxXgkStEQJSoZe+VQa
 vSkbWpI8QBc3+dYKGoW5yG1MnTBiLwbCSA7CTUiOwGzk7E/esxZG9tabiHe7uk6v5V
 NGR8LLLtylwybAlBIZurYEYvZmUPNGa11RhUfmxX1wcAVZo9JcLD6xK2qI5+QFEpAc
 p8JuBadA5Q3yrbvqB5KUkUXVBv6zYIxb30bpzma1drtsgX17Ar/tqCJPO3V8MMgNaO
 GByKZuuVICDHYlgoj2HEVqJBFNsVJnwK07R7A/7WCQyx+IRTt1n3cdaBelC88T2fqV
 B88D4C2Koqc1w==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (1.0)
Date: Sun, 20 Dec 2026 17:39:12 +0100
Message-Id: <71DC9DC5-6221-4855-8186-E35104EE71F3@benettiengineering.com>
References: <CAMEJZcEMMMadGgf0Zs0BXDVcqosqZzEz+9WPQA5ociZMxnjRCg@mail.gmail.com>
In-Reply-To: <CAMEJZcEMMMadGgf0Zs0BXDVcqosqZzEz+9WPQA5ociZMxnjRCg@mail.gmail.com>
To: Janne Heikkinen <janne.m.heikkinen@gmail.com>
X-Mailer: iPhone Mail (24C69)
X-CMAE-Envelope: MS4xfB2r1mcSJLKfO0mPhKBecED35gKQNyNoYhryY5Mq6FO8wUmrd3FfCWd/vzyOjLGROVmSp48OEfafNcDvEz0TerQNJ/28zBYQQc57ttBdzH8cO9sLZQdv
 MHF67GNqS4IER4UlIkzQrD954ekZzK66ESPaFTF9Op+X7FMKMQfaCkN++87Z51gqotyLNLvmyMinTpiwWyKuFpNlgEaDn2waLpTUkRnpOoK4FW99F77MOZE9
 0LXk6rrmUeGBcp4C4gVe+THaN3lrDx/Y81w89Ti8PzmbTqvIjD2KSOA43EP5HRBz+JrzlDqpnNEwmWiO4qOWAThH3XLEoOfyCT6h9Z2vVvyuoMX70R/G1T4e
 Maggy2bH4/tL6IRenOQMgKQ2M27BgIfObzHFrvZei3PVccl1kTI+R7XUaWsYKJSFSYc9/NhpAW0hFNPEcmsyTiBiBtrTX/X8de3TYjBW8zY4qOOJt2xTEtvO
 QByV08dxWT6VSTP+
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
Content-Type: multipart/mixed; boundary="===============2635086011821230965=="
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-1.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,MIME_HTML_MOSTLY,
	MIME_QP_LONG_LINE,MPART_ALT_DIFF,SPF_HELO_NONE,SPF_PASS,
	UNWANTED_DEVICE_2,URI_HEX autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--===============2635086011821230965==
Content-Type: multipart/alternative; boundary=Apple-Mail-69EFF785-CDE5-41FF-88C0-85F583F8D6C1
Content-Transfer-Encoding: 7bit


--Apple-Mail-69EFF785-CDE5-41FF-88C0-85F583F8D6C1
Content-Type: text/html;
	charset=utf-8
Content-Transfer-Encoding: quoted-printable

<html class=3D"apple-mail-supports-explicit-dark-mode"><head><meta http-equi=
v=3D"content-type" content=3D"text/html; charset=3Dutf-8"></head><body dir=3D=
"auto">Because it misses some BR2_ dependencies you have to provide with a f=
ile passed using -c flag to pkg-test<div><br id=3D"lineBreakAtBeginningOfSig=
nature"><div dir=3D"ltr">Giulio Benetti</div><div dir=3D"ltr"><br><blockquot=
e type=3D"cite">Il giorno 20 dic 2026, alle ore 17:34, Janne Heikkinen &lt;j=
anne.m.heikkinen@gmail.com&gt; ha scritto:<br><br></blockquote></div><blockq=
uote type=3D"cite"><div dir=3D"ltr">=EF=BB=BF<div dir=3D"ltr"><div><div>Ok, I=
 just did that and found issue in main CMakeLists.txt which prevented build o=
n<br></div>aarch64 and after fixing it I got:<br><br>root@jamse-laptop:/home=
/jamse/tezuka_fw-jamse101/buildroot# utils/test-pkg -p ne10 -a<br>&nbsp; &nb=
sp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &n=
bsp; &nbsp; &nbsp;arm-aarch64 [ 1/32]: OK<br>&nbsp; &nbsp; &nbsp; &nbsp; &nb=
sp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;bootlin-aarch64-glibc [ 2/32]: OK<br>&=
nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;bootlin-aarch64-glibc-=
old [ 3/32]: OK<br>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;bo=
otlin-arcle-hs38-uclibc [ 4/32]: SKIPPED<br>&nbsp; &nbsp; &nbsp; &nbsp; &nbs=
p; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; bootlin-armv5-uclibc [ 5/32]: SKIPPED<=
br>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nb=
sp;bootlin-armv7-glibc [ 6/32]: SKIPPED<br>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp=
; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;bootlin-armv7m-uclibc [ 7/32]: SKIPPED<b=
r>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbs=
p; bootlin-armv7-musl [ 8/32]: SKIPPED<br><br></div>I haven't used this tool=
 ever before and I don't understand why it skips eg.&nbsp;<br>&nbsp;bootlin-=
armv7-glibc which is my normal real hardware build target.</div><br><div cla=
ss=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_att=
r">On Sun, Dec 20, 2026 at 5:38=E2=80=AFPM Giulio Benetti &lt;<a href=3D"mai=
lto:giulio.benetti@benettiengineering.com">giulio.benetti@benettiengineering=
.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"marg=
in:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex=
"><div dir=3D"auto">OFC pointing to your repo<div><br id=3D"m_72810943612425=
48418lineBreakAtBeginningOfSignature"><div dir=3D"ltr">Giulio Benetti</div><=
div dir=3D"ltr"><br><blockquote type=3D"cite">Il giorno 20 dic 2026, alle or=
e 16:37, Giulio Benetti &lt;<a href=3D"mailto:giulio.benetti@benettiengineer=
ing.com" target=3D"_blank">giulio.benetti@benettiengineering.com</a>&gt; ha s=
critto:<br><br></blockquote></div><blockquote type=3D"cite"><div dir=3D"ltr"=
>=EF=BB=BFHave you tried to give a go with:<div>utils/docker-run</div><div>a=
nd inside there start:</div><div>util/test-pkg -p ne10 -a</div><div>?</div><=
div><br></div><div>That tests many tool chains and archs&nbsp;</div><div><br=
 id=3D"m_7281094361242548418lineBreakAtBeginningOfSignature"><div dir=3D"ltr=
">Giulio Benetti</div><div dir=3D"ltr"><br><blockquote type=3D"cite">Il gior=
no 20 dic 2026, alle ore 16:19, Janne Heikkinen &lt;<a href=3D"mailto:janne.=
m.heikkinen@gmail.com" target=3D"_blank">janne.m.heikkinen@gmail.com</a>&gt;=
 ha scritto:<br><br></blockquote></div><blockquote type=3D"cite"><div dir=3D=
"ltr">=EF=BB=BF<div dir=3D"ltr">"Next thing would be to properly sort out th=
ose test related CMake files so that all unit<div>tests could be built autom=
atically."<br><br></div><div>Ok, I had missed "-DNE10_BUILD_UNIT_TEST=3DOFF"=
 in <a href=3D"http://ne10.mk" target=3D"_blank">ne10.mk</a> and this seemed=
 to<br></div><div>override it in all directories. After changing that to "ON=
" there is actually only one problem<br></div><div>in the actual test C sour=
ce code, there's missing "extern" in one header file which results<br></div>=
<div>in double definition.</div></div><br><div class=3D"gmail_quote"><div di=
r=3D"ltr" class=3D"gmail_attr">On Sun, Dec 20, 2026 at 5:01=E2=80=AFPM Janne=
 Heikkinen &lt;<a href=3D"mailto:janne.m.heikkinen@gmail.com" target=3D"_bla=
nk">janne.m.heikkinen@gmail.com</a>&gt; wrote:<br></div><blockquote class=3D=
"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(20=
4,204,204);padding-left:1ex"><div dir=3D"ltr"><div><div>Hi all,<br><br>Well,=
 I did some practice and this is what I came up with:</div><div><br><a href=3D=
"https://github.com/jamse101/Ne10" target=3D"_blank">https://github.com/jams=
e101/Ne10</a><br><br></div><div>With these changes I was able to run my own s=
mall test program and also all of the unit&nbsp;<br>tests included in ne10. A=
ll of the FFT related tests run fine but in few other tests there<br></div><=
div>were failures which looked to me like they could be just results of accu=
mulated rounding</div><div>errors.<br><br></div><div>Problem with the unit t=
ests was that I had to made small temporary ad hoc patches and<br></div><div=
>modify the code in the middle of the building to get all those tests built.=
 Reason for this<br></div><div>was that old CMake code related to these unit=
s tests behaved very differently to what&nbsp;<br>I'm used to with newer CMa=
ke versions.</div><div><br></div><div>I attached my new ne10 package files.<=
br><br></div><div>So, is this "quality level" good enough for Buildroot to i=
nclude my new ne10 package?<br></div><div>If it's ok, then I'll make the fin=
al patch during next week :)</div><div><br></div><div>Next thing would be to=
 properly sort out those test related CMake files so that all unit<br></div>=
<div>tests could be built automatically.</div><div><br></div>BR,<br><br></di=
v>Janne Heikkinen</div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=
=3D"gmail_attr">On Sun, Dec 20, 2026 at 12:11=E2=80=AFAM Giulio Benetti &lt;=
<a href=3D"mailto:giulio.benetti@benettiengineering.com" target=3D"_blank">g=
iulio.benetti@benettiengineering.com</a>&gt; wrote:<br></div><blockquote cla=
ss=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid r=
gb(204,204,204);padding-left:1ex"><div dir=3D"auto">Hi Janne,<div><br></div>=
<div>just to clarify, one thing I=E2=80=99ve missed below is that:</div><div=
>after forking into your personal space you redirect Buildroot package ne10 U=
RL to it and you maintain it, hence you add yourself to Buildroot DEVELOPERS=
 file as ne10 maintainer.</div><div><br></div><div>If that works for you sim=
ply send a patch for it if you find that ne10 project is dead.</div><div><br=
></div><div>Best regards<br id=3D"m_7281094361242548418m_-793335759953543149=
5m_-4908448788232585501lineBreakAtBeginningOfSignature"><div dir=3D"ltr">Giu=
lio Benetti</div><div dir=3D"ltr"><br><blockquote type=3D"cite">Il giorno 19=
 dic 2026, alle ore 19:47, Janne Heikkinen &lt;<a href=3D"mailto:janne.m.hei=
kkinen@gmail.com" target=3D"_blank">janne.m.heikkinen@gmail.com</a>&gt; ha s=
critto:<br><br></blockquote></div><blockquote type=3D"cite"><div dir=3D"ltr"=
>=EF=BB=BF<div dir=3D"ltr"><div>Hi all,</div><div><br></div><div>Yes, forkin=
g is of course one possibility.<br><br></div><div>BTW. I just noticed today t=
hat ARM has added Ne10 derivative FFT routines into<br></div><div>CMSIS-DSP w=
hich I've used with Cortex-M controllers earlier:<br><br><a href=3D"https://=
github.com/ARM-software/CMSIS-DSP/tree/main/Ne10" target=3D"_blank">https://=
github.com/ARM-software/CMSIS-DSP/tree/main/Ne10</a></div><div><br></div><di=
v>But it does not seem to be compatible with ne10-1.2.1.<br><br></div><div>T=
his bug I mentioned earlier:<br><br><a href=3D"https://github.com/projectNe1=
0/Ne10/issues/194" target=3D"_blank">https://github.com/projectNe10/Ne10/iss=
ues/194</a><br><br></div><div>Well, people who use this library know their h=
ardware, so checking support for NEON&nbsp;<br>from /proc/cpuinfo does not e=
ven make much sense.</div><div><br></div><div>BR,<br><br></div><div>Janne He=
ikkinen</div></div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"=
gmail_attr">On Sat, Dec 19, 2026 at 5:08=E2=80=AFPM Giulio Benetti &lt;<a hr=
ef=3D"mailto:giulio.benetti@benettiengineering.com" target=3D"_blank">giulio=
.benetti@benettiengineering.com</a>&gt; wrote:<br></div><blockquote class=3D=
"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(20=
4,204,204);padding-left:1ex">Hi Janne,<br>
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
</div></blockquote></div></div></blockquote></div></div></blockquote></div>
</div></blockquote></div></body></html>=

--Apple-Mail-69EFF785-CDE5-41FF-88C0-85F583F8D6C1--

--===============2635086011821230965==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

--===============2635086011821230965==--
