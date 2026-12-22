Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 541DD606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 18:46:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Gx7SAz8y;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=KoHksiba
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2E696608D9;
	Tue, 22 Dec 2026 18:46:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iKqxkXfwpSdH; Tue, 22 Dec 2026 18:45:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4205F60A93
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797965159;
	b=gLGgwn0Cr0YdXgl2cqLUpSlOTUdDwMqxICMbK+3au1uF/LrTWPLUCPcPJnyMczMd23+6
	 emoHwJi80ECedrnzlcAJ0jK8pb4buHCdNrxrwLMA2dm18pUe7IIZ4sOAJOpNl0IyQUgWC
	 9CxwChrMrLLXkC99YEMzJjZ9XP1kbnjtS/xoGN4ckIsPp9xYZix+CQhEnEpqzEO5WRQ0d
	 3CfNxxSsYBgE8LmONCr2q4UMsFgVvoQDEWNtBzPc0hq1LY0mwVlB5eQ1SgFZCFp6gHtZc
	 i4C4wbeKMORPljUm6y3Y7heN4YKsvSOMVW3I4AkZPxJlNtyiGPn11VWDT9vzzwtO0Jg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797965159;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:To:References:
	 Content-Language:From:In-Reply-To:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Transfer-Encoding:
	 Content-Type:Errors-To:Sender;
	bh=lbF5ZB05SdxmIlWaYsAcDkYMTWdDob/e6pJ5ekFjLYI=;
	b=eof4y2k2tOaOfAXCxY0jK/W7EO56HKSI5jUHRc9E93YDTWER9+u2bG8h1KmTB54+T8uL
	 EUXr1dCzaHXJd86gN/g1AnpN48FTtnWyDWODuiBqARSbr2xPqlrewsUUch4KM6Vc64DUN
	 1FcUYbml6Y5sJK4QLoR1IIWzANHnXAhs1OL3h9Msh3RIGaU43MjB0eUUBm8+9uQYUTWqP
	 xQuPbQOduNpgLDg4QJxjC38cy316ZARkExCuSA2DitdBj/WyRIEuADlXFeeMM/uhwfsO2
	 IkCstsIn5Eiqs9g/iTWICl5/zOEt9f9Ko3Q9wx/Bin7oO4SPeGm6YmW14sqz/3pJL8g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797965159;
	bh=lbF5ZB05SdxmIlWaYsAcDkYMTWdDob/e6pJ5ekFjLYI=;
	h=Date:To:References:From:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Gx7SAz8yjOmf04HJITPXq6gFuI09BGbOmjcaGDJoodPvvdQrFXqvVoDcXgd1L/qsy
	 untWvcTzB4Ju3qisdc4ARMR+/SAnWQjSLvzxOKiMFQtW4hWhwtb6fG89xfNtSCEZfo
	 aU5AoiOAMzSrSZEEb37DUu7Cj974vuVP0qBw4TwbCBezsbNz/dDoXsquKmW/sw3Evy
	 AE857UEVFmYqSz4O14hfOXX+ZBelIafiu4WiU33hxpux3g6sKUSw1YnvpLQhD+P0dT
	 UetMeBmWiUb4+ssCopSuFrO0qP4RB07WJb4Gd8235FqC/ED0BBX6tCPXkkFDNIN3If
	 I632p7LvtEpmw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4205F60A93;
	Tue, 22 Dec 2026 18:45:59 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id DAB79352
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:45:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C07E140674
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:45:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MMjxUAwlNOLw for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 18:45:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 57B484036A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=62.149.156.72
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.72;
 helo=smtpcmd0872.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=KoHksiba
Received: from smtpcmd0872.aruba.it (smtpcmd0872.aruba.it [62.149.156.72])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 57B484036A
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 18:45:54 +0000 (UTC)
Received: from [192.168.1.4] ([87.2.175.133]) by Aruba SMTP with ESMTPSA
 id g4rvxAa9983fQg4rwxTYvc; Tue, 22 Dec 2026 19:45:52 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797965152; bh=9zA18oNGsOW1VpO7xluXT6grUs14gdblU645NcKXwgw=;
 h=Date:MIME-Version:Subject:To:From:Content-Type;
 b=KoHksiba6CvSYG3hviGqMM06xRahNqJpIJgWlsEBc4CJyut3sm7/zNfwJTbQWHgly
 9p9FPqO5R8nOSfwup489ZY5xKu/OzWpYhQRfKkuV+1qTy54tgUdfkneYDwhBqF0eVg
 5EuedLsmyr9VfBJT+Ol6vR3mduOMTDdrt3OsrEeCnedIvySC3FI6EgoGbLwxvK3p+i
 7oxXSFvEbUu5efUWD5rs0n3pu249e+owUKMfgftp3VP8fr+Xb7k9cie0cL0+6aUs6S
 VO8N1SbRim5+f+9iDbz+yOGDnemtqV9G/jA+hOwx090zpHNXPEt3vcmF3jGpUcP2In
 DDvDFqVbLZjUg==
