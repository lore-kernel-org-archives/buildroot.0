Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33159606A334
	for <buildroot@archiver.kernel.org>; Fri, 11 Dec 2026 22:42:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=pTecujSd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YXxnhLl8
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0A3AC40C74;
	Fri, 11 Dec 2026 22:42:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AQ7fpKRgbzVv; Fri, 11 Dec 2026 22:42:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1B8EE40B5B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797028956;
	b=UucbPQ0nf8EayQHkuyH+oxpHZHHAJ3GXATw2T3NbspLt5GV5znwHkTsQIg5J/tTQFc2K
	 hvIGXJoB1KoD1RBPi15z05qbjjuImQW6l1JJvOD30mfjI0PT9s8qD/nxbyxptafqhYtF8
	 IunsC5JyKJde9KOlzQtMeN1b2YDxsoDqdKibzvJSg8IrXr1ufx9MTHoeyEOyst6WDsVJa
	 66S6d3etZy6eUwMEIwmk8OTaUzofiZUIXiPgi0iLx0T92DTrHtHSK0CiM/FEhxwnr4nwO
	 /att+esM992F9uGzF65O17NdQqI+Z7l/5KPvhhtTFQTgj+NBq/DgE5dVnnJr5hUVrYw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797028956;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Message-ID:References:MIME-Version:Content-Disposition:In-Reply-To:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=PubBmCEBiHMGF9TbOua8uSDkrFgWS+vKNzK4K736+Ww=;
	b=ssXNgmPF8wtvRcEfsai0EtH+HV+DBVGjq8wgx0M45167100nYyjLstKhPOODPn1iiYKa
	 oOsfHlg4xSNmRhQUF/ebM0BNhZUTpq97oYHk32DEFF/4qx3O+pkgWr1c2Y0Plla6cVhqa
	 Q3xmi0RPWrtr7yGsVtvTo15uJ0XeQHRcknIBpBMgZB6UTtqN3T5Wl3xbrr5v5vM0Kizhc
	 jk/uILFFuJhUdQ7W4h2e7r1Y7qOJAcaOuZxlOU7rj5cusVSJZKKQleFYSeLUYSuTITf9G
	 MI+BWRF9SDDZltI7cF110dU/qyRAZLk15lfhzpWc9OAgOY5K9RYM3p7Pn7MRB5gaZng==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YXxnhLl8;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797028956;
	bh=PubBmCEBiHMGF9TbOua8uSDkrFgWS+vKNzK4K736+Ww=;
	h=Date:From:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=pTecujSdbUxJDzhqtnaIbBYOfkLaL2MU4coTFMrh/qfeQBWTWvLzlATIpaOnzG8AW
	 KzWzTwH8HdYDEfS4CKoDmCJ77qFckUcX7VjCXx5jsJbabuG1al+FmRYT3ZTxjxUH7Q
	 TONce5y4DHelCAaSDwU1nq/LC8gAh99dSxAMjUP4X7mQFoGCwX71jpzR+4w7z0IaT9
	 eZs1XjmX6OQE5vcj3gBsUquE9abkdyt5rInUQOijrn3c20GhrgXMJm97RucbOhAyq5
	 VHp3MoJ94sVFthCW/YlZyYYDQI9asnr6Uw8AtMy+wLrxAyZ/moPwR8FGaf75kBIj4d
	 x9qyet/LcF0cA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1B8EE40B5B;
	Fri, 11 Dec 2026 22:42:36 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 8245EF3
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 22:42:34 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7F84140B5B
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 22:42:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EC5saqR5RLmo for <buildroot@buildroot.org>;
 Fri, 11 Dec 2026 22:42:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5333840AFD
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32b; helo=mail-wm1-x32b.google.com;
 envelope-from=petr.vorel@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=YXxnhLl8
