Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BB5F606A32F
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 14:22:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=l2NLMjB8
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 47D3140D48;
	Sat, 19 Dec 2026 14:22:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rKncK1SwRGvA; Sat, 19 Dec 2026 14:22:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8351740D3E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797690121;
	b=Xco9ePPu/643i1bgcCipMuk3+Y8aG2xuL3hwTvKMqevWNOX3M5RawaE3s2rDpK/wgk1n
	 fPlsTeQ28BUGttnZyMoNp1CaP/X1hStTxTPkgGVJkhKwTisaxbHeXwZdFmsSQc78S2Y29
	 +NGc7v15J5ZjqxPNQ/so56Ip6Qs/KR0WqwI6N9Bar+o4sTou54EaOLmBw+iHguGZZGcus
	 lQtncRbiHsirvj9JQ3Oq9TUQ+rAQ+UYQm+zjF7B1BywEdSSBICyXjHxlepGY1I5rK/Z7B
	 Mti7XkQhM2XgyBrFqA6EYMwf9OsEUsnwoXjsMt1FII5X/090sJVikY7QVWms2/yPE4Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797690121;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=d6JBecqyDvPIILgcZEGLuMXC49UL55MpNRactFgNbTg=;
	b=Z+m1Y0cg0J2s8J46KyKBb+hhwo7q9ceOINozaCPdq2z561KIJdGFhlZm+CZBRfmOt7Z+
	 NPwkd+AG+Qj5c0tyjyYqVqNwm1DzT5sNqeok/Krl1Eog8c6tmDPpdrss+rneTDXTDd0VC
	 4koLr+VPLkB0gWO9TnXQzdYQ4KJ8XvDAhKZyxrO2V0u/gIL7QCU+QS5AifewhhPOzrKXW
	 HYCfp9JTnmyzKkwwszaIKSZuBz+j+CkfEzrhj+Ukrdj5IhqXZKwU2Zk39Qxkqa58+7imS
	 HUV9rGWvx5vMyt8Ezu6B6jX6sQSfrPXffKiVS8yQYbHND38hZQjhbbgRfbkr0zxW2Wg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797690121;
	bh=d6JBecqyDvPIILgcZEGLuMXC49UL55MpNRactFgNbTg=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=l2NLMjB8DspfquY4anUAqXDtI4pjFrqdhD9k5eY3KWTjzxu1NVg20Yb09K+as7kX1
	 XQAN0xhxmgKjGD5xZBUDNfeXppIczOaIm1C29DJHUqqKqMJEfF7mGtlB836MxrNv9c
	 5gU+7NoeMumG++6cHcGi4h5GgKCAfj+q3k0ffsIo6yxyH2O/yQYO8tkKFE9D7+h+jk
	 3ufqilQkFvDULGgilgKjxbechEXr+DL69DHPcVOhs74EnZU1Yvn84v6KGhgiza18ik
	 ni+fCgA77FOZM9Thl516H6+0hMzLeQ3QwSIGsZa2Q+LFFCLpPP/8ZLdfcBN+rEmzUT
	 y1K3aVlCzLSXQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8351740D3E;
	Sat, 19 Dec 2026 14:22:01 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 16BE3D3
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 14:22:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 088BB60664
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 14:22:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mTwXJEXSxFi5 for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 14:21:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org AE67460663
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::10;
 helo=smtp1-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp1-g21.free.fr (smtp1-g21.free.fr [IPv6:2a01:e0c:1:1599::10])
 by smtp3.osuosl.org (Postfix) with ESMTPS id AE67460663
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 14:21:58 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.4])
 (Authenticated sender: ju.o@free.fr)
 by smtp1-g21.free.fr (Postfix) with ESMTPA id A440AB0054E;
 Sat, 19 Dec 2026 15:21:53 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sat, 19 Dec 2026 15:21:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 15:21:53 +0100
To: Peter Seiderer <ps.report@gmx.net>
Cc: buildroot@buildroot.org, John Stile <johns@msli.com>
In-Reply-To: <20261206185927.371777-1-ps.report@gmx.net>
References: <20261206185927.371777-1-ps.report@gmx.net>
User-Agent: Webmail Free/1.6.22
Message-ID: <4506c41ef71a19785f5e022788b287c0@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH v1] package/dhcpcd: bump version to 10.5.3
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

On 06/12/2026 19:59, Peter Seiderer via buildroot wrote:
> - bump version to 10.5.3 (for details see [1])
> 
> [1] https://github.com/NetworkConfiguration/dhcpcd/releases/tag/v10.5.3
> 
> Signed-off-by: Peter Seiderer <ps.report@gmx.net>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
