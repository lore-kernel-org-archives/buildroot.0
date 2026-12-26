Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90FBB606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 14:32:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=WGGqNTX6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JZH9Kgjr
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 34B8F80CC2;
	Sat, 26 Dec 2026 14:32:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EoxuisN19EU8; Sat, 26 Dec 2026 14:32:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 4769280971
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798295530;
	b=Io1O43AFSH7KBVbaxxLsi2Occ1qgyA2ZPJ0pBwzVtQsbu9ZUr92fNaf8D9pGBDGUVJJY
	 UVmYRHLMbEx4Z8Ydhvxe2vbKTdMp8+6Qg7SDiFRmoeA9siZBfSirznMAvRHCUt1oMPem3
	 MDR4IxwbssufpPWg+JfKH/p98rYBBoUStBEdWTS4mqulzfY9gtIBPFntbj3oYTnCn7cEn
	 DNpYULonE8Jxau7rxr9LxV8P/V+etu3T4IDqaYjVokwhlsDj1Lzdlsr+w8/59VPOFu97z
	 Cpj0pE1CL+ultQdfRcPJ2oqiI2wSqb+cniPo9LNhqc0iH+9fFsbCMHcf8Fc4910fmqA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798295530;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:To:Cc:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Errors-To:Sender;
	bh=iQ2bca+ITCr/oKph/CN5eXLg6EU+mokLQOvfuupckBs=;
	b=Z/8wrEAqsRyE9GMHKxLvv5WMpHQR92Zpu/I/sdG7H0atBV0aA2ceXyS1esYrwjMHonVt
	 GoG8PESFBWmnid9lbHmYBmhTRhjR72jmPs+wTmcUOaTvFf4tGWlM6gxY6BcQTrvWeKfGT
	 WMCg3idbHRDC+atqojcM6NeHsiyI0EZXHn2E2rCyvBplkbexlKTXLlbiGK/flktfMwO/w
	 EvsUo1t5Yiz2k9ccD03ceSBKSFS47Z2nS0O0lYJ8xhI/iebtke462AiQfp6Q1meHziHgM
	 tFGWgDGtbtPHm3QKWcUKoTHppASiKno8LckA4GwtgJDQ6KVRyKlnDpQtF80yA/4dADw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798295530;
	bh=iQ2bca+ITCr/oKph/CN5eXLg6EU+mokLQOvfuupckBs=;
	h=References:In-Reply-To:From:Date:To:Cc:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WGGqNTX6WcaGq+DNP/gK1tydUBpTvups8spuInwTdR7yer1JXjGp+XWlp5WcIC67k
	 5VGzrp7HehLhYPZ2NhpFfU45f2QUA7AL/Ha6JQTZJeO6neqK7UOX6FUxcLqbEsEvlo
	 1m+9rd9dK+f55A92rI8gOmVz9HXBgykiPnEO18Xq6jCNhKeDcmc6V7glAMmx1rii49
	 YFZ47BQ6LWcboHOabPFTyTIb0SEwwiC9VRMmoCsCWMz8YwGXmWEGD1kSgxoWc3UOv/
	 i2ykrYlridxu9RMIiKm8oUX1FbLjqgVxCbxb9yF1Nkuyu66lTPfa2839eg0MAZ+1H3
	 7tFBdoB14Yp8Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4769280971;
	Sat, 26 Dec 2026 14:32:10 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 604591A6
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:32:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 524E640980
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:32:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vsAeHEvElr_d for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 14:32:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 2BA8E40961
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2607:f8b0:4864:20::22f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::22f; helo=mail-oi1-x22f.google.com;
 envelope-from=angelo.compagnucci@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=JZH9Kgjr