Received: from mail-wm1-x32b.google.com (mail-wm1-x32b.google.com
 [IPv6:2a00:1450:4864:20::32b])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5333840AFD
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 22:42:32 +0000 (UTC)
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-4bc28257948so13121875e9.3
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 14:42:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797028951; x=1797633751; darn=buildroot.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:reply-to:message-id:subject:cc:to:from:date:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=APSWXItfLXGEbVmoiKogQgvjCuSNDW10c2mRl1Mku+I=;
 b=YXxnhLl8i1RDk+fArh3I89NS908yMSDdTR/QoHezaPO5kl0Kw7THlhRCjeGyxHR+qZ
 IY6RYB0FbCoga8VDC5jgljRSs0PtjOlTa4VGCyVgNzZoyCPF3PuXBnGJ1Kx63dfGC8b6
 7vewQliD6L1A7XFe6NfVrN18rN16kZqRWtM7URlg1zQI8wz4qMZkt72Iu182eYV32+Pi
 eRx/zpRyeXDDB5M21nLDmRtkOO6n02GtQ14hSLF16iw68MB6fkvGJ8o9A1HKY6hzdz4m
 1C8INtG7nDPk08xo+7yvN2im9vOhktfh2rnkJ2dTvKWtW79A4yY121AIbOujuZ0NXykm
 SNTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797028951; x=1797633751;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=APSWXItfLXGEbVmoiKogQgvjCuSNDW10c2mRl1Mku+I=;
 b=IhXT1Kl4YqZjL8u6t7GxzQpPqIDWjlWiCOMZ5qTKhJiOCniVB647rXxFWJfgvoW7y0
 QTilsQzrM6wJkDVRJnPqLpl9TR8bHGaNj/cWTMqoi+h5noEpBFvQqnpcYq8UMtCm9rjI
 8DHJyIa6gdQm0WQbM7VIGymBLvK7Rew4Hw8XgELeDvpdBryhjaM/vDp/rkDqP1wA4b8F
 KDLBrFsG8q2CUPRXTdCUkjjsolD+HkgaH1iVIzyrHs0kBbmvjShuVlItTZrdQY+wyS8w
 kSVxDSqqyOFN3sfb8koq6aBrhrjPFSKRoOZPd7pFUA9/ubDNcLU4X5TJARpyuBdpTW6L
 PVqg==
X-Forwarded-Encrypted: i=1;
 AL+hErH3WSksfL3WiaRXBE7DUrMJmw75BRTtJQ4hLp7IHhTj33dU0b7TCfyH2/ASVwvdkSBG5PJoY0fbAcg=@buildroot.org
X-Gm-Message-State: APuU4Z9BL8GATr2OCA4no3F5mqIO6+DPDGp4y/YPuESendjMyNUNYCWl
 RteiwkyEEeLD/48KVwdLRiMqsVj5EnjX8Zqb496FbiDKhuFmrxTdQcMj
X-Gm-Gg: AZFdTZdf+mOfXESVHC8RT4QLvRY+QUeJmHAJ/3CoF+UST0d9XYmpvX/uc/rPC1p+1bv
 eHi9TkbD1h7keoH4KLmgh8ryBt3Afi/502OF7u32YlHG0mUvsHgizGFCLhU9VKb5CrP4wVp6D/4
 51kcQ3sp4WTWcINsc2fMPOUBD2VySw1YdxdHGOnu1aYsSsCqZWrHSsYNfvyeE46bPhzECs4LIuE
 tJWXpwKTLakeL6fKmQCJwlaCHIzxr2oQX5clmTo20DW34bkdgvLF/HWs38oyNsZTOfEy1z/9XX4
 dnWsMfOQB/l9HZpsXv5TRWE6ubyTqdmOhVgrviiLXjPD9SkJvw953V7IgDeYRr2ucwKxijrcjHq
 h11GA8ZhSPX+mqG8ZeHr4uHvPBCj9mHkgebE8VTN/Gy4A9G/IN2dSv/XpHd6k057TLT2eYC42Bz
 siknOs5yBiMFskRUmPY4kjCVAiTRmIOT3re3A/c/3GBe0Die5nF/gxIMuclU8F+MGVIpnYdlIPb
 H9nkybjB32b82cCZfhL5iDtlNtEQVkHUTAWNIFiAc4qPVMC2g3aoZ46KK9Wo5/lQvVdEOtWk1Hs
 PzRHWB6fhr+Eail1j/0toq3+qdA3KHvGu3xuddemQTynJcuoBx2NLfVU2qsV7XL/gw==
