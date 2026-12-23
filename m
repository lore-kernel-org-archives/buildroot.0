Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 610AB606A33C
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 21:07:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=WRNRUEmi
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2DBD240B7D;
	Wed, 23 Dec 2026 21:07:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id e5S-_yK22Haj; Wed, 23 Dec 2026 21:07:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 469B240B45
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798060054;
	b=CB92g3Dmz7qpq0jbN6s1e9LqyK52NnOYfgWLXwYj1SYHhOZKv5eVoyqQkZDAyr5z0aNO
	 uCdM08ccfErEqN3x/pHjuB5MEJscsTem1/Cxc8h1d85rOE7sh21EmqKDZih5chgHz8yIi
	 uIpnQ337sR+tSDYt1eb6TDHjj39Z1eALErNzPq2vPbXHC9vsEflxjwKSkaQgkzDQZ+QY7
	 9DUvO09LVXJBqS+361HF6NkgQeTfDCKrpK2HGZs0O1hyB5zXAtkjCc/RfqQqjITjTas50
	 ps/hMqL+eMxgmi2pDfLPTxlPmbSg5EppIBkNkRdPAXXSGxdQJUlQfJxUCen07gUU7Eg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798060054;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=VBMT+JUFz48MPNQqAhMudvUbj9QepRM/CG0Iz/160iM=;
	b=F8+U1iFKrCDPeLHeDFd8bRTyUa87xm27Sfa0GsLlk5Lh0prvTEfZ4PnrHPopjqwDaajx
	 Qa96dDw4SLLvtBIgFRi2dVnWjzgiCstqRKPUTkGxwZqZ2MUmNwWcyLO77R7yhEL3Ry30t
	 5V0k7WThtde0yMVCV8W9b9JJsbLmPiWhkb0nTykd+cnoUJPiQ4aSVmE61BkQDTZtMAlNh
	 x/FKiP5udfpmYUH6rOdkcMPwc3kheHicEKiW5xAqPCUJMmjVdyJZvyA+KWyUy4MPBNS72
	 kvQa0TOPZHbmRORGgAXo3xKkm0vKenKwq8zeJsbph7eQEmMSMeL5rP0em+5a28xOMGg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798060054;
	bh=VBMT+JUFz48MPNQqAhMudvUbj9QepRM/CG0Iz/160iM=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=WRNRUEmiXYFlGSXRHbn2FitTA9E+U/hz4bh/3I/rGIZdp1SmRrtZE8F/rOoSSlMIN
	 bzKV4GU3HXoVVOpHhgW4QyIaGrQl84Cfgwae9A+8ckKGOHcIpEtYRZkhjmqVyNIcjH
	 NHIqs3uDLouKW8K2JgRzGDujKlvX7f2O7rGDnMMS1NJeJf+N/pnU6uCQvQVaYdDO+G
	 OMZYW1Ii7YfB9eWmBXXQWAhcQaMW7LZFeKjdFXaY5qEfyrTwQx7JvosH3jwW8vtR8N
	 LBwxGkFwpaJQbwvD9ho/FvX9VeDdpGJCPmYTceoSg6eNInpjEy93BBp2PNpsJPsQD+
	 jFrrA60YIn+Hw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 469B240B45;
	Wed, 23 Dec 2026 21:07:34 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 8654C22D
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:07:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 6B9574011D
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:07:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id J2TdWM9jZVWK for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 21:07:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 5E66C400E5
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::10;
 helo=smtp1-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp1-g21.free.fr (smtp1-g21.free.fr [IPv6:2a01:e0c:1:1599::10])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5E66C400E5
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 21:07:29 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.2])
 (Authenticated sender: ju.o@free.fr)
 by smtp1-g21.free.fr (Postfix) with ESMTPA id 5AFC1B00535;
 Wed, 23 Dec 2026 22:07:25 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Wed, 23 Dec 2026 22:07:25 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 22:07:25 +0100
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: buildroot@buildroot.org, Louis Aussedat <aussedat.louis@gmail.com>
In-Reply-To: <20261210162507.1974423-1-giulio.benetti@benettiengineering.com>
References: <20261210162507.1974423-1-giulio.benetti@benettiengineering.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <4b06b25006192fb6ce5420e8ff803927@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/rtl8189es: bump to version
 2026-12-10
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/12/2026 17:25, Giulio Benetti wrote:
> With gcc >= 13, Xtensa code doing 32x32->64 bit multiplications calls
> the libgcc helper __umulsidi3(), but the Linux kernel provides it only
> since version 6.1 with commit:
> https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=8939c58d68f97ce530f02d46c9f2b56c3ec88399
> so building the module against Linux < 6.1 fails with:
> ERROR: modpost: "__umulsidi3" [.../8189es.ko] undefined!
> 
> This version provides a local __umulsidi3() for Xtensa when Linux < 
> 6.1,
> merged upstream with:
> https://github.com/jwrdegoede/rtl8189ES_linux/pull/133
> 
> It also adds support for building with Linux 7.4 (cfg80211 key ops
> prototypes and ndo_do_ioctl removal).
> 
> Fixes:
> https://autobuild.buildroot.org/results/8f41b0f1e08ea5d8edfafdfbcd64188343df3f64
> 
> Assisted-by: Claude Fable 5.2
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