Received: from mail-oi1-x22f.google.com (mail-oi1-x22f.google.com
 [IPv6:2607:f8b0:4864:20::22f])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 2BA8E40961
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:32:06 +0000 (UTC)
Received: by mail-oi1-x22f.google.com with SMTP id
 5614622812f47-4b28d7c729fso2219092b6e.0
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 06:32:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798295526; x=1798900326; darn=buildroot.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=SfuXFVsAi+POyHCMo/gaO6Y1iLhhf4ei0mQ/D/gYP2E=;
 b=JZH9KgjrVQ2NVf3hsR68zCNxAPh4UyTnz8iG6HgRyC2kqKarssp5nShE/3aDGwLKm/
 1Dt4MZapALacGyY2uJvv8LKvijJFqHT9V3QMHtjm0Ac3KT3Ctsp2vErcJdYlR7xV+Rpl
 4Z+lNu1xZnMTrxOAm1tmM89LF6hVPNP3mi+B1P86rVceYesOsdRgXnirsQnd0gs5e+EX
 hPTiqmxBaDSL3L+Nr6zEQVVFLFQ7kFBV7oGh0bUDn3tu+ipzonso2O13ltHCODoyOW0u
 NPHvvoeDOyXEg0QgD8td1pe5W+5Ewo94+V3g5+VOJqqCsM9jYgqwDX5RX+I3hX9C1Ark
 cKYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798295526; x=1798900326;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=SfuXFVsAi+POyHCMo/gaO6Y1iLhhf4ei0mQ/D/gYP2E=;
 b=oS319HluF6LL7UBa9/uK2p4iRnL6xzg8QIjO+0QJDZtUvm4X2osNdNfXtirOQ7909w
 Qtzxqf9SBRqSkSPN54VMryb1ugJC30mMKDalpWaYwpIdGMOjBZjmAQKC1i4qHGPY0TVP
 SCEH6tNg35/MsO/9VkmFvdn/MhBxo4bQMBOjmX0f0gxjXjut5lkcWiG63dGrsvTLazqC
 6j9pbP/xGf0Smv/o1IczBFH4TH+MyghJLx7AMv872f2IkREu/lJzTJAmvWdM0OZR259+
 PAEglDc+MjfqapQ166QB+spS1matFEyC7kmRlYwkYZ8UhG9RXBSwdQtDb/iVxEMhYtNI
 mTlQ==
X-Gm-Message-State: AB4q+uGz4zvu1MH7pltZcZ3gVQ62aJmwMbzk825EgmU2FLEDwTGgRkwJ
 KkLN10HpMSigxvEEgph2I9De0TKN7BR0e+EvoyU2QP2zfc/KqF08gsceNlv71EX1JirduiSgemI
 Oao/ihKUyNp5lXIyGWeqBOf1g98dINb4=
X-Gm-Gg: AZFdTZcpr+PK5nM1fb4CUqc85FHsIuHKDESlL5KNrhOi6fx5yuhjtKUNMzsiRJ0kApA
 omavxQKv47zI7ZINGfyY5iGtgTHkcMYJA7dYyLa4+Jkf6uIh+/wJKKYhY/kKQcaqIHuV4Rro9Ep
 EmE+tSr8KFuEYiM0SwScdQbNBM03f/vQjwAyreURt6IB+q12n6m0rc9p869GsW61QehqqpBKpf6
 uG/wegVyotM3GuT6GnRiWHlQbhbQVULWhTYbds/PvcMedn9E/yQl42M2KyeutR6mRN3pCHzjYC7
 Ee7P3lO+GnaeINeqeguaTwfb65aLnzBxK+Sp0czkaxeDum+I4k9oPOOTUTXlkxDyg8ugRRZd8pq
 lLc4spq8lF612oumy2leme0u+urSoLHu9YHatEkBJbOMXbww4oX9E89gF
X-Received: by 2002:a05:6808:4fe3:b0:580:4e95:e93b with SMTP id
 5614622812f47-5899e5aede7mr13489179b6e.40.1798295525777; Sat, 26 Dec 2026
 06:32:05 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261102152258.1948796-1-angelo.compagnucci@gmail.com>
 <20261226113637.2904687-1-angelo.compagnucci@gmail.com>
 <20261226113637.2904687-3-angelo.compagnucci@gmail.com>
 <ay_GqFtLQczVcBDP@windsurf>
