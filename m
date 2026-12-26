Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19C2D606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 15:47:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jaus3/n2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=np0Fg97z
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E853360644;
	Sat, 26 Dec 2026 15:47:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XngQVaI0Tekh; Sat, 26 Dec 2026 15:47:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 1B32D60616
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798300075;
	b=NiNpiukGR0X/qBQFOcqhVnC7U3WBnKodudptyGDaHhS16W5+HB0XLdpl8jfTrFiRU2Gy
	 4tjgl1CHsvXpvqQ8fSth7FbpxrCFanb/dPQnFSe1D0sdOan8XSa/APN2aJHmXeeSotFkY
	 /FD0fuNO0o7Ko7m5pq1+z8GQFEq/gvZZ+Cy+0f3kCeVvpqijA0a8kkvCXKaNSLlm3C7Sz
	 PkLVWcA60NidGUGD+dLEaExnIyoltlZaYWM4P4eQE6kGlASuZ4NLHhdvAm/lDJms2fBXb
	 Pm3CilmEvuCYlnM5UxLs95+IT4BbShxqjvayHWtDlYdQbJiUnd7qUq/VBnZy83gjPxQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798300075;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=TAIvNq7Uph7EiGdrqGyIoE5Jf5pLxsF+oec0tWF3JDk=;
	b=TX9Xj8XeADVH5wnDbX4/BvPF5vCZMGNf4bsUoefj8dgWlM8EXuQH0N1+rCoWDr/+G/cB
	 IUjLioipe80fBZiG1nziMBNOq3FqbS1qJpQZ9cdZOTIh+F7DN5yWNxdirAM2sHAVc/wHj
	 QfRmJRBtuczh8YEapOMhBanA8gYRnD+o6rJlkMWtM8PYye4Str8yTy6wtadtCr0kk40OF
	 F/zpt8HChXAT903kQOvy0OpEBO90C5nfXblv6eVdSOiGEmg02xbe1R/ps/rM+yt9xtLLs
	 GMiTD1j4legL/Q1dua8Q7fAUXabfPcqwymSo2c4o5aQrZAN9Fdy5gChwpQZdMhgg+KQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798300075;
	bh=TAIvNq7Uph7EiGdrqGyIoE5Jf5pLxsF+oec0tWF3JDk=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=jaus3/n2VSqF2iGvLsVwrXA1oT3fjEf9Xit5SK3j1P3B9qTIN+ILjgLU/SflOX9FU
	 IgJVKnojW0MrfNeMgu/CHstbWFrqGOCEZ3h6I01eBsPl1fi/LCRfK7R0yBGPzxvQs8
	 bYekH+GdWcCONZpkoS4MF9D6CnQIxHGFJfZ7hvtN2RuwgZEDAihNiFBEDfoiX1Uchr
	 vX5MPvfzGvyw60RjGEsHANRcD3grOMdO9X8G6B0QIyNnHMUsG0ap2NYKj6yQIbg74c
	 Mj9Ndr7Gz/wtQOJr1CUgvCt8ZhiaWW89fipCXY/NewB0rnE3sXHJAV3RwdjlC1JQl0
	 J2sKLG9LMsd5Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1B32D60616;
	Sat, 26 Dec 2026 15:47:55 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2111222B
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:47:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 12EA780DE8
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:47:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id g6JmF6x9P997 for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 15:47:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 422228089E
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.151
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.151;
 helo=smtpcmd13151.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=np0Fg97z
Received: from smtpcmd13151.aruba.it (smtpcmd13151.aruba.it [62.149.156.151])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 422228089E
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:47:52 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hTzqx8Dlyct6mhTzrxIaIQ; Sat, 26 Dec 2026 16:47:51 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798300071; bh=n0LNWIjai7rDkeW5n8ChcgV2GYr5VpwaqDS6qJ9P0NA=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=np0Fg97zUH1B/PmO4TgB/a0zxzV++Pro1RFMj1dclS0ySQdEQ6/JJDTFSqankakXZ
 ukTKucYgtx+vOqKQXVX6X6Of/5kole04LoeD8IJBRWKTKvBDmLebV3U5UNyS0nP2DH
 RtNvCKbuVkI/SkJwUzHJmXaPyJES1rtgeGOiea97r5X0q4d7VsXebzvBoA5osYuWol
 Hwd1fk78wChPtq0G/pU/07nfJV77D/iLgux8xLvQHnPPZvL2sTiz4aK7CIpxzT6IPp
 q8c9fUuHQ2arskM7KukL8lKXJg6hAR91oIdbFGWLXeoAU7kI8CaGLKTDccWs6+f41H
 euetvmUfCK52w==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: yegorslists@googlemail.com
Cc: buildroot@buildroot.org
In-Reply-To: <20261118080823.387880-2-yegorslists@googlemail.com>
References: <20261118080823.387880-1-yegorslists@googlemail.com>
 <20261118080823.387880-2-yegorslists@googlemail.com>
Date: Sat, 26 Dec 2026 16:47:51 +0100
Message-ID: <179830007187.3129963.10568342257832822478@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfJe9fyRJQzoeAFzZkEhq9Ze28Gqg63EuB4VoT1nUtjBoQeWc4hUB238IWV3izSJkMcmwDg8kiG3D+SdHsIdVho4Vk3yfWOl9Y4ZCnuyek5zS+nY6LiQW
 bI8srR8gmU12Bm1AfT9BPkgj4YMXxTg110BzlGt8A/lfEzjjdv+/FM3TKe/i6v07Ft3woBqPFwknU4a9BbFG+yIoq84ZtzlfO0fcnfpAvVzKWFTv6PInZVtR
 CndHhhM6YerC05bC7lzXtIN2uQ55rnWsIBrZNlW+rZA=
Subject: Re: [Buildroot] [PATCH 2/2] package/uftrace: enable on riscv64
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

> +	default y if BR2_RISCV_64 && BR2_RISCV_ABI_LP64D

I checked arch/riscv64/mcount.S in 0.20. It really does save and restore
fa0 with fsd and fld. In my LP64D configuration uftrace became
selectable, while LP64 still kept it hidden. Have you traced a function
with a floating-point argument on the target?

Thanks,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
