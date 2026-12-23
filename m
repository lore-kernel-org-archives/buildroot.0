Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34719606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 12:40:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ceBF/NkB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0N7mis0W
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 009C580F07;
	Wed, 23 Dec 2026 12:40:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eZLkvNLNdAW5; Wed, 23 Dec 2026 12:40:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 188C780E31
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798029649;
	b=aY5nmrGisqdFFvL8ZM/PRZbkEqPDYXwokNxg7IYXb2R64/vU+DnHu/mk35MPh0GLeJxk
	 wG5zz0N/S33p/muFcxEa8nygnTjOStTtp9oeWLMQovU0i/i68HjDc6uZxwGTvQAtBHIlz
	 B4ILJQ+pmKaqaSqlD/gXC+TY/sv48stCFY8FhhghtApr84yVjl5rAgAVCcF8EPh2QXk3A
	 B4ltH5b+4S63vEhMOEA0gOsb6i/sO4KHSlTwFQqNu2Us1QTAgnPGIYhxDAJEW4k4ytkF0
	 p8RmJDqroxTuUJ4d2qtgvgQ+7xKOeicgMKE0N43fQE+uRaC8cp6tuXvOb9nBkb/5vgg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798029649;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=1J6dkVRLz1IqHAj97xaUOAyikN0xCYqamYO9rRaioSA=;
	b=dwR//+i234kG76lCO3Wrj9cFPxmbo/EB1xmz+iKl453t1DU6grKyRRsvzIahQtGfIncw
	 NowRmvEHuGlqG865+NuNrpi7GduRLg5kUyeIgQYwsbbM+4DK5TWXAwpMg1kheqScdMrZ9
	 AJEHk+SuTkVoh/gkb7e5/KzhdnSi31XW7fEbE95KTX/8QSM/V5gpheQFt7Q90zv7bR14C
	 E2476OD7OSVSsK0mSVhbvJUGfLxkqiWN4cb79KchEC61CQ2xFoJz8sbhKvYd0Nv8vefaA
	 yqxal5Kpu5WMnzEUisNSmrKQkBcyqOB43q56OjlBij9TNpxHHB/LuEZ3iXZeesXZB3w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0N7mis0W;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798029649;
	bh=1J6dkVRLz1IqHAj97xaUOAyikN0xCYqamYO9rRaioSA=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ceBF/NkBx2nvGo8hkcdAFu4uclFrFdd+qWk/XMCygNa4b+WQtL8LlnNOPG0G4BFni
	 XsIowVutRmiM0liG5DAta0BSvqBEYGFyBSopZpnfDmR0SwEIdL9/HCn6vqm8lRnlLe
	 XUyyiENEsCezn8KMMqlouHit4PWBEPX3ULznyqrHv+eP4nIBfbEw1x4JBaQn3476Q1
	 54slIgcjvQjhfgl7lqVo1T/aWeGVvL8orQGAU1xzdOWFosIuyMj8hliJTZY55cfttI
	 jQMAXaXglsfxEIXUgTpJYmVqo0XB9ob5Glr6dyRhdepiTCghwxykhXfqeybKn7vpAS
	 Z1LLShhuScj1w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 188C780E31;
	Wed, 23 Dec 2026 12:40:49 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 904A22A8
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 12:40:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 81B4680DBC
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 12:40:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id spbBzJoyad69 for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 12:40:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 49F4880E31
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::329"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::329; helo=mail-wm1-x329.google.com;
 envelope-from=pepe.schlehofer@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=0N7mis0W
Received: from mail-wm1-x329.google.com (mail-wm1-x329.google.com
 [IPv6:2a00:1450:4864:20::329])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 49F4880E31
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 12:40:45 +0000 (UTC)
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4bd92ae9808so14740745e9.0
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 04:40:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798029644; x=1798634444; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=M3Uh+BXGsgRr4PxZAV40TsvDugP1RQrGD+Zxs8k+3uY=;
 b=0N7mis0WBs8HRxVnnJQu19OPEfARYflspfuSG42qOTIRH9Zy36HiZXgG2WpN6vKAaF
 rMmedWaYKfrjKLf1F+rtV0aInH+U0aBTEWy0ACbEsrMnib1b2/PheRhILYOCUuoj2VOF
 Io9QLlRz0LG6n44jc5ffOUkjskTjz6VofAfPULMZ6PCjvxxoaqcPnUMlYM68LRrTM6cn
 L9GxolAY7PQ6fQD/MLJlg8mqmColwPA5tuyFT+txA70IBk89B8e9MYDphB6xgPngxVA3
 GimeZhBLllHGjImWLLfl5RegJv6sLBX6v8/X/zf6gQpdgjT/P2U/5G2P6cGrsPlswCyS
 g+sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798029644; x=1798634444;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=M3Uh+BXGsgRr4PxZAV40TsvDugP1RQrGD+Zxs8k+3uY=;
 b=a0nFN4eCyz/Wu+R97KbMdwcR1+XyuTTDn0giMRrjwgitiP7jCP/tw/jUe4n95nbzh5
 kLvx18LU/L0keIRYQ89z8FB8IgFqiqW2Wk7jnR23RLdiabUWr0W9BbpvWU65sDg38NxN
 WFeaCMebd4P5ntLFMBpNvjEdn3Ska/wSugsCgc+ZBEZxiR3hG/tgpUN6p9Puewyj+544
 7qoA4UvTq1hxWSHnjqGPqoU7XqBKNUZxzzUf+hA+7aP6vLl5HOOFyZlAKNR/qOaFWpYa
 4wAF8e5uoVrExg27iTWDP3YjhU/mUeHv7Q5QBlcCIUh6cROY8jYVlTDvfV7YbpyQ1r3E
 y4Og==
