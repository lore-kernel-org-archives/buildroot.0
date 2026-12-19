Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E0D8606A32F
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 14:23:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=iv+xlNrt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=OKZ/8L09
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 95C8260663;
	Sat, 19 Dec 2026 14:23:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FKdUxc17bIvO; Sat, 19 Dec 2026 14:23:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org ACBB460652
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797690200;
	b=HOhvvLyRbMDqqLrrd20KBSS4fvX+j8skzVt8S+uil8E/bPD3xIAYfesrtaoZ0uPTxa96
	 X2PS7n2peKMAfR8em5xRq/f0LV/b76si7DIriGZ0rYQeORMfkNj4nfEWTY/GCIYV6OA84
	 xwhHylsh3hcns2n+pWrOpCyVGh+l6yK+NNJbWf3kudArf6IrtVBR9271XXIJSeTopBLln
	 izgD/LmHI614LgmEumyq8PetUx4PcLCkpTz2SRmupjEDp/UM2uOQQuGJGod30O09+r3IZ
	 DtXwhekuQ06DK3SC8d3wX8GKOnZ0jwtAVIV1Lnh/+XU7OQYtJbDgoeka4m07C7eMl3g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797690200;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:Mime-Version:Date:Message-Id:References:
	 In-Reply-To:To:X-Mailer:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:Content-Type:Errors-To:Sender;
	bh=FR0yk/YF8/ta5pttzlbZW0E85SIUDnHYEE7UpMDFw3M=;
	b=LhxkqJwP9T9rpGxwn7sFfMTBkncWcJyMxys9wvMsUs06VU+dH7Awfz78eYuOcCsD/SEL
	 rbxUyr8OaSQcKaZh9qyjgWLfj8ACc8WarnS94FfuzXSZSwbN11z+vlMGgW1uuAgYh5yOS
	 PmWwqKEqCSyA6Fu/js/dxAz+B3ojdFuyOmqRkxP7/TbbhhuT1Wen3I8Rakanx+8Z1GN2H
	 VkTEuqXVkwlWwm6jtzQ15drJeT5tgnGFGNEomvLhcdOrq9V1prHnN6CZo0sqMxGK1kPgp
	 Q7/brDva2iaWsjl/uK6gycFlmoSisqQylfsBbTp++yMQ3kQmlWLkDiF5x8UGRVddzGg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797690200;
	bh=FR0yk/YF8/ta5pttzlbZW0E85SIUDnHYEE7UpMDFw3M=;
	h=From:Date:References:In-Reply-To:To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=iv+xlNrtAGpN60HNx4wpmcbtMVVBsTm65I6ebLNyF96WvwRr5iRUZI1Z0twz4aYJf
	 NoPbYtoQdadGSeF7QbAczEtnVF19zuTcwJwgBBuIHsqHTXKwUhnD8MPiGxZr4jL/WS
	 olyRaQEvhcGrlu/b+YVpHPZ0YKRq9wTRN4OKoD/5CfoYpkD4lCU2xF05Xaql1hNJ8/
	 PP4zU5QfeBEKMThSjHexPlPXmOKNb2hf1K0XIaKQHPw2Few1QLX+nd0zfBpMw9qBui
	 mfUCg7gFnMHZhLRKWC5DLz1tFMxiwMRa/1Q9WslDTuMA76gbs1ZXyyUoPIFLULlUfD
	 iSxrj2dfU8SsQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id ACBB460652;
	Sat, 19 Dec 2026 14:23:20 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 49776E4E
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 14:23:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 3B4A740C74
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 14:23:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jSAYuKpD3UjQ for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 14:23:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 70F6A40B44
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.102
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.102;
 helo=smtpcmd02102.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=OKZ/8L09
Received: from smtpcmd02102.aruba.it (smtpcmd02102.aruba.it [62.149.158.102])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 70F6A40B44
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 14:23:13 +0000 (UTC)
Received: from smtpclient.apple ([80.183.149.96]) by Aruba SMTP with ESMTPSA
 id evL4xxGdH7fl5evL4xzYb2; Sat, 19 Dec 2026 15:23:11 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797690191; bh=zRQQ7gpmQ8mJflq/3aj0xmMvd3sswPKbqIAJ287lndw=;
 h=Content-Type:From:Mime-Version:Subject:Date:To;
 b=OKZ/8L095whs4q6m2zy9mKLxGDgkYKk73kfewotuAAKzuxSfUaNOjlRtymutbSUYU
 s5JvGoHYYnGUfqBBb9HHKDsxdk7E1j/FiDEQ4m8p4/WEl8Kd9GJQcsAuFlLLihokL8
 OSM+U5+vusFoXXgOzhpfwvGDbgHJS8T8qMZqTnHqLuJPwuuhmO0+KQx46pAcHhIS94
 0WkuhAiZV2Ea3e6WDLNuhbagSPRm/N3t0Qlmu0lvLzVPUSZop28FtHHeAWTq13J+op
 ZuCqsYEIbChTN4jZWEgq3KGicI70KTw3fqhtj3QUSK2Iv0qoXqqwM1GVDHBq2B4zkU
 QrTv2X+vGQclA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (1.0)
