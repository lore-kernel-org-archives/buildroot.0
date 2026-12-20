Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 117E5606A31A
	for <buildroot@archiver.kernel.org>; Sun, 20 Dec 2026 20:36:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=g5LcZbt8
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D8D27809D3;
	Sun, 20 Dec 2026 20:36:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NFYgmWjhkhyA; Sun, 20 Dec 2026 20:36:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1063380956
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797799010;
	b=TdIADDDzMUnb3Pdh1u6jRUt/P/tqP7yOMq/vD+cQmhx99ZOzKINeYcJWwMf1Z7frovjL
	 SIvHSDWYB98Pf6zIwAcruVRy1aczCl6WhS8Tztzu34X8zV9Y1ODMFgf26ywDwrF/pKPWh
	 h+WUfRVGxxRsgUYh9Evk0gxmyPYUAbyHCk0gf4DppUmX65d5NON4XtkT0Bp6mKe94ydDA
	 iz90i5NHa4bFAoFXotj2SmXlqs3vS6mtElKxbRd7rPdQipfwB5v6Mo8GVmPdBiGS10Jad
	 X2qTlZ+bmGlwvmoqSjVTP2Xk6VbyctSigHIdBJbG75A+dYH3UYZf2awRYKKJftgJQeg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797799010;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=09TD6Z8yplTxFGDIsqCdcDT0r14OmN6ZH4HlHb1EIm8=;
	b=Ik1frsMyQ4tEZaZMrpMHklzqnF79Owczi0FmwT7V1MIkLENm6zqCu6l63MfvQT96klss
	 XGSYu1MoYw8lYQtz8YWpHPG0F7sL39Xz9pdkBLL03ohVlLD0Y0jBRTG634miWXDMR3a2D
	 6q0hZxFRnmI21s2NnXS8IuNRN84KZ0ZFbgbLBXOONIxkgxpQ8yQ1qeBQUip8fsV4rnFBD
	 6yD52Qt0D9xFmHIknTkmr2KnchKZIEORCrcpuld1b+qGdRUKVjk07sUM4yDqHOkWazt10
	 JvVorML2F6yCBeqNhNomZOx+Uq+Ke88WoMy3GI1ujy6cAmFvw8S+mDpu37vaMcWpPPQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797799010;
	bh=09TD6Z8yplTxFGDIsqCdcDT0r14OmN6ZH4HlHb1EIm8=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=g5LcZbt8YV/+cTBw5AvA6ZJo4MajYdDK3/ybob5NszIbq68bciIwmfrTj0xevyOXo
	 bTkSZrl1Arp4zDyuVvqh1Uw5ijjA3GkjtzMBIbA8JjlHHPqrQO569IEGwJU1S74FiQ
	 vH47pXwWAqIjP8oIkq/fA2+2bClqI3nSotWEOH+w/WuGxLEx0jR9ZFNP8cZLGKIUh2
	 8lO7t5IaHeMyDWmCGdf1XTB0ZOzrHvVckebKndsmfRiUUiJ1Dtr6rEZNaVyPvdLZQW
	 Vpfs3e/oK0AmnBqsnDfkPyIYZs2k5h3eB+LBCpZ1eI4yJddpOnAzpfjVZndUmJVY3Y
	 1nwXYsnx0f/aw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1063380956;
	Sun, 20 Dec 2026 20:36:50 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3C4C6F3
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 20:36:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2E55480956
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 20:36:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Gp_Vl0chcngp for <buildroot@buildroot.org>;
 Sun, 20 Dec 2026 20:36:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 2CF3B80934
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.3;
 helo=smtp3-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp3-g21.free.fr (smtp3-g21.free.fr [212.27.42.3])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 2CF3B80934
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 20:36:45 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.3])
 (Authenticated sender: ju.o@free.fr)
 by smtp3-g21.free.fr (Postfix) with ESMTPA id 6442A13F89C;
 Sun, 20 Dec 2026 21:36:42 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sun, 20 Dec 2026 21:36:42 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 21:36:42 +0100
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org
In-Reply-To: <20261220195805.338034-1-bernd@kuhls.net>
References: <20261220195805.338034-1-bernd@kuhls.net>
User-Agent: Webmail Free/1.6.22
Message-ID: <8993d12033b53a4f51ff7c2ce301db54@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 1/1] {linux, linux-headers}: bump 7.3.x,
 6.18.x, 6.12.x, 6.6.x, 6.1.x series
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

On 20/12/2026 20:58, Bernd Kuhls wrote:
> Update the latest kernel releases to:
>  - 7.3.9 -> 7.3.10
>  - 6.18.68 -> 6.18.69
>  - 6.12.122 -> 6.12.123
>  - 6.6.165 -> 6.6.166
>  - 6.1.195 -> 6.1.196
> 
> Signed-off-by: Bernd Kuhls <bernd@kuhls.net>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
