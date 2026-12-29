Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F5FC606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 12:50:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=aBEUQGjp
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 24120403B1;
	Tue, 29 Dec 2026 12:50:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Krsj4_sTnaFg; Tue, 29 Dec 2026 12:50:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 260174039C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798548635;
	b=TJ32ben+IB48zoUEt2R9lXYunNHxqAx0alCy3TtmbRyEKSVqRV1Ymnf6uaVFIYz8LlG+
	 sAo/1GoyunQvdPHI1HkDaYBA+reaIsAGtewxUQDTDUFOKytwPFnZ7APaHU2GSW/9AjZTs
	 YWiLxlWGMnZh/uNVGhr+gUQ9N0xnlKFjeDXGQ7vLRyiBSenoM/0NVFOfJI6RoSj15hC7l
	 HoD4Pzuydcm0k7HHNtSNrAnSgjN4OLOB+heYkximPL4zbI+hs6YqRI+8E57HY/+a0h0Bt
	 sWWwJSOIIv8aJ/DeBt5Ury04TsHn7oz3kAoOtWx5DLB1TXar9Oi6mCUQRLZf0ek5ipw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798548635;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=739qRA51FAxApnZBK/niNQXVELRl0RBgz+8fQ0D4T1k=;
	b=Rz+JH1brHNWuKfJRrPAluxGa8GewJ6Itj78QiRcidNwXYj4UR+O8MSpiBEFuTZW6r3Cr
	 QP8QDZUdoWJ9DWg0m37vWHHDpTZBppVgS1LB4EJmLqoKQabrIS9TjEbFnnD778a9IelEl
	 g+jl2rxg9gOY3xjWSGIPNA6d5KZAV593xabGy7HCMaUIUeDWLTlSWb5XAMwecIHhFq2mz
	 CuXPNXE+Cg6oSQpbwb5M8nzC/F3VCio+B9/yKGUjnuWou4kPpGmVWc3MNOMUhISwzZFBs
	 HsXpXB1vlMcCAV8gatFCKfD/FIK7vvNxY22RUiOAsV8xf33vs5SSa7WusLX3ltVHU9w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798548635;
	bh=739qRA51FAxApnZBK/niNQXVELRl0RBgz+8fQ0D4T1k=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=aBEUQGjpWoku05k+ad60V/6Hh6UshX2yp5Q0ioxJAJDNVYP/9bW3t1ft/uvdGZk7n
	 xG2mgq9hObLYKFTuCHc+HMEBIYqGq0LR+YNqcGXQnmUDm/vwqIubqWny8V7brFX9ai
	 Kl868L5CKPuSHUfwBwtGmjWti6egZjdsjgwgRQN/m8r265H+8C1MH+ohgQwMdyf5QW
	 hFsHU6vFxecstmqryrj6nZwTU6/IOz4zxQKz0/h2hPAXrXpTWj6QAjU5JGZbRAWi+q
	 z0aDdmRNthoKwFtzP9vChzuRvuYSS/Zo1XXJL/T52ceBtKO3ggIAig9EzW3jmsde6V
	 c47YigA7t9kDQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 260174039C;
	Tue, 29 Dec 2026 12:50:35 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id EE1271A6
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 12:50:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D3E3A400CC
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 12:50:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KQCQE8fTUe-G for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 12:50:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org D2DFE4006F
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id D2DFE4006F
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 12:50:32 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id B8068C17B69;
 Tue, 29 Dec 2026 12:50:29 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 5C52A60772;
 Tue, 29 Dec 2026 12:50:30 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id BBBB811550051; Tue, 29 Dec 2026 13:50:23 +0100 (CET)
Date: Tue, 29 Dec 2026 13:50:22 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: Richard Vodden <richard@vodden.com>, buildroot@buildroot.org, 
 Leo Yu-Chi Liang <ycliang@andestech.com>,
 Alistair Francis <alistair@alistair23.me>, 
 Mark Corbin <mark@dibsco.co.uk>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>, 
 Kanak Shilledar <kanakshilledar@gmail.com>, Julien Olivain <ju.o@free.fr>, 
 Francois Dugast <francois.dugast.foss@gmail.com>,
 Thomas Bonnefille <thomas.bonnefille@bootlin.com>, 
 Romain Naour <romain.naour@gmail.com>
Message-ID: <azOreCJYMXLzoCgF@windsurf>
References: <20260925145521.54655-1-richard@vodden.com>
 <20260925145521.54655-2-richard@vodden.com>
 <20261223141111.3536929-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261223141111.3536929-1-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH RESEND 1/2] boot/opensbi: allow building
 against an external platform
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
	SPF_HELO_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 03:11:11PM +0100, Giulio Benetti wrote:
> Hi Richard,
> 
> > +OPENSBI_PLAT_EXT_DIR = $(patsubst %/,%,$(call qstrip,$(BR2_TARGET_OPENSBI_PLAT_EXT_DIR)))
> > +OPENSBI_PLAT = $(notdir $(OPENSBI_PLAT_EXT_DIR))
> > +OPENSBI_MAKE_ENV += PLATFORM_DIR=$(OPENSBI_PLAT_EXT_DIR)
> 
> I tried board/foo/ in a RISC-V configuration. printvars gave

Which option exactly did you set to "board/foo/" ?

If it's BR2_TARGET_OPENSBI_PLAT_EXT_DIR="board/foo/" that you did,
then that doesn't make sense. If this path is to be interpreted from
the top-level Buildroot source directory, doesn't make sense as you
won't have OpenSBI code in Buildroot. If this path is to be
interpreted from the root of OpenSBI's source tree, it also doesn't
make sense because then it won't be an external platform.

> OPENSBI_PLAT=foo as expected, but the make environment still contained
> PLATFORM_DIR=board/foo. Since OpenSBI is invoked with make -C $(@D),
> that relative path is resolved from the extracted source tree.
> 
> Could you resolve a non-empty path with $(abspath ...) before passing it
> on and reject an empty external directory? Please also rebase the
> Config.in.legacy hunk into the current 2027.02 section.

And it would resolve the absolute path from which starting directory?

Sorry, but this review doesn't make much sense to me.

However, the Config.in help text of BR2_TARGET_OPENSBI_PLAT_EXT_DIR
should indeed mention that if the path is not absolute, it is
interpreted relatively to ... (and I don't know, I would assume
relative to the source directory of OpenSBI, as extracted in
output/build/opensbi-<version>), but I'm not sure).

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
