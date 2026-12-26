Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 478BD606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 15:46:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ldKvLIe3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=A1ICp/YT
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2222240631;
	Sat, 26 Dec 2026 15:46:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kvaMf-IXy2iC; Sat, 26 Dec 2026 15:46:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 42233405ED
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798299983;
	b=DgMyQs8sSlq5PPQDCcdZZkdj0QvknO3xxhIrA3VK/UukqIfb4zwqli1090VSbYZPj1ce
	 pPG04Pf6H1ZdXoq/tD2FqNq0f0u2ESPyLCelofUrMkb4XBY/ttqj2aNmkg7OI/qJ+JCTc
	 SUIWHbvl7xdEi89BIcL0vzdcouCfFKF+6g6R4Ivcl1UMFKQm1TEPBaMXsR5Nm9/RZU7pY
	 2KezgLdRZWFwXBHbrs29KJEt/epf4UUxGE2qOsWWxH/RvuA3lXG3xCDNBqw/NIhLF/Dv8
	 c/W9HrCX6+UgEzU4sBfXzs+oV23xhAAy5FwhQznGH+YW/gGe1V75m3VLFyMyxPn7LGQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798299983;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=Q0gioQDhWakvPeKPz2zw+D2vrrNZPE1QphhT0Vghhao=;
	b=h5aNGSI739nHWVPKksx/BnacJlf2eZyUoDUAfiuq7F5coqeO6ZAQjx9diGH3IEUizerq
	 TqJaqyX4cUVP7TAawdWKUkcEKWv3y/3tVGTzUsg3M/k3evbfgDvO6C/91iQ+UKGAit3U5
	 A6IHOGI3uOyLQPBM1N50keiRv+r3eoyBYe9Le+t1TB9mT84c8nbQ/QAD5zV3C25H3W7RB
	 LS+PEN3JskUB4OkaoLLuCr5uW4mJvUJNuaUAKXefPuZnXOkq2ZZr1rNjaC4rBN4Z2apkc
	 oNgEm+dYJWR5EythFs6Cy0LapxhMINUIg7u710c/tg0aP+dezd4mBDLfT/pzJX81F6Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b="A1ICp/YT";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798299983;
	bh=Q0gioQDhWakvPeKPz2zw+D2vrrNZPE1QphhT0Vghhao=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ldKvLIe391qDIgcsBJy9Lb62R5eZrzBKATnk2UKRR2ZzFglX633QfC+j7CcjlI3TH
	 32MAi83r5jVjpCv+Fro5SSXt1UIMyRhZQFb8wCw+7Lxtr1ToSitED/p2X41QvdCGgz
	 jR9Lnfxnw3K4RddR7sDQMH4R2TBYrLmU71NS6izkYl9+wSoBIbUGGcB8Tpe38QiqpB
	 LrCt85OnS721LSUdnOmlCI/fjXUWTrqNseO2Y+jwbLReJKKgHn068lKJfmSRchbPxK
	 cWocSpWuE0kHIXhPF7ePXaDzxnQ2jD9smIs0p5eFgq3/dYdP7U2VMJX020iQov7fXq
	 wwN6mRnj3//vg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 42233405ED;
	Sat, 26 Dec 2026 15:46:23 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id CBA9575
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:46:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B1CE2405E7
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:46:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uUxg-dfmuKKG for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 15:46:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org B80B54057E
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.151
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.151;
 helo=smtpcmd13151.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=A1ICp/YT
Received: from smtpcmd13151.aruba.it (smtpcmd13151.aruba.it [62.149.156.151])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B80B54057E
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:46:20 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hTyLx8DBkct6mhTyMxIa1u; Sat, 26 Dec 2026 16:46:18 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798299978; bh=6tSbb06XEVBhv6FB+UYd1npKFpH/gpNSAsawFaPDBX0=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=A1ICp/YTKmFB5P+LUZ7g+tvFtYRRd4J18xHu6da+4QB4GcKLUr15rEMVqP/l2tHKx
 FYDbFzIaBiuH6ZL1vvqlpYw3Nuxe714P6fKjCOMbHHyM4G9Vdo6sHZObjJBONkLA7Q
 Y3uiAZQIYWGXVqiY+2fvWi5jrguxzyN8EMHSNV19x8aZGd936K7kLZtOLU/8PQeqsn
 xbO/JtrE+LXjK4YlPc9mmpsNlljozJWvZfnxWnXTHzGL9ubXpAQ+xjnECOM/0ez8Vc
 F5e2ZAJKWVuteMQ1dQHRmn/qwHe2nU57SRhiaplpLqJmV+wLMtroy5+Ov0ka2mwsmo
 zl6d0RNreFpOg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: yegorslists@googlemail.com
Cc: buildroot@buildroot.org, romain.naour@gmail.com
In-Reply-To: <20261117222110.4044258-1-yegorslists@googlemail.com>
References: <20261117222110.4044258-1-yegorslists@googlemail.com>
Date: Sat, 26 Dec 2026 16:46:18 +0100
Message-ID: <179829997807.3125045.8806918035256378118@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfCvwZP7Uv4DfmwEi4r6NqgYDQz/oH609rjVM+IOopTB7oXWY6kEJYGj0iSnzM/yiYXPpiPMmnYW+5gI5NXJTWjPhPhI5y62jgKdwyhsB2fQ6OaJPlYQe
 7Y7kFMPyReOdKDkXIvK4lXi3KDYuHBPaXRKTNJR4ldPBg6c5EuS8HOwhNA95i6NWCz1QOHx97N+DHzsfTPidD32CweQNH9AONPBy2Ofu3mSGJ6EdNpVXU5wC
 AD+q0VVIIEiQDKbtfD44SX2XKaWga5+GEqjMlpAeRzfKwAQFkjb7qM0TUdm1zGV5Fj9ct1OvwbQXW75PsOnFfA==
Subject: Re: [Buildroot] [PATCH] package/fftw/fftw-quad: only available on
 x86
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
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yegor,

> +	# fftw3.h only declares the quad-precision API on x86

fftw3.h in 3.3.10 also lists __ia64__. Buildroot doesn't offer that
architecture, so the condition works. I'd just narrow the comment.

  # Of the architectures Buildroot supports, fftw3.h exposes fftwq only on x86

Thanks,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
