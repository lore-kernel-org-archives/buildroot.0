Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FB57606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 14:59:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=nU1VwWmT
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 620F140B79;
	Thu, 24 Dec 2026 14:59:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ha18tl88v8Sj; Thu, 24 Dec 2026 14:59:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 7B15740B6D
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798124380;
	b=B4pcQEa8cNp+/n9VqEVzOUQ+kNtBU8F85dMZYWfBU2uEi5O4AHR7fagTlTB6dBXDGYda
	 PS3DU7PvZmtgs+H6lDhcYu8v49EfKIGnyuxNgqmW2YzQwg/jUaLzXGugFkM7IITSLwqKm
	 5+VupWkcV4PfyFWbPWbAPrAoeV5MV19faIatpdvqeo2oCbYf6J3r/ofv5YVqQS/P1qGic
	 ZYhXKLkF5RbnxmApXhKo67AykGILUBMX7J6D3xQuWU4cSSHVyev5XeaMBXxvpfyzDsDY3
	 8Sg4TZ9IPfRNPIRowoF4MVdC/jHsH1mm6OQ8tnuUalBN280ICYkUB/fN5AKwVF3AoIA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798124380;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=fVxs87AD76Vy3Yda1OmyMO8rA7VYdW5rH/q5AkIV3tw=;
	b=JFDc5JpwL127H1uwKVvwP9qjjdgBx11LxCWNV/eVhMeb3kPKXGMbBnxIggkkNAFxAhrf
	 +T+jUfBxm+OCU7TFqIWc2nn8X7gsrtja1uBXxF0fgX+CpLSMcVCWk4MMjGK+ACkWGN3xo
	 tXFQxf9o8HG5zPdr31t9hrY6+3yj0Crq0aSBozFF/cZAauuZ/b4SpqvKXyeE+BtHFLv0Q
	 bN+K38aLsB7UJuNTeZLIH0gDzf3IwBEmGfZbzpvFBuqWc4JL19Uz2cUQw7UpBLp1loEWE
	 HYCguel9dbGDlTk7n6zmjAIqKm96MXD9SpdHKceXa0/cfAZbXd4tsUCAPGx+PPEalZw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798124380;
	bh=fVxs87AD76Vy3Yda1OmyMO8rA7VYdW5rH/q5AkIV3tw=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=nU1VwWmTYZjn25WVqRuRdAszwEbIN/su9T98xb2HvI9nE3FNVH4Buzmj5xSkoUXLG
	 WYD8atismjZPr4RJfViixwVMIr80UUsNcndRSNEDFxXGGGhNvQY55iv/TqkMh+X0+S
	 YHK4jUKMGt41PvWwpp2P13tNfsXHLUqTpskchROiOyBs79dKNUf56bVWeUKGh9tLYJ
	 ueZtGEBaIU7hTR+f1KtiMADg6Rj3M4ssJGkqnS2jJjTKodHqr3raUq3oNWhTziB7Rt
	 e57qlY57V7xDCZNF8KUpwRiFYqK1Z56AOBtoyexaCE9UV7T7QeUDjmQ5mAOKWyKoNA
	 R8nl9q48Kpjdg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7B15740B6D;
	Thu, 24 Dec 2026 14:59:40 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 395912A8
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:59:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 1FA7E81026
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:59:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id m8RNeNRnK9BV for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 14:59:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 3A3E080FBC
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 3A3E080FBC
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:59:37 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 8EA711A1BE7;
 Thu, 24 Dec 2026 14:59:36 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 63F455FB45;
 Thu, 24 Dec 2026 14:59:36 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 25269115500D8; Thu, 24 Dec 2026 15:59:34 +0100 (CET)
Date: Thu, 24 Dec 2026 15:59:34 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Gary Bisson <bisson.gary@gmail.com>, 
 Refik Tuzakli <tuzakli.refik@gmail.com>
Message-ID: <ay0zU9D2N_sGQnpI@windsurf>
References: <e2512ae62fc83debfd579c0e4e2e7ffff18be23f.1798024579.git.giulio.benetti@benettiengineering.com>
 <497f1261e0dbb89084ab9af0f9a96f82db1c0b45.1798024579.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <497f1261e0dbb89084ab9af0f9a96f82db1c0b45.1798024579.git.giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 2/9] package/freescale-imx/imx-vpu: require
 threads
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

On Wed, Dec 23, 2026 at 12:17:03PM +0100, Giulio Benetti wrote:
> vpu_io.c includes pthread.h and uses POSIX mutexes. Require thread
> support and propagate the dependency to both reverse dependencies. Keep
> imx-vpuwrap available on Hantro platforms where it does not select
> imx-vpu.
> 
> Fixes:
> https://autobuild.buildroot.org/results/62bcd9b1db3b8c7cb523d58375664cac740a0fe7
> 
> Fixes: b701f89eb89e ("freescale-imx: add imx-vpu package")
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
