Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17F99606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 16:44:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=R2VOW2O7
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E1B504065E;
	Thu, 24 Dec 2026 16:44:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id X9FXdSmio0a7; Thu, 24 Dec 2026 16:44:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 8360D40654
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798130684;
	b=k44uB5lExQWlcCwemxEf58y2zqW9Udt2vZcHarwkYvRHpnuX5kWLJi9jF484DeGh6tzJ
	 RjB6PRuufNLRXqeOnDQRLxLG0l82ZrUWwH4p+4KrkfT+tykMLt3us2wjmpCmMzXPmvRBP
	 r/WPpka/ItQ8SzP4LvMPSZvro1qLx4Kb+h3pzBfbWiB0DSRNf7klaX2+RxWQwQxntwKX0
	 UHDViiucn6Bo9jhzY1QpfDtHzMsVD4838s8hra7HiiD8S37DfnDuZRPGUJ0NWy0CH8nAA
	 qmlMtUuHTQUrdQAnkBN4HOHX9tqOG9cKuvLf2+zXjlDHuctSD3v5yBkAcE8fAKqq74w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798130684;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=m0P83EbiS98XoLHrgq1vYrRuzJSt4avERFhV47ye4Os=;
	b=mJhCzv2zDWOQ2dDLs97RfuWKqm8xMBo0yqDRnXbBHQ/WpICaTrg15FzI5gFmbwkzUjfM
	 9uOiOJdrRApiUQ095bhYaxJqta/l++142h4nX5O5+M476VFnWbCpjtTyE0uOMCXcQ/ARz
	 UHipNkHN+Ouv0cZIiDL/IrUaYM0J4eigc/UWLIa+mDaUVQ7A36cdlDVXZf+IVXw40HSym
	 RubtwNsjuHgmvSnTfNakbPYiwWiymCHmLeCV3Ei5cPumUmN1SqTzhc5O+Q7ByAqFj+DPm
	 f/euIECmgyUZyMUU+eTt7TOOOFgO1yWqcLvohzbx8Lo1gHRdBuNVrSedUpJZvydlhjw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798130684;
	bh=m0P83EbiS98XoLHrgq1vYrRuzJSt4avERFhV47ye4Os=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=R2VOW2O72c4sh4OVfJhi47xiAybI94QKwyg1JGsPBLyS2PUGFXHeIt8sO3qk546h4
	 7qo44AHbhQF57zKIQR/N33Ji6x94tY1J/hjnA1ZP0MpbUD38W4mj/zidv6uDeWOV0k
	 vZg7nn7SannnhQOu66XcxW3fTTmPxZDf5mJ0BVaN0ZOT0W6BNxr3zqDQEhMzmqM5GD
	 Y8+MlgSeBzvmN19WjrEuYnpVvT6YEX/y82RpMZqb7zkOnC59ldtuWfkyQ9DxntVeIc
	 jprG92kwyZm+yOyYHLIFYXtH8DLGNfqKJplO13iFCHfk+lbSB1Sfadxxi4HJR68JRq
	 qrDShezrc6Ldg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8360D40654;
	Thu, 24 Dec 2026 16:44:44 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 683EF2F5
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 16:44:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 4E044405B7
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 16:44:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id e41QrO4PwoUt for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 16:44:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 4A6D7402CB
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 4A6D7402CB
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 16:44:41 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 727BDC0D61E;
 Thu, 24 Dec 2026 16:44:38 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 5053D608A0;
 Thu, 24 Dec 2026 16:44:39 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 28066115500E9; Thu, 24 Dec 2026 17:44:33 +0100 (CET)
Date: Thu, 24 Dec 2026 17:44:33 +0100
To: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
Cc: buildroot@buildroot.org, 
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Message-ID: <ay1L7mR_zGHm7E8W@windsurf>
References: <20260309070741.34152-2-chakrabortyshubham66@gmail.com>
 <20261223101119.2487008-1-chakrabortyshubham66@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261223101119.2487008-1-chakrabortyshubham66@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v3] DEVELOPERS: add Shubham Chakraborty for
 which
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

On Wed, Dec 23, 2026 at 03:41:19PM +0530, Shubham Chakraborty wrote:
> Signed-off-by: Shubham Chakraborty <chakrabortyshubham66@gmail.com>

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
