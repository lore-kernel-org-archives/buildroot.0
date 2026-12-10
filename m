Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7022606A31D
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 20:26:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=B0Mc0ZPo
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 913BA60B4F;
	Thu, 10 Dec 2026 20:26:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FwuazqfRCIF7; Thu, 10 Dec 2026 20:26:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B5CAC60B27
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796934381;
	b=Lyu+2oZxGyrR5ezhsea2X3iCK7VzL9XAGDWpKul6+Kx5mdNv+JXJ0GcaYqgWmoNJ/eLP
	 XeQFO8LSY9DurjKVpk+CYeJ+dsW9UyDSXFwiEkW6uSSbS0iPBPzzY8tIKZv07vueySAdv
	 IiMMjB/JI8bAqDb9dw4hMnrYkn1k8IiLnhXXst/MKN/qX64I53fkT/QJjVP5vBNyQ2Ii3
	 FWDFbFP0zi+BIjmtxyNrgxPDGSLTbMK7jFDO/HGTUHt7lDRX6JDM4XO7dWeOfhf+/RsRB
	 PB8lQiGdDBu3lPazEANJUuuNqh2NZ1g5mopL7DBH1IB3VxQ2rDWnel3m6K5xJc6jFMg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796934381;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=k0lAA2BOD1YlA6n3jvHqf8YDPY4lbLJVkk3Hk1Aa5Zw=;
	b=mp9R5gKF68yQOuixaIIpB4o6+FKc/aF/m542jCpHcRgjVHUHs0IdCO6+XypiwsoN5XAi
	 ekF1iuUpQo7fZuZh1L83ZL9tda67JEbYZo7QvvmC1KPnPrpVAwfg/V84auaMUEgVPnXbE
	 4bvebh/N18BCYOW+DKZtF9tz6e+Ai/dJY7xXBXrOMqHYDBAgZblaK4aVX5wTv8u5vWMXw
	 Hp8yBHN60eZUeK/pyIIsPxUujBRoNhBAnBuTQPQdImY56gO/g5b7YfhnCVhLYT7jPogZv
	 GcmHPowMbQThUI1hUm0mYnqBL6IAW7qeuZqnuOcEFksQTPJlK54128U847UFXA8Ai3A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796934381;
	bh=k0lAA2BOD1YlA6n3jvHqf8YDPY4lbLJVkk3Hk1Aa5Zw=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=B0Mc0ZPojx1ARNs3uZmZFRoge6COADXDfFR0BER8bHusJosl2e9qobYD19W4u8ssx
	 HoseyFMKlRLI+H7BPsQVd30DFoGqZmGYxy+ocG/TFdng6VsM+PCj2dkvEReE/mo4Ow
	 p2oBnu2nMk0OGX/iEiB7xW8CAG++KrBMdauGZ5LzeGzCsKKy9NNUq34hzhpXZV7TzN
	 t4hIJGGpYHqSew83EloZUkAnZA3Vw8aBIi0AYar21saKNoViG1IZv8PRhX5BjuRhUo
	 c8KvgMkLWjM05IWag4LGF4dTERzkOnRaD7lZA1//2LVqS9ffNzS0q7qNfeNpIJmP0b
	 blzNqQM8TKCSw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B5CAC60B27;
	Thu, 10 Dec 2026 20:26:21 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 79384372
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 20:26:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 6B83560B20
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 20:26:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yqHBOmwjIUh7 for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 20:26:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5278660B27
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::13;
 helo=smtp4-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp4-g21.free.fr (smtp4-g21.free.fr [IPv6:2a01:e0c:1:1599::13])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5278660B27
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 20:26:19 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.3])
 (Authenticated sender: ju.o@free.fr)
 by smtp4-g21.free.fr (Postfix) with ESMTPA id 3760B19F73F;
 Thu, 10 Dec 2026 21:26:16 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Thu, 10 Dec 2026 21:26:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 21:26:16 +0100
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org
In-Reply-To: <20261208222018.3121504-1-bernd@kuhls.net>
References: <20261208222018.3121504-1-bernd@kuhls.net>
User-Agent: Webmail Free/1.6.22
Message-ID: <d610795499c80e3c94db48d6a521cc4e@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 1/1] package/transmission: security bump
 version to 4.1.5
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

On 08/12/2026 23:20, Bernd Kuhls wrote:
> https://github.com/transmission/transmission/releases/tag/4.1.5
> 
> Fixes GHSA-g78f-m68j-jpcj, GHSA-qf4r-2hpj-q78p, GHSA-mg49-3ff7-v2jx,
> GHSA-mqww-q6jr-6r8w, GHSA-64w6-85q6-37g8 & GHSA-87jf-vg7p-vwjc.
> 
> Signed-off-by: Bernd Kuhls <bernd@kuhls.net>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
