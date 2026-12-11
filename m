Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D708A606A31D
	for <buildroot@archiver.kernel.org>; Fri, 11 Dec 2026 23:21:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=XKsgXJBq
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 960CA81E75;
	Fri, 11 Dec 2026 23:21:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id J7WtfQJCNJUb; Fri, 11 Dec 2026 23:21:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BB9DE81E6D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797031285;
	b=KupJVAy9+M82aKzYVJTlzW5pbk/ZpLBo+AzO3+go3Yn/qTt8avXPjITV4iR5HhETUTs7
	 BhMzfV5UmJLqSZ051dXJpUZ7BuTelk7b8XANqyQmHaxGCMozHkP1ZWFEBGnDCapFcroyy
	 wY8gLoDFx4exZNx07bSade9n96vvrvALd+b7zRqP4MbAFBFnDQB6gQ9i57CkIh6i4Fjdb
	 G0un8kK2cRjt4Jc21kHkZ0UPTDkus/CynG0zQ621D7410CUBwYA9J+33skE3zMW/3aXEe
	 l5z2u+AOx5AgAkZGVvoS9Ms4U0mG2Jcjtks4uNGlr+EV41VpJaocb629otxzv52LuZA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797031285;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=FFc3xoTiiUkVgul44SLGZ8uVhMNtyZT7g5tHuzV8MAc=;
	b=WUH1lzD870MMyUWt4CApeBTRevqv1twCuOg8k293dgwNaQr9MF9Z1s/PerRecv+zpiw3
	 1zJ53ySqKdESu0up5Cigglxo1D23LYfxTaX4s5xeWzSB8mkAF/H8CrUJwW6TkvO+VsBIo
	 3T9KI6OUz6Uudm+HP3Vri/Xhh6Qg/rwXy9Vt1+LAeLD0uw6A/UrRNAW5Bk1+shFrTvmps
	 VBn5Z30OsBUlct9KDYz5UxAttHNKbbhL2BvUGIpk9SNyd91Ie2yf3VC1j8P4vca4u6fyU
	 15K1kJnu4jbX3GuTetgaW6Rhjy2OyoJWoguQsLf/hhTIlAFX43FxaCXs1dw9FRFX6yA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797031285;
	bh=FFc3xoTiiUkVgul44SLGZ8uVhMNtyZT7g5tHuzV8MAc=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=XKsgXJBqNSbuJOMFEqHoS9mwPgcZQiKT8skvdLkQia4r3QFxMEmjZHtncaV7hBVUQ
	 yob+5EZg7cA4j1ipj/342ofV7nTlig655IhKz6VtU3JcXMqdhwx8vJ6n/MamNkvj5D
	 AYgugrvGZ9ew2p4ElWzYHfyDz7tBfO8uL65BdABCpJAcZ6DWnBjI0eZ2MeKPtsAO2H
	 Wcxv7RPT6xhVubj6p0hD9DR5FWBfX1zib+2z/2ygRP+bZ1Qw7pVMFZPbnqjpPh6KvN
	 JX6gUNgeRBhtFnjBklTeb6xhhYIunGXJwvcdP+8Xz9irkavFQnLzA8Bo/eI6J9zaEJ
	 erUiXE5ujOAPA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BB9DE81E6D;
	Fri, 11 Dec 2026 23:21:25 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 49A8A111
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 23:21:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3BECF60B34
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 23:21:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OvrEEoplg8-K for <buildroot@buildroot.org>;
 Fri, 11 Dec 2026 23:21:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2C18260833
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2C18260833
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 23:21:22 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id 7B69E2C85139;
 Sat, 12 Dec 2026 00:21:20 +0100 (CET)
Message-ID: <d4e3f64d-92dc-446e-8728-55cccd35457f@bubu1.eu>
Date: Sat, 12 Dec 2026 00:21:19 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Thomas Devoogdt <thomas@devoogdt.com>, buildroot@buildroot.org
Cc: Thomas Devoogdt <thomas.devoogdt@barco.com>
References: <20261105092401.3462264-1-thomas.devoogdt@barco.com>
Content-Language: en-US
In-Reply-To: <20261105092401.3462264-1-thomas.devoogdt@barco.com>
Subject: Re: [Buildroot] [PATCH v1] package/libgtk4: fix compilation when
 cups is enabled
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Marcus Hoffmann via buildroot <buildroot@buildroot.org>
Reply-To: Marcus Hoffmann <buildroot@bubu1.eu>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/5/26 10:24, Thomas Devoogdt wrote:
> 2026-11-05T09:54:21 ../gtk/print/backends/gtkprintbackendcups.c:39:10: fatal error: cairo-pdf.h: No such file or directory
> 2026-11-05T09:54:21 39 | #include <cairo-pdf.h>
> 2026-11-05T09:54:21 |          ^~~~~~~~~~~~~
> 
> Signed-off-by: Thomas Devoogdt <thomas.devoogdt@barco.com>
> ---
Applied to master, thanks!
Marcus
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
