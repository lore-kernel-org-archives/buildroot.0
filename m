Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E47A606A33B
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 17:46:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Q9bvTOX4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=MFGa8sxM
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E427260A9C;
	Tue, 22 Dec 2026 17:46:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ce1qndzLYnYH; Tue, 22 Dec 2026 17:46:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 32C05608D2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797961575;
	b=Pi5KkThtvmSjm3hbmIy3RDq3LF4WaVVOBuuUzRGihMP70fPx7JkovW0rtBKwOmGZZ9si
	 lYuiH1BiCUKZfLGqsLvFg82Y3JsGaTyaLjkBD8+CKkqDObKkVkhDaMg5cHmW9pHFfYPX6
	 u4UTrLQJ/f6XCyaRZC7yaNH5zQb8j1Xqzm/y9oETA6tLr/ZugJD+TJHHBw9qLIrr/ou6I
	 2E5gsXwxKXSxwo8hxNxQw94AhNo1XZK461JU5lGyvTZ16a867dFYu/tgzGZq9C+lcUVNQ
	 MWNe5cpLFZKjKmwNpKrFDjv3avY0Xm+n+/D9wJfqYBjTPwC6ohIvbfxpkjtR4/kGfzg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797961575;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=c9NeM9j/pT1GSgSeGhi9yV3sX6WBhbuezWnX27Tql5o=;
	b=LttuH45Y0P7We+TylWySIDpVgqPHmOBmcFBOV9L9H6jAc+HAsHvVqzIzG6/2nrxr7iMi
	 ZitmK4zaGJGEZ3Mx9UcoTEs+Qz3epbUMsJ8lfz+fo9aw6mnjA7ipXTXMpJhkeHImCX9T6
	 592xbFuVd25dQz7oUiauqzZsvB5sMb/mEkzLCFK3Xzhfx1GjATFcKSIxdRGU/pfhpfmnT
	 IOVyJmrpM5WI0ewqjYh81fkvXNgdS4rps2tATArDOmKcp5wPupU8M5WKszZ8KkKNJvZbR
	 2YcX5Dekqu4M5eAjDwNUI9/UxRQUW/Vs6yPWKONWuC7+C/MF1Cq0gTuT/8L5ab2fu5A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797961575;
	bh=c9NeM9j/pT1GSgSeGhi9yV3sX6WBhbuezWnX27Tql5o=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Q9bvTOX4qf2dslifxnS7e/hirnOnWxr0yTuQX6EsUDlaK/fphlGdKd57F9mGE15mo
	 TQU4otJJNzQBDeR9sp9ScmYhi29NRpIDwAoUkEinsfRhDqNY0+NihD6ZZVkow9cDbn
	 55tfR3gWAf7RY1mmJXedCZliO6Ozu6vMjnm2vpiRzkMdn+5v1JTSmWcjGhUEP21oXi
	 Qj7tKwjvCVDf6dP+EiuvCzuvsfFTKcO6qDWGWa5/71EXMoS/IoFcamdYTzUSrf4AAa
	 xr3rKg9YGCW4H11Qucv7/0ldx4SMCR92MD05IVCxslEwpoLvKweVGu3BUehaPPIqGf
	 5gjuDUVFQXYqg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 32C05608D2;
	Tue, 22 Dec 2026 17:46:15 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id A558B352
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:46:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8B44080E40
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:46:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 48dsomaAWiZo for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 17:46:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9BC0C80E29
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.117;
 helo=smtpcmd03117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=MFGa8sxM
Received: from smtpcmd03117.aruba.it (smtpcmd03117.aruba.it [62.149.158.117])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9BC0C80E29
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 17:46:09 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g3w9xQIosW4Wdg3w9xeFij; Tue, 22 Dec 2026 18:46:09 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797961569; bh=wJXhzcxwBxHjdfKBAHt0F9VnVMdr1MPRdSNPYCuyR4c=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=MFGa8sxM10R1GlJ4jhUjePOzmDeXit1lEp/QRl4xLiMDgDty0t/HsGhN56tkWEDgO
 P4kp1u1UVStIH0dIw3bZYk1KFl3tIDOuWfWxlRt9WuecNrPl3iU0HTF4Oq+m4ulxJQ
 3z3wnASzEI7JGndjw8iIvMVdZlLQWe6PbYn6qD2hTB7Fin1gjFV6ftD+NT/+kVIoyT
 NTWJS8R+lrImqw3AtChVYQ5tQEn/Y5KPgHfnRDn5StdGbuDgeRZ72aftQ568GKn6CC
 D591WBS4aOGv7qKsDFiYVfAcd34bWLsMM69DsmNfQW7JndHrlQ7iFGSqPFv0DIeHbo
 RMdw3jCyhaFvw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Tue, 22 Dec 2026 18:46:09 +0100
Message-ID: <179796149689.934420.13780894351061462941@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261105115657.534652-1-yegorslists@googlemail.com>
References: <20261105115657.534652-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfPu0Sf1lXfWeX5OMjMRmJs/ANrIuezUFXRHfF+fgJYMmaK3cQ/Ez63230Vo3npO+kRKW/s7UHWuyE1HC1/P/rBAlxWJAakrYZrE7zqA1yU9LlFBOzho+
 MAUlR2Pypm/QKoHzgGjPM1Gmf2lwAQBq8j0R3fOuBelTcuVmML1XFh8qUtd7rIpQOGmc67BQ77MgC9iZwMM5/7MFQZblp5HwEC2TubdFochZMootxnSOlfDX
 MNWS8DdDx0IMG5R0AH5silhYC/jjXSVYkPtAGVtn1vvRz75z9YO2lqakZldbHc+qs9RZJ0RQ1wrLVajcacFlOA==
Subject: Re: [Buildroot] [PATCH] package/libbpf: fix arm64 build with kernel
 headers >= 7.3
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yegor,

> ++#ifdef __SIZEOF_INT128__
> ++typedef __signed__ __int128 __s128 __attribute__((aligned(16)));
> ++typedef unsigned __int128 __u128 __attribute__((aligned(16)));
> ++#endif

I checked the backport against libbpf 1.6.2 and ran libbpf-patch
successfully. Adding the missing types to the bundled linux/types.h
addresses the include ordering problem, and the __SIZEOF_INT128__ guard
leaves compilers without 128-bit integer support alone.

I haven't built against arm64 Linux 7.3 headers.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
