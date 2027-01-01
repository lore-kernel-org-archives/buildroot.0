Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFB15606A683
	for <buildroot@archiver.kernel.org>; Fri,  1 Jan 2027 18:50:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=kWLR9CT+
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8F04B80C3F;
	Fri,  1 Jan 2027 18:50:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TkW2l1h028-i; Fri,  1 Jan 2027 18:50:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org AA92580C2D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798829406;
	b=rzVtCdpAFdHOZd95Q8bY1TC91mTs/Y+D2moLx3RDv7AT8nB9Vlr7jMt6I/H65q6usdwF
	 VNTIU6z7jsJutsYYUr3KSn4gBzRAW212rLSuumY8wOevB0y00dVJap2PydhZVbxqTkeRe
	 kDpOJliJfwoOrR63iINOJDmiJKYj+d4pNljEhmcEAhdzXFuA7Or8N76iuNNbcz95jO45O
	 SBp2qQceQKMEwnCuyYVZu+gpH1kQFO7wOy4cbKnBoo54DA7Fr84Qv23ge6wc8V2DluwNO
	 xW3T9YZBpDpXI7S2NTuNWg8Xvy7gLx/L000MXTL6Zbg+sG5QrmSgT8VMWKbScsOR74Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798829406;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=GvF3vU6bCxUNeUftK7/lf7Noef2CmxpbQGnCCaYbaeg=;
	b=rQzgiIXu0MugjZaHy6/T+Gh+hku/evqvhSk0H4Vw4nQ5Vo/lkthqrN9Cy0WhaC8lf18d
	 d4tHv1Z4XNiqS9JSwNEzAYLxrMi90taBkhpETlzF3C+irm4kxP5ToHlvRXEQ0G+h1KpJ8
	 Rb4FmQ5g0bUzRhxFKFB5NswBGqoa+1kiUTd4lWkpAbjCTetEZQzC6HGPpa6NmxDdH21Zj
	 4JuDmrH9I/Id7TY6jd0sSVEG3JM+HGZENN+QGV9zkMgwhIHy4dLIBnmLAUnLMoFbX9HwO
	 yEjjXiULZ1cVMmtg5p3553Q0sLrg1u+zeYDGyL8dUZ1GN9wwul8c75wH6efBwHVZZHw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798829406;
	bh=GvF3vU6bCxUNeUftK7/lf7Noef2CmxpbQGnCCaYbaeg=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=kWLR9CT+VGqTdWNidkm+P0y5nRfSmzRSjIj0WHa3TmR+UEpoXNdfqyvt2ds4VeXmM
	 E9vt3Rg+Y3HhBqkh+DitOxKnT0V/R2io+eR8s1C6s/6z5fiPJUgmJV5awLxnmKYixv
	 uYeUcXRbNUaJNEr5dtUPnvGehqCXv95qT70pgONYP/VcNYmuDYmLUlssoM+aScIifs
	 R00Bz0v/9ibvOIp3XFnA56/ei0vbEWErAE/mb6xT5/4BvEeGMI17IwtfPV66i0S6Fs
	 BeLiDl0NG6KGITTdCjX93NBrxVzTH68IcRT8JUDAyJRZboUdjWvhhqGU8RiyFoq6WM
	 1xDmZEQTI9fDQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id AA92580C2D;
	Fri,  1 Jan 2027 18:50:06 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 06BFDD2
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:50:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id ECBDA407C2
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:50:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 14ahScZK2foA for <buildroot@buildroot.org>;
 Fri,  1 Jan 2027 18:50:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 1638A40782
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1638A40782
 for <buildroot@buildroot.org>; Fri,  1 Jan 2027 18:50:03 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id D34EA4E4051C;
 Fri,  1 Jan 2027 18:50:01 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 8EBD1608D0;
 Fri,  1 Jan 2027 18:50:01 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 5ED8111550051; Fri, 01 Jan 2027 19:50:00 +0100 (CET)
Date: Fri, 1 Jan 2027 19:49:59 +0100
To: Azhovan Asadi <azhovan@outlook.com>
Cc: "buildroot@buildroot.org" <buildroot@buildroot.org>, 
 Julien Olivain <ju.o@free.fr>
Message-ID: <azf1GTvkixO2i005@windsurf>
References: <AS4P250MB0797F8009F9D90FAE3B1971BB9792@AS4P250MB0797.EURP250.PROD.OUTLOOK.COM>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <AS4P250MB0797F8009F9D90FAE3B1971BB9792@AS4P250MB0797.EURP250.PROD.OUTLOOK.COM>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] support/testing: test wget resume past 2 GiB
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

On Thu, Nov 19, 2026 at 09:59:05PM +0000, Azhovan Asadi wrote:
> From: Jabar Asadi <azhovan@outlook.com>
> 
> The short downloads in TestWget leave large resume offsets untested on
> 32-bit targets. Resume a download at 2 GiB + 1 on ARMv5 and check the
> HTTP 206 response, the final file size and the appended bytes.
> 
> Enable range requests in the test's BusyBox httpd and use sparse files
> so wget only transfers the 17-byte tail.
> 
> Signed-off-by: Jabar Asadi <azhovan@outlook.com>

Thanks for the test update and contribution!

However, I don't think it really qualifies as a "basic" test for
wget. If we go down that route, we could add test cases for each and
every possible option/feature of wget, which would clearly become
impossible to maintain considering the huge amount of packages that we
have.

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
