Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38D5F606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 13:42:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=pRdLeraZ
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1765E4074A;
	Fri, 25 Dec 2026 13:42:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id fb4mbymnNE1d; Fri, 25 Dec 2026 13:42:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 851C3406B2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798206156;
	b=swZiVfKeo8/dUvqLzmtMOuTp1u9KPWr2qc7FqLJtbs4WqMNx/7Opy8CuvjLKtXHxkAYo
	 L2nd7RYiRxLLXqSxu4gXeiLxtT+V+WqbwxaWg6yvuhRWks5RefRKLus2ftQcprjM0KzHj
	 iyQ92yZ2MgRSChZ81RoleNoCksSFnpvwPRds6H4IQtmptrdk4XG3nkfNaIgYklyfxXlfH
	 GBalOH/EMfTVRyR20y8eS60D6/3yMFQWM8L3kVOjXs0f9FKVUKUhENWZbEHLSFOOg0V2D
	 ZxxOQGGPc7DbvFM5LIMklB/UNQ3y4ProlMTkzFdU6iVOcz1exM6J4Bd/SobRTU9BrxA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798206156;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=QSg2vklyuJvVDcVW6MdGiBbj7RJ2x0fn8WQDd3O64rQ=;
	b=ESoeUNk0jZkcr2jzFJ/xfU/2mFmIAJk24OJ+Axh6zdTNgWZXgTOQTQ0EXKkDP3YF1ONH
	 s88pYKN2n+AkcxXCkp8ZjScJjR/Cydd5SldrecLICmdmoV+rfbmIJzi/IVJkPs6N2R4ft
	 MdKes5wfOm7BSnKM0yF27YgBXAezN08X17n1OPg91Dr9kmM8QdwPYEYWZ3mu5JKdXYOLV
	 lO6RNdHFhjpdaB2fwhNxprfdedCUKpFrHJm9Hy0S4RgZCEO3P4Swe4wv8wTcWrbIBxIW7
	 V0rST6gaob3dDdBg/ia9U/G3J/KEB58eC2I+VWLjVMVAVMNJCsztpKWWusavoubV6Vw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798206156;
	bh=QSg2vklyuJvVDcVW6MdGiBbj7RJ2x0fn8WQDd3O64rQ=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=pRdLeraZx8Aihu+/oegIrPkIFQldoeAX6BllUE0FsJGw94WqX7MoG60jFkxnNJ42d
	 IF+h2KZx3CVIXzBfMsKih9hlmTNa21G5H4nCCBBGmTjQjMxqrkmw2psdrQkZBVMkxr
	 YD+0Tvripyg0I2+rilT6RdNQMJxX3CX32yMuLz1SHfYNAYjmsQe4WJrVaxsNEKgm8+
	 PYmoov/kQEWxChLoG1IoyLCM3zZDUF2vlNyjyN9+k/CUN00oUgj31SPQ9HDG5rQ1QB
	 oGCSsxFl6z5IYpfLlASisoqRp1n7HyRS6VXktKq1687y3m9Hbxor003OcKDa/NuMXt
	 J+FLTOKpdeTRA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 851C3406B2;
	Fri, 25 Dec 2026 13:42:36 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id A53A46C
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 13:42:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8B2FB60644
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 13:42:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uQKbh_zkggdC for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 13:42:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 78D806063A
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.85.4;
 helo=smtpout-03.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 78D806063A
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 13:42:33 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 10E334E41AB9
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 13:42:32 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id D4329602EC;
 Fri, 25 Dec 2026 13:42:31 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id DB00511550051; Fri, 25 Dec 2026 14:42:30 +0100 (CET)
Date: Fri, 25 Dec 2026 14:42:30 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, James Hilliard <james.hilliard1@gmail.com>
Message-ID: <ay5ywMkZK_E3fQMr@windsurf>
References: <179819786831.2754058.4034057184016698419@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <179819786831.2754058.4034057184016698419@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] package/libjcat: pass TARGET_LDFLAGS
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

On Fri, Dec 25, 2026 at 12:24:28PM +0100, Giulio Benetti wrote:
> LIBJCAT_LDFLAGS overrides the default TARGET_LDFLAGS, so -static is not
> passed in static builds. jcat-tool is then dynamically linked, and it
> can't run because there is no dynamic loader on the target.
> 
> Fixes: 359b3228e246 ("package/libjcat: fix linking, add missing intl library")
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
