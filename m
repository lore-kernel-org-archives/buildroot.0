Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5733606A31F
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 18:28:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=sF1BCLgR
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7C56E40713;
	Fri,  1 Jan 2027 18:28:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 95QkDSQsdYEN; Fri,  1 Jan 2027 18:28:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 948814035C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798828106;
	b=LYHvrDLQ4ehoF6ATf27R9ppNluKBrGpsChB8vRP5ommGqCXnTZAoBpBaFxWWvbSWTW/N
	 yWyOJ7a1HLSqWbYYce2l/30DzlZXIfnDZ36y3aqxGlv5G+NDEVHzhRP4dWbMiLTZYy0dk
	 6mgQ3nAC4s0eJASdbgb7APZ2Nth8pTu18zXOLuRuDjxGbCdlARk3dYzUIWuI88kyCxAWs
	 oXLTNf2aCARWOeAuSwDsTrfglDk3mu5Yo5EZD60RnJ8QgicR5zvxfwyvcllOOwU82KI1w
	 vZBydvVoCO+0T1gN1jnRkeaZET6lvNCklx84o/qoUcB55EZUkElvHiTcMevsT3wwR6g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798828106;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=Q9fc9CPxxknKVfSp21GnbBxl0BErsiKLkPiYst5Cafw=;
	b=OCxlUB+FEyvERxlL1dGfWzL7SZ7WfgwEqs6z/1elr3XKXUYKsJ7FvNr5EWxsdGtMDd8n
	 qnKw2oBqD4RPstmEGW9jk7qpUVczvD3/NkhkUmtx5Zr6GZlvQT6JegNaTsuPQIgoNM8cP
	 ySV74gtMtfprnAvKVVVy5MA5Hl933MiiCicyXcLRjgeyu23D523HaGRv5eABJnEF30Y4y
	 OSPapMq01NKaMUaOejP2ebEyoDsi9Pl6p5cTnWiVFAOdNqoE0+hUgQAValsbMg7dznpR+
	 xxzcqyzxvNyMF6idjxXX9DorASWBzRyOakoXDtqEMw8a3boLnyI1LDvkEMXU45vp3Zw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798828106;
	bh=Q9fc9CPxxknKVfSp21GnbBxl0BErsiKLkPiYst5Cafw=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=sF1BCLgRgmZx1F2TtKgVNUBxX2Qam8WRxdnvYetTLwPPwQO04xUrRtB4n4Ko7Zdop
	 YyFqJElXDG8uPhx8qiSwAdjzM8TGWACxNilTm20k7pwvqXUc4IAcnlSBfWb5R7FHE5
	 vDMC51JAil7eTrdGmnWKuiCdHx72XF7FTbVwTYvf72cPW+uY0Ew9bqzETiCeGFIUmH
	 PYcA+q39I3EJ2Px7u9mTpgo0Zw6YK6OoTw90iJX03VY84yi5VqqfJoUftMCUKOPb2C
	 /Ksd0IL4V6IQLbM4EdUlM0Pjzk7TWW2bCzJkqBrhsLs6uFipiMzNra2gldHdXoc7he
	 eXSeFAZlUpvWQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 948814035C;
	Fri,  1 Jan 2027 18:28:26 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 746C0960
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:28:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 5A0EE80B3D
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:28:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7uAPkgYlgw5O for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 18:28:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 6CE30807AA
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6CE30807AA
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:28:23 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 5D6454E4051C
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:28:22 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 2C507608D0;
 Fri,  1 Jan 2027 18:28:22 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 3700811550051; Fri, 01 Jan 2027 19:28:21 +0100 (CET)
Date: Fri, 1 Jan 2027 19:28:20 +0100
To: Julien Olivain <ju.o@free.fr>
Cc: buildroot@buildroot.org, Romain Naour <romain.naour@gmail.com>
Message-ID: <azfwPhjLSDEEbh8x@windsurf>
References: <20270101181243.3060408-1-ju.o@free.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20270101181243.3060408-1-ju.o@free.fr>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 1/1] package/qemu: bump to version 11.2.0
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

On Fri, Jan 01, 2027 at 07:12:43PM +0100, Julien Olivain via buildroot wrote:
> For change log, see:
> https://wiki.qemu.org/ChangeLog/11.2
> 
> Signed-off-by: Julien Olivain <ju.o@free.fr>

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
