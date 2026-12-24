Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C856B606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 11:23:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=sXdnmwd8
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 95BA5810EE;
	Thu, 24 Dec 2026 11:23:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YZA9eKaYbMo3; Thu, 24 Dec 2026 11:23:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org DCA52810B1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798111424;
	b=UIJ9ncRVepD+T74SUhZYJv05A3oZtWWHKwfXavLpZW5lzCqqXp4RiLsc8KGzaWj2DTxi
	 F2iecmqrv7cFikxZV57Dd++cL44Bplngbt7fyRC/USj+PdRKTFSQEKTf8SbzlPH1mJ2qR
	 c+hciTdII2GHYW3kIJYWIdPTCHJBcq02B1ddrxI91asBO9ulsb2Gb9VJJTJuPsRTTKuOY
	 e1RRE0hk2hkNqyQ/xUaWmrX9dRSXgac1FwYciHd9FSC9seoLuoM6MrqMT/WEg0Rmd7buk
	 7OjI1WX2CFhDQv6y9WQd/opJahFqQztww/5wOG4cBomth0F1f9dXGLxdojrXBaxafSA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798111424;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=V+0iGjbfYrj7tTQ+6jnfiS0TPORyKNRRCDjDGJcCfq8=;
	b=dOmbWX0PUoNzak0HgzFd1zGqI2APA6IAGUbg7Cvhd3ZYB6LvDWwpsgpBbXiFSgeAs3aB
	 jE7drgincvaYxPepbTAn6XJy0mRMtqiAzC3nNPnSpoZqfofTJFRkKaYHvFXNv9ZbfYoa0
	 jUnigxI27Xrp2DXPJs/SEhKQuv79+MmrN/P0veXYs1AdS7ltLyx/WJBQU36sBkpfQ5zRi
	 JZApb1Xr7NhBK1ykERdbbwCKh0XIv8yBFkfdKxbxq9TCXUfkwjIH0faBLrRWNfGqLJq6K
	 0rtdKFySiqvBMN7SKl/wMV+M5g9J9QAMDp0Z39uXFahmEbGbsdP2+uNuBJh3I531EYw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798111423;
	bh=V+0iGjbfYrj7tTQ+6jnfiS0TPORyKNRRCDjDGJcCfq8=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=sXdnmwd8MUwXSkM4A2fl0Lc0Kl1Otn0B16nVz5L3nXMwSy9TXO6CBQU2H7x9qaG0V
	 dCg4mwCGGjtx33w0/RVXbfggMeFjNqjdTnKhajIheacrdDL3bJe9y5cT0GG08QOD3E
	 QmZb9can4JAJu9o6UdRyiQs/MTwUjDd30TiirS+nFewy72Ird32GPV5uhPyM5gvhC/
	 4oOiPhHFOueTJg/Xy+DsmOQupQr9igGp46Mgx3bnMwUheK9OSDgkZ/Oy78U8IyOo9o
	 dOjVAFmqSiKE5OWbRnPPZXgqBNthgsglw5xJRis7hiQ+QGyTv9yP92bYocdwy/Kiq9
	 AHQh0UpUPE5QA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id DCA52810B1;
	Thu, 24 Dec 2026 11:23:43 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 5FBCB3A4
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 11:23:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 51D2A60B44
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 11:23:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bCD59NDjAfnq for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 11:23:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 44582606A9
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 44582606A9
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 11:23:40 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id F00031A1BDF
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 11:23:38 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id B8258604ED;
 Thu, 24 Dec 2026 11:23:38 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id D14FF103C1421; Thu, 24 Dec 2026 12:23:34 +0100 (CET)
Date: Thu, 24 Dec 2026 12:23:33 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
Message-ID: <ay0AseXL7TBrMjyw@windsurf>
References: <150a6b627427b1d822dcb7084471ef5faa2216e5.1798102464.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <150a6b627427b1d822dcb7084471ef5faa2216e5.1798102464.git.giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 01/10] package/c-icap: fix build with GCC 9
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

On Thu, Dec 24, 2026 at 09:54:36AM +0100, Giulio Benetti wrote:
> The GCC 15 compatibility patch adds a parameter to basic_close() but
> omits its name in the function definition. GCC 9 rejects this with
> "parameter name omitted".
> 
> Name the parameter as in the other close callbacks.
> 
> Fixes:
> https://autobuild.buildroot.org/results/be695540953fc946ecf05659adcdce51153a8564
> 
> Fixes: b832fce891a3 ("package/c-icap: add patches to fix GCC 15.x build issues")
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