Date: Sat, 19 Dec 2026 15:23:10 +0100
Message-Id: <BED50414-DCA4-4B65-A3E1-DB4203C77A87@benettiengineering.com>
References: <CAMEJZcFoAqW4Ldwp0Z6s-r0utOcu=od4Oc1MhrST2VT2HYoPQQ@mail.gmail.com>
In-Reply-To: <CAMEJZcFoAqW4Ldwp0Z6s-r0utOcu=od4Oc1MhrST2VT2HYoPQQ@mail.gmail.com>
To: Janne Heikkinen <janne.m.heikkinen@gmail.com>
X-Mailer: iPhone Mail (24C69)
X-CMAE-Envelope: MS4xfLA+fHm/7WegK7yelE7Wu2c8rCyZQPvY4NLmZcBMdy2a6PxOj6dVtYXCW4NifwVEwInHEqZjvfZUy8YaBpLXTAAsRbI/pSI55cAJUExgwXVdFu5n4SEm
 l00o7xT/bFce6xQIlldxoNCurTSR74wSp3sFpQtOkh7MUTiK2wovZ1gbgBQnWrPUJhXh7cBy83Riy4TXt2aylBE2pHSs+Gd8GRmDeEBrzJIo6VD9Edwftqoo
 VUHfYj3K7Yvd9EjRCBpkeMiEzMZiD+5SpjuhQGRkMQX/wrZ1fzG3NMI3McDiHa4qFl8aV8TFP6WAEItuaZC78NkD7E5mICK+oyH5uY7Mv5VP4HI8noPN2gAH
 l2wVyhrB+SacybepvVbjvzVO9FH8Y1vk5uF+0yMb1T9wc9MA1O9bfbgrWG0g6tNi80gJ1US8CWYRW/fKidD6eeED1xvkDBGNl+zNRMnB88bPNwjVxed+gZgJ
 36l6yBbHATnT4+FV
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
Content-Type: multipart/mixed; boundary="===============5436487003652712163=="
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,MPART_ALT_DIFF,SPF_HELO_PASS,
	UNWANTED_DEVICE_2 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--===============5436487003652712163==
Content-Type: multipart/alternative; boundary=Apple-Mail-C9D968E2-171F-4E92-BD26-E6EEBA225199
Content-Transfer-Encoding: 7bit


--Apple-Mail-C9D968E2-171F-4E92-BD26-E6EEBA225199
Content-Type: text/html;
	charset=utf-8
Content-Transfer-Encoding: quoted-printable

<html class=3D"apple-mail-supports-explicit-dark-mode"><head><meta http-equi=
v=3D"content-type" content=3D"text/html; charset=3Dutf-8"></head><body dir=3D=
"auto"><div>Hi Janne,</div><div><br></div><div>+Cc all maintainers(I hope) a=
nd Buildroot ML too.</div><div><br></div>I add other 2 cents more: have you c=
onsidered to take over the ne10 project and maintain it?<div><br></div><div>=
That way maybe maintainers could consider to re-add package.</div><div>Just a=
n idea and this is what I see outside there.</div><div><br></div><div>Giulio=
 Benetti</div><div><div dir=3D"ltr"><br><blockquote type=3D"cite">Il giorno 1=
9 dic 2026, alle ore 14:58, Janne Heikkinen &lt;janne.m.heikkinen@gmail.com&=
gt; ha scritto:<br><br></blockquote></div><blockquote type=3D"cite"><div dir=
=3D"ltr">=EF=BB=BF<div dir=3D"ltr"><div><div>Hi all,<br><br></div><div>I mad=
e simple test programs which used ne10 and fftw3f to compute complex 1K 32 b=
it float&nbsp;<br>FFT with both libraries. Speedup of ne10 over fftw3f was a=
bout 2.65 with my ZYNQ-7020<br></div><div>based SDR board.<br><br></div><div=
>Not only is ne10 faster than fftw3f, but it's also free. Commercial license=
 for FFTW3 is<br></div><div>$12 500. Though ne10 is limited to 32 bit floats=
, which is usually not a problem. ne10</div><div>also has 16 bit and 32 bit f=
ixed points routines which FFTW3 does not have.</div><div><br></div>BR,<br><=
br></div>Janne Heikkinen</div><br><div class=3D"gmail_quote gmail_quote_cont=
ainer"><div dir=3D"ltr" class=3D"gmail_attr">On Sat, Dec 19, 2026 at 12:36=E2=
=80=AFPM Janne Heikkinen &lt;<a href=3D"mailto:janne.m.heikkinen@gmail.com">=
janne.m.heikkinen@gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gma=
il_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,20=
4,204);padding-left:1ex"><div dir=3D"ltr"><div><div>Hi Giulio and others,<br=
><br></div><div>All those build failures look like the CMake 4.x thing I had=
 reported day before ne10 was<br></div><div>removed:<br></div><div><br><a hr=
