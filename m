Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF243606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 22:10:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=cu6wHgaY
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id A2AF940BF3;
	Wed, 23 Dec 2026 22:10:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Zf9u58Fw_ZDn; Wed, 23 Dec 2026 22:10:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org D5E7540BF4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798063812;
	b=jE0rOIhVzhPQFE4Xc23x+nU4JJJn/B3m6F1hVkp8/cQ9u4jwT5SC63LRqyw4IPPNmeXD
	 8WxhqzdU/bbtEkHFesIhlyuZIDDUcyebBAqJqOUR1VGjUXvIz2n8zyJT4H0HtfiVGgthP
	 eA7nJcneR78gB9PA2mdk8Y3WXgfq75O0XfSSa1f6MsK6H9pR4U32lgthwjPeQbcpAwV/2
	 LBT8uVNou48Yi77EPtRAgvSkLJc7dScRHg8MYPKTzsEDMvduCeHUSQml7X/1TF6P1NdcH
	 DKY/1TSynj4foERDWpm6d6NiCg6S1cosjEo8dFTIjmi1ZfN07gt0pF3GK6Cuba5QDLw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798063812;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=3rZn0lN//E8J9HaGrfboOj7e0I1zcMtwppgYj0Cp9As=;
	b=NkpRKUtJoYm7AlguI9s+dNBuVB3yeQcIx0+XgNgcyqt9Req6Rr0NrKNysBoOKQ/jeHg/
	 8IBThe7+nv0xufCKgBcC3KlW78Y9T0w5yPszWUUbSSS1K9f18DeYznTYu6/feapcf6ipg
	 UESxmzrnCh9Y7eB2BS4PFJRMKoSlItHK9YuAhn1RN+6uPbDtpfuCedRjF0P79mKkmHmWw
	 jJJPUKN1zDWDc2Fc971M88hdUVRNW6cdy6MwGEfSinv2ujpzhsM9iCKDtCTaKNXqt5WiG
	 zVmFCMEdL2Vhsw/fxUODGRc+NoWaPsL9lzgTHKr8LguM7cDIk+9WT7EAj5Tgsc/0aRQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798063811;
	bh=3rZn0lN//E8J9HaGrfboOj7e0I1zcMtwppgYj0Cp9As=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=cu6wHgaYPCsJOReSHJCDEt6ySci9kRhfYGwGXmMzqvFOwt7iyC3BsQsLMuXDOns07
	 vqGgWBEZf4IhbsMKrZ6Bl5NDfx5q4AcjHN2YqZwlWwEi7XCpUiQmqynJBHBCDDqof0
	 BPLm+9DM/oZS5zw8KWsSjOk3hH+IstXjvL6lH9riXmY1fWH5vsLypYy8ysCmVv2Whg
	 RKhj2fuva3w6dGamN0Tf6PjUOLHbJETdSrQVxkRFnhgJkscSw45ZXKfr5E1gapBenj
	 KhIjAg5f8h8+5jxm7d56gL2FssLr9YpRWVhDrZ3X/yftxCu71sF/fK1JmKFUGoSFwq
	 SpTsZqcffeW1A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id D5E7540BF4;
	Wed, 23 Dec 2026 22:10:11 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id EC34F2A8
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:10:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id C06E080FB3
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:09:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9ACHheA-tEr4 for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 22:09:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 9539A80FA2
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9539A80FA2
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:09:30 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 3E0311A1B33
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:09:29 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id F22246088F;
 Wed, 23 Dec 2026 22:09:28 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 6C218103C0F75; Wed, 23 Dec 2026 23:09:22 +0100 (CET)
Date: Wed, 23 Dec 2026 23:09:21 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
Message-ID: <ayxGdRAnR3z98Ona@windsurf>
References: <b1b07d25df0bbd4c0ad6d46f9f162bbf20d4d350.1798058051.git.giulio.benetti@benettiengineering.com>
 <27b7562d0afde9ae37092f1c524f7c68df2c0f9e.1798058051.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <27b7562d0afde9ae37092f1c524f7c68df2c0f9e.1798058051.git.giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 02/10] package/passt: fix build on 32-bit
 x86 with AVX2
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

On Wed, Dec 23, 2026 at 09:34:37PM +0100, Giulio Benetti wrote:
> The AVX2 checksum implementation uses _mm_extract_epi64, which is
> unavailable in 32-bit mode. Fall back to the generic implementation
> on i386, including when targeting CPUs such as Cascade Lake.
> 
> Fixes:
> https://autobuild.buildroot.org/results/627135c00d1ce984831868f22d3c52f9b5d99d84
> 
> Fixes: d038cc47cdf8 ("package/passt: new package")
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Applied to master!

> +Upstream: Sent to passt-dev@passt.top on 2026-12-23, Message-ID <20261223203113.3771982-1-giulio.benetti@benettiengineering.com>

This could have been a link to your post in the mailing list archives,
so I've replaced it with that.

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
