Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5C91606A327
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 21:18:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=AkiKA1aI
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7805340667;
	Sun, 13 Dec 2026 21:18:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4eo8Num70SBV; Sun, 13 Dec 2026 21:18:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B1E3240603
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797196705;
	b=ab/JM/+rwIMyNMWyeaiiYWw15n+HLjj2w1OZYUGgaGY9TCj+5K9SsEaI7050WI87erZk
	 q+/ys1n5ziOox1yOx9VoP2fiFoBObDa1Yn0uLKkjgRXNr2jGmdaj1EMDG9+G9czNJqKPz
	 9UjP0Ixn1jfBaNx3AFoLd2uU3/E7Pg9BTbG27OkQHJ8XSR2MBmOTXFqYby1koWu20kNV2
	 vXgHOYtvXQJ25qxvyxBjtWJ1RpPTm14WURuOD2X26mGYnkca95YJ0huyvZS2Kmx9YvgQc
	 OPGeJmMtLjnBiiasEwqtejZ9ss0RuyvVeHm7tNbThcoDt2p3iM/sHwemxe5Y76IW29w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797196705;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	b=cnU2vtnnmeRFGXY7Z7jDr7g2rrw0gb5M7J5SWLdjQK2/KdyEprTonX+gdPOz5aV088P0
	 xAT6MGz9rFdCkwiuENcBGK3lAIbNgWLY8F/pk4q6p+k2F7wjkhPk010cOrJ7lcX8hHtbh
	 6RhfQi8dXo3Vc3Bv4Ct6xQVKJyGZNV83kCvsalzbSgZDBqvKyZbN6UD5xauOUi1XSK/T0
	 uQqul995nk0098erKzkr6EPAKFC6e/Ct4Fy6EZfJIGgiwVkNSU8IXxN0sYb5Xbg044o/r
	 QyErTbNTgkdiAqQtS2x8yshn/dgBglX9y1OD/UYbOUGddg2GxNZo/umYIjWIwvoZNbw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797196705;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=AkiKA1aIjtNMreNXrQWQ9mCxbkA7SYU3ofNHKTxuFmBMaf6+k2OgBKRYpevQWxxNF
	 C4wfAlFbiKkSKyLOvYl9uCkN7ESqEN+DHWXNXwgb3vDkBxwdeVFsdSKTfcQ4A14O9D
	 pm/jpv35GF2EJJptrOjMRGq5euiiDzk/54fdRxy32fOijzgFiplOKfO6jbfFaOsQ7g
	 sukBmknmUhxtJyiMo2p2ijo7G/U/jqC6ki6tYAX99ck64k7CQo1uFOmG1ET8YMEAqb
	 n2IsUBOCY8fVSyDDT9zQWOFK0xqm7qCGHMagntv/m6gpV+2k9SNe0HQBp5BuHb44b5
	 qdPhzoNEyJgMA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B1E3240603;
	Sun, 13 Dec 2026 21:18:25 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id B7F19372
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:18:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A9A3B80D84
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:18:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ZHcrQkLbTRrB for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 21:18:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E0C4C80D7F
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::13;
 helo=smtp4-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp4-g21.free.fr (smtp4-g21.free.fr [IPv6:2a01:e0c:1:1599::13])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E0C4C80D7F
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:18:23 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.2])
 (Authenticated sender: ju.o@free.fr)
 by smtp4-g21.free.fr (Postfix) with ESMTPA id 5648119F576;
 Sun, 13 Dec 2026 22:18:20 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sun, 13 Dec 2026 22:18:20 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 22:18:20 +0100
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261210223840.3536640-4-james.hilliard1@gmail.com>
References: <20261210223840.3536640-4-james.hilliard1@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <9a8657da685b223166cafa1f41c6fddf@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/python-bitarray: bump to version
 3.12.5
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/12/2026 23:37, James Hilliard wrote:
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
