Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09055606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 22:54:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=a4yTvOig
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D0DD76067A;
	Sat, 26 Dec 2026 22:54:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2IwiQTUkI7lh; Sat, 26 Dec 2026 22:54:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 09DBF605FF
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798325687;
	b=bvCR3Djwk8Ghh6OUxN22NRgJ5WmWIy9K34YR/pSjK5aWPeiuB3mHaA26LIojrspXQmuL
	 uget4QvRtcGMfGkepTs0GlYvGU3VHoVQlZT5X4M4kF2bmgXYKGw8qdw6M3Bj61z1iPjDE
	 L3cCdpxUCNn/1vmsgxlhVJsYW8hYGgsDekPdFM/Cvl6qA96+09NT6bKJHqMfJOCLqa8ji
	 TrPY4sHfxJ/c2JiCXx+dsxhitCDc3mjhxk8j24VGzcGwV45p1qlEO3wbZHAcaZGp6COa4
	 qk8GmnrCg5P0IaWKDJGgus+8knJuauI90s471fanTJXvW70eoXQekha+ewWJpVKfReA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798325687;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=V/zk0Nr15yq/bVW0+WeeYrCAggkmy1l/e+FO0SsGg5E=;
	b=CJQeNHOLHZrgnEMxOddcxC6lonkc3tXpwJcKpJg4jmiu8vAPUCiTiySQDSQK6vBx74u0
	 /z7NuLCMl1CjBEfp7Ns4j3CTlEe+TrT55qDSmnTjkaenxF3ifYD1k7wmHa9bne2bmKMKn
	 Sy1uHDZzdyklA+Th403FAvgbPN+E7nGNpFc4LI24t4ltflaBl53UHoSmQgUZUrfNgTyep
	 /kLHjQOFruLe6JffdASm1ktDxxj0kiVy/fSJ+DPh98Jy9EOxjdhX7mcweED28qhmczeef
	 /Is3DscdLn/nCdNRDHtHdwPhbVeL4Q/HVzAOAdBtwVIF4WSMeCZTizA9H6sTYzLLAug==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798325687;
	bh=V/zk0Nr15yq/bVW0+WeeYrCAggkmy1l/e+FO0SsGg5E=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=a4yTvOigGOpPy89duQ6aHCiFF+9zwInCsnGPwEP8j59GsTEBkx/lh/rkJbU8BFluu
	 SLHbiELy5mRrCW56BaifQK8VaUorVHzSg+Ggy0m5E5ZIRKgOI5cU4xFP0gG/h0pFA7
	 /OEhR3zrmRMVs7yOSSJ1m8JOH/ZD4LlsgbWZDJH+XEyBur5v6SWuf3/5DhpjOHsa4I
	 klVV9skYMqHbMEQJ7hdWkwlOV0qZWRxhhRioejcl+aJcuHy7LDNL7AVtmuDggu3fS3
	 t9gfSYY7vkZ18Wy8BjmucVkwN1ail9i6lTYZ5nPQgn49tnh9Z8+7rLPI7cFXrkmQ3z
	 2jIBEYMCbBvXw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 09DBF605FF;
	Sat, 26 Dec 2026 22:54:47 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id D589143
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 22:54:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id BBA274008E
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 22:54:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SlZikoKVSFYe for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 22:54:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 9049240068
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 9049240068
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 22:54:44 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 491C0C072AF
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 22:54:41 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 3BE6B608A6;
 Sat, 26 Dec 2026 22:54:42 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id C03A011550051; Sat, 26 Dec 2026 23:54:40 +0100 (CET)
Date: Sat, 26 Dec 2026 23:54:40 +0100
To: Peter Seiderer <ps.report@gmx.net>
Cc: buildroot@buildroot.org, 
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Message-ID: <azBFqw51uh9DC-HQ@windsurf>
References: <20261211120222.207691-1-ps.report@gmx.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261211120222.207691-1-ps.report@gmx.net>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v5] package/libressl: bump version to 4.4.1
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

On Fri, Dec 11, 2026 at 01:02:22PM +0100, Peter Seiderer via buildroot wrote:
> - bump version to 4.4.1 (for details see [1] and [2])
> 
> - enable 'ENABLE_ASM=OFF' for aarch64, fixes (for some combinations of
>   gcc/binutils/target-cpu):
>   bootlin-aarch64-glibc-old/build/libressl-4.4.0/crypto/sha/sha1_aarch64_ce.S:105: Error: unknown architectural extension `sha2'
>   bootlin-aarch64-glibc-old/build/libressl-4.4.0/crypto/sha/sha1_aarch64_ce.S:156: Error: selected processor does not support `sha1c q18,s19,v28.4s'
> 
> - add stack protector 'ENABLE_HARDENING=OFF' flag, fixes
>   "undefined reference to `__stack_chk_fail_local'"
> 
> [1] https://ftp.openbsd.org/pub/OpenBSD/LibreSSL/libressl-4.4.0-relnotes.txt
> [2] https://ftp.openbsd.org/pub/OpenBSD/LibreSSL/libressl-4.4.1-relnotes.txt
> 
> Signed-off-by: Peter Seiderer <ps.report@gmx.net>
> Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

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