X-Gm-Message-State: AB4q+uEf8PNdXgIrBG9LFEyi5593kE4ekBHtIaGUPYcsTL7x5tqtM7Wp
 /svYgVe4lVPJXQdfU1ys1ChD0meDBtjovWBa/PnZsosIN1arLbluS97VaVftMaOBoEg=
X-Gm-Gg: AZFdTZdZBN9Gbv+nJNSjT7MPb9PXCZaM8062kVA3kBwLMB+uaO/tTMmNy783/qkG6Sc
 EA+GmnAku4fuO+88NX0MdmrULwSoU0+ZAsFX+sGDo84AIt1QDR4aLjBJ1jeVyiuH9dbASY0hz2D
 k/MjjT8JokB/D3ZElRFv+4aSYvxrMcGVxNPx9V+6gLvXWwDHVICNWlGAJ2hROvGdwYKGH+SnLP+
 xn3Ie4+2g/7XT4v/lwuAydX1l6hrBsxO7ZFu3zN5nnQUm/BeiGZJDEI+I8yzPs/+H4LT6aLEky+
 b1iEY5Mg46WcRr5Uhu9rt+aHlMglQ/MBgvV3jHeckC9h8pUjWDIxNsTftHfO5VBdXn+hcMbhvw9
 QL/4wsD+s6WJscLQ1G5on4iDP4XgFG2BbqHOQUZ2Uw/6Wr6qTbpgonc+XW8vMl7nUBR0tqANvPM
 SzL/ttFA4tCo23xJHp7MVoG/R0nrN5Ok3zajRE0BaMcHheuRKAx1jn6P71lOnUb75Nxb/XYvxZ5
 drrrOE/J086oUq38owwu0aw4SPR0j6LBG5/i0qr/anFOdEghh89gpGFyT3WlUQxNL2wtd5gCMqe
 H0m0YcmZMEZ5ViDVIbjNDWfnrbeE3TdTHCUh8ajP2BEzcYa0K4Dal5sDDLHhopxylS33HZg1P0y
 yILZWToYZmhcfkhhzLDMI9Iebijyizohdjyo09CbnVjt7sLkaKuUuYD+rtRBly49f6zdL0VKN3x
 a5WRxnEkCFz7g4/9lCg/WeyEYHiR60J7cpX7exLwI0WeHREDSwc4HR3cLe4Z2n9YHsT7Jo4ql7i
 3vTyPOsq7xVxcnKknRODnM+
X-Received: by 2002:a05:600c:34d3:b0:4bd:c114:f2a6 with SMTP id
 5b1f17b1804b1-4bdcf8cc1a8mr103485365e9.16.1798029643848; 
 Wed, 23 Dec 2026 04:40:43 -0800 (PST)
Received: from localhost.localdomain
 (dynamic-2a00-1028-8388-a84e-ad37-8274-580e-ae55.ipv6.o2.cz.
 [2a00:1028:8388:a84e:ad37:8274:580e:ae55])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda4ad9a82sm261371165e9.3.2026.12.23.04.40.43
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 23 Dec 2026 04:40:43 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: buildroot@buildroot.org,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Romain Naour <romain.naour@gmail.com>
Date: Wed, 23 Dec 2026 13:40:42 +0100
Message-ID: <20261223124042.69645-1-pepe.schlehofer@gmail.com>
In-Reply-To: <ayuo0tsGOPKHX5G0@windsurf>
References: <20261223101351.7934-1-pepe.schlehofer@gmail.com>
 <ayuo0tsGOPKHX5G0@windsurf>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 0/3] musl on PowerPC SPE
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Thomas,

On Wed, Dec 23, 2026 at 11:58:28AM +0100, Thomas Petazzoni wrote:
> How are you dealing with the fact that SPE support was dropped after
> gcc 8.x?
[...]
> Do you have any idea/plan on how to continue to maintain support for
> PowerPC SPE platforms with an aging gcc support?

I have to admit that maintaining SPE support on the P2020 is quite
time-consuming, and very few people benefit from it, since not many
of these devices are still around.

AFAIK, John Paul Adrian Glaubitz was one of the most active people
working on the powerpcspe port in Debian. Back in the day, CZ.NIC
even hosted two Turris 1.x routers as build machines for that port [1].
I'm not sure if that's still the case, though.

I can certainly understand why upstream developers want to move on
and take advantage of newer compilers and language features,
especially given the number of security vulnerabilities discovered
almost every day.

While AI tools can help with preparing patches for various upstream
projects, getting those patches accepted and maintaining them in the
long run is still very time-consuming. I don't think that's a
sustainable approach, unfortunately.

In theory, LLVM/Clang could be a way forward for SPE. As far as Rust
is concerned, I added the powerpc-unknown-linux-muslspe target back
in 2024 [2], but I haven't tried building an entire system with Clang
yet.

For now, as much as some people might not like to hear it, I think
the most practical way forward is to switch to soft-float, which is
what OpenWrt does with GCC 15 and musl.

That said, as long as Buildroot still supports GCC 8.x, I see no
reason why we shouldn't make musl available to SPE users as well.

Out of curiosity, how did you deal with this at Bootlin? Did you
also end up switching to soft-float?

[1] https://gcc.gnu.org/legacy-ml/gcc-bugs/2018-06/msg00718.html
[2] https://github.com/rust-lang/rust/pull/127905

Josef
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
