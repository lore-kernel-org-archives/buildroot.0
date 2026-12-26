Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA759606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 11:12:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=U729W6dC
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7E02E80A83;
	Sat, 26 Dec 2026 11:12:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Fe2_hRS5JT4s; Sat, 26 Dec 2026 11:12:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org C944D80C6E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798283522;
	b=KyhEtV5an4Ayf9SUgl2m/fO0ngde6IR/jTIiiU7HN+p4QnUjnmt9O1QWCYRarfAix50i
	 cN8uPWIfducLKiJoa5PkC+CUDqKQESfprQYgpw0fYN2389EbyKKT+aqLv+Nm9bYWWkSn+
	 1IdH/6rFfSyR9CU0gvi0Xh1XjOXlGBYZ0B+dJU4yuyVEZtCnILKtbNzbgM2+Pb+fTdpTr
	 GgkwCp1QWg/rLirkmbg33X0ABD7RfiDegHHsNrz0tszEEJWXC8SsxgZQFeb6pcNAUTtoz
	 gC2oQZddTFsKf5MoJxi/NT4L18lbbdR+XhvCGF08J8qAHzhR67Ej1up+WFOZTP5J/hw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798283522;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=sIq6Fw24Bdjh8yVgBrX0jg0+mFQTRaipHsD4KZCYlJ8=;
	b=oh7LOQV5VCtw3uMWw4v2fC3Wg9KBN9Z3ld6OmWChosBz0cvNZbgq2wjePRckAAW4FSJI
	 DRrvHHZEUXAj0g3Ra2g60ftqsBzGAWwoBfybQmEq8jgaYBE/WULgVVfNnQNGQvq3zwETa
	 1ROsiFQ2PvoGhdGeXU+1uAz2kLmRY2X15nErMwP8jHNBujGwx8qcVwzGAG4D6As8wpdBL
	 4brjxmH8ox+5y1E906g248BVBs4Fo+ohdb3JF8Ke3v97MUJpKgKKruSfVsqL/sFG3qWbF
	 LClfVptDmJaoS2wCvJ5ij2FUdln+JkXOxMV6DUqNESDfwluW+gBtKHOHwLCv7r7ARXA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798283522;
	bh=sIq6Fw24Bdjh8yVgBrX0jg0+mFQTRaipHsD4KZCYlJ8=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=U729W6dCB0wa5tDbsQAJcwiifabT+eewwQPKwZdiZqaYjVw+jFC2Ru//K7muLswAw
	 02tng0MmJCRAChEnb1GI/h435P9mCuFNp2A65Yqqj04FBGWDNPAhrPMxBAeucgM+Tw
	 cks34pekrVqh2IuFqYTRudqGKF1M9hCgUh9rCh5bhCkX/ZQ/zkPavMCFJN1eqK0mha
	 hGYuWyJBuW+KCMx5qayPlm6VV+19CvSG5AWCXxwa9fiSTC7P05oqY1uq+36p1R1QlA
	 Oy4y6sRgsDfN5/zUNCOgerNknMPD41ipLDbWTUfr0S06C0Bd0cmClWinBEG4Q3+BuU
	 a1jH1HkDEFOVg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C944D80C6E;
	Sat, 26 Dec 2026 11:12:02 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7B01B6C
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 11:12:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 6037040644
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 11:12:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6yKk4lFY7mYx for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 11:12:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 1490040631
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 1490040631
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 11:11:59 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id ECAACC0D63C;
 Sat, 26 Dec 2026 11:11:56 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 0030D608A6;
 Sat, 26 Dec 2026 11:11:58 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 0F41311550051; Sat, 26 Dec 2026 12:11:56 +0100 (CET)
Date: Sat, 26 Dec 2026 12:11:56 +0100
To: Gwenhael Goavec-Merou <gwenj@trabucayre.com>
Cc: buildroot@buildroot.org, 
 Gwenhael Goavec-Merou <gwenhael.goavec-merou@trabucayre.com>
Message-ID: <ay-gybT7pmm8x8PW@windsurf>
References: <20261226100652.189431-1-gwenj@trabucayre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261226100652.189431-1-gwenj@trabucayre.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/gnuradio: added
 PYBIND11_USE_CROSSCOMPILING to avoids failure when host and target size
 differs (32-bit vs 64-bit)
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

On Sat, Dec 26, 2026 at 10:06:52AM +0000, Gwenhael Goavec-Merou wrote:
> From: Gwenhael Goavec-Merou <gwenhael.goavec-merou@trabucayre.com>
> 
> When the host is 64-bit but the target 32-bit, gnuradio fails at cmake
> configuration time with this error:
> -- Found PythonInterp: /somewhere/buildroot/output/host/bin/python3 (found suitable version "3.14.10", minimum required is "3.9")
>   CMake Error at /somewhere/buildroot/output/host/arm-buildroot-linux-gnueabihf/sysroot/usr/share/cmake/pybind11/FindPythonLibsNew.cmake:224 (message):
>     Python config failure: Python is 64-bit, chosen compiler is 32-bit
>   Call Stack (most recent call first):
>     /somewhere/buildroot/output/host/arm-buildroot-linux-gnueabihf/sysroot/usr/share/cmake/pybind11/pybind11Tools.cmake:44 (find_package)
>     /somewhere/buildroot/output/host/arm-buildroot-linux-gnueabihf/sysroot/usr/share/cmake/pybind11/pybind11Common.cmake:243 (include)
>     /somewhere/buildroot/output/host/arm-buildroot-linux-gnueabihf/sysroot/usr/share/cmake/pybind11/pybind11Config.cmake:257 (include)
>     CMakeLists.txt:321 (find_package)
>  
>   -- Configuring incomplete, errors occurred!
>   make[1]: *** [package/pkg-generic.mk:263: /somewhere/buildroot/output/build/gnuradio-3.10.12.0/.stamp_configured] Error 1
>   make: *** [Makefile:83: _all] Error 2
> 
> The solution is to updates the GNURADIO_CONF_OPTS with PYBIND11_USE_CROSSCOMPILING=ON to prevent pybind comparing host and target pointer size.
> 
> Signed-off-by: Gwenhael Goavec-Merou <gwenhael.goavec-merou@trabucayre.com>

Thanks, but could you provide a Fixes: tag that indicates which commit
introduced the issue in the first place?

(Also, if you could wrap your commit message to ~80 columns it would
be great. Of course, not the log output, but the explanations
themselves).

Thanks!

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
