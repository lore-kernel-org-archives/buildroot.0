Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D76E606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 18:17:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Yc0yKc/l
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3576E40BA0;
	Wed, 23 Dec 2026 18:16:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ltN772qBty0V; Wed, 23 Dec 2026 18:16:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 05A7140B9E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798049816;
	b=R4zqojukP0TXvUgzGa57RJsSpuEYDy9LymRxIiaBSqMxRIUWkC4kIX4LLSGo/9+MiDUl
	 WgCcDWyghqlqecIFidfxngd2sZqXquGaT0E0JxZqRxx6SIwuDsvknzsrUmZCEgF+Yw6Ld
	 vmwwEXy+o9n6/xGf1YO6Flpkz4icTBrpQTw6Gz5nehOMoUujpErl3b1oatJ6M4q14tOOA
	 rmxnlzGgX+BxyAcLTAjo/rAs1K3/wXXy6mIa9FYKb1AIn5S2DfVi7hluZ8KgD+GkPGxmL
	 bEOiYhW8H6hRa/YtTrFgy68dkwmcLMzFYuA5Y/6al8+jTPA39cq9YkiBwStZcgnBsMQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798049816;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=8ww7G2fuCgPqHScsxXUbuwBU8kj38u+ADqHhWWPMeNo=;
	b=Oqps1tnfREr0BHFOHkou2YuRN628KwMoud6+kpfgx1j0OhLpsmosEcoM1h/wHlNOLxcp
	 eKZb9maL423aRtARYXcTlYuSIfPQyjqh87zmQ4+Ppi5fz8nriTBzZV4ZlRT9uKPbt3WE9
	 WX5NVacZIlSF0uuXdhnO865P0aXadp2GJMqIcjwN8NyL3LHRC0B0AC/xD3biJf07wf0La
	 WW6EszbaIi0KzFPrgy2KB7gDtOTcFAuQHK8jiBL9V8TkTaSygU4thn9ULOB6LmPDgFP2Q
	 4nqLI6k6yTZYSTi95TOyr4Z0HuaKJm4QX9F7Ly5MS3ifShqC6y3Ua7Db81ejr/+28jw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798049816;
	bh=8ww7G2fuCgPqHScsxXUbuwBU8kj38u+ADqHhWWPMeNo=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=Yc0yKc/lsH1zHDtMOLPeCUFf6NLwydY1vFNYaz74wf2FVSl7CqRm6TOw+tqTFz+LR
	 o/bReOYnWxkItVWTqzUOVAdNCze1kHRS3rRhjLYWI4LQZPWwa7BT1jWm5RCtelZ07a
	 Zfl9EnMLIWPv8kC01ogBQCE41ZqCucfpdnFR7CE+557W5xhrxz+7JAZWQaAlZT1D8z
	 3yHkdqvn7GyQ8Qs7Q4fMEi6xZzocwggTiBgTTWbaGYaHeXP7ZBeVi8ZenHRCqzpJMk
	 m1yZooYOx33er0ZN9tBgeG7MnHWJd1LdLsIDIlkOJPa2KDWRZL+TgOBire6hKRG666
	 XWPBZLGHhh2aw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 05A7140B9E;
	Wed, 23 Dec 2026 18:16:56 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 729B21A6
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 18:16:54 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 63CFC60B02
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 18:16:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FN-J9pe373cf for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 18:16:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 355A360ACC
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.6;
 helo=smtp6-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp6-g21.free.fr (smtp6-g21.free.fr [212.27.42.6])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 355A360ACC
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 18:16:52 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.2])
 (Authenticated sender: ju.o@free.fr)
 by smtp6-g21.free.fr (Postfix) with ESMTPA id 15E32780333;
 Wed, 23 Dec 2026 19:16:49 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Wed, 23 Dec 2026 19:16:48 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 19:16:48 +0100
To: Alexander Shirokov <shirokovalexs@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261223114826.562559-1-shirokovalexs@gmail.com>
References: <20261223114826.562559-1-shirokovalexs@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <209e8b647ea352e94347bdd53f5c8868@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 1/1] package/zellij: bump to version 0.46.2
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

On 23/12/2026 12:48, Alexander Shirokov wrote:
> Changelog: 
> https://github.com/zellij-org/zellij/blob/v0.46.2/CHANGELOG.md
> 
> Signed-off-by: Alexander Shirokov <shirokovalexs@gmail.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
