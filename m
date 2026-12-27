Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87BB7606A31F
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 20:59:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=CFgnE6/Q
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5B0A580881;
	Sun, 27 Dec 2026 20:59:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id eImk_N44ra4T; Sun, 27 Dec 2026 20:59:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org EFD8980863
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798405141;
	b=l2PlPSnYZNHyimN0qz3fP/tzqIia8n09zOPWxi9yPMeccTveiLIOKDedPvaVJ/q+okE7
	 XjQQyznmnqnKqnke3LbDg6M/x/yBJcUioSGa5xnvd+qodBN49TJpHg4B+gZBn/2i8ZP2u
	 H97Obf48mDLsazvxQIA0A91BWQvWEX+0m5LcjIr9M+FvvnWS6B7kevTlvF6NEk5s6ak34
	 /RzYSEy5pi+JvPHlj2SBfyOMthmG0zY/2Ag75lwX9ED0ogwDOJwQJVTkrheAcRbHVk3Gp
	 Ko4QfoFQgzF5qDRcza+zoLn0EU0Od0aYlZAaeIrBltAXkWti0pP3BOe7PEam2XYYL8Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798405141;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=AnTDr8T8NbtvegdpCUqsijXL7f4SkF/B3KhIDVNTUwg=;
	b=TNOyWYn2JgaIKDvwVb3lkMmdzT6gahCca6wqDtv/lgu7qBzzDDGHA7Ptfo2/HyLnp4x6
	 RSRxNE0zARi9B2OdiU9NedOZrx3lRS+lf0rLiHKy+Fdy4pe+WbBTsM541lahQSg1srwV9
	 1RVirSLKT0L90CeDOyUWjTT5fPACe3pnwfjYtcUlz8IZDqB+aV94No9Etyez6FXnfXk2S
	 oHYCwIO6tuPNQyOLR7rTsyyFaX3bpu4DfeQdQGZP3u27w2d0HLmUh2FTeuv2frqFR836k
	 RiMRtRH/wQN8wkUIOr0n8LuL3btAF+SML5yxeR5FvtgHXX66BvcPo4pB9ozdO3mdHVA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798405141;
	bh=AnTDr8T8NbtvegdpCUqsijXL7f4SkF/B3KhIDVNTUwg=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=CFgnE6/QAWzSppk1U8HzLTb3Malj7NKwSgmP5ROrMs7kfctd/ZOTA317myQjL9eKs
	 0HArvUXlkfV9LviZ+s9sdYEVrSQ3HDTX1IaGTlGc97bRwEQ+yGuDNR9nEo6jGqLUV1
	 rUmwyEf/pomM1T5jholng9hdhjwE+WafDa+l+vF0INI2vuQ38eCpfDqCWkNCOjPofF
	 lOzWT7Xw8kKXdfrogbCfnH/K3r86fooLX0GI8mYshMeN7oS/JwmfKQ9yC5uOPZE4np
	 n3dA1XU8GefWT11DxWMOrQmzMhfBAqY/UFj0ooZHX61Q2TnsMHwYazb5ZR7Y/oFMB1
	 8z2XJz+xy93tg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id EFD8980863;
	Sun, 27 Dec 2026 20:59:00 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 5797E43
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 20:58:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 3DCAE40368
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 20:58:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qAOHiB_3728s for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 20:58:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 5C9EC40367
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5C9EC40367
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 20:58:58 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id A5CE24E41AEA;
 Sun, 27 Dec 2026 20:58:56 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 749FB604C9;
 Sun, 27 Dec 2026 20:58:56 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 4722211550051; Sun, 27 Dec 2026 21:58:55 +0100 (CET)
Date: Sun, 27 Dec 2026 21:58:54 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, 
 =?utf-8?Q?No=C3=A9?= Rubinstein <noe.rubinstein@gmail.com>
Message-ID: <azF74WdGL6nho8Hd@windsurf>
References: <20261209214309.3307071-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261209214309.3307071-1-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/trousers: link with libiconv when
 needed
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

On Wed, Dec 09, 2026 at 10:43:08PM +0100, Giulio Benetti wrote:
> libtrousers uses iconv(), but the configure script does not check
> for it. When iconv is provided by the libiconv package, libtspi.so is
> not linked with it, so linking programs using it fails, e.g. botan:
> 
> ld: .../usr/lib/libtspi.so: undefined reference to `libiconv'
> ld: .../usr/lib/libtspi.so: undefined reference to `libiconv_close'
> ld: .../usr/lib/libtspi.so: undefined reference to `libiconv_open'
> 
> Pass LIBS="-liconv" when libiconv is enabled.
> 
> 0.3.15 is the latest release.

This statement in the commit log is useless. Feels like AI trying to
justify itself;

> 
> Fixes:
> https://autobuild.buildroot.org/results/034/034a082ecffbc41043e65c134b260f68f939b0c5
> 
> Assisted-By: Claude Opus 5.5
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

A Fixes: tag pointing to the commit introducing the issue? Perhaps
it's been there since trousers was added in Buildroot, but I don't
know?

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
