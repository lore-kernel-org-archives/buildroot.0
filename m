Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CA3F606A31D
	for <buildroot@archiver.kernel.org>; Sun, 13 Dec 2026 21:34:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=HUSZEvFP
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id DDC1B80E1D;
	Sun, 13 Dec 2026 21:34:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id l4gNbBBx-lOw; Sun, 13 Dec 2026 21:34:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3AD3480DC7
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797197685;
	b=sCeFzl8K98yMcz4Pa/Zy8Sc0+kj9qRQr1UCW9X1vEFWyhvaCBYvO0j3QDF8idCd9xf6D
	 ioeNB1Qu+Oo2kHtMLPVWuN4wyu+ukoTpIEoJUSWwi4vHk5tQmeGSfV65BrPchEVwJjiYc
	 q3HqEqnbpzrzNhVk/ytYhEK158Hm9zHNwdr0vdmKNLhIUwQzsu+92TMwoDr0AVHwNB42a
	 oV9Eb6EvYMSFVGWvotu5LQaxvE60DJhBrGAQ8RUTqOqZzt26mgwxLzVwiisC8YtiKRrng
	 hXdEbdQzYCMgLFq/IgPi6quTRwsSLNDp4a+8LzSMXHNTtyNLSpyC2XavHaqbfJEeWow==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797197685;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	b=exBfSWQxr+Dr/RS2EoFqFuzUck09cFvJ9btGU9cfOLHT1DCUpbXYr+xjGf5eQK/YCOce
	 gqg+/pOVPogZnjZTu01bM/34B0/WsZeksI5NMQsA63o10nM0G/wAvWapkX5+P3zeRzvpV
	 Ro8iO2rEoBRhHbgw2uxvgUepG86L+jf33R3Nxisg7MBZ91J8XGjClQn57x7lDZ4SGuvng
	 Qrv1ZZiedKC8pzOwvGSvzRYZfAqpcIm3wX0qnpRyfUiPcIbuw/wl8Zb8aLulHMuyMtII3
	 uYndHs4ELMnptcDOBzE9tZdNOe/801PVNb6aB2p2ynaXCGQ3YXqXedax35c49u/85qQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797197685;
	bh=0eVtD0NpAqTNPp6MJO8LlG2qJbP8TqvOEcEloEKMarE=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=HUSZEvFPVO4WP157NYoCshbrowHknJtTlGiRg2tGmnmAeBgv3s+hgiJ8zl9SYrA/H
	 N7aFh+xb4Jyi0tpzZZ2rlIGiYQwBvxkA+P3NQ0VFblyJFQKXzggsxfpGEc8RGcBI1M
	 i3RwCAHk4GDG4PEybHZnGTuTGBBtdsir+6CUsW79TGnG0o9MBezkW8ZyzW1LzsVJMP
	 PYqztpzo2CffWUqfG29TdX4KFPrfUL9UlFtoBKor9Fobv33+3hBZnLJrrUjkK2He5U
	 1Zu63uNA1PzY/Qrq1vSggqsvB79x4UqPy2S2inFjUG0j/8Veu52uC8kJroZhlUMkxT
	 Cp7D7StWSHeeQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3AD3480DC7;
	Sun, 13 Dec 2026 21:34:45 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id C8FEC372
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:34:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id BB41A60645
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:34:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id w8KwInK4JRmo for <buildroot@buildroot.org>;
 Sun, 13 Dec 2026 21:34:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2581A605EA
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.27.42.5;
 helo=smtp5-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [212.27.42.5])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2581A605EA
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 21:34:42 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.2])
 (Authenticated sender: ju.o@free.fr)
 by smtp5-g21.free.fr (Postfix) with ESMTPA id 0D06D60132;
 Sun, 13 Dec 2026 22:34:39 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sun, 13 Dec 2026 22:34:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 22:34:39 +0100
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261210223840.3536640-40-james.hilliard1@gmail.com>
References: <20261210223840.3536640-40-james.hilliard1@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <c88de4ff53c79c4edd83900a81c6b4de@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH] package/python-types-setuptools: bump to
 version 84.2.0.20261204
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
