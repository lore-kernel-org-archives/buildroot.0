Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 953E3606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 14:12:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=cPjwfiLc
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6CB8C80EBC;
	Sat, 26 Dec 2026 14:12:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uJEPJKvLr25i; Sat, 26 Dec 2026 14:12:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 84A1780F2B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798294355;
	b=Hvbdi6KrJIt2fqEQmWFHUH3/C7UxEkebgH6goBHCuTwHoQHSmaG0lqONEfiPYZemAPXR
	 mCpF8OcZuYFtJyOiQRaAJGuiqzI4fYynIAS8AMxPc3tILZbpsK61VOB2EtfACMM5FC/OO
	 JtFGurxU1eHGDapUz3oJlOdzYu1LljHJr71zEhnXzeDFciBmkUS9ij6afrGZdgQQvmGIL
	 qiJJO3SI3DVZC3DUyYueNOemD9b/UJJeT35VLZBki0/u/2zoU5WjbMdFDNmSoCzDfiwVK
	 IKYy94CLHW43aIPW6xL33uoNBTMbJvUAB66M90Phatm2Y4Is9RiCqIqurOfgnI7rhdQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798294355;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=uEDx4XFyeR6WOu9SWpxZFyOq8NTBQ0a4WVriFFvPVaI=;
	b=EEC1arnbasWnWUjt92+uAO7bw7exR+QVYZw3waQa0AT3zTOxyEaViVhELe1EtzZTczSA
	 0E50oeIeTuUCv9/0ES9NqaZ7qPvIFmVNw9TF0M642w96XbMrHdot+iFSsGhlLCSH94Sk0
	 IZSmYgJRe2Wk8EATO5zYwh8en+szczws4GoZX58iD8cAWFjmufucQTkuoFqwY+AI/V1yT
	 04qMm585YqajzKlwXcBwnRMzmcwIVDYGs/xgl5y6Hr+Chw3KwI7P/Mt6tlQZwYB64kMIp
	 WavcIESJGQFIUG99BlGE20p5u23fvp/vM6PWEoRhpThFMwyKXBKziuB3VBfxlcIzr0Q==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798294355;
	bh=uEDx4XFyeR6WOu9SWpxZFyOq8NTBQ0a4WVriFFvPVaI=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=cPjwfiLcmk4rg2AM2yhgL1s1uLvAFCMhNK3F+4xNT8dm5lbsuT+UGhhIzhYfmAUgt
	 tknYpEXp/v1aUlqwUuBHCS4rgTwVxUozjqux5AKsA67oh6SQ8F5rL12rDoONaqIa6A
	 zREWiU1PPXP6JmPtsR+NIMGTawIAiK8zSSaD+QruBrCLAoJLWoEm0dNBaONMq8WSEN
	 lpUX0vvcJzVaVjt1ArHYlEknegypQzcfrhBEswLHF/Uv7X8m6XQ855qgbJD7+dtU8u
	 imZ040GcRuALRvdZeT9jnHVU8+Nq0J1hCOapEvxIkwe0G3nyfHCy0kk8aLNCO0Am3+
	 BzWw0UV82BmEQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 84A1780F2B;
	Sat, 26 Dec 2026 14:12:35 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id C9BCD2A8
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:12:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id AF94D80E27
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:12:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id n4M0fboF1de6 for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 14:12:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org D7DAD80DE1
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D7DAD80DE1
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:12:32 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 60968C0D63E
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:12:29 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 6BB64608A6;
 Sat, 26 Dec 2026 14:12:30 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 68EC811550051; Sat, 26 Dec 2026 15:12:29 +0100 (CET)
Date: Sat, 26 Dec 2026 15:12:28 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org, Julien Olivain <ju.o@free.fr>
Message-ID: <ay_LRHpgOpEWqYLH@windsurf>
References: <20261208120832.2767018-1-yegorslists@googlemail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261208120832.2767018-1-yegorslists@googlemail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/zynaddsubfx: fix build with musl
 and gcc >= 13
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

On Tue, Dec 08, 2026 at 01:08:32PM +0100, Yegor Yefremov via buildroot wrote:
> With musl, the build fails with:
> 
>   In file included from /build/zynaddsubfx-3.0.6/src/DSP/Filter.cpp:24:
>   /build/zynaddsubfx-3.0.6/src/DSP/../Params/FilterParams.h:102:9: error: 'int64_t' does not name a type
>     102 |         int64_t last_update_timestamp; // timestamp of last update to this structure,
>         |         ^~~~~~~
> 
> Several headers in src/Params/ use the fixed-width integer types
> without including <cstdint>. Since gcc 13, libstdc++ headers no
> longer pull it in indirectly, and on musl no other header does either.
> 
> Backport upstream commit 806674849b27 ("fixed cstdint issue in
> msys2/mingw64 windows compilation"), which adds the missing includes.
> FilterParams.h has no <stdint.h> include to replace in 3.0.6, so the
> patch adds <cstdint> there instead.
> 
> The missing includes have been there since the package was added in
> commit 18a863063735 ("package/zynaddsubfx: new package"); the failure
> shows up with gcc 13, and commit 56e7ca5dbc46 ("package/zynaddsubfx:
> fix build with gcc 13") only fixed the MidiIn.h and Bank.h cases. It
> therefore affects 2023.11 and later, including all maintenance
> branches.
> 
> Fixes:
> https://autobuild.buildroot.org/results/3aee638622fed5f29871d0bbff4cb4c3fd1fe55d
> 
> Fixes: 18a863063735e2c658fa6947a4e540e9dda6c431 ("package/zynaddsubfx: new package")
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>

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
