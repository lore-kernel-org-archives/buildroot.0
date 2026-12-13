Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0086F606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 21:19:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=mbMoiEqc
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D3ABA80DC6;
	Sun, 13 Dec 2026 21:19:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Mup7-erprCZo; Sun, 13 Dec 2026 21:19:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1A2E780DBF
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797196782;
	b=UIPgElBtc7NCNyDQPYcRKSdzSHiFJL9fUicfK0MBG6Pixq7LkXEn7YhAxRYRf/NTBz8P
	 ZkRFGjoE7C8wEIcuUZGtdf1gaIBRoMCCs1MUk/slPrxTVd+HAc/QxbEcK3rkQPE7kHkLR
	 xqmL4N5S6KOrusm6xuLAHaRecyNp89VnN40q7iL/TWgrZ8w5Zr8odgTvIOerTGxYc8sKp
	 rPyhMVOE1XcXIpndZ2rJXY2IafYvYbfkylx2Vz7poHIdP1rFmW/WawkQvgcmyV0JYK3jM
	 9D7wcgPHrGi4d2swiN7fjSbGB26NJOrcydWuapikAnntlPqLgLX1Z2ze7qZ6XGXMBTA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797196782;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	b=rXzMVV48q77mMv4krWXIMzEUz9B9aWOdjYM75ezUlnzpAmZqixk6UOj2RKXjWgRHBQSH
	 FG/dgtnuWAKMZSI+DpAIiFk1Bznm2Ybhvbkiyt4sdf5rYeyEG5joolvQkOIDGsIE+OulL
	 mcixY5miPUwtV0mINfmQNG0aUpFNAIKzRUcpCII/Gyd+1Y4jZiiWTEtbxH0aPyje79N5/
	 YECPn8pnZowJ9ovp01Q0oW/fLjqNST0jMfR/Y+lG7uX5d15PYDge+Zwc8J6nDab7cflyL
	 Hp1bsYtPNb4pAe4mPb9ynnkp/aI5FInxXk3ctKPJjoQCII/0aaBZNe++8f2jXjZkRMA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797196782;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=mbMoiEqco2Rn2tw7EUzrZ6VzsDYaQPh/YlYQs4UPkGg/LYRZDPuex3WC0MxRqOHEU
	 DovzuuV06zHH0EhLPrUlRMnqtr6Nc625T5FuWWDQ8xCbTkwlUvzRXnTasWAd4qZsDk
	 Upst2wq8mu8hJpe352CyEmxfI7Ko1VjrRnSSGflCQ5fdvuZ9B72pZ2QU1BvlEkQCX5
	 wZQG9JYRKZqBkpJoujo+poZUnA2vwRAdl8JhEllQxGTu/dmBqJLkt0XleVDw4RksBG
	 zQtl1ick8RrvHb1tsXm6vxEEn80kgSFUX3fn6+ecsNhhG77k9rU1ibvbE/+NWUga7h
	 ODPaE1Bfv49Nw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1A2E780DBF;
	Sun, 13 Dec 2026 21:19:42 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 15807372
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:19:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0724180DBF
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:19:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EyluRmwRZ6AQ for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 21:19:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 4EA8B80DA7
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.3;
 helo=smtp3-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp3-g21.free.fr (smtp3-g21.free.fr [212.27.42.3])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 4EA8B80DA7
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:19:39 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.4])
 (Authenticated sender: ju.o@free.fr)
 by smtp3-g21.free.fr (Postfix) with ESMTPA id 25DDD13F899;
 Sun, 13 Dec 2026 22:19:37 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sun, 13 Dec 2026 22:19:37 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 22:19:37 +0100
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261210223840.3536640-8-james.hilliard1@gmail.com>
References: <20261210223840.3536640-8-james.hilliard1@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <4efb14c5d23f69720389740176fd604b@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/python-dtschema: bump to version
 2026.12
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
