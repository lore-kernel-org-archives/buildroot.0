Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9714606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 15:06:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=VcrrPLsN
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 989F6408E3;
	Fri, 25 Dec 2026 15:06:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id y1CL6foppTgU; Fri, 25 Dec 2026 15:06:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org B3069409E2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798211202;
	b=lUwfAHbleBFYH8FFly52/7yjIPD4rx+VcnhBEFRZ+YVNBQ8GwrMCfsjRxGNq2ZAG3X1W
	 GyC+74rLVaUpR/h83eq6DGr+AIMYFKXh7QBKHHlSndh/ZR8cDT2hFac08ZFzdGlkKQksz
	 gONBAuxeLDHJQokg9w466BkooJJyINM4sABwJn8KKzpndCaai5RT8xMfA7yZ3GKaQ2hiy
	 t040y/BPDKR2aRkh4vgTGk+YWkJRVCD7PSKVZ4dHvvlCnVp8YprB0/BaguHhU15bCG5gz
	 JhKSub/N9EHolrIztbeV0JMSZjZHPuk7oybvazqruLawPlEdxzRJdu0GXSpmQDDiLgQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798211202;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=3cqa6UN3+3bgk9LqhvqdekSy7+leAkHfuKes07abuW8=;
	b=GA1uppRwft7XGImOCJ377p5JpAXeqL+pjgdi494ujt5MoUv5M3kJGfzDE0mNXQcuBnzG
	 yorjK7fm0hP1hDTl+PnDxtft6wmMjzsPnDeTET+DuYu+JgvD3pMpKwZ6AAuNVvL37xJzU
	 4yfLRPxFPW4JOsB/gpSTsxlnTXlYSqDFNoPRNz/HMoF5SWc6nh2nJDWKchCpLpnaYy4jf
	 ZS9btnlw5kFvpd+J2DM3r79Tf0vbmjh6TDTxCCXfg5Y5RlytoupCJK3VbRrRWtmvGoxEK
	 VvT6MuBcEyHzer/9EBudK0zq/7DonHf0YNyWAXkoHbFJP4Htzy/jrHNu6FHcuqUeO8A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798211202;
	bh=3cqa6UN3+3bgk9LqhvqdekSy7+leAkHfuKes07abuW8=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=VcrrPLsNZ8+uDvZIpquJKLXxSmyPNml1MSDtqdJxH7VGxbpw5G2T+izNp4APYNSzT
	 LHkm1K2Tlk0A3UJxzryfqLUeRJJhYbk+S2Efy7VixLJm4kbyUxD/ySZUBk5IzXs1Jc
	 +iAHPQfwUveORUH1ugtyIJvW/yWJ8zqCSnKwXL5Z8oHRYzAch3gBk+FhdtzzEafPFk
	 NZxbVxxK4HXk3xVHFAdHdYTkl271wQfDHCab1pQ9z/xwGxn2oRQfQ8mK3yiD/ZXr/a
	 NYdQd6HASmwF/XCWGJEwCq/bgSjbFJoe2vpkP5Jv+q5rHz/IQ6GqUML8Ap+eyt1NLv
	 hEzHaQJ/c4yeA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B3069409E2;
	Fri, 25 Dec 2026 15:06:42 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 61CFA22B
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:06:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 53668409E2
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:06:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xh6wNsxZ-9Ct for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 15:06:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 82D70408E3
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 82D70408E3
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:06:39 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id AD2AC4E41AB8
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 15:06:37 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 6EEAC602EC;
 Fri, 25 Dec 2026 15:06:37 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id BB2CE11550051; Fri, 25 Dec 2026 16:06:36 +0100 (CET)
Date: Fri, 25 Dec 2026 16:06:36 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
Message-ID: <ay6GTBq-FspDQnun@windsurf>
References: <20261225102048.829656-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261225102048.829656-1-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 01/10] package/trinity: fix x86-64 build
 without optimization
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 25, 2026 at 11:20:35AM +0100, Giulio Benetti wrote:
> The 32-bit syscall wrapper uses %rbp for its sixth argument. At -O0 GCC
> reserves that register for the frame pointer and rejects the inline
> assembly. Let GCC omit the frame pointer on x86-64.

This really is a problem with trinity *itself* which anyone building
trinity (regardless of whether they use Buildroot or not) will
face. So it should be fixed in trinity's build system itself, and
submitted upstream.

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
