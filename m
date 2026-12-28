Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9344606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 16:24:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jx1LxE+l
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id BE136405E9;
	Mon, 28 Dec 2026 16:24:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5DYFXE1fZQH7; Mon, 28 Dec 2026 16:24:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org E9C9C405CD
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798475069;
	b=nqFjF17B3h8+qfsnVaW6iRNDW+Fk3YWo0hB2oSUmsC5OHGtOfyV5C7PRM4Xkt7sELATx
	 JX//jTDE0DjYqmfewCNA2BTRcijMF0RwsU4zbQtxJkV9YND5ZWoF3i9h5XfXShfXO7PMI
	 uSpx2/OVwCEwZinlECEDFEPeXRUtGuh22e+LfOPxMmYzKBWr5W4LBtDtImyGUpLLVikkX
	 1B2Wx1D2XvwDNQe9x+T0ySpFIaZL3SlGg+HqaM0YyXP1nQ0L1mvdQ0bItQeLDi+Uri2lm
	 jREvAMo+WMAwTQMkODoOC3/8KCwd5d4KlzaWZqmTS5rLY1VaBzxzB1rN7Atw5IbNQPQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798475069;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=y+c97TV+MT0JXJuHdcQ2bLJq6zVgKoC2XQu7Ct65sFE=;
	b=GxreAeIk1Xig+lwoBaTNypUfiH/Y/zNAtY4ZNjGhRpLztz4J17oEP3qNyWAiRJ4H//tu
	 4QjumjwgmoiwWbq9RTGIVpgyFDEmIRpuVzaTu6Fn/z4r60sDOvU10MsZA5F8GKPn9xHAk
	 lzK76dOl84XZT8vb4bs/nsxGeXGFWBdftIIxeAEMiNL/GKm7CrSwZj4ZhcMB5/27rehpq
	 ZEgUucPRlgPaAXbg/N4aWD0HJP2EQvrKDTUGt+GDZpktbMmjZcgzZQrgGB39bfBWsLRVV
	 KguQVuF+/zhryjJYFqV2BcErhE8g60WypOPlrJD43+l19JC3hSUhCYg/Wz+AFomXwtg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798475069;
	bh=y+c97TV+MT0JXJuHdcQ2bLJq6zVgKoC2XQu7Ct65sFE=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=jx1LxE+lK8G5OChVgH/e92grF1fq9RVIX2ijj5DUxtePfl8hjh0Lm0PZpvzGQ0JuB
	 GBmD27mOAUzNiFAXe+VeXnObt4umV5s7NVO6AqnN8tl6EES/KL98fkto6kvU2SWj0y
	 uZkPzFUWhoGLT+kaVQr0BccWqyIPhS2E7UYwzAsL/o7rsJewaVj2tT4DQ9TzrjOvoX
	 RRxlTbqwmN43D+y+r4KecM+qxLIO12aEIV4YM/pxXKqvV/E5sOhb/DMahG1F1og3vh
	 0PwGPBi6kpx4M11/Hbb3mmOZTRnMveC/pA8N2kXXzw8ifhvfA9Mps+kn96iRKhFd3p
	 zJd+GyMuxh9gw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E9C9C405CD;
	Mon, 28 Dec 2026 16:24:28 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id E15E02FE
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:24:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D33B580AC2
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:24:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fiE7cakwwT-w for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 16:24:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org D9D9580A88
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D9D9580A88
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:24:25 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id E46CB4E41B05
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 16:24:23 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id B40C460776;
 Mon, 28 Dec 2026 16:24:23 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id CC4C611550051; Mon, 28 Dec 2026 17:24:21 +0100 (CET)
Date: Mon, 28 Dec 2026 17:24:19 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
Message-ID: <azKNL3jm9KwPDaSI@windsurf>
References: <20261228170951.1736480-01-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261228170951.1736480-01-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/vim: security bump to version
 9.2.1616
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Petazzoni via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 28, 2026 at 05:10:07PM +0100, Giulio Benetti wrote:
> It fixes the following vulnerabilities:
> 
> - CVE-2026-160590 / GHSA-7xr8-23mp-36rv (fixed in 9.2.1606)
> - CVE-2026-160589 / GHSA-jph8-cmhh-37fc (fixed in 9.2.1607)
> - CVE-2026-160591 / GHSA-f7c2-f595-5frh (fixed in 9.2.1608)
> - CVE-2026-160592 / GHSA-jjw7-3x6c-rj82 (fixed in 9.2.1609)
> - CVE-2026-160593 / GHSA-fp5m-83jm-j4j8 (fixed in 9.2.1610)
> - CVE-2026-160641 / GHSA-5q3g-mrj2-w34q (fixed in 9.2.1611)
> 
> See: https://github.com/vim/vim/security/advisories
> 
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Applied to master, thanks!

Best regards,

Thomas Petazzoni
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
