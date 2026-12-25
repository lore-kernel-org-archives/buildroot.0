Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ECD3606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 21:57:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=BnCfwnfm
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 689EC406DF;
	Fri, 25 Dec 2026 21:57:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id K-i3TDl7zdXZ; Fri, 25 Dec 2026 21:57:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 91720406BE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798235852;
	b=g970FWlX1dblfIKwYRVSfILq99LMr4aTUwCKqP0TgCacQ7FxLAi3MwF3XYmOEeFsjrOz
	 Nrfp8F2xaeickF0Lf1PPKOC0jf25T0nSbCFlaVhdEXvnF4ctpdRoiAk+m4nfvHEA3zO9U
	 BObZhBmgQCS8PuN7qmxxBtZ8+ZQPiCCT0k1MUPp1tfcxoQhQT+CwdVLVpbE/W1GiQszt2
	 2Nrw+dlwAjN6lNO6XyXPRNCiTTgfBi421T3nN7k9zArvKGLNQQh4Zo6L002T6KBhEetbv
	 dDNlIZ2+Liv+0uN875LaazGdjGSmcy1tknFQ0DtSvXyBMyI5M4YAvLNv89CZHJSuRQw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798235852;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Pyk928RBh/oCwkBnZC+1kj3hCzEKCqqRMAVdFkjJ058=;
	b=VxrLlMGW0RnEp6RES9v1hPQxHiMcKPwr0kYSdbtLLPV2/eyemoUt2+4wmDR6Zz9c3y6B
	 19Nx6wTr+uCGPhqr/EFq0aC37GKm3LS1UTPPYRT/ZbIvNLAtGJw2qNYy+tVEYLfhpYSWn
	 Q13c2PPGIpJjLwaq6alBFGM28R4f8yUr3DDnOn8KLXM4FBBF5z6YaiuEJGg0G1qD8wyBw
	 QIlglrToDuTY1c6/2Ity+i92y3cipP6TkIO5U/rnS6ddHWEdEYv1J6d7H3MI8Q7xjcASt
	 D+4pjaGLAsgwaUQyIqL+w+OFiBoV533cQlpeDOMz6eWFWSEr4LAGnzBWWna2Wfte3KQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798235852;
	bh=Pyk928RBh/oCwkBnZC+1kj3hCzEKCqqRMAVdFkjJ058=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=BnCfwnfmiHk5F6vqWJYoUnMlNRft0bc2vzzvvfLOY+wGlwho5oNaudEF92Gd94WE4
	 LcRIFgLSU87rNNaKb0WcJeCjgbVB8RwIugUrxtVuT1Ern1BwEzAEYZWoJcCt+sHZ9j
	 LobwlVImkOprHSszEu/P+NZQ8Ys1sYPGM9PCnf1Q0KedUvxlkJw5h9RKxCLTKH3MRZ
	 kKlviCKU61o44ZGtV4AIjsM3C9gRhF9wBq/y0idG/ysv+WmOx2fEuS/RuhC5dBrc+5
	 QajNgNgupKTgl0aBytNKcejnAXaZRTmctZsquG1TnspU851UBIrsUplt6ZPju6qXbe
	 ZvpVtKDUcOFyA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 91720406BE;
	Fri, 25 Dec 2026 21:57:32 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id D2B7A6C
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 21:57:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B8CA8406BE
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 21:57:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F5PJi_u2Pwus for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 21:57:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org D9E664068B
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D9E664068B
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 21:57:29 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 2214A4E41AC2;
 Fri, 25 Dec 2026 21:57:28 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id DA08B602EC;
 Fri, 25 Dec 2026 21:57:27 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id CAEB211550051; Fri, 25 Dec 2026 22:57:26 +0100 (CET)
Date: Fri, 25 Dec 2026 22:57:26 +0100
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: buildroot@buildroot.org, Jean-Paul Etienne <fractalclone@gmail.com>, 
 Kilian Zinnecker <kilian.zinnecker@mail.de>
Message-ID: <ay7mUpcpjf-hj4ba@windsurf>
References: <20261207181225.199487-1-angelo.compagnucci@gmail.com>
 <20261207181225.199487-2-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261207181225.199487-2-angelo.compagnucci@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 1/4] package/rockchip-rkdeveloptool: fix
 RV1106 packing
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

Hello,

On Mon, Dec 07, 2026 at 07:12:22PM +0100, Angelo Compagnucci wrote:
> The pack command of rkdeveloptool cannot pack the USB loaders of the
> recent Rockchip SoCs, like the RV1106, from the boot merger
> configuration files in rkbin.
> 
> Add three patches, submitted upstream, that support the RC4_OFF flag
> and the format of these configuration files.
> 
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>

Applied to master, thanks! I hope these will be applied by
upstream... but getting stuff integrated by silicon vendors is often
challenging.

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