In-Reply-To: <ay_GqFtLQczVcBDP@windsurf>
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Date: Sat, 26 Dec 2026 15:31:53 +0100
X-Gm-Features: Aa3M54oCgC5S35CfO4MxSCfqkBblZOG5yKFSagOle6Zwotv-A_GI02pKsNe3pPU
Message-ID: <CA+TH9VnVoPQPDXn1keq_QBXCUNb-Yobs2jdkpf6AZyj+v7QcwA@mail.gmail.com>
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: buildroot <buildroot@buildroot.org>, Damien Le Moal <dlemoal@kernel.org>, 
 Kanak Shilledar <kanak.shilledar@axis.com>
Subject: Re: [Buildroot] [PATCH v3 3/3] configs/sipeed_lichee_rv_dock: set
 up Wi-Fi with wpa_cli
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============8625408209065553708=="
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8625408209065553708==
Content-Type: multipart/alternative; boundary="00000000000003e53306638a4eb8"

--00000000000003e53306638a4eb8
Content-Type: text/plain; charset="UTF-8"

Profile: http://it.linkedin.com/in/compagnucciangelo

Il sab 26 dic 2026, 14:54 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
ha scritto:

> On Sat, Dec 26, 2026 at 12:36:36PM +0100, Angelo Compagnucci wrote:
> > The Wi-Fi network had to be written by hand in wpa_supplicant.conf.
> >
> > Install wpa_cli and enable the control interface, so that the network
> > can be added and saved from the board. Update the readme accordingly.
> >
> > Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
>
> I have nothing against this change, however, what I'd like to see is
> consistency between defconfigs that use WiFi. I guess you've seen my
> reply to Jean-Paul Etienne patches? He was also adding WiFi support,
> with a number of additional scripts.
>
> I think it would be good to decide on one way to handle WiFi support
> in our defconfigs, ensure it is consistently used, and at least
> documented in our manual that this is the "one" way we want to handle
> WiFi in our defconfigs.
>
> Therefore, could you perhaps review our defconfigs that have WiFi
> support/wpa_supplicant enabled and see what it would take to have all
> of them converged to a single way of doing things?
>

I sent already in the past some patches to do it an uniform way that I was
thinking correct, but they have been rejected, so honestly I don't know
what it could be done.

I'll have a look at those patches btw.


> > -Edit board/sipeed/lichee_rv_dock/overlay/etc/wpa_supplicant.conf or
> > -/etc/wpa_supplicant.conf once connected to the board:
> > +Once connected to the board, add your network with wpa_cli:
> > +
> > +  # wpa_cli -i wlan0
> > +  > add_network
> > +  0
> > +  > set_network 0 ssid "YOURSSID"
> > +  > set_network 0 psk "YOURPASSWD"
> > +  > enable_network 0
> > +  > save_config
> > +  > quit
> >
> >  * Replace YOURSSID with your AP ssid
> >  * Replace YOURPASSWD with your AP password
> >
> > +The network is saved in /etc/wpa_supplicant.conf, and the board connects
> > +to it at every boot. To check the connection:
>
> One small annoyance with that is that it doesn't work with read-only
> root filesystem.
>

That's because you need to merge the etc overlayfs patch sitting on
patchwork, wink wink.



> Thomas
> --
> Thomas Petazzoni, co-owner and CEO, Bootlin
> Embedded Linux and Kernel engineering and training
> https://bootlin.com
>

--00000000000003e53306638a4eb8
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><div><br></div><div><br></div><div data-smartmail=3D=
"gmail_signature">Profile: <a href=3D"http://it.linkedin.com/in/compagnucci=
angelo" target=3D"_blank">http://it.linkedin.com/in/compagnucciangelo</a></=
div><br><div class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" c=
lass=3D"gmail_attr">Il sab 26 dic 2026, 14:54 Thomas Petazzoni &lt;<a href=
=3D"mailto:thomas.petazzoni@bootlin.com">thomas.petazzoni@bootlin.com</a>&g=
t; ha scritto:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0=
 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">On Sat, Dec 26, 2026=
 at 12:36:36PM +0100, Angelo Compagnucci wrote:<br>
