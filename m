Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6247A606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 21:19:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=dyYFpzos
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3AEFE406A7;
	Sun, 13 Dec 2026 21:19:06 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id A6pWmG9WNG-q; Sun, 13 Dec 2026 21:19:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6E23A4061A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797196745;
	b=eDqIARMKAn+kbumc6haDKv+xKcPZYvDRguRvru/rCDdcIxDGUjM8lo4U3GAL3J8YwoY6
	 snplWsneK/LpQxdN143N2+EK3VMt8VzyziwM6H0bjjS4iYedh1owUcAwDoIbxEyEbFkBy
	 QIepKx7C0PkCod8IJvmrmgbaFHo0crRB/OC3qSvWImN7giY8h+RIcK+TlZKuVRAKKeZES
	 c4S/9+GV21v3cuNerLGK92tTnUGby8dnct9YFZldC12f0ZKJuJGWluc9FRoJTdEm1VhIx
	 7dU2MOYnXPLRwecHdHLplj7Kp/JOMMjxkv/6IffD3o6Lott5Pfe530eL4GOLRR3WDUw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797196745;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	b=m5ktSW+Tw65XDqXC8UYKmEC488v1bQgdoUjfrqd/mcAKXRQaaKeoVKVwpzutgWUIRsfn
	 qlz8CmoTqCMmdLwPix0K/rGFAXXMAfM9olAJUDclOqlYkMOjZEuIIOTwmMNdWAm1JDSLn
	 lns5eOiNVlQlSuKACG06hTo+PHtNlyEHeE2AWQLwIIN1HzZjOh3wbqog9Up92FiTqs4H5
	 TzXXR22TKtCGJkW+xr3qsHQSzs9hYzNPj8EXV/PysIWSYHQspcTaLAZqQvFaGhoz2bVuB
	 EckZqqHGBVn08pSS7VmHg6ygfEET2utNVeD3h3ZkajpNifRH+peGv/GHSAu4XnhlPyQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797196745;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=dyYFpzos2gauXrsq6NrgCal9wrlNTMm39i3Adq57QEhPQ5LbQ1vFY+f2fHDgcUHoK
	 5gipCCjHenkE71z8NSfhR+RYrcm365xS5Mm8NY8alPdF4L0P20A+9o4E6ME+AcrORo
	 b32lqr0jMa3JkdNZz5F0WhC2g68jdR/De6440v6h1Fpjw9t2FjsNPNF2dVhcai9LB1
	 UKYjia25eOgECtbRUN53y2tBRMVPF4ibOowykp+SSH7/kXw7yniPcLDzTzOUHsZ+fS
	 xtDJueCgRZ9WLk54i4n/4KSenohj2k/8kSluDz3QAUH5D78fZD/voq3nwa0zpTdqd3
	 XZJJDAMH9jztw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6E23A4061A;
	Sun, 13 Dec 2026 21:19:05 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 66675111
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:19:03 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 586634061A
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:19:03 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WhKYy9azEciw for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 21:19:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 97AB040600
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::12;
 helo=smtp3-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp3-g21.free.fr (smtp3-g21.free.fr [IPv6:2a01:e0c:1:1599::12])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 97AB040600
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:19:02 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.4])
 (Authenticated sender: ju.o@free.fr)
 by smtp3-g21.free.fr (Postfix) with ESMTPA id 8D3CC13F880;
 Sun, 13 Dec 2026 22:18:59 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sun, 13 Dec 2026 22:18:59 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 22:18:59 +0100
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261210223840.3536640-6-james.hilliard1@gmail.com>
References: <20261210223840.3536640-6-james.hilliard1@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <16639d7442e29ab400d1a90ef9d8b923@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/python-distlib: bump to version
 0.4.5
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
