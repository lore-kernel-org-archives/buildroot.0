Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DA68606A68E
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 12:43:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=sD81OYUZ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 25173606C9;
	Tue, 29 Dec 2026 12:43:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id v9O8Hqfi3800; Tue, 29 Dec 2026 12:43:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 4916F606CA
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798548207;
	b=W1MLaiwY8/fuB/S6gAhoNWbfbXdUlIkpMFi5mNNm0AhA1e4JwBLr9sW3OJIXK7/slW+a
	 R3ltQIgCmdlSyc2lJJuRkMy7A45dcpYZghbjrrvVnVAYee32PMLJOHNolKQwypRI0Hl54
	 NDNqWlu80Gu0WCgrvaA3Ur96M5UXW9SaCoQRtv2U869kKoMkQv+8GA/545ITIs9HHX5H1
	 5fPceqXKojtw7RMKiwg3sRGG79nhDd4kVOh2AGyjTKhzFGRNPDbEsMXfiINE6qZFROJhZ
	 CSlPRB67VdO+5m2UsSMAHyHRkYMhfqrhoLr9OdnkpGiJFTebMFYOU3kZSZDp1TzyCOw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798548207;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=lKbWXzpafnj7WxhFTlzhy6v5rlisFr979t0fhlgqnvY=;
	b=aFsmvdQb1Jt2WJZKhg1A/T0gobgctitzljxLHcP3CKFkocDzONaXQefLx9Mgx5b+AEej
	 /8VSfiH+WO3ZVGGRCbFdREeZLHuSqzU8T8MA1pwB2vTdpG1ATlUnNFVWJ/9aCMj9L4ptP
	 zmgit6wgpoGOgVWQbeNgw7sA8UkHY3FT6AYzOxvfl+Kt4egap7en+WM7TUjt2KUgCS7zU
	 gWc1eOn8rkabvmmRCOZcdpBNVJEEULVfffK3sqSN5d9ZRr3nWr3gLVAr/Ou1BVtFaKd/t
	 fublgbd0DHbItPlo8stOgjVcWwHpt9TTAK9JDvZ1x8zzaPadvv7XDpHbbK6IQSnssMQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798548207;
	bh=lKbWXzpafnj7WxhFTlzhy6v5rlisFr979t0fhlgqnvY=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=sD81OYUZnAQ0EjPR1TE9hJ2ULRSfjcP+S46J8Qb1wicOitjZWhCNH9rZBVeH9RV32
	 Sludjj+h96+ez5otpg3e+8MtMuPIgaFgyUlOYXDo/4/kZ9Sb23g/0WUek6SPldhN2K
	 AUW+jxv/K8KGabRIJqY/y0vc+89t8SMF7cZgim8KIZjMH5HjXteRIItyUknjARfSO5
	 HejJHnRDLdWYjSebvNywKVfYrBagVGp7yKIcOezbM9YEYUMyGxTHqXQ4nUgyrPtA6Z
	 ELd6aUK8k3LGOIyW3FoiWZRmkMjxfWjuC4flCNqU4i3X69nvrvD8GH2BuFaEvBquAh
	 z0+DwWijTZo9A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4916F606CA;
	Tue, 29 Dec 2026 12:43:27 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 72A0F1A6
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 12:43:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 6143C606CA
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 12:43:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nofQpfC3hZk7 for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 12:43:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 619B5606C9
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 619B5606C9
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 12:43:23 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id F18E71A1C8E;
 Tue, 29 Dec 2026 12:43:21 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id C39D860775;
 Tue, 29 Dec 2026 12:43:21 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id B1B6711550051; Tue, 29 Dec 2026 13:43:20 +0100 (CET)
Date: Tue, 29 Dec 2026 13:43:20 +0100
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org, Fiona Klute <fiona.klute@gmx.de>
Message-ID: <azOq5IjLU6wE9aeD@windsurf>
References: <20261229115227.3169324-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261229115227.3169324-1-angelo.compagnucci@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/httpdate: bump to version 1.1.0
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 12:52:27PM +0100, Angelo Compagnucci wrote:
> This release adds a small NTP server (-S) and Prometheus metrics (-M).
> Upstream builds both by default. Add an option for each, disabled by
> default, so the package builds the same features as before.
> 
> httpdate now refuses -s in daemon mode and exits. Drop it from the init
> script and from the systemd unit: the daemon steps the clock by itself
> when the offset is larger than one second. A custom
> /etc/default/httpdate must drop -s too.
> 
> Release notes:
> https://github.com/twekkel/httpdate/releases/tag/v1.1.0
> 
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>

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
