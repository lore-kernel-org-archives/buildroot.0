Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E45C606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 10:54:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=kF2ZE87O
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1180280C0D;
	Tue, 29 Dec 2026 10:54:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ye3D-hbVBF1F; Tue, 29 Dec 2026 10:54:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 3441880C5C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798541672;
	b=jdxxVBjoYXBSChgL6eNIIUdI3X6Ge0apT2QMqfY+X+e4bRaDPol0yf9kx1bJfSH42VKn
	 L0GWD1SQnTMEAZjmn5TI0MJ1Hgg0XEn0e4p14Int2Yi65uBBdremrhLybZVPfHE9EYCAQ
	 k6GvZdbQtO1kg2wsHh8fwO6cXvQN+uMZW054IJmbn5fDdQwcO3v70aC1jEC5nJx2Wuns2
	 CRgt3O77l6Kn9OE4t/q52VgBwTTDdAopl2T2PrfXj/qom4UY5+LremDZAzv6EPHoFN2xr
	 hvAtxkqWDPx1Vzg/+5ZedYeyUKcbutht6OfrTLYsqU1Fu3ciwaJ0Vx0ZjzItsESuaVw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798541672;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=ckQ+TZU57JBYPmBiy9/MQBbjxGTk6sWiSt0je2RF6+Q=;
	b=ffja5eIeVej4V+m/bimX/SJgBvGvsX3ssoZ+XpLQnQ6Bb2/vss9OjpzDWflsVtoBDPOf
	 rgi3cOeVSJ4FxbU4okx2YQZIPaSf8FD2CUnBs9bTB86wa7NsB+IIKoAEPFsglMVL+sNrW
	 hcmZzm2zqwcCg8izmoGQ5/djlCrxJQlDLIHHQoEdGXIyMtjys+BIcnya44IoVK5aYfrQM
	 n8UARMpf4bcTPQC20fmBoXlrMIlEwCWCIm100jL2s5h2qdLkDo8K3NDatqkL03DTwmNri
	 lTbVHJXxzQ73P2HrdO1jA8x6JknKAf3/aBSx82MbnYhw1XRoHBOC0EWEhzfGwbnBBBg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798541672;
	bh=ckQ+TZU57JBYPmBiy9/MQBbjxGTk6sWiSt0je2RF6+Q=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=kF2ZE87OXwrrfnYnKq0HXPJXYkeTlzmdy+SNlhapKA6dkse0sSTu3ZMdnFRNtzB5G
	 yop+nOKkkx4zwEwWd7ai34Pty7CGnK6V7sQt7WF2fIom3VlP1omLXR10H9iIMDa+Ze
	 arGw2E9tD3IA/msxvUVLpWkEZyE10Ce27iHVHpPEBE4Rpm8f71pFc5gIWs2E9t1Mpz
	 pJe2JYBmtgQgdetMPytZONgEXOVlxM+sf3nE/+ix/WQ2iKZ0OnIVuUAt/RBt0wvug4
	 0PI7UlRIudBOol4KlX+MIHtONb0TKOwzypRogn/kVnlWNcSLXYokvecPqMEi96w/OR
	 RtckU3wpMo+8Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3441880C5C;
	Tue, 29 Dec 2026 10:54:32 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 353851A6
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 10:54:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 26AA080A78
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 10:54:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RQx4CNl7Aj7D for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 10:54:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 4591680C0D
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 4591680C0D
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 10:54:28 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 22CCC1A1C93;
 Tue, 29 Dec 2026 10:54:27 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id D29D160772;
 Tue, 29 Dec 2026 10:54:26 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id EC9EA1155007A; Tue, 29 Dec 2026 11:54:23 +0100 (CET)
Date: Tue, 29 Dec 2026 11:54:22 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
Message-ID: <azORRhtE9Zx0aCDr@windsurf>
References: <20261222083950.198742-1-giulio.benetti@benettiengineering.com>
 <20261222083950.198742-10-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261222083950.198742-10-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 10/16] package/pkcs11-helper: fix build with
 LibreSSL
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

On Tue, Dec 22, 2026 at 09:39:39AM +0100, Giulio Benetti wrote:
> With LibreSSL, pkcs11-helper uses the OpenSSL >= 1.1 prototype for its
> ex_data duplication callback, but LibreSSL still declares CRYPTO_EX_dup
> like OpenSSL < 1.1 did, with a non-const 'from'. GCC >= 14 rejects this:
> 
>   pkcs11h-openssl.c:1112:17: error: passing argument 4 of 'RSA_get_ex_new_index' from incompatible pointer type [-Wincompatible-pointer-types]
> 
> Backport the upstream commit that uses the old prototype for LibreSSL.
> 
> Fixes:
> https://autobuild.buildroot.org/results/4927901ba61cf219fb0004ee3e4735ba15d0dbaf
> 
> Assisted-by: Claude Code
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Needs a Fixes: tag saying since when the problem exists, or at least
whether it already existed in 2025.02.

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