&gt; The Wi-Fi network had to be written by hand in wpa_supplicant.conf.<br=
>
&gt; <br>
&gt; Install wpa_cli and enable the control interface, so that the network<=
br>
&gt; can be added and saved from the board. Update the readme accordingly.<=
br>
&gt; <br>
&gt; Signed-off-by: Angelo Compagnucci &lt;<a href=3D"mailto:angelo.compagn=
ucci@gmail.com" target=3D"_blank" rel=3D"noreferrer">angelo.compagnucci@gma=
il.com</a>&gt;<br>
<br>
I have nothing against this change, however, what I&#39;d like to see is<br=
>
consistency between defconfigs that use WiFi. I guess you&#39;ve seen my<br=
>
reply to Jean-Paul Etienne patches? He was also adding WiFi support,<br>
with a number of additional scripts.<br>
<br>
I think it would be good to decide on one way to handle WiFi support<br>
in our defconfigs, ensure it is consistently used, and at least<br>
documented in our manual that this is the &quot;one&quot; way we want to ha=
ndle<br>
WiFi in our defconfigs.<br>
<br>
Therefore, could you perhaps review our defconfigs that have WiFi<br>
support/wpa_supplicant enabled and see what it would take to have all<br>
of them converged to a single way of doing things?<br></blockquote></div></=
div><div dir=3D"auto"><br></div><div dir=3D"auto">I sent already in the pas=
t some patches to do it an uniform way that I was thinking correct, but the=
y have been rejected, so honestly I don&#39;t know what it could be done.</=
div><div dir=3D"auto"><br></div><div dir=3D"auto">I&#39;ll have a look at t=
hose patches btw.</div><div dir=3D"auto"><br></div><div dir=3D"auto"><div c=
lass=3D"gmail_quote gmail_quote_container"><blockquote class=3D"gmail_quote=
" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
&gt; -Edit board/sipeed/lichee_rv_dock/overlay/etc/wpa_supplicant.conf or<b=
r>
&gt; -/etc/wpa_supplicant.conf once connected to the board:<br>
&gt; +Once connected to the board, add your network with wpa_cli:<br>
&gt; +<br>
&gt; +=C2=A0 # wpa_cli -i wlan0<br>
&gt; +=C2=A0 &gt; add_network<br>
&gt; +=C2=A0 0<br>
&gt; +=C2=A0 &gt; set_network 0 ssid &quot;YOURSSID&quot;<br>
&gt; +=C2=A0 &gt; set_network 0 psk &quot;YOURPASSWD&quot;<br>
&gt; +=C2=A0 &gt; enable_network 0<br>
&gt; +=C2=A0 &gt; save_config<br>
&gt; +=C2=A0 &gt; quit<br>
&gt;=C2=A0 <br>
&gt;=C2=A0 * Replace YOURSSID with your AP ssid<br>
&gt;=C2=A0 * Replace YOURPASSWD with your AP password<br>
&gt;=C2=A0 <br>
&gt; +The network is saved in /etc/wpa_supplicant.conf, and the board conne=
cts<br>
&gt; +to it at every boot. To check the connection:<br>
<br>
One small annoyance with that is that it doesn&#39;t work with read-only<br=
>
root filesystem.<br></blockquote></div></div><div dir=3D"auto"><br></div><d=
iv dir=3D"auto">That&#39;s because you need to merge the etc overlayfs patc=
h sitting on patchwork, wink wink.</div><div dir=3D"auto"><br></div><div di=
r=3D"auto"><br></div><div dir=3D"auto"><div class=3D"gmail_quote gmail_quot=
e_container"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;b=
order-left:1px #ccc solid;padding-left:1ex">
<br>
Thomas<br>
-- <br>
Thomas Petazzoni, co-owner and CEO, Bootlin<br>
Embedded Linux and Kernel engineering and training<br>
<a href=3D"https://bootlin.com" rel=3D"noreferrer noreferrer" target=3D"_bl=
ank">https://bootlin.com</a><br>
</blockquote></div></div></div>

--00000000000003e53306638a4eb8--

--===============8625408209065553708==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

--===============8625408209065553708==--
