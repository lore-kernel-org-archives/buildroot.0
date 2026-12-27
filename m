Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40B59606A31A
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 20:46:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=n7Qekcwh
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1BB1480796;
	Sun, 27 Dec 2026 20:46:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rnR998UGDK0z; Sun, 27 Dec 2026 20:46:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 2E08580874
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798404380;
	b=sZJJXqmEzZjIydJgVoNO8iErlJNBI0C89Gr3yMqqj//zq/XxVTPMDlERAktsjY+dzq35
	 VE8HEGPa/YVWYGL+bHzWqBSWc6rz7Ap8DSyqJz7xNPXVLxgkHZlZ6Vc7DmdimvdNFGNHX
	 6fgQs8WncVQX/10xSK1DWdPDZBuNeR4r3KLNMY+geX4lzlxI4AcMwAtr8PaUblk8dxiXM
	 eCBvNCqpqLz6wC0B0IrhRL5wjHq5DgGJxIhSkygNHpX8m8H47mEFrJPxE8L6YmFv/0mip
	 6mX/tKxo3IBBzQCUGHSIaPa3pzITKqakQjLQe9BNx3qGc488nQSmiVeCyji7IKD5ieQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798404380;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=8/+WwYYcNdKdsJuj5efoq9g10qbEppa8YcDcmSVqqcY=;
	b=qes9yOuyJ/b/HCBKThxxhIGrLJYB4x8n1FonxXa1flcR41nTEj6uDLGuYh/D8o595TLv
	 7R9P6NPLFDpzq5+H0U9iAbOMwfmHbvK20iiiaDGuXKfAr8d8h+mHwHTy0VNxmcIbD0aRE
	 ujUukeetkS9fYqoh4kT+zPCXUxND+eUTnocIPUfjXa0W8yLMVrniH0keP45N1QiDEogrK
	 xJFIIAOrr7OXvF2/KJ0FZi/HhAqRJCw3yWi28gH/os/uE4r6ADIs7XQPKh4ZJ1yMeBxMk
	 MvZbUQWKzfHqHqoEa5lwkjYyfHZD6OXb/C0zE+f34rJ1pB3rNszVlrEGBx1xF0XOJnw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798404380;
	bh=8/+WwYYcNdKdsJuj5efoq9g10qbEppa8YcDcmSVqqcY=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=n7QekcwhWFOdCFC2dWKJKj2V1UfizC6vQjXMPewzpNlNbhyokAc95BIqf808fTwrq
	 mp3pokjOTMpMT75gAEmHmOqseXzSsz538OCtTM8tNnLqT0H78H3LwGBDk3v/BoLRUr
	 34jvKJCe56ow71Yy6egKfdqUTt+8+SxxY1em2wa54EQ5dNTB634g6yUFFDI4IQ9qkY
	 +HFr1DQnTuKqGZgOoGIPeWo4Dd9iSeUtpx4lOOF1cuAgouYF3Y70omkn3FCmoNuwJC
	 3TAtjxnLBhIP9eyfCcMBvC9zr1FqS6eSwR3XMSHDOYuE/jM/CmcfSBWrsRLAxtRAlg
	 xwkz06u3fp32w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2E08580874;
	Sun, 27 Dec 2026 20:46:20 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6B3102A8
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 20:46:19 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5C66840581
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 20:46:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id B8SHFOnRFCZm for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 20:46:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org C631740580
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C631740580
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 20:46:16 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id AD149C12D4B;
 Sun, 27 Dec 2026 20:46:12 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id C8767604C9;
 Sun, 27 Dec 2026 20:46:13 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 251E811550051; Sun, 27 Dec 2026 21:46:13 +0100 (CET)
Date: Sun, 27 Dec 2026 21:46:12 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
Message-ID: <azF5EGCByDf1sB0C@windsurf>
References: <20261209214257.3306456-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261209214257.3306456-1-giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/gdb: fix host build of 15.2 with
 GCC >= 15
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

On Wed, Dec 09, 2026 at 10:42:56PM +0100, Giulio Benetti wrote:
> GCC 15 defaults to C23, where static_assert is a keyword, so the
> mips opcodes, which use it as a typedef name, fail to build:
> 
> ../../opcodes/mips-formats.h:86:7: error: expected identifier or '(' before 'static_assert'
> 
> Backport the upstream commit fixing it, which is already part of gdb
> 16.x and 17.x.
> 
> Fixes:
> https://autobuild.buildroot.org/results/cd9/cd930785fc1df71c68aeec79cff0b4ad17381592
> 
> Assisted-By: Claude Opus 5.5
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
