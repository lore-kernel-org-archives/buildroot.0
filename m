Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 790E7606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 13:53:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=G2bM+kwI
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4530A40B1C;
	Thu, 24 Dec 2026 13:53:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JNFTGb3_5D0u; Thu, 24 Dec 2026 13:53:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 60A2140AE9
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798120412;
	b=iARpQrp1iHpaVNlKyZu3O0yjpEsbvahWMIBnQmons47PJcMtLjbSwHTMibmv562NinDE
	 w4j3Q6V3HWvpQZnbwql7Fs+RnYdFyh5J9HN7gFPBZsJIHWSQChyqAO+S5Uenqli5ByDmq
	 soUkrE/mZe8PmScyBmatDS5wac6jpohwku1SsLQN3LzBG4jauX9srn8NFdSNmPnu5dyVo
	 nE5xdJRdPiuwgmm6S0L4p85n2kWf/UPDmEZdZCA/Qmy/XI3qoaI5IXMCyFM8skqHgHEVO
	 q8sZmuZr10JKkzzimimmuXLUqYoIW4QhxaJkxXzvqIVKVGF7jrKMhmjsOeeTCHRjq0Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798120412;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=v3UszmVUpxkwVKJkK5N1xRTeXf3PIkCLC/V72WdPpio=;
	b=SKHREq8l8SbM99mETeFs4lU/fH/I4dmoe42jLZRzQLYs1+RqQa/Z35sfQjjuyPDFNP3x
	 MGwcT6h6ewyCtDj2YOH7JB0DBj+ZQ7UKgvPRbtGoBFf2PrfbyUFu+NwmQtCwFGSUhhlT4
	 BdqZLFObDv3XYfyQ7anKVr5EBRb9ajVaRLns14GUY3KIIQdpPAYTkx/ZJgWE+cnuKrk8U
	 607QNi40di+QyjmAzAxuqUQNaf5u2sTEoE+ST4Ey5iD1+zHQ5WQFW3PMrvqh8Vpw9g9+t
	 m+GS6RaAyFONapObxjKFAk/xdTqZGvZT9sV/oikLRboOwHMA9iwT/hbfGfa3/3Uhayw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798120412;
	bh=v3UszmVUpxkwVKJkK5N1xRTeXf3PIkCLC/V72WdPpio=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=G2bM+kwIYvhqKBDLRmac0v2vWwD6+SXdNkkaTP+2D+69MKNPDVvGKzy9kPfT1/j55
	 jIe4bh1YGhe6wOICQclfLTSi0iUUq7VQTiDLq8857LbWC0dlMVZOZ/AdPEimthDkja
	 6utcv3DOMhT8NlGRCX8KE1dKZissXHDyieusxyyRk7//0Kh/tMLiNAZeOzjtW0A6rz
	 qsLXikAecoIwcVl76LnTCT/S48iDv9uF4klYVQpVL7f8soeXcezE6UBZn/rljrPn0B
	 H/V+FoBu64xC8hk08peQG0RDFUv0AGjYTCjFktds2XLm1kzrZXd8yEFUxsiokOOlI3
	 5BA9TPllk6rEg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 60A2140AE9;
	Thu, 24 Dec 2026 13:53:32 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id C31AC389
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 13:53:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A8F5780E8C
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 13:53:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jYwqaiBYp_dT for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 13:53:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 165B680E86
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 165B680E86
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 13:53:28 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 1AC231A1BE2
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 13:53:27 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id D5192604ED;
 Thu, 24 Dec 2026 13:53:26 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id B4417102F1ED1; Thu, 24 Dec 2026 14:53:25 +0100 (CET)
Date: Thu, 24 Dec 2026 14:53:24 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Stefan Hager <stefan.hager@ginzinger.com>
Message-ID: <ay0j0AQEfKarJN7N@windsurf>
References: <150a6b627427b1d822dcb7084471ef5faa2216e5.1798102464.git.giulio.benetti@benettiengineering.com>
 <74d1aee21f95fcfe3e1171bb72c8fab1e05dc0da.1798102464.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <74d1aee21f95fcfe3e1171bb72c8fab1e05dc0da.1798102464.git.giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 08/10] package/gemmlowp: needs threads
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

On Thu, Dec 24, 2026 at 09:54:52AM +0100, Giulio Benetti wrote:
> The CMake build calls find_package(Threads REQUIRED), so configuration
> fails on toolchains without thread support.
> 
> The only reverse dependency, tensorflow-lite, already requires threads.
> 
> Fixes:
> https://autobuild.buildroot.org/results/f31814f2528857f19faefb94838ff6899f77b809
> 
> Fixes: 1cb85a5cb1f0 ("package/gemmlowp: new package")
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
