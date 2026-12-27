Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F40D9606A31F
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 17:46:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZyQoiLl/
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id CA37F40553;
	Sun, 27 Dec 2026 17:46:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zMPyAz2xDrRN; Sun, 27 Dec 2026 17:46:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org DA8E540540
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798393606;
	b=YZQnT6vWAkbp9Ld1F/ik3x5P5BXW7FCPvGfCfU7jy1KRw39rtAkQD1gSZsLec0FbkwKv
	 peVkrYHPyRdXuNJMmJ0dkO1qGDaaTSVHxFLXM61XO62PA/PejOXS+dibbB+wk4Xf/vfhu
	 VgNVMRCm+pIz+SJY/0/2dxqj8vrtOv/DeOr1Rx7ojDCgnAWwVGAtiSI8N9Lr7mwpLezg4
	 mXJuQmfrcokSNQjXOuai14CC4TREY27YfYHUidLAF2niJYAaqIQ1KMv+DTYmeDvDwUwOE
	 z1I0Vcvh2O/42c51F0oYwmrff7EtHlABgIQkSN+owcyTxlYpbEitbkX9aG3YOmFABgg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798393606;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=nPXWbFMh95yg0gK9s9tkhhVArL92EjUA17L6dhT7uCA=;
	b=pRX0b+zjpwxKQqtzKP7TC4fl6+6UqneOuEwZGrhxMEBusppaIOFSMx45lFVwMI++/p4N
	 /eld5uABnuApK/JjPI4l8X90y/sqTF1+/dUYSsK5lE7ISwFWXoDMxFRtHoBPtumNdAAs4
	 Wb6GpTUDrTEt9bySj4oQG0WNONZoKj943ymgAXtTAWiDl7xEMkUb82+vyYpau9WV+0tbM
	 dxFZShMas5EaHl3yp3id6Kq7E6CyeKtivS2G8pRzDbsh/UEnPFfyvk0HPWJlE4eiXZdva
	 Ch+fMSnJHFKbfVLviDzpvALO0dQOER4Sz2tGK4x/f6xiLxZVQyHWkYdLlgazZXiiMLw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798393605;
	bh=nPXWbFMh95yg0gK9s9tkhhVArL92EjUA17L6dhT7uCA=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=ZyQoiLl/LRwwL9/nbxlT4KtuRwFUWDZ9OpQS8Fu//fzEKMWYh4OZrSL/O+y08uwL9
	 VEZOEKH8MEQv1dcOF0yWqvYdxV5Ts3Laal52eE7dC4hyVSP0b8YDSL7Qzy0la+rJ/W
	 VvoIvRb3e/ovcpxzwOf+v6c847Q1vZ66tFIAQ1uwlOahrjzBi1+/PaMTB233GXYGYo
	 X2ZhQ/t29O+x1F4Lw8HTZiLxOyGAb8rh6J1kfeKXoCBbe7A2U76AKIh19KJcgVYldK
	 tFeOdel/7vZihfjv+h0yD5TnfRvpco3FMGOc5iaxY3lcQiJDGelcwD2gz8KXgvxm6C
	 +n+YOFsDNCORg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DA8E540540;
	Sun, 27 Dec 2026 17:46:45 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id CC1DCD1
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 17:46:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id BE35040540
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 17:46:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ci_vGMOjobq4 for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 17:46:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org B0C5640536
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B0C5640536
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 17:46:41 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 555B6C12D45;
 Sun, 27 Dec 2026 17:46:38 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 58CB0604C9;
 Sun, 27 Dec 2026 17:46:39 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 31F0111550051; Sun, 27 Dec 2026 18:46:38 +0100 (CET)
Date: Sun, 27 Dec 2026 18:46:37 +0100
To: Julien Olivain <ju.o@free.fr>
Cc: buildroot@buildroot.org
Message-ID: <azFO-fj-nDpLQ0tH@windsurf>
References: <20261227144540.774773-1-ju.o@free.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261227144540.774773-1-ju.o@free.fr>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 1/1] package/fwts: bump to version 26.11.00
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 27, 2026 at 03:45:40PM +0100, Julien Olivain via buildroot wrote:
> See release announce [1] and release notes [2].
> 
> Upstream commit [3] updated the homepage to github project page.
> This commit updates the package Config.in to reflect that change.
> 
> [1] https://lists.ubuntu.com/archives/fwts-devel/2026-November/014240.html
> [2] https://github.com/fwts/fwts/releases/tag/V26.11.00
> [3] https://github.com/fwts/fwts/commit/67529f63a4e6f7144d100ce543856f7666946dc3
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
