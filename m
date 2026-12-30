Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0526606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 09:24:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=fai5kdTt
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id CB0F08083D;
	Wed, 30 Dec 2026 09:24:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id R4gb5FYcTw7T; Wed, 30 Dec 2026 09:24:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org F037180881
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798622663;
	b=TgnNFu8FRRgk5Qu2+sWT8yG/ZPW8JWivs/wJF8aiaLhncRx7wAyUB/opDxeXEGdBN5zS
	 kNctm4eCsiyH197AhthfIMEiSJN7zXDKWhF/XmRqp5MyCT/1CjJH1R97DO0bs2Byp1R+P
	 vZnY4s7p+gNq59AicoSThJ7p8b2e9tBCX+kXkDloVy8QT+QKh1yM/uvbQdPcB2eAN4vC5
	 t7+DYlmXsM51bwb6D/HTnwAqkUPETGC1OKTAm+fcSM3Zeefkrxto5RQE8ZCkZ7pOnl+h4
	 WcpVDvD2s61GRIg9ehGzb9LZcIV99NGwjae6estWXCIQZjNA4ylYBEirsnzzk57iTUw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798622663;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=qSOeTZ1cGPKhn94JsS9cEsZwEwWo7K8AsjoE5CHqWaI=;
	b=G/FraIZdFEaXGSDL9hvUcb4gTumbl6D+PaHrX+tRS5gbY5XSR2tj0ptRaUG+KeZnFc54
	 6I41zwXn3Laxi713pqHx4fE7v3+/c5VzdqgK+5+CbNVFaN5uxA6kMoW362IG0oexWxeW/
	 FLVc9lNfMN0ZXtTr3XPEs5q9+Z+tfWtQH2OOBBpTdkTLAt7farJiL5JTz8a6rcJC9W8H/
	 mErJWVluXgKdLfbpq3udIa44Qx35LvprZ4Ma7nlpidXRDtaTqdCurMCuLFzbZMf2BgF+I
	 GASCvr8Wrzijbi9aMY8wC9cJja4MjZi+kK9fBzKf8aWhRClxZ5sM53bNxwQkqCUv6CA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798622663;
	bh=qSOeTZ1cGPKhn94JsS9cEsZwEwWo7K8AsjoE5CHqWaI=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=fai5kdTtI6ZJUZuXCObwhY2VhrM7jT/eTechEfp3trZ5VK5xhVE+lJiJScQhvjP3o
	 Gds0hKVz58J0iZqo4X3AVNLveX0rD3wFfI6lg88Jp4ZzQmmC3tNhCUdXZkNMyvXaQs
	 nYvfLxPithmdm0Ao36Q2x4MmUMAndNLFhcUhBC9rBzfMP1IoJO/k3sHBfCnq9TdAL2
	 2ywv7yiDnhHWbV5AtzorFrYzqAEmEr5nzyr5WtR48rBC2LhCKK35uvSSdRpWhd3A6b
	 HzniALZ20sixTB99TFgri0gAYX2JxpymcoAcWxMKwQNcICnNOX79xCk1Pdtch5jEtH
	 uPuNAeP5N3Y2w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id F037180881;
	Wed, 30 Dec 2026 09:24:22 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 99EADD32
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 09:24:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 96B6080881
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 09:24:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NNYZhkjeSah5 for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 09:24:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 044F98083D
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 044F98083D
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 09:24:18 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id A5F944E41B44
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 09:24:16 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 6424F604C9;
 Wed, 30 Dec 2026 09:24:16 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 3DF2811550051; Wed, 30 Dec 2026 10:24:13 +0100 (CET)
Date: Wed, 30 Dec 2026 10:24:13 +0100
To: Lukasz Tekieli <lukasz.tekieli@mobileye.com>
Cc: buildroot@buildroot.org
Message-ID: <azTNt5KwgJwLAsXM@windsurf>
References: <20261201090030.2284427-1-lukasz.tekieli@mobileye.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261201090030.2284427-1-lukasz.tekieli@mobileye.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] support/scripts/setlocalversion: avoid
 writes to the Git index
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

On Tue, Dec 01, 2026 at 11:00:28AM +0200, Lukasz Tekieli via buildroot wrote:
> Parallel out-of-tree builds use the same source repository. When both
> run setlocalversion, git update-index can fail to acquire index.lock.
> 
> Use git status with --no-optional-locks to check for changes without
> writing the index. Keep ignoring untracked files and paths starting
> with scripts/package.
> 
> Fall back to git diff-index if the status command fails, as in the
> Linux kernel's setlocalversion script. If only file timestamps have
> changed, the fallback can incorrectly report a clean tree as dirty.
> 
> Reference: https://github.com/torvalds/linux/commit/ff64dd4857303dd5550faed9fd598ac90f0f2238
> Signed-off-by: Lukasz Tekieli <lukasz.tekieli@mobileye.com>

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
