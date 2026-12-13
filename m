Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10FCD606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 21:21:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=TNWpgkvw
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id E1FAB80DCE;
	Sun, 13 Dec 2026 21:21:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mMimvQjDmuUo; Sun, 13 Dec 2026 21:21:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3A0D580DD1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797196889;
	b=E4MmdWYFe0kpLnLP28SdRCc/x7uCZlLIMI1h9StvMUHHPDK4m6uS+JGdmji1px0t3Li4
	 5KFogbxdcuWKsEs2uuMQTMUNP7zTjjoSTML5I+hnwAlpxLjrYU4LSlF2Q/vqfy9Q0PMU5
	 qhr6w5u4D9FX4X4m1vD3dZNOduqcGPBdi5073XLzjurAgZ6BJbprj/QO5tWQRcydNtJ4U
	 T708ATwX+ZTr2FM3cZBNt2O3FPr1lAphgZpGIqe5K0SsYIrdjhXTFwh18VYNg39UEwDGT
	 UKijXpzPg52DLSQtgVPR99dsAyuGiN4p03/Yc8b7lRULuMl17WyGzF8gWfOy0GScIGQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797196889;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	b=UVkVqd3NT1IkLk37V0m04DtnSFwiCbBtGdsDtzhOkkdQ0kPwRw/o85D8znMtQpQ1n0ZV
	 q3ar26Gb+Ap5iWZ3zCIt5M97b3mPKeHC+xX9RBoHcaWAK7M7SLbl0oyEF8gruOGVM4A//
	 ysdOl/NxcjDB6p2DO3pSXAlGT1bQWsXxgaDNNe5R7HwZFf98Lr3ogEaKz+ICU+44gQKr3
	 MFn832hOIbeYHFFryu6Kp8Je8hZjs3169LFAxIVLoaTa1ytC26/Xlo9KPjvwkuduoNZAE
	 wsdObltN6AV2owa15gvcS3J30vtUgbWw6E15bWPn+PEFfcz0b0VC1iDQAf3e26OIDtQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797196889;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=TNWpgkvw5pRaNC5nA9QmDFn5FZeFycFvpVBsUpQQWD/hC98w3Tcv00eYEiXHfgvO1
	 rwkS97tRkBGCaHQ/4fX4LYSZQXBydvq2+ANC0ipBBI54scOjxZLMYMxcz9Y5oXOcf8
	 dapzkzgqdUolA4FOKoQBc395xHxonVBBi9LohsoWUIiaH0rJxIjTGHv7EUARmRMLhv
	 GKLdgrNZe73bmJRaW9tFUn5T7j0fBbWfffc76LytSeyTo/bhH8a4sSIbFUO06em8Jk
	 gazPiqK4mj4t5B7QXRQXxNulz0xphOdJysbrxZmoq7xLU6qxMd15ofLHCAhO9umGoS
	 2BUu6TPptk/BQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3A0D580DD1;
	Sun, 13 Dec 2026 21:21:29 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 5FE9B111
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:21:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 45F88406C7
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:21:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LNBMkdE-pR5G for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 21:21:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9DBBB406BE
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.6;
 helo=smtp6-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp6-g21.free.fr (smtp6-g21.free.fr [212.27.42.6])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 9DBBB406BE
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:21:26 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.4])
 (Authenticated sender: ju.o@free.fr)
 by smtp6-g21.free.fr (Postfix) with ESMTPA id 9653078035E;
 Sun, 13 Dec 2026 22:21:23 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sun, 13 Dec 2026 22:21:23 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 22:21:23 +0100
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261210223840.3536640-13-james.hilliard1@gmail.com>
References: <20261210223840.3536640-13-james.hilliard1@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <d9f1f3088b31a75f0cec642e3336c5ef@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/python-google-auth: bump to version
 2.63.5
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
