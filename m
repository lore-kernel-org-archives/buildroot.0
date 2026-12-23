Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 612AB606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 22:58:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=mP7l4Kf9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=nQJvYr0f
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3D79A80BCE;
	Wed, 23 Dec 2026 22:58:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DWvvJVmKcllj; Wed, 23 Dec 2026 22:58:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 688E480E0F
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798066683;
	b=erdc2BMYm8eairzo9Z7z1ypVs93XjkLUx9wrAU34lS8mS15ePJYuDp8YwCFQQ+iQHtSs
	 +Wr7lzWS3L3/v1HQ10VOp1lIs2wGDFvB4zc1uGY4H1fl10aKlHXvcYs9XH+nAEHOiJjwG
	 PCghAOdM0d9a08r3RbIMrwDpQhYW3ifiBE0RzVyHv0DCDhseV5urdGTlx3qm1NNiu7I9b
	 ZhqZG63yhblpPIfg9ah4GL5IaYUfiNbSEQxI7VgZMwXI5I4L38LwlxrJTBLUhYyKutKv+
	 fiWoEcAfPQ6fSLIqsACcDAFOsZzrTdfxKCeUbjHWkKPW35t02Qzo1cKyZrZSs7710oQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798066683;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=NFyAxuQqJp+SYZsW/gWcLbrHRabuoFe/hklTiCTI6Zw=;
	b=WeeTwwnIEnIxqQIQTmQy3XdjsA346L20/j5+oxEO90mu+dPGPx5P8IEEQU9D0ZM4HnNc
	 MYneDj93Pj86Fk5fm/yQUqTvxao8hW8WisTPk98RVDLKAznLYnzQnO/trhByEeG2g9R0Y
	 TaqHG3SwBUGXVASM06tSbxX6a3G3LCiaUmnREbATtrfInHsMt7dUChkuwdaPrisbMPyN5
	 vyU9hpcDfOLN00uwzkRlOPQV6tCbiCI/CAWjvN0C/1xWQCRcxkh0zIt8CTGyMrw+HaWe6
	 kv9W6tUa7U6Afy1d1Qro7Mza2krhImGCz+12YupzsBgXwmvEUcYhp8luJ07oNcbLDIA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798066683;
	bh=NFyAxuQqJp+SYZsW/gWcLbrHRabuoFe/hklTiCTI6Zw=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mP7l4Kf99B/ViwoKNeG0xMD9yqBQWGD6i196aHXTIf98Pg0IlQLJizL68ISkryQj5
	 JIQjz/uUsr7BS3klztoNDDuvttzGS5WUH/eTfcbPsPpwTneoU+6PDrQ/6h0ujAbRaQ
	 OXloMX5R0gNegBmYx1mYghfDXxWmJWdFPHhlQECmXV7g0w7JG6xJr1RiHESBPhYiv5
	 65JREG3OXGyqy6GyQoxzEEJEDpsdKW63m6AnfOQ/q3SibfGF40wLGlKIUH3gaeblBm
	 pV7MU7E7JcQ0PcTudHJrpJnWnVJ3Wh2TiPVY6o4ptGVQAYe5peu+1i/QunB4soj0YW
	 +jlPLAYOjC0xw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 688E480E0F;
	Wed, 23 Dec 2026 22:58:03 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id E203A6C
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:58:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id C85AD40124
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:58:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kflSPSjqG0z1 for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 22:58:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org E6AA44008F
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.161
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.161;
 helo=smtpcmd14161.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=nQJvYr0f
Received: from smtpcmd14161.aruba.it (smtpcmd14161.aruba.it [62.149.156.161])
 by smtp2.osuosl.org (Postfix) with ESMTPS id E6AA44008F
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:58:00 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gVHUxShgLFSE1gVHUxPwaT; Wed, 23 Dec 2026 23:58:00 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798066680; bh=aKX1D5tuWUQjd5ZU508Jskldaa0ZB4T2QvV78oHWv9A=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=nQJvYr0fv4dudSvrTZwsI1AOqJ8u1f6e8Jj3Xxgy+yyneFY7JVzdDcLKyl+FxUlf5
 DyvWUWFJC3dm4UJR/vloX2Wzay4tuQLzCDlvRvoBLqy2sBsu2ygvBwxYJ73JMRayjd
 W8BgV6Llsh1i88+0sklYrSaDbLIgkigaX6gmHPyKjh/GYiNowpqR/+oB02zFGR1qlw
 JE+ysrZaoHJg3HF0NCB5da5RmvbvvS+EZ2qQnJoZ+Sp+FEKtDfEaNMNDggijuB43VX
 nxknZ3Uttq/HAFIqmCCQQ/B6Cs+es5kKpqbBPTT/i6jZ8pQuNhaUODXjRzQbxPfB+h
 T/KlJskHHS8ag==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: "Yann E. MORIN" <yann.morin.1998@free.fr>
Cc: buildroot@buildroot.org
In-Reply-To: <cd5284e2829d69a71794d76b0f2046501c9cef39.1744229017.git.yann.morin.1998@free.fr>
References: <cover.1744229017.git.yann.morin.1998@free.fr>
 <cd5284e2829d69a71794d76b0f2046501c9cef39.1744229017.git.yann.morin.1998@free.fr>
Message-ID: <179806668054.962175.9636010913176178127@benettiengineering.com>
Date: Wed, 23 Dec 2026 23:58:00 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfDO01wogUe/Z042OJeAj6kAJPTNYAHIlRmv8e6ORhYZig+F729v2ZlYPKXRsINOTNH1e2Tf4MAMj3jNqbC/zR+ULZeXNWLpP16v4CDJhM1B7FC67zEmV
 Z9Dbokt4W3G/uumlpu6i7JJpJUUXORTyEn8W/9FD01Uweu03senLOtxyjwffpCXbdRUTRL3qiunZS0DsQlo1XW3sfrruJdOYIa+HxDJLLo1ntwhBZqC6nLym
 OqYSBMlJXzC0yxfUtEaL0dHzqZC9nRmOOF+VuUpwfb4=
Subject: Re: [Buildroot] [PATCH 24/29 v2] package/sdcc: new package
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yann,

> +SDCC_VERSION = 4.5.0
> +SDCC_SOURCE = sdcc-src-$(SDCC_VERSION).tar.bz2

I tested this together with the later MCS51 and device library patches.
The installed host compiler identified itself as SDCC 4.5.0 and compiled
and linked a minimal program with -mmcs51. I used a shared host
directory, so I did not exercise the duplicate symbol case with
per-package directories.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
