Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 930D3606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 21:33:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=cVBcEdTW
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 686A1405EE;
	Sun, 13 Dec 2026 21:33:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aeMpprUFSqEP; Sun, 13 Dec 2026 21:33:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A344E40595
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797197610;
	b=R0tTkilpTsWQHeaNvn25d3XKQ5gQPWiJPGpicT71NOxi7yuwhto+EGrfDl7mqBbiAoJy
	 b97fRuDrDQsX4fzyXw3GCLuoANRemGJzWUrKBUyaa6yT98e/9co2cT4SqIId/KHr/reqO
	 4Q78/KO3UpaYdhtJewT3PK9jcM+/t+t/MCftQ3p5bQrmgPZVsFS6iCH2Sy4gZecvGWODx
	 y/VaMxO5ZMogS6HHUxkXqzzyPqw36HDg7eDhlHyz8SLlyog2KHhJC2qlzNowG1DBX0bR6
	 rL5IHTbdHpNmtmaAcRlyWfx52bKkdfAir5MYh3KOMQAoDkGnxzWA565Fgou2S/ONzjA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797197610;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	b=Zj+xRTaFgwIsffj6YIzTGY16m9PhA5J+RzlsMMMGbFZFoLBbHX3919SHYfDrlnaCUu3q
	 GzjLDYWEEiXCL36T9oYREz3i+1z4gfkxHeE9ws71X0YdhIZMJ9bF+uD2R5qfB06inl1Tt
	 r72STrn02HxXUWB9KPVfbz+PoW2U/XQhm4cCIivhuB83vppVrUrk6c4Dm5238JefQT9R3
	 42GOXGt+dkjeZc9dLjpgAedDMcU+Wu5M6NF/XSj1tXEW1Yqhi83SH1ov5n6bm2BrGwmTv
	 ddCaMTXMoS38H0Xy3x7GRhKR/quZdS1XibVVpTYBMwcvwQOpML1kELp6F0DzsXNdz+A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797197610;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=cVBcEdTWLIQmFm5vj7nU9hbV0xjg6hSzmpOOTenGpriT9iFw0sKYHUV9TxEZes8Dm
	 yyg5TOfLn3fhFW/HFVeSQIiuIYQ/F3jzSMpxK7jJZBKfyQZC7x3UaZIJalN3bVl3DH
	 IIbdebhPhkRAA0hgQad/4khhhJe2uw2S3iquYUO5fIg/p5ZihVYm/TIaGqbzWcAaJb
	 Q7Uhq7weuLWOfk+OPPqUpWCqmRUI1pm3Fi10ZHKwPdQHTXr63LXPMYxajT86hmXNdA
	 vHLcS217GdE2xU+LBYgwAjEdqA2LXyKhrLzlMZ3XWoAF8iL39z5tu7O8s04oakT81x
	 6JpVmk8/OZlHQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A344E40595;
	Sun, 13 Dec 2026 21:33:30 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 24011372
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:33:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 09849400F1
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:33:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7QvIKJK1AfAD for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 21:33:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 694D4400CD
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.4;
 helo=smtp4-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp4-g21.free.fr (smtp4-g21.free.fr [212.27.42.4])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 694D4400CD
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:33:29 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.1])
 (Authenticated sender: ju.o@free.fr)
 by smtp4-g21.free.fr (Postfix) with ESMTPA id 9A69319F576;
 Sun, 13 Dec 2026 22:33:26 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sun, 13 Dec 2026 22:33:26 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 22:33:26 +0100
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261210223840.3536640-36-james.hilliard1@gmail.com>
References: <20261210223840.3536640-36-james.hilliard1@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <1267c8200b643db073e90141f4776299@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/python-texttable: bump to version
 1.7.5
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

On 10/12/2026 23:37, James Hilliard wrote:
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
