Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0322606A31C
	for <buildroot@archiver.kernel.org>; Mon, 30 Nov 2026 19:24:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=BXR0XMMq;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=m.gmane-mx.org header.i=@m.gmane-mx.org header.a=rsa-sha256 header.s=ciao2026 header.b=NbLmcLZY
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7D31140672;
	Mon, 30 Nov 2026 19:24:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7liODvuHICbY; Mon, 30 Nov 2026 19:23:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 26723406B2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796066639;
	b=oajwU9XgcLGrFxc0YEg+FJ6c0SldnJRwq4uo6QgfaY4u2d7rLA4fbX8Off/Hwbbc+KZg
	 1dQ4fYA8X6Jg+oNozdBHpcqsnuHp0WhvfyZ+fKRc9LxPjVqJWGs6/+xNy2VSwa+prd46c
	 5wfDEABh7s2ZO+MuIIPCxHakk559PfRKA7+UpIUbTLKGXsw6kFNCwdbf4DLUgsNPa1MKP
	 u+MdhuY/BienfRShu+atsBhHUvvXrmXZ4RlRvKZJ98ObFqsqZUAWYFB2abOjcJxRxXkbU
	 whXrn+xZXBjeaypr4h/bid2meoT1N9wHaS3G/h32tiWQYHWvFWleolkhXTs4xFDj39A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796066639;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:X-Injected-Via-Gmane:To:From:Date:Message-ID:
	 References:MIME-Version:User-Agent:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=dwSmaeCT5sf5i/Gk14HGL65wFXR47o+tvPcGx0lpjgE=;
	b=FhCQ+8053WOH/tN2/TRPVZozJFNFautjCeGQbl4nEaXtquIvvYkAWG79ni3JWrmJhBnP
	 13OQlarW+sYCI2WQcrwE0+hBJKC3ySdTNHxS5dFl1/XWfq75fSMQbG6pOOnXShIGuoZNU
	 SiaQOLEIUB9d//jgW3mqVBl/4h6Gdx6kKXQrPUJ6LxlgulSkNuFEWfVpfN7If1eIWMqlU
	 KY1FZJxkqw38sBSCjlPuooSjtuXAENLmsDDODJvOtMS6trI8/mCWBijqZjveSQMqiuLPt
	 r9DVx/zTjiTJTQ0F8owW4TSWqVW1tNlU3ye1dh+0Y69r6jj9hAjm2YHLErWoXrYzZdA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796066639;
	bh=dwSmaeCT5sf5i/Gk14HGL65wFXR47o+tvPcGx0lpjgE=;
	h=To:From:Date:References:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From;
	b=BXR0XMMqjxrqsTwcW6x0XFKM1jlt5P1qbA66sShQiYtkgCmQxoGxyVGmKMCU8rmfw
	 4ioZmF/iq+kOUsAJNPCoZRtjHQaNJ56qHcrNHKVHIlUjQFy93I0c4ncQ/kdDB8yJcM
	 DyJpJVG9hmAnM34ABPprVSYASK1baIa05rWsdL4TY6j8RzRZeka9XePE71FoiDEL2y
	 wQtTlTw1LArNPHLl6z1rCwePtYfix2e3F4BLv+3kYowH1qYElW3E+xqBLvyTs42wYB
	 RCmpv2R9bLc6zLQYQqoQcRE9EmKl5xdVx+6PBm+KYU46wDYVyLdSrn7NTrIc+P5NNe
	 JXryT4+yJl2Hg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 26723406B2;
	Mon, 30 Nov 2026 19:23:59 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 178A9158
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 19:23:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id E8DCD60730
 for <buildroot@buildroot.org>; Mon, 30 Nov 2026 19:23:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bZvAaxc6drRX for <buildroot@buildroot.org>;
 Mon, 30 Nov 2026 19:23:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 78BE26070A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=49.12.148.96
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=49.12.148.96;
 helo=ciao.gmane.io; envelope-from=gclub-buildroot@m.gmane-mx.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=fail (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=m.gmane-mx.org header.i=@m.gmane-mx.org
 header.a=rsa-sha256 header.s=ciao2026 header.b=NbLmcLZY
Received: from ciao.gmane.io (ciao.gmane.io [49.12.148.96])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 78BE26070A
 for <buildroot@uclibc.org>; Mon, 30 Nov 2026 19:23:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=m.gmane-mx.org; s=ciao2026; h=Content-Transfer-Encoding:Content-Type:
 MIME-Version:References:Message-ID:Date:Subject:From:To:Sender:Reply-To:Cc:
 Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:List-Id:List-Help:
 List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=kLTTwbNscSdwPH0xOxovswIhrFQ/P19SavW0srSmjhw=; b=NbLmcLZYlJlkRXyz2p+0mirf+4
 0JT0qvKuY2WresIzdBGltKGVky6t1L1v3vkc2BFOeCi8Bnbh/VIl3o8cUV+4KiLlUbHCXaHgf5wkL
 +9z6ahOacIvMCUEZWDuErF9ZD6GohvpSP1bZM+u7CLdG8BPW3ccLudjqF2czwHSNluBxR6UIeJhDc
 fLaRD2E57U1MaAQLEo+wNaPi9ImofNEqzbauAn25ETzW90AnslxKnZKGpZdCUI7L9XM+N00ArcA7O
 hc4+WYC2oeRetapdQAYTi/o1NEuf1KY+definJhW0cVkXsqR8jblU/DFIynAzfI/u+3h811Y1X306
 KRJklsdw==;
Received: from list by ciao.gmane.io with local (Exim 4.98.2)
 (envelope-from <gclub-buildroot@m.gmane-mx.org>)
 id 1xY6yc-00000006L3b-1LXb for buildroot@uclibc.org;
 Mon, 30 Nov 2026 20:23:50 +0100
X-Injected-Via-Gmane: http://gmane.org/
To: buildroot@uclibc.org
From: Bernd Kuhls <bernd@kuhls.net>
Date: Mon, 30 Nov 2026 20:23:16 +0100
Message-ID: <pan$6b9d1$d666feac$48f1baba$2dcf4033@ID-313208.user.individual.net>
References: <20261130142240.3859025-1-slaveze__21625.7497247838$1796048591$gmane$org@smartandconnective.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Pan/0.162 (Pokrosvk)
Subject: Re: [Buildroot] [PATCH v2] package/{rust,
 rust-bin}: bump version to 1.100.1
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am Mon, 30 Nov 2026 14:22:43 +0000 schrieb Sebastien LAVEZE:

> From: Sebastien Laveze
> <slaveze@smartandconnective.com>
> 

Tested-by: Bernd Kuhls <bernd@kuhls.net>

Gitlab pipelines passed:
https://gitlab.com/bkuhls/buildroot/-/commits/
b70a2c39091b75c96298d7bad89eba7c89ade913

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
