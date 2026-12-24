Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37A49606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 13:10:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ViRNuOuY
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 094846062D;
	Thu, 24 Dec 2026 13:10:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8BLFueWk4Kjh; Thu, 24 Dec 2026 13:10:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 2804A6068B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798117832;
	b=lnDn7HMHNi98kJ0uhlS53BrLK477c7dE/zwEhYdJfcmUiY8POUktHYkbm5oRmIe1LSbx
	 xfxis57F7C9RUgAr3dyyAFNER7cW3R2xGaySfuANE+5lXiDfDWz51ITwl8A1LJ+IGwROc
	 1P5Ilj5gp5+k7Ue/VjPiGVJQ7T2nxpMapQjH9/c+VrJxNWaQb4eL+PVXsrsSlxg0EBbvk
	 GnPkZI2H0jljt9KLMYVOgQqsk4kVIW1cIMbPjIAjQ6dLViuD2fV2f0gvwIKtcKiRaUMfM
	 fYX9WbzByCi3q6flIUpTJwQ2YIe/fFxh3KxnSmc894tvw4GvkIxpqAHtdEk06zCXbOw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798117832;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=dcPDgyCgXcUNGepIZthY1/4ioD6lAfIhjGq6FWk9Oik=;
	b=B826CW5UkMbQfuiqCW6i2ZdDXd21r7YWaj4DYB0CrI1ENPDPdYg0Dr9sd1UZcRe+KB/L
	 vv+qr5HlwZbRKmIO4IelIdJff60nuD2sIh4KIwTMFCZfuE6VsS/aY15rBgMEexGhGpMOw
	 /Zg/0JsGgs3eFj0tMCNOKn7MOyC/1DWSRkyy1nohC+AlzZE7Ez9y5O9dGbi+usHyn8xWm
	 zzKzwOWNvyKojrtNhZMaU995FHrv1RudsZD8P3Ctu3nvq7z67Sx6+fGfClkLO0d+e0v3h
	 LXHw4MdqTAo791MNHTloyaYYctvzFjhwmTANTS/ZM6EoEJz/hv5ehsCo8gS1EglgXbQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798117832;
	bh=dcPDgyCgXcUNGepIZthY1/4ioD6lAfIhjGq6FWk9Oik=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=ViRNuOuYjfwCgaAbrwL07qNk0I560cxYhAW2vfIOuJmninnh/YQDYnQpd0KJVDRze
	 eUS/IPQpdp6nOkAaDbNygJ2wvU5rJQKVvBJK0fvwjEE+UC7+nWttDLPFA68ZO+JlbF
	 rXHl900zNh7bSt22wL6FhjWQGI2CFdNQxQnWSNyifqFKZprMZId75AqPd2LLyCtii2
	 3R8pn4zQA1ZQPBtDygelILq9x6NDTC8hndqpgLyTSQhbY5dSot1Tkg16K/mG0gsL7B
	 Qs0u0d+34xGgwqeFL3JdFk9rE79N1SCVgFDt/XbSwKk6rWC3Dk6Ni8KhxxTxog3vhU
	 xXaT8ccf42hfA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2804A6068B;
	Thu, 24 Dec 2026 13:10:32 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id DB05C75
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 13:10:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id D82F46069A
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 13:10:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SpCUm6meMLuE for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 13:10:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org BD5B86068B
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id BD5B86068B
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 13:10:28 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id EB7E5C0D61A
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 13:10:24 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 9FDBF604ED;
 Thu, 24 Dec 2026 13:10:25 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 1E763103C1479; Thu, 24 Dec 2026 14:10:23 +0100 (CET)
Date: Thu, 24 Dec 2026 14:10:22 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Bernd Kuhls <bernd@kuhls.net>
Message-ID: <ay0ZhSvfAKgzLxdW@windsurf>
References: <150a6b627427b1d822dcb7084471ef5faa2216e5.1798102464.git.giulio.benetti@benettiengineering.com>
 <0fe82e631a26c5fc4e8402c65e96f52fc5a790ef.1798102464.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <0fe82e631a26c5fc4e8402c65e96f52fc5a790ef.1798102464.git.giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 04/10] package/libyuv: disable NEON with the
 ARM soft-float ABI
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

On Thu, Dec 24, 2026 at 09:54:39AM +0100, Giulio Benetti wrote:
> The new CMake build defines LIBYUV_NEON on 32-bit ARM and builds the
> NEON objects with -mfpu=neon. With -mfloat-abi=soft GCC does not define
> __ARM_NEON__, so the implementations are omitted but the dispatch code
> still references them. This breaks the link of yuvconvert.
> 
> Define LIBYUV_DISABLE_NEON in this case to disable the corresponding
> dispatch paths as well.
> 
> Fixes:
> https://autobuild.buildroot.org/results/00859e5634aea34ac7affa4604833faa0b7df99f
> 
> Fixes: 92e1a1552234 ("package/libyuv: bump version")
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

I was about to apply this one, but I believe we should really
implement a more correct fix that should go upstream: CMakeLists.txt
should not defined LIBYUV_NEON is NEON is not actually usable. So
CMakeLists.txt should be improved with a small test that verifies the
availability of NEON, instead of just guessing based on the
architecture name.

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
