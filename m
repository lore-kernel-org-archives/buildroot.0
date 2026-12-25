Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02D10606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 15:52:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=QiI00Gjy
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CB76180BCE;
	Fri, 25 Dec 2026 15:52:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id o7RV6yuBmo9S; Fri, 25 Dec 2026 15:52:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 6448780AD3
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798213926;
	b=dBJ2IjWOUeMeQu8DjwHYPX/xrC3Hr0XaNcZefG26COLhbNpZcubPqKdjI0r5Kgsc68wN
	 FpNrBskDQvAUAehtlcBpkbNU/FjlVxy9QsM8emQeLixtLQLTvgdzlEk5mHkGHSS9xZrA8
	 fMLeUcnUMPEvx7c4vPkc8JBUHy5Lfkje+L8KWhcnDLaFIqFi9KVPjc8djpKMSz65TPCRf
	 YVrPqPc1Sy4Nub93sk+mCjtItKOqlE/usavYuGQ2K+WPfBgTtoMgNK8i4swjAnvpTvUpy
	 4eS+CwwSILBd0PbfmcFEhHRC/OGs6JjGovnuaThSo/44N3N9N6NGtPtjTxhLSIuX+AQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798213926;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Q35EmFS+cYrFy+ecsdE+zU2sgsWX4LCVK73FlM+Xmp4=;
	b=Gta9pLp1LFIEMCZfaQ9yd1DUqL/KVGf+QWVrXE4eGZLw+1o+1LYFu6Rj//xalor3XSLl
	 MRR635J7OWrI9pNlFzRpzSn6J7BEQAM37kBrh2Y3leNXccbTriJF5q7EKSH2Bx7ytUT6l
	 aKZ1nhIhv8GKqTn6NoWbXFU1UiC6m1z7huzdxEXP/1NdbK/i2OHE9VrPycsfeSMhx93n4
	 wHKrnma0e/mM5J7EDWAi/pCdXVidy/8lvRZBxoqKf6FqqVp+ZZHCB1kXiOkPjTjrbj01S
	 aX5IcXCIMNaVFrv69FLoo3wno8lhA+r+HsotJxzr3mIJYpP1Bky6wJ7Ndmo7dSIfwlw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798213926;
	bh=Q35EmFS+cYrFy+ecsdE+zU2sgsWX4LCVK73FlM+Xmp4=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=QiI00Gjyf0jbwOaTYtVnbQ4kqjBH4XaTwB4nWTKVUrwXASqRxy4BErQDa6RpHBW7v
	 ewPWKPfnjuwFlJgL4ro/x8LpgWxqenkLHTPoGOsvliiUMVO82slP4c9utkchYaUkWJ
	 ucRxOqWwWgWM/4YMDekJqMw62VcUUZsISt6IFO6ul7/VYmiTvELumkVu9uzQ2llFX3
	 yR2CQxsiK3t712woW33c4344WUky173+4pNha2H5emsW4Vm7yepavYi0xMLiP0S+JF
	 26sIMpfDubXktdpLiuZ6LoIG/1inoE5QLs3PX6Ue189EbJZacH5ROYHXMyRsVtxCZ4
	 3e5hT58oFazDw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6448780AD3;
	Fri, 25 Dec 2026 15:52:06 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id BD77A2FE
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:52:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id AEA92400A9
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:52:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id j62j78b4iGRp for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 15:52:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 28D7840068
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 28D7840068
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:52:02 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 2603A1A1C0D;
 Fri, 25 Dec 2026 15:52:01 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id EF962602EC;
 Fri, 25 Dec 2026 15:52:00 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 9208A11550051; Fri, 25 Dec 2026 16:51:59 +0100 (CET)
Date: Fri, 25 Dec 2026 16:51:59 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org, Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>
Message-ID: <ay6RF-VqnMKyK02O@windsurf>
References: <20261216112046.3940878-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261216112046.3940878-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2] package/fio: fix build with libnfs and
 without gnutls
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 12:20:46PM +0100, Yegor Yefremov via buildroot wrote:
> Since version 3.42, fio's configure script requires gnutls as soon as
> libnfs >= 6.0.0 is found, and fails otherwise:
> 
>   ERROR: User requested feature gnutls
>   ERROR: That feature needs gnutls (required for libnfs >= 6.0.0) installed
>   ERROR: configure was not able to find it
> 
> However, gnutls is an optional dependency of libnfs, only needed when
> libnfs is built with TLS support, and libnfs 7.0.1 already lists it in
> the Libs of its pkg-config file in that case. Without BR2_PACKAGE_GNUTLS,
> libnfs does not use gnutls at all.
> 
> Backport the upstream fix, which link-tests libnfs with the flags from
> its pkg-config file and only retries with gnutls added if that fails.
> Upstream has an extra Linux-only condition that 3.42 lacks, so the
> patch is adapted.
> 
> This issue has been present since commit 215133c0fc28 ("package/fio:
> bump version to 3.41"), as fio 3.41 started passing gnutls to
> pkg-config together with libnfs: without gnutls, it got no libnfs
> flags at all and failed to link with undefined references to the nfs_*
> functions. fio 3.42, from commit 722c2f30ac4e ("package/fio: bump
> version to 3.42"), turned this into the configure error above. It
> therefore affects 2025.11 and later: 2026.08.x and 2026.11.x have fio
> 3.42 and the configure error, while 2025.11.x, 2026.02.x and 2026.05.x
> have fio 3.41 and the link failure.
> 
> Fixes:
> https://autobuild.buildroot.org/results/dcab5079f960434a8f54ff991aa879a6dd0e4b3c
> https://autobuild.buildroot.org/results/f8ccb70c47e871964af4d7ecfae686efd1d5eb12
> 
> Fixes: 215133c0fc2819f059fbb35071ab2e0987f5107d ("package/fio: bump version to 3.41")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>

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
