Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E41D606A31F
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 21:22:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=CqmtuS6n
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3469A6060E;
	Sun, 27 Dec 2026 21:22:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RoRuH8SOZZ7G; Sun, 27 Dec 2026 21:22:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 63006605F4
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798406548;
	b=U5cF94yFTBKYACeAJWXjvSFcJj4C4cpganNiyJ3X0/Ry0LDM4W54Gfh9V4YpUr8DotF/
	 VLM6vRpvhUO+3sIowsO4OZ6xo7LWulG7UxOMsXk+/fUUiJ/QvsDQRfJxk+WyDB9KN4rXN
	 wPwnoVHyy9gT7Xm36Ixh8EME7RlX0TSMkR68Fein3ObiFDW2ES++r86q8agWHl58gB9Xn
	 qzgv6qwLq0S77n2C+Hm5VbKH70aDWepK7B7rTOfA5i1YBZRyBYFfaZgXgRGRO46Z9LhqM
	 WYZkK5IB08IOpCMnCyt6kc5YxNUejah2qySKBJg3aSDdXJ7f9bLYXBzR+131nYLjr8A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798406548;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=GCOCDpZOcyuTRD/ATMW8mSyyr8Gd5ohjeL1v7x7TmC0=;
	b=qUewEyyRKREwy+pP207vPtKHoNWIOqyk8FBw6ZJI1YiVWb4jLS+OR35Vtm5FGP/cMhII
	 Fsx5EBmKQPC8Ocpy7f1HVRenMj0ROLnoACRSSiuPCnTbrhuj16A8dbArgZnumgFdXv/Kg
	 KF+vPlFcBn0EWvWiY/lVf0D5s0tKmcXAuseTJIpikkp1mq8GxSY9Thq9zVDFOnJy4ekfv
	 Nt4w65fBXVwsRtznO5x+khKK80i6+Tpdv4VduWVSmoz1EL17Jp5ouj2E+uk6FGrGKNYuh
	 W93CigHDarnNnH9GM9F0e31K7QAl/gZQMDL7gKQ5PyWhSoS/ktbkr9DsvsI/Qz6sSJw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798406548;
	bh=GCOCDpZOcyuTRD/ATMW8mSyyr8Gd5ohjeL1v7x7TmC0=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=CqmtuS6nKXQxV8l0yJwXxr8R4TFA7bD2j7EUPsmamslk8QoqM6s2sUordKTfM41Zf
	 IvvyMzjpfv2AXPZ8uTGUh6YesJ/eaQ5jkhoxBlobYz2J8eIWpOGDJ5Byj+ssnZ4jNK
	 uqA/RUXl0lTvTrVeaJKfOH0xAGOdFNWkwAm5lQLoHbTt8g8le8MW8D/SMqQBTs19kK
	 I1pj2+YHw9poM5D8v7eQenu0bXz6A2Wc/T+UXKHUEJxshVvbm+SQNPFW2sg/WXKge/
	 Fk3qKH4igBrByzNq+U5Zq4n5qqdNEPGxaa+8fINwlEMjc5zHadCgzRMbquu2qROSYe
	 2akqyx8ELITRw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 63006605F4;
	Sun, 27 Dec 2026 21:22:28 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id B91DDA0F
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 21:22:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A76544052D
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 21:22:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fFAnwhosmrmj for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 21:22:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 8D0914052C
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8D0914052C
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 21:22:24 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 66A291A1C67
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 21:22:23 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 3C0A2604C9;
 Sun, 27 Dec 2026 21:22:23 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 596E811550051; Sun, 27 Dec 2026 22:22:22 +0100 (CET)
Date: Sun, 27 Dec 2026 22:22:21 +0100
To: Marcus Hoffmann <buildroot@bubu1.eu>
Cc: buildroot@buildroot.org
Message-ID: <azGBidex-s2nPjk2@windsurf>
References: <20261212014904.2141294-1-buildroot@bubu1.eu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261212014904.2141294-1-buildroot@bubu1.eu>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/x11r7/xserver_xorg-server: only
 enable systemd-logind support if logind is enabled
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

On Sat, Dec 12, 2026 at 02:49:03AM +0100, Marcus Hoffmann via buildroot wrote:
> Fixes: https://gitlab.com/buildroot.org/buildroot/-/issues/159
> Signed-off-by: Marcus Hoffmann <buildroot@bubu1.eu>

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
