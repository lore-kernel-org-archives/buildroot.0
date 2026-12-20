Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31E89606A31A
	for <buildroot@archiver.kernel.org>; Sun, 20 Dec 2026 20:41:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=rm8WNnDK
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0ADE880DE6;
	Sun, 20 Dec 2026 20:41:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vOA8tMImMpdS; Sun, 20 Dec 2026 20:41:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 37FAF80DC1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797799271;
	b=m5147deiHU0gonSwbiyJO9mhsjjBGXVugMVFRWYFAsnYirX5zubvR2GzPAxhEsQISy4X
	 bjtEMIcjHo/RamDdTeak4q2nyqs9tCeC84m5rQR40svkFWAXDBrkeUE+viVd2WPuEEPeQ
	 n6N20Mbpotnr6Ks1vCYJSkooU3EfH4attjxjkOJr01BCxOIWHQe+iwpVN/jeVogMboOIU
	 GQkxxCDKVrsCo0BivHYu8PO9+adW8TyxtnQHCc0GRUWxAdY+qw4N6cuED/AS6YacAMHXw
	 lq5skla3C9D3Z7dw9zq9uzB2MFQihXazwpTjte8VhbKQAhhxv5NEAQaJxMg2a6UKGDw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797799271;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:MIME-Version:Date:To:Cc:In-Reply-To:References:User-Agent:
	 Message-ID:X-Sender:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=hqPmkptnkKQHmVdU6+uZD9xy2hvxBklGaSKiwXmmths=;
	b=erlIK7n6LbypqO5BwL0BUomAUYeEO6WY/8kU8M7CiahplloR8G5Zqp53CQv9PnWWA4DK
	 9mb0icjpTZVp7KL6c7zI3hSf4OU8CuKp0BUssqGDZojqCqqewBr0FSSSYo/s+5gvrSGxW
	 dvtzImed4iXzdVc14Wb4e64YLPBa/W1b//1fvS5+hK6Hh2jcgCoCsmoZVWXOOM9BP+nsw
	 Z0yPXDQkcmTTnsDKuazDkq1CDcA9alRcin5nLSdzMxLYp7ydKoGTPPNaRoEETYBPUeOkv
	 JLkGtYAvJIby46IHvgJTT6ilOKistm5IINOsXQKX2L65/okIWANe7Mm9pLD9OpTlvFA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797799271;
	bh=hqPmkptnkKQHmVdU6+uZD9xy2hvxBklGaSKiwXmmths=;
	h=Date:To:Cc:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=rm8WNnDKEG7bG0anx/+BBl/ASBzscZlx8JJXehOM9TQEOypAaGOeIA15p2XZ1C6A9
	 IlbMJhOk+qJY8RTtud7MiPYpKqizsRxuTRLVf5uZd3pWPcs4reMf2RLjb5Hvv5JrNU
	 htfm+wgzBpHQRqNq8qFPIquugPG6P/3zkEEeRmEmpiBBRH2flq6fK1lvbHh2C8K8pz
	 a8E2gzS5rdz4yxed9sDup1Xk75R4VNUwQ6+8S/BB88Y9uielBtTRiWtzwWxpT1l/2f
	 QmJhihQnd8585hJBeV8YtRBglpd8vKsvbHVmCJaryx2w6DP8TP/RcpCsRvnBVdhCR0
	 vpckmaG8AJImg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 37FAF80DC1;
	Sun, 20 Dec 2026 20:41:11 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3B2FB30A
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 20:41:10 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2CF2680DC1
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 20:41:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6oHMi_wg-hUk for <buildroot@buildroot.org>;
 Sun, 20 Dec 2026 20:41:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 67F2F80CFA
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=2a01:e0c:1:1599::12;
 helo=smtp3-g21.free.fr; envelope-from=ju.o@free.fr; receiver=<UNKNOWN> 
Received: from smtp3-g21.free.fr (smtp3-g21.free.fr [IPv6:2a01:e0c:1:1599::12])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 67F2F80CFA
 for <buildroot@buildroot.org>; Sun, 20 Dec 2026 20:41:08 +0000 (UTC)
Received: from webmail.free.fr (unknown [172.20.246.3])
 (Authenticated sender: ju.o@free.fr)
 by smtp3-g21.free.fr (Postfix) with ESMTPA id 1CF9713F899;
 Sun, 20 Dec 2026 21:41:05 +0100 (CET)
Received: from 2a01:e0a:1065:2100:52d9:65fe:2df3:c492 by localhost with HTTP
 (HTTP/1.0 POST); Sun, 20 Dec 2026 21:41:05 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 20 Dec 2026 21:41:05 +0100
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org, Daniel Lang <dalang@gmx.at>
In-Reply-To: <20261220195652.337665-1-bernd@kuhls.net>
References: <20261220195652.337665-1-bernd@kuhls.net>
User-Agent: Webmail Free/1.6.22
Message-ID: <4450016e948eda2d2c605dbb22a8e0a9@free.fr>
X-Sender: ju.o@free.fr
Subject: Re: [Buildroot] [PATCH 1/1] package/llvm-project: bump version to
 23.1.8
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

On 20/12/2026 20:56, Bernd Kuhls wrote:
> https://discourse.llvm.org/t/llvm-23-1-8-released/93199
> 
> Signed-off-by: Bernd Kuhls <bernd@kuhls.net>

Applied to master, thanks.
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
