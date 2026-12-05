Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C897606A32F
	for <buildroot@archiver.kernel.org>; Sat,  5 Dec 2026 11:59:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=AFKl9Tlj
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5680D60617;
	Sat,  5 Dec 2026 11:59:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id y_c_Ex_21bvC; Sat,  5 Dec 2026 11:59:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 8F7AC60606
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796471972;
	b=poRlVNhWuZv450DSAQsZeprOrMFe8u8qUz+LwFePEE2KIYc1UQYzNu8coY3aHPioRUo9
	 t6/a7ohJtuXvSwWnrhCMw4sD7E6FwyVEw0G5Ez+6IOTaP/fHbdIbqypDzgRUViKmF4s89
	 8VX9buIyuTzohGvwLtdx2i9EBlJitMwDf8ZIthWIfdS6Q3lLEB+42TLKx2nvX+qUqzmq6
	 yjq91iiZ+/WcIrTViYEW01rZMe9mR/YU6tseVfzd58oK9wqDER9V0V5RQk6DpKNONS4fF
	 67uNml2PuI98TnY/HyVBgaSWMhQK5e7/4aYjuccGuxvfk+At5WXGJUx0gmLwFCc21/A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796471972;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=jbpRU7NT80Zbttlz4Q7f4rxpGxAmJLQRy8dTb53xqHs=;
	b=FqTXkdoJDqCbJwiYsnyysHD6RnANKQCk/sIC5PVuBACCBGyoxm3JLKPPKumvytqeMIEA
	 TP9arBVh7PI9BZwbkdMC8weR93uhEs0oVU7J4li6/ExAf7Nig2B5buZnZgcSZW9QLZbVq
	 YUkYG/7dy58YkGKWw1c9aDrs/E/hbqpMbpGs4LDA1nHK08X4oIL573rde6hurzjvGyTpq
	 H94KwwH9i93eekZ1CF/C4n9pbIt18YQHIGgoroZQUjBJYA32UOWCgo+A7csjT9ol8rcIZ
	 pkPMY3WVdeW8BfX+K2voFDDgud1//Mv5wgD4JcRBXg3e/1aZa/Oy9VywN0dxkZsTg4Q==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796471972;
	bh=jbpRU7NT80Zbttlz4Q7f4rxpGxAmJLQRy8dTb53xqHs=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=AFKl9TljjWzrghyEzcze4gBuhkGQr33LHzswY47RUM2gIZWc8GJ39KMZgMRIhYgcz
	 BGHk7QtHruHC5FkpK6GqfrNq8W5BnaWyLCWD/ZqYg01dtDwRawkewNFfA7U+dmmpwj
	 81n1/1d1iUTa9m6RU9y40TBA6cN7Gru8pkG/qMN1Zy14LitsJVizpBIfukF3bsVBPw
	 GDJUClixgpuYKZ4S61rFm6iczzdRcir/Hoqiq0xGeN15KIdfiQyEL4G0oGn85LEzzM
	 GFXwFU6yJm84JlUOSqiImb7tFhisitb9uhg550ZaXMKoKYyTCpDd0GX7/WDfZyJsmA
	 Q+bdmPvZ5WZ9g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8F7AC60606;
	Sat,  5 Dec 2026 11:59:32 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id E20CE2FF
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 11:59:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id C8A22405B8
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 11:59:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id A3NMby2rBr7i for <buildroot@buildroot.org>;
 Sat,  5 Dec 2026 11:59:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org E221E405A1
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::14;
 helo=smtp5-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [IPv6:2a01:e0c:1:1599::14])
 by smtp4.osuosl.org (Postfix) with ESMTPS id E221E405A1
 for <buildroot@buildroot.org>; Sat,  5 Dec 2026 11:59:30 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.2])
 (Authenticated sender: ju.o@free.fr)
 by smtp5-g21.free.fr (Postfix) with ESMTPA id 13DBD5FFAF;
 Sat,  5 Dec 2026 12:59:26 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sat, 05 Dec 2026 12:59:26 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sat, 05 Dec 2026 12:59:26 +0100
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20261201023733.1875599-1-james.hilliard1@gmail.com>
References: <20261201023733.1875599-1-james.hilliard1@gmail.com>
User-Agent: Webmail Free/1.6.22
Message-ID: <e5a4e1f43da03d171ca31690176db649@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 1/2] package/python-httpcore2: bump to
 version 2.17.0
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

On 01/12/2026 03:37, James Hilliard wrote:
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

Series applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
