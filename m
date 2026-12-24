Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1C31606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 16:44:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Q+kCw/zs
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7D90D80DE6;
	Thu, 24 Dec 2026 16:44:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id j7U5K66vtxwo; Thu, 24 Dec 2026 16:44:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org B091D80DDB
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798130696;
	b=TugOLiEKTi+zgwYW/A3h6E/7TH/4Td/39bSAMaIOHwcUL+K7ivgTi+G54ii6W1EjsXOb
	 wI62auE0PUVj99epPhsJ01R8mU3Q3KiqFbEI9v3pi7H8slMAT8JvtxbwuF7arP1hNtbLW
	 oxko2PZdxwxA05fAm+cJfeCh93JSX6sYXSp74rhQMZM5LQ9+UsYxGtedd3m6fyi6KXMBP
	 MFqmqTjrlUOSk6LDLfa/iIqX1NU3Z2acWV0FUN531dgW/ygqYMcC9tlGWW16e1gOLhegF
	 GUiAbZ8NWZTcDSm8Oq8r9NiwrjPTATvad7yYoKSJj2azGosz+vzcvdxotwiskmLHPIg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798130696;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=L4DotOZqc7VSHtfK5LxqfM+5u2VCHQfQF8Rh3hcSt+0=;
	b=biIGcku6tIIfNtdpUYzGLg/nc7EqpH18NKeK6faDMUdMV805ttPi5uavAk8k+FHkpzBo
	 y/0+eEhKvm1rDlNNjbgMPhlzjZFnbr1ZTtsRVr4KcljFzLaRUCtno8ISRv/F92AW1ASkG
	 FTxQswamHA7lj3EXx4njDkmY0f8Ok2T4CFIpAqtRnYl+YvuprCauWrTI3sSh9Ip5zsFxE
	 yAQWUIs9p8N3LPGrDaG2Q9uGUm5iOI0FkiCDKt7f+/zly2xLOpnIAucivVcCUHU9MQdww
	 sEvOQ/X3kLc98VVbidfX50x+hmgMNdLyfK2m0+65hUe4zjf38pQ6kd7y2jgKDua5m7A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798130696;
	bh=L4DotOZqc7VSHtfK5LxqfM+5u2VCHQfQF8Rh3hcSt+0=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Q+kCw/zsiPiNEW9WiNkCCyR/e3oR6nV6d84Cwqa7g2uVYVqOAlZ/yDIX2R7uABojn
	 SmCAm3lFKFqjC8+48MvKlSPl+3TjwRgYweXVu77LFUroDzaTFjEd9RiG7dm3drmxxc
	 Wpg+rOlqQIL1m7+2bKbg+oF9Caj9Atyj9tHKZ5SD1mzKgNMRsEMhfDsJsmQjSd9yas
	 fpi5RvBPp+gLSvWf4apsJb6JHXg7coceWCK1okZRzWkM8RdtVJe0eYrzAEQr90syDr
	 UQ0nH6rfARvzIvVIvLuOa0Tq19pCvWdnE8eL1iod3GI44+Wm9pjDe1SIWp85WBppf6
	 uQFaNOtcZhZlg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B091D80DDB;
	Thu, 24 Dec 2026 16:44:56 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 763FA3C4
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 16:44:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 6881A80DDB
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 16:44:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bazmqO5ECzg4 for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 16:44:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 736E180DDA
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 736E180DDA
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 16:44:53 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 093E9C0D61E
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 16:44:51 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id D052F608A0;
 Thu, 24 Dec 2026 16:44:51 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id B4BD1115500E2; Thu, 24 Dec 2026 17:44:46 +0100 (CET)
Date: Thu, 24 Dec 2026 17:44:45 +0100
To: Shubham Chakraborty <chakrabortyshubham66@gmail.com>
Cc: buildroot@buildroot.org, 
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Message-ID: <ay1L-rM8Rx39yCU6@windsurf>
References: <20260308182009.38009-2-chakrabortyshubham66@gmail.com>
 <20261223101209.2487329-1-chakrabortyshubham66@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261223101209.2487329-1-chakrabortyshubham66@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2] DEVELOPERS: add Shubham Chakraborty for
 ccrypt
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

On Wed, Dec 23, 2026 at 03:42:09PM +0530, Shubham Chakraborty wrote:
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