ef=3D"https://gitlab.com/buildroot.org/buildroot/-/work_items/202" target=3D=
"_blank">https://gitlab.com/buildroot.org/buildroot/-/work_items/202</a><br>=
<br></div>BR,<br><br></div>Janne Heikkinen</div><br><div class=3D"gmail_quot=
e"><div dir=3D"ltr" class=3D"gmail_attr">On Sat, Dec 19, 2026 at 12:07=E2=80=
=AFPM Giulio Benetti &lt;<a href=3D"mailto:giulio.benetti@benettiengineering=
.com" target=3D"_blank">giulio.benetti@benettiengineering.com</a>&gt; wrote:=
<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8e=
x;border-left:1px solid rgb(204,204,204);padding-left:1ex">Hi Janne,<br>
<br>
maybe I've missed something around, but I think you can fix autobuilder<br>
failures[1] and so package could remain. The reason stated in Bernd<br>
patch[2] is:<br>
<br>
This unmaintained package is removed based on Fiona's analysis:<br>
<br>
"Considering the last upstream commit was 2018, last upstream release<br>
&nbsp; 2015, and it's a library no other packages depend on, I'm inclined to=
<br>
&nbsp; say: Just remove it instead of worrying about patches!"<br>
<br>
It is unmantained and so it produces those build failures[1], so once<br>
you fix them package should be ok to stay.<br>
<br>
[1]: <a href=3D"https://autobuild.buildroot.net/index.php?reason=3Dne10-%25"=
 rel=3D"noreferrer" target=3D"_blank">https://autobuild.buildroot.net/index.=
php?reason=3Dne10-%25</a><br>
[2]: <br>
<a href=3D"https://lore.kernel.org/buildroot/20261213104547.71141-1-bernd@ku=
hls.net/" rel=3D"noreferrer" target=3D"_blank">https://lore.kernel.org/build=
root/20261213104547.71141-1-bernd@kuhls.net/</a><br>
<br>
Best regards<br>
Giulio Benetti<br>
<br>
On 12/19/26 8:46 AM, Janne Heikkinen wrote:<br>
&gt; Hi,<br>
&gt; <br>
&gt; I'm forwarding this to you three because you were involved in mailing <=
br>
&gt; list discussion<br>
&gt; about this.<br>
&gt; <br>
&gt; BR,<br>
&gt; <br>
&gt; Janne Heikkinen<br>
&gt; <br>
&gt; ---------- Forwarded message ---------<br>
&gt; From: *Janne Heikkinen* &lt;<a href=3D"mailto:janne.m.heikkinen@gmail.c=
om" target=3D"_blank">janne.m.heikkinen@gmail.com</a> <br>
&gt; &lt;mailto:<a href=3D"mailto:janne.m.heikkinen@gmail.com" target=3D"_bl=
ank">janne.m.heikkinen@gmail.com</a>&gt;&gt;<br>
&gt; Date: Fri, Dec 18, 2026 at 5:38=E2=80=AFPM<br>
&gt; Subject: Removing ne10 from Buildroot<br>
&gt; To: &lt;<a href=3D"mailto:buildroot@buildroot.org" target=3D"_blank">bu=
ildroot@buildroot.org</a> &lt;mailto:<a href=3D"mailto:buildroot@buildroot.o=
rg" target=3D"_blank">buildroot@buildroot.org</a>&gt;&gt;<br>
&gt; Cc: &lt;<a href=3D"mailto:thomas.petazzoni@bootlin.com" target=3D"_blan=
k">thomas.petazzoni@bootlin.com</a> <br>
&gt; &lt;mailto:<a href=3D"mailto:thomas.petazzoni@bootlin.com" target=3D"_b=
lank">thomas.petazzoni@bootlin.com</a>&gt;&gt;, &lt;<a href=3D"mailto:bernd@=
kuhls.net" target=3D"_blank">bernd@kuhls.net</a> <br>
&gt; &lt;mailto:<a href=3D"mailto:bernd@kuhls.net" target=3D"_blank">bernd@k=
uhls.net</a>&gt;&gt;<br>
&gt; <br>
&gt; <br>
&gt; Hi,<br>
&gt; <br>
&gt; To me it looks like removing ne10 might have been a mistake.<br>
&gt; <br>
&gt; <a href=3D"https://gitlab.com/buildroot.org/buildroot/-/work_items/203"=
 rel=3D"noreferrer" target=3D"_blank">https://gitlab.com/buildroot.org/build=
root/-/work_items/203</a> &lt;https:// <br>
&gt; <a href=3D"http://gitlab.com/buildroot.org/buildroot/-/work_items/203" r=
el=3D"noreferrer" target=3D"_blank">gitlab.com/buildroot.org/buildroot/-/wor=
k_items/203</a>&gt;<br>
&gt; <br>
&gt; If it contains hand optimized routines which work, it doesn't really <b=
r>
&gt; need any maintenance<br>
&gt; to be useful.<br>
&gt; <br>
&gt; BR,<br>
&gt; <br>
&gt; Janne Heikkinen<br>
<br>
</blockquote></div>
</blockquote></div>
</div></blockquote></div></body></html>=

--Apple-Mail-C9D968E2-171F-4E92-BD26-E6EEBA225199--

--===============5436487003652712163==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

--===============5436487003652712163==--
