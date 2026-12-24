Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15B01606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 11:27:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=DMZKVvgJ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D53AA60B75;
	Thu, 24 Dec 2026 11:27:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wbbpur_pC21J; Thu, 24 Dec 2026 11:27:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 004C660B44
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798111668;
	b=ihl63g3dh5tGxqp7ESdfmjkXYxxj7bHcoyx9X84Zc3wUZ8pvnPEPl2Rd3UzFYiIChUj6
	 NcOQZxMuxDH7iCuNJNUYnMHwYhJeNer651HRWZh55aygWmSaLYeHqMFONDaGp6tF+prto
	 rGjjjBzKqGXrRETqmG0Iy/YilIpN8B32TTmLHT/D2OhDTGwAO9N055h/ZkHfbzcBmu3pa
	 X05b5sSITi77iI9yZF5tGJJz0aSxzsV7ULe+j3qROe00k09WhcoNmQRCB19OSc6kJ7BEk
	 Gsd5G8wh5UUcw/WYpP1UDwoBrqTtIb8ni5j4VsnZ2UFfeo18EhJp326jroLfTtByJeQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798111668;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=RoOo30MxmFQMWLP0HWeWXXQ5Ty+GcMYaBdr7xwpGiTM=;
	b=agklJzm8JGCmC3DDbAdfdweTHaBy6DyN+AuV8XzEOQ1os4I2JcXPKLYGQva+WKg6+JW1
	 AY3NGvc/2Fpi5ijtS3gRW7ogL2aVRC+vcjR/ySWJGCSWdmV9L4ULkHUi1NJilddBh4HV/
	 IBwxGb34HGtf//d4Vn/yT0rDeVMq+Hpb2XzHKoZK6Fck72nwn2SUFHOMyL6FVriroQM0L
	 t16bbmncCAOBwVgeMUODjicG5bvSCKhzaxtn4XMfU0xtDH80j9xX88b4hgBYZJtU05jAW
	 /kyQEZSsy2Sv0oFmthMmwtCv6+R9GBbfdvO2xd9lzOhI2vEOzcdO0w4P+RPLqv/fvLw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798111668;
	bh=RoOo30MxmFQMWLP0HWeWXXQ5Ty+GcMYaBdr7xwpGiTM=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=DMZKVvgJjz3C2uJoG/rEmrfT9plMS3sDKPWJCvjrZwCOCnzIfpV8nFBx4SUOlIgC9
	 BM7l0k4pqHclMG54ud77vGZfJLzqfJlbAVsEbjAa5Cowgdj5aXyHBE01FxJzRw9Vm/
	 b6RZFGRb+FBsuqAdI0G5IDsfkZvSmC8bTNcQUliai4hzj5d/D7ZOt6gQ7/u4b/Fo5C
	 HLPr8A/tfaiaA5YxRJjiOIQpxuaxrhkhHfgHjyY/Es01S6MqQgimVcZ4q6zwYX8laY
	 KsnCZH7KpGV5zEWxRjud8SM3AYcABI+DdmMhD5Cc4D+6eKDNCnWjqM4YLLOehVCzUC
	 lYiN3HedFRCOg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 004C660B44;
	Thu, 24 Dec 2026 11:27:47 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2357F3A4
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 11:27:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 08EF580F33
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 11:27:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nlCSiBtW-0Zg for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 11:27:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org EC7C580F2C
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id EC7C580F2C
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 11:27:44 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 26F41C0D61D;
 Thu, 24 Dec 2026 11:27:41 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id D707B604ED;
 Thu, 24 Dec 2026 11:27:41 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id E9503103C0F75; Thu, 24 Dec 2026 12:27:39 +0100 (CET)
Date: Thu, 24 Dec 2026 12:27:38 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Denis Bodor <lefinnois@lefinnois.net>, 
 Michael Vetter <jubalh@iodoru.org>
Message-ID: <ay0BhKe8F1etzUvv@windsurf>
References: <150a6b627427b1d822dcb7084471ef5faa2216e5.1798102464.git.giulio.benetti@benettiengineering.com>
 <fff2a909303c19ab5de34fd7eadd9ec9b2481785.1798102464.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <fff2a909303c19ab5de34fd7eadd9ec9b2481785.1798102464.git.giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 02/10] package/libstrophe: handle optional
 zlib dependency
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

On Thu, Dec 24, 2026 at 09:54:37AM +0100, Giulio Benetti wrote:
> Since version 0.13.0 libstrophe checks for zlib by default for XMPP
> stream compression. If no other dependency has installed zlib by the
> time configure runs, it fails with "zlib not found".
> 
> Enable compression and add the dependency when zlib is selected, and
> disable it otherwise.
> 
> Fixes:
> https://autobuild.buildroot.org/results/8e0e0d52d7d871b0fb3616c0416570874da79df1
> 
> Fixes: e4b9ed4792cf ("package/libstrophe: bump to version 0.13.0")
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Applied to master, thanks! It's however an odd behavior from
upstream's configure script. Normally when --enable-<foo> is not
explicitly passed, optional dependencies are optional, and things
don't fail if the dependency isn't available.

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
