Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7D26606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 18:47:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=La/mAIz9
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8FEC6406A3;
	Fri,  1 Jan 2027 18:47:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kkv7gLPxDPpr; Fri,  1 Jan 2027 18:47:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org B03F54071C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798829228;
	b=a8a2TKROrp9lcESfk/eDEVQDST4tl2NxKLLAxoSomNb26lWkv5tqPaXIszc+V2e+YVNT
	 DAkrWYbBeN839OanhgIV+Lj1MZ1o5gfKwaJ6og27AKJg50uMLRIfK0vl+ITLEeSXQpRoi
	 KtkEblXsVsmM1AUh+ARoIGqqacsyl2D0Vlspyw66y0/FmE12naxs4ZvTliekRrSTjqnub
	 A3Sat48TI4sgN+l4UNPmXQyR4G6mRCWv5oPtzuDc5tlfxq9v6l6Yfq76a9mKfn0OSlsFc
	 OMTQtY8aQCDGwNrfF3vxzqw0eed86cVZvtZJm0rnIStDQQ4drKXTW9/Ld4CtDDJL09A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798829228;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=/SlTK2PigNMPrNnzmdgGARf5wQjHYwCa4Sd/gNDI2m8=;
	b=SW9OrB6GRs0chDVkt946IVHWg91d9m3L8dy4iOYvr0RJVq8PUnUZzDD9HIbol0EpBQdN
	 9JaxRP9IdSVM9WELY+H92SMHpc1rrcur+sX7Z6QXf1S7elchxSrbjDqAhPsxrLW9KMjAJ
	 xTz6Sd4JyGH+1B2w+/powaZ/CyZJQepmJIVkeg/sTP2Bd5So2QJhOVUq7X8htsVkkm1yF
	 h3CEe/8O3uQdlBEShh7+WGTSePcspnCMbASf3h6ojnyjwGWz5Teh1SBH/1E7hRvWR6+sV
	 DizP8dwSz9UpMD0ag29L6t3vXhCWBtYdmTFyUqswdGE74PNrO/g07a88emmArlfFkXA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798829228;
	bh=/SlTK2PigNMPrNnzmdgGARf5wQjHYwCa4Sd/gNDI2m8=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=La/mAIz98I4ADv6KtlCOugFFa3O2YpkqNhjB7CjLCOSktYC4EBHxvtAAIZci2N8QW
	 LzJfqrvn2pzKduojAO8K0rQGRbQY8VR+0fDMdnRfanowdgFLeg4CdRmldXFc5C+7Mr
	 D0q67UfmS0pMuQioyZwlAWrnj/o+psUtxG2UNtpf18ix/Q/LGW5ciovKDIHvbtToIG
	 nrACtYSHk9tl0aDmFlXgDdI5ZIBwDZJqW3UGWhEqKQcPgt+ndfDsDU4mPJsf971Vcv
	 /cDe8+FrORJP/OWhOKenIrx0gU/GKD8BHCcf4Xoogr3G1tC8qzULkuqgONHPne13hX
	 LS2gKANjN7JGw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B03F54071C;
	Fri,  1 Jan 2027 18:47:08 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 78F2BD2
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:47:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5E81E4071C
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:47:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lXNNHo-pWPsA for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 18:47:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 74B2E406A3
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 74B2E406A3
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:47:05 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 890FF1A03C9;
 Fri,  1 Jan 2027 18:47:03 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 4BEAC608D0;
 Fri,  1 Jan 2027 18:47:03 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 0E7BB11550051; Fri, 01 Jan 2027 19:47:01 +0100 (CET)
Date: Fri, 1 Jan 2027 19:47:01 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org, Ben Wolsieffer <ben.wolsieffer@hefring.com>
Message-ID: <azf0IzRy7Sgc0wFL@windsurf>
References: <20261117140934.2701307-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261117140934.2701307-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/ncurses: fix shared library build
 on FDPIC toolchains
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

On Tue, Nov 17, 2026 at 03:09:34PM +0100, Yegor Yefremov wrote:
> +-	(linux*|gnu*|k*bsd*-gnu)
> ++	(linux*|uclinux*|gnu*|k*bsd*-gnu)

But this new uclinux* will match for both noMMU FLAT configurations
(that don't support shared libraries) and for noMMU FDPIC
configurations (that do support shared libraries). Is this a problem?

If it is a problem, one solution is to use uclinuxfdpic* instead. Or
is the rest of the script anyway testing whether we can actually build
shared libraries?

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
