Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D16A606A31A
	for <buildroot@archiver.kernel.org>; Sun, 20 Dec 2026 17:38:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=AJtqmPl4
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2BB6880F20;
	Sun, 20 Dec 2026 17:38:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EBt0nUdrKyZ0; Sun, 20 Dec 2026 17:38:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6461980EF4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797788293;
	b=r1ml57x8OnG9Oe8OLIeZhErEdtt2q7Q2TTs814fwYrMTJpdiiHu0rTcVhFEobLCXxc9G
	 jcoQmUnUeo6R73PnIZ5Z7zB9Ijx7yvYMD7nxSREqw4qLJnNAaXObifprlonptdTkZT3Ob
	 +YDIPCDN3OmUAnaTFUbXflaEvX0kuma3RbYPRiq4gaEyYgOSqMyZz+WWUZ+7Zw5e1Krz9
	 gLnAvKBxUqcO8cIC85lZRG1c2LQVAM4+CC/pL6FXLnXo72JoS3BrT0ZBJQE+qNM8Q2f6u
	 IRdbroEu/N+BdJzvG1kxAFMI/U0inhzlbizwmxOZ9PwBZFC5Z1gT+BYa7srqYO5YTYQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797788293;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=sk9qqKbU8pKybZYlotcEE2mShICb7jpNZKXa1bJI4WQ=;
	b=JA6spbY3kVz6n2ni0lEYY1mL+tGClFF4ovSMa4glbV0d1gI7gAUjh4jWyciq90tFK4dk
	 fJhMxzz13JCTrDqO/DdeMTwGu4NyygBSE0xHT3qkKvdt/tWMvnGoPYzsfd6TJA6YwgiXb
	 k3zibCqlMdDa2z2UekFx3IzaGC18lXEQopsAJtxhLPHMkHe0R1TfyUHH78nmRNp/TKG88
	 39gi6s+a6tTef8Rs9Wp0tm3M6NJ/imHBhZAswzx4Wq9Ek/Ei8da+/9ed/3S182jT6ffBh
	 7G0QRsOoDu5ZMzlpR9xZdGkveLqd6EgFoYPU/EXxQd08/69TnUqctWZ16GOi4k0QY0g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797788293;
	bh=sk9qqKbU8pKybZYlotcEE2mShICb7jpNZKXa1bJI4WQ=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=AJtqmPl44RDUJb24msrMJp17QeWIO43rVYdVsqsIWRaaUFG4fRF2k+FNs7Jg8OnLu
	 Iq2Pl94xgMjHJR6wV7sDBIytThhbFxuJ1dc/nJzqIKC+Lor+4fNnzzMhWqxmn7eM79
	 lnCe2rNAuKbQhv0jFZppOQYD6n/neiMtNzAaT5XEGcieKdkQZZlDCz+kAHnRUYauLv
	 FJbooMtd0DcM/BaUw/XM5lEDS8O7g5LRNRmvcrXtUnd5t+LSGnKV+Nf8g/L75YbvzB
	 2NtlbzS30S4YCttz2kZ5DH6Eb7205JxlGD/TUpAfUHvdUBjZLgdsGf2wabG/6eJLZD
	 3UOlCqKnchqgA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6461980EF4;
	Sun, 20 Dec 2026 17:38:13 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id B022E9DF
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 17:38:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9615280EF4
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 17:38:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zmwkuK2esWOH for <buildroot@buildroot.org>;
 Sun, 20 Dec 2026 17:38:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4ECFD80EE7
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.1;
 helo=smtp1-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp1-g21.free.fr (smtp1-g21.free.fr [212.27.42.1])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 4ECFD80EE7
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 17:38:10 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.1])
 (Authenticated sender: ju.o@free.fr)
 by smtp1-g21.free.fr (Postfix) with ESMTPA id 52236B0053D;
 Sun, 20 Dec 2026 18:38:07 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sun, 20 Dec 2026 18:38:07 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 18:38:07 +0100
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org
In-Reply-To: <20261210212335.3704708-1-bernd@kuhls.net>
References: <20261210212335.3704708-1-bernd@kuhls.net>
User-Agent: Webmail Free/1.6.22
Message-ID: <7a68f296c13339ea8af54aae96371f31@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 1/3] package/kodi-inputstream-ffmpegdirect:
 bump version to 22.2.12-Piers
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,TVD_SPACE_RATIO
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/12/2026 22:23, Bernd Kuhls wrote:
> https://github.com/xbmc/inputstream.ffmpegdirect/releases/tag/22.2.12-Piers
> 
> Signed-off-by: Bernd Kuhls <bernd@kuhls.net>

Series applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
