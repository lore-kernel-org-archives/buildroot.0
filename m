Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02DE9606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 21:20:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=GiD8462T
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0DCBA405DE;
	Sat, 26 Dec 2026 21:20:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BNYkKwVYsSZD; Sat, 26 Dec 2026 21:20:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org A591440462
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798320003;
	b=KM7pMRsuzWN9zYu2da6vkRTEc0arBMCv3MICrEnO89mxZ7+KnVq4RXpcD/qkFdCQNdhF
	 Wj+WI+sqpZIz4ZuY+CTBQM/Da/9P6m1ROwhVn3xxUCO79j372+tysCM1xqr0S5Xpd7tF0
	 Beo2vksdzUD3+Bj7dsS3OkdoVfmKVSoXDKfWLngkX6vNUfyJGjor+O+DB4PFwod5rcicR
	 UIQQ3wSrfsy+cBhJ1ouzFjM8sIcvnU8eyS170XXw/Vex44MnJHUcZognbVKv2QQzHrIsa
	 64VjMhnhE2HnQ036d8bTqkPKBix02S4GQZHXTVoWG12THNds3M063/bZktDtbIBvteg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798320003;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=U96Dc+u4wmrasjn6clDXjbolWtuX0ghTiPs/6/Ze/Cc=;
	b=Z6uErjVnHPI6gWBgpkWQMyM9O3yzei/4sBiepfEmqArSGxPiX6snpdaVyyjjxQlN7Vbo
	 oTiSCUsw/B7cmzJ9Axzfd2/IkbFPh9PTj8bdCcPvxmUNqksPTUpl9XmJpDqmqEd4+/8xo
	 XHfLu3oUkfZujxCDtcudm3a8zaGmSL78UB5AvyeTe/1hZsr9kn35xRSQo7kPtH6Klsd8q
	 bht0/XseCyDKP6E3wzlHrDx5UirR/XPw5IQIL7gbSnRX9/HESGu1UBRtXuRVlf4At7ehq
	 V7kvha0cSaOtJEFA37xviSRs4ZSZvSMpvgwTo6ZXp6/0+3H4ndNddS55cNRfhGieaVw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798320003;
	bh=U96Dc+u4wmrasjn6clDXjbolWtuX0ghTiPs/6/Ze/Cc=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=GiD8462TuXOIkqWtrq7h13XO6N11Vu5+O20rNJ3fQO6VYImTFCFO6fF+0JxnqRpR7
	 55EPUHKqlES8yfFJ/7Rcufh+KBYCftOZXs97pJ2TM70WLMLjGT5j07W5wfS1lRcS1z
	 Vtb9KMoyOpa+/cDYlAF1V2za8SmKP/mtTn59WgyhdEFMuisxZiyQYyW7v/s7Yh5d+A
	 D+2cr9qdc5RS3wjtaHBwu/dwpiYD46uUc91nS8DqLiyBNBqaV0mOYyEXMxmncJr0sg
	 wqsU5yJGimOWsMrWqeH3HdzBeWMmHVIp0GgMUlQN6GxHSR3HK4TOCGdBaTJdTv8xOX
	 lSfAEjb36AzJQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A591440462;
	Sat, 26 Dec 2026 21:20:03 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id C37E6266
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:20:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id A9D16605FA
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:20:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dtiBpK5znItL for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 21:20:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C5865605EB
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C5865605EB
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 21:19:59 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 18DD94E41AD5;
 Sat, 26 Dec 2026 21:19:58 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id D91DF608A6;
 Sat, 26 Dec 2026 21:19:57 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 438301155006C; Sat, 26 Dec 2026 22:19:57 +0100 (CET)
Date: Sat, 26 Dec 2026 22:19:56 +0100
To: Sergey Matyukevich <geomatsi@gmail.com>
Cc: buildroot@buildroot.org
Message-ID: <azAveT1z5hm2ar9_@windsurf>
References: <20261226150106.543819-1-geomatsi@gmail.com>
 <20261226150106.543819-3-geomatsi@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261226150106.543819-3-geomatsi@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 2/2] DEVELOPERS: update package list for
 Sergey Matyukevich
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Petazzoni via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 26, 2026 at 06:00:05PM +0300, Sergey Matyukevich wrote:
> I no longer work on WiFi stack and early ARM boot code.
> So drop those items from my watch list.
> 
> Signed-off-by: Sergey Matyukevich <geomatsi@gmail.com>

Applied to master, thanks!

Best regards,

Thomas Petazzoni
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
