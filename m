Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70C9A606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 16:23:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=XnJHZ9vg;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=JqW8adwB
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4C73E605E0;
	Fri, 25 Dec 2026 16:23:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zwqLUDHz4MXi; Fri, 25 Dec 2026 16:23:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 794A560626
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798215799;
	b=e1MtEFUBHQOVHI8DpTJiZfdsUJV8hKUdiKyG87o13fBwdJX+KSBPDQkQf1gx+pfL8dWt
	 4XSLIpKoFXmSHAxhkssO+nzgPoYWOT0OfzwG1HytbK2c7J4EjNnuyHk/FVej2oz6BaBao
	 kF720cDb1U6nyYO+m/6u3lEgdIkxMVqqI7ahK7ni3VK4nJH79lcuddrKWIXjxZ6OblPdW
	 +4j0LS1E1ZYDOeu9zq+2Od26RBoSApjc854w/WcjqceoiuZWvn+aXN3Ysy44p1nuzQh1s
	 aT+iPk8zmano1mgw+EccJMRV9i7MipX074W3ViMFy3GsQIC6VJeVvXpgbeV96ckETiA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798215799;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=+iuWh5MK43gGNE7mSWTukSmSNe2fokY4zjE3BTJCBmE=;
	b=aFXAzD6I2xWaT1OfxUW5Vhjb+EN6kRliU5TxN+/WObEB/K8K1U36fNIjLq3H5AG9M4jf
	 NdfpogQ/lkamrmGUqkCOaRDBRuQXCKmTNNShGuQF9BRMilzHht3nJR5On5zsq/FQ/drvZ
	 IVjM7Vjqf+DA3hIf9jR2wyJPfOjrtt4RfM7yI2yd3adLd9FEOvKwNtVU3s92Wgc5Z6Az4
	 98RhacuFmdVSykZxeiAMzhw2Azu6w2knMUryCJmvLr05zCRU5+4QPstLdn3iCOS6Xa8ZQ
	 s3NzccfhHQ8gkyD4tQt9uRI/ftDupldNIxLDoGv5fDFLB+v7lbPhiRnRscOtM0GmBxw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=JqW8adwB;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798215799;
	bh=+iuWh5MK43gGNE7mSWTukSmSNe2fokY4zjE3BTJCBmE=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XnJHZ9vgXCw2sA2rnrzMPFFJh/kwKHfEJPquEfShISWXzcYcFflVtK4XycqYwe29J
	 lD7pSnkW3WSWtShBjrJfw61UKJ0A+0Q98nyfd+Sdmsrl0MNXplQgLejJpUVaIoJRnn
	 bgWdI0RS85XLRNRtfnnIdImj+02YLZkRxPa40cqtbroNE1o/OZTv3VYyQgHeE5uUcX
	 m0Ej6JIkTyHUxzuCY0LBVSbc1ylPeXSg8XSBo6cd+HF1e6y9ZuyD6jeKCuvLUO1VFP
	 xILF3zzvGyD1PHeZkCoTXXuDF/AIKVGvaawuMlMSR5T3SPvTf2xTFX99/lGx4/1lk6
	 ldLwLPQ37lZeA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 794A560626;
	Fri, 25 Dec 2026 16:23:19 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 64DF022B
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:23:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4B14560626
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:23:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sSp8F40a257Z for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 16:23:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 3ED52605E0
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.218
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.218;
 helo=smtpcmd01-sp1.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=JqW8adwB
Received: from smtpcmd01-sp1.aruba.it (smtpcmd01-sp1.aruba.it [62.149.158.218])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3ED52605E0
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 16:23:14 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id h84Vxrlz0LOpzh84VxrKRN; Fri, 25 Dec 2026 17:23:11 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798215791; bh=UdRlPXAtPJzmYoyCYtB+RKqYIUUX3YmI0/H/tFmIEn8=;
 h=From:To:Subject:Date:MIME-Version:Content-Type;
 b=JqW8adwBDa2acireCOU+rojc9R6QQoZEHyDD0HFq1O5QgB13t/VSztTIK/reuj0Tp
 lmPDVC+pzS5vXJXPDWYs+S+Lfiq4ryNp25fyKj7YnIZ48pC+07Hax5u13dA11ty30H
 H3jNJ2N+xw9l9YD85182QkPREYpcSSqI1JxG0pUoObbaWpIF7N15LFcaK5BJ/LjeTE
 ydWhm0YF1cBChAObtnzBZEkEU0sw5YPf3XVf2GgrZY6OR+0rvlQEEO3Qej4U9ReEuU
 MU+y1pkV8VdWCwOET+v1e28IUM39cReV5vRPBz3wGghlxK/UzoIivKToiz00V5T363
 9WciXpBODeoIg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: buildroot@buildroot.org, Christian Stewart <christian@aperture.us>
In-Reply-To: <ay6AFtX5KXHxqxps@windsurf>
References: <cover.1797161636.git.giulio.benetti@benettiengineering.com>
 <f99405048e2d4b985a64dd91ec02f4c8ad1b0331.1797161636.git.giulio.benetti@benettiengineering.com>
 <ay6AFtX5KXHxqxps@windsurf>
Date: Fri, 25 Dec 2026 17:23:11 +0100
Message-ID: <179821579165.2548516.10492939204516067476.br-4745@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfDAIW53ISDYB80hFOBsb7qt6gwTdNmjledet3BhKC4TKX6Umeir0DwS7Sxy2b3stj7kWaUTlQWxFAqXDVrPx8P4Gny1uqeSJFtPeaC1Jx3LtBGdgTOfY
 l+XcdRSd6Rw9dkhTO/8csSZAYvwbD2Og2iC7pUaAQu1xQVzjTd1JCatmoFGCUUwkfZUo1KZs5CEWOaPSKDbh1fJxxPghrnALhx3gT8yt0tF4SzuP8QdMnhbd
 bA5AUYtKPG8wcm052zwqit3Km+2zQMq+SzfC07cj3gXNT6jtmHFRyVhMHyQX/G2Z6aAiA8/mJo7dkePbvLZeag==
Subject: Re: [Buildroot] [PATCH 1/4] package/rtl8821au: conflict with
 rtl8812au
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Thomas,

> I've applied, but then why do we keep both packages?

Neither driver covers all the USB IDs of the other. I built both on
Linux 6.12.123 and compared the aliases in the two 8812au.ko files.
They share 27 IDs. Only rtl8821au matches 0bda:a811 and 2357:011e,
and only rtl8812au matches seven others, including 0846:9051.

I tried CONFIG_RTL8821A=y in rtl8812au too. That tree is missing
rtl8821a/halhwimg8821a_mac.h, and 2357:011e isn't in its USB table.

I'd keep both for now. I haven't tested the adapters themselves.

Thanks,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
