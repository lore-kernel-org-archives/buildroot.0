Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DABB606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 21:26:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=AJdGBfG+
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 0D4BE406ED;
	Sun, 13 Dec 2026 21:26:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3SVvtHGD0Cjj; Sun, 13 Dec 2026 21:26:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5FED0406F0
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797197163;
	b=fLCcXOsmGucSbma7VgSYxmWheNdWspM7Cc0v4QdNn1L3bvgQIAWFjZ0QzL9OhmKpmQu3
	 GFVb+Ida5G5kxmEeqdEL2ZL/Lib34XTfR8u1UD2y8/AXocChDI0CGS2Ix2Gv71DmpJIy7
	 6QRjkkZP4stmCiuWf33MVkQHSQ/oE8s4ujtLDkE4iYxG/23/WHRUHZM3OTC5eU0GkUzDG
	 i8FOk1IKIlWP/ZZJyiIOImmSIbMZIMqHz6UI4H1nsaHRoLLini9mr5vTpHi9KOgHUvC0F
	 041p8niECDtYyAEWsX/JRRiA3d9E/OfGvtwqm7CG5sKl7TvSoLgR27XadPsWWgNqzwg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797197163;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	b=eAB9+q44k+WrOtsWhosAmF4yL8G8UGXetqrmFS4HXGbbt9h3pqawjMOvyk6yFWzRUNwI
	 uLGXWzqJSA4M62e0MPb7HTZ56BMQo1JpXlk2UM3ea1J7xL+jBmmKLxuWf+YOOrWl1qAgS
	 Dg9SPOAm88eV7yknQuaFlOSJyEpgxYJzoJt8xkO1gNW9k7lAfzd9tO5Cn+yjfsKDvib1m
	 wqe9cP9ibrhm98LnDxlFX2vesrFk90aF9UKdcQfxlgOXp6Eu7/Eg+b2nX33e9vqU31C2h
	 /DEerI873YbY0CENQdnrfHBbm9QSnk4tMfZqT82NjcNaOE8Gm+8E9UkSnZY81qqDzUw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797197163;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=AJdGBfG+IpYo4y5KfLF5xK1UOzWxbFChonCUtVf3GXf/zkkZW1ijIR4LNnJ5/Qaz3
	 Uzmh8ExPt61rfH4DXNe9hKDcW4mBxx05uefeq0w9zcmLjEcSuR3ckJyz8ZnyOF4ghV
	 I8zBtSaFEn6eE7eUFEYfEuxykO0RMLmbIKTr8d46FXIF5ygDAzRdsiN72MuCLrVFmz
	 Q1VnYGQGVOph7mSTGwTTlZhoiXFpjAZBrZ6q4Huc722RuY4ViN2eXKNz1YO2ch53fD
	 vrBQez+z4A9zeAywthzxF4fdFQNfk+/sRsV0OoD6J4SH5EGq+fJq9S0yjkRe1ij4bg
	 hQpbdcygYCMlg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5FED0406F0;
	Sun, 13 Dec 2026 21:26:03 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 577FC111
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:26:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3DD8B60677
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:26:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qIKpH-0ftD-b for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 21:26:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 90A9D6063F
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::15;
 helo=smtp6-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp6-g21.free.fr (smtp6-g21.free.fr [IPv6:2a01:e0c:1:1599::15])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 90A9D6063F
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:26:00 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.4])
 (Authenticated sender: ju.o@free.fr)
 by smtp6-g21.free.fr (Postfix) with ESMTPA id BDD3078035E;
 Sun, 13 Dec 2026 22:25:56 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sun, 13 Dec 2026 22:25:56 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 22:25:56 +0100
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org, Falco Hyfing <hyfinglists@gmail.com>
In-Reply-To: <20261210223840.3536640-24-james.hilliard1@gmail.com>
References: <20261210223840.3536640-24-james.hilliard1@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <ac6fd18ad90b521f2a92e731a034f111@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/python-pymodbus: bump to version
 3.16.3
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
