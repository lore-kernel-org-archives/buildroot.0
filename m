Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0276606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 22:22:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=bDJ0Ocu7
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id CC708606D5;
	Tue, 29 Dec 2026 22:22:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pTHYfMAHpFKX; Tue, 29 Dec 2026 22:22:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org EB099606C7
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798582952;
	b=dmdJP3ZO9v5vbmLBtXamtU+G6Q9bOPW5JVw6Z1ChDHU8nJB3RqYp9nhc8kIUYYyAAcib
	 4dnzVc2EM+Ti/dxu5fZerrrGTyLNW/8rvlvdHVhexUQFUJOy/GE4H1+TMfhersO2yamyf
	 CpNL4g8fpxJdZ4XkPhUp3LI6hMNAhAngACctkGy5TmMoCEIdAj7lbnDmZj0q9VcByDCpH
	 dwGPK+19918VHwyuFxSMQQxso737NNyvEeKuq/Q9yPhXe4bVLx/eippS1PryFsH8QwPGj
	 /Q7KONrnyMbw3vhAluPBdp4G5OEV4iv5z7gSOqGk4NQ9Xx1RnT9WgbOqjDtcxZ0m1Ag==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798582952;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=peyR2J0egWsICD5gJakULBBleiPiJ0ra8aXbUIQKtwE=;
	b=hTshD4NNjSAVfjAZTl3NUjGVa9kvkQGNehWVavEfA4WB+RnZ8sKbhOouwJLoTFtlXGmN
	 hmhWUVPi+GYCMJVtbKmlW1xrA7JCPKr2tea46r01F54G17xmtF8FK0C69hV5UdAcs/xzj
	 IAC6TPoJfDWhkB8BVPfn2A8jo2TPeo5xGliiThQ/oDlbAtub6P/P2xV+5fqulif0S5Cnm
	 YR3HUtBg7rfsea8j7HTe944eJUZqIIBIgzJz2ZOu4lOA1J33dsbiDMAwEwdSDysE+AKrQ
	 FmF1Nj0a/cEfxF/pREoiEunIm9WrVbWw/coVUt8qo+jKSo3txGaCkmKmitsn2hoO1eQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798582952;
	bh=peyR2J0egWsICD5gJakULBBleiPiJ0ra8aXbUIQKtwE=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=bDJ0Ocu7yd1u6XOKCGS2IgBkiFCB1jrhrmNg6vbNUo+XcNdcKvPMtf1+S/3YNjEYN
	 kQkoM/m/UWtZT7hqEjwHoPDdwyTui8TRo11nSfbUIaooAER/jC3uMGBgtZnTHcyToA
	 is8CRRaB1qPrAzsxqZkWa76LYDCd54b2zxqF2DJEioVIFVffwUwppSlwoMl2mZ2PzM
	 vOB9ux8m6+OqGhiojNN5i8YH8FXQBYkIgkqgXrnixA00F9bRGTwsl/n8w784zE7JMP
	 FIIni+fhZjJqXibG+V709kpJobByQ1kn8Qn8mCQHe3SURMSQY6WYnAEQ/luZ6deC/a
	 RfVLJOLtAVQCA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id EB099606C7;
	Tue, 29 Dec 2026 22:22:31 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0DB3F760
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 22:22:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E7C23808A9
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 22:22:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1a81QaGW1T_c for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 22:22:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org D9A3F80879
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D9A3F80879
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 22:22:28 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 0A1821A1CAA;
 Tue, 29 Dec 2026 22:22:27 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id CD3B1604CB;
 Tue, 29 Dec 2026 22:22:26 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 49B5611550051; Tue, 29 Dec 2026 23:22:21 +0100 (CET)
Date: Tue, 29 Dec 2026 23:22:20 +0100
To: Philip Molloy <philip.molloy@analog.com>
Cc: buildroot@buildroot.org, Massimo Pegorer <massimo.pegorer+oss@gmail.com>,
 Greg Malysa <malysagreg@gmail.com>, linux@analog.com, 
 Philip Molloy <philip@philipmolloy.com>
Message-ID: <azQyiYew30qPoSWo@windsurf>
References: <20261127151142.2983596-1-philip.molloy@analog.com>
 <20261127151142.2983596-2-philip.molloy@analog.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261127151142.2983596-2-philip.molloy@analog.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 2/2] package/adsp-ldr: install ldr without
 prefix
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

On Fri, Nov 27, 2026 at 04:31:12PM +0100, Philip Molloy via buildroot wrote:
> In the U-Boot next branch, commit 4b0ee21c408d ("Makefile: Drop
> $(CROSS_COMPILE) prefix from LDR variable definition") changed the
> U-Boot Makefile to call ldr without the $(CROSS_COMPILE) prefix. Since
> commit 943998e33366 ("mach-sc5xx: Generate LDR artifacts only if ldr is
> available"), the LDR artifacts are silently skipped if ldr cannot be
> found.
> 
> Drop the custom install commands, so the default meson install step
> installs ldr as $(HOST_DIR)/bin/ldr, which newer U-Boot versions find in
> PATH. Pass LDR explicitly to U-Boot, as is already done for DTC, so that
> older U-Boot versions, which call $(CROSS_COMPILE)ldr, also use it.
> 
> Signed-off-by: Philip Molloy <philip.molloy@analog.com>

I hope it doesn't conflict with any other tool called "ldr" that we
might have, but we'll see.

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