Message-ID: <81506a43-aaa4-4e5b-b669-3b399328f05d@benettiengineering.com>
Date: Tue, 22 Dec 2026 19:45:51 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Janne Heikkinen <janne.m.heikkinen@gmail.com>, buildroot@buildroot.org
References: <20261222182915.881940-1-janne.m.heikkinen@gmail.com>
 <20261222182915.881940-2-janne.m.heikkinen@gmail.com>
Content-Language: en-US
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
In-Reply-To: <20261222182915.881940-2-janne.m.heikkinen@gmail.com>
X-CMAE-Envelope: MS4xfCexxv5zldwFxNfSMbfGv7ohdY9/woTRSfI3jN64h2fqA+3TWUbIiMrl5prcAUJhedyd0ujLH3l3czqGjtYzViSQhluj8Wt+AC/Gfx/MR56haIW8Ds+T
 bZnrKYXpsouxJ2FrkQAYYo2jMs6q/sjVdjctp8sWWlWpbsD6c3u8aMhvP16UTeI28TKJCDOmMRhICdIFhoMGg6Xgrub1Rzw73JHZjl8L8cjVH5R2MWVNHhkU
 xhpOiPFXFV/x+PkRzuMQYg==
Subject: Re: [Buildroot] [PATCH 2/2] package/ne10: reintroduce ne10 using a
 maintained fork
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This patch must be squashed with the previous one because as is
this patchset is not bisectable.

Thanks
Giulio

On 12/22/26 19:29, Janne Heikkinen wrote:
> Added fix for these:
> 
> Removed ne10 from Config.in.legacy
> Removed accidental "X1" letters from package/ne10/Config.in
> Restored source/ne10 to package/Config.in
> 
> Signed-off-by: Janne Heikkinen <janne.m.heikkinen@gmail.com>
> ---
>   Config.in.legacy       | 6 ------
>   package/Config.in      | 1 +
>   package/ne10/Config.in | 2 +-
>   3 files changed, 2 insertions(+), 7 deletions(-)
> 
> diff --git a/Config.in.legacy b/Config.in.legacy
> index eae9d9c5ee..030aedde6d 100644
> --- a/Config.in.legacy
> +++ b/Config.in.legacy
> @@ -152,12 +152,6 @@ config BR2_PACKAGE_MPD_LIBMMS
>   	help
>   	  The MMS plugin was removed in MPD version 0.25.
>   
> -config BR2_PACKAGE_NE10
> -	bool "ne10 has been removed"
> -	select BR2_LEGACY
> -	help
> -	  ne10 is unmaintained and has been removed
> -
>   config BR2_KERNEL_HEADERS_5_15
>   	bool "kernel headers version 5.15.x are no longer supported"
>   	select BR2_LEGACY
> diff --git a/package/Config.in b/package/Config.in
> index 143b0f318f..9c14ff4b6c 100644
> --- a/package/Config.in
> +++ b/package/Config.in
> @@ -1906,6 +1906,7 @@ menu "Hardware handling"
>   	source "package/libxkbcommon/Config.in"
>   	source "package/mraa/Config.in"
>   	source "package/mtdev/Config.in"
> +	source "package/ne10/Config.in"
>   	source "package/neardal/Config.in"
>   	source "package/opencsd/Config.in"
>   	source "package/opensc/Config.in"
> diff --git a/package/ne10/Config.in b/package/ne10/Config.in
> index 0d7383d4fc..11f2c85a7a 100644
> --- a/package/ne10/Config.in
> +++ b/package/ne10/Config.in
> @@ -1,4 +1,4 @@
> -X1config BR2_PACKAGE_NE10_ARCH_SUPPORTS
> +config BR2_PACKAGE_NE10_ARCH_SUPPORTS
>   	bool
>   	default y if BR2_aarch64
>   	default y if BR2_arm && BR2_ARM_CPU_MAYBE_HAS_NEON

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
