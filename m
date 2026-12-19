Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90A3B606A32F
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 21:55:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=mKAvDhXM
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 53A47812A1;
	Sat, 19 Dec 2026 21:55:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qPmYLh8KEFCq; Sat, 19 Dec 2026 21:55:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7CD778149D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797717339;
	b=nUGFCdnLV110IRKeIyN9kyWPdisD+x1MVmL3K7G3o3kvWOZbEI1l/mzsUT89XuqQkvcP
	 PGZGuhgk/5DMuiF7z65ara9fP6BTcXoVEc/AEOE61BIrEJes4wadcb/XOMYCAmnARrak+
	 8ILXMdhKp35vgM2INpaoGQeFWBeUnVn4SLxskSAK0Lt2UXKD3w2BFiXovTxyyBktO0vn+
	 VvBk0uv02Sp3DESvebBPOyxaOz9vc7Ore3SdlzZlXDhf/T/5E4Qu61FprdnTobJRpFltB
	 JZITEORhigf+KA8tAlL50+AhyweEoFLbBVvTgAQCNhf2ASxDetI5SJ6g0SJJKWr5H7A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797717339;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=MOOYG+oBR3Js5PlpbidbR2FxaF4lV9GpLbTVqXzMA1o=;
	b=cjwm8jOck1xmvsXFWbIgPCtCY56dTAR+RF/ObNa+9XGzJaDrDgW5Y/veVKxGE7C8bmjG
	 Afe0C4T6/lfBqhYJ5OEkx/V++0PGhRJVMe4HniF2rnCN+cJYGeU8Abw2CRrvf5dAxHnP8
	 YmFV+cWqrzzAqLtuiidqs8TvzNE7tOGP+xnbwt9y5cSYkaRkhDPYt+R4nN62ydUrZOTDe
	 UmVSlYEAO99LZrK1DTCR8MXGDoCKht2ozxl76eObmZDpCTGM5oTJvxmuUqR32mEcyQFNS
	 jcUIEf+WBsDLHG+QeSq7lrnTLXwLweUDFb6QKecN8o3G1Khf3aOqdr++Rk+LKHVk91A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797717339;
	bh=MOOYG+oBR3Js5PlpbidbR2FxaF4lV9GpLbTVqXzMA1o=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=mKAvDhXMERy+oDNbgPQg0QE++rdN6wZBpgFiDTiBhpybh2EzjyShSfS4igr9E55L0
	 ogKbS6urcjlogzbYB6ACKNcJ9Nlzsj1sqzqv7mq7xWDgmaXXQyiJ/hIofsM1uCOlOH
	 zvLTTS565EoEqucWJbTZf1v8g5DuF+IZXmmqY9NV2A3ZPdoMOm/HXlfDXrO1RvMRVR
	 SvZRWZCuAHHSVvaV/S8O6+WInz8auIqgpufk8F8ghcQFVpBiDsmYsftn/ZdlKWLId6
	 fCALkl9dHDGctV+gS6owtNyyvob1CcUwld/ozoJY/vih5nwuLiIezc4Aa411sfT4+U
	 dqYxrd1O6hTTw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7CD778149D;
	Sat, 19 Dec 2026 21:55:39 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 49842111
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 21:55:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2B07A8149D
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 21:55:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZQ7NBzkkXiwW for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 21:55:37 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 42CEC812A1
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::10;
 helo=smtp1-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp1-g21.free.fr (smtp1-g21.free.fr [IPv6:2a01:e0c:1:1599::10])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 42CEC812A1
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 21:55:36 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.1])
 (Authenticated sender: ju.o@free.fr)
 by smtp1-g21.free.fr (Postfix) with ESMTPA id B0F90B00539;
 Sat, 19 Dec 2026 22:55:31 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sat, 19 Dec 2026 22:55:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 22:55:31 +0100
To: yann.morin@orange.com
Cc: buildroot@buildroot.org, Bernd Kuhls <bernd@kuhls.net>
In-Reply-To: <5979f6b63b925b9d9b112ded4bb830181a7087e6.1796025967.git.yann.morin@orange.com>
References: <5979f6b63b925b9d9b112ded4bb830181a7087e6.1796025967.git.yann.morin@orange.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <772e9935a62cd30869f985d51b8a73d0@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] pacakge/gpsd: bump version to 3.28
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

On 30/11/2026 09:06, yann.morin@orange.com wrote:
> From: "Yann E. MORIN" <yann.morin@orange.com>
> 
> Drop backported patches; backport two new fixes.
> 
> Changelog: https://gitlab.com/gpsd/gpsd/-/blob/release-3.28/NEWS
> 
> Signed-off-by: Yann E. MORIN <yann.morin@orange.com>
> Cc: Bernd Kuhls <bernd@kuhls.net>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
