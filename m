Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DC9B606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 21:28:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=YTQPrD4Z
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 14D904071C;
	Sun, 13 Dec 2026 21:28:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Nx_AZsBJljNO; Sun, 13 Dec 2026 21:28:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5643B406AB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797197309;
	b=b1TxjkPTxstopciXWbhI1aKhGoUEevZg+5RqNRV9LTY1mWba/vFzeMPPv8CzjrLeSkkX
	 R1M89Jxt2QZR6R4/WqwgvE864+pGxPqazG7cOxHt0X1uctE1DHOEOPpTCH9xlww64TYHR
	 rnUVcogTr9EE+MbrJnuJyIVgdv067Omhz24SM/+9wlhkvIv5NJkNMlXxJeNqP0/NShwH0
	 wVA11Ta3p+QukreVgZxe9MvEoW3OVadKd8Akh4Ni92jEnE/tKViwH8FZsEDCiHPahQeKD
	 KP85OIGOHreevZEwQtonAItxNQeb/LLW32Cr/klzmUAkqmipb9PqdQl7EOe1aFpFdVQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797197309;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	b=miKvvctjFrbJ9tyPfcdnDbrV9MJI4hfgpiU1NvCqL6EeZsqAR1gkTW2yKawHUUhwbCSC
	 rxRKt90lfa1Ie6eP48P+Vwv9jBEImJ6kl/p02bn1HLpoO7hIkG814i/BvcOPOSchqrmmh
	 jvaV0hqgknR8wUrupMyWvHIqOPaLEoIUAgdfr9j9k/YytWpDI2CTMTonq+9rU6Z9IawyN
	 R1UMq0W9TW6DXoOeN0Nsnva5UWffeG05ZCePieOi9KUjT4mHWC0zvryzX/lTdNXKJEyaA
	 Sk2jYwrsTyfATW00zJr6Pl3gjHJdE3gtSMDkSxHaltQlZrDhojaCKr/0kqCSGKdtP5w==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797197309;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=YTQPrD4ZHOTkM4SfHK9D9QV6y/Wa8zyGFxSAbRN4NGkDhpBpazUMIgeTtabZLk2Fa
	 KS2iOZjRrF5cxZtO9MQGKs8HNgGr4eqkjDNUgMNjuMaqAKSJh8CiGu7rpsSVsiPhCb
	 jXJGvzRyH5fI2M3l0Rs8y1PkOH5NHb6gET2qMamqMaDzAJSQaQAowgLuXeWELgW2MD
	 HE105AJKnAZ969kUFPBB8xQsA2PyEG9hT8quXCyNR3BbPEzzmlqZ/SzB2HB8gLeEAJ
	 L55wdrx6zitm71kOEE2kUzNxBl/ZSuGei/k67sc4dAhH9BNLWnAql8cFyWagOb15qu
	 npCxsbAIUoYsA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5643B406AB;
	Sun, 13 Dec 2026 21:28:29 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id E37FDF3
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:28:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D5BBE80E0F
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:28:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lDpO0KXmEuie for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 21:28:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4687880E0A
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::12;
 helo=smtp3-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp3-g21.free.fr (smtp3-g21.free.fr [IPv6:2a01:e0c:1:1599::12])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 4687880E0A
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:28:26 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.2])
 (Authenticated sender: ju.o@free.fr)
 by smtp3-g21.free.fr (Postfix) with ESMTPA id 2E77813F86E;
 Sun, 13 Dec 2026 22:28:23 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sun, 13 Dec 2026 22:28:23 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 22:28:23 +0100
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org, Sebastian Michel <sebastian.michel@oss.othermo.de>
In-Reply-To: <20261210223840.3536640-31-james.hilliard1@gmail.com>
References: <20261210223840.3536640-31-james.hilliard1@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <2cfe6f02703eaaae7018bf34b878c4ed@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/python-servestatic: bump to version
 4.5.1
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
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 10/12/2026 23:37, James Hilliard wrote:
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
