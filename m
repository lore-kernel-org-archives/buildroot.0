Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F2D8606A332
	for <buildroot@archiver.kernel.org>; Tue,  1 Dec 2026 13:37:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=M16EjVZd
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E25FA406D5;
	Tue,  1 Dec 2026 13:37:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id b8xG5z9xLbh0; Tue,  1 Dec 2026 13:37:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6655A406C8
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796132266;
	b=R37lcbYwR0QpTXcmpl4jaB7KpFOVUYtP8zynBpNx8ncB2hikgsmaazl6zZRTXHry5UGu
	 eHsWZ2O8JPWm+yU9Q8S/jSk8hULX76pktxvx6tAi6dIea6lTzZDTzPEafWJ9bTZGvpwvk
	 LeW35zOC5yTkZBtLtfxoiatJo6Nwr+1iktJa9bz1NBykfWcouIiP7eu/B7Lr6y0cLAqX8
	 huP1e881i7yOaSKiBwPSx48Nvxj82zG6gu7Kpwa+kWCV1CS+zV48EIyYuHqLNFP3V3lGe
	 ULw7/8DLVc6WTqfworWWqtJBZWgAk4f7O/NtMioHPs+Kt0pG3HoRSB9uyO1mG+zp1gw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796132266;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=8Eus3EvjGn2P4/UVJj2HYaWmHHvcrF35et4HY+55ky0=;
	b=qEWUR3c55cCe8WBULajDcyjcX/6LBn+e2cevfPSGIJu2s2Pwq8c96kNYBUW2SW1Tl6Ep
	 3yhUo2NSqCWrm1wmTsxew9XDzb8Ic1CiyFuFs46dhjPziWrFiS485PqksqppwFUobvpis
	 RYRSzVmlVZ6ajvyl/1xEq1GgnLV0mgy4cmVZl1dN6Z8qeu651pv87lZ0g+J8/HlaYApK2
	 bbQcdEekHEB1bW1bqqKsw9L7+IYOdNqptMy1L9HrPynGCfHBk0ch4F3TkD3Rh7IT3H9R0
	 QDxyQLEu4PY5AowtQlVU4eyNAZui0xdCoDcdGR5Xa62UnCp//J20Mhg0g4DDtqYGthQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796132266;
	bh=8Eus3EvjGn2P4/UVJj2HYaWmHHvcrF35et4HY+55ky0=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=M16EjVZdrtNyN7kR3eFc3AD0CAFpbDoZY/prGHp2XBBVkGk+VbGL+LekZhzcm5bkn
	 WU8TseswIEP8BZFntZV+PAO7ugC3RiTIes6NbiGtWutWvD013PIpWwv+MuTN5jwELL
	 nCuQgrzBN+tNzqbBqE2l9+T9VpdB8ShwjJ3njTe1Zn5U7F+gGR80ZqjQc2ZkiA4q0T
	 bkcJA1B0Yz3Ot7WoO7Yi19Qg6Au7zNdAAn5WNBOVYi58lrkRgfGxpw4rrdfdQ47hsw
	 h9UVcJmeCZBQ2mmPQH+WLIxwiiZShzky61JF5rcPzfy4Wh71VrrubtopIuVbez/BDO
	 12uCT0dNpsIcg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6655A406C8;
	Tue,  1 Dec 2026 13:37:46 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 66EC9D1
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 13:37:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 60E0860730
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 13:37:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BvHuYh4FacV8 for <buildroot@buildroot.org>;
 Tue,  1 Dec 2026 13:37:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 54398606E9
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 54398606E9
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 13:37:43 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 8D04D1A188F
 for <buildroot@buildroot.org>; Tue,  1 Dec 2026 13:37:42 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 5A208603CB;
 Tue,  1 Dec 2026 13:37:42 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id D28DE11EA23C8; Tue, 01 Dec 2026 14:37:39 +0100 (CET)
Date: Tue, 1 Dec 2026 14:37:39 +0100
To: Roy Kollen Svendsen <roykollensvendsen@gmail.com>
Message-ID: <aw7NVzyluLixwegR@windsurf>
References: <20261201130725.346386-1-roykollensvendsen@gmail.com>
 <20261201130725.346386-3-roykollensvendsen@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261201130725.346386-3-roykollensvendsen@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH v2 2/8] package/qt6: select
 BR2_HOST_CMAKE_AT_LEAST_3_25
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
Cc: Zoltan Gyarmati <mr.zoltan.gyarmati@gmail.com>,
 Christian Hitz <christian@klarinett.li>, Bernd Kuhls <bernd@kuhls.net>,
 Angelo Compagnucci <angelo.compagnucci@gmail.com>, buildroot@buildroot.org,
 Baxiche Su <baxiche@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 02:07:12PM +0100, Roy Kollen Svendsen wrote:
> From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
> 
> Qt 6.12 needs CMake >= 3.25.
> 
> Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
> Signed-off-by: Roy Kollen Svendsen <roykollensvendsen@gmail.com>
> ---
>  package/qt6/Config.in | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/package/qt6/Config.in b/package/qt6/Config.in
> index f3a540e9f8..7aea40172e 100644
> --- a/package/qt6/Config.in
> +++ b/package/qt6/Config.in
> @@ -35,6 +35,7 @@ menuconfig BR2_PACKAGE_QT6
>  	depends on BR2_USE_WCHAR
>  	depends on !BR2_PACKAGE_QT5
>  	select BR2_PACKAGE_QT6BASE
> +	select BR2_HOST_CMAKE_AT_LEAST_3_25 # Qt 6.12 needs CMake >= 3.25

Minor nit: the comment is useless.

But we have Qt 6.11 in next, so why isn't this going with the 6.12
bump?

Indeed, as it is presented, it looks like a fix, but it's (apparently)
not.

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
