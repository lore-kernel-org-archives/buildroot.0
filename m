Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6075E606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 17:51:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=J5Foiyhj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=lXdsWXlt
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 321A7403F5;
	Wed, 30 Dec 2026 17:51:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id O9KV3itjWNm5; Wed, 30 Dec 2026 17:51:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 56887403FF
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798653065;
	b=pwO8c8bnEBhpgtfMdejIQCr/YTK+wgMX4jU4pj+vyfg481qSXXVpLvg7UQIZO5QWmqY0
	 bA3HLurBw9QTYEpuM0c0MAwxEQgMU1Xuwf4OjJ/r43gsM5Y6im+Diqct+Dt3TIbeYMbK2
	 0BH4gEgmfolt4f0VkqLbfTnMgdYvskTAlXao+gPIb9xJ7tTS0mZsZyEt3Fy5fB82SRSMr
	 VO7Bf/+v7COeYEyhsQKP6HS/pSgYEc9hsDD5ffxHJy2l2aCPMnGfaO70x4GZMRNvxaeDY
	 R2lkPc4OEpTIvEjpJ8U9UxF5mn6KaVkyG0TuqNv0+hi4Qb+KPkEoZU6dIDHd+DkaaHQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798653065;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=ftMT0prwKyW0bhkt+qGkvcbGuzXpkC55J3XeM/EIa3M=;
	b=TJp5h8bucBUK7bF0aLIKeMTfi6L8+EBDoE4FkFoZJ3uEhVFKZUyZtxAgklJ/fDNpfQWP
	 pu45wElveUB2V2jV6gES3pN8mPWqlZigp+knX93vbDsYo29xvKFCCmUC6NqDlshcJrIFN
	 vmZkZxlpkUxAEA4tdon0ocaeWSxcr9tofJuI1xdxgeN3li2+I31pa+Xj26G34T1TCeV/x
	 zfLiXLXJKA2t4juykal4CJJwvf0Ufy0ugcLNmGrHt/jHSxW1Xn+IIdgVBW+yYWyvJpbAB
	 ymyoz4kLnamJvmyTkHv/Qc9VNVFSQD4L69vrcLW1DBVP2Opa70zqfIy5/OEytIDEsrw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=lXdsWXlt;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798653065;
	bh=ftMT0prwKyW0bhkt+qGkvcbGuzXpkC55J3XeM/EIa3M=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=J5Foiyhjqc7EeYRgoSx6J2q3ZVNTCBs1+8U6nBM/EHSTqwi0y2l6cqb6em8q8QYO5
	 MuLcMDObCadJaRuS/khCaJHLj5kULG3mdKityPqtXVyz9hKw8AiToSEeJsgJ5aW5jD
	 brcjBagoPhCiw7QIreKdYdPw4YJ1o31B2a4B5hpDPZSObVDfP4o7Xoc5y2f9sQZDkx
	 MDBEN2GSAUSgU5ikLV20Z0Up3Dyp51fF0LJ2oRw6hiTz2SXyP8RgbBbJqJSynapGfd
	 /TO3U/zlTZbtB/EJ3GP6GMtirljmyRu5F43gAcbnTyyQxFQedSx4iexA9sP4KnDphW
	 gQffid5bskqUg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 56887403FF;
	Wed, 30 Dec 2026 17:51:05 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 3BA8C106
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 17:51:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 20EA5403FF
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 17:51:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dZ2UCnWxGYBN for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 17:51:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 4BE65403F5
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.217
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.217;
 helo=smtpcmd01-g.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=lXdsWXlt
Received: from smtpcmd01-g.aruba.it (smtpcmd01-g.aruba.it [62.149.158.217])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4BE65403F5
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 17:51:01 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id ixpCxpZH8LOpzixpCxKqKU; Wed, 30 Dec 2026 18:50:58 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798653058; bh=S1GCw3BDAbb/oflusgPO1/3AJObzFE30VsgLnOrTn94=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=lXdsWXltEed4zKXlpa5GSZRes+E+sqyGVldHu3SVr/KzeOJ8a1fZkSdC4GsTiIGEP
 wzqLavjg9w28ZVIeWXJMfK0hglt5EKlAbhjV870UgxDLJPLTDcouDu9o9ZQvkzqCu0
 xfU9kJjjaymrwa/NpZ0RqSZEH/kcpAaGBeGMF+3jQyCOPH7dBIh4Y0mRvRFVbHiFtY
 uTIysmqQqR9QWOQYiFfWbOKlFJI4OMOrXnTDcSH1Psnc3ux2610LZj3J7IYk0B+zxD
 s3IZuVt6iuzI1L+tsVdGbDHiTK5NJeC8hFvBhnHZv6jYR5OgAo1JJWTDd+ltVAfwSE
 O8sZCiVtPR7VA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: buildroot@buildroot.org
In-Reply-To: <2e4ca35c-c06f-4f8c-9649-b956ae89f270@benettiengineering.com>
References: <f26cd2a27fdd371adaccfa22add73a3b947ce510.1797161636.git.giulio.benetti@benettiengineering.com>
 <ay6CTfMUnD1k531A@windsurf>
 <2e4ca35c-c06f-4f8c-9649-b956ae89f270@benettiengineering.com>
Date: Wed, 30 Dec 2026 18:50:58 +0100
Message-ID: <179865305757.950668.16503532947957256253@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfG/lOnMeMajl+BmDIWCYynSjXa9yBghqhXokP2nFxJVERrR6Xe9pRidHow5tF9T6LZ0xGnpBnKWSVe1RBTbPC9qJApT5m6t3MbFHL+lKjZEulTmsr4oc
 42PvRaKmblgIKqwJfPREDbeeBm3xfD1mhrgQYICM04ZJViqUFyNsN7AQ7oTvHR0Psu9+SjTn7TgudfAGzUhraPWQ7K/ft9Q6GJ6dANATbu7nexRTIdopDRig
 Tx3WXEPs2wQKdJIzM2p3NalMxD5PSLkS43/jlbNk7hwClWXcInG1ZfvU0KpEUJzi
Subject: Re: [Buildroot] [PATCH 4/4] support/testing: add sunxi-tools
 runtime test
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
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Thomas,

Sorry for the noise, I was replying to the old version. The host test
you've already applied (ac10d30b60) covers what matters here, so
there's nothing more to do on this one.

Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
