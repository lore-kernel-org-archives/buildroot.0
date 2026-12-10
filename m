Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C708E606A6BD
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 14:22:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZSuYH9rN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=GG8NaXYd
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9968281FC6;
	Thu, 10 Dec 2026 14:22:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Xclwrik63FX8; Thu, 10 Dec 2026 14:21:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BDB3B81FAB
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796912519;
	b=QZZ+1etvHoAjby+c+hcPb4akGYbceRaN6ZsNFrW6jSSiqcdvLyBsYPb6abG1zEWhj28g
	 q2eP9hAgwDLoe/f4wrMLiGM2Ybnw1LoCHNu+nPpW/sggVVBdOGxDDg1HyBbQBxkpsAloQ
	 pqzg5wEKfS+NgXy5dLBLAgm6P9XWWSyc2slxRReQqRovGRGzgsWYH7FVXePWP0n4zQYmB
	 h8w86iMMp1v4ztqoNWpjneFZhe/Xq9sApDH2dpeWWs2z3ky++DPn726T/k0RkDuEgSndc
	 gdHPbuU7Rp7oUrGVhW/KusGo5oEIeINZFuKrT87+aIUWmuEFeyxXtBJNIauhsGKP+8Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796912519;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Zr/cF1U9gCLaKIOJJYglrNrvQ4xfIXxDPrN7thxrO2Y=;
	b=E+Gj08DPUcPxGLR2dY+wZG3ePnKZPVLKJF3jiDkMfHQe6HS5icXoLAatlKS2tH6YllS7
	 keW4TkrDdz3PhYAGMLjW0NGgxlaAyVfJe5fYoGyy5u2DVRARmVT/VtDh8+c/mbXdTy4mw
	 g7qW/YZFhXyRBYbqUi16Fa25aDMGOVppeB+gcT8H+2/BGgZcp2M6+a/Jau9xoQuBYl5y6
	 UirBXNeUobPgBNOm65XKX0j672W1711vaoDI2s8fI/HF4UiJCRcua3uMwSYNkJccnmTke
	 kH4XbbzlQn689QrSUd3LVHXn+hMxNZrhPb6IMt25dcAqVDaD7nZs8kH11Ley7/j1A4A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=GG8NaXYd;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796912519;
	bh=Zr/cF1U9gCLaKIOJJYglrNrvQ4xfIXxDPrN7thxrO2Y=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZSuYH9rN3B8CWZxlSDLe4SmuZwx5IaoxYUhNpexEwcAIZN+akf92VD5B6pP3daysO
	 NK6VOXdWYyfRBFqrlInpmIMILItZUg/vyTVumwIw2bJSsBEDqMOLMs3NYNDqS35NEY
	 bqVlwzkZTSwxQVbD+4he4Yj70ofxjMQxv80kAHbOYHHK2l3jDQKh/pLgYEJDL48n80
	 m4H+Khou+h5QG+2opjIBMuQHDseQZHT7An7HrkAOYUs+kXsuScjy+KP5V0y2k6RJxT
	 moCrti5HgVeIiHtR1bToMWI+fYtyzXTUp7aCoNe02lsc48HI20c0DhFcJKHzRSTkc4
	 O5yQ7zujzKQ9g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BDB3B81FAB;
	Thu, 10 Dec 2026 14:21:59 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id CFDF62FF
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:21:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B535081FAB
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:21:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fEOpGyK3-Vup for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 14:21:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 250B781EF0
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.133
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.133;
 helo=smtpdh18-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=GG8NaXYd
Received: from smtpdh18-2.aruba.it (smtpdh18-2.aruba.it [62.149.155.133])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 250B781EF0
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:21:55 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id bf1txAG5CFYYXbf1tx422A; Thu, 10 Dec 2026 15:21:53 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796912513; bh=TY7Admyp8DpObocj3e8qG+VVbA9xz9PnfQfXY+Uj/cA=;
 h=From:To:Subject:Date:MIME-Version;
 b=GG8NaXYd4mhfdsgY53ImMLnVb7lGyxV4kkeaaRj2nnZJ6JdjthOkXuQqmZFwgqAvR
 QMIZ+WVc5dOINYZiI2F17w6Ae5FuD2N6UQE8ZmTxWrWitxdOrCxdEPeBH+AhM3Upg3
 0gLLNg1WlAvhYWBQaGESVZBRKf9hmdVJf/dUIHTyXRp1VHzLi8M1r5qyXPFJlEW30K
 1m0JBKVHFGS2hXbweP4V2sfA18E83kiOKP9aSUdFnpAh2svXkBeHipq9garJfUOZUs
 ZZwlROHzJJ7PBPDE4kPGvsLpWUVJR9teUu7nwEJHDG96+0eYS/JhmYihItWBoX46Pb
 CvRG96OvbW+2Q==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Michael Nosthoff <buildroot@heine.tech>
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 buildroot@buildroot.org
Date: Thu, 10 Dec 2026 15:21:53 +0100
Message-ID: <20261210142153.1427263-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <2d6af2ba-8770-a909-53ea-3a39da33d648@heine.tech>
References: <20261029140215.181385-1-giulio.benetti@benettiengineering.com>
 <2d6af2ba-8770-a909-53ea-3a39da33d648@heine.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfBISWybnRetiGQNyaM7Wihpqm03uBfODiGKnmlJu/NsF98PgpPtBXbJz5jmN2qP/lzQ5e9na2u6M5MNAUa0gbHzt7ud6DOM/3zmNWMhtEpc6EBp9nDQz
 +zzA+3F0u7LadalMkJ6CUhcjXqW2ESu4Qgu9mVMMlsfTVqaP2D5RHsunQStamwBo/q6jQkzmJT1Q5lIuoGjZHibCsKOi/T7QhuIVPT0frYigZU6x81X3J2JD
 6KRO+Li0nsJYnG9Ux4XBnYwv2VfV2yOOxXmFeLQbsABFYPyGOWI8byPn5mxUV0/UxekcmnZ0CzDa9s0gcMDP3w==
Subject: Re: [Buildroot] [PATCH] package/harfbuzz: fix build failure with
 GCC 15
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Michael,

On 06/11/26 14:42, Michael Nosthoff wrote:
> The issue seems to only appear when BR2_OPTIMIZE_0=y is set. With the
> default BR2_OPTIMIZE=2 the build succeeds.

Thanks for pointing this out, I've mentioned it in the commit log of V2.

> I think we should also add
>
> Fixes: b82efddfa9 ("package/harfbuzz: bump version to 15.0.0")
>
> Tested-by: Michael Nosthoff <buildroot@heine.tech>

Agreed, V2 adds the Fixes: tag and your Tested-by:
https://patchwork.buildroot.org/project/buildroot/patch/20261210140845.1421802-1-giulio.benetti@benettiengineering.com/

Sorry for the late follow-up and thank you for testing it.

Best regards,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
