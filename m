Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25CA5606A32C
	for <buildroot@archiver.kernel.org>; Wed,  2 Dec 2026 20:49:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=GerTC1uD
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id EE56B4F961;
	Wed,  2 Dec 2026 20:49:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id n3O4ioJAFTom; Wed,  2 Dec 2026 20:49:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1AB624F93F
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796244583;
	b=RfFxWU1KPnt8Nq4iN2pvZwftuGdF6c0RNgSgRg1w5z1nqKfnkfMSObjlqBfleDVRy3Rv
	 l9VGFWxwYja/ebJItaZ/Qep8WLwa8u8xQbtcRZN2gxUldV6ImR0IyKeZ0TDN9ObbG1aft
	 Rz3R5Ky8NYSCyJnHw+Od7RGMg60dppGv6W3p82z0o2v5RMeaUoMKeCw5QmKUoZOzfQh6S
	 gF0MUFLccnmTsVzyvo0SNOTGw0i4kFMT+ETZaBskzh9N/Xzm4kLe+V8y70uL8K5/N8Bik
	 OSJA2kFmm4qSmnY/60teEs3YKnRsqg8fAN1icCC3h/+qBs8svhe4Jr+xDdnpVmdU0jQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796244583;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=98a1SiCpraLLlf7KXLUKjNgrdrPU7dEEWoqOxVXjhYc=;
	b=F6In5pzvvGUm7uJAityW3bu99BzodNjCXSuouaTbAiqCKgtq+rFU84jH5sxuMw5RZ7KQ
	 3AqACX63NspWvoysGNfwaOkcazBa+8CmFVrS7DJ36ceCmqG/k89JzzJPxJTB/eiC8y9UO
	 7XgA4v+Isx2FsdJejQx8NFJCVhyKsu/DtT/fYS1p3Smw+qkEcUBb4nRos1MK4SEHSn5fp
	 ePEeyxApmlZm/OfF9HDw3A/TDFZ879C7wljCct2yyu90VpGj0UNpX/86TYt1vHvKfwozX
	 NXfXQJ3eDLcVnLEPrDdH96hEx+KaiNZxd3JBcw8Gq9cqht+DnryonQi7CUY/cZ8Ps3g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796244583;
	bh=98a1SiCpraLLlf7KXLUKjNgrdrPU7dEEWoqOxVXjhYc=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=GerTC1uDVIprNMbRSDEuQTErTlGtY1qAe23znBSdSF7bOlQYk2QWLfW3MqM4p7cb5
	 wrTHo30cQZwbQ23Y+4cZUag2BUYC+vMc9Eskegpl4MqCsQkvctuIWtYgvT27nBZ3QD
	 7kWlWdXGTqNcBlNjGRqJaQqpO6MPh4rHaHzkdcfVeV+gB3oYbhgLUs3KvoyrqGtNhE
	 EV5TzRHqUD/eoft6DPr048Dd71U2NDa7DVC+lnmwtR1ZbNKBg2U3Eh7YwBw/Z5wTGV
	 49erMrdvNqQxAebt8kynbQLCOYL9yBThLi49OSvOd2Ze56LI5AczVh3txH1X0UTiAD
	 CanB2Rbk4uP6g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1AB624F93F;
	Wed,  2 Dec 2026 20:49:43 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 5AE552B1
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 20:49:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3D70F6FE3A
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 20:49:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FAa28QusUNTt for <buildroot@buildroot.org>;
 Wed,  2 Dec 2026 20:49:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 1D13D6FE29
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.4;
 helo=smtp4-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp4-g21.free.fr (smtp4-g21.free.fr [212.27.42.4])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 1D13D6FE29
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 20:49:40 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.4])
 (Authenticated sender: ju.o@free.fr)
 by smtp4-g21.free.fr (Postfix) with ESMTPA id BD83C19F576;
 Wed,  2 Dec 2026 21:49:37 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Wed, 02 Dec 2026 21:49:37 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 02 Dec 2026 21:49:37 +0100
To: Maxime Leroy <maxime@leroys.fr>
Cc: buildroot@buildroot.org
In-Reply-To: <20261201173330.2841118-1-maxime@leroys.fr>
References: <20261201173330.2841118-1-maxime@leroys.fr>
User-Agent: Webmail Free/1.6.22
Message-ID: <36b9db43b11522287bd65dd13048c160@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 1/2] package/grout: add optional frr
 dependency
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

On 01/12/2026 18:33, Maxime Leroy wrote:
> grout can build a zebra dataplane plugin (dplane_grout.so) for FRR. The
> frr meson option defaults to auto, so the plugin is only built when
> frr.pc is found in the staging directory, which depends on whether frr
> happens to be built before grout.
> 
> Explicitly handle the optional frr dependency.
> 
> Fixes: 5f6eb0855a7d ("package/frr: install headers on staging")
> Signed-off-by: Maxime Leroy <maxime@leroys.fr>

Series applied to next, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
