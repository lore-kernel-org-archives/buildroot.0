Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3BA6606A31F
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 15:27:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=BZQYuvry
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 91A644063E;
	Thu, 31 Dec 2026 15:27:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id C1kp8Bu9WQfN; Thu, 31 Dec 2026 15:27:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 17193405DD
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798730827;
	b=JIp1QNEowmRvIOjlMSnhpvqJLX1XJl1pLQUKnsM/8606tvoRtaWjA0xdgezE+7IrWllP
	 BzoElo2FHJRkm0Na35w/B7n6hsaqTFgw2HDLn0Eih+RgJ1RpvgOicX7NI/hDhLY9HH3Ac
	 QXvsRlXHFl0jTc0qb3PARkLT9f0c2JLf+8/9G2tOq5if5l71IiupX3+2l9NnEgk6gBUxF
	 FXrckNfLBp6MiYKLpLYu02wxhsUaFgcSgtvYIgSSw0xqyJ8HNlpuS6QTRoO8ncILlOff6
	 qnAZVIaFTik7e+5W0ydTQuaMK/9y/PifbsGbStixEg7SBMWFH2qnlPUkA7IySxPJB0Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798730827;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=njgdBjR8/4RGWIshpw4/Itej5qYCgbwBdQriCPEDDO8=;
	b=SnAG38VTW21SbX4+Zxzexu2ujVHhYZ80OrFn655DAYuozpOBio7KVCmGi7S7+XPz2rw3
	 eKlzlq0Dt6U3MX9WNKma8e6WJIPdBk0XxxeU0/QZTSaDYtX+SqSZw+lED2FkMUYFYl09v
	 vfMSXFYjD7uoaH5i7YbRP5zTKaCX1xZHNSdjNqo2tK/kmhYSd0aqNShnz49dH+E7CbQ3N
	 ytOmguF+132pfUI4gYi/7DYa4n18PZeLDVMOPw2j4bi7WcCU/G93Qri5v79Q0HBKeq2fv
	 mbyxf9EFBqd/lwamG8yP/y3Y65QFqrgTIo3pISITskQiN1pwfocF6Nkp8EVFwo1KfxA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798730827;
	bh=njgdBjR8/4RGWIshpw4/Itej5qYCgbwBdQriCPEDDO8=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=BZQYuvryp0BEzcCp5b0T1bqORKHgvd844X1raMZGIhwttYGKQBBtM9T6pcwebseRW
	 JoWA7JZS4IJ2MxTyYRqkQsOo9afP3QgpfpoPWVnm2Rgqw57DuFaHk9qdXPqouUk50u
	 +S+D0zvjpv8Jcmfoun1VIDOhbXPjJjg3pEmtYIsASAA8LzdYesvKkmhMDslIglwndN
	 p3Lqm8PnwASPTHy9Dfr59spuaE+gflWUbNM6C/c0gmGP0ZgZHMSdUhY515GJpLEJZ3
	 v3UKmLt2PxNylsnhQeAEPvtFuNED2q1e8x/Bx0UwGesdIEJCIYB/kks6EcsCaGGyIx
	 8WBYYWfvmeY7Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 17193405DD;
	Thu, 31 Dec 2026 15:27:07 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 1CDC5448
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 15:27:06 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0DA08606FF
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 15:27:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XPpt7VqIdcUO for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 15:27:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org EF10B606EC
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.171.202.116;
 helo=smtpout-04.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by smtp3.osuosl.org (Postfix) with ESMTPS id EF10B606EC
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 15:27:04 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 0CF18C653E5
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 15:27:01 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id BC3AF60343;
 Thu, 31 Dec 2026 15:27:01 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id A80E111550051; Thu, 31 Dec 2026 16:27:00 +0100 (CET)
Date: Thu, 31 Dec 2026 16:26:59 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org
Message-ID: <azZ0HIXRvSn5nVD6@windsurf>
References: <f5362e8da78003abbb8f03bd3c475f4ff821194a.1798070684.git.giulio.benetti@benettiengineering.com>
 <959f9d68825345df2f27204185f17624c1e5c51f.1798070684.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <959f9d68825345df2f27204185f17624c1e5c51f.1798070684.git.giulio.benetti@benettiengineering.com>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH 02/10] package/luvi: link with libm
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

On Thu, Dec 24, 2026 at 01:05:19AM +0100, Giulio Benetti wrote:
> Since the update to 2.9.0, luvi_compat.c includes lstrlib.c from
> lua-compat-5.3. Its adddigit() calls floor(). With BR2_OPTIMIZE_0 this
> becomes a reference to floor in libm, which the linker cannot resolve
> via indirect dependencies.
> 
> Use the existing EXTRA_LIBS variable to link libm explicitly.
> 
> Fixes:
> https://autobuild.buildroot.org/results/3df3ddf8cc82135ccc72e3882bb2e2ddc0b9eec2
> 
> Fixes: 040ab8155542 ("package/luvi: bump to version 2.9.0 to fix build with OpenSSL 1.1.1a")
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

This should be fixed upstream in the CMakeLists.txt with a check
testing for floor() availability, and deciding whether linking with
libm is needed or not.

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
