Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16FA5606A31F
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 16:59:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=gKqVFzm/
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id AB49B80899;
	Thu, 31 Dec 2026 16:59:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Qsemz1021VYU; Thu, 31 Dec 2026 16:59:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 377FB80AAB
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798736344;
	b=p7qGMRVJ6W+rb6ImzQ7lgrHqNAKlBRSsfgaKytV3GS59Gu0ztSNOA+ny7OX/a0WGdh/f
	 I+Pogeg2J7rdp/cKf2Jvuk2AgTUmxN69mr4B1Ft0tovuTYFgpCvZRzlGSS6z4VWusJM85
	 b553Yk+5YfEqduLRNYUrrnsZr1P+gxzCz+BI3UOVLN7SPcihcVE6aoK1wLk+x437T42e2
	 VfPEH4BSpQpiEDx8M0K/u2Upb2nM9z8W0ecLpSK1sF0nYuJ6izg/kkUzdJPFViBhWBydD
	 IVYYgF+gRfHrUsdKamQWJKCBPknpbkSFum7B0FscBj9xY7rpsCrpjgbkRtblfMUZ4hA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798736344;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=VI8bvv7vHvDpwjyULIvLjq+29fN7kLoJ2ecUDBsnzlM=;
	b=rMdlconylyUT23cc59R2ImWEIHAvbO/CTJ9akma7X0TjqkXNLZwYCEAvI6pkc+cYEaGy
	 ojx6+mc061CD1CTimXR9gj0R/upQPCDcNH0qLa+WoOSipKZ9uqzzZeI5WzLiRkRjcP4L+
	 jpQBY9YU5HIvtSMnCdQ6aoYLacU1rRT6gfqsEXXSyLzC78KeT0pO+T2he9ZLWToAgsPgG
	 8L/6QcTuhTjqgVo1cYyYLX4bpBUyGxYl012zYhLEjXytk3MDcm705da9uaDBpnPCmSCcE
	 lptLZYHXPJadLcHd7YNO6Pwi6nduVjWc/j6JCEQ7Sie2YZBytDncR064llFKhuBtmtQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798736344;
	bh=VI8bvv7vHvDpwjyULIvLjq+29fN7kLoJ2ecUDBsnzlM=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=gKqVFzm/TvY228WBq4V14yiOfD8poW4+qZPkDCDG+YOMyHSpaK5R/qz/ATuzVc6H3
	 DFYmUfsxBK7ftiBDv69trcuPobf2mYv54vANfYourNKebY4K6UOWrZMZX/ZsrTdR2K
	 sUs+6Pq9C4qcI4ti+SS0seMOlFmkc0ake7f+l0jYIQMXAb3xjJPwSM/n2L6LX+fpJi
	 PmiziBr00vlaK6b5JoQCiC0RicmzLNLTOCABBSyHtVxt/jc2O954vz4YXSGv70dXKq
	 m7qgmt7pQu5egxM7RfP0CC8Vla8EBH00oCQSo+iCcRYSelRFixqymHzEdtW53fB+oZ
	 yh7/NU2ypOzjQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 377FB80AAB;
	Thu, 31 Dec 2026 16:59:04 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 0219B448
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 16:59:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id DBFFC606EC
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 16:59:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QVgNlFAdB_cv for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 16:59:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 05BEC60651
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 05BEC60651
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 16:59:01 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id E8DE11A022B;
 Thu, 31 Dec 2026 16:58:59 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id B8CD7608A6;
 Thu, 31 Dec 2026 16:58:59 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id EF28011550051; Thu, 31 Dec 2026 17:58:54 +0100 (CET)
Date: Thu, 31 Dec 2026 17:58:54 +0100
To: Adam Duskett <adam.duskett@amarulasolutions.com>
Cc: buildroot@buildroot.org
Message-ID: <azaJxrVlBpBavena@windsurf>
References: <20261127112507.2594905-1-adam.duskett@amarulasolutions.com>
 <20261127112507.2594905-2-adam.duskett@amarulasolutions.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261127112507.2594905-2-adam.duskett@amarulasolutions.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2 2/6] package/flutter-{engine,
 sdk-bin}: bump to version 3.50.1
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

On Fri, Nov 27, 2026 at 12:25:03PM +0100, Adam Duskett wrote:
> Changes for flutter-sdk-bin:
>   - Remove --disable-analytics from HOST_FLUTTER_SDK_BIN_DART_ARGS.
>     As of version 3.50, the Dart runtime rejects unknown VM flags:
>     `Setting VM flags failed: Unrecognized flags: disable_analytics`
> 
>     Analytics are already disabled in the HOST_FLUTTER_SDK_BIN_CONFIGURE_CMDS
>     flags.
> 
> Changes for flutter-engine:
>   - Drop 0001-disable-pre-canned-sysroot.patch
>     flutter/tools/gn now passes use_default_linux_sysroot explicitly.
>     Use --no-default-linux-sysroot instead, otherwise the host toolchain
>     looks for the bundled Debian sysroot, which isn't downloaded.
> 
>   - Rebase 0001-remove-explicit-x11-dependency.patch
> 
>   - Rebase 0002-fix-toolchain-paths.patch
> 
>   - Remove --enable-impeller-3d, which no longer exists in flutter/tools/gn
> 
>   - Add --no-rbe to explicitly disable remote build execution.
> 
>   - Add --gn-args=dart_include_wasm_opt=false: flutter/tools/gn only sets
>     this for host builds, and wasm-opt fails to build with the custom
>     toolchain.
> 
>   - build_overrides/vulkan_headers.gni moved from engine/src/flutter to
>     engine/src
> 
> Signed-off-by: Adam Duskett <adam.duskett@amarulasolutions.com>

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
