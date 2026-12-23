Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3AE0606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 12:49:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=dQXusdHu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SfgFPxEf
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6F2E060B02;
	Wed, 23 Dec 2026 12:49:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HWVym7wSjAUX; Wed, 23 Dec 2026 12:49:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B538F60ABC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798030169;
	b=plEhVOXzFm+qRovOsmheQ00Ii86TD+E9aLGAY0OmpoR7G9D8EypcGBN6/e9oOkaSliu5
	 ekFdUorYkonGG6dVezmOLIm8/uVqyHKwBhesRBA9tnaud4L9a1Lz4V7Zy/EcoaPswPqe+
	 8+ideLqToKzF0yiHU9yrNxVllLQCFkZAWxG5mKj4JHT7I3YjWwwL0oblWv7hxS789eP8I
	 9z2zWKBgMpgNw9s4p4RQ+cdKxx+dDitJtL4zY3b+x66PVlgCBzaa2Dka9vvtHAvcNcwi8
	 CFgc32FdyG9NbrvEVqBJ7bcgNqW28t6PYWZp9xibNdxbj76UQsX0s/2VzHdlsU+ptcg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798030169;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=LSk+THEVCrkCdB1xp9LLszLoN2D9x7ci2TWbfPitcD0=;
	b=lbpqtWa5p5D7PSTAdtte29UBXBGLCxn2ly4OCNB2EfYu1r74Zb9p9PLTyc2J+DDBaGse
	 i6q/oNISrd/jLVa/N1UEPYxFUDg/3UVj+BbYyHJ+keB6WRoVMNE3DRSxkAOJ2Kc0+qo+u
	 2ZY10KQIeYSpORtS0vTfk6+rager/JsU5455xEgnMrchlnyMrN+ZZKvnAslH+6v2hliSY
	 +gvTOpy1kr2v9R6tpT1WJhOkttxxS4lKLkuab1/6XmwetddBQSspezq0dKs64nv2Szwji
	 WiqnD/PywKduBqrPHvFea3j/T5vwF5aK6S+WZdgEsG6nyn2yFKjJeBkRhnIaiKRPSkA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798030169;
	bh=LSk+THEVCrkCdB1xp9LLszLoN2D9x7ci2TWbfPitcD0=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dQXusdHukzkdxV+UGpkFDyAu7Ft8xMvYMjRfDq6d8UjwmR2a9Qj3OjEvfmqgUdf1Q
	 vOOWHMMRFMR3IfWIlWvRtbLwXVwF5KFMLQV0UYDL32m3NGknZRJqPHGSYTaFVzvghf
	 7Aw559YEH/Txlr3f4/YCTuq7L/SRKAYZ+ON1y8Vich+NYzM+ox1rPSjoqve9rxswAq
	 OvjM6bja1DshBgiBY6c+Y6OrTOsH1pLkh9DYS7U4d/hIs98EJIuqwCxF8fJe8K9Ean
	 TBFtgQB3vyaoPb8JdISO3yfvAxoZ1emZAcX5QhETlCQOXA70bQD4f5fD8OGY8ycYAA
	 FraMarCuooXaQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B538F60ABC;
	Wed, 23 Dec 2026 12:49:29 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 98B8575
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 12:49:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 89C6B40B47
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 12:49:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6CtndXOhFHDa for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 12:49:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 90AAC4064F
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42e; helo=mail-wr1-x42e.google.com;
 envelope-from=flaviu.nistor@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=SfgFPxEf
Received: from mail-wr1-x42e.google.com (mail-wr1-x42e.google.com
 [IPv6:2a00:1450:4864:20::42e])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 90AAC4064F
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 12:49:26 +0000 (UTC)
Received: by mail-wr1-x42e.google.com with SMTP id
 ffacd0b85a97d-4ecce8cff9aso1309343f8f.1
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 04:49:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798030165; x=1798634965; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gWsF7dHc6uasZjKeHX016qjws4+AP7+JndoOtduOSoA=;
 b=SfgFPxEftnNC6rNtDFzykO/S7h1VpKoboDgBSUrE4H4VL1QCgq6Uzt0KEXXRPscflx
 yN0Vgjg4VeZYRqukQlVv1VjjfFJEXXjxxewm9Sf1uv8PoWfXXyxyD2ZVZvwKHoMP6EkT
 ysoZgiK3Wp+VYjlVoMPkfz/0ZNG3ACikz3hfOMVYcI7EQ9fkbRb6sKEhAT10LOYngbhO
 MbcI23K2Q4HB1TNssPkgCeO34rzoiCHn+JuU0nMIZ5wEfYOtzJ4Kia/mEW9hsULmkY3J
 alK62h8ao6+n5qpFSyEAPaZ3qlmNDP2uTJ2RuMIou4wF8FLFO2YOIZVg0yzw3Qp+Elwa
 KmMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798030165; x=1798634965;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=gWsF7dHc6uasZjKeHX016qjws4+AP7+JndoOtduOSoA=;
 b=pWFBW8VIK1o5p4jxYCBhV/GLCz/hSSonc+aqCRnUUKC+ddCAjTPn+m8l4XyZTrOO6l
 C0BletYirqqDD29KD/rjb0HYuar9/2VZtVNxWcWtT8oWJTEmXKkExAwooUSmqBPMy/xS
 KUrQqU+LjuP5WxHFO5jbKrrsI52RHQIalpMXUwukZtM4ToZEfOVetom/tHsFnn46ACmd
 oDQqG+ul7/rkfms08SpzRQNWZEFa46MPDMNjtkyuVpgp64tslmGE57zxZrkVADF/Tbuu
 KkTVnxkCcuFAJEnrr/IhCPPVWWsGdZp4MjICNsqZc/hA4RY3WQEv8pKL/8VNo18PHv8u
 6AjQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE7tkTrHwkCH7knWGeLiHc2cKPBjmU+BK1wEBSEOiQR/sUUWwm8ktyV6NWhZFh3wvwxrjZIoy5GpNU=@buildroot.org
