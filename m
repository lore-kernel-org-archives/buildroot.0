Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8830E606A31C
	for <buildroot@archiver.kernel.org>; Sun, 29 Nov 2026 19:01:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=C7aFt71i
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 57D9480A50;
	Sun, 29 Nov 2026 19:01:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Cl6xJH5B1w7g; Sun, 29 Nov 2026 19:00:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2BB8880AE8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795978859;
	b=d5esL+RPB8SFIXYF2TEHw70UzIh8rdtQeLT4fv1cLIVMDrmNHnRvT/xlh9tSJOe4Swxb
	 pYrpDW730LaetiWNmOisTZUf3C3NCJaLBDfooGFEIzdLH+T9yjF/Yy+PB65fVMop/Oh56
	 42D89o0sE4W7qhV5PQHQmLvtYNgOV1orAfL2hbM0ZMkgy84ZSRlIt+zj7kht0X2AT0TqH
	 H/SGQ4o8Qw+vW/oZ5jzPN0GafqFB/aMXbvBsPJ1d+aIK0uPua3J0czfOrVZKxR0i3C3IQ
	 9f3suPYxj3jc0eg0/8o+g/WONQnWrTWrb3a6VA6q4BDVqaWMrg+Id1gqbsNK8QtN63g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795978859;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=6y/wcigXQyDAtIxF1diGOfYFbrH8UocWrL5ipUkhjOg=;
	b=EFHbPCY+n4KzqHTnMB2GxuGJ8csqoTj5GlQGvTpWBiukcSCi7++SoINz0A84N93zsKaE
	 5D+ME9YlhpB+MexYxxeIWfQijWlqf23PaxMq3DXVMA9eOSTFS1EJzM/9XM55yP9usJ7Pt
	 6P/+6XAx1h7vSDFeyqvIkwYw5gAS5YO3+akvP2dqObh/6MwAxdtfzTKCy66tqSbXRwdZ5
	 0S7NNVl5z1VZWxNgQOT6zwu1lyzPsI8DuEo+rYRY2BM3JGp5nNKh1sc2/iI2wCgXeJ9gg
	 s7qiwrBdjDgTsJKhuxIuAUw+FYpI+lEyFeQ6ge9t7WHDkYuXeH2boRsRksLUPkFQiMA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1795978859;
	bh=6y/wcigXQyDAtIxF1diGOfYFbrH8UocWrL5ipUkhjOg=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=C7aFt71iQ0Bh+mF02q/ftN6LUbSSRE95nv+uX/Ya0Ol94obkMgmHCnXze617ed4/o
	 KLM7sm2sg3OXNA93WXqPbqiBVb1iAXKxtbRDc6JGZ2p3tnuxIYTP4dbH1vpDH9HIMw
	 tgxe8GdH9wrPsI4xnkXVixVI1jOXmFxqKGOejskmhG2KxlCWlTVcZfH/OybTEJN7WV
	 vmAyuu2ZOGXBeCyIutCRq5dUssLupBRpAod98b2j/g09RFbE/hgZgx5DCV1SaxaqDH
	 A5HzN5ROylB7wd34i8Iuk7NSvODuZG4Jq0VHFGWVBxvmphwUQaGGilJ4r7mBv9D0YP
	 +BE4cgDrHnpig==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2BB8880AE8;
	Sun, 29 Nov 2026 19:00:59 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 8D45C2BD
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 19:00:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7F200400D8
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 19:00:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PWqEUfapekhQ for <buildroot@buildroot.org>;
 Sun, 29 Nov 2026 19:00:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 44D67400CD
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::10;
 helo=smtp1-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp1-g21.free.fr (smtp1-g21.free.fr [IPv6:2a01:e0c:1:1599::10])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 44D67400CD
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 19:00:55 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.1])
 (Authenticated sender: ju.o@free.fr)
 by smtp1-g21.free.fr (Postfix) with ESMTPA id 66B86B00565;
 Sun, 29 Nov 2026 20:00:52 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sun, 29 Nov 2026 20:00:52 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 29 Nov 2026 20:00:52 +0100
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org
In-Reply-To: <20261128143724.1278360-1-bernd@kuhls.net>
References: <20261128143724.1278360-1-bernd@kuhls.net>
User-Agent: Webmail Free/1.6.22
Message-ID: <35a9173038f42ede56e999d4364ebaf2@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH/next 1/2] package/intel-mediadriver: bump
 version to 26.4.3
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

On 28/11/2026 15:37, Bernd Kuhls wrote:
> https://github.com/intel/media-driver/releases/tag/intel-media-26.4.3
> 
> Signed-off-by: Bernd Kuhls <bernd@kuhls.net>

Even if this series was marked for branch next, I applied it on master. 
It's minor bufix releases, and the previous bumps were already in the 
master-rc branch. Also, those patches were written on master anyway and 
would have generated conflicts if applied on branch next.


Best regards,

Julien.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
