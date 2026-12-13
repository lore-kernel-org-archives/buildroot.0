Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 670C5606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 21:35:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=b6DVsax9
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 4197540B2E;
	Sun, 13 Dec 2026 21:35:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ap1nZLnwkfhk; Sun, 13 Dec 2026 21:35:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 6E9B740AFD
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797197725;
	b=MAVepeuZVjQwBkCowocRjkZJ3Te1AfdEAng3wmxjEfuWYfdCVd8GNvKTpOaecpQJmSns
	 kJv078rmSSWboNwBYUoGuEITcpQZizfUZY75nX6580GItzA4Jz06D9cAPuDSG0OvFpQ5j
	 3AxPmSE2bcQQCQPlGwJMYcZZJU17ARx3NbcK/hhAj1sZoxgoeyxeqI8K5CqJo6y8A4eCF
	 YdAfowexXQC6A5srhojLXZ/fJ//AE/Q3uYZjVy49CAzwLIfSrK/X9sOnKO0MGqw7/P4KF
	 3H8/NjGmB40RX3LKSt3afaSSZyy1WtjOJtynxib68S59vlC4b9ol1z324VX5RZn10Zw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797197725;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	b=Pnf11Y7XqA/4X7qeU04tio4bujAPxCYExBasvZjoDOy5+yjK2lF0CP6krq64JrvbqCRL
	 kwizl0YhA2UeDk7X4P3G0ePfAfPXHhbFcXv+tj22+lK5v7UTVc1zQ9dFn3DWNTiNxu0JQ
	 yaHPrDlN/GGJgaFJf83FeA6oU1M3S5D46sxWzJLyhCcxlI2gdDizhPs31OjZ/WNNW+3uu
	 IQVEietKE7HWQCNYaTk8x04WZCv6RTmSM3LdFAxIA+e/uQJhorqEdq1Ue8MbZNQFQNV/h
	 hDbNswL8R7R1DfF4X4omwN15pwCYzyrsKh7BrhIOKTbcWV7WY7ZUKh6tih8hHe17xUw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797197725;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=b6DVsax94Ak/87IrJpbyRnI9NAhKiK5/0WyCtlZaPWNj2DQiYHaf8QJA/7D2Y96Z0
	 HEyYUPqymuub1FxzMmXZy8LsO79awPJTm/HiP1wbhM1B06eWopCcIWhLFXDJYX6xi+
	 bdx55VhRmNPToJMjQ2MXXgw1NjGnRwWSgdxXkkYaJmRAmEkQ4dKS9Y49hPbELd+PRd
	 3huxB8JN88aODCZ6NzC5CtaOD7fYgZeW6cfSlW2oRO69ohjN0uOkrPBjJY6XKBNyoW
	 Xv5uWifOBqPOQ+Evud+YFd81uCI6nbteb26EmabAqOT4Tr2wcFdg88e26fXISh2ys2
	 kQtlyy/Vk+W2w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6E9B740AFD;
	Sun, 13 Dec 2026 21:35:25 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id AE9ECF3
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:35:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 957D040B3B
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:35:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3N5hVBVC_LmC for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 21:35:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E4BC640AFD
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.3;
 helo=smtp3-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp3-g21.free.fr (smtp3-g21.free.fr [212.27.42.3])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E4BC640AFD
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:35:22 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.3])
 (Authenticated sender: ju.o@free.fr)
 by smtp3-g21.free.fr (Postfix) with ESMTPA id F248C13F88E;
 Sun, 13 Dec 2026 22:35:19 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sun, 13 Dec 2026 22:35:18 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 22:35:18 +0100
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261210223840.3536640-42-james.hilliard1@gmail.com>
References: <20261210223840.3536640-42-james.hilliard1@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <a8a79ff75f8d3ba127b5fd011671860a@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/python-wcwidth: bump to version
 0.9.6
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
