Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F6DF606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 20:47:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Ne1jX1b4
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 55D4040A89;
	Wed, 23 Dec 2026 20:47:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KQSGEs7JalBI; Wed, 23 Dec 2026 20:47:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 81EFE40B09
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798058847;
	b=ZKcJpqg5/TXkLrb++oeNiSvyBiYpq4pRxeI1Z1hvATXpTrOuC8LitUFbc9O12U4h1U8Y
	 8dVLYzrfLvMLLeFNczVqUQ6hsEoujhFSa59dPf0zBgmJjDL1KELPo/Oc+vlR7URcw5hpy
	 rBicuUOU/d8GLrCnQh1AO95xG75yqDEjcPKuoDvc1gTteuYcMpOtW8r7CS8GVNnAWVc2h
	 Aku6EA1i5EA3mGCVfS3dkKMjAtwCimoRq7CgNzadBO9zE1DNpTI+t6Uj/8cqagbQGzvay
	 3pANldVH3hIsRPex5tttDbx7/b01chHoSgBUKrthY5yPexCSU8zKPDIgeuQYgOFY6DQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798058847;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=yyOK43FJDRPLJvguZj8zFxY2NklGyv/je0bYZYDWELA=;
	b=UvGmHRIW/jcpcY3dvGxUTsqy1cJWFiGcqfMlJ1Zf1gt8sOsN+sul0NPLvHxp23So1oC+
	 WISGVge7QCIoPkHrOSRnVJ6TRTVrzeK4MnvsqlN7mtzEtpEfBKn6x/MQ4VzaTbVxmqPnk
	 ieJys0t+ad89+D6AyY/ckO5m9f0rcFko4DsWuKMerUD7mouMRBgrPbcpY7SR5uuliQSLT
	 g5a3YyN6Lv18Fg9ynGKaev71DnLLzNRIUmr57SISCUStOwAbseQ2x3P2XiGsYuaYm7cJN
	 vte+lZPTL2/cc9FjylmAi9Ed4v60ddE6ZEvfLQeFVoFM8C2arjdF+pBw1eRtb9ReHjQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798058847;
	bh=yyOK43FJDRPLJvguZj8zFxY2NklGyv/je0bYZYDWELA=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Ne1jX1b40pev01ukobXU18cVokpPp7IzdoXKm2RPLPPrslrYChP5vlePYcNXwAVHa
	 7HOd85P35bvUZB/nmwqRdrqyewwD9xoqlrRT9ayfFWguXXO+Hu2F3Iz0IE9oFET+Lg
	 1Cg2mK6fawGvq0nmyB9b/3c/ifziCK0frQ1wU5tpB+DC9Q9bWXyKXMF/neuNLj/DS1
	 dIZGcBEMPmuwY34TQ3x9RGThpHwlOG3Il3mRnqV2fps9NeV2d8FmgaXeagkdol+7l0
	 bDTEQS+FoIEYf4p97PRoOmbfRXeuvFLy8HBGqzppQHFEfBka1sCnvG5JObBlz9N8NS
	 i+HXkKaUm5vnA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 81EFE40B09;
	Wed, 23 Dec 2026 20:47:27 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 23F3922B
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 20:47:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 1550540B09
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 20:47:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NYTQbd2-HsYY for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 20:47:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 289F540A89
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::13;
 helo=smtp4-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp4-g21.free.fr (smtp4-g21.free.fr [IPv6:2a01:e0c:1:1599::13])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 289F540A89
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 20:47:24 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.1])
 (Authenticated sender: ju.o@free.fr)
 by smtp4-g21.free.fr (Postfix) with ESMTPA id DCE3519F5A5;
 Wed, 23 Dec 2026 21:47:21 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Wed, 23 Dec 2026 21:47:21 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 21:47:21 +0100
To: Jun Yan <jerrysteve1101@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261216150803.14432-1-jerrysteve1101@gmail.com>
References: <20261216150803.14432-1-jerrysteve1101@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <473096e9adde68c8367808fe2ec4d3bf@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH v3] package/fastfetch: new package
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Julien Olivain via buildroot <buildroot@buildroot.org>
Reply-To: Julien Olivain <ju.o@free.fr>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 16/12/2026 16:08, Jun Yan wrote:
> Fastfetch is a neofetch-like tool for displaying system information,
> written in C, making it much faster than neofetch.
> 
> Fastfetch detects its optional libraries at build time through
> pkg-config and find_package(), which would make the resulting binary
> depend on the build order. Therefore, each optional library is
> explicitly enabled when the corresponding Buildroot package is
> selected, and explicitly disabled otherwise.
> 
> Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
