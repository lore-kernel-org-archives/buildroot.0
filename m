Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9787A606A31F
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 21:16:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=XzFZs4iW
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 757A0808AE;
	Sun, 27 Dec 2026 21:16:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PBg3v5D_VHLD; Sun, 27 Dec 2026 21:16:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 9433E808A6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798406183;
	b=TPaXmvGxfHS1Ehpz9ElHwvS2waBMwmiMK4ai+fEjW541a36a3vr0NnQfGzudJVUte+BY
	 YpOqd77H1rYsxMv3xqDzO5cIjlg/FO9kbofBCtFzo+UEQ8x8+kJCWGPsW7XK/9mzUx9vG
	 Yd1VrU6zC9Fjy2mVUueSDntUphJF7ZBuEmWMe+WPFkAQHsEcpWbHEESV9OwqPnzn3batV
	 EhpyNGRjHis73Mf/6FjsdlJjR1KXGzWfpsExnMRML8SYWUgLfhA3qZPQ8sPvZm6pX85rn
	 W1FkJdWyLar+V8V/4Ebf6lQ92yfNCZTy7AXaEMAYJ8iJ0q5Pa7zjkcYBGaEGW3Dmq2w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798406183;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=+fu6+68QH1ahEE1rFVEOSRIfJb6F94GeT5KK+fzLEKE=;
	b=eP5pdnwPh7vS/YF6ZPP7uWaLBN4XyoJHAJo76c93Bdmw6VcxmTzSilHuFd2uv8qndHWo
	 e7xAj9qIvQpowlG5jFlmrsARcgp0J2uG4/FDcT+p/0nUfLRNCOpPXdEQ0q0eCVtXJiA5P
	 gFIKTO7Xy0eNRljURywJkZVCt2VpkksG+Y6aRljtyDdsmlX/z26HqP+8le3nd9wUrsl37
	 vtg4PerTZlCRQ6FDBxmBCS5Lt/trgwYwJndXAb/UwDGDLzdeBSfHueiX5X5QQjjCbZvx9
	 6Fed6nLr0IJEtmyjrZ+LXIKvgalfqd2ow+OfDJbWUFX4bfumfhW7Po6NpMQTMdvT9Cg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798406183;
	bh=+fu6+68QH1ahEE1rFVEOSRIfJb6F94GeT5KK+fzLEKE=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=XzFZs4iWg/zSgpRaRdW7o17943s5Vb/Rl5pqoOB6UKhAnEWQdquXmvcIHxeEy36dS
	 SuMP3B0MqXnlyAz8+qIbpW83RLws8jZsxesjQ4jxKcWDQ1sckU8kWdu002ni2vjBVH
	 RXl+Heq5oHszajPUhwsDq8+XB3qMk9IKE3GE133ANgMV5cyX7g1Ev3nWWXSikvOReP
	 9RR6h6mRWRksOPkiFv+e6ysoIHM4iJnQcw+Ocz7IEGBApK3shq4yeAcZjCBUzxupZD
	 7UcOGmD+zlK45EWhnBl4UYMytT+9mHDpsMib18Go+qI93rJSjV0Vr7jBOUrYHhSGcQ
	 AN15DPNyZLINQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9433E808A6;
	Sun, 27 Dec 2026 21:16:23 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 44DF4D3
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 21:16:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 42C8D40500
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 21:16:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RbHbYSYW8mu7 for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 21:16:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 5CA9D4040B
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5CA9D4040B
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 21:16:20 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id E968EC12D4B
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 21:16:17 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 1D89F604C9;
 Sun, 27 Dec 2026 21:16:19 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 59E6E11550051; Sun, 27 Dec 2026 22:16:18 +0100 (CET)
Date: Sun, 27 Dec 2026 22:16:17 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
Message-ID: <azGAHovNvjXDtLU5@windsurf>
References: <5ad95a75ead3b2637aeaf4241bf4a42bb9a2864c.1798207954.git.giulio.benetti@benettiengineering.com>
 <d1d5d16fe1787a5bdb05d8a560c8c653a232258c.1798207954.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <d1d5d16fe1787a5bdb05d8a560c8c653a232258c.1798207954.git.giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 2/3] package/esp-hosted: fix build failure
 with Linux >= 7.4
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 25, 2026 at 03:13:01PM +0100, Giulio Benetti wrote:
> Linux 7.4 passes the key type to the add_key() and del_key() cfg80211
> callbacks instead of the pairwise boolean, so the build fails with:
> 
> esp_cfg80211.c:2771:20: error: initialization of 'int (*)(struct wiphy *, struct wireless_dev *, int, u8, enum nl80211_key_type, const u8 *, struct key_params *)' from incompatible pointer type
> 
> Add a pending upstream patch to take the key type and derive the boolean
> from it.
> 
> Fixes:
> https://autobuild.buildroot.org/results/24839ca2b0eb3eee6f0af594ac16f8f54dde3524
> 
> Fixes: b13b064aaa1d ("linux: bump latest version to 7.4")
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
