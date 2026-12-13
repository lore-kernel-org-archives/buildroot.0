Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E90C606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 21:27:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=e6ieRqRO
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6E6A080D7D;
	Sun, 13 Dec 2026 21:27:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KtuaTtjLaThY; Sun, 13 Dec 2026 21:27:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BD5AA80DDA
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797197267;
	b=qBC8C6+hQAnrG4EnMCFyAUHE4oragZ0/bUl2sOJd5RoNDrO5I0kac2hAFbMEvemqjuY4
	 cZgEMn1DBgyPajUKn7Pjjr69DSLjIKfIWWsauQvHrMtZseagPUdVdulfLi++L57SEkxtN
	 5r/GZYy7yR5viEmep3c2HWoedUKYZV2kBjlu9adXSWLAEJANJugxF3hKAdOSQBYLdqL7b
	 WiHTMyJSAVGtRpU+ICAtmIoQJeaXd8AZ8MzMRK+TIFGBCY6HlrS/HvSD+uGn7RUxnG2zl
	 QSlBUJSYZ6ZNRerRZecZaWiCMjRgwVRrDK7Prtn3EgtxXdkVDCXuJJf18G57uzcewcw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797197267;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	b=gghmWqORtsRIEso2NHZ1XsiMq7MotmyQh01A6jLIr0rSXzHLpvPFO5eGeTlMZ43ZAK02
	 ElLWEW2dQpsWKxDC4A13Q/gxW/1ATCQcBOGRqjEjJ7Y/9/ZB13kr2jcW2txDfBWjnEJoa
	 s2P7r0cYwQT3ap2SPFK2xNa9lX9KdsY1kRCb0J4FXb7UV9pFssvpukwhSSusJJPQCPsJm
	 u86g3kqGVDO/Zo4WJ717T9zx6jD12PTx/JOeXae7DMwycPISrlzqUYLOK6V+RpR42McFo
	 Ytnug93P4lkc4cb7Ilpzf6BcsmRymywsX9XTOVgBkpFnfNTdtpxYXpmup9fT6sXR+FQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797197267;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=e6ieRqRO7Ju0sKKNb31OU8FNKoAfmF0lxiV6cA5vn3mdJyllA2OOFQ/OS3fO3gRti
	 7Br4Vc3XLM71dYAAulqRWeps+CKlmLDBEbkzKitL9lRAOjvUDl4PYbUuZcNY7CJme0
	 /7dyRP3ymv4c85D7nzaByFtVi57pIJj6NRaGozsp+0tNAWVud8OcNip4yNpidEuG4m
	 OK6efHZtr2kdsmS0HA4DX6vQ3MSCWwkvx3WJfRpm6wt9bzdtvKuZyGNB1JSEnRNXYK
	 vlIuXPNJLAKTszjmY7BIEX5gZoD6YTCe/FNYT7Ue256fSciD2jZuYEzIOApV9qafCa
	 ovh0TcIpA5tkg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BD5AA80DDA;
	Sun, 13 Dec 2026 21:27:47 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 96CB1372
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:27:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 88E47406F0
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:27:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RBAVYy_HPwot for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 21:27:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E03A740733
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.5;
 helo=smtp5-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [212.27.42.5])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E03A740733
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:27:45 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.2])
 (Authenticated sender: ju.o@free.fr)
 by smtp5-g21.free.fr (Postfix) with ESMTPA id B35A45FFB1;
 Sun, 13 Dec 2026 22:27:42 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sun, 13 Dec 2026 22:27:42 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 22:27:42 +0100
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261210223840.3536640-29-james.hilliard1@gmail.com>
References: <20261210223840.3536640-29-james.hilliard1@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <7746ada277c6aebe935b7fb0db75e7f6@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/python-semver: bump to version 3.2.1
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
