Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88B0B606A31F
	for <buildroot@archiver.kernel.org>; Mon, 28 Dec 2026 09:22:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jmwnOlmH
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5FAB380AD6;
	Mon, 28 Dec 2026 09:22:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 93yTkplTLDuD; Mon, 28 Dec 2026 09:22:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 8898B80A9A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798449771;
	b=e9yfTwBzJA1uRDUFpxlgtvvrLHGXHVTBM1NGL8uikOCGqcvGaveImnRZDeF6BjdAW2fm
	 1VlRuMkXDtWpxiXVIHkePLZFSqAQ2+syeZmMZngMH15gD5/CyVGF9l1XYfWIQCx9EeXt1
	 Z0Q3Y3oyDS+DgOVcoZj70elpWtYoDqa12kWr9HXzdmiRs6pbTtLT7MF+VbdhaP08S0lME
	 DHX1o6m62oxZG3DxT5RwRjASlkbR532Mn1pl15+lHz3xg/vx1aDwSABw7LkZJ1fSYVNoS
	 i7bzkHMlgqrGOCyO9esyscEDszyzTE2Aq7VfbIT7YHbCLCMNz/QqzgaWikPU4UOPG4A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798449771;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=3IETOLrW06sR6AgNkqNJSod15v6rXIy064yejKr+DuM=;
	b=RWpmvDq67ACkExxl9Lsr9cniaFsU8kmFyOjMadGE7WSAYWWxFoNU1aL437On5nvEVIXl
	 hyzldt4BxJOV97SbSj3pY85LeXap6JFfstUKE0QW8oDnD6tK9SaP8/V3y/C8z55zFRVUW
	 J7uq4VrwHr86Vs+I/1qa37MH1fzVm2wfWMaUEUvvEE02alghSkkGdkMUQNWKDcwsgGzXl
	 n+KbK0DgZzKpYFmqI+6VQcrIZ9pgTTgANobupoEaLYb5SSvDmljaawdEX/rlTbBakiWqe
	 pOaTrwnnrdQAnNDjWt3AmUWF3b8EvauFGvQelQoyEClJM1BtDV9GwX3cgNw20JTBpaQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798449771;
	bh=3IETOLrW06sR6AgNkqNJSod15v6rXIy064yejKr+DuM=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=jmwnOlmHpTkwBiU5E6XAcL/xsRz1kAdRSwYb1Mioy7lfgalvIVD8o4Z/gJx3iCYto
	 qg6Jf/dF2vt+2HtziwnOH7jidvvl/2QaQRjXlY5M3ef3qgw5oXRutvF2gU6euBsmO6
	 52NkSP/cuYwuFS+I8u04RAafQSe/H+aGk+HhKOfz0fcUbAOj/Yo5Es4Wj+6sbf2zM6
	 LiqYKjCORUcckY5O9fWsfWTPAqbX2luHUNzA0Zw93RtblIpsbDL6l9/L8rXz2FIngk
	 aDoMB+bjT4DdAWa2JEgWlTYmxflbXnE566es03q5d/CwkFjv2e711KOWVMQceeeY6n
	 8cV4NdBGCoqrA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8898B80A9A;
	Mon, 28 Dec 2026 09:22:51 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 75E1343
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:22:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 708A480A9A
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:22:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DKXF9HawT0P2 for <buildroot@buildroot.org>;
 Mon, 28 Dec 2026 09:22:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 693BB80A86
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 693BB80A86
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:22:49 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 232ABC12D59
 for <buildroot@buildroot.org>; Mon, 28 Dec 2026 09:22:46 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 4BD9960776;
 Mon, 28 Dec 2026 09:22:47 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 3294F11550051; Mon, 28 Dec 2026 10:22:46 +0100 (CET)
Date: Mon, 28 Dec 2026 10:22:44 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
Message-ID: <azIqUPRhtXJcvw1K@windsurf>
References: <20261225153608.1475408-1-giulio.benetti@benettiengineering.com>
 <20261225153608.1475408-3-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261225153608.1475408-3-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 03/10] package/libglvnd: fix build with
 LinuxThreads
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

On Fri, Dec 25, 2026 at 04:35:57PM +0100, Giulio Benetti wrote:
> GCC accepts __thread with LinuxThreads by emulating TLS. The assembly
> dispatch stubs reference _glapi_tls_Current directly, but GCC emits
> __emutls_v._glapi_tls_Current instead, so libGLdispatch fails to link.
> 
> Use the thread-specific data stubs when the toolchain lacks NPTL.
> 
> Fixes:
> https://autobuild.buildroot.org/results/1f529512443dd6406108b9103a2b2315daefa114
> 
> Fixes: 0378e2e5d9ce ("package/libglvnd: new package")
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

I have applied, but I believe this could have also been a proper
meson.build test (though the test might be a bit complicated).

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
