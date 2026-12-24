Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22374606A320
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 10:44:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Lsc6yM4k
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id EA6F340C25;
	Thu, 24 Dec 2026 10:44:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7dT_wpntn1lY; Thu, 24 Dec 2026 10:44:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 02C0640C09
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798109068;
	b=AeR2/7DD2QOp7e/Okm6mgnscMlDUQsQ/h4cJbzbGOja6LCNWqZUTJrIrciNw7sxc9zWB
	 q59aDzzoz3ZFf5wNuH4CXnto0+5ZgJgP0Oa1J1Cou8pgl+TnC9nvsPcSmRLY+TGy8JE0n
	 uraTmD99RgsV6PO+vnBKyb0L90u3CUumSCP8I0GxAkXxn3H0iTLM6I7m+PMkkImMBVMU5
	 OOn+25XSklEZ2lOPF3ghfIE2+hZe1kJTLBcRc40L3AOJ0/R0n6IoIX4qbEiV05kJP0KKB
	 uPbqutrwje422GsKPbDkogsOXiaTwAcwpB6yJpAAoGdqBzrySPEP0RRqTvRE4dt+DsQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798109068;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=RVh8uTsYwC0bgXzCLOyzgEsr4CTl/PzteObleqXwq3A=;
	b=puhtciHKChDy6mFCCth2kovUOqO5cr7yx0U7JCs4oiXkGtvro9NAN9puiNsgv4oXwgww
	 lcT6sZXgdvVc4zgplZlBUUszw0ENTDClCzm3Iph9XvlCfVCEfs43dVLo5wRNp96zeyfn9
	 V8QMWKT3JW8y4btIrTCRArQSNBs6rEQMei/tcQsQDQkjqKjCoPNQxj/QWq18/ifSVyYxR
	 x0wMmBziErXQiUIABo8nNZPrLv44teMmtgaw3hffNl9+nwqdo1PEWdzCW+TAk2Ifvo8gA
	 3Yvxt4/ziHTKVaqaUwni0fcxktX6RmxdgeV+cf8Yb01jL8WR3NMWM4+7rrFQDbA/21w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798109068;
	bh=RVh8uTsYwC0bgXzCLOyzgEsr4CTl/PzteObleqXwq3A=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Lsc6yM4kGd97OQCV9OpLg5XvUWU4bI5pSeNq6sDBJk6SrSBv5FEEw6j5myDEpL2fT
	 bBK6iKHI4w3/QIBOIQSlZH6xZDurulnE5fPC1z2PUk3g8QwYSLPDfStJQuiTFdlWyH
	 LkwX2wt1BwKtKSHPMeRsI33gS4pdmus4IXs6CVTiTxMFPvsHeDnMVf4zIsmC9IQ88e
	 UQuY3GIdZ7HT3UpCKdgVKkf8vPhSRESQeRWf0usZJ+LZToc1MVH2p3/pP+/FXY7VQV
	 wPfBvzmPTTyBQyXjnQl2FVGds6K4yzXom0qPQrMk3040CJ8FVv/VPyfKLGgoYKTFNd
	 8W4hJ4imrKgxw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 02C0640C09;
	Thu, 24 Dec 2026 10:44:28 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 9EE39D3
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:44:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9C34840C09
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:44:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id w3My0J95kYIe for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 10:44:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 721D240C00
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 721D240C00
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 10:44:24 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id D4B6AC0D61A;
 Thu, 24 Dec 2026 10:44:21 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id A83A1604ED;
 Thu, 24 Dec 2026 10:44:22 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 1BF67103C0F75; Thu, 24 Dec 2026 11:44:20 +0100 (CET)
Date: Thu, 24 Dec 2026 11:44:20 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, James Hilliard <james.hilliard1@gmail.com>
Message-ID: <ayz3gXfQBsa3S8Zp@windsurf>
References: <e788c9bb66cb5473ec05b0db0c500996a3f77f57.1798062664.git.giulio.benetti@benettiengineering.com>
 <98a6f6fdf904afa0a73dfc05550c396d632a4eb4.1798062664.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <98a6f6fdf904afa0a73dfc05550c396d632a4eb4.1798062664.git.giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 09/10] package/libjcat: fix static build
 with GPGME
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

On Wed, Dec 23, 2026 at 10:51:47PM +0100, Giulio Benetti wrote:
> Looking up libgpgme with cc.find_library() misses its private
> dependencies. This leaves references to assuan_write_line() and
> other libassuan functions unresolved when linking jcat-tool.
> 
> Use pkg-config to obtain the static link dependencies.
> 
> Fixes:
> https://autobuild.buildroot.org/results/d008f8cca0b96898578028b206b82bef0e70e2de
> 
> Fixes: e52605c092d8 ("package/libjcat: new package")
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