X-Received: by 2002:a05:600c:4f07:b0:4bc:2d6b:66c2 with SMTP id
 5b1f17b1804b1-4bc2d6b68f0mr73029845e9.20.1797028950790; 
 Fri, 11 Dec 2026 14:42:30 -0800 (PST)
Received: from pevik (gw1.ms-free.net. [185.243.124.10])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc28ae4e83sm105856155e9.3.2026.12.11.14.42.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 14:42:29 -0800 (PST)
Date: Fri, 11 Dec 2026 23:42:25 +0100
From: Petr Vorel <petr.vorel@gmail.com>
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: Maxim Tarelov <tarelovma@yandex.ru>, buildroot@buildroot.org,
 Julien Olivain <ju.o@free.fr>
Message-ID: <20261211224225.GA232331@pevik>
References: <20260114192413.569151-1-tarelovma@yandex.ru>
 <20261210162557.2062468-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261210162557.2062468-1-giulio.benetti@benettiengineering.com>
Subject: Re: [Buildroot] [PATCH 1/1] package/ltp-testsuite: kirk needs
 python3
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Reply-To: Petr Vorel <petr.vorel@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Maxim, Giulio,

> Hi Maxim,

> On 14/01/26, Maxim Tarelov wrote:
> > +	select BR2_PACKAGE_PYTHON3

Oh, no :).

> BR2_PACKAGE_PYTHON3 has its own dependencies:

>   depends on BR2_USE_WCHAR
>   depends on BR2_USE_MMU
>   depends on BR2_TOOLCHAIN_HAS_THREADS # libffi
>   depends on !BR2_STATIC_LIBS

> which are not propagated here, so selecting it would give unmet
> dependency warnings, and break with BR2_STATIC_LIBS=y.

+1

[1] https://lwn.net/Articles/760702/

> I've checked this on current master in the Buildroot CI docker image,
> x86_64 musl (Bootlin bleeding-edge) with BR2_STATIC_LIBS=y:

> - master: LTP builds, no python3
> - with your patch: kconfig reports twice

>     WARNING: unmet direct dependencies detected for BR2_PACKAGE_PYTHON3

>   forces BR2_PACKAGE_PYTHON3=y, and python3 then fails to build:

>     x86_64-linux-gcc -shared -static Modules/arraymodule.o -o Modules/array.cpython-315.so
>     ld: ... failed to set dynamic section sizes: bad value

> On x86_64 glibc your patch builds, and kirk ("#!/usr/bin/env python3")
> then finds /usr/bin/python3 on the target, so the runtime issue you
> describe is real.

> > +LTP_TESTSUITE_DEPENDENCIES += python3

> python3 is only needed at runtime to run kirk, not to build LTP, so
> it should not be a build dependency.

+1

> Also, as Petr already pointed out, kirk is primarily meant to be run
> from a remote host, and individual tests can be run without any
> runner, so making python3 mandatory for every LTP user is too heavy.

+1

I remember some time ago Martin Liska tried to replace AWK with Python in GCC
option-parsing code for the compiler [1]. Nobody loves AWK, but guess what?
Refused as too heavy dependency. LTP is not a toolchain but we still try to keep
dependencies minimal.  I would not be happy, if LTP package in Buildroot has
such a big dependency.

Anyway, for a quick testing single reproducer can be run manually (any LTP test
can be run manually). Maxim, do you really run whole LTP testsuite on SUT? kirk
supports running over SSH, QEMU, own LTX protocol, experimental (still) parallel
execution, ...

> If running kirk on the target is needed, a dedicated sub-option
> (e.g. BR2_PACKAGE_LTP_TESTSUITE_KIRK, depending on BR2_PACKAGE_PYTHON3
> or selecting it with its dependencies propagated) would be the way to
> go, or kirk could be removed from the target when python3 is not
> enabled.

Yes, that could work. I was also thinking to add kirk as a host package but
never got time for it.

Kind regards,
Petr

> Best regards,
> Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