X-Gm-Message-State: AB4q+uE9Ulzmo/78tGkU9/4SFWE+BQx3gJpDVaNsceLktTKV/YmxhkSY
 9Sf0IGXphiRIlB4bKhQFCcemyfQi6bw+tLcDFr5iIgYqLhlVtp+8ks23
X-Gm-Gg: AZFdTZf6bCgH15ZC8+bAP2uL6j6Cahdw5CNVJTfyTPXQQWzokor6+jew7DOk7apPg52
 4LJGXh1tLJ5ZHSYxRa93JzNlQd1NaqzAlNHmDx/lbsyxsPN00lUOfVoH1eDgL9PSWFb6kTYXxgD
 oMj8BZIwwOfxMKjYurdeS1H47xyOrgc70ka2qhDKjlYNFg/r+a8awkEBP7XGtr6E02+PsZuL25N
 Zh+Vxy3wiXDkjVsuMDP5HIj5T92SCLJL90/u2KmK4Scig4xYZZaPu3sVTn4wKVkxxiz89n1Opbq
 hOfX88UbdshKkRE3k9ruCv6srJvxxr8erVl2qiFQaETZw7Ucyf9rmo5pxHIzj2iOv6NC1tBpSG1
 jppQc7UBB2JrlxYj+F9j+UMlwWPPmV6EQ41JIceQ46YNSwjv1pEbf13JSXvF46qJZFv/wtFTVKo
 1yR0QmTVkwLSHfjoeTKVGAavVlx9NnLZdsU93Bm9sOiIRVJjUnLCzFsYcNgn2Wqmo29AE4kKjhi
 uuFQTWKHj/pc/PaEjYKgmvOohD39XoPrH0zV2/drb3IgWt8aLX8XhPctAuN7bMjf9o5G3+yy7DL
 Nr0mK9kdTWQrZwRgxt8bbcCkcvJ8MqHv+UzF4QtPD4ZiUJfQO6c5S0dw/dZvnr50lDtvhXeW7uU
 =
X-Received: by 2002:a05:6000:4509:b0:4ef:9d48:1166 with SMTP id
 ffacd0b85a97d-4effb7b649emr7371986f8f.6.1798030164965; 
 Wed, 23 Dec 2026 04:49:24 -0800 (PST)
Received: from home.. ([5.15.76.5]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efa439c8b8sm26830296f8f.19.2026.12.23.04.49.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 04:49:24 -0800 (PST)
From: Flaviu Nistor <flaviu.nistor@gmail.com>
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: Flaviu Nistor <flaviu.nistor@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, buildroot@buildroot.org
Date: Wed, 23 Dec 2026 14:49:21 +0200
Message-ID: <20261223124921.71282-1-flaviu.nistor@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222225336.1490657-1-giulio.benetti@benettiengineering.com>
References: <20261222225336.1490657-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH 1/1] package/python-rich-click: new package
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Giulio

On Wed, Dec 23, 2026 at 12:53 AM, Giulio Benetti
>Hi Flaviu,
>On 18/02/2026, Flaviu Nistor wrote:
>> Signed-off-by: Flaviu Nistor <flaviu.nistor@gmail.com>
>
>Build tested on top of current master (033496e3b6) with
>bootlin-x86-64-glibc: it builds and the tarball hashes match. Some
>remarks:
>
> +=09bool "python-rick-click"
>typo: python-rich-click

Thanks, I have missed this.

> +PYTHON_RICH_CLICK_SETUP_TYPE =3D poetry
>
>rich-click 1.9.7 uses setuptools, from its pyproject.toml:
>  [build-system]
>  build-backend =3D "setuptools.build_meta"
>
>so it should be "setuptools". It builds anyway because the build
>backend is taken from pyproject.toml, but with poetry it pulls in
>host-python-poetry-core for nothing.

You are right. I will change this in a new v2 where I will bump directly
to 1.9.9 which is available.

>> +=09select BR2_PACKAGE_PYTHON_CLICK # runtime
>> +=09select BR2_PACKAGE_PYTHON_RICH # runtime
>
>OK, that matches the requirements on PyPI (click>=3D8, rich>=3D12;
>typing-extensions only for Python < 3.11).

Yes, this matches based on the versions already supported by buildroot.

>Also, the commit log is empty, and a DEVELOPERS entry would be good.

Again, thanks for pointing this out. I will also add the DEVELOPERS entry.

>Best regards
>Giulio

Best regards,
Flaviu

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
