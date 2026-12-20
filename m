Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F616606A31A
	for <buildroot@archiver.kernel.org>; Sun, 20 Dec 2026 17:47:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=rZnDKzEI
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D75CC80F28;
	Sun, 20 Dec 2026 17:47:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EZMI4DAm6BdK; Sun, 20 Dec 2026 17:47:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 268E580E78
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797788856;
	b=Uy9jPwJF9aSYYY0DTLE0RkCOZJ1i/Wv8pSDVR/XJNZ0v490ZHHZ0RZziTvLC4NCCVKZB
	 Gv0mMdvwcaKnEyp/Y5ZdDP1U/puOz1JcbtsvmzqTa57GCrAeTY6BoGf6TDOVm8RFt50Wg
	 H7sO4Vp+Zus1j9PZsLOKx78Sd/vYx/U3WvqofZ4t6hICT2VgOamehQen2wALXzKxZkIDI
	 ixLFMLq9ugATS3+3l1QO9EQ//z6Z3BG03VjDu+iRaTRvq6uiCfSQ0PnOsIh2omqNkZdFF
	 zMLSClMCUkWCjUa3C6OLK65P18cTFfSdSAmVSDOrQA7a4HIMIsditxfaBi0LviHzMWQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797788856;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=A+fxgPTxVdIREcjzpJAxsrHPS30lPWg5wJyJlpiJ7F8=;
	b=hqhyHUYIspS4YZ0o4klAueVIpjq9G1gZSeISTP2oiEK70TykoYcgebBXdlJxij8Rkpls
	 MBKcn9W/AMqy8eSTb/zrnPAUtFdZj2AbWO10CBGsToB0eJV7I40st/WNOQwz9r/A5F9OQ
	 Nem9z5B8sL0RqEuKJeAEL+CNUqL7DVPAfPiLsEhwKUalIoSzhgQfcZNBjKRath3hJNnLW
	 0RMpbBHbPnI5YC0wd0aUbyelrnAtqFWsc1+4M7T1gwqOqeyW6N/y6J+CHZwRPTi2Gks8w
	 vQrzQ67f2YvzKarMDyMAF1ruaF9WWu85Zzm5DsKz+7SVO3sNvwmbigKzyJ7YEX/+IRQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797788856;
	bh=A+fxgPTxVdIREcjzpJAxsrHPS30lPWg5wJyJlpiJ7F8=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=rZnDKzEIGgmaJHQZcugzMOCZ02cgzVyP8Z39iPiqWfKMsGpUEV/KX0BqCY3KybJBv
	 2N/fRxnsSHdqKZ++PjnX7/9zQxa1LBsQkeHTmhOVJlhLk14xFTWuO6INGRwYEccWit
	 GXbvXvOLjOV5xKAGjBcoxuFMsuTsqGzszqPWv1KajbGxEi+1gRhK8LtwMRjFHmbfiE
	 Z8WBytDhb5yefCo6kW55Tka8J+oaLeKAHmj3x91Mr33bU/0UBgdFh6hS+frviBt6yN
	 nGMtMnMKH/BkVelgrqEBdxy/2Vhvbhv4E9+cinn0alP7qyNdxhwukPdU7gWPg0eN/w
	 WNhtUnTTi6LMQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 268E580E78;
	Sun, 20 Dec 2026 17:47:36 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 82D9B36A
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 17:47:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 68FF860622
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 17:47:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aaWzNdVZlhiV for <buildroot@buildroot.org>;
 Sun, 20 Dec 2026 17:47:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7527060621
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::11;
 helo=smtp2-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp2-g21.free.fr (smtp2-g21.free.fr [IPv6:2a01:e0c:1:1599::11])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 7527060621
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 17:47:33 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.3])
 (Authenticated sender: ju.o@free.fr)
 by smtp2-g21.free.fr (Postfix) with ESMTPA id 7A1892003C8;
 Sun, 20 Dec 2026 18:47:27 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sun, 20 Dec 2026 18:47:27 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 18:47:27 +0100
To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: buildroot@buildroot.org, Thomas Petazzoni
 <thomas.petazzoni@bootlin.com>, Julien Boibessot
 <julien.boibessot@armadeus.com>
In-Reply-To: <20261209150007.153924-1-yegorslists@googlemail.com>
References: <20261209150007.153924-1-yegorslists@googlemail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <11e1dfe5e32fc4e088d59d016a531828@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH v2] package/libmodbus: bump version to 3.2.0
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Julien Olivain via buildroot <buildroot@buildroot.org>
Reply-To: Julien Olivain <ju.o@free.fr>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 09/12/2026 16:00, Yegor Yefremov wrote:
> From: Julien BOIBESSOT <julien.boibessot@armadeus.com>
> 
> https://github.com/stephane/libmodbus/blob/v3.2.0/NEWS.md
> 
> libmodbus 3.2.0 adds termios2 support to allow custom baud rates (RTU),
> but the TCGETS2/TCSETS2 ioctl constants are not exposed by musl through
> <sys/ioctl.h>. Add a patch, submitted upstream, that includes
> <asm/ioctls.h> when TCGETS2 is not defined, fixing the build with musl.
> 
> musl intentionally doesn't provide termios2 or TCGETS2:
> https://www.openwall.com/lists/musl/2024/04/11/5
> https://www.openwall.com/lists/musl/2026/02/12/2
> 
> Added tarball hash provided by upstream.
> 
> Bump requested by Buildroot's autobuilder.
> 
> Build tested with test-pkg (6 toolchains : uclibc, glibc, noMMU, musl, 
> static, old glibc).
> 
> Signed-off-by: Julien BOIBESSOT <julien.boibessot@armadeus.com>
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
