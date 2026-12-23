Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65209606A333
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 21:45:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=WZNfeBsL
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 36F0380F69;
	Wed, 23 Dec 2026 21:45:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ep85M-ZgvOB0; Wed, 23 Dec 2026 21:45:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 5D27580F4D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798062311;
	b=in117d9Md2uCk7oXGRN/ZO/hOvbyPu37vV5d8+aKaVeJ6sQTxVoAN9KJhFKpYeWwce9d
	 3fiK9aPi7qpTqd9mM4y43mQuayiMXWzJFOHbDBhVV/8/bMv4UKhX4CXa49ML7wI4eOgLU
	 Aw6kY5tDoiYQ1P0GFQzRyi941Jiw1+S1rOU9MrV/sgnQJITrAvD4inwP6ce2iwvNwkzeK
	 3eLlZz2YeiFq3OitZHhTtSl2u3TQEFQ9o3TlVKd6E5JLb2w0au5WIveWcqRSHOKzqWS8N
	 HYOKet5pz7kmgFmLWUBgqauxmd/enqi+yl53IrsX87Fbf8Vz2LuMSl/bNP2eBpjlWrA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798062311;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=YxIUXW2QHNgi9JHCBU9Xfdhag94EfF1ko9z7tl/2UWE=;
	b=Zw2+NWPLIdpPKA62qkr8nXIkpE5hVPhzxWSSQE3QpCYTPuxpStlk3CYdGigD6HpcXRCr
	 zumkU2ks5s24ihR7ttBa7guU/vaRoMPMyWmMy/a0sx7Pnv2KBv6dvCXmSAiZK9WWSX/NS
	 HgknHOgr4qexgXgHO7Olt2SM+MTW9ZPJ5lfYhSOpPvUwOl0Q5l8S66UZvZ7aeo1M04Ut7
	 XdUUiO/DwiufYo+2atofWWtFwvhXgeceZJHg4B5W/Abc2AwGKtz2gF1SOFz2ZmLh/jNEi
	 GRWP17fDdC2Q5K+u6O/POrekYZHmxAO5bObBO+NNX0LO/9TCczDQdGoDZkCrc0GozHg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798062311;
	bh=YxIUXW2QHNgi9JHCBU9Xfdhag94EfF1ko9z7tl/2UWE=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=WZNfeBsLPzupcF7bC1HAKoCY6OCWZYPBI81HbpcOzbVWPoBKWsnY32xRO/G+eZAxv
	 det7zE9RzZZT6ii3V0DhGkhicHfVzsrodPEmcJq9kY2uaZYKeLaTxjyh+wBK9t9srw
	 6SVGqZkSsUzDY+6Wh79/t/oUP274m0WIeC3ZpVJntzeTvG/d0jbOgab8Lxn5b/pvvf
	 muKRHks+ywvURgzg9V0//dc0eRIYbzx9JMUH5kgWx4AkTOv926PvWp0Zb7DqFPYrOF
	 clZAPtGkWop5tqDWsLRokywdl5EuRIei8hzgsC+N3ss7GK6OeWAal0c9mjTqbknLlg
	 oJd0yiwcO4STg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5D27580F4D;
	Wed, 23 Dec 2026 21:45:11 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id BD6602F5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:45:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id AF6C44011D
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:45:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id t38wqjfZvb5E for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 21:45:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org AE40E400E5
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp2.osuosl.org (Postfix) with ESMTPS id AE40E400E5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:45:08 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id D86F11A1BCE;
 Wed, 23 Dec 2026 21:45:06 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 9FC436088F;
 Wed, 23 Dec 2026 21:45:06 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id BF5AE103C0F75; Wed, 23 Dec 2026 22:45:00 +0100 (CET)
Date: Wed, 23 Dec 2026 22:45:00 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Fabrice Fontaine <fontaine.fabrice@gmail.com>, 
 Thomas Perale <thomas.perale@mind.be>
Message-ID: <ayxAtmdLrVpTB6GH@windsurf>
References: <b1b07d25df0bbd4c0ad6d46f9f162bbf20d4d350.1798058051.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <b1b07d25df0bbd4c0ad6d46f9f162bbf20d4d350.1798058051.git.giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 01/10] package/haproxy: fix build with -Og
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

On Wed, Dec 23, 2026 at 09:34:36PM +0100, Giulio Benetti wrote:
> The jump from HAProxy 2.6 to 3.4 brought in a newer bundled xxHash.
> GCC cannot always inline XXH3_accumulate_scalar at -Og, which makes
> the always_inline attribute a build error.
> 
> Disable the inline hints for this optimization level only.
> 
> Fixes:
> https://autobuild.buildroot.org/results/f34ad6005acb57dcadb5cf8713768f3ae8532c2e
> 
> Fixes: 05021d4075ee ("package/haproxy: bump version to 3.4.4")
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Applied to master, thanks! Is it possible to unbundle xxhash, or
haproxy doesn't allow that?

(Also: curious to understand why this problem isn't affecting our
standalone package/xxhash package)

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
