Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD2E3606A31A
	for <buildroot@archiver.kernel.org>; Sun, 20 Dec 2026 18:10:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Ostu3n8Y
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9BE4B80F29;
	Sun, 20 Dec 2026 18:10:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qTVLlX78V3IW; Sun, 20 Dec 2026 18:10:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E9BC680F2C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797790217;
	b=j16KwSQzcZj5voKmJtW1tfqbws0Gx2CyWUhJBMaerKx8iZnoiB25BXlaMxydy++rTcaQ
	 ye8Cu+DsFUlXy2WXcSgpyg5YtFh2ornNJCxeW+2mX8KrxmG3c8y2S8lokESF/j85p/GYL
	 gYB7v2FiEFqcZJdl0g1O+taVm4ET/IWY/sp3O6mbllq+b9W+h/PC97lm/0HUvcxnwoNTV
	 n6atwOsFan02cbVWY/+pGgx+Q8Mc0Chkn798DtnaUJ2pqnZC5Eq+IeMmyEyNcIzy9p8l5
	 ly4u+6aCCckeoeFbVZf4xLvsnh1cbKDi171/IPN4fJ94atlwWP+D6moeY+4N08xq9lw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797790217;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=cBGs+M+z22a6a+icTgl7TM3hzWVBMiNMEHRkDy0jiy0=;
	b=HIbV7VbQ8lzhWvR0Mf16cf2ed3AOEnYgXxxWrd73IT/QtvAJbqxkLxZ9bS17EN6+oHuE
	 4jd/jRyLviKaoKF65w47s9qqB/s7LSN34z/IXkMjTEifNPiJEtErIKrR5Sb82Gc4uiTOo
	 cRPrbkpulCWCPOv5LGiP9i5w8zd1iGPDY0WLCxFMa6+liBTHav40pg0PjzrCqYHtNW/LD
	 zWEPZ5ZTAQwk2J7xX4qH0HQ0rFsHwFrf0qf2yK+K89kK6Y6EK23kL8ZLEP74py+Lkuzgf
	 Y4ODsJwp4x5ScXHTx1IlwFOJ/v1AKlNyS4PQvdNaD9UDlyIeV50tt7cRWN+I193YBew==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797790217;
	bh=cBGs+M+z22a6a+icTgl7TM3hzWVBMiNMEHRkDy0jiy0=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Ostu3n8YcfpfPiu0EwcIOsxZEPT/LhULo7DAjE/EVVyjLXhH+TYYzxH1hFvjdtPu0
	 9MQfhjwQ1krtCAIYunZFfWyZJpM3uGrJ5RmEW4IVVy/r4dqMl6IBulMQPR11lZVgtl
	 SvzDDQioHY6IoVQG0FcK938GFcHe7Chc1fessYi1Y2hqOrbQUuGqExnxMpej0xwCMN
	 nAgYxNG1eFzoJevqWYe3wY8DPpfoTTwPIqqRURpDd9+FrzDGeevMoksqkEy/ciwa0R
	 E3n4rRiQHdWXjoSBQPG6E7Y/O8hpxc86YgaBcrOPe99y3fgqep+CyOZpf5geerdumD
	 /ZZw0tOkfRLVg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E9BC680F2C;
	Sun, 20 Dec 2026 18:10:16 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 2E195D32
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 18:10:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 134C280F2C
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 18:10:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PAKHBbJRnBsK for <buildroot@buildroot.org>;
 Sun, 20 Dec 2026 18:10:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E57EA80F29
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::12;
 helo=smtp3-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp3-g21.free.fr (smtp3-g21.free.fr [IPv6:2a01:e0c:1:1599::12])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E57EA80F29
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 18:10:13 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.2])
 (Authenticated sender: ju.o@free.fr)
 by smtp3-g21.free.fr (Postfix) with ESMTPA id B9BE013F8AD;
 Sun, 20 Dec 2026 19:10:10 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sun, 20 Dec 2026 19:10:10 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 19:10:10 +0100
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261207075807.2682058-1-dario.binacchi@amarulasolutions.com>
References: <20261207075807.2682058-1-dario.binacchi@amarulasolutions.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <b8af3df80303a8a0eb5dafb01dc59512@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 1/1] package/ufs-utils: bump to version
 8.14.13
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

On 07/12/2026 08:58, Dario Binacchi wrote:
> Release notes:
> https://github.com/SanDisk-Open-Source/ufs-utils/releases/tag/v8.14.13
> 
> Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
