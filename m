Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7367606A335
	for <buildroot@archiver.kernel.org>; Mon,  7 Dec 2026 17:47:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=kox6SOQk
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 76107606F2;
	Mon,  7 Dec 2026 17:47:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id VxQtHzRA7_YW; Mon,  7 Dec 2026 17:47:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 917F260619
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796665630;
	b=az0FJ55aeEIVo9XaLZA/YSccPAaXLARqdIFE54yxAtU+kP2GNUFBMhM58T2OzwA6emhy
	 A4fJ+f/93xOS+q9HBKjelJJduAk/ICvqCW+Qgp1hTiP9c2qKUzDX6oliW1HQGU76hFeFg
	 NIaPM86XwMXLVxOQOv+rtMxkqL9gcaJk8M/2U0obqFvB7+3852qQhWsSE3AN6l8mL9Sa1
	 wF4xLsDLarq5QQ/LFCr8AbT4vFWH60oca0rNLlma3Wp3hXZT9kCHLxIKpGh3sOvsAez0t
	 v69XXLiyDQDMhESWoDJZgOs4KLIz9zEYUW4mFwr/nluxe+NqzHyagaBk3Ah7eklj/KQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796665630;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=IKw6lBKt9Vq2+FGa+UPAT7TeyJkAG1PV58GTp3btACM=;
	b=cIGxDaxO7hgTjQb5Mvc2V4f7ATu85l6PryPY8oStj5v8H7u2OiyhVXZ1JrUGLeCpgsiE
	 ugnr0ty2c+0IV0KHZJDiMq7U6ZzUcTZG4Cmx4qrJTs107WUvh7j4sFngTyZDijoEJXRSr
	 TBHHXUKtujCE6JzrhX+f0sKJ8DuaJTUPRvz3Ec3AQhwlhCMxopzvXctgqfUOlsSJF75+8
	 Br0C1Vpbcn8uKlK7PbeMhtiuchbPvSxmbLQub+kE46GfiplQjWC8+SP49hXGFS2tDYwr6
	 zcniBK42eeVN7x9d3KdErd3f57WBskUIhQHBgSlrP2oXN5Aby4FTUuaBXKSKZYgrdrw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796665630;
	bh=IKw6lBKt9Vq2+FGa+UPAT7TeyJkAG1PV58GTp3btACM=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=kox6SOQko0DQBDQIMbidKyN8hGYVwfrjIYlAtL9xCjlUYscSfnvs1vCBgStSkKdlS
	 j0EdDs0Jru7Ws5QCiH9by/1GKP/LaVLKLvTjdLJ/DbiRzNnO1hmd8upKE1An20Lkpb
	 +Dfk86p7JlV4cg6GogQ7EukCJdI9k1iGafFKR5Li9EnCQeBXz6bTPfnEQZudvAo8Hh
	 5/OhA9bjVZv6CNKzRb5EbFmXfXPWagYgJ8LkRoaqi8e1ZmSvb8nVqauLiVtVlfR0ql
	 2c1E2/CfqeKkvHiYY2IjemNrWt7llq3LYST6ZmRYzjjM1bbZSwWDmnEwE0tXvFgRpD
	 mpbGOUaOIQDSQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 917F260619;
	Mon,  7 Dec 2026 17:47:10 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id BE96925C
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 17:47:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B044960619
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 17:47:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TopEBq_rAKlI for <buildroot@buildroot.org>;
 Mon,  7 Dec 2026 17:47:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B0DEA605F1
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::13;
 helo=smtp4-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp4-g21.free.fr (smtp4-g21.free.fr [IPv6:2a01:e0c:1:1599::13])
 by smtp3.osuosl.org (Postfix) with ESMTPS id B0DEA605F1
 for <buildroot@buildroot.org>; Mon,  7 Dec 2026 17:47:05 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.4])
 (Authenticated sender: ju.o@free.fr)
 by smtp4-g21.free.fr (Postfix) with ESMTPA id EA2C619F59C;
 Mon,  7 Dec 2026 18:47:00 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Mon, 07 Dec 2026 18:47:00 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 07 Dec 2026 18:47:00 +0100
To: Sebastien LAVEZE <slaveze@smartandconnective.com>
Cc: buildroot@buildroot.org, James Hilliard <james.hilliard1@gmail.com>
In-Reply-To: <20261207152436.988772-1-slaveze@smartandconnective.com>
References: <20261207152436.988772-1-slaveze@smartandconnective.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <53c6bc99eca7fde9e83809f56c463051@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/tailscale: bump to version 1.106.4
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

On 07/12/2026 16:24, Sebastien LAVEZE wrote:
> From: Sebastien Laveze <slaveze@smartandconnective.com>
> 
> The 1.106 series improves Linux throughput when communicating with
> multiple peers and fixes a bug that could leave log uploads stalled
> after a network outage [1].
> 
> Peers running 1.106 or later use ML-KEM-768 in their WireGuard
> handshakes [1]. Version 1.106.4 makes this visible in the verbose
> and JSON output of tailscale status [2].
> 
> [1] https://tailscale.com/changelog#2026-12-02
> [2] https://tailscale.com/changelog#2026-12-03
> 
> Signed-off-by: Sebastien Laveze <slaveze@smartandconnective.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
