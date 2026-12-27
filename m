Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B7B6606A31F
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 21:20:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jqmQMaDg
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 48F42808C1;
	Sun, 27 Dec 2026 21:20:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pUuSOCbIcp2N; Sun, 27 Dec 2026 21:20:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 7AABE808A6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798406450;
	b=AQu8Z8qt+LRQy0Jj7Gdzwdk2uHtgllSyO8Cdpu2jucJ4fP02fz2dUN2VSbHUwHSJ4LRk
	 7KASPtTH61LiSNamkoDxfTl88xvZdQAw9LFUIdg6XDla1BWlt2K0sfuAyqutjac99yFoL
	 IlkAMCcVt0AZOJjLGxpB0mwKwayFNZRhY5GAT3APp8PY5dzn+cNyqKKyy169LoUdC0tYN
	 u5jfbAsvrHOG+BxFPLruVWyIrYQ8hV+77JWtjTj4gI1PvGmBWvLg/oh4EpBMeAdWcm3wd
	 OX3zCJzcoYXoDgkHhew8nP8+M2biQvmsnhJCFPOokXkcs/ejYJ8SvdbHctDAjvOgQLA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798406450;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=hnTh98OhNGjxhwXNAMAPyE02gzTYk3NuaPZEvpInTXI=;
	b=YeRaBvP0wgxgA+IZ7qlTooUbHngFFro218j97V+xSBwHdRZQDazuqBZuCMqkOkhbub6D
	 qkhWJLulq0ItPCj93fsLQ55zIZ1FpPv9ztMaVbEDSq07mzU+6EbghH5WOdNyqdEjWfVUv
	 utkdAJDfpdz+ahU6a6rOfPP2MKNyEW45BVvNSek1i0v4cktDy3fxBkD98EqeUHAJiJQnt
	 JPQTpPGX+pcMqm+7BSsYjXYAVLR3kizGAPNvoZTsL+TMwWpIfsEd8RIHn9izX6MvSiNxb
	 TBRZJ28mf13vWSY3ZCt9XNSeQGXFitbK/L0siyPuJrTRcvQv23VNoDAFJoGbU/4J8Jg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798406450;
	bh=hnTh98OhNGjxhwXNAMAPyE02gzTYk3NuaPZEvpInTXI=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=jqmQMaDg32Sk0ZwLFgIUqANJvNZYjQOD2kkj7YWFzcpzChAe4X+wSMBtIF1xEAnA6
	 oCBpdmwcuMUd5qoqeefA48V61Ryb597bLez8D61OIn29OWLsNxfMzBH35MZ3z1d96n
	 tTYGrzIAbobvqCSyiej/8+yGA/KEpDeoBD1ud0pgjcRO/3z7eIQKP+lzDGjTyz8aY3
	 0kKa93XJCnGKPxNvfAEcOqqy82ncfpsW2tr1ntBYeAWI8RQbedAWI9EcmI2/L7QC/T
	 01zCG8TKzUwIqkmdHLsO59lmKyCPk0g6O0srOvhCkuete0EYfIwo7o98tDgYRQdxqt
	 fB9719kUH44Gg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7AABE808A6;
	Sun, 27 Dec 2026 21:20:50 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 98F0CD3
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 21:20:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7EC8C4007B
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 21:20:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5LYOz1YbDsWl for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 21:20:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org A9ED640071
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A9ED640071
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 21:20:48 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 9038F1A1C67
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 21:20:46 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 5F024604C9;
 Sun, 27 Dec 2026 21:20:46 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id F1BA911550051; Sun, 27 Dec 2026 22:20:44 +0100 (CET)
Date: Sun, 27 Dec 2026 22:20:44 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Waldemar Brodkorb <wbx@uclibc-ng.org>
Message-ID: <azGBKcWTWuTnp2X_@windsurf>
References: <179813526693.2708924.5768226362976907467.br-v2-6@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <179813526693.2708924.5768226362976907467.br-v2-6@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2] package/libpjsip: work around missing
 uClibc-ng LinuxThreads barriers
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

On Thu, Dec 24, 2026 at 07:01:06PM +0100, Giulio Benetti wrote:
> uClibc-ng advertises _POSIX_BARRIERS with LinuxThreads even though
> the barrier functions are missing. Use PJLIB's condition variable
> fallback until toolchains carry the uClibc-ng fix. NPTL continues
> to use native barriers.
> 
> Fixes: https://autobuild.buildroot.org/results/602b7680012b547a3456021762f355f2307c5624
> Fixes: a266be923f5a ("package/libpjsip: security bump version to 2.16")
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
