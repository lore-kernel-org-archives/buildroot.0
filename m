Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D0EC606A31A
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 14:09:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=SR0LnYb2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=XvxtC7BJ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0760E81142;
	Sat, 26 Dec 2026 14:09:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qQylvfpNXoPb; Sat, 26 Dec 2026 14:09:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 2874F810F5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798294153;
	b=YzmDXXrogJmVrXnqRhfUGoHxLHlkwgYZiDAP+zxldvDEXxgRXFW6maOV9H+dbCWxlpTK
	 t+dcq5k3bZ6U5zQRP71pCQFMvEwo765KmBsPRvAdgxxCflC5Kt83dYQbwq50BF8sYpZ+8
	 gwrzRetyBiCi6pcMFnaPTj6TxkLWh/uVd3H2v/FVZvXYaNorsr79RejK0ElBFQmAHP1vz
	 HCo+smb/KNz2oNG77zhrw0qKZQahqDOsI/8x6yAd7BsrEyg1+PZ6oiHSFbkVjgMrIzWX3
	 3u76AuBPTRAbEXw17ijRlvcDiaz82lZMhT0P/Sw+9c9c6nyFYnATY9+1kfLLGEp7n7A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798294153;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=ki0wivivCATmSWQfKC0HzmqxEEqq0bfAhOrsjT4Iy4U=;
	b=YrprZ6G6EcgvnWBr/k15Kxg4tD9WSeLHv2vAdTsaPaVWNTS6CsidvUqox3agMMLh5g/V
	 nVXeQzkjIMJH/q/afmG3uvcrUXQrUv7XkNCMnumI0NSpRMte9Eby10V4/Hgyi0EOKdf/Q
	 CR+lY6X2fFgdNELXa23d1IXdAbYbgV+Y1EBHqVozo6xIclT5QoxbYpFnirkgrjRzsLvJl
	 FlEUSEHbInGM5wKn7ebXZTYhxdwNvE6Vx0w9GBcPtOOODjjJ4Zr9POEam4RyyFCB1PZbN
	 uNaU9dUrYsbKPTq3KWq0+wPCwLBzo4SF7pAwaG+4uAwAIcHEgle9BI4HbpFEEiVcdhQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798294153;
	bh=ki0wivivCATmSWQfKC0HzmqxEEqq0bfAhOrsjT4Iy4U=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=SR0LnYb2YW+oZm3V/g5xHLdDq/1cSbb1wB1I+VbPq4QfQXqC3wCg6rd+964Skcogi
	 1C05dpklBzUkQGN9XrNkWBltKc5s7k/FrEDHAOoqxMPMbALOS5aWqe4RL7RZtUKiZD
	 c2jE4fE2/ZJPDeyOHnP/8LhWIdU9Hx0CyLeWxZE2feBn3ctbpSohAsyskOY98hUmet
	 FtNJfqAceebm6YOonC86opN+8p1L6K9Pn7ibhJk/r4o6QNaiRGJCdlVCaq3mt/f6tt
	 IkxgKSTlyHt3vuSA2QfDhYQYUtMP1X2bz6L0C99HGQF0c9suhxjXMAMwe+N9isHTc5
	 GiKK1c0Exk+iQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2874F810F5;
	Sat, 26 Dec 2026 14:09:13 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id ACA391A6
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:09:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 9319060606
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:09:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hKXIByMdt9uU for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 14:09:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org A833560602
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.149
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.149;
 helo=smtpdh19-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=XvxtC7BJ
Received: from smtpdh19-2.aruba.it (smtpdh19-2.aruba.it [62.149.155.149])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A833560602
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:09:05 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hSSCxFVxFbYILhSSGxh2lH; Sat, 26 Dec 2026 15:09:04 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798294144; bh=4zxYxtrxdGIgL8KIn7aPqnHByQStL3SHaUuBcynRFmM=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=XvxtC7BJ6RPaceQABeprvqBZvAwEmBZQglWLlgk2Dh8TkrPvi4E4/IgWJkImGYbqq
 rTYOLp5hSTUfXpA17nAEJCMNa/gePiUbwak0q7ravzzgWf+SX1yUHUp9K7JzsvXmas
 cNG5giB3g3wnpMPVEeBLkghbHWzOH8HkRPzcHDeBfOKbQ4rgSUAW8taQLu7PTvUW4o
 rLeiNs7q7VEGI2vKzTQ84/0xi3rxW0yhFZweT2YPsd66+ymICuB7ND/bnGQ8Zun2MB
 2T12WsFBKRl+93nNYdWKi9eMyCbAU3sZJjSnZ6xjM4cskpi001GA4v3guc2ei5egkK
 9s6uUNfO50nZA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: william.sherrer1@gmail.com
Cc: buildroot@buildroot.org
In-Reply-To: <20261109181708.768625-1-william.sherrer1@gmail.com>
References: <20261109181708.768625-1-william.sherrer1@gmail.com>
Date: Sat, 26 Dec 2026 15:09:04 +0100
Message-ID: <179829414425.3279625.2852129688677547400@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfGXWqL7ghEOlML8ZFWgH4nUJ6FdmX61XPTaQDAg+VhqyzimXFiabFnRlswe+kIsHDNwkE/79X4vY+f52VIVNIWuE1t29R1opN7ltlEUnWhd/jnGBRQ/T
 oHhvvu30hLAXkxLP2VS6f3VbmQSWKgqfpwSWDYZVuSswFhYFH0wU8upsK53e9eVKZNjLVat9mEkJz1Rmy8zaoZMOYrLii96ojaiDxj9o126Z97l1bC1FXiVf
 nC+EfndxbrTsdUAfONsFUIHaYxuJYo8CIq091xdFicY=
Subject: Re: [Buildroot] [PATCH 1/1] support/scripts/mkusers: fix double
 comma in group member list
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi William,

> +                  -e 's/,+/,/g'                                                             \

I created a group with user1 through user4, then ran mkusers twice with
only user3. Before the patch I got user1,user2,,user4,user3 on the first
update. With the patch both updates produced user1,user2,user4,user3.

With an existing gshadow file I also saw its member list reduced to
user3. That happens on master too. I'd keep the comma fix separate and
cover gshadow in a follow-up.

Best regards,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
