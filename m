Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BD3F606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 10:56:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=k+tfi6uI
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B7A5B606D9;
	Tue, 29 Dec 2026 10:56:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NazHvBgbP2Tw; Tue, 29 Dec 2026 10:56:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org C55B9606C9
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798541782;
	b=QxH3P3V37V9SLkUvomHxJYv1FiB0aBwFJcPhowOHA0HLKBLRRz2iugb454WmjYCl5fEZ
	 N1FMFczErSFZ3XjBPasHej+sHZD9jJOFhAbbvYhL0UdYo5XAYHY4hoUSsvAYQM9K1hCgY
	 FjuhjdX1DtRQewGasvbTj2a7XbPm6A6qBQWPEBjleahujoX48aXa4lMTI2/deMQnx2mc+
	 ItI/hxordIzk+HlcWum9gTBkYqFZ1yk8WtQjvByznxzMv621KGPTKjdTh9TuNDQXQZd9V
	 f85GaphRA3uDB6kPTY7huzEawqokiPAyP/y9bA0+lxpU65lQJ5oj/tgwZGkPexyPQcw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798541782;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=gA2YTqJXekGTvIdT3R5b7oKCuxGRL9N7jzjj9wO+V/I=;
	b=HuV48yPPoaFzADURBe0z1m0BNb++kyETJYQF+oUiGhMsqtaF7bMR5STTe0UQY7h3mW2n
	 y55coBdHc0+bzvV5Z/Q2X2t10DR0tG1D0Wm4EMPbOSeEjhqlhmetJuDBXlKOVcNxsGGw/
	 kRHk5KCVee+bf2s+CB2ICdQ3QAjrhwKfeeFZMVIcytKA8UB5slD5UllrRSaWDsn0c8aeH
	 GpCXVvh5m2ZL4z2ZbYbmN1KE5zjO6zHonxB0vMFnXm76Vev69BTBSU7ztXaGcJt/xMukJ
	 xX5SJkpksp//E9pkDOT7bdR678Rlz9XXrh7j2um8kiy6Q/Vk+ELk02jU08deRz1cUzw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798541782;
	bh=gA2YTqJXekGTvIdT3R5b7oKCuxGRL9N7jzjj9wO+V/I=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=k+tfi6uIiP1OJmdE/7xx8GjNmcN0HRAw/ezTx18EhDQnYznfNh7mPvWL1zgPhyqmP
	 HWVLVgZTllBV5FZeVjNFUHeQ7uGxv/xVf23Wl+umNYClYoEDGAsJaIVMIdx0CFZ0cY
	 Cf4+L782ZFcctmNK9piMF9YSq/1RibvivGomNPgU8Z9RVIITNRfn2tROGGMV31cLeH
	 15A1/8rOWKtG1xjO6G4GKkAGfNBXIKDGstIJTG0SFoLKxzyKhhjSBCU2S1gg4WtqOB
	 rhd2MdhBBiKIsNmp+uXNA6RYLp+HLivcAnAX8fL/Zx5hyURk0vt1BFvBL26zZMaUmB
	 2MOKjMWxrZB4A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id C55B9606C9;
	Tue, 29 Dec 2026 10:56:22 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7C4E749E
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 10:56:21 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6C58A40336
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 10:56:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IQpivcKp8wuj for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 10:56:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 5A43440334
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5A43440334
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 10:56:19 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id E19E41A1C92;
 Tue, 29 Dec 2026 10:56:17 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id B078A60772;
 Tue, 29 Dec 2026 10:56:17 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 1593D11550051; Tue, 29 Dec 2026 11:56:15 +0100 (CET)
Date: Tue, 29 Dec 2026 11:56:15 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Gilles Talis <gilles.talis@gmail.com>
Message-ID: <azORt9Z8SGwIXjMF@windsurf>
References: <20261222083950.198742-1-giulio.benetti@benettiengineering.com>
 <20261222083950.198742-11-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261222083950.198742-11-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 11/16] package/httping: fix build with
 gettext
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

On Tue, Dec 22, 2026 at 09:39:40AM +0100, Giulio Benetti wrote:
> main.c defines _GNU_SOURCE only after including libintl.h, which pulls
> in <features.h>, so with gettext enabled strcasestr() is not declared:
> 
>   main.c:2061:42: error: implicit declaration of function 'strcasestr'; did you mean 'strcasecmp'? [-Wimplicit-function-declaration]
> 
> Backport the upstream commit that defines _GNU_SOURCE first.
> 
> Fixes:
> https://autobuild.buildroot.org/results/1e4ddfbfc24e9e19aa89e698b7d344666569d3a2
> 
> Assisted-by: Claude Code
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Thanks, but since when does the problem exists? Or at least, is this
also an issue in 2025.02?

Thanks!

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
