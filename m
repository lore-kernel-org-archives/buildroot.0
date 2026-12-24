Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A056606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 14:56:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=inHvCT8f
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4F8B060627;
	Thu, 24 Dec 2026 14:56:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HjwR0TkyMnWe; Thu, 24 Dec 2026 14:56:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 558BE606D5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798124187;
	b=UvHk/x6zieLYWpwCXwFMDJtWqv0spXRwoXZqAqbMqCRIWeRQkky6UgsmCAXhaRlLmwZO
	 dERNCgVfdGEQHwdasLVMd8POP+bcbohGexWW6Oky2ryc8TeUiQQsGSHLd0iPPrZV9C7II
	 tIESq/Q+2GzgoJMbFMxfl3E3tlOQA9sUZ1nbLLg+oMFak5U+0LDTNv80+UN41qGs2gl8E
	 FLAdkqBcpdFTjVroTIFHVts4g0NcdEzcx1eb1vKmQI7k5JLW0Syhb/X9eXWcesmbJJBo4
	 IubHRIlLhK8sVzEf1m68tvqcmZGgy6ozjHA0cazcrOqLrmmQRWh6bL2JVHkts+yJsIw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798124187;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=vZlrp7eJLXiPwJCsqkFR/vE9OrekdHwEa/DobUGoZOs=;
	b=PtJXJVgFF3/w5W73Pbwz8+IKavGqTqLmZaHDMdOvUL3/RJmGzkf3XZmMIO2mxKlCwb0l
	 1H+bQGUE+DxM0RU5ul7pDmUkfCUa29OmwbVFYQ6ka00fJEUZDwMK09FKJmLLYdIx3LEde
	 +RLnkxp/E4n8yhZ/rMo20OASxH+Kt42+9b1igz9vJB9tGE//5jvRc0K4OZNNThKUJaAaD
	 LZHr6n56IIzSZTdYr3tulZcl7wWEOzQ6U3AaWHrr9P5qxECyPlnvHM06sB8Ti3qkoQh+K
	 RL/Ih7h8a5TfBsb1+4lHFAM3sPqx17bt97PxYjNLqYHxi8sfr/cvzociw5rt8Iw5FUw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798124187;
	bh=vZlrp7eJLXiPwJCsqkFR/vE9OrekdHwEa/DobUGoZOs=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=inHvCT8fC+CyxjjRE998SNJNsaBrYh06qKpxivAb7nw7ziUEviFZZeY/Bahq4ReQH
	 VsQJzYxPvmKFbhoiOe860Qay/s4a21RS2Foey4xTXlWG/sf8audyNASsmN3PVJDn/n
	 /V8CJJ4QPsV6fwzakReNe9eVng1WevV9t/a9EH6i5yXIwOU8HtuHuMhHLyOJEEdzwk
	 X8iQ/HA5pGget9s4z8HQ8ubIcoFNTuWaKGUnStCB6K2S2v8aGF+E514ODhHUOBQ//B
	 Muuz/X0Iu1kW+n+5NF7mDnVFbtaPYDV3DyvodooVDsPKuC5VmnkXdVi1oXp7xrT52+
	 RTvX6cws+sBRQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 558BE606D5;
	Thu, 24 Dec 2026 14:56:27 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 8EBA722B
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:56:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 805BB405F2
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:56:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 596avFOmw4GT for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 14:56:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 7303E403FB
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 7303E403FB
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:56:24 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 991FC4E41A91;
 Thu, 24 Dec 2026 14:56:22 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 69B4A5FB45;
 Thu, 24 Dec 2026 14:56:22 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 729CB102F1ED1; Thu, 24 Dec 2026 15:56:21 +0100 (CET)
Date: Thu, 24 Dec 2026 15:56:19 +0100
To: Jeffy Chen <jeffy12354@gmail.com>
Cc: buildroot@buildroot.org
Message-ID: <ay0yipWo8mRDCh8y@windsurf>
References: <ayxhDiItPBy79I-S@example.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <ayxhDiItPBy79I-S@example.org>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/python3: disable host-python3 pyc
 build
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

On Thu, Dec 24, 2026 at 08:02:22AM +0800, Jeffy Chen wrote:
> Target python3 already passes --disable-pyc-build, whereas
> host-python3 still runs compileall.py (-o 0 -o 1 -o 2 -j0) during
> make install. Pre-compiling all three optimization levels for the
> entire host standard library wastes build time, and compileall -j0
> spawns ProcessPoolExecutor workers that can deadlock on pipes on
> high-core-count hosts (e.g. CPython gh-105829, gh-158570).
> 
> Pass --disable-pyc-build for host-python3 as well. Host Python tools
> compile imported stdlib modules lazily on demand (matching
> host-python-* packages installed via support/scripts/pyinstaller.py),
> and target bytecode generation uses support/scripts/pycompile.py.
> 
> Signed-off-by: Cody Xie <cody.xie@rock-chips.com>
> Signed-off-by: Genkai Zhu <genkai.zhu@rock-chips.com>
> Signed-off-by: Jeffy Chen <jeffy.chen@rock-chips.com>

Seems reasonable, applied to master, thanks!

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
