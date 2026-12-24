Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A11A606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 14:52:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Kpn0tufW
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id EA32B40B09;
	Thu, 24 Dec 2026 14:52:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DawQrJRmaQ5R; Thu, 24 Dec 2026 14:52:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 14CFF40B6F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798123931;
	b=j6YWUhR/V5R7voZhOpwuaD2QT1qQ0gCaxExGio5dq4UJ5Tt1cRjWgv7JiRgji/pV5FX6
	 6FJ+3g9LGFceIDLnh3xiTBAm6hOwuSu/fBZ4/L2dr4REq1Mpz7F4VUq5UsE8DYLZggmqq
	 19wE/GksCO8oJqKU7d7vCIB3O78PNL/QxEIQB6MxOFcfn7dsIKZlBatXNSvTK4wsCWlDc
	 PyQ+z2F/nGxT7LwdHBIunrx8ao2ysn/S8gpCGz1JgdEZTwyINGrJ7jm1q3R5isPVRv9GJ
	 Liy07uCBOv92E6HAWGcOe+mPlV4+/qoZsWyO3T8EmklsU0eL4NhFg9FL7zCqKgnYFPg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798123931;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=mE/P1rMEIP6PI+f7kitV4vk0KLp3nz9zuS1T3aFrjYg=;
	b=aXJpxuYaRmLFqiGIqQR3z0HuMoQh6JeaH7ZNgEwBeoQvU062gSXV+wZYHKmOXLA5/NZU
	 Eupk8EfNUEP5tdLHj++tVhESczYqE1kSBSRzn6GklKLxwXqpB2PLfWzShKa3nh+uVJoVH
	 KJFTaC8MiK+FqgayMrNCDOfyztOPAMG3rXTTDaM/kaP5lDWX69pL8hwcYSdhzbD+4rsrt
	 VffTQ8VFBUc3PMVn4qDEGL9nWniKjbbGXuQ6CKO473U2o4beVI/r2fuOAu5P4U1XbcqYL
	 mCtZqsCLMMEqsglVos35Jpw1iRMicoLc3V1EjV0Dd27B0oJHYPdlU576CEZIoHT1mXg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798123931;
	bh=mE/P1rMEIP6PI+f7kitV4vk0KLp3nz9zuS1T3aFrjYg=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Kpn0tufWRHdkDi369VLIAKYj4sfCjciWXeKU/c41eOFF1SCupqTkug1MgT71Cgtqm
	 zdFyHUV5xREyzd6SWap3GF6ep3mMNBuXkO1c3fAWBKuzJq+Mx+bIuW6U7aaBddrJTw
	 pXsCf3FFAt1EJwxIhRrsHdHwE8nn42Z9cyMen/G+ql6B+oVFmYMqINc3a8xBMuzyeH
	 e+y8CzjSdlrPl6vRGI2lZzY2NIoZcuPIRlYj5NWZvWzXLDDxqSZiRkTkj6lG3u7w9a
	 ebGlcnDeP7a6ywveA+L9phLb43L+zP5cgDYdSSrdfn8IeZ9MrZYtoY0SndwF1WZpW7
	 qjZtSbeYv2mdw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 14CFF40B6F;
	Thu, 24 Dec 2026 14:52:11 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 96A4775
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:52:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 88AB7405F2
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:52:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bfNjWgaPtXiC for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 14:52:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 74280403FB
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 74280403FB
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:52:08 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 6288CC0D61C;
 Thu, 24 Dec 2026 14:52:05 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 3D103604ED;
 Thu, 24 Dec 2026 14:52:06 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 1E624102F1ED1; Thu, 24 Dec 2026 15:52:04 +0100 (CET)
Date: Thu, 24 Dec 2026 15:52:04 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Jagan Teki <jagan@amarulasolutions.com>
Message-ID: <ay0xkd0fT751n1bM@windsurf>
References: <cover.1798074661.git.giulio.benetti@benettiengineering.com>
 <81c2177a1c925cd6c707a8f0cba85ddfa699b45a.1798074661.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <81c2177a1c925cd6c707a8f0cba85ddfa699b45a.1798074661.git.giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 17/21] configs/asus_tinker_rk3288: bump
 Linux to 7.3.8 and U-Boot to 2026.10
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

On Thu, Dec 24, 2026 at 07:57:40AM +0100, Giulio Benetti wrote:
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
